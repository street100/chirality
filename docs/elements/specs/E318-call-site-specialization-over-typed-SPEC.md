---
element: E318
slug: call-site-specialization-over-typed
title: "**Call-site specialization over the typed pool: a residual per distinct static binding, kept only where its fold applies on every …"
design: arcs/parts/emitted-speed-X10.md
status: audited
updated: 2026-11-18
---

# E318 SPEC: **Call-site specialization over the typed pool: a residual per distinct static binding, kept only where its fold applies on every …

> ⚑ 2026-11-18: `records/author-calls.md:780` is dissolved (`docs/decisions/decision-global-grade-quantity.md`, settled): the grade is the kernel's usage alone. Where this SPEC reads `:780` as open, read it as settled.

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X10.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** behind a new pass constructor `p-spec`, graded alone and shipped
  once `enforcement/N8` re-checks every compile, both back entries (`back-program-x`, `lower-defs`) hand the pool `prune-fix`
  leaves to one pass. It builds one `fold`-only copy per distinct (callee, binding) of
  call-site constants, redirects a copy's self-call that brings the binding back, keeps a
  copy only where its fold applies on every execution, seeds further rounds from the kept
  copies' calls that leave their callee's SCC until a round seeds nothing, names every
  site of a kept pair to the copy `#(spec:<k>:<callee>)` with the bound arguments dropped,
  re-erases what it made or rewrote, and answers the copies it made and the callers it
  rewrote. Phase 118 holds the per-callee counts, the type re-check of every copy and
  rewritten caller in the census and, from step 3, on the shipping compile, the value
  rows and seven mutants.
- **Chosen shape:** Shape A with the self-call redirect, its value half included, and the
  fixed point over SCC-leaving calls, `fold` alone, after `prune-fix` at both entries and
  ahead of `E264`'s seat (design §5, questions 3, 9 and 15, ruled at
  `records/author-calls.md:765` and `:766`). No benefit bar (question 4).
- **Non-goals:** unrolling, `enforcement/N32` (question 10); the per-rewrite value check,
  `enforcement/N23` and `N43` (question 12); the type re-check on every compile,
  `enforcement/N8`, which step 3 waits on; the grade re-check, `enforcement/N84`; a
  redirect across two members of an SCC (question 9's named limit); dropping an original
  no site calls any more; Shape B's in-place
  binding. §5 carries each.

**Order.**

- **`E310`, strict first.** This element calls `lbl-spec` and `lbl-i` in
  `lib/lowering/label.chiral`, which `E310`'s step 1 creates (E310 SPEC `:120-146`), and
  widens `lbl-spec` (§2). `E310` also edits `optimize.chiral:266` and
  `compile-back.chiral:367`, `:388`; step 0 re-takes each by text.
- **`E280` (`emitted-speed/X4`), strict first.** `p-spec` is a constructor of `E280`'s
  `Pass`, the seat reads `pass-on?`, and the entries take the pass set `E280` threads
  through `lower-pool`, `lower-defs` and `back-program-x` (E280 SPEC `:134-158`). `E280`
  orders itself before `X10` (E280 SPEC `:23`), and the grade of requirement 2 is its
  grade mode (design question 11).
- **`E316`, no strict order.** It edits the specialisation area above the peel
  (`specialize-singleton.chiral`, `compile-front.chiral`'s `front-load`), and this element
  edits none of it. Shared files: `label.chiral`, where `E316` appends `lbl-w` after `lbl-b`
  (E316 SPEC `:115-116`) and this element rewrites the `lbl-spec` line; `run-tests.sh`
  (Phase 117 there, 118 here); `corpus.tsv`'s `prose-lint` row. The second to land
  re-takes each by text. Both pass the compiler through the build rule, so the promotions
  run one at a time, and a build on an older base is re-run on HEAD before it lands.
- **`E264`, no build order; a fixed pipeline order.** Both sit after `prune-fix` at both
  entries; this seat runs first, so `E264`'s fixpoint sees copies as ordinary TFns (design
  question 8). Shared files: `compile-back.chiral`, `passes.chiral` (`p-unbox` claims tag 4,
  E264 SPEC `:212`; `p-spec` takes tag 5, so neither claim moves), `optimizer-census.prog`
  (E264 SPEC `:115`), `run-tests.sh`. Whichever lands second re-takes by text and leaves
  this seat ahead of `E264`'s.
- **`emitted-speed/X22`, unminted.** Nothing waits on it either way. Contification runs
  after this seat when its design sites it (design question 8), and a copy is an ordinary
  TFn it may contify. Requirement 7's second half, fewer calls, is `X22`'s (question 14).
- **`enforcement/N8`, strict before step 3 and no other step.** Design question 16 re-checks
  every copy and rewritten caller once the pass ends, a failure refusing the compile
  (`records/author-calls.md:760`, `:765`), and defers that shipping call site to `N8`. No
  compile runs the type checker today: PRB-70 keeps `lowering/tal/check` out of the
  compiler's closure (`optimize.chiral:15-27`, `compile-back.chiral:239-249`), and `N8`'s
  route is a checker process of its own over the program each shipping compile produces,
  the output withheld on a refusal (`docs/decisions/decision-floor-check-per-compile.md`
  option 3, `draft`). Shipping `p-spec` first would ship copies no compile re-checks, with
  the census standing where a check on every compile was required, which that decision's
  §2 refuses for this checker. Running `ck-fn` inside the compile instead is the wiring
  PRB-70 cut (§2, the re-check row). So steps 0 to 2 land now with `p-spec` off, and step
  3 waits on `N8`. Until it lands, the type
  re-check runs from outside the closure: `prog/optimizer-census.prog` runs `ck-fn` over
  every copy and every rewritten caller under a `CEnv` read off the output pool, on Phase
  118's subjects, on the compiler's own blob, and in `E280`'s grade. The pass answers the
  made and rewritten lists as values (`CsR`, §3 step 1), so a refusal can name a def as a
  copy or a rewritten caller.
- **`enforcement/N84`, cited only.** It is another lane's row, unminted. Until it is
  built, no grade is read or re-derived for a copy or a rewritten caller, on any compile,
  shipping or graded. A copy substitutes a closed constant for a parameter, which is
  grade-preserving at every quantity (design §2, "Grade preservation under `uscale`"), and
  that argument is all that holds its grades, as it is all that holds `fold`'s. `N84`'s
  checker covers every TFn a pass rewrote, on every compile. Its blocking condition is
  `X12` minted and `lowering-and-emit/LE50` (`E316`) built
  (`docs/arcs/enforcement-arc.md:1691`), and the quantity it re-derives is
  `records/author-calls.md:780`, open.

## 2. What the code forces

Read at HEAD `b28a1d79`. `git diff --stat 65ae032f b28a1d79 -- lib prog bin` is empty, so
every code citation the DESIGN re-audit opened at `65ae032f` stands (design §8).

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `specialize-raw`, `lib/lowering/upper/optimize.chiral:258-267` | `dead` out, and a name parameter (design §6, "5 lines") | `specialize` (`:275`) is the anchor Phase 61's MB10 appends its defs after (`tools/test/region-buffer.sh:136`, the edit at `:139`), needled whole, and its body calls `specialize-raw` with two arguments; `fold`'s line `:146` is MB10's other needle (`:134`) | constrains: `specialize-raw` keeps its signature and `specialize`'s line stays byte-identical. Its body becomes `(fold (tfn name …))`, the callee's name kept, and the driver names the copy |
| the copy's name, `optimize.chiral:266` | a deterministic function of callee and binding, its spelling the SPEC's (question 6) | `E310` turns `:266` into `(lbl-spec name)` (E310 SPEC `:161`), and `lbl-spec` is `(-> Str Str)` (`:143`), one field. `E310`'s header fixes a field count per kind, numbers first and the one source name last (`:126-127`). No `E310` needle reads the `spec` line (E310 SPEC `:325-329`) | constrains: `lbl-spec` becomes `(-> I64 Str Str)`, `#(spec:<k>:<name>)`, `k` the pair's ordinal among its callee's pairs, the form of `lbl-case`. GCC names a clone by a per-callee suffix counter (`GCCIPACP15:5244-5250`) and LLVM by a counter (`LLVMFNSPEC:888`). Two pairs never share `(k, name)`, and the walk's order is fixed, so the fixpoint is reproducible. The call moves from `specialize-raw` into the driver |
| the binding, `CVal` `optimize.chiral:32`, `SVal` `:33` | a constant that types against the callee's parameter (question 1) | `cv-c` carries the constructor alone and `sv-con` needs its data name | constrains: `cv-i n` binds at a `tt-i64` parameter; `cv-c cn` binds at a `tt-data dn` parameter whose `DData` lists `cn` with no fields; no other parameter binds. The pass takes `datas`. The probe's `xr-bind` is this rule (`x10r/x10-rounds.chiral:52-65` in `records/probes/session-5ac3cc62-x10.tar.xz`) |
| deduplication | by key (design §6, 15 lines) | the probe keys a pair by a string (`xr-bstr`, `x10-rounds.chiral:67-74`). After `E310` an invented constructor holds `:` and `(` (`#(k:<i>:<j>)`, E310 SPEC `:20`), so a string of joined fields can merge two bindings | constrains: pairs are bucketed by callee name through `prelude/map` and compared structurally, position by position and value by value |
| the constant environment, `fold-instr` `optimize.chiral:99-111` | the walk builds it as `fold-instr` does (question 1) | `fold-instr` answers `(pair emitted cenv)`; `fold-block` hands a block's environment to each branch and the default (`:125-135`) | agrees: the walk steps the environment by `fold-instr`'s second component, and a pool TFn is already folded |
| `rmap-instr`'s `i-call` arm, `:213` | keeps the callee's name (design §2) | as assumed | agrees: the redirect runs on the renamed body |
| `mk-entry`, `:248-254` | binds each position at entry | a constructor entry is typed `(tt-data dn nil)`; the checker reads an empty argument list as a wildcard (`lib/lowering/tal/check.chiral:79-95`) | agrees: the re-check accepts the entry |
| the call graph | the SCCs, 20 lines on the form of `lib/surface/data.chiral:187`, `:395-400` | `optimize.chiral` cannot import `compile-back` (it imports `optimize`, `compile-back.chiral:16`), so `block-calls` (`:155-166`) is out of reach | constrains: the edges come from the binding walk's own call records, so no second call collector exists |
| the two seats, `compile-back.chiral:443`, `:445`; `:280-281` | between `prune-fix` and `br-ok` at both entries (question 7) | `back-program-x` binds `pruned` at `:443` and builds `br-ok` at `:445`; `lower-defs` at `:280` and `:281`. After `E280` both take `ps` (E280 SPEC `:140-144`) | agrees. One helper `csp-seat` serves both, so the text `(pass-on? ps (p-spec))` occurs once in the file, which mutant MS needs |
| re-erasure, `filter-erasable` `:188-197` | the pass re-erases what it adds or rewrites | `erase-fn datas` per TFn, keeping `(TFn, NFn)` pairs; `E264` re-erases the same way (E264 SPEC `:107`) | agrees: made and rewritten TFns are erased, every other pair kept in place, and an `xf-err` answers `br-err` naming the function |
| the re-check after the pass | `ck-fn` over every copy and rewritten caller, a failure refusing the compile; the shipping call site `N8`'s (question 16) | `ck-fn` (`check.chiral:346`) must stay out of the compiler's closure (PRB-70; `tools/test/tal-check.sh:85`, G18 at `:408-410`); `prog/optimizer-census.prog` imports it from outside (`:53`). Tested 2026-11-18: `ck-fn` run inside the compile over the made and rewritten TFns, refusing and naming each def. Its reach and cost do not stop it: it judges every TFn the compiler lowers, 1,984 with 56 refused in one class, in 4 s at 329 MB peak for the whole census (`docs/arcs/parts/lowering-and-emit-LE51.md:102`), and the copies number 17 on the compiler; a refused original's copy is refused for the same reason, so only a refusal its source did not have is new. PRB-70 stops it. The ruling cut exactly this shape, `re-check` running `ck-fn` over `fold`'s residuals inside the compiler (`records/lenses/problems.md:986`), carried out at `b613a8f` (`:990`), and refused moving the wrapper into another file as the shape that turns G18 green with the checker still in the blob. `E316`'s precedent does not transfer: it runs the loader's kernel `check`, already in every compile (`lib/module/loader.chiral:402`), and its design names PRB-70's subject as the TAL checker (`docs/arcs/parts/lowering-and-emit-LE50.md:818`). A copy is a TAL TFn, below the kernel. Reopening PRB-70 is the author's | constrains: the re-check runs in the census and in Phase 118 at steps 1 and 2. The shipping call site is `N8`'s checker process, and step 3 ships `p-spec` only once `N8` is built (§1, Order) |
| `E280`'s `Pass` | the pass sits behind `X4`'s switch | an exhaustive `pass-tag`, `pass-on?` by tag (E280 SPEC `:135-139`); `E264` claims tag 4 | constrains: `(p-spec)`, tag 5 |
| `prog/optimizer-census.prog` | the re-check runs from it (§6 ledger row) | `cen-one` at `oc-passes` after `E280` (E280 SPEC `:164-167`); `E264` adds the pool chain (E264 SPEC `:115`); `tools/test/diag.sh:250` keeps `(chk-err (msg Str))` | constrains: that line stays; the census runs `csp-seat` at `oc-passes` |
| `tools/test/samples/e39/corpus.tsv` | not named | `prog/prose-lint.prog:42` imports `lowering/compile-all`, so its blob carries `optimize.chiral` | constrains: step 1 re-records the `prose-lint` row alone; step 3 moves `elf-sha256` only on roots where a copy is kept |
| names | free | `cs-` is taken (`cs-g`, `cs-lam`, `lib/lowering/upper/closconv-driver.chiral:151`), `sp-` is `E316`'s (E316 SPEC `:65`), `ux-` is `E264`'s; no def, declare or constructor matches `csp-` or `p-spec` in `lib/`, `prog/` or `tools/test/` (grep, 2026-11-18) | constrains: every new name takes `csp-` |
| Phase 118 | not named | no `run_phase 118` and no SPEC, part or record claims it; `E316`'s 117 is the highest claim | agrees |

- **Constraints carried into §3:** `specialize`'s and `fold`'s lines byte-identical;
  `specialize-raw` keeps its signature and runs `fold` alone; `lbl-spec` widened to
  `(-> I64 Str Str)`; `datas` into the pass; bindings compared structurally under a
  callee-name map; edges from the walk; one `csp-seat`; re-erasure as `E264`'s; the
  re-check in the census, and shipping only after `N8`; `p-spec` tag 5; the census keeps `(chk-err (msg Str))`;
  `corpus.tsv` re-recorded at steps 1 and 3; `csp-` names.
- **Refusals:** none. Every target admits Shape A.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions, no commit

- Refuse to start unless `lib/lowering/label.chiral` defines `lbl-shut`, `lbl-i` and
  `lbl-spec` and `optimize.chiral` calls `lbl-spec` (`E310` built), and
  `lib/lowering/passes.chiral` defines `Pass`, `pass-tag`, `pass-on?` and `shipping-passes`
  with `lower-pool`, `lower-defs` and `back-program-x` taking `ps` (`E280` built). Read
  whether `E264` and `E316` are built, to place the seat and the label line by text.
- Re-read every line §2 cites in `optimize.chiral`, `compile-back.chiral`,
  `optimizer-census.prog`, `label.chiral`, `passes.chiral`, `region-buffer.sh:134-140` and
  `diag.sh:250`.
- Save the subjects: the compiler blob (`prog/compiler.prog` resolved over HEAD's `lib/`),
  `tools/test/samples/e318/chacha.prog`'s blob (step 2's fixture), and `read`, regenerated
  from `tools/bench/neuron-loop.sh:65-74` with `LIM=100000` and `UPDATES=10000000`.
- Re-run the DESIGN re-audit probe, `x10r/x10-rounds.chiral` with its tallies
  (`x10r/an.py`, `x10r/r0.py`), from `records/probes/session-5ac3cc62-x10.tar.xz`
  extracted to scratch, over the three saved blobs. Record round by round the pairs seeded
  and kept, and per callee the kept copies. At `65ae032f` they read 17, 12 and 0 at the
  first round and 0, 33 and 0 at the second (design §8). Step 1's census must match them
  on the same blobs.
- Run the census with `p-spec` on over the fixtures behind Phase 25's R6
  (`tools/test/samples/e185_apply_word.prog`) and Phase 61's `Q`
  (`tools/test/samples/e259/q_no_buffer.prog`), and record whether a copy is kept in
  either. A fixture with none is a negative control at step 3.
- List every gate under `tools/test/` that pins an emitted image or a compiled program's
  output bytes, from a grep for `sha256sum` and for `cmp` against a stored file. Step 3
  reads each before and after.
- Save the gate-check baseline: the suite, ledger-lint and the lens check.

### Step 1: the pass, behind the switch and off

- **Target:** `lib/lowering/label.chiral` at `lbl-spec`; `lib/lowering/upper/optimize.chiral`
  at `specialize-raw` and a new block after `specialize`; `lib/lowering/passes.chiral` at
  `Pass` and `pass-tag`; `lib/lowering/compile-back.chiral` at `lower-defs`,
  `back-program-x` and a new `csp-seat`; `prog/optimizer-census.prog`;
  `tools/test/samples/e39/corpus.tsv`.
- **Change:**
  - `label.chiral`: `(def lbl-spec (-> I64 Str Str) (lam (k name) (lbl-shut "spec" (str-cat (lbl-i k) name))))`.
  - `optimize.chiral`, `specialize-raw`: its body ends
    `(fold (tfn name (sel-params params unbound) ret (block … rterm) nregs))`. `dead` and the
    label leave it. `specialize`'s line and `fold`'s line are untouched. The header's
    "Both entry points" note (`:270-271`) says the driver below is the caller and that the
    copy is named there. `optimize` keeps `dead`, unwired as before.
  - `optimize.chiral`, the driver, after `specialize`, importing `prelude/map` and
    `lowering/label`:
    - `(data CsM () (csm (name Str) (callee Str) (bnd (List (Pair I64 SVal))) (round I64)))`, one per kept copy;
      `(data CsR () (csr (pool (List TFn)) (made (List CsM)) (rewritten (List Str)) (rounds (List (Pair I64 I64)))))`,
      the output pool, the copies, the callers rewritten, and per round the pairs seeded and kept.
    - `csp-bind`: §2's binding rule over a site's sources and the callee's parameter
      types, positions ascending.
    - `csp-sites`: one TFn's calls to pool functions under `fold-instr`'s environment, each
      `(callee, binding, sources)`. The SCC edges are its callee names.
    - `csp-scc`: an SCC index per pool name, by Tarjan over those edges.
    - `csp-brings?`: a self-call brings the binding back when every bound position `j`
      passes the copy's entry register for `j`, or a register whose environment value
      equals the bound value (`cv-i n` against `sv-i n`, `cv-c cn` against `sv-con dn cn`).
      The two halves are separate disjuncts, so mutant MV can cut the second.
    - `csp-redirect`: in the copy, after `fold`, every call to its own callee that
      `csp-brings?` names the copy, with the bound sources dropped.
    - `csp-keep?`: the copy holds fewer `i-prim`s or fewer `tt-case`s than its callee,
      counted as the probe counts them (`x10-rounds.chiral`, `xr-count`), and no call it
      makes names a member of its callee's SCC, the copy's own name aside.
    - `csp-build`: `specialize-raw`, then `csp-redirect`, then the name
      `(lbl-spec k callee)`, `k` the bucket's length when the pair entered it.
    - `csp-round`: each seed not yet in the table is built and judged, entering the table
      kept or discarded, so a pair is built once. Round 0 seeds from every pool TFn's sites
      with a non-empty binding. Round `r+1` seeds from the sites of the copies round `r`
      kept, where the binding is non-empty and the callee's SCC differs from the copy's
      callee's SCC. It stops when a round seeds no new pair.
    - `csp-rewrite`: in every pool TFn and every kept copy, a site whose (callee, binding)
      is a kept pair becomes `(i-call dsts <copy> <unbound sources> tys)`. `dsts` and
      `tys` are kept; the bound sources stay defined in the caller.
    - `csp-pool : (-> (List DData) (List TFn) CsR)`: the rounds, then the rewrite; copies
      are appended after the pool in the order they were kept.
  - `passes.chiral`: `(p-spec)` after the last constructor, `pass-tag` 5, a header line
    naming `E318`. `shipping-passes` is unchanged.
  - `compile-back.chiral`: `csp-seat : (List Pass) (List DData) (List (Pair TFn NFn))`
    answering the pairs or an error. When `(pass-on? ps (p-spec))` holds it runs
    `csp-pool` over the pool's TFns, erases each made and rewritten TFn by `erase-fn datas`,
    keeps every other pair in place and appends the copies' pairs; an `xf-err` answers
    `"call-site specialization: <name> does not erase"`, which the entry returns as
    `br-err`. Off, it answers its input. `back-program-x` (`:443-445`) and `lower-defs`
    (`:280-281`) pass `pruned` through it ahead of `br-ok`, and ahead of `E264`'s seat when
    that is built. A header block above `csp-seat` cites this SPEC, the ruling at
    `records/author-calls.md:765`, and the PRB-70 reason the type re-check runs outside
    the compiler: in the census, and on every compile in `N8`'s checker process.
  - `optimizer-census.prog`: after `lower-pool` and `prune-fix` (and ahead of `E264`'s pool
    step when built), `csp-seat oc-passes datas pruned`. Every made and rewritten TFn is
    checked by `ck-fn` under a `CEnv` whose `fns` are read off the output pool, outlined
    blocks and copies included. A copy refused where its callee was accepted, or a
    rewritten caller refused where its source was accepted, counts as `refused-new`. It
    prints `spec round=<r> seeded=<a> kept=<b>` per round; `spec kept <name> <callee> <bstr>`
    per copy; and
    `spec made=<n> rewritten=<m> refused-new=<x> names=<d> calls-in-rewritten=<c0>:<c1>`,
    where `names` counts distinct copy names that pass `(lbl-kind? "spec" …)` and the last
    field is the rewritten callers' `i-call` count before and after. The
    `(chk-err (msg Str))` line stays.
  - `corpus.tsv`: re-recorded by `tools/test/effect-row.sh --record` with the candidate;
    the diff is the `prose-lint` row alone.
- **Measured here:** the census at `(p-fold p-peep p-spec)` over step 0's three blobs
  equals step 0's probe, round by round and callee by callee, with `refused-new=0`. Record
  its time and peak memory beside the same census at `(p-fold p-peep)`.
- **Build rule:** the compiler's source changes and, with `p-spec` off, its emission does
  not, so `C1 == C2` is expected; `C1 != C2` stops the step for a `revisit`.
- **Size:** L. About 190 lines in `optimize.chiral` (design §6), 1 in `label.chiral`, 2 in
  `passes.chiral`, about 30 in `compile-back.chiral` with the header, about 50 in the
  census.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

### Step 2: Phase 118

- **Target:** new `tools/test/call-spec.sh`, new judge `prog/gate-call-spec.chiral`, new
  `tools/test/samples/e318/` (`sel.prog`, `walk.prog`, `peel.prog`, `chacha.prog`), one
  `run_phase` line at the end of `tools/test/run-tests.sh`'s dispatch block.
- **Change:**
  - Fixtures. `sel.prog`: a non-recursive selector over a three-constructor sum called
    with two constant constructors, each arm returning a different `I64`; the exit code
    sums the two. `walk.prog`: a list walker whose recursive arm passes a fresh `nil` at
    the position the outside call binds to `nil`, the `spine-args` shape (design §8). The
    exit code is the walk's result. `peel.prog`: `(f k n)`, counting `n` down and
    returning `k` after `n` steps of `(+ k 1)`, called as `(f 0 (id 5))`, so only `k`
    binds and the self-call passes `(+ k 1)`; the exit code is 5. `chacha.prog`: the
    text of `tools/test/crypto.sh:94-138`'s `n01_chacha.prog`, printing the RFC 8439
    §2.3.2 block and the §2.4.2 ciphertext.
  - The front end, after `op-agree.sh`'s form: a scratch `lib/` copy per leg, `edit`
    refused unless its needle occurs once and the file changed, no verdict of its own,
    every deadline the judge's through `gj-run`. Per leg it builds the census root (as
    `opt-census.sh` builds it) and, for the legs that need it, `G1`, the grading root at
    `(p-fold p-peep p-spec)` that `E280`'s `pass-set.sh series` writes, built once by the
    promoted binary. The base leg runs the census at `(p-fold p-peep)` and at
    `(p-fold p-peep p-spec)` over the four fixture blobs and the compiler blob, and runs
    each fixture compiled by `G1`. The sets are spelled out, so the rows read the same
    before and after step 3 ships `p-spec`.
  - Legs: base (census and `G1`); MK, MV, MC, MN and MS (census); MR and MA (`G1`). Nine
    compiler-sized builds, one at a time.
  - The judge imports `prelude/prelude`, `prelude/string`, `ports/stdio` and
    `evidence/gate-judge` and no `lowering/` module, so its closure holds nothing it
    judges (`records/author-calls.md:545-546`). §4 gives its rows and mutants.
  - `run-tests.sh`: `run_phase 118 "call-site specialization, graded alone (E318)" call-spec.sh`.
- **Build rule:** none owed in this step. The judge is a gate program outside
  `prog/compiler.prog`'s closure, built by the promoted binary; no file the compiler is
  built from changes.
- **Size:** M. About 200 lines of script, 250 of judge, four fixtures.

### Step 3: graded alone, then shipped once `N8` re-checks every compile

- **Precondition, `N8`:** refuse to start unless `enforcement/N8` is built: every shipping
  compile runs the floor check over the program it produced, in a process outside the
  compiler's closure, and withholds the output on a refusal that names the def (§1,
  Order). Read what `N8`'s checker reads, and confirm a copy's signature and a rewritten
  caller's call reach it as they reach the census's `CEnv`. The 56 TFns `ck-fn` refuses
  on the compiler's own output today (`docs/arcs/parts/lowering-and-emit-LE51.md:102`)
  are `N8`'s to clear before it can refuse, and this step does not take them.
- **Precondition, the grade:** `tools/test/pass-set.sh --grade 'p-fold p-peep p-spec'`
  over the whole suite, then the same with `E264`'s `p-unbox` added when it ships. Every phase's tally
  equals the shipping series', or each difference is a pin that step 0 listed and that
  moved because the census over that phase's subject keeps a copy. Any other red stops
  the step. The grade's census reading is kept for the records.
- **Target:** `lib/lowering/passes.chiral`; `tools/test/samples/e39/corpus.tsv`; each pin
  the grade moved; `tools/test/call-spec.sh` and `prog/gate-call-spec.chiral` for R10.
- **Change:** `shipping-passes` gains `(p-spec)` after `(p-fold)` and ahead of
  `(p-unbox)` when present. `corpus.tsv` re-recorded with the candidate as
  `CHIRALITY_COMPILE`: the diff moves `elf-sha256` only, and only on roots where the
  census keeps a copy; a moved `blob-sha256` or observation stops the run. Phase 25's R6
  and Phase 61's `Q` stay green with no re-pin where step 0 found no copy, and a pin that
  moves is re-pinned beside the copy that moved it. Phase 118 gains R10 and its leg: a
  compiler built once by the promoted binary from `MC`'s scratch `lib/` with `p-spec` in
  `shipping-passes`, and `sel.prog` compiled by it through `N8`'s checked entry. A tenth
  compiler-sized build, one at a time with the rest.
- **Build rule:** the pass fires on the compiler's own source (17 copies at `65ae032f`), so
  emission changes and the first agreement is `C2 == C3`; stop at `C4`. Record the `G4`
  build's time beside the shipping series'.
- **Size:** S, with about 30 lines of script and judge for R10.

### Step 4: records

- `docs/elements/ledger.md:571` reads `built` with the commit, the counts and Phase 118;
  the roster row (`docs/arcs/emitted-speed-arc.md:336`) reads `built`, with its
  `optimize.chiral:270-271` re-taken by text after step 1 rewrites that note, and its 14
  brought to the measured count;
  `docs/definitions/status-ledger.md:234` says `specialize-raw` is adopted, runs `fold`
  alone and is meaning-preserving; the next `ES` row of `records/emitted-speed-arc.md`
  holds the census per round and per callee on each subject, `refused-new`, the compile
  time and memory beside the shipping series, and the grade.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no Phase 118; `specialize` reached by nothing; the census runs `fold` per
  def alone.
- **Expected:** Phase 118 green, every row `ok`, each mutant red at its predicted rows.
- **Named phase:** Phase 118, `tools/test/call-spec.sh`, judged by
  `prog/gate-call-spec.chiral`.
- **Rows:**
  - R1 `sel`: at `p-spec` on, the census keeps 2 copies of the selector at round 0 and
    seeds nothing after; `G1`'s run exits at the pinned code.
  - R2 `walk`: 1 copy of the walker kept, the redirect firing on its fresh `nil`; `G1`'s
    run exits at the pinned code.
  - R3 `peel`: 0 copies of `f` kept, the peel refused by the SCC clause; `G1`'s run exits 5.
  - R4 `chacha`: the probe's ChaCha subject (`x10r/cc-subj.chiral`, `chacha-block` alone)
    read 4 copies of `rotl32` and 8 of `cc-u32` at round 0, 33 at round 1 (32 of `cc-at`,
    1 of `and`), round 2 seeding nothing (design §5 question 15, §8). This fixture also
    runs `chacha-xor`, so its counts are re-pinned at step 0 from the probe over its own
    blob, round by round and callee by callee; `G1`'s output equals the RFC 8439 §2.3.2
    block and the §2.4.2 ciphertext.
  - R5 the re-check: `refused-new=0` on every subject, the compiler's blob included.
  - R6 names: on every subject, `names` equals the number of kept copies.
  - R7 no call removed: on every subject, the rewritten callers' `i-call` counts agree.
  - R8 the switch: at `(p-fold p-peep)` the census reads `made=0 rewritten=0` on every
    subject.
  - R9 the compiler: at least one copy kept, so R5 to R7 do not pass on an empty set.
    The exact count goes to the records and is not pinned, since every compiler change
    moves the blob.
  - R10 the shipping re-check, added at step 3: under `MC`, the compile of `sel.prog` by
    that leg's compiler through `N8`'s checked entry is refused, its output withheld and
    the refusal naming the rewritten caller. On the base leg the same compile succeeds.
- **Mutants** (each one edit in the leg's scratch `lib/`):
  - MK, `csp-keep?` without its SCC clause: a first-iteration peel is kept. Red at R3.
  - MV, `csp-brings?` without its value half: the register test alone. Red at R2.
  - MR, `csp-brings?`'s value half accepting any constant register: a redirect taken on a
    position the self-call changes. Red at R3, where `G1`'s run exits 0.
  - MA, `mk-entry`'s `((sv-i n) (cons (i-const (rf remap b) (tt-i64) n)` given `(+ n 1)`: a
    copy's entry constant differs from its sites' binding. Red at R4's output, with R5
    green, which is the hole `N23` closes.
  - MC, `csp-rewrite` passing every source: a rewritten call keeps the bound arguments. Red
    at R5 (`ck-fn`'s "argument arity or type mismatch", `check.chiral:256-266`), and from
    step 3 at R10.
  - MN, `(lbl-spec k callee)` given `(lbl-spec 0 callee)`: two copies of one callee share a
    name. Red at R6 on `chacha`.
  - MS, `(pass-on? ps (p-spec))` given `true`: the pass ignores the switch. Red at R8.
- **Done when:** Phase 118 is green on the promoted binary with every mutant red at its
  rows, step 1 held `C1 == C2`, step 3 started with `N8` built, held `C2 == C3` with the
  grade's tallies equal to the shipping series' save the pins it names, and turned R10
  red under `MC`, and the census's counts on step 0's blobs equal the probe's.
- **Uncovered until `N84` lands:** no row re-derives a copy's or a rewritten caller's
  grades, on any subject. The `uscale` argument of §1 is all that holds them, as it holds
  `fold`'s.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The type re-check on every compile, a failure refusing it: `enforcement/N8`'s checker
    process. Step 3 waits on it (§1).
  - The grade re-check: `enforcement/N84`. The quantity it re-derives is
    `records/author-calls.md:780`, open.
  - The per-rewrite value check of each copy, `residual(xs) = callee(xs with the
    binding)`: `enforcement/N23` and `N43`. `CsM` carries the callee and binding that
    pair needs. Until then MA shows the type re-check passes a wrong constant, and
    Phase 118's outputs and the suite's grade are the value evidence.
  - Unrolling `rounds` at `10`: `enforcement/N32`.
  - The redirect across two members of an SCC (`GCCIPACP15:5795`), which the ruled words
    do not reach and which keeps nothing more on any measured subject (design §8): no
    row. It returns as a `revisit` of `emitted-speed/X10` if a subject needs it.
  - Dropping an original whose every site was rewritten (design §7, residue): no row
    holds dead-function removal over the pool. `E264` drops only its own wrappers. Owed
    as a roster row on `emitted-speed`.
  - Shipping before `N8`: refused, as a stand-in for question 16's re-check that
    refuses the compile (`docs/decisions/decision-floor-check-per-compile.md` §2). Running
    `ck-fn` inside the compile falls to PRB-70 (§2). The two ways past the wait are `N8`
    landing, or the author reopening PRB-70.
- **Follow-on:** `E264` places its seat after this one; `X22` and `X15` are sited after it
  when designed; `E310`'s residue that sends `specialize` to the next row touching
  `optimize.chiral` (E310 SPEC `:280-281`) is answered by adoption, with `specialize`'s
  line kept for Phase 61.
- **Prior art:** FD-204 pins the redirect, the fixed point and the absent re-check in GCC
  IPA-CP, LLVM FunctionSpecialization and GHC SpecConstr; FD-51 §6 and FD-174 behind it.
  The one fork this stage met, the copy's name, follows GCC's per-callee counter
  (`GCCIPACP15:5244-5250`) and LLVM's (`LLVMFNSPEC:888`), both already pinned. No new
  research is owed.
- **Related:** [[arcs/parts/emitted-speed-X10]], [[arcs/emitted-speed-arc]],
  [[arcs/enforcement-arc]] `N8`, `N23`, `N32`, `N43`, `N84`; `E264`, `E280`, `E310`,
  `E316`; `emitted-speed/X22`; PRB-70; `records/author-calls.md:558`, `:760`, `:765`,
  `:766`, `:780`; [[records/findings]] FD-51, FD-174, FD-204.

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, at `HEAD` `02d94750`. **Verdict: PASS.** No blocking FLAG.
`git diff --stat b28a1d79 02d94750 -- lib prog bin` touches `pretty.chiral`, `diag.chiral`,
`kernel.chiral`, two gate programs and the binary, none of them a target §2 cites, so §2's
reading stands. Nothing is built: `lib/lowering/label.chiral` and
`lib/lowering/passes.chiral` are absent.

- **The re-check inside the compile, tested.** The question put to this audit: run `ck-fn`
  over the made and rewritten TFns inside the compile, refusing and naming each def, so
  step 3 need not wait on `N8`. Reach and cost do not stop it (§2's row: 1,984 TFns judged
  in 4 s at 329 MB peak for the whole census, 17 copies on the compiler, and the 56 refused
  originals taking their copies with them, so `refused-new` counts only what the pass
  added). PRB-70 stops it: the ruling cut this exact wiring, `re-check` calling `ck-fn`
  over `fold`'s residuals inside the compiler (`records/lenses/problems.md:986`, `:990`),
  G18 keeps its polarity (`tools/test/tal-check.sh:408-410`), and moving the wrapper to
  another file was refused by name. `E316`'s precedent is the kernel's `check`, already in
  every compile (`lib/module/loader.chiral:402`; LE50 `:818` names PRB-70's subject as the
  TAL checker), and a copy is a TAL TFn the kernel never sees. So the shape falls, and
  reopening PRB-70 is the author's. Shipping without a re-check stays refused as a stand-in
  (`docs/decisions/decision-floor-check-per-compile.md` §2). The one admitted shape left is
  the wait: §1, §2, step 3, §4 and §5 now put `enforcement/N8` strictly before step 3 and
  no other step, add R10 (under `MC`, the shipping compile through `N8`'s entry refuses
  `sel.prog` naming the rewritten caller), and state what stays uncovered until `N84`. The
  56 refusals are `N8`'s to clear before it can refuse anything. Settled by derivation,
  open to the author's veto by reopening PRB-70.
- **Citation truth.** Opened at `HEAD`: `optimize.chiral:15-27`, `:32-33`, `:99-111`,
  `:125-135`, `:146`, `:213`, `:248-254`, `:258-267`, `:270-271`, `:275`;
  `compile-back.chiral:16`, `:155-166`, `:188-197`, `:239-249`, `:280-281`, `:367`, `:388`,
  `:443-445`; `check.chiral:79-95`, `:256-266`, `:346`; `data.chiral:187`, `:395-400`;
  `closconv-driver.chiral:151`; `region-buffer.sh:134-140`; `diag.sh:250`;
  `optimizer-census.prog:53`; `prose-lint.prog:42`; `neuron-loop.sh:65-74`; ledger `:571`,
  roster `:336`, status-ledger `:234`, `enforcement-arc.md:1691`; `author-calls.md:545-546`,
  `:558`, `:760`, `:765`, `:766`, `:780`; E310 SPEC `:20`, `:126-127`, `:143`, `:161`,
  `:280-281`, `:325-329`; E280 SPEC `:23`, `:134-158`, `:164-167`; E264 SPEC `:107`, `:115`,
  `:212`; E316 SPEC `:65`, `:115-116`; `GCCIPACP15:5244-5250`, `:5795`, `LLVMFNSPEC:888`.
  Fixed: E310's module is `:120-146`; the probe's `xr-bind` is `:52-65` and `xr-bstr`
  `:67-74`, now cited inside `records/probes/session-5ac3cc62-x10.tar.xz`; `crypto.sh`'s
  fixture is `:94-138` and prints the §2.4.2 ciphertext beside the §2.3.2 block; G18's test
  is `:408-410`. §5's "owed" line is gone, since the archive now holds `x10r/`. Step 4 read
  the roster's `optimize.chiral:270-271` as stale; it carries the "Both entry points" note
  at `HEAD`, and step 4 now re-takes it by text after step 1 rewrites that note.
- **Code-forces honesty.** No shape re-decided. As drafted, step 3 shipped copies that no
  compile re-checks, against design question 16's "a failure refusing the compile"; the
  fix above meets the question's words and its deferral of the call site to `N8` at once.
- **Plan sizing and the build rule.** Step 1 is one commit because the pass, its seat, the
  census that measures it and the corpus row cannot land apart; it states the build rule
  and expects `C1 == C2`. Step 2 now says why it owes none: its judge is outside the
  compiler's closure. Step 3 states `C2 == C3` and its R10 leg.
- **Gate soundness.** Every mutant names rows a leg runs: MK, MV, MC, MN and MS on the
  census legs, MR and MA on `G1`, and `MC` also on step 3's R10 leg. R4 read 32 at
  round 1; the probe's ChaCha subject seeds and keeps 33 there, 32 of `cc-at` and 1 of
  `and` (design question 15), and that subject is `chacha-block` alone, so R4 now says its
  fixture's counts are pinned at step 0.
- **`lbl-spec` against E310.** `E310`'s SPEC is `audited` and unbuilt. Its header fixes a
  field count per kind, numbers first and the source name last (`:126-127`); `spec` moves
  from no numeric field to one, still fixed, in `lbl-case`'s form. No `E310` needle or row
  reads the `spec` line (`:325-329`, "Its `#spec` clause has no caller to row").
- **Tag 5.** `E280`'s `Pass` has four constructors; `E264` claims tag 4 (its SPEC `:212`).
  `pass-on?` reads by tag, so 5 holds whichever lands first.
- **Phase 118** is free: `run-tests.sh` dispatches no 118 at `HEAD` or in the working tree
  (another lane's uncommitted edit adds 46), and no spec, part, arc, record or queue line
  claims it but this one. `E316`'s 117 is the highest other claim.
- **Residue.** Every `E#` named is minted: `E264`, `E280`, `E310`, `E316`.
- **Prior art.** FD-204 §5: GHC lints a copy's types behind a flag, and GCC and LLVM check
  structure, so no pinned specialiser refuses a compile on a copy's re-check; the wait on
  `N8` is this tree's rule, and no new research is owed.

**Next step.** `E310` and `E280` implement; then `E318` steps 0 to 2. Step 3 waits on
`enforcement/N8`.
