---
row: shrednet/SN1
arc: shrednet
title: the security index, `clear` and `sealed`, carried in the type of every shrednet value
kind: law
origin: new
req: 5
status: audited
updated: 2026-11-18
---

# shrednet/SN1: the security index

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every shrednet value's type states whether the crypto its shape
  reserves is applied, `clear` or `sealed`. A seat that needs the applied form
  refuses a `clear` value at check. An upgrade row moves what its producing
  module returns to `sealed`, and no file outside that module changes.
- **Serves:** requirement 5 of [[arcs/shrednet-arc]], *"Insecure says so in its
  type, and the upgrade changes only the index"*, observed by a fixture passing
  `clear` where `sealed` is required refused at check, and by each upgrade row
  landing with zero edits outside its producing module.
- **Goal:** [[goals/own-web]], condition 3, its fifth observation
  (`docs/goals/own-web.md:147-150`), under the author's form ruling for shrednet
  (`docs/goals/own-web.md:122-125`): every part is built now in an insecure form
  shaped like the secure one, and nothing sensitive travels on it.
- **What the index records:** one fact per value, whether the seal, the hash or
  the signature its slot reserves has been applied. It carries no
  classification of a datum (the custody bank's per-datum binding,
  `docs/banks/custody.md:165-176`) and no sizing knob. For a value entering
  from the wire, `sealed` is what the receiving producer returns after its own
  check passed, the run-time refusal sitting at the producer's exit as `E214`'s
  two named exits place it (`docs/elements/catalog.md:663`).

## 2. What the tree holds

Measured 2026-11-18 at `aedf2266`, reading only.

- **Bank:** [[banks/erasure]]. The index is the bank's shard A applied to a
  two-valued data index: a `q=0` position has no runtime presence
  (`docs/banks/erasure.md:78`), and shard G lowers an erased index position to
  the uniform word (`docs/banks/erasure.md:84`). Its cross-cut "the erased
  witness" (`docs/banks/erasure.md:113-121`) is the nearest pattern: a thing
  present in the type and absent at runtime. [[banks/wire]] holds none of the
  shrednet types the index would ride (`docs/banks/wire.md:96`). [[banks/custody]]
  Shard 2 holds the one designed customer of a data-term index, `E214`
  (`docs/banks/custody.md:183-191`). No bank names a data-term index as a shard;
  that is reported for [[banks/erasure]], and the concept is covered by it.

| what exists | where | rung | reached by |
|---|---|---|---|
| data parameters of three kinds only: `(type 0)`, `Region`, `I64`. 28 parameterised `data` forms under `lib/` and `prog/`, none indexed by a data term | grep of `^(data X ((` over `lib/`, `prog/`, 2026-11-18 | IMPLEMENTED | every indexed data |
| the type-brand precedent the row names: `Buf` indexed by a `Region` brand and an `I64` size | `lib/memory/buf.chiral:34-35` | IMPLEMENTED | `seal-arr`, `seal-bytes` (`:67-68`) |
| a type argument checks against its parameter's kind, any kind `Term`, evaluated in a dependent environment | `check-tparams`, `lib/typing/kernel.chiral:1410-1421` | ENFORCED | every applied data type |
| two constructor values convert only when data name and constructor name agree | `lib/typing/kernel.chiral:862-865` | ENFORCED | conv, subtype |
| an applied data type is invariant in its arguments: `subtype` falls to `conv` for `v-tcon` | `lib/typing/kernel.chiral:1026-1050` | ENFORCED | every seat |
| a bare nullary constructor name elaborates to a constructor term | `resolve`, `lib/surface/surface.chiral:207-219` | IMPLEMENTED | all surface code |
| types and terms share one syntax; `(type n)` is the only type head | `lib/surface/parse.chiral:172-192`, `:216` | IMPLEMENTED | all surface code |
| a constructor's parameters come from the expected type, else are solved only from a field whose type is the bare parameter | `con-with-targs`, `lib/typing/kernel.chiral:1441-1455`; `bare-param`, `lib/surface/data.chiral:112-117` | ENFORCED | every constructor site |
| erased arguments are explicit at every call site; no implicit argument exists | `lib/memory/buf.chiral:87` passes `s n` by hand; implicit arguments are a reserved, unbuilt slot (`docs/arcs/surface-syntax-arc.md:69`) | IMPLEMENTED | every polymorphic call |
| a top-level def never unfolds in the kernel: a global evaluates to a stuck neutral, and two neutrals convert only by name | `lib/typing/kernel.chiral:785`, `:42`, `:884` | ENFORCED | every global |
| the data-term index, probed: `(data TagLen () (t64) (t128))`, `(data Tag ((t TagLen)) …)`; `(Tag t64)` at a `(Tag t128)` seat is `load: type mismatch` (P2); a def generic in `(0 t TagLen)` lowers and runs (P4, P5); a record field naming a concrete index fails `load: data-group: unknown name t128` (P6) | `docs/arcs/parts/crypto-primitives-K27.md:94`, `:96-98` | measured 2026-10-03 | probes only |
| a record field indexed by its own record's parameter loads and lowers | `records/lenses/gaps.md:405` (the K36 probe) | measured 2026-10-04 | probes only |
| a def whose signature names a concrete index did not lower (GAP-29); `E243` classifies a parameter as an index when its evaluated kind is a `v-primty`, a `v-tcon` or a refine over one, and lowers it to the word whatever term fills it, a global included | `records/lenses/gaps.md:397-408`; `docs/arcs/lowering-and-emit-arc.md:311` (`LE34`, `specced`); the kind map, `lib/lowering/compile-front.chiral:63-79`, read by `term->ntalty-targs` at `:111-118`; steps 1 and 2 at `aff047bc`, `e81a2950` | SEEDED: steps built, gate phase 46 in flight in another lane | `E212`, `E214`, `E246` designs |
| opacity: no constructor privacy exists. Every `data` and `def` exports (`docs/arcs/enforcement-arc.md:608`, `enforcement/N54`, open); "private" reads as "not a port" (`docs/banks/module.md:356-358`); an index tied to a value is a constructor-site assertion (`docs/arcs/parts/enforcement-N18.md:449`) | as cited | none | |
| the two forms with no introduction today: a `porttype`, linear and kept out of `.chiral` files (`lib/capability/secret.chiral:21`), and a declared type with no def (`lib/typing/reflect-floor.chiral:21-23`) | as cited | IMPLEMENTED | `Secret`, `Former`, `Rules`, `VHook` |
| no shrednet type and no shrednet module exists; `lib/protocol/` holds the codecs | `docs/banks/wire.md:96`; `ls lib/protocol/` | none | |
| the unfolding this shape needs is rostered: conv unfolds a non-recursive top-level def whose body is a closed constructor | `docs/arcs/checker-core-arc.md:682` (`checker-core/CK64`, open, blocking condition none) | none | `SN30` and every later upgrade row |
| `clear` already names a global: `(declare clear …)` over `(Grid n)` | `lib/protocol/grid.chiral:134`, defined at `:181`; 56 word hits of `clear` under `lib/` and `prog/`, comments included, grep 2026-11-18 | IMPLEMENTED | scriba's terminal |
| names reach every later extent of a blob, imported or not | `records/lenses/gaps.md:391` (PRB-112) | ENFORCED, as a defect | every module |

**Probes, run by this audit** 2026-11-18 on `bin/chirality` at `ec5603a6`
(binary `e6a7a6cb`, 2,118,008 B), each one file under `prelude/prelude` with
`(data Sealing () (clear) (sealed))`, `(data Parcel ((l Sealing)) (parcel (n I64)))`
and `(def k Sealing clear)`, run under `tools/contain/contain.sh`:

| # | the probe | result |
|---|---|---|
| V1 | a holder `hold : (=> (Parcel k) I64)`, a producer `hear : (=> I64 (Parcel k))` returning `(mk k n)` from a generic `mk : (=> (0 l Sealing) I64 (Parcel l))`; main `(+ (hold (hear 3)) (hold (mk k 2)))` | lowers and runs, exit 5. The insecure build's whole pattern, the constant in signatures and as an explicit erased argument, needs no unfolding, and `E243`'s steps lower a global at an index |
| V2 | `need : (=> (Parcel sealed) I64)` handed `(mk k 3)` | `load: type mismatch`. The stuck constant fails closed at a `sealed` seat |
| V3 | `hold` handed `(the (Parcel clear) (parcel 3))` | `load: type mismatch`. Until `CK64`, a holder naming the literal cannot take a produced value, so the checker holds the constant convention |
| V4 | `forge : (=> I64 (Parcel sealed))` built by `(parcel n)`, and `(mk sealed 4)`, each handed to `need` | lowers and runs, exit 7. `sealed` is introduced from a codomain and from a call argument |
| V5 | a global `(def clear (-> I64 I64) …)` beside the kind, main calling `(clear 4)` | `load: clear checked against a non-data type`: the constructor shadows the global (`resolve` tries constructors before globals, `lib/surface/surface.chiral:213-217`). With `protocol/grid` imported beside the kind, the file loads, exit 3, until a site calls grid's `clear` |

**Prior art.** FD-72 lands context, key, use label, peer and channel as type
indices, term equalities that fail the signature (`records/findings.md:2742`).
FD-65 records the published direction for requirements: a smaller set is
accepted where a larger one is required (`records/findings.md:2114`), which is
subsumption, and §2's invariance row is where this kernel departs from it.
FD-64 finds no erasure discipline that lets erased data reach run-time code
(`records/findings.md:2037`), so code cannot branch on the index. A grep of
`records/findings.md` for `phantom type`, `DataKinds`, `promoted`, `Jif`,
`FlowCaml`, `LIO`, `security label`, `type-level label` and `taint` pins no
source for a two-valued security index on a value's type. Owed research,
unpinned: Russo, Claessen and Hughes's `Sec s a` library with phantom levels
(Haskell 2008), Yorgey et al.'s data kind promotion (2012), and Jif's label
subsumption.

## 3. The delta

The kernel already carries the index's core: a data-kinded parameter checks,
a mismatch at a constructor index is refused, and a generic consumer lowers. Missing:

1. **The kind.** No `data` with `clear` and `sealed` exists, and no shrednet
   type exists to carry one.
2. **Upgrade transparency.** Erased arguments are explicit, so every holder of a
   produced value names its index. If that name is the literal `clear`, each
   upgrade rewrites every holder. A name owned by the producer keeps holders
   unchanged only if the kernel can see through it, and globals never unfold
   (`kernel.chiral:785`). `checker-core/CK64` owns that unfolding, open. Until
   it lands, the checker itself holds holders to the constant (§2 V3); once it
   lands a holder naming the literal `clear` loads again and breaks at the
   upgrade, so the census takes over that count.
3. **No introduction of `sealed`.** Constructors are uniform in their
   parameters and nothing is private, so a codomain naming `sealed` or a call
   passing `sealed` as an erased argument builds one (§2 V4). Structural
   closure is `enforcement/N54`'s; until it lands nothing counts such sites.
4. **Composites.** A record whose fields share one index cannot hold a sealed
   part beside a clear one, and upgrade rows land part by part (`SN30` waits on
   `K58`, `SN33` on `K42`).
5. **The gate.** Requirement 5's negative fixture and the row's census do not
   exist.

**Verdict:** a real delta, items 1, 2, 4 and 5 built here, item 3 counted here
and closed by `enforcement/N54`, item 2's kernel half `checker-core/CK64`'s.

## 4. The shapes

### Shape A: a closed data kind, producer-owned index constants, one index per part
- **Form:**
  ```
  (data Sealing () (clear) (sealed))                ; the kind, its own module
  (def parcel-sealing Sealing clear)                ; in the parcel's producing module
  (data Parcel ((l Sealing)) …)                     ; every shrednet data, first parameter
  (def hear (=> … (Parcel parcel-sealing)))         ; a producer returns its constant
  (def relay (=> (0 l Sealing) (Parcel l) …))       ; a consumer is generic
  (def put-secret (=> (Parcel sealed) Secret …))    ; a seat requiring the applied form
  (data Connection ((lp Sealing) (lr Sealing) (ls Sealing)) …)  ; one index per part
  ```
  A holder writes `parcel-sealing`, never `clear`. The upgrade changes the
  constant's body to `sealed`.
- **Costs:** the first data-kinded index in `lib/`, on K27's probed path and
  `E243`'s lowering. A constructor site needs an expected type, since an index
  that no field names bare is never solved (`data.chiral:112-117`). A kernel
  change in another arc: conv unfolds an index constant (`checker-core/CK64`).
  A composite's arity grows with the parts it holds.
- **Forbids:** a third value; a `clear` value at a `sealed` seat; until
  `CK64` lands, a produced value at either literal, since a stuck constant
  converts with neither (`kernel.chiral:884`; §2 V2, V3). That fails closed.
  The insecure build loses nothing: it converts a constant only with itself,
  by name, and passes it as an erased argument, and §2 V1 lowers and runs that
  whole pattern today.

### Shape B: brand types with an erased witness field
- **Form:** `(data Clear () (clear-w))`, `(declare Sealed (type 0))` with no
  def; every shrednet data takes `(L (type 0))` and an erased field `(0 w L)`,
  so building at `Sealed` needs a `Sealed` value and none exists.
- **Costs:** the kind is open, so `(Parcel I64)` builds with witness `5`. The
  upgrade has no in-language introduction: `Sealed` has no constructor, so the
  upgrade adds one to the shared module (an edit outside the producer, and open
  to every module until `N54`), or an extern mints a witness, a crossing that
  crosses nothing. Holders still name `Clear`, so item 2 stands unsolved.
  `E214`'s variant, a brand introduced by a callback generic in it
  (`docs/elements/catalog.md:663`), makes each sealed value's index a fresh
  variable, so no seat can name the applied form at all.
- **Forbids:** `sealed` introduction today by construction, the one gain over A.

### Shape C: a type per form
- **Form:** `ClearParcel` and `SealedParcel`, P3's two-type twin
  (`crypto-primitives-K27.md:95`).
- **Costs:** every holder names a type; each upgrade renames it at every site.
- **Forbids:** requirement 5's second half outright.

### Shape D: an `I64` index, 0 and 1
- **Form:** `(Parcel 0)`, nine built precedents of the parameter kind.
- **Costs:** open over every integer unless the kind is refined; holders name
  literals. Same machinery as A, unnamed.
- **Forbids:** nothing A does not.

### Shape E: a grade on the binder or a mark on the arrow
- **Form:** the fact carried as a quantity-like grade on each binder holding a
  shrednet value, or as a second mark on the Pi beside `E260`'s multiplicity.
- **Costs:** a grade states how a binder is used and a mark rides an arrow
  (`docs/elements/catalog.md:691`); neither sits on a value's type, so a value
  stored in a field or a list carries no fact a seat can read. FD-72 places
  this kind of fact, a term equality the signature can fail, as a type index,
  and keeps grades for two other surfaces (`records/findings.md:2742`). A new
  grade is a kernel change for one type.
- **Forbids:** nothing A does not, at a kernel cost A does not pay.

## 5. The call

- **Chosen:** Shape A. It is the only shape whose upgrade is one line in the
  producing module: B and D leave every holder naming a literal, C renames
  types, and E puts the fact where a seat cannot read it. A's single loss against B, `sealed` constructible by annotation, is the
  absence of constructor privacy, which B escapes only by having no upgrade
  path. A refines the row's mechanism: the row has a producer "return
  `clear`", and under explicit erased arguments that literal would sit in every
  holder. The producer instead returns its index constant, whose body is
  `clear`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The index's form | RESOLVED: a two-constructor data kind | K27 P2, P4, P5 measure refusal and generic lowering for exactly this form (`crypto-primitives-K27.md:94`, `:96-97`), and it is minted `E212`'s `TagLen`, the tree's settled carrier for a two-valued security parameter (`docs/elements/catalog.md:661`); `E243`'s kind map lowers it (`compile-front.chiral:71-79`); FD-72 lands authenticity terms as indices (`records/findings.md:2742`) |
| 2 | How a holder survives an upgrade | RESOLVED: each producing module owns one index constant per part, and holders name it | explicit erased arguments (`buf.chiral:87`) put the index name in every holder; a producer-owned name is the only one an upgrade can move without touching them |
| 3 | The constant seen through by the kernel | DEFERRED(`checker-core/CK64`) | globals never unfold (`kernel.chiral:785`, whose comment plans the unfolding at `:42`). Needed by the first upgrade row, `SN30`, and not by the insecure build (§2 V1). The minimum is conv unfolding a non-recursive def whose body is a closed constructor term, which is `CK64`'s row as written (`docs/arcs/checker-core-arc.md:682`) |
| 4 | Implicit arguments instead | RESOLVED: not needed | they remove the index from call sites and leave it in every signature that returns a produced value, so question 3 still stands; surface-syntax G1 owns them (`docs/arcs/surface-syntax-arc.md:69`) |
| 5 | Closing `sealed` introduction | DEFERRED(`enforcement/N54`); counted here | kept constructors make the producing module the only builder (`docs/arcs/enforcement-arc.md:608`). Until it lands the census holds introduction over the whole tree: it walks every `.chiral` and `.prog` file under `lib/` and `prog/`, since PRB-112 lets a name reach a module that never imported it (`records/lenses/gaps.md:391`), and counts every occurrence of the value name `sealed` except at negative polarity inside a written arrow type, a seat. A codomain, an annotation, a def body, a data field, a call argument and an arrow nested in a domain are all counted, since §2 V4 introduces from two of them. The count is complete over the tree: a value's index converts with `sealed` only through a constructor term of that name (`kernel.chiral:862-865`; a stuck global matches none, `:884`), a constructor is reached by its name alone (`surface.chiral:207-219`), and an index reaches a value's type only from an expected type, an explicit erased argument or a constant's body, each a counted position. Zero today; after an upgrade row, its one site is its constant's body, listed in the residue file with `N54` as owner, per [[decisions/decision-census-gates]]. Outside the tree the count reaches nothing, a named limit `N54` closes. The author's shrednet ruling puts nothing sensitive on this path (`docs/goals/own-web.md:125`) |
| 6 | A composite holding parts upgraded by different rows | RESOLVED: one `Sealing` parameter per part, fields indexed by those parameters | a single index forces equal parts, and staged rows break that; a meet needs a type-level function over stuck globals; a field indexed by its record's parameter loads and lowers (`records/lenses/gaps.md:405`), and a field naming a concrete index does not (K27 P6). `SN40` names the connection's parts (DEFERRED(`SN40`)) |
| 7 | Subsumption, `sealed` accepted at a `clear` seat | RESOLVED: not built | generic consumers cover it; `v-tcon` is invariant (`kernel.chiral:1026-1050`), and adding an order to one data's constructors is a kernel rule for a single type |
| 8 | Which types carry it | RESOLVED: every `data` in a shrednet module carries at least one `Sealing` parameter | the row's census; which constant each type takes is its own row's (`SN7`, `SN10`, `SN16`, `SN21`, `SN23`, `SN24`, `SN25`, `SN40`) |
| 9 | The names of the kind and its two values | DEFERRED(`SN41`), and the build takes SN41's verdict before it lands | `Sealing` here; `seal` already carries three meanings (`SN41`). The value `clear` collides: `lib/protocol/grid.chiral:134` declares a global `clear`, the constructor shadows it in any module holding both (§2 V5), and PRB-112 carries a name to later extents unimported. A whole-tree census also cannot tell grid's 56 word hits of `clear` from the value. `clear` and `sealed` are the row's working names; `SN41`'s check fails on the first and owns the rename |
| 10 | The shrednet module home | RESOLVED: `lib/protocol/shrednet/`, one `MAP.md` line in this build | `MAP.md:127` places port-protocol data layers in `lib/protocol/`; a subdirectory gives the parameter census a set it can walk. The introduction and holder counts walk all of `lib/` and `prog/` (questions 5 and 12) |
| 11 | Which payloads require `sealed` | DEFERRED(`SN2`) | its own row |
| 12 | Holders after `CK64` | RESOLVED: the census counts every occurrence of the value name `clear` outside an index constant's body under `lib/protocol/shrednet/` | before `CK64` a holder naming the literal is refused when a produced value reaches it (§2 V3); after `CK64` it loads and breaks at the upgrade, against requirement 5's second half. Counting the literal keeps question 2's convention checked across that change, on [[decisions/decision-census-gates]]'s every-site rule. An index constant is a `def` of type `Sealing` whose body is a bare constructor |

**Position sweep.** Not applicable: a kind with two constructors builds,
formats, parses, frees, indexes and crosses nothing.

## 6. The mint packet

- **Elements:** one. The kind, the constant convention, the census and the
  fixtures constrain each other: the census is the only check on introduction
  until `N54`, and on the convention once `CK64` lands.
- **Band:** `UNASSIGNED`. The arc holds no band, and the allocator takes the
  next free number ([[decisions/decision-lane-split]]).
- **Catalog row:**
  `| E<NN> | **The security index: every shrednet value's type says whether its reserved crypto is applied.** A closed kind Sealing with two values, written clear and sealed until shrednet/SN41's name check, is the first parameter of every data under lib/protocol/shrednet/; each producing module owns one index constant per part, whose body is clear until that part's upgrade row; holders name the constant, consumers are generic in the index, a composite carries one index per part, and a seat requiring the applied form names sealed. A native census over lib/ and prog/ judges every shrednet data for the parameter, every sealed outside a seat's negative position, and every clear outside an index constant's body, zero today. Until checker-core/CK64 unfolds a constant, a constant converts only with itself and fails closed at either literal; introduction closes with enforcement/N54 | law | none pinned; Russo, Claessen and Hughes's phantom security levels, owed research | internal | requirement 5 of the shrednet arc. K27's probes measure the form (docs/arcs/parts/crypto-primitives-K27.md:94-97), E212's TagLen is the same two-constructor kind, and E243's kind map lowers it; this audit's probes V1 to V5 measure the constant pattern lowering, failing closed, and sealed introduced from a codomain and a call argument | SH |`
- **Ledger row:**
  `| E<NN> | sealing | design | the security index: Sealing (clear, sealed; names per shrednet/SN41) in lib/protocol/shrednet/sealing.chiral, index constants per producing module, one index per part on composites, the census judge over lib/ and prog/ with its residue file, the requirement-5 reject fixture | shrednet/SN1, E243, checker-core/CK64, enforcement/N54, shrednet/SN41 | SH |`
- **Size:** about seven files and 700 lines. `lib/protocol/shrednet/sealing.chiral`,
  about 15 lines. A native census judge, about 350, on `prog/shape-census.prog`,
  671 lines, which walks the declarations of `lib/` and `prog/` and leaves
  verdicts to bash; this one adds arrow polarity and two names. Its shell
  gate, about 150, on `tools/test/closure-linear.sh`'s 137 with the
  residue-file view of [[decisions/decision-census-gates]], and one phase line
  in `tools/test/run-tests.sh`. A residue file, empty today. Fixtures of 10
  to 20 lines each: R1 `clear` at a `sealed` seat refused; R2 an index
  constant at a `sealed` seat refused, which holds before and after `CK64`;
  A1 a generic consumer at a constant; A2 a def naming the constant lowered
  and run under `E243` (§2 V1); and census rows C1 a `sealed` codomain, C2 a
  `sealed` call argument, C3 a literal `clear` in a holder's signature, each
  blocking until listed, and C4 a `sealed` seat in a domain, uncounted. One
  `MAP.md` line. No `lib/typing/` change.
- **Related:** [[arcs/shrednet-arc]], [[banks/erasure]], [[banks/custody]],
  [[decisions/decision-census-gates]], `E212`, `E214`, `E243`,
  `checker-core/CK64`, `enforcement/N54`, `shrednet/SN41`.

Every `E#` named here is already minted. Every roster row named exists:
`checker-core/CK64` at `docs/arcs/checker-core-arc.md:682`, `enforcement/N54`
at `docs/arcs/enforcement-arc.md:608`, and the `shrednet` rows in
[[arcs/shrednet-arc]].

## 7. Design audit, 2026-11-18

**PASS.** No author-tier FLAG. Not minted, by the dispatch.

- **Citation truth.** Every `file:line` in §2 re-read at `ec5603a6`. FIX:
  `E243`'s classification was cited to the arc row, which does not state it;
  repointed at the kind map, `compile-front.chiral:63-79`.
- **Phantom feature.** None. No `Sealing`, no shrednet type and no data-term
  index exist under `lib/`; the unfolding is `CK64`'s, not built.
- **Shape honesty.** The four shapes were distinct. FIX: the grade and mark carriers
  (`E260`, the binder's grade) and `E214`'s callback brand were unconsidered;
  added as Shape E and a line under B. A closed kind stands: it is `E212`'s
  `TagLen` form, FD-72 lands this kind of fact as an index, and a brand or a
  grade puts it where no seat can name it.
- **Decision discipline.** FIX: question 3 deferred to an owed row that now
  exists, repointed at `checker-core/CK64`. FIX: question 5's census counted
  `sealed` "outside an argument position", which misses a codomain and a call
  argument, both measured to introduce `sealed` (§2 V4), and walked only
  `lib/protocol/shrednet/`, which PRB-112 makes incomplete; restated as a
  whole-tree count by polarity, with the completeness argument and the named
  limit outside the tree. The census is then a complete hold over the tree on
  the ruled census-gate form, not a stand-in: `N54` moves the refusal from the
  gate to load. FIX: question 12 added, since `CK64` lifts the checker's hold
  on literal holders (§2 V3) and nothing counted them after. FIX: question 9
  widened to the value names, after the measured `clear` collision (§2 V5).
- **CK64 and the insecure build.** Confirmed by §2 V1 and V2: the insecure
  pattern lowers and runs with no unfolding, and a stuck constant is refused
  at both literals. `SN30` needs `CK64`; nothing before it does.
- **Mint packet.** FIX: the catalog row lacked the kind, reference and class
  cells; rewritten in the form of the latest minted rows (`E335`, `E337`). The
  ledger row cites `CK64` and `SN41`. Size re-based on `prog/shape-census.prog`
  for a whole-tree walk. Band `UNASSIGNED` is correct; one element holds.
- **Position sweep.** Not applicable, as §5 states.
- **Prior art.** As §2 states; the three sources it names stay owed, unpinned.

**Next:** mint, `python3 tools/pack/pack.py shrednet/SN1 --mint`, by the
session.
