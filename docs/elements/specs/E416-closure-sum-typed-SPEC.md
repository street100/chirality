---
element: E416
slug: closure-sum-typed
title: "**The closure sum typed**"
design: arcs/parts/lowering-and-emit-LE100.md
status: audited
updated: 2026-11-23
---

# E416 SPEC: **The closure sum typed**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE100.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Citations into `lib/`, `tools/` and `prog/` are read at `b50d046e`; no file this SPEC cites
under `lib/lowering/` differs from `52e59a1f`, where the design audit read (`git diff
--stat 52e59a1f`: `sys.chiral`, `crossing-wraps.chiral` and the manifest moved, none of
them cited). Every count marked *probe* was measured 2026-11-23 on shredtower through
`tools/contain/remote.sh` at HEAD `d6c189e0`, under `contain.sh` at 3072 MB, peak 239 MB:
a census (`e416s-census.prog`) over `prog/compiler.prog`'s blob (1,177,284 B) after
`front-load` and the closure pass at round one, the same census over 500 roots (347 load;
17 blobs fail, 136 stop at `front-load`), and the design audit's model (`le100a-orig.prog`,
`le100a-fix.prog`, `records/probes/session-5ac3cc62-le100-audit.tar.xz`) re-run, which
reproduces the audit's 308 lines byte for byte. Sources and logs are in
`records/probes/session-5ac3cc62-e416-spec.tar.xz`; no ELF is archived. No compiler
generation was built.

## 1. Deliverable

- **After this runs:** a function value lowers to a typed closure. An arrow type lowers to
  `(tt-data #(clo) (d c))`, binary and curried; `DCtor` and `NDCtor` carry a constructor's
  own variable count `nex` and its result index `idx`, its fields over its own variables;
  `i-con` carries the constructor's type arguments; the closure pass states each `#(clo)`
  constructor's scheme and each `#(applyn:n)` as `forall v0..vn. Clo v0 (... (Clo v(n-1)
  vn)) -> v0 -> ... -> vn`; every case arm binds its constructor's variables fresh and
  rigid, unifies its index with the scrutinee's arguments once (first order, occurs check)
  and is checked under the unifier, inside the arm alone; a dead arm is refused, coverage
  runs over the live constructors, a parameter some index fixes is invariant; no `i-cast`
  leaves `tt-word` or an absent argument list at any depth; a case with no expected type
  takes its arms' join, and a construction with no expected type solves its variables from
  its fields. `erase` drops every index and type argument. Phase 208 gates it; Phase 141
  (`E344`) is the compiler-wide acceptance.
- **Chosen shape:** Shape A with A1 and the split unifier (design §5,
  `docs/arcs/parts/lowering-and-emit-LE100.md:259-261`), with the audit's FIXes 1 and 2
  (`:453-463`): the word sink at every depth with the absent list read as the word, and
  `B4`'s join with its construction arms lowered second.
- **The series.** This element lands in one promotion series with `E413`, in the places
  `E413`'s SPEC fixes (`docs/elements/specs/E413-lower-level-type-variables-SPEC.md:291-310`):
  its forms at order 2, its checker at order 4, its closure pass and front as series commit
  b, its lowering, sink and index invariance as series commit c2, promoted once at P2 from
  c2 with `C2 == C3`; commits a, b, c1 and c2 land in one push. Until b lands, `#(clo)`'s
  field variables stay `nt-word` (`E413` K1) and the capture-fields knob keeps its `t-var`
  arm (`E413` step 3).
- **Question 19's word seat is this element's** (`docs/arcs/parts/lowering-and-emit-LE99.md:410`):
  `peek-arith` is a refused row of Phase 208, and the gate counts the producers of
  `tt-word` from a type left in `lib/lowering` and expects zero (row W0).
- **Non-goals:**
  - A closure whose arrow binds an erased type domain (rank 2): `lowering-and-emit/LE101`
    (design question 19). *Probe*: 0 such arrows in a peeling def over the compiler and the
    347 roots; the arrow arm refuses one, which lowers today nowhere (`le100-ex3`).
  - A construction whose variable no field and no expected type fixes:
    `lowering-and-emit/LE102` (design R8; `E413` K12 measured 0 in the compiler).
  - A refined arrow met at a plain one: `E363` (design question 10), under question 9's
    invariance.
  - The refined rows (`clo-widen` and the byte-domain world): step 6, after `E346` commit 2a.
  - `case-sty`'s word recovery (`lib/lowering/upper/lower.chiral:183-191`): unreached once
    no register is `tt-word` (row W2), left in place, its comment `E345`'s.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/upper/closconv-driver.chiral:289-294`, `rewrite-ty`, `dom->clo` `:273-279` | an arrow lowers to `Clo` at `term->ntalty`'s arrow arm (`compile-front.chiral:81`, design question 12) | the closure pass rewrites every top-level arrow domain and codomain of a def's type to `(c-tcon #(clo) nil)` before the peel reads it; `term->ntalty`'s `t-tcon` arm then writes `(nt-data #(clo) nil)`, an absent list once `#(clo)` has arity 2. *Probe*: 35 kept positions in 31 compiler defs, 2,793 in 2,613 defs over the 208 roots that install `#(clo)`; 0 arrows left in a kept position of a compiler def (5 in 4 defs over 4 roots, nested under a data argument) | constrains (K1) |
| `closconv.chiral:983-996` `cap-subst`, `:946-961` `g-subst-go`, `:1053-1067` `spine-args` | an arm binds the constructor's variables (question 5); `E413`'s 8 type arguments are "written as the arm's fresh variables" (question 13) | every erased capture is remapped onto the closure binder `(+ m d)`, so two captured type binders become one index and the arm has no binder for either. *Probe*: 2 compiler sites carry erased fields, both two or more (`m-insert-new`'s closures, `K` and `V`); 93 sites over the roots, 88 with two or more | constrains (K2) |
| `closconv.chiral:1176-1188` `vars-of-kept`, `:1192-1203` `drop-erased-args`, `:1453-1454` `u-arm`'s partial build; `lib/surface/syntax.chiral:35` `t-con` | "a construction writes its type arguments" (§3 item 3; catalog: `i-con` carries them) | Core's `c-con` and the kernel's `t-con` carry no type argument; the closure pass drops the type-kinded captures and a partial application's erased arguments at every construction (131 in the compiler, *probe*) | constrains (K3) |
| `closconv-driver.chiral:120`, `StatedSig`; `compile-front.chiral:21` | the driver states each constructor's scheme (count, index, fields) through `E185`'s channel (questions 3, 11) | `StatedSig` carries `NTalTy`, and the only translator from a type to `NTalTy` is `term->ntalty` in `compile-front`, which imports the driver; the driver cannot call it | constrains (K4): a constructor's scheme is stated as a closed `Term`, lowered by the front |
| `closconv.chiral:1262-1297` `rw-app-disp`, `:1471-1473` `u-onebyone`, `:1487` `u-apply-ty` | `$applyn<n>` stated polymorphic; "a local head's application is a dispatcher call, instantiated at the head's lowered arrow components" (question 15) | a dispatcher call is `(c-global an)` applied to the head and the arguments, with no type argument; the dispatcher's Core type binds nothing erased (`mk-pi` writes q2 throughout), so `E413`'s transport (K2, `tnc-keep`) finds no type position | constrains (K5): the lowering instantiates a stated dispatcher by matching; Phase 25 R5 stays empty, as question 21 says |
| `closconv.chiral:576-578` `Csite`, `:715-730` `reg-lam` | the literal site keeps its own arrow and its context's type binders (§5 "What of E384 and E395 changes") | `cs-lam` keeps `doms` alone; `reg-lam` holds `aty` and `ctx` in hand and stores neither; `cs-g` keeps `g` and `k`, so its binders are `g`'s telescope, read through `g-param-specs` | agrees, with the fields named in K2 |
| `lib/lowering/upper/lower.chiral:416-427` `tail-branches`; `:390-401` `tail`, `TailR` `:126` | arm binders take the scheme's field types refined by the arm's matching (§3 item 3) | one `tail-branches` serves every case: it binds the raw `ftys` (`append-binders`, `:208`), which after `E413` step 4 name a declaration's parameters as `tt-var p`, apart from the function's own numbering; `E413` substitutes at `expr-con` only (its K6). `TailR` is `(tr-ok block st)`, no type | constrains (K6, K7) |
| `lower.chiral:357-365` `expr-case` (B4), `:306-308`, `lib/lowering/upper/optimize.chiral:254` | B4's join, a present list with no expected type, the re-materialized constructor at its register's type (question 17, FIX 2) | as the design reads: the word at `:360`, `(tt-data dn nil)` at `:308`, `(tt-data dn nil)` at `optimize.chiral:254`; the join needs each arm's result type, which `TailR` does not carry | constrains (K7) |
| `lower.chiral:367-388` `outline`, `build-outline`; `E413` K5 | an arm's variables are abstract inside it | a non-tail case inside a dispatcher arm is outlined with the enclosing env as parameters (`:370-371`), whose types name the arm's variables; `E413` K5 writes the outlined `TFn`'s count from `St` | constrains (K6): `St`'s count is the scope's, extended per arm |
| `lib/lowering/compile-front.chiral:371-377` `datas->n-k`, `:462-472` `bridge-sig` | the front reads `#(clo)`'s scheme (§6 Size, "the scheme read for lbl-clo") | `bridge-sig` builds every `NData` by `datas->n-k` over the Core declarations, `#(clo)`'s included, whose fields are capture types in each site's context | constrains (K4) |
| `lib/lowering/tal/check.chiral:309-341` `ck-term`, `ck-branches`; `:195-207` `ck-con` | the arm rule, the dead arm, coverage over live constructors, the construction rule | `ck-branches` binds `ftys` raw and `covers-all?` counts every constructor; `E413` step 2 rewrites `ck-con` and `ck-branches` over its substitution first (its §3 order 3) | constrains (K8): this element edits `E413`'s and `E345`'s spellings, read at step 0 |
| `tools/test/apply-word.sh:19-32`, `:305-328`; `tools/test/capture-fields.sh:36`, `:220`, `:233`; `tools/test/closure-dispatch.sh:155-176` | Phase 25 re-aimed (question 21) | Phase 25's M2, M3, M4 and M6 quote `word-ptys` and the stated `(some (nt-word))`, which go; Phase 26's R3 asserts an arrow field is `nt-word` and its mutant quotes the `t-pi` arm; Phase 57's M1 (`u-args`) and M2 (`u-arm`'s partial build) quote text K2 and K3 change | constrains (K9) |
| the closure's empty sum (`E384`, `closconv-driver.chiral:337-347`) | covers vacuously (question 20) | agrees; *probe*: 0 roots where the pass installs no `#(clo)` and a peeling def holds an arrow | agrees |

**Constraints carried into §3.**

- **K1, the arrow stays an arrow.** `rewrite-ty`'s arm writes `(c-pi q e n dom (rewrite-ty
  ka cod) m)` with `dom` unchanged, and `dom->clo` and `map-dom` are deleted (no other
  caller, grep at `b50d046e`), so every closure type in a signature reaches `term->ntalty`
  as an arrow. `term->ntalty`'s `t-pi` arm, under `E413` K1's scope: a kept domain lowers in
  the scope, the codomain under the scope with `none` pushed for the arrow's binder (a
  reference to it refuses: dependent, 0 measured), and the answer is `(nt-data #(clo) (d
  c))`, a codomain that is itself an arrow lowering to the next `Clo`. An erased domain of
  type sort refuses (`LE101`); an erased domain of index sort keeps its level at the index
  placeholder, through the one helper `term->ntalty-targs` uses (`:96`), so no new producer
  of the word is written. `kmap` reads `#(clo)` at arity 2 from the stated `NData` (K4),
  both flags true.
- **K2, the arm binds its constructor's variables.** A `#(clo)` arm's Core binders become
  `nex` type binders first (outermost, named `tv0..`), then the `c` kept captures and `tk`
  stored fields as today, so every index below `c + tk` stands. `cap-subst`, `g-subst-go`
  and `spine-args` map an erased capture to its own variable's binder, at
  `c + tk + (nex - 1 - j)` for variable `j`, in place of `(+ m d)`; the closure binder and
  the supplied arguments shift by `nex` in `u-args`, `u-subst`, `own-subst`, `g-subst-go`
  and `spine-args`. A constructor's variables (design question 3): for a `cs-lam` site the
  type binders of `reg-lam`'s `ctx` free in its captures' types, its type-kinded captures
  and its arrow (each arrow component shifted out of the arrow's own binders,
  `shift-nonneg`); for a `cs-g` site `g`'s type-sorted erased binders free in its first
  `k` parameter types and the rest of its type; numbered outermost first. `Csite` gains
  `(ovs (List I64))` on both arms (the context indices of the variables, outermost first)
  and `cs-lam` gains `(aty Core)`; `csite-key-eq` reads neither, so families and names
  (`(lbl-k i j)`, `(lbl-p i j t)`) do not move. The front reads the binder count off the
  scheme (K4): `term->narms` holds the erased-position map alone
  (`compile-front.chiral:168-172`), so it writes `NArm`'s new `(ntb I64)` as the count of
  leading type-sorted positions in K3's `build-emap` entry for the constructor, `nex` for a
  `#(clo)` constructor and 0 otherwise, and `nvars` stays the Core arm's binder count,
  `ntb` plus the fields, and `E413` K2's scope pushes `(some k)` for those binders,
  `k` the scope's next numbers, so the 8 type arguments in `#(applyn:1)` (`E413` K2,
  `mk-node`, `rebalance`) lower to the arm's variables and `E413`'s interim `nt-word` there
  goes. `u-tl`'s comment (`closconv.chiral:1393-1397`) is rewritten: the binder is typed
  from the scheme.
- **K3, a construction carries its type arguments.** A `#(clo)` construction writes `nex`
  leading arguments: `lam-con` the variables' context indices as `(c-var e)`; the partial
  application in `rw-app-disp` (`:1289`) the erased arguments `drop-erased-args`
  dropped, kept in front; `u-arm`'s partial build the arm's own-variable binders; `gcon-try`
  none, since `g` at `k = 0` with a type binder is rank 2 (`LE101`). The front treats a
  `#(clo)` constructor as it treats a polymorphic global: `build-emap`'s map gains each
  constructor with positions `0..nex-1` flagged type-sorted, `term->ncore`'s `t-con` arm
  hands its arguments to `tnc-keep` (`E413` K2), and `NCore`'s `nc-con` and `LCore`'s
  `lc-con` gain `(targs ...)`, which `expr-con` writes on `i-con`. The Core declaration
  `#(clo)` the upper level keeps is installed as today (kept fields); step 0 reads that no
  pass after the closure pass compares a construction's argument count with it.
- **K4, the scheme is a closed `Term`.** `CCOut` gains `(sch (List StatedCtor))`,
  `(stated-ctor (cn Str) (ty Term))`: per `GCtor`, a Pi chain of `nex` erased `(t-type 0)`
  binders, then one kept domain per field (the kept captures, then the stored arguments at
  the site's domains `0..t-1`), ending in the site's arrow after `t` domains, every
  component `remap`ped (`closconv.chiral:188`) from the site's context onto the chain's own
  binders. The front peels it with `E413`'s `peel-doms` and scope: `ntv` is `nex`, the kept
  domains the fields, and the codomain lowers through K1's arm to `(nt-data #(clo) idx)`,
  whose list is `idx`. `bridge-sig` installs `(ndata #(clo) 2 ctors)` from these in place
  of `datas->n-k`'s `#(clo)` entry; a scheme that does not lower drops `#(clo)` whole, as
  `datas->n-k` does today (`:376`), so no skip site is added; with no `#(clo)` stated and
  a lowered type naming it, `(ndata #(clo) 2 nil)`. `E413` K1's interim (a field variable
  past the parameters read `nt-word`) goes with it. An ordinary declaration's constructors
  are written `nex` its arity and `idx` `(nt-var 0) .. (nt-var (arity - 1))`. `StatedSig`
  gains `(ntv I64)`; `#(applyn:n)` is stated with `n + 1`, its leading parameter the `Clo`
  chain over `(nt-var 0) .. (nt-var n)`, its others `(nt-var 0) .. (nt-var (n - 1))`, its
  return `(nt-var n)`; `word-ptys` is deleted.
- **K5, the dispatcher's instantiation.** `emit-call`, for a callee whose stated `ntv` is
  above zero and which the front gave no type argument (the dispatchers alone: the front
  writes every user callee's list, `E413` K2), solves the list by matching the stated
  parameters against the argument registers' types, first order; the leading `Clo` chain
  fixes every variable, so a closure register with a present list always solves it. The
  default's calls of `#(applyn:1)` (`u-onebyone`) match on the previous call's result, typed
  by the substituted codomain. A failed matching writes no list and the checker refuses the count (`E413`
  step 2), counted under Phase 141 as this element's defect; no skip site. `probe-arms`
  (`compile-back.chiral:392-398`), which compiles each dispatcher arm alone over the
  dispatcher's stated parameters and return, passes the dispatcher's stated `ntv` to
  `compile-fn`, so a probe's `TFn` binds the variables its parameters name.
- **K6, the arm in the lowering.** `tail-branches` reads the constructor's `nex` and `idx`,
  numbers its variables at the scope's next numbers, binds `ntb` placeholder registers
  (the erased binder's placeholder, factored out of `build-binders` `:454-466` into one
  helper both call), then the fields at their types renamed. The `branch`'s `dsts` are the
  `nvars - ntb` field registers alone, since `ck-branches` refuses a branch whose `dsts`
  and fields differ in length (`check.chiral`, `case branch binds the wrong number of
  fields`) and the value in memory holds the fields alone; the placeholders' `i-const`s
  open the arm's block; it matches the renamed `idx`
  against the scrutinee's arguments (an absent list read as the word at each position),
  and applies the matching to the env's types, the fields and `expected` inside the arm
  alone. It covers ordinary data too, which `E413` K6 left at `expr-con`. `St`'s count
  (`E413` K5) is the scope's: `tail-branches` raises it by `nex` for the arm, so an
  outlined block inside an arm is written at the extended count and called at the identity
  over it. The checker numbers an arm's variables by the same rule (K8).
- **K7, `B4` and the constructions with no expected type.** `TailR`'s `tr-ok` gains `(ty
  TalTy)` (two constructions, `lower.chiral:401` and `:413`, and three matches, `:424`,
  `:431`, `:476`), the join of the types a block returns (its `t-ret` register's, a case's arms'
  join); `expr-case` with no `expected` lowers the arms whose tail is not a construction of
  a declaration with arity above zero first, takes their join (`E345`'s order, `tt-word`
  absent from it), then the construction arms with the join as `expected`, and outlines at
  the join; when every arm is such a construction, the arms lower with no expected type by the
  `expr-con` rule below and their join is taken, a variable none fixes being `LE102`'s;
  arms with no join refuse the def into Phase 141's census, which before `E363`
  cannot happen (question 17). `expr-con` with no `expected` and a constructor whose
  variables its fields do not all fix from `expected` lowers those arguments with no
  expected type and solves the rest by K5's matching over the fields. `mk-entry`
  (`optimize.chiral:254`) writes the re-materialized constructor at its register's type,
  read from the specialized parameter list it already selects (`sel-params`, `:255-256`).
- **K8, the checker.** Every rule is over `E345`'s `tal-ty<=?` and `E413`'s `tck-subst` and
  `tck-wf?` as built (step 0 reads the spellings). `ck-branches`: per branch, fresh
  variables `tt-var (s + j)`, `s` the scope's count, rigid; one first-order unification of
  the renamed `idx` with the scrutinee's arguments with the occurs check, an absent list
  read as the word at each position as K6 and the sink read it
  (`case: the arm's equation does not unify (a dead arm)`); fields bound at the renamed
  types under the unifier; the body checked with the unifier applied to the env and
  `ret`, and `tck-wf?` at `s + nex`. `covers-all?` over the constructors whose equation
  unifies. `ck-con`: a present `targs` has `nex` entries, each well formed, `idx` under them
  equal to the annotation's list (`con: the constructor's index does not give the
  annotation`), each source met at its field under them; an empty `targs` on a constructor
  of arity above zero reads the annotation's list as `E413`'s `ck-con` does, until step 4
  retires that reading. The sink (step 4): `i-cast` refused where the source holds `tt-word`
  or an absent list at a position, at any depth, where the target holds anything else
  (`cast: no value leaves the word`). Index invariance (step 4): `E413` K10's table gains a
  parameter at which some constructor's `idx` is not that constructor's own distinct
  variable.
- **K9, the needles.** Step 0 counts each needle into the files this element edits: Phase
  25 M1 to M6, Phase 26's R3 and its two mutants, Phase 57's M1 to M20, `E413`'s and
  `E345`'s mutants, `M23.new` and `.old`. Phase 25's M2, M3, M4 and M6 and Phase 26's `t-pi`
  mutant quote deleted text and are re-cut over the statement that replaces it, each still
  reddening what it reddened; Phase 57's M1 and M2 are re-cut over the shifted text.

**Refusals:** none. `status: draft`.

**What of `E384` and `E395` changes.** As design §5 lists (`:291-300`), plus what K1 to K3
add: `dom->clo`, `map-dom` and `word-ptys` go; `cap-subst`, `g-subst-go`, `spine-args`,
`u-args`, `u-subst`, `own-subst`, `vars-of-kept`, `drop-erased-args`' caller, `lam-con` and
`u-arm`'s partial build change (K2, K3); `u-in?`, `u-onebyone`, `u-apply-body`, `u-apply-ty`,
`arrow-key-eq`, the families, `u-maxho` and the empty sum stay; `u-tl`'s context stays and
its comment is rewritten.

**Prior art.** FD-256 (`records/findings.md:7045`) pins the route and its marked reading
(3): construction instantiates the scheme with explicit type arguments (K3); (4): each arm
binds the constructor's universals fresh and rigid and unifies once (K6, K8); FD-233
(`:6669`) the explicit type argument at a transfer; FD-232 (`:6650`) the variance meet rule
for question 9; FD-17 (`:172`) why the cast out of the word is refused, not trusted. The
dispatcher's instantiation (K5) is first-order matching where POLYDEFUNC's source
instantiates `apply` by its own type inference; queries run this stage over
`records/findings.md`: "instantiat" (62 lines, none on a dispatcher), "matching" (none
on typing). Owed research: the design's R6 stays owed (the published variance of a GADT's
indexed parameter); nothing new.

## 3. Change plan (ordered, commit-sized)

**Where each step sits** (`E413` SPEC `:291-310`):

| order | this element | lands as | promotion |
|---|---|---|---|
| 2 | step 1, the forms | one commit, may share `E413` step 1's | its own `C1 == C2`, or with P1 |
| 4 | step 2, the checker rules that refuse nothing today's lowering writes; Phase 208 | one commit | none while `check.chiral` is outside the closure |
| 6 | step 3, series b: closure pass and front | one commit after series a | none (series) |
| 7 | step 4, series c2: lowering, sink, index invariance | the commit after `E413`'s c1 | **P2**, from this commit |
| 8 | step 5, Phase 25 re-aimed, Phases 26 and 57 re-pinned | one commit after P2, beside `E413` step 4b | none |
| after `E346` 2a | step 6, the refined rows | one commit | none |

### Step 0: base reads (no commit)

- `E345` steps 1 to 3 and `E413` steps 1 and 2 landed; not landed: stop. Record `E345`'s and
  `E413`'s spellings (`tal-ty<=?`, `tys<=?`, `tck-subst`, `tck-wf?`, the variance table) and
  whether `E330` or `E325` re-spelled `DCtor`, `NDCtor` or `i-con`.
- G18: `def ck-prog` absent from the compiler blob. Present: step 2 owes build-new and a
  promotion, `C1 == C2`.
- The phase: 208. `run_phase` lines reach 201 (`tools/test/run-tests.sh:449`); SPECs claim
  202 (`E414`), 203 (`E412`), 205 (`E413`), 206 (`E418`), 207 (`E419`); `Phase 20[7-9]`
  occurs nowhere under `docs/`, `.planning/`, `records/`, `tools/`, `prog/` (grep at
  `b50d046e`). Re-spell if taken.
- Re-take the census (`e416s-census.prog`): 104 constructors, 131 constructions, 28
  dispatcher calls (22 with a variable head), 35 `(c-tcon #(clo) nil)` positions in 31
  defs, 2 sites with erased fields. Count K9's needles. Read that no pass after the
  closure pass compares a `#(clo)` construction's argument count or a `#(clo)` arm's binder
  count with its Core declaration (K2, K3).
- **Size:** reads only.

### Step 1: the forms, nothing producing them (order 2)

- **Targets:** `lib/lowering/tal/ssa.chiral` (`DCtor` gains `(nex I64) (idx (List TalTy))`
  after `cn`; `i-con` gains `(targs (List TalTy))` last); `lib/lowering/lowspec.chiral`
  (`NDCtor` the same over `NTalTy`; `NArm` gains `(ntb I64)` after `cn`; `nc-con` gains
  `(targs (List NTalTy))`); `lib/lowering/upper/lower.chiral` (`LCArm` gains `(ntb I64)` after `cn`, `lc-con`
  `(targs (List TalTy))`);
  `closconv-driver.chiral` (`StatedSig` gains `(ntv I64)` after `name`); every pattern and
  constructor site: `i-con` 14 in `lib/` (optimize 6, erase 3, lower 2, eval, ssa, check),
  `DCtor` 10, `NDCtor` 3, `NArm` 5, `LCArm` 4, `nc-con` 4, `lc-con` 3, `stated-sig` 5; the
  fixtures `prog/e265-transparent.prog` (`i-con` 6, `dctor` 15),
  `prog/e383-porttype-carrier.prog`, `tools/test/tal-check.sh` (9, 4),
  `tools/test/region-buffer.sh`, `M23.new`, `M23.old`, `prog/e256-closure-dispatch.prog`,
  `prog/e258-seal-probe.prog`, `prog/e186-capture-fields.prog` (7),
  `tools/test/samples/e284/op-probe.prog` (`grep -cF` at `b50d046e`).
- **Change:** the forms. Producers write an ordinary declaration's `nex` as its arity
  (`E413`'s `NData` arity) and `idx` its variables in order; `#(clo)` `nex 0`, `idx nil`
  (its scheme is not stated until step 3); `targs nil`, `ntb 0`, `ntv 0`.
  `check` reads `nex` and `idx` nowhere yet; `erase`, `optimize` and `eval` carry `targs`
  and drop it.
- **The build rule.** All in the closure but `check`: build-new, test, promote, a non-empty
  check before every `cmp`, stop at `C4`; nothing emitted moves, `C1 == C2`.
- **Acceptance:** Phase 141 as at step 0; Phases 25, 26, 57, 61, 65, 116, 140, 145, 205
  green with their fixtures re-spelled; Phase 58's corpus unchanged; every needle once.
- **Size:** M, mechanical. `lib/` about 50 lines; fixtures about 50 edits over 10 files.

### Step 2: the checker on hand-built `TFn`s, Phase 208 (order 4)

- **Targets:** `lib/lowering/tal/check.chiral`; `prog/e416-check-rows.prog` (new probe),
  `prog/gate-closure-typed.chiral` (new judge), `tools/test/closure-typed.sh` (new front
  end), `tools/test/run-tests.sh`.
- **Change, `check.chiral`:** K8's arm rule, dead arm, live coverage and construction rule,
  every new name `tck-`-prefixed (`tck-unify`, `tck-rename`, `tck-live?`). Each fires only on
  an `idx` other than its constructor's own variables in order or a present `targs`, and
  today's lowering writes neither (step 1: ordinary `idx` is the variables, `#(clo)`'s
  empty), so no verdict over the compiler moves.
- **Change, the gate:** `N10`'s protocol (`docs/arcs/parts/enforcement-N10.md:238-247`), as
  `E413` step 2: the probe builds every `T` row's `TFn`, `CEnv` and world by hand over
  `check.chiral` and prints one verdict per row; the judge, on `E208`'s floor, importing no
  `lowering/` module (`records/author-calls.md:545`), holds the wanted verdicts and judges
  each mutant over a probe built from a scratch `lib/` with one needle edited, refused
  unless the needle matches once; `run_phase 208 "the closure sum typed (E416)"
  closure-typed.sh`. Rows at this step: §4's step-2 set.
- **The build rule.** `check.chiral` outside the closure (G18): no compiler generation.
- **Acceptance:** Phase 208 at the step-2 set, MQ1, MQ3 and MQ5 red where pinned; Phase
  141 as at step 0; the suite as at step 0, every probe importing `lowering/tal/check`
  reading the new rules.
- **Size:** M. `check.chiral` about 90 lines (unify with the occurs check 30, the arm 25,
  coverage 10, construction 25); probe about 420, judge about 280, front end about 100.

### Step 3: the closure pass and the front (series commit b, order 6)

- **Targets:** `lib/lowering/upper/closconv.chiral`, `closconv-driver.chiral`,
  `lib/lowering/compile-front.chiral`, `lib/lowering/compile-back.chiral`; Phase 208's `F`
  rows with `prog/e416-front-rows.prog` and `tools/test/samples/e416/f1.prog` to `f4.prog`
  (`f1` and `f2` are `le100-ex1` and `le100-ex2`, `f3` a generic closure capturing two type
  binders as `m-insert-new` does, `f4` `le100-ex3`).
- **Change:** K1 to K4: `Csite`'s `ovs` and `aty`, `reg-lam` and `cwalk-app-head` recording
  them; the arm binders and the remaps; the constructions' type arguments; the stated
  schemes and statement; `rewrite-ty`; the arrow arm; `bridge-sig`'s `#(clo)`; `build-emap`'s
  constructor entries; `term->narms`' `ntb` and the scope; `ntalty->talty` keeps mapping
  `nt-var` to `tt-word` in this commit, as `E413` series a left it, and `compile-fn` writes
  `ntv 0`, so no `TFn` holds a variable until c. Capture-fields' knob
  (`prog/e186-capture-fields.prog:38-44`, `:104-110`) loses its `t-var` and `t-pi` arms.
- **The build rule.** In the closure. Built new, tested on the candidate, not promoted.
  K1 retypes 35 positions and K2 adds erased binders, so whether emission moves is read on
  the candidate: `C1 == C2` if nothing emitted moved, else `C2 == C3`.
- **Acceptance (candidate):** Phase 208's `F` rows; Phase 205's `F` rows; Phases 25 (as at
  step 0 but R2 to R4, which redden on correct output until step 5), 26, 57 (with K9's
  re-cut needles), 141 as at step 0 save the 8 type arguments now lowered; the census
  re-taken on the candidate's sources: 0 `(c-tcon #(clo) nil)` positions, 0 erased captures
  remapped to the closure binder.
- **Size:** L. `closconv` about 90 lines, `closconv-driver` about 80, `compile-front` about
  70, `compile-back` 10; front probe about 150.

### Step 4: the lowering, the sink and index invariance (series commit c2, order 7)

- **Targets:** `lib/lowering/upper/lower.chiral`, `lib/lowering/upper/optimize.chiral`,
  `lib/lowering/compile-back.chiral`, `lib/lowering/tal/check.chiral`; Phase 208's `P` and
  `W` rows with `prog/e416-lower-rows.prog` and `tools/test/samples/e416/p1.prog` to
  `p4.prog`.
- **Change:** K5 (`emit-call`'s matching, `l-match` beside `E413`'s `l-subst`, `probe-arms`' count), K6
  (`tail-branches`, the placeholder helper, `St`'s scope count), K7 (`TailR`'s type at its
  five sites, `expr-case`'s join, `expr-con` with no expected type, `mk-entry`); in
  `check.chiral` K8's sink at every depth and index invariance, and the empty-`targs`
  reading retired: an `i-con` of a constructor of arity above zero carries its list.
- **The build rule.** In the closure, emission moved: build-new, test, promote from this
  commit, first agreement `C2 == C3`, stop at `C4`, a non-empty check before every `cmp`.
  Commits a, b, c1 and c2 land with P2 in one push.
- **Acceptance (P2):** Phase 141 green with its residue unchanged; Phase 208 at the step-4
  set with every mutant red where pinned; W1, the casts the producer writes whose source
  holds the word or an absent list, 0 over the compiler; W2 0; Phase 205 at its step-4 set,
  its type arguments 381 with the 8 written as arm variables; Phases 26, 57, 65, 116, 140,
  145 green, 25 at step 5, 58 and 61 at `E413` step 4b; the self-compile's peak heap and
  wall clock beside step 0's.
- **Size:** L. `lower` about 140 lines (`TailR` and the join 45, `tail-branches` and the
  matching 40, `emit-call` 15, `expr-con` 25, `St` 15), `optimize` 5, `compile-back` 5,
  `check` about 40 (the sink at depth 15, invariance 15, retirement 10); lowering probe
  about 180, fixtures about 80.

### Step 5: Phase 25 re-aimed, Phases 26 and 57 re-pinned (order 8)

- **Target:** `tools/test/apply-word.sh`, `prog/e185-apply-word.prog`,
  `tools/test/capture-fields.sh`, `tools/test/closure-dispatch.sh`.
- **Change:** Phase 25: R2 each domain parameter of `#(applyn:1)` is its own variable
  (`nt-var 0`), R3 the leading parameter `(nt-data #(clo) ((nt-var 0) (nt-var 1)))`, R4 the
  return `(nt-var 1)`, R5 unchanged (empty, K5), R6 re-based by `E345` step 2b's rule after
  `E413` step 4b; M2, M3, M4 and M6 re-cut (K9). Phase 26: R3 reads the arrow field as
  `(nt-data #(clo) ...)` and the source `t-pi`; its `t-pi` mutant re-cut over K1's arm.
  Phase 57: its base revision re-pinned where its `R21` reads the bytes moved.
- **Size:** S.

### Step 6: the refined rows (after `E346` commit 2a)

- **Target:** Phase 208's `R` rows and MQ4's refined pin.
- **Change:** the world's `kByte` and `byte-use` at `[0,255]`; the refined rows of §4.
- **The build rule.** None (`check.chiral` and the probe).
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until
> two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A
> comment-only edit counts.

## 4. Conformance gate

- **Baseline:** at `b50d046e`: no index, no `targs`; the census of step 0; Phase 208
  unregistered; the model at `d6c189e0` (the audit's 308 lines).
- **Named phase:** Phase 208, `tools/test/closure-typed.sh` driving
  `prog/gate-closure-typed.chiral` over three probes (`e416-check-rows.prog`,
  `e416-front-rows.prog`, `e416-lower-rows.prog`) and the step-4 source census. Phase 141 is
  the compiler-wide acceptance.
- **Rows.** `T` rows are the design's 25 (§2) and the audit's 17 (§7) with the helpers
  `idl` and `idc`, carried into `check.chiral`'s forms. The model's world holds one refined
  constructor (`kByte`) and seven rows read a byte domain (`ap1`, `use-byte`, `clo-widen`,
  `clo-deep-word`, `dead-cover-forge`, `absent-clo`, `absent-clo-direct`); before `E346`
  commit 2a `kByte` is its ground twin over `Str` and each of these rows but `clo-widen` has
  a twin, suffix `-g`, the same forgery at `Str` against `I64` (`E413`'s precedent); their
  refined forms are `R` rows at step 6. **Measured before the build**: the model (re-run at
  `d6c189e0`, 44 rows in seven modes) gives every row below the wanted verdict and every `T`
  mutant the red set pinned; the `-g` twins, the `F`, `P` and `W` rows and the front and
  lowering mutants need the real forms and are pinned at the build. 63 rows (43 `T`, 7 `R`,
  5 `F`, 8 `P` and `W`) and 16 mutants.

| row | step | the attempt | wanted |
|---|---|---|---|
| T-ap1-g, T-ap2, T-mk-ex, T-twice, T-mk-cons, T-use, T-use-cons, T-use-byte-g, T-idw, T-occurs-ok, T-ex-refine-ok, T-idl, T-idc | 2 | the dispatchers at arity 1 and 2 with their arms; generic code building and applying closures (the existential at `t`); a reachable arm binding the function's variable; an existential refined by a nested case on its own function; helpers | ok |
| T-wrong-ret | 2 | `kS`'s arm returns its `Str` capture at an `I64` codomain | `ret: type does not match declared return` |
| T-wrong-dom | 2 | `kLen`'s arm casts its `Str` argument to an integer | `cast: the target is not below the source` |
| T-tag-swap, T-ex-arith, T-ex-inst, T-call-bad-inst, T-ex-cross, T-ap-wrong-cod | 2 | `kLen`'s body under `kInc`; the existential as a prim operand; applied at the dispatcher's `a`; `ap1` at `Str` with an integer; two packages crossed; a `Str` closure at a `Str` codomain | `argument arity or type mismatch` |
| T-ex-escape, T-ex-as-univ | 2 | the existential returned; returned at the function's own variable | `ret: type does not match declared return` |
| T-ex-cast | 2 | the existential cast to an integer | `cast: the target is not below the source` |
| T-dead-arm, T-occurs | 2 | an exact arm in `ap2` for a one-argument closure; `kCons`'s `(k, Lst k)` against `Clo a a` | `case: the arm's equation does not unify (a dead arm)` |
| T-non-exh | 2 | `ap1` missing a live arm, no default | `non-exhaustive tal case` |
| T-con-bad-index, T-con-bad-carg, T-con-unbound | 2 | an index not the annotation's; type arguments against the fields; an unbound type argument | the three `con:` messages |
| T-peek-arith, T-ex-word-cast | 4 | `E413`'s question 19: a variable's register through a word seat, cast to an integer; the existential the same way | `cast: no value leaves the word` |
| T-deep-word-str, T-ex-deep, T-clo-deep-word-g, T-ap-word-cons, T-dead-cover-forge-g, T-absent-forge, T-absent-clo-g, T-b4-join-use | 4 | the audit's seven smuggling probes, a word position or an absent list at depth, and `B4`'s old absent list cast back | `cast: no value leaves the word` |
| T-clo-word, T-con-word-pack, T-absent-clo-direct-g | 4 | an integer closure at `Clo word I64`; `kEx` built at the word; a closure at `Clo`'s absent list | `argument arity or type mismatch`; `con: field arity or type mismatch`; `argument arity or type mismatch` |
| R-ap1, R-use-byte, R-clo-deep-word, R-dead-cover-forge, R-absent-clo, R-absent-clo-direct | 6 | the byte-domain forms | the model's verdicts |
| R-clo-widen | 6 | a byte-domain closure where any integer is accepted, then 300 | `argument arity or type mismatch` |
| F1 | 3 | `f1.prog` peeled: `#(clo)`'s constructors with `nex`, `idx` and fields, and `#(applyn:1)`'s statement, printed | the closure built at `T` has a variable absent from its `idx` (the existential, `idx` `(nt-i64 nt-i64)`); the statement `ntv 2`, leading `(nt-data #(clo) ((nt-var 0) (nt-var 1)))`, return `(nt-var 1)`; the rest pinned at the build |
| F2 | 3 | `f2.prog`: the existential at `Str` and at `I64`, and a partial application | the partial constructor's `idx` is the arrow after its stored argument; the two constructions' `nc-con` lists differ at the existential, `nt-str` and `nt-i64` |
| F3 | 3 | `f3.prog`: a closure capturing two type binders and calling a generic def inside its body | the arm's call carries `(nt-var k) (nt-var k+1)`, the arm's own variables; no `nt-word` |
| F4 | 3 | `f4.prog` (`le100-ex3`, rank 2) | `app-id` does not lower, before and after (`LE101`), its message pinned at the build |
| F5 | 3 | every peeling def of `f1` to `f3` whose type holds an arrow | the position lowers to `nt-data #(clo)` with two arguments; none to `(nt-data #(clo) nil)` |
| W0 | 4 | every construction of `(tt-word)` or `(nt-word)` under `lib/lowering` (an occurrence not opening a case pattern, the two declarations excepted), listed by enclosing def | exactly the placeholders of design question 18: `term->ntalty-targs` and `why-targs` (the index placeholder), the erased binder's placeholder helper (K6), `ttype` (the eligibility test), `slot-val-ty` (the 64-bit slot seat), and `ntalty->talty`'s translation; the producers from a value's type, 0 |
| P1 | 4 | `p1.prog` (`f1` and `f2`'s defs) lowered, every `TFn` through `ck-prog` | each dispatcher call's `targs` printed and pinned (`n + 1` each); every `tc` ok |
| P2 | 4 | `p2.prog`: a `let` whose value is a case over `Lst I64` arms, a construction arm beside a call arm, and a case whose scrutinee is a case | the outlined block's return is the join, `(tt-data Lst (tt-i64))`; no cast |
| P3 | 4 | `p3.prog`: `List.cons` with no expected type, as `x-caln` writes it | `i-con` annotated `(tt-data List (tt-i64))`, `targs (tt-i64)` |
| P4 | 4 | `p4.prog`: a specialized def whose bound parameter is `nil` of `Lst I64` | `mk-entry`'s `i-con` at `(tt-data Lst (tt-i64))` |
| P5 | 4 | `p1` to `p4` and `f1`, `f2` compiled by P2 and run | `f1` exit 7, `f2` exit 38 (the design's measurements), the others pinned |
| W1 | 4 | the compiler lowered by P2: casts whose source holds `tt-word` or an absent list | 0 |
| W2 | 4 | the compiler's `TFn`s: a `tt-word` in a parameter, a return, an annotation, a type argument or a field, other than a placeholder register and an outlined parameter receiving one | 0 |

- **Mutants, each actually run.** A `T` mutant is a scratch `lib/` with one needle edited in
  `check.chiral`, matched once or refused, the probe built over it; the model's mode of the
  same name gave the red set below (`out-r4/e416s-out/fix.out` and `orig.out` in the
  archive). `F` and `P` mutants build their probe over the scratch `lib/`, so none needs a
  mutant compiler.

| mutant | step | edit | reddens |
|---|---|---|---|
| MQ1 | 2 | the arm unifies the domain component alone: the codomain's equation dropped (model M1) | T-ap2 refuses; T-wrong-ret, T-ex-escape, T-occurs accept; T-dead-arm stays refused at `argument arity or type mismatch`, its message moved |
| MQ2 | 4 | the sink off: the word's downward cast admitted (model M2) | T-peek-arith, T-ex-word-cast and the eight rows of the smuggling line accept |
| MQ2t | 4 | the sink at the top only, no position inside an argument list read (the design before FIX 1, model `orig`) | the eight rows of the smuggling line accept; T-peek-arith and T-ex-word-cast stay refused |
| MQ3 | 2 | an arm's variables flexible (model M3) | T-ex-escape, T-ex-arith, T-ex-cross, T-ex-as-univ accept |
| MQ4 | 4 | a parameter some index fixes read covariant, `E413`'s field rule alone (model M4) | T-clo-word, T-con-word-pack, T-absent-clo-direct-g accept; R-clo-widen at step 6 |
| MQ5 | 2 | a dead arm admitted (model M5) | T-dead-arm, T-occurs accept |
| MF1 | 3 | `term->ntalty`'s arrow arm back to `(some (nt-word))` | F1, F5; W0 at step 4 |
| MF2 | 3 | `#(applyn:n)` stated with `word-ptys` and an `nt-word` return | F1; W0 |
| MF3 | 3 | `cap-subst` maps an erased capture to the closure binder (today's) | F3 |
| MF4 | 3 | `rw-app-disp`'s partial application drops its type arguments again | F2 |
| MF5 | 3 | `rewrite-ty` writes `(c-tcon #(clo) nil)` again | F5; P1's `tc` refused at step 4 |
| ML1 | 4 | `emit-call`'s matching off | P1 (the count refused) |
| ML2 | 4 | `tail-branches` binds the raw `ftys` | P1, P2 refused |
| ML3 | 4 | `B4` back to the word | P2, W2 |
| ML4 | 4 | `mk-entry` writes `(tt-data dn nil)` | P4 (a cast out of an absent list), W1 |
| ML5 | 4 | `expr-con` with no expected type annotates `(tt-data dn nil)` again (`lower.chiral:308`) | P3 |

- **Done when:** Phase 208 is green with every row of the step reached and every mutant red
  exactly where pinned; Phase 141 accepts what it accepted at step 0 with nothing added to
  its residue; W0, W1 and W2 read 0; Phases 25, 26, 57, 61, 65, 116, 140, 145 and 205 green,
  25 re-aimed; P2 converged at `C2 == C3` or earlier.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `lowering-and-emit/LE101`: the rank-2 arrow (K1's refusal, F4).
  - `lowering-and-emit/LE102`: a construction whose variable nothing fixes (K7 leaves it).
  - `E363`: a refined arrow at a plain seat (design question 10), with the constraint that
    no rewriting moves a closure to an index at which its constructor's equation fails.
  - The design's R6, owed research (GADT variance precedent).
  - `case-sty`'s word arm, unreached after the series (W2), its comment `E345`'s.
- **Doc tier, owed on the way out:** [[banks/erasure]] row E (`docs/banks/erasure.md:82`)
  gains the index, the scheme and the arm's own variables, row F (`:83`) loses the arrow
  and the dispatcher as producers (design R5); `docs/decisions/decision-tal-word-top.md`
  §10 cites this SPEC's K1 and K5 beside its arrow lowering (`:460-463`).
- **Seams, and what each re-expects:**
  - `E413` (one series): its forms first, its checker before step 2, its front as series a,
    its lowering as c1; it reads K6's scope count in `St` and K2's arm binders in its K2
    scope; its K1 and K2 interims go in step 3.
  - `E345` (ahead): steps 1 to 3 first; this element's sink narrows its relation's use at
    `i-cast`, so its producer keeps no cast out of the word or an absent list (W1).
  - `E344` (ahead): Phase 141 unchanged through steps 1 and 2, and at P2 with the series.
  - `E346` (ahead): commit 2a before step 6.
  - `E325` (ahead): `NDCtor` and `DCtor` gain quantities beside `nex` and `idx`; whichever
    lands second re-spells.
  - Phases 25, 26, 57: K9's needles, re-cut where their text moves.
- **Follow-on:** none minted here.
- **Related:** [[arcs/parts/lowering-and-emit-LE100]], [[arcs/parts/lowering-and-emit-LE99]],
  [[decisions/decision-tal-word-top]], [[banks/erasure]], `records/author-calls.md:546`,
  `:812`, FD-256, FD-232, FD-233, FD-17, `E185`, `E256`, `E325`, `E344`, `E345`, `E346`,
  `E363`, `E384`, `E395`, `E413`, `lowering-and-emit/LE101`, `lowering-and-emit/LE102`.

## 6. SPEC audit, 2026-11-23

**Verdict: PASS after 17 fixes**, no author-tier FLAG; `status: audited`. HEAD read at
`0e00d187`; no file under `lib/lowering/` differs from `b50d046e`, where the SPEC's
citations were read. Nothing of this element can build before `E345` steps 1 to 3 and
`E413` steps 1 and 2, so no row or mutant runs on the real checker, front or lowering yet:
the `T` rows and `MQ` mutants were run on the design audit's model, and every `F`, `P`
and `W` row and `MF`, `ML` mutant is pinned at the build, which re-pins any verdict the
real forms give differently and says so.

**Probes.** The SPEC run's launcher re-run unchanged on shredtower through
`tools/contain/remote.sh` at HEAD `0e00d187`, under `contain.sh` at 3072 MB, peak 239 MB:
the model's `orig` and `fix` outputs (308 lines each) are byte-identical to the SPEC run's;
the compiler census repeats every count (35 positions in 31 defs, 104 constructors, 131
constructions, 28 dispatcher calls, 22 with a variable head, 2 sites with erased fields)
save one more peeling def (2,071). Sources and logs in
`records/probes/session-5ac3cc62-e416-audit.tar.xz`; no ELF.

**The model's red sets beside the mutant table.** `M2-wordcast`, `orig`, `M3-flexex`,
`M4-covidx` and `M5-deadskip` redden exactly what MQ2, MQ2t, MQ3, MQ4 and MQ5 pin. `M1-nocod`
also moves `dead-arm`'s message (refused at `argument arity or type mismatch`), which a
judge holding whole verdicts reddens: MQ1's row now says so. The eight rows of the
smuggling line are the design audit's seven forgeries and `b4-join-use`, `orig` against
`fix` differing at exactly those eight; `peek-arith` and `ex-word-cast` are refused under
both and accept only under `M2-wordcast`.

**W0 today** (`grep` over `lib/lowering`, case patterns and the two declarations
excepted): eleven constructions of the word in nine defs. Four go in the series:
`term->ntalty`'s `t-var` arm (`E413`), its `t-pi` arm (K1), `word-ptys` with its caller
(K4), `expr-case`'s `exty` (K7). The seven left sit in W0's six named defs, `build-binders`'
two moving into K6's helper, so the count of producers from a value's type reaches 0.

**The seven points the SPEC run raised against the design**, each read against the live
code and the direction at the end of `docs/arcs/lowering-and-emit-arc.md` (nothing below
the checker):
1. K1 holds. `rewrite-ty` recurses through the Pi spine and rewrites domains only, so
   leaving them arrows moves no parameter count (`ty-kept-doms` reads the same spine), and
   no pass re-checks the rewritten Sig before `bridge-sig` (`compile-front.chiral:538`). A
   reference to a kept binder in a codomain refuses as `E413` K1 refuses it, 0 measured.
2. K2 holds; the front half was unstated: `term->narms` holds the erased-position map alone,
   so `ntb` is read off K3's entry and `nvars` stays the Core binder count (fix 11). Step 0
   now reads arms' binder counts beside constructions' (fix 17).
3. K3 holds: constructions and arms gain the same `nex` leading positions, so any
   evaluator of the converted Core stays self-consistent.
4. K4 holds: `compile-front.chiral:21` imports the driver.
5. K5 holds and leaves nothing below the checker: the matching only proposes a list that
   `ck-fn` then instantiates and meets. It missed `probe-arms`, which compiles each
   dispatcher arm over the stated parameters and would write a `TFn` whose parameters name
   variables it does not bind (fix 12).
6. K6 holds over ordinary data; it put the placeholders where `ck-branches`' length check
   (`len=? dsts ftys`) and the value's layout refuse them: the `branch`'s `dsts` are the
   fields alone (fix 13). K8 reads an absent list as K6 does (fix 16).
7. K7 holds; it gave no join when every arm is a construction (fix 15), and its "six
   matchers" are five sites (fix 14). Every inference it adds is met by `ck-fn` after.

**The series slots** match `E413`'s plan (`E413` SPEC `:291-310`) exactly: forms at 2,
checker at 4, series b at 6, c2 at 7 promoting P2 from c's last commit at `C2 == C3` or
earlier, the re-aim at 8 beside `E413` step 4b; step 6 needs `E346` commit 2a alone,
which design audit item 9 settles (`clo-widen`), where `E413`'s order 9 also waits on `E363`.

**Fixes.** 1, `case-sty` `:183-191`. 2, `vars-of-kept` `:1176-1188`, `drop-erased-args`
`:1192-1203`. 3, `u-onebyone` `:1471-1473`. 4, FD-17 at `:172`. 5, `run_phase` reaches 201
at `:449`, and 207 is now `E419`'s; 208 stays free. 6, the row split is 5 `F` and 8 `P` and
`W`. 7, MQ1's `dead-arm` message. 8, ML5 (`expr-con`'s absent list, P3), 16 mutants. 9,
step 1's `#(clo)` reads "its scheme is not stated", since K3 keeps the Core declaration as
today. 10, step 1 spells `LCArm`'s `ntb` and `lc-con`'s `targs`. 11 to 17 as listed under
the seven points.

**Prior art.** Nothing new; the SPEC's FD rows resolve (FD-256 `:7045`, FD-233 `:6669`,
FD-232 `:6650`, FD-17 `:172`). The design's R6 stays owed.
