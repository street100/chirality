---
row: shrednet/SN1
arc: shrednet
title: the security index, `clear` and `sealed`, carried in the type of every shrednet value
kind: law
origin: new
req: 5
status: draft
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
  `docs/banks/custody.md:165-176`) and no sizing knob.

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
| a def whose signature names a concrete index did not lower (GAP-29); `E243` classifies a parameter as an index when its evaluated kind is a `v-primty`, a `v-tcon` or a refine over one, and lowers it to the word | `records/lenses/gaps.md:397-408`; `docs/arcs/lowering-and-emit-arc.md:311` (`LE34`, `specced`); steps 1 and 2 at `aff047bc`, `e81a2950` | SEEDED: steps built, gate phase 46 in flight in another lane | `E212`, `E214`, `E246` designs |
| opacity: no constructor privacy exists. Every `data` and `def` exports (`docs/arcs/enforcement-arc.md:608`, `enforcement/N54`, open); "private" reads as "not a port" (`docs/banks/module.md:356-358`); an index tied to a value is a constructor-site assertion (`docs/arcs/parts/enforcement-N18.md:449`) | as cited | none | |
| the two forms with no introduction today: a `porttype`, linear and kept out of `.chiral` files (`lib/capability/secret.chiral:21`), and a declared type with no def (`lib/typing/reflect-floor.chiral:21-23`) | as cited | IMPLEMENTED | `Secret`, `Former`, `Rules`, `VHook` |
| no shrednet type and no shrednet module exists; `lib/protocol/` holds the codecs | `docs/banks/wire.md:96`; `ls lib/protocol/` | none | |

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
   (`kernel.chiral:785`). No row owns that unfolding.
3. **No introduction of `sealed`.** Constructors are uniform in their
   parameters and nothing is private, so a def whose result type names `sealed`
   can build one. Structural closure is `enforcement/N54`'s; until it lands
   nothing counts such sites.
4. **Composites.** A record whose fields share one index cannot hold a sealed
   part beside a clear one, and upgrade rows land part by part (`SN30` waits on
   `K58`, `SN33` on `K42`).
5. **The gate.** Requirement 5's negative fixture and the row's census do not
   exist.

**Verdict:** a real delta, items 1, 2, 4 and 5 built here, item 3 counted here
and closed by `enforcement/N54`, item 2's kernel half owed to a new row.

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
  change owed elsewhere: conv unfolds an index constant. A composite's arity grows
  with the parts it holds.
- **Forbids:** a third value; a `clear` value at a `sealed` seat; until
  unfolding lands, a produced value at either literal, since a stuck constant
  converts with neither. That fails closed, so the insecure build loses nothing.

### Shape B: brand types with an erased witness field
- **Form:** `(data Clear () (clear-w))`, `(declare Sealed (type 0))` with no
  def; every shrednet data takes `(L (type 0))` and an erased field `(0 w L)`,
  so building at `Sealed` needs a `Sealed` value and none exists.
- **Costs:** the kind is open, so `(Parcel I64)` builds with witness `5`. The
  upgrade has no in-language introduction: `Sealed` has no constructor, so the
  upgrade adds one to the shared module (an edit outside the producer, and open
  to every module until `N54`), or an extern mints a witness, a crossing that
  crosses nothing. Holders still name `Clear`, so item 2 stands unsolved.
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

## 5. The call

- **Chosen:** Shape A. It is the only shape whose upgrade is one line in the
  producing module: B and D leave every holder naming a literal, and C renames
  types. A's single loss against B, `sealed` constructible by annotation, is the
  absence of constructor privacy, which B escapes only by having no upgrade
  path. A refines the row's mechanism: the row has a producer "return
  `clear`", and under explicit erased arguments that literal would sit in every
  holder. The producer instead returns its index constant, whose body is
  `clear`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The index's form | RESOLVED: a two-constructor data kind | K27 P2, P4, P5 measure refusal and generic lowering for exactly this form (`crypto-primitives-K27.md:94`, `:96-97`); FD-72 lands authenticity terms as indices (`records/findings.md:2742`) |
| 2 | How a holder survives an upgrade | RESOLVED: each producing module owns one index constant per part, and holders name it | explicit erased arguments (`buf.chiral:87`) put the index name in every holder; a producer-owned name is the only one an upgrade can move without touching them |
| 3 | The constant seen through by the kernel | DEFERRED, owed row | globals never unfold (`kernel.chiral:785`, whose comment plans the unfolding at `:42`). Needed by the first upgrade row, `SN30`, and not by the insecure build. The minimum is conv unfolding a non-recursive def whose body is a closed constructor term. Owed as a new `checker-core` row; this run writes one file, so the orchestrating session opens it |
| 4 | Implicit arguments instead | RESOLVED: not needed | they remove the index from call sites and leave it in every signature that returns a produced value, so question 3 still stands; surface-syntax G1 owns them (`docs/arcs/surface-syntax-arc.md:69`) |
| 5 | Closing `sealed` introduction | DEFERRED(`enforcement/N54`) | kept constructors make the producing module the only builder (`docs/arcs/enforcement-arc.md:608`). Until it lands the census counts every `sealed` outside an argument position, zero today, each site in a residue file per [[decisions/decision-census-gates]]. The author's shrednet ruling puts nothing sensitive on this path (`docs/goals/own-web.md:125`) |
| 6 | A composite holding parts upgraded by different rows | RESOLVED: one `Sealing` parameter per part, fields indexed by those parameters | a single index forces equal parts, and staged rows break that; a meet needs a type-level function over stuck globals; a field indexed by its record's parameter loads and lowers (`records/lenses/gaps.md:405`), and a field naming a concrete index does not (K27 P6). `SN40` names the connection's parts (DEFERRED(`SN40`)) |
| 7 | Subsumption, `sealed` accepted at a `clear` seat | RESOLVED: not built | generic consumers cover it; `v-tcon` is invariant (`kernel.chiral:1026-1050`), and adding an order to one data's constructors is a kernel rule for a single type |
| 8 | Which types carry it | RESOLVED: every `data` in a shrednet module carries at least one `Sealing` parameter | the row's census; which constant each type takes is its own row's (`SN7`, `SN10`, `SN16`, `SN21`, `SN23`, `SN24`, `SN25`, `SN40`) |
| 9 | The kind's name | DEFERRED(`SN41`) | `Sealing` here; `seal` already carries three meanings (`SN41`), and the values `clear` and `sealed` are the row's |
| 10 | The shrednet module home the census walks | RESOLVED: `lib/protocol/shrednet/`, one `MAP.md` line in this build | `MAP.md:127` places port-protocol data layers in `lib/protocol/`; a subdirectory gives the census a set it can walk |
| 11 | Which payloads require `sealed` | DEFERRED(`SN2`) | its own row |

**Position sweep.** Not applicable: a kind with two constructors builds,
formats, parses, frees, indexes and crosses nothing.

## 6. The mint packet

- **Elements:** one. The kind, the constant convention, the census and the
  fixtures constrain each other: the census is the convention's only check
  until `N54`.
- **Band:** `UNASSIGNED`. The arc holds no band, and the allocator takes the
  next free number ([[decisions/decision-lane-split]]).
- **Catalog row:**
  `| E<NN> | **The security index: every shrednet value's type says whether its reserved crypto is applied.** A closed kind Sealing with clear and sealed is the first parameter of every data under lib/protocol/shrednet/; each producing module owns one index constant per part, whose body is clear until that part's upgrade row; holders name the constant, consumers are generic in the index, a composite carries one index per part, and a seat requiring the applied form names sealed. A native census judges every shrednet data for the parameter and every sealed outside an argument position, zero today. The upgrade's single-line form waits on a kernel row unfolding an index constant; introduction closes with enforcement/N54 | Not built | K27's probed data-term index, docs/arcs/parts/crypto-primitives-K27.md:94-97; E214's key-and-context index (law) | SH |`
- **Ledger row:**
  `| E<NN> | sealing | design | the security index: Sealing (clear, sealed) in lib/protocol/shrednet/sealing.chiral, index constants per producing module, one index per part on composites, the census judge over lib/protocol/shrednet/, the requirement-5 reject fixture | shrednet/SN1, E243, enforcement/N54 | SH |`
- **Size:** about seven files and 550 lines. `lib/protocol/shrednet/sealing.chiral`,
  about 15 lines. A native census judge, about 250, on
  `prog/gate-closure-linear.chiral`'s 293. Its shell gate, about 120, on
  `tools/test/closure-linear.sh`'s 137, with one phase line in
  `tools/test/run-tests.sh`. A residue file, empty today. Four fixtures of
  10 to 20 lines each: R1 `clear` at a `sealed` seat refused, R2 an index
  constant at a `sealed` seat refused while it is stuck, A1 a generic
  consumer at a constant, A2 a concrete-index def lowered and run under `E243`.
  One `MAP.md` line. No `lib/typing/` change.
- **Related:** [[arcs/shrednet-arc]], [[banks/erasure]], [[banks/custody]],
  [[decisions/decision-census-gates]], `E243`, `E214`, `enforcement/N54`.

Every `E#` named here is already minted. The kernel row in §5 question 3 is
owed, not opened.
