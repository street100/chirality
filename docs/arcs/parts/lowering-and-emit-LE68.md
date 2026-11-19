---
row: lowering-and-emit/LE68
arc: lowering-and-emit
title: upper refinements carried into lowered code, so an access the kernel proved in range reaches chirality lower with the facts that prove it, and the lowering marks it proved where `ck-fn` re-proves it
kind: law
origin: new
req: 4
status: draft
updated: 2026-11-19
---

# lowering-and-emit/LE68: upper refinements carried into lowered code

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `047cde93`, 2026-11-19; the DESIGN audit re-measured every
count at `eb9e2ab1`, where no cited `lib/` file differs from `047cde93`. Another lane holds uncommitted edits
in `lib/lowering/tal/sys.chiral`, `crossing-wraps.chiral` and
`target-linux.manifest`; every `lib/` line below was read with `git show
HEAD:<path>`, and of the three only `sys.chiral` is cited, its `nb-wait-end`
at HEAD (`:3113-3114`), by the DESIGN audit. Paths stand under
`lib/lowering/tal/`; `E330` moves them to `lib/lowering/lower/` and renames the
`Tal` stem to `Lower` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:44-48`).
`E346` is minted, its SPEC audited and unbuilt
(`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md:6`); no `Bx`,
`tt-rng` or `tt-len` exists under `lib/` (grep, 2026-11-19). Its forms, facts
F1 to F12, access rules A1 to A3 and judge E1 are cited from its design
(`docs/arcs/parts/lowering-and-emit-LE64.md`) and SPEC as designed.

## 1. The obligation

- **The row:** where the upper level proved an index in range, the lowering
  carries the facts that proved it to chirality lower, so `ck-fn`'s walk
  (`E346`) can re-prove the access there; the lowering then writes the access
  `bx-proved` exactly where `ck-fn` re-proves it, and a lowered function's
  proved mark reaches the encoder only through `ck-fn` on the shipping path
  (`enforcement/N8`). A carried claim the lower walk cannot re-prove never
  refuses a program the kernel accepted.
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state
  claim over one of this arc's elements names code that says what the claim
  says." The kernel's claim that an index lies in range is dropped at the
  lowering (`lib/lowering/compile-front.chiral:99`), so no lowered access can
  carry it, and `E346`'s question 10 writes every lowered access open
  (`docs/arcs/parts/lowering-and-emit-LE64.md:383`). A `bx-proved` mark is a
  state claim; this row makes it name `ck-fn`'s verdict.
- **Rulings:** `records/author-calls.md:98` (D): a site "sheds its check only
  where the language proves the index in range"; `:762`, the pattern for what
  cannot be proved, nothing refused outright; `:775`, the checker stays "one
  forward walk"; `:776`'s scope, "no shortcuts even if we have priorities we
  need to cover everything we can", cited for scope alone; `:782`, the level's
  name. `:796` is unreviewed and is not settled here (§5 question 11).
- **Goal:** [[goals/self-hosting]], through the arc.

## 2. What the tree holds

### The banks

- [[banks/erasure]] refracts the drop this row undoes. Shard A, quantity
  erasure: "a `q=0` binder has no runtime presence" (`docs/banks/erasure.md:78`).
  Shard C, proof irrelevance: "a refinement lowers as its base", at the type
  peel (`:80`). Its cross-cut names the capacity case: "the `< n` in a refined
  offset references that erased capacity ... Space-as-a-port is built on a
  number that is not there" (`:127-133`). This row keeps both erasures at
  run time and lifts them for the checker alone.
- [[banks/memory]] Shard 10, the region-indexed buffer (`docs/banks/memory.md:433`):
  "Every index is `(refine I64 (>= 0) (< n))` ... The kernel proves each at
  compile time" (`:455-459`). These are today's only upper index proofs on a
  byte access (census below). Shard 3, `mem-put-checked`, is the Pool's bound,
  a crossing into the substrate with no lowered access (`:118`).
- [[banks/attack-position]] Shard 6, the index into a table, is swept
  (`docs/banks/attack-position.md:131-134`); `LE64` §5b answers it for the
  lower checker (`docs/arcs/parts/lowering-and-emit-LE64.md:480-503`). §5b
  below copies its classes and adds the ones carrying opens.

### Where the upper proof is dropped

| piece | where | what it does |
|---|---|---|
| a refinement at a type | `lib/lowering/compile-front.chiral:99` | `((t-refine base atoms) (term->ntalty km base))`, the atoms dropped, E125 |
| a carrier's value index | `compile-front.chiral:72-75`, `:111-116` | `kval-index?` classes an `I64` data parameter as an index, and `term->ntalty-targs` writes `(nt-word)` in its place, so `(Buf s A n)` lowers to `Buf` over a uniform word |
| the type to `TalTy` | `lib/lowering/compile-back.chiral:26-32`, `:87` | `ntalty->talty`, read for every def's `talsig` (`def-sigs`) and for each data constructor's fields (`:77`) |
| an erased binder | `lib/lowering/upper/lower.chiral:454-466` | each `q=0` position gets a placeholder register defined by `(i-const d (tt-word) 0)` (`:461`), EN-14; `outline` (`:367`) passes the whole binder env as arguments, placeholders included (comment at `:442-452`) |
| an erased argument | `compile-front.chiral:133`, the `emap` | a call drops the args at the callee's `q=0` positions |
| a buffer access | `lower.chiral:232-273` | `mk-slot-get` and `mk-slot-put` route `buf-get`, `arr-get` to `i-sget (sw64)`, `hbuf-get`, `harr-get` to `sw16`, `bbuf-get` to `i-bget`, `buf-put`, `hbuf-put` to `i-sput`, `bbuf-put` to `i-bput`, and `bbuf-used` to `i-sput (sw64)` at index `-1`; `mk-calls` sends every other prim, `bget` among them, to one `i-prim` |
| `bget` | `lib/lowering/tal/erase.chiral:272-274`, `:322` | a typed `i-prim "bget"` erases to `n-bget`, the node `i-bget` erases to, so writing one for the other moves no byte |
| body facts | the kernel's walk | narrowing (`E10`), bitwise ranges (`E275`) and seat facts (`E279`) are computed while checking and written into no term; `lc-ann` is stripped (`lower.chiral:216`) |

### The consumers, counted

Counted 2026-11-19 by `git grep` at HEAD over `lib`, `prog` and
`tools/test/samples`, comment lines and `extern` lines excluded:

- **Upper-proved byte accesses.** The nine buffer externs whose index is
  refined (`lib/memory/buf.chiral:42-64`): 104 call occurrences on 90 lines,
  one in `lib/` (`bbuf-fill-from`'s `bbuf-put`, `buf.chiral:87`), none in
  `prog/`, 89 lines in fixtures (`e259`, `e276` to `e279`, `e39`).
- **Unrefined upper accesses on the shipping path.** `bget` 268 calls on 226
  lines (157 in `lib`, 111 in `prog`), `bslice` 132 on 130, `str-sub` 327 on
  307 over `lib` and `prog`, string contents and trailing comments excluded. `bget` is `(-> Bytes I64 I64)`
  (`lib/prelude/prelude.chiral:97`), so the kernel proves nothing at any of
  them. A refined carrier for them is `enforcement/N18` and `N22`, both unbuilt
  (`docs/arcs/enforcement-arc.md:572`, `:576`). `bslice` and `str-sub` are calls
  into the `(cat B)` library, whose own check is `E176`.
- **Upper refinements anywhere.** `refine I64` occurs in 17 lines of
  `buf.chiral`, 5 of `lib/runtime/proc.chiral` (constructor fields, `:59`,
  `:78-79`, `:96`, `:105`), 2 of `lib/crypto/keccak-p.chiral` (`:31`, `:60`,
  parameters, no byte access) and one each in `sock.port` and `mem-linear.chiral`.
  In `prog/`, outside string literals and comments: `at`'s parameter in
  `prog/demo/_ref.chiral:1` and `_ref2.chiral:1`, two def parameters in
  `prog/e197-recording-sweep.prog:97`, `:100`, and two constructor fields in
  `prog/unit/recording.chiral:50-51`; none at a byte access.

So today the carried proof reaches one shipping access, `bbuf-fill-from`'s
write, whose capacity `n` is a run-time (`w`) parameter
(`buf.chiral:78`). The same function's `(bget b i)` is guarded by
`(<i i (blen b))` (`:85`): no upper proof, and `E346`'s F2 and F5 prove it at
the lower level once it is an `i-bget`.

### Index patterns the fixtures hold

| pattern | example | the capacity at the lower level |
|---|---|---|
| a run-time capacity, guarded | `go` in `tools/test/samples/e259/w3_bbuf_rmw.prog`, `(w n I64) (Bbuf s n)`, `(<i i n)` | a register |
| an erased capacity, refined parameter | `t2-get` in `e259/t2_carried.prog`, `(0 n I64) (Buf s A n) (refine I64 (>= 0) (< n))` | none: `n` is `q=0` |
| a constant capacity | `e259/t9_refined.prog`, `buf-new ... 4`, index 3 | the constant argument of `buf-new` |
| an element refined against another carrier | `t2-gen`, `(Buf s (refine I64 (>= 0) (< m)) n)` read and used as an index into `(Buf s I64 m)` | the element's bound names `m`, a second carrier's index |
| a sealed array | `e259/t1_table_index.prog`, `seal-arr I64 4 ...` then `arr-get ... 3` | the seal arm's erased `n`; the arm is rewritten to an exit prim typed `Buf` to `Arr` (`compile-back.chiral:68-70`) |

### The lower level, as `E346` designs it

- `Bx` on the four access forms; `tt-rng` over `refine.chiral`'s `Constraint`
  and `tt-len` at boundaries; `tal-sub?`; facts F1 to F12 in one forward walk;
  a tie table `r ~ len(p)` (L2); A1 to A3; judge E1 refusing a proved mark in
  any image function `ck-fn` did not admit
  (`docs/arcs/parts/lowering-and-emit-LE64.md:392-478`).
- **Its boundary limits this row inherits.** A slot access is proved only
  against a constant ceiling, "the domain has no scaled atom" (question 8,
  `:381`); a result's `tt-rng` holds no symbolic fact (F7, `:429`); no refined
  type sits inside a `tt-data` argument (SPEC §2, the `check.chiral:68-77` row;
  row R18); the length tie is to the length word at offset 0 (F2, `:424`).
- **`Bbuf`'s length word is its used length.** `nb-bbuf-new` writes the
  capacity `n` (`lib/lowering/tal/bytes.chiral:916-921`, `ti-bnew 2 0`);
  `bbuf-used` stores a length at most `n` (`buf.chiral:64`) into it through
  slot `-1`. `bbuf-put` stays legal at any `i < n` (`buf.chiral:60`), so after
  `bbuf-used` a legal write lands inside the allocation and past the length
  word. `E346`'s A2, tied to the length word, cannot prove it.
- **`ck-fn` is off the shipping path**, PRB-70, ruled 2026-09-08
  (`compile-back.chiral:239-249`); its call site is `enforcement/N8`, open
  (`docs/arcs/enforcement-arc.md:562`). The same comment records 32 refusals of
  one shape, a TFn calling its outlined `<name>$0` block whose signature the
  `CEnv` lacks, which N8 meets first.
- **Pipeline order.** Per def `compile-fn`, then `opt-tfns` (`fold`), then over
  the pool `filter-erasable`, which erases each TFn, then `prune-fix`
  (`compile-back.chiral:260-283`). Marks are final only after `fold`.

### Prior art

Pins read for this run, all in the tree.

- **DTAL keeps the source's index variables at the assembly level.** A block is
  polymorphic over an index context, `DTAL:173 "phic in type variable context  and index variable context"`,
  index variables written `DTAL:145 "ure 4, where we use a to range over type index variables and"`,
  and the paper ships `DTAL:159 "checker for DTAL and a compiler which compiles Xanadu, a"`,
  calling the representation the step that makes it possible to perform
  `DTAL:713 "compilation with dependent types for programs in DML and"`. An
  index variable is static: it names a value no register need hold. Shape G1
  below is that variable in register form.
- **The index is erased at run time.** DML defines
  `DMLPOPL99:1903 "We define the index erasure function"` (FD-26 §6,
  `records/findings.md:359`); F\* states `FSTARGHOST:133 "considering how programs are compiled. Ghost computations are"`
  `FSTARGHOST:134 "guaranteed to be erased by the compiler, while ``Tot``"`
  (FD-64, `records/findings.md:2037`). A ghost here is dropped by `erase`.
- **Types survive each translation.** `TALTR:15 "Our translation to TAL is specified as a sequence of type-preserving transformations, includ-"`
  (FD-15, `records/findings.md:152`).
- **The producer is never trusted.** FD-175 §1, Necula's proof-carrying code:
  the receiver checks (`records/findings.md:5586`). The lowering here proposes
  and `ck-fn` decides.
- **The lower domain.** FD-214 (`records/findings.md:6262`) pins DTAL's
  declared state at every label and eBPF's per-register ranges, the precedent
  `E346` builds on.
- **Not found.** Queries over `records/findings.md` for "certificate
  translation", "Barthe", "type-preserving", "proof-transforming" and "ghost"
  found FD-15, FD-64 and the ct-verif rows, none on carrying a source proof into
  code whose checker is weaker than the source's. Barthe, Grégoire, Kunz and
  Rezk's certificate translation is that subject and is unpinned: owed research
  (§6). The weakening of §5a step S rests on FD-175's split alone.

## 3. The delta

1. **No refinement reaches a lowered signature.** `compile-front.chiral:99`
   drops the atoms, so a lowered parameter, result or constructor field holds
   none of what the kernel stated there.
2. **No erased index reaches the lower level.** A `q=0` capacity has a
   placeholder holding 0 (`lower.chiral:461`), and a fact naming it would be a
   fact about 0.
3. **No handle carries its capacity.** `term->ntalty-targs` writes a word for
   the index (`compile-front.chiral:116`), and `E346`'s tie is to the length
   word alone, which for `Bbuf` falls below the capacity.
4. **No rule proves an access against a capacity.** A slot access proves only
   against a constant ceiling (`E346` question 8); a byte access into a `Bbuf`
   past `bbuf-used` is unprovable against its length word.
5. **No producer chooses a mark.** `mk-slot-get`, `mk-slot-put` and `mk-calls`
   write no mark, and `E346` step 1 writes every one open.
6. **A carried claim has no fate when the lower walk cannot meet it.** A
   refined parameter at a call is `E346`'s F7 obligation; where the lower walk
   cannot prove it, `ck-fn` on the shipping path refuses the caller, a program
   the kernel accepted.
7. **E1's admitted set is `LE56`'s B5 alone.** A lowered function `ck-fn`
   checked on the shipping path cannot hold a proved mark.
8. **A symbolic result is refused.** `E346`'s F7 keeps a result's `Constraint`
   free of symbolic facts, so a function returning an index below its argument
   cannot say so.

Out of the delta, cited: the walk, forms and access rules (`E346`); `ck-fn` on
lowered output (`enforcement/N8`); the trap (`N19`); the upper carriers for
`bget`, `str-sub` and `bslice` (`N18`, `N22`); a linear sum (`E41`); the
wildcard (`N15`); the typed library (`LE56`).

**Verdict:** a real delta, items 1 to 8.

## 4. The shapes

Three forks the tree does not settle: what crosses the lowering, how an erased
index reaches the lower level, and what a carried claim the lower walk cannot
meet does. A fourth, what an unproved access does, `E346` settles (§5
question 6).

### What crosses

#### Shape B: boundaries carried, bodies re-derived
- **Form:** the lowering translates each upper refinement at a signature seat
  (a parameter, a result, a prim's result, a constructor field) into `E346`'s
  `tt-rng`, its symbolic facts re-keyed from de Bruijn levels to lowered
  positions, and each carrier's value index into a capacity reference. Body
  facts are re-derived by `E346`'s walk, which mirrors the kernel's (F5 for
  `E10`'s narrowing, F4 for `E275`, F11 beyond either). DTAL's state type at
  each label (FD-214).
- **Costs:** the translation in `compile-front.chiral` and `compile-back.chiral`;
  a weakening step (fork 3).
- **Forbids:** a fact the kernel derived in a body by a rule the lower walk
  lacks; that access stays open and the census names it.

#### Shape W: a witness per seat
- **Form:** the kernel writes into the elaborated term the `Constraint` it
  proved at each refined seat, and the lowering emits each as a checked
  assertion.
- **Costs:** a kernel output form and a second carrier beside the signatures.
- **Forbids:** nothing B permits, and permits nothing B forbids: `entails` is a
  syntactic subset (`lib/typing/refine.chiral:93-105`), so a witness the lower
  walk cannot derive it cannot check either. `LE64` rejected a per-access
  proof object for the cost of a second carrier beside a walk that already
  holds the facts (`LE64.md:305-311`), the cost W pays here.

#### Shape L: local facts only
- **Form:** nothing crosses; the lowering proposes every access and `ck-fn`'s
  walk keeps what it proves from facts inside the function.
- **Costs:** the proposal and the settle step.
- **Forbids:** every fact crossing a call: each index arriving as a parameter,
  each capacity, each result. Every pattern of the fixture table but a guarded
  constant stays open. It forbids the row's subject.

#### Shape D: trust the upper proof
- **Form:** the lowering writes proved where the kernel proved, and nothing
  re-checks. CompCert's stance (`COMPCERTCACM:323`, `LE64.md:216-226`).
- **Forbids:** the check the row names, and contradicts `E346` question 10
  (`LE64.md:383`).

### How an erased index reaches the lower level

#### Shape G1: a ghost register
- **Form:** an erased `I64` binder that a carried fact or capacity names keeps a
  register at the lower level, typed `tt-ghost`: a parameter appended after the
  kept ones, passed at calls in ghost seats after the kept arguments, defined
  in a body only by `i-const` at `tt-ghost`, by `i-ghost`, or by `i-gcopy`
  from a kept `I64` register, readable only as a fact's key, a
  capacity's reference or a ghost argument. `erase` drops ghost parameters,
  ghost arguments, ghost constants and ghost copies. DTAL's index variable
  (`DTAL:145`, `:173`), erased as DML's and F\*'s are. A ghost is numbered
  outside the SSA registers and never counted in a TFn's `nregs`, and the
  EN-14 placeholder keeps its register, its `i-const` and its seat in
  `outline`'s arguments: a register number is a frame slot
  (`lib/lowering/mach/mach.chiral:33`, `lib/lowering/mach/emit-core.chiral:546-552`), and the placeholder's own definition moved the
  blob 806,827 to 807,767 bytes (`docs/definitions/status-ledger.md:98`, `40e8726`), so a ghost that
  took the placeholder's place or a fresh SSA number would move bytes.
- **Costs:** a `TalTy` arm; ghost seats in `talsig`, `i-call` and the walk; an
  `erase` rule; a second register counter; the `i-ghost` arm in every walk
  over `Instr`; the call-site translation of a `q=0` argument (the caller's own
  ghost to itself, a kept variable to a ghost copy of its register, a literal
  to a ghost constant, any other term to a fresh ghost with no fact).
- **Forbids:** a ghost read by emitted code, by construction and by a judge.

#### Shape G2: an index type
- **Form:** no ghost; `(refine I64 (>= 0) (< n))`, `n` the index of the carrier
  at position `k`, lowers to `tt-ix k w`, a slot index of that carrier.
- **Forbids:** every fact against `n` of another form (`(<= n)`, `(>= n)` at a
  grow), every bound naming a second carrier's index (`t2-gen`), and every
  capacity passed without an index beside it.

#### Shape G3: materialize the index
- **Form:** a capacity the lower level needs becomes a run-time `w` value.
- **Forbids:** quantity erasure for that binder (`docs/banks/erasure.md:78`)
  and moves emitted bytes at every call.

### What a carried claim the lower walk cannot meet does

#### Shape S1: weaken to what the lower walk proves
- **Form:** before `ck-fn` admits the image, a settle step walks every lowered
  function; each refined parameter some call cannot meet, each refined
  result some return cannot meet, and each refined constructor field some
  construction cannot meet, loses the facts that failed; the walk repeats
  until nothing weakens; then each access keeps `bx-proved` only where the last
  walk accepted it. A parameter of a function with a caller outside the image
  (the entry, a function used as a value, a dispatcher arm, or a function
  `N8` leaves unchecked) is weakened to its base first. Only weakening, over a
  finite set of facts, so it ends.
- **Costs:** a walk per round; the census reports the rounds.
- **Forbids:** nothing a sound check permits.

#### Shape S2: refuse the compile
- **Form:** a carried claim the lower walk cannot meet is a compile error.
- **Forbids:** programs the kernel accepted, wherever the lower walk is weaker
  than the kernel, against `:762`'s "nothing refused outright".

#### Shape S3: specialize per caller
- **Form:** a callee is cloned per set of facts its callers prove.
- **Forbids:** nothing; moves emitted bytes and grows the image per fact set.

## 5. The call

- **Chosen:** Shape B with Shape G1 and Shape S1. B carries what the kernel
  states at every seat and re-derives the rest in the walk `E346` already
  runs, so one domain and one entailment serve both levels; W adds a carrier
  that can check nothing B cannot; L and D forbid the row's subject. G1 is the
  only form that holds a bound against an erased index of any shape, and the
  binder already holds a slot in the env as EN-14's placeholder
  (`lower.chiral:442-452`), beside which the ghost sits; G2
  holds one pattern of the fixture table and G3 spends run time on a value the
  type erased. S1 keeps every accepted program accepted and moves no byte; S2
  refuses programs the kernel proved, and S3 moves bytes.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What crosses | RESOLVED: Shape B | above; `:775` keeps the checker one walk, and B adds no pass to it; DTAL's declared state at labels (FD-214) |
| 2 | How an erased index reaches the lower level | RESOLVED: Shape G1 | above; `DTAL:145`, `:173`; erased by `erase` as `DMLPOPL99:1903` and `FSTARGHOST:133-134` erase; quantity erasure holds at run time (`docs/banks/erasure.md:78`) |
| 3 | A carried claim the walk cannot meet | RESOLVED: Shape S1 | `:762`, nothing refused outright; FD-175 §1, the producer untrusted, so the weakening is the producer's and `ck-fn` re-checks its output |
| 4 | Which seats carry | RESOLVED: a def's parameters and results; a prim's results for the names `load-extern-buf` fixes, every other prim's result and every prim's parameters lowered as their base; a constructor field's interval, its symbolic facts dropped, installed at a branch bind only for a data type no prim's result reaches (T3); a carrier's value index at a parameter or result; an `outline`d block's parameters, taken from the binders it receives. A carrier's element type is not carried (question 5). A `lc-ann` is not carried | a prim's parameter requirement guards a `(cat B)` routine the kernel already checked the call against, and dropping a requirement adds no proved mark; a prim's result is the extern's trust root moved down, the trust `load-extern-buf` already holds (`buf.chiral:26-30`) and no other extern's declaration holds; a cell a prim returns was built by hand code no checker reads, and one such cell already breaks its field's refinement (T3), so its field intervals are not trusted; a field's symbolic fact names registers of no scope at a bind; an annotation adds a fact the walk could not check (question 1's Shape W reason); `outline` passes the binder env (`lower.chiral:442-452`), whose registers still hold their entry values at the split, so F7 meets their carried types |
| 5 | A carrier's element refinement (`t2-gen`, `t1`) | RESOLVED: not carried; an element read takes no fact, and the access it feeds is proved only from facts the walk derives | handles are unrestricted (`buf.chiral:10`) and a generic callee holds the element as `tt-word`, which `tal-ty=?` meets with anything (PRB-74, `check.chiral:68-77`); a write through an alias typed at `tt-word` would break a fact another alias holds, where the kernel's guarantee rests on the element being one type across aliases. Reopened by `enforcement/N15`'s repair; `lowering-and-emit/LE71` |
| 6 | What an access the walk cannot prove does | RESOLVED: it stays `bx-open`: before `N19` it accesses as today, after `N19` it traps; the census lists it with the reason the walk gave | `E346` question 2 (`LE64.md:375`), `:98` (D), `:762` |
| 7 | The capacity and the length word | RESOLVED: two ties. `E346`'s `r ~ len(p)` stays the length word; a capacity tie `p ~ cap(g)` is static, set at entry from a carried parameter, at a prim result from its carried type, and never by an instruction reading memory. A4 proves against the capacity by each carrier's extent law | a cell's allocation never changes after its constructor (`buf-grow` returns a new cell, `buf.chiral:44`), so a capacity fact holds for every alias forever; the length word moves only on a `Bbuf` (`buf.chiral:64`); `bbuf-put` is legal below the capacity (`:60`), which E259's types state, so proving against the capacity is proving the access the program is allowed |
| 8 | The extent law | RESOLVED: `Buf`, `Arr`: a cell of capacity `c` holds `c` slots of 8 bytes past the length word; `Hbuf`, `Harr`: `c` slots of 2; `Bbuf`: `c` bytes. Trusted, with the ten externs whose result is an indexed carrier (`buf-new`, `buf-grow`, `buf-snapshot`, `buf-from-arr`, their four `hbuf-` forms, `bbuf-new`, `bbuf-grow`) and the two seal exits answering an indexed carrier (`seal-arr`, `seal-harr`, through the exit prims of `compile-back.chiral:68-70`) as trust roots until `LE56` types the library | `nb-buf-new` allocates `n` shifted left by 3, `nb-hbuf-new` by 1, `nb-bbuf-new` `n` (`bytes.chiral:900-921`); `load-extern-buf` fixes each extern's type (`buf.chiral:26-30`). Once `LE56` makes the library typed blocks, each producer's result capacity is a carried result its block proves (`E346` step 6), and connector J meets the block's declared result against the lowered upper result by `tal-sub?` where it compares by `tal-ty=?` today (`LE56.md:420-431`): the join `LE64` question 15 handed to this row (`LE64.md:388`). Before `LE56` no J exists |
| 9 | A symbolic result | RESOLVED: carried; a result fact naming parameter position `k` is met at `t-ret` only where register `k` holds its entry value (no definition since entry, F8 tracking it), and a caller substitutes its argument at `k`, as F7 substitutes parameters | `E346`'s F7 refused it because register `k` may be redefined before the return (`LE59`, legal redefinition, `docs/arcs/lowering-and-emit-arc.md:700`); the entry-value test closes that and nothing else |
| 10 | Which accesses the lowering proposes | RESOLVED: every access in a lowered function, and `bget` lowered to `i-bget` | the settle step keeps exactly what `ck-fn` proves, so proposing every access proves a superset of proposing the upper-proved ones at the same soundness; `i-bget` and the `bget` prim erase to one node (`erase.chiral:272-274`, `:322`), and `E346` question 3 has a block wanting `bget` proved write `i-bget` (`LE64.md:376`) |
| 11 | `records/author-calls.md:796`, refuse an unprovable `str-sub`, `bslice` or `bget`, or keep its trap in a census residue | DEFERRED(`records/author-calls.md:796`, unreviewed) | `:796`'s subject is `enforcement/N18`'s cell J, the upper checker's verdict on a call (`docs/arcs/parts/enforcement-N18.md:457`); this element's lower walk is not that checker, and the forms, the walk and S read the same under each option. S never refuses: a demoted access was either proved by the kernel, so its demotion is the lower walk's incompleteness and this element's census residue, or not proved by the kernel. Before `N18` builds no upper check of `bget`, `bslice` or `str-sub` exists and every option leaves such a call compiling, its lowered access open unless the lower walk proves it; after `N18`, `:796` decides upstream whether the call compiles at all. Two things depend on the answer: the owner column of an unproved upper call's census row, and, under (a) or (c), the unguarded-`bget` demoted row of §6, which `N18`'s build turns into its own refusal row |
| 12 | Where the settle step and the check sit | RESOLVED: after `opt-tfns` over the whole pool, before `filter-erasable` (`compile-back.chiral:260-283`), then `ck-fn` on the shipping path (N8), then erase | `fold` changes instructions, so a mark judged before it would be judged on other code; the fixpoint needs every call site, so it runs over the pool |
| 13 | E1 | RESOLVED: E1's admitted set grows from `LE56`'s B5 labels to every lowered function `ck-fn` admitted on the shipping path; a function N8 leaves unchecked holds no proved mark | `LE64.md:470-471`; the settle step demotes every mark in a function outside N8's check, among them the outlined blocks PRB-70's comment counts (`compile-back.chiral:239-249`) |
| 14 | Speculation past a branch a fact rests on | DEFERRED(`records/author-calls.md:656`, unreviewed) | as `E346` question 14 (`LE64.md:387`) |
| 15 | A proved call into a checking library routine (`str-sub`, `bslice` once `N18` refines them) | DEFERRED(`lowering-and-emit/LE72`) | no lowered access exists at a call; the shed is a library entry with refined parameters and no internal check, which needs `N18`'s carrier, `LE56`'s typed library and `E176` |
| 16 | Order | RESOLVED: after `E330`, `E346` steps 1 to 3 and `enforcement/N8`. Two steps: the carried types, ghosts and the weakening with every access still open; then the proposal, `bget` as `i-bget`, A4, F10's entry-value test and E1's widened set | the blocking condition of the row; carried types put F7 obligations into lowered code, and N8's check would refuse a caller the weakening has not met, so the weakening lands with the types; step 2's marks need E1's set, which is N8's. `tck-fn-acc` is built here where `E346` step 5 has not landed (§5a step S), so `LE56` does not block this element |

No question is the author's.

### 5a. The design, specified

**Forms**, beside `E346`'s:

- `TalTy` gains `(tt-ghost)`. `tal-sub?` meets `tt-ghost` with `tt-ghost` alone,
  in either direction, the wildcard `tt-word` included; `tal-ty=?` gains a
  `tt-ghost` arm answering false against everything, as `E346` gives its two
  arms (`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md:75`).
- `Instr` gains `(i-ghost (dst I64))`, a ghost with no value and no fact;
  `erase` drops it with the ghost constants, in `erase-instr-onto` beside
  `E265`'s transparent drop (`erase.chiral:311-313`).
- `Instr` gains `(i-gcopy (dst I64) (src I64))`: ghost `dst` takes the value
  kept register `src` holds, for the checker alone. It is the one form by
  which a kept value reaches a ghost seat, and it reaches it as a ghost
  register, so every source at a ghost seat is below 0 and `erase`'s filter
  by number stays complete. `erase` drops it with `i-ghost`; `uses-instr`
  counts no use of its source, so no copy keeps a value alive, and `dead`
  (off the shipping path, `compile-back.chiral:229-237`) rewrites a copy
  whose source it finds unused to `(i-ghost dst)`, so no copy names a
  dropped register. Why3's rule: "a ghost
  `GHOSTCAV14:66 "expression can use regular values and its result can be used in program annota-"`,
  and its example binds a regular parameter to a ghost reference,
  `GHOSTCAV14:161 "and assigns it to a ghost"`.
- **Ghost registers** are numbered from a counter of their own in `St`, in a
  range disjoint from the SSA registers (negative ids, the SPEC to confirm),
  so no ghost enters a TFn's `nregs`, which sizes the frame
  (`emit-core.chiral:546-552`), and no SSA register is renumbered. A TFn's
  `params` lists the kept parameters, then its ghost parameters; at entry kept
  position `k` reads as register `k` (`E346`'s F6) and ghost parameter `j` as
  that function's `j`-th ghost register. `erase-fn-code` counts only the kept
  parameters into `nparams` (`erase.chiral:503-506`) and `erase` drops every
  ghost source from an `i-call`, so `E334`'s records, instantiated at a label's
  `nparams` (`docs/elements/specs/E334-calling-convention-on-functions-type-SPEC.md:324`),
  never place a ghost at a register or a stack word, and `E301`'s placement
  never sees one. The EN-14 placeholder stays as built: its register, its
  `(i-const d (tt-word) 0)` (`lower.chiral:461`) and its seat in `outline`'s
  arguments.
- A carrier's index argument inside `tt-data` becomes `(tt-ix (i TalIx))`,
  `TalIx := (ix-pos (k I64)) | (ix-capof (k I64)) | (ix-const (v I64))`: the
  value at parameter position `k`, the capacity of the carrier at position `k`
  (the seal exits, which retype one cell), or a constant. `tt-ix` appears only
  at a carrier's index argument in a signature. `tal-sub?`: a carrier with
  `tt-ix` meets the same carrier with `tt-word` there (the capacity
  forgotten); `tt-word` meets no `tt-ix` (a capacity forged); two `tt-ix` meet
  after the callee's positions are substituted by the caller's registers when
  they name one register, or two references (registers or constants) whose
  facts each pin the same `[v, v]`. `tal-sub?` decides a carrier's index
  arguments itself before it delegates, and `tal-ty=?` gains a `tt-ix` arm
  answering false against everything, so `targs=?` never carries a `tt-ix` to
  `tal-ty=?`'s `tt-word` left arm, which answers true for any right side
  (`check.chiral:68-77`). In a body the walk holds a carrier's register at its
  `tt-word` form and keeps the capacity in the tie table (C1, C2), as `E346`
  keeps `tt-len` there; a call argument and a return meet a `tt-ix` seat
  through that table (F7c, F10c). `E346`'s S4 refusal of a refined type inside
  `tt-data` (`E346-checked-proof-each-index-at-SPEC.md:75`) stands for every
  other argument: `tt-ix` is exempt only because `tal-sub?` decides it first,
  and an element stays unrefined (question 5).

**The translation** (untrusted; `compile-front.chiral` and
`compile-back.chiral`):

| rule | upper | lowered |
|---|---|---|
| T1 | `(refine I64 atoms)` at a def's parameter or result | `tt-rng c`, `c` the kernel's `Constraint` for the atoms with each symbolic key re-keyed from its level to the lowered position of that binder; a fact naming a binder with no lowered position or ghost is dropped |
| T2 | the same at a prim's result; at a prim's parameter | `tt-rng` as T1 for a name `load-extern-buf` fixes (`buf.chiral:26-30`), the base for every other prim until `LE56` types its block; the base |
| T3 | a constructor field `(refine I64 atoms)` | `tt-rng` of its interval, symbolic facts dropped; `i-con` checks the argument by `tal-sub?` and a branch bind installs the interval, only for a data type no prim's result type reaches (itself or through a field's type); a cell the hand library builds is checked by no one, and `nb-wait-end` builds `signaled` from the status word mod 128 (`sys.chiral:3113-3114` at HEAD) against a field refined `(< 64)` (`lib/runtime/proc.chiral:79`) |
| T4 | a carrier's `I64` index argument `n` (`kval-index?` true) at a signature seat | `tt-ix (ix-pos k)` where `n` is the binder at lowered or ghost position `k`; `ix-const v` for a literal; `tt-word` for any other term |
| T5 | an erased `I64` binder that T1, T3 or T4 names | a ghost parameter appended after the kept parameters, in binder order |
| T6 | a call's argument at a callee's ghost position | a variable whose binder holds a ghost: that ghost; a variable whose binder is kept at `tt-i64`, register `r`: `(i-gcopy g r)`; a literal through `(i-const g (tt-ghost) v)`; any other term through `(i-ghost g)`, among them an erased binder with no ghost, whose register is the EN-14 placeholder holding 0 and not the binder's value. Every ghost argument is a fresh ghost `g` or the caller's own, never a value register (G1, `tal-sub?`) |
| T7 | `outline`'s block | its parameters take the binders' carried types, ghosts appended; the call passes them |
| T8 | the entry, a def used as a value, a dispatcher arm | every parameter at its base before the settle step starts |
| T9 | a function `N8` leaves unchecked | treated as outside the image: each callee parameter it passes, its own results, and each field it constructs fall to their base, and its accesses stay open (step S.4), since no `ck-fn` verdict covers a seat it meets |

**The walk**, extending `E346`'s in `check.chiral`, each name `tck-`-prefixed:

| rule | fact |
|---|---|
| G1 | a `tt-ghost` register is read only as a ghost argument at a ghost seat, as a symbolic fact's key, or as a capacity reference; any other operand use is refused naming the instruction |
| G2 | `(i-const g (tt-ghost) v)`, which T6 writes for a literal, gives `g : [v, v]` (F1), true of the upper index it names; `(i-gcopy g r)`, which T6 writes for a kept variable, is accepted only where `r` is no ghost and holds `tt-i64` or `tt-rng` (a `tt-word` register, the EN-14 placeholder among them, is refused), and gives `g` the interval `r` holds and the alias `g = r` in the tie table; `(i-ghost g)`, which T6 writes for any other term, defines `g` with no fact |
| C1 | at entry, a parameter `p` at a carrier type with `tt-ix (ix-pos k)` gives `p ~ cap(r_k)`; with `ix-const v`, `p ~ cap(v)` |
| C2 | an `i-prim` or `i-call` result at a carrier with `tt-ix` gives the destination's capacity, positions substituted by the caller's argument registers, `ix-capof k` copying the capacity tie of argument `k` |
| C3 | F8 drops every capacity tie naming a redefined register, on either side, and every alias `g = r` whose `r` is redefined; `g` keeps the interval it took, the value at the copy |
| A4 | an access marked `bx-proved` into `p ~ cap(c)`, width `w` the form's (1 for `i-bget`, `i-bput`; `sw16` 2; `sw64` 8), is accepted when the index holds `lo >= 0` and either `(s-lt, r)` with `c` the register `r`, or a constant ceiling below a constant floor of `c`; the extent law of the carrier named by `p`'s type supplies the bytes. A4 stands beside A2 and A3, and an access passes when any of them accepts it |
| F7c | an `i-call` argument at a callee's carrier seat with `tt-ix` is met only where the argument register's capacity tie names the seat's reference, positions substituted by the caller's argument registers (ghosts included, a ghost under an alias `g = r` read as `r`), under the pinned equality of `tal-sub?` above; a register with no tie fails the seat |
| F7k | at F7, F7e and F10, a seat's symbolic fact `(op, k)` whose key substitutes to a register or ghost pinned `[v, v]` is met as the constant atom `(op, v)` against the argument's interval, as the kernel's atom collapses at a concrete index (`docs/banks/erasure.md:127-133`); a ghost from `i-ghost` pins nothing. At F7, F7c, F7e, F7k and `tal-sub?`'s `tt-ix` substitution, a ghost argument under an alias `g = r` substitutes as `r`, so a caller's fact `(s-lt, r)` meets a seat's `(< n)` at the ghost position |
| F10e | a result's symbolic fact naming position `k` is met at `t-ret` only where register `k` is undefined since entry |
| F10c | a result at a carrier with `tt-ix` is met at `t-ret` only where the returned register's capacity tie names the reference, a position read as its entry register under F10e's test |
| F7e | a caller substitutes its argument at `k` into a callee's symbolic result fact, as F7 substitutes parameters |
| F3e | `i-con` meets each argument to a `tt-rng` field by `tal-sub?`; a branch bind installs the field's interval after F8 |

⚑ *Revisit 2026-11-19 (`records/lowering-and-emit.md` LE-24), trigger the
`E363` SPEC §2 (`docs/elements/specs/E363-upper-refinements-carried-into-lowered-SPEC.md:68`): T6 read
"a variable's register or ghost" and G2 named two definitions, while
`tal-sub?` refuses a value at a `tt-ghost` seat and `erase` drops a ghost
source by its number alone (`erase.chiral:306-310`), so a kept register passed
there could not be met and would survive into the call's arity. Taking such a
call as `i-ghost` loses no proof at HEAD `1598af9c`: the defs with a ghost
position are `mem-put-checked` (`lib/memory/mem-linear.chiral:26-28`, no call
site), `t2-get` and `t2-gen` (`tools/test/samples/e259/t2_carried.prog:6`,
`:8`, whose two calls at `:18-19` pass literals), `rd`
(`tools/test/samples/e278/r4.chiral:3`, no call site) and `need0` (twelve
`e279` fixtures at `:4`, no call site), so zero call sites pass a kept
variable at a ghost seat. It loses every proof of the idiom
`mem-linear.chiral:21-23` names, generic code threading a `{< n}` offset: a
chain of capacity-generic callees bottoms out at a literal or a run-time
capacity, and S weakens a callee's one signature, so a single caller passing a
run-time capacity demotes the callee's accesses for every caller. `i-gcopy`
carries the variable's facts at no byte.*

**The settle step S**, in the compiler between `opt-tfns` and
`filter-erasable`, outside the trusted base:

1. Write every access `bx-proved` (step 2 of §6; step 1 writes them open).
2. Walk every function with `tck-fn-acc`, the per-access summary `E346`'s SPEC
   places in its step 5 because its first reader was there
   (`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md:82`); this
   element reads it before `LE56`, so it builds that entry where step 5 has
   not landed, with the per-seat verdicts at calls and returns beside it.
3. Weaken each callee parameter a call failed, each result a return failed,
   each constructor field an `i-con` failed, and, once `E319` lands, each
   continuation entry a jump failed, dropping the facts that failed; a
   failed `tt-ix` falls to `tt-word`. Repeat from 2 until a round weakens
   nothing. Each round removes at least one fact or index reference from a
   finite set, and no step adds one, so S ends; a mark is no fact (no rule
   F1 to F12 reads an access's verdict), so step 4's demotions change no fact
   the last walk used.
4. Rewrite each access the last walk did not accept to `bx-open`, and every
   access of a function N8 does not check (T9).
5. Record per function the accesses proved, the accesses demoted with the
   failed half, the seats weakened, and the rounds.

`ck-fn` on the shipping path then checks the settled image; a refusal there is
a defect of S and fails the compile closed. **No emitted byte moves:** ghosts,
ghost arguments, ghost constants and ghost copies erase to nothing, ghost registers sit
outside `nregs` and the SSA numbering, so every frame and slot is today's, the
EN-14 placeholder keeps its `i-const` and its `outline` seat, `nparams` counts
the kept parameters alone, a capacity is a checker fact, both marks emit
today's access until `N19`, and `bget` and `i-bget` erase to one node.

**Judges at emit:** E1 with its admitted set widened (question 13); G-judge, no
erased instruction names a register the TFn typed `tt-ghost`.

### 5b. Position sweep

An access indexes a cell: [[banks/attack-position]] Shard 6
(`docs/banks/attack-position.md:131-134`), with `LE64` §5b's rows
(`LE64.md:487-503`). Each class is answered for what this element adds; a
class `E346` answers unchanged is cited to its row.

| class | CWE (`CVCWECSV`) | today at `file:line` | held by |
|---|---|---|---|
| an index not validated against its table | 129 (`:112`) | every lowered access open, and the lowering drops the kernel's proof (`compile-front.chiral:99`) | type: A2 to A4 on every proposed access; S demotes what fails; `ck-fn` re-checks the settled image |
| a range compared with no minimum | 839 (`:675`) | none at the lower level | type: A4 demands `lo >= 0`, as A2 and A3 do |
| a read or write past either end | 125 (`:108`), 787 (`:639`) | `bget` past its cell is SIGSEGV (`docs/arcs/enforcement-arc.md:573`) | type: A4 against the capacity by the extent law; gate rows at `c - 1` accepted and `c` refused, per carrier |
| off by one at the bound | 193 (`:168`) | none | type: `LE64` §5b's row; A4 takes `(s-lt, r)` alone |
| an offset that wraps before the comparison | 190 (`:165`), 680 (`:578`) | `P6.md:358` | construction: F11 as `E346` builds it; A4 computes no product, the extent law scaling a capacity the type fixes |
| an unsound range transfer | 190 (`:165`) | `E275`'s rules, Phase 72 | gate: the transfer is `E346`'s; T1 re-keys and copies a `Constraint`, and a re-key mutant (position off by one) reddens its row |
| an index read under speculation | 1342 (`:922`) | no barrier under `lib/lowering` | limit until `records/author-calls.md:656` (question 14) |
| a secret index used as an address | 208 (`:182`) | none | limit: `LE64` §5b's row; a carried fact changes no timing |
| a handle that is an integer at a cell's type | 843 (`:678`) | PRB-74 (`check.chiral:68-77`) | type: `tt-word` meets no `tt-ix`, so no capacity is read off a wildcard; A1 as `E346` |
| an element fact broken through an alias | 843 (`:678`) | handles unrestricted (`buf.chiral:10`); a generic callee holds an element at `tt-word` | construction: no element refinement is carried (question 5); `lowering-and-emit/LE71` after `N15` |
| a capacity claimed for a cell with a smaller allocation | 787 (`:639`), 345 (`:303`) | none | type: a capacity is set only at entry from a carried parameter every caller met (C1, F7), at a trust-root producer (C2, question 8), or copied from one cell to its retyping (`ix-capof`); `tal-sub?` forges none from `tt-word`; never read from memory |
| a length word written below a legal access | 787 (`:639`) | `bbuf-used` lowers it (`buf.chiral:64`, `lower.chiral:240`) | type: A4 proves against the capacity, which no write moves; the lowering's `bbuf-used` write at `-1` fails A3 and A4 (`lo >= 0`) and stays open; the note on `N19` for its trap (`docs/arcs/enforcement-arc.md:573`) |
| a fact a callee assumes that some caller never proved | 345 (`:303`), 20 (`:12`) | none | type: F7 at every call, `ck-fn` on the settled image; T8 bases every parameter with a caller outside the image, T9 every seat a function `N8` leaves unchecked meets; S weakens what a call fails |
| a symbolic result naming a redefined parameter | 367 (`:322`) | none | type: F10e's entry-value test; a mutant dropping it reddens its row |
| a ghost read by emitted code | 457 (`:392`), 665 (`:566`) | the placeholder holds 0 and travels through `outline` (`lower.chiral:442-452`) | type: G1 refuses a ghost operand, and G2 refuses a ghost copy of a `tt-word` register, so no ghost takes the placeholder's 0 as a fact; construction: `erase` drops ghosts and ghost copies; gate: the G-judge over the image and the corpus byte comparison |
| a ghost passed at a value seat, or a value at a ghost seat | 704 (`:598`) | none | type: `tal-sub?` meets `tt-ghost` with `tt-ghost` alone, `tt-word` included; `tal-ty=?`'s `tt-ghost` arm answers false; a kept value reaches a ghost seat only through `i-gcopy`, as a ghost register `erase` drops by its number |
| a ghost that reaches a register, a frame slot or the calling convention | 665 (`:566`) | the placeholder is an SSA register with a frame slot (`lower.chiral:461`, `emit-core.chiral:546-552`) | construction: ghosts numbered outside `nregs`, dropped before `nparams` and from every call's sources, so `E334`'s records never place one; gate: the corpus byte comparison and a def with an erased capacity and an `outline`d case byte-identical |
| a field interval a cell's builder never proved | 345 (`:303`) | `nb-wait-end` builds `signaled` from the status word mod 128 against a field refined `(< 64)` (`sys.chiral:3113-3114`, `proc.chiral:79`) | construction: a branch bind installs no interval for a data type a prim's result reaches (T3); T9 for fields an unchecked function builds |
| a fact outliving its register | 367 (`:322`) | none | type: F8, C3 for capacity ties |
| a proof mark no checker verified reaching bytes | 345 (`:303`) | PRB-70 | gate: E1 with the widened set; S demotes every mark outside N8's check |

**For [[bug-classes]]**, four classes the register may lack: a ghost value read
at run time; a carried claim an unseen caller never proved; an element fact
broken through an alias typed at the wildcard; a length word moved below an
access the type allows, so a check against it refuses a legal access.

## 6. The mint packet

- **Elements:** one. The translation, the ghosts, the capacity tie with A4 and
  the settle step constrain each other: a carried parameter with no weakening
  breaks N8's check, a ghost with no `erase` rule moves bytes, a capacity with
  no A4 proves nothing, and a proposal with no settle step reaches `ck-fn`
  unproved.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **Upper refinements carried into lowered code**: the lowering translates each refinement at a def's parameter or result, a loader-fixed prim's result and a constructor field's interval into E346's tt-rng re-keyed to lowered positions, each carrier's value index into tt-ix, and each erased I64 index a carried fact names into a tt-ghost register numbered outside the frame that erase drops before nparams; ck-fn's walk ties a handle to its capacity and A4 proves an access against it by each carrier's extent law; a symbolic result is met at t-ret where its parameter holds its entry value; a settle step after fold proposes every access proved, weakens each carried seat a call, return or construction cannot meet until nothing weakens, bases every seat an unchecked function meets, and keeps bx-proved only where the walk accepted it; bget lowers to i-bget; E1 admits every function ck-fn checked on the shipping path; no emitted byte moves | law | DTAL's index variables kept at the assembly level and its Xanadu compiler (DTAL); DML's index erasure (DMLPOPL99); F*'s erased ghost code (FSTARGHOST); type-preserving translation to TAL (TALTR); FD-15, FD-26, FD-64, FD-175, FD-214 | PAPER | records/author-calls.md:98's shed half for lowered code: an index the kernel proved in range reaches chirality lower with the facts that prove it, is re-proved by ck-fn, and sheds N19's check there; nothing the kernel accepted is refused (:762). Designed by lowering-and-emit/LE68 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Upper refinements carried: T1 to T9 in compile-front.chiral and compile-back.chiral (tt-rng at signature seats, tt-ix for carrier indices, tt-ghost parameters and ghost arguments in their own register range, constructor-field intervals, outline's carried binders, the entry, escaping defs and unchecked functions' seats at base); G1, G2, C1 to C3, A4 with the extent law, F7c, F7k, F10e, F10c, F7e, F3e in check.chiral beside E346's walk; the settle step between opt-tfns and filter-erasable; bget as i-bget in lower.chiral; ghost drop in erase.chiral; E1's admitted set from N8; a G-judge and a per-function census | lowering-and-emit/LE68, records/author-calls.md:98, :762 | SH |`
- **The gate**, a new phase numbered at SPEC, every judgment native, every row
  a run mutant:
  - **Proved rows** (settled `bx-proved`, `ck-fn` admits, run exits 42):
    `bbuf-fill-from`'s `bbuf-put` (a `w` capacity, guarded) and its `bget`
    (guarded by `blen`, as `i-bget`); `go` of `w3_bbuf_rmw.prog`'s pattern;
    `t2-get`'s pattern (a `q=0` capacity through a ghost and a carried
    parameter); `t9_refined.prog`'s pattern (a constant capacity from
    `buf-new`); `t1_table_index.prog`'s `arr-get` at 3 (a seal exit's
    `ix-capof`); a `Bbuf` write at an index past `bbuf-used` and below the
    capacity (A4 against the capacity where A2 against the length word fails);
    a callee taking `n` at position 0 and returning an index `(s-lt, 0)`,
    its caller passing `blen` of a cell and indexing that cell with the result
    (F10e, F7e); a constructor field at `[0, 255]` indexing a cell made at 256
    (F3e); a recursive call passing a carrier on to its own `tt-ix` seat
    (F7c); a literal index and a literal capacity passed to `t2-get`'s
    pattern (F7k); a caller with a run-time capacity, `(w n I64) (Bbuf s n)`
    guarded by `(<i i n)`, passing `n`, the cell and `i` to `t2-get`'s pattern
    over `Bbuf` (G2's copy, F7 and F7c through the alias), the callee's access
    proved and its parameters unweakened.
  - **Demoted rows** (settled `bx-open`, the census naming the half): an
    unguarded `bget`; an index passed through a dispatcher arm (T8); the entry's
    refined parameter (T8); a callee whose one caller passes an unproved index
    (S weakens the parameter, the callee's access demoted); `t2-gen`'s element
    read used as an index (question 5); the lowering's `bbuf-used` write at
    `-1`; a field indexed after a construction S could not meet (the field
    weakened); a field of a data type a prim returns (T3); a callee whose one
    caller is a function `N8` leaves unchecked (T9).
  - **Refuse rows**, hand-built TFns through `ck-fn`, each naming its rule: a
    ghost read by an `i-prim` (G1); a ghost at a value seat and a value at a
    ghost seat (`tal-sub?`); `tt-word` at a `tt-ix` seat; `Buf` at `ix-const
    4` passed where the seat substitutes to a register pinned at 8; a capacity
    tie used after its register is redefined (C3); an alias `g = r` used at a
    seat after `r` is redefined (C3); a ghost copy of a ghost (G1); a ghost copy
    of a `tt-word` register (G2); A4 at index `c`; A4 at width
    8 over a `Bbuf` capacity (the wrong extent law); a symbolic result naming a
    parameter redefined before `t-ret` (F10e); an `i-con` argument outside a
    field's interval (F3e); a proved access in a function N8 did not admit
    (E1); a carrier argument with no capacity tie at a `tt-ix` seat (F7c); a
    ghost from `i-ghost` met as a constant (F7k).
  - **Image rows:** the G-judge refuses an `NFn` naming a ghost; every corpus
    ELF of `tools/test/samples/e39/corpus.tsv` byte-identical to step 0, and
    a def with an erased capacity and an `outline`d case byte-identical (the
    placeholder kept, no ghost in `nregs` or `nparams`); the build rule
    converges at `C1 == C2`.
  - **Census:** per function proved, demoted with the half, weakened seats and
    rounds, printed for the corpus and the self-compile and pinned; the
    self-compile's settle time measured beside requirement 7's figures, no bar
    set.
  - **Mutants:** S keeping a mark the walk refused (N8's check refuses, the
    compile fails closed); S skipping the weakening (N8 refuses a caller); T8
    skipped for the entry; `erase` keeping ghost arguments (corpus moves,
    G-judge); T1's re-key off by one position; T4 writing `ix-pos` of the wrong
    binder; G1 admitting a ghost operand; `tal-sub?` meeting `tt-word` to
    `tt-ix`; C3 dropped; A4 reading the length word for a `Bbuf`; A4 taking
    every carrier at width 1; F10e dropped; F3e unchecked at `i-con`; E1's set
    holding every label; `bget` left as an `i-prim` (its proved row demotes);
    ghosts drawn from the SSA counter (corpus moves); the placeholder replaced
    by the ghost (corpus moves); F7c accepting an untied register; F7k
    pinning an `i-ghost`; T9 skipped (N8 refuses a callee's caller, or E1);
    T6 writing `i-ghost` for a kept variable (the run-time capacity row
    demotes and S weakens the callee); T6 copying the EN-14 placeholder (G2
    refuses, the compile fails closed); `erase` keeping a ghost copy (corpus
    moves, G-judge); C3 keeping an alias past its source's redefinition.
- **Size:** about 845 lines of compiler code: the translation T1 to T9 about
  250 (the type peel 120, ghost parameters and call-site ghost arguments 80,
  prim results, fields and `outline` 50); ghost forms, the ghost counter and
  `erase`'s drop 80; the walk's additions about 295 (G1, G2 60, C1 to C3 and
  A4 with the extent law 120, F7c and F7k 35, F10e, F10c and F7e 50, F3e 30);
  the settle step 170, with `tck-fn-acc` 40 where `E346` step 5 has not
  landed; `bget` as `i-bget` 10; E1's set 10; the G-judge 30; and the census
  90, outside the compiler and the 845. ⚑ *DESIGN audit 2026-11-19: read
  "about 820", whose parts summed to 760 without the census.* ⚑ *Revisit
  2026-11-19 (LE-24): read 835 and G1, G2 50, before `i-gcopy`'s alias.* The gate about
  740 (fixtures 350, judge and script 260, mutants 130). The basis:
  `E346`'s counts for the walk it extends (`LE64.md:574-582`), `compile-front.chiral`'s
  peel at `:60-130` and `build-binders` at `lower.chiral:454-466`.
- **The trusted checker's growth:** the walk's additions, about 295 lines, join
  `check.chiral`, and the extent law
  joins the trust roots `load-extern-buf` already fixes, with the ten producers and two exits of question 8. No field interval
  and no other extern's result joins them (T2, T3). The translation, the
  settle step and the census stay outside: a wrong translation weakens or
  fails a seat, which S absorbs or N8 refuses, and never makes a mark `ck-fn`
  did not accept.
- **Steps** in order, each touching `lib/` under the BUILD RULE: (1) the
  carried types, ghosts in their own range, `i-ghost` and `i-gcopy` with `erase`'s drop, T8, T9 and the weakening, every access
  still open, no byte moved; (2) the proposal of every access, `bget` as
  `i-bget`, C1 to C3 with A4, F7c, F7k, F10e, F10c, F7e, F3e, E1's widened set and the G-judge,
  no byte moved. Both after `E330`, `E346` steps 1 to 3 and `enforcement/N8`.
- **Owed rows.** Registered by the session after the design run: **(1)** the
  note on `enforcement/N19` (`docs/arcs/enforcement-arc.md:573`), a `Bbuf`'s
  length word below its capacity at `bbuf-used` and the lowering's own write
  at `-1`; **(2)** `lowering-and-emit/LE71`, a carrier's element refinement
  carried once `enforcement/N15` repairs the wildcard; **(3)**
  `lowering-and-emit/LE72`, a proved `str-sub` or `bslice` call lowered to a
  check-free library entry, blocked on `N18`, `LE56` and `E176`; **(5)** the
  four classes of §5b in [[bug-classes]] (`docs/definitions/bug-classes.md:718-720`
  and the wildcard-alias route). Still owed: **(4)** research: certificate
  translation (Barthe, Grégoire, Kunz, Rezk), pinned with an `FD` row, against
  §5a step S; **(6)** from the DESIGN audit, for the lane owning
  `lib/runtime/proc.chiral`: `signaled`'s field is refined `(> 0) (< 64)`
  (`proc.chiral:79`) while `nb-wait-end` builds it from the status word mod
  128 (`sys.chiral:3113-3114` at HEAD), and Linux's `SIGRTMAX` is 64, so a
  child killed by signal 64 makes a cell its upper type says cannot exist;
  **(7)** in [[bug-classes]], two classes the audit's §5b rows add: a ghost
  reaching a frame slot or the calling convention, and a field interval a
  cell's hand-written builder never proved.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51` (`E330`), `LE52` (`E319`),
  `LE56`, `LE59`, `LE64` (`E346`), `LE71`, `LE72`; `E334` and `E301`, whose
  records and placement see no ghost; [[arcs/enforcement-arc]] `N8` (`E18`), `N15`
  (`E345`), `N18`, `N19`, `N22`; [[arcs/diagnostics-arc]] `L5` (`E176`); `E9`,
  `E10`, `E259`, `E275`, `E279`; `records/findings.md` FD-15, FD-26, FD-64,
  FD-175, FD-214; [[banks/erasure]], [[banks/memory]], [[banks/attack-position]].

Every `E#` named here is minted. `LE56` is a row, designed and blocked on
`records/author-calls.md:788`; `N18`, `N19` and `N22` are rows.
