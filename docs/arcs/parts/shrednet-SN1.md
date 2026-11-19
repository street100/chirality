---
row: shrednet/SN1
arc: shrednet
title: the security index, `insecure` and `secure`, carried in the type of every shrednet value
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
  reserves is applied, `insecure` or `secure`. A seat that needs the applied form
  refuses a `insecure` value at check. An upgrade row moves what its producing
  module returns to `secure`, and no file outside that module changes.
- **Serves:** requirement 5 of [[arcs/shrednet-arc]], *"Insecure says so in its
  type, and the upgrade changes only the index"*, observed by a fixture passing
  `insecure` where `secure` is required refused at check, and by each upgrade row
  landing with zero edits outside its producing module.
- **Goal:** [[goals/own-web]], condition 3, its fifth observation
  (`docs/goals/own-web.md:147-150`), under the author's form ruling for shrednet
  (`docs/goals/own-web.md:122-125`): every part is built now in an insecure form
  shaped like the secure one, and nothing sensitive travels on it.
- **What the index records:** one fact per value, whether the seal, the hash or
  the signature its slot reserves has been applied. It carries no
  classification of a datum (the custody bank's per-datum binding,
  `docs/banks/custody.md:165-176`) and no sizing knob. For a value entering
  from the wire, `secure` is what the receiving producer returns after its own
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
and `(def k Sealing clear)`, run under `tools/contain/contain.sh`. They ran under
the working names; with `CryptoForm`, `insecure` and `secure`, none of which any
file under `lib/` or `prog/` holds, they are the same programs, and V5's
collision is the one the rename removes:

| # | the probe | result |
|---|---|---|
| V1 | a holder `hold : (=> (Parcel k) I64)`, a producer `hear : (=> I64 (Parcel k))` returning `(mk k n)` from a generic `mk : (=> (0 l Sealing) I64 (Parcel l))`; main `(+ (hold (hear 3)) (hold (mk k 2)))` | lowers and runs, exit 5. The insecure build's whole pattern, the constant in signatures and as an explicit erased argument, needs no unfolding, and `E243`'s steps lower a global at an index |
| V2 | `need : (=> (Parcel sealed) I64)` handed `(mk k 3)` | `load: type mismatch`. The stuck constant fails closed at a `sealed` seat |
| V3 | `hold` handed `(the (Parcel clear) (parcel 3))` | `load: type mismatch`. Until `CK64`, a holder naming the literal cannot take a produced value, so the checker holds the constant convention |
| V4 | `forge : (=> I64 (Parcel sealed))` built by `(parcel n)`, and `(mk sealed 4)`, each handed to `need` | lowers and runs, exit 7. `sealed` is introduced from a codomain and from a call argument |
| V5 | a global `(def clear (-> I64 I64) …)` beside the kind, main calling `(clear 4)` | `load: clear checked against a non-data type`: the constructor shadows the global (`resolve` tries constructors before globals, `lib/surface/surface.chiral:213-217`). With `protocol/grid` imported beside the kind, the file loads, exit 3, until a site calls grid's `clear` |

**Probes, run by the revisit** 2026-11-18 at `e9e56585` on `bin/chirality-bin`
`e6a7a6cb` (2,118,008 B) under `tools/contain/contain.sh`, each one file under
`prelude/prelude`. The trigger is the `E341` SPEC's S1 to S3
(`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md` §2):
`(need (parcel 3))` builds a `(Parcel secure)` because `con-with-targs` takes the
index from the expected type (`lib/typing/kernel.chiral:1441-1448`), at a seat's
domain and at a higher-order position of either polarity. S1 re-ran here, exit 3.

| # | the probe | result |
|---|---|---|
| H1a | the kind `(data CryptoForm () (insecure))`, one constructor, with V1's whole pattern (constant `k`, generic `mk`, holder, producer) | lowers and runs, exit 5. `E243`'s kind map takes a one-constructor kind |
| H1b | the same kind, a seat `(=> (Parcel secure) I64)` and S1's `(need (parcel 3))` | `load: unknown name secure`. S2 and S3 name the same seat and fail the same way |
| H1c | the same kind, `(the (Parcel secure) (parcel 3))` | `load: unknown name secure` |
| H1d | the same kind beside `(data Other () (secure))`, then S1 | `load: secure checked against a different data type`. Another data's constructor is not a `CryptoForm` |
| H1e | the same kind, `(the (Parcel insecure) (parcel 3))` at a holder of `(Parcel k)` | `load: type mismatch`, V3 unchanged |
| H2 | the kind holding `insecure` and `(declare secure CryptoForm)` with no def, then S1 | lowers and runs, exit 3. A `secure` that seats can name and no constructor carries reopens S1 |
| H3, H4 | the one-constructor kind and, in the program, `(declare secure CryptoForm)` with no def (H3) or `(def secure CryptoForm secure)` (H4), then S1 | lowers and runs, exit 3. A module mints its own index under any name; it converts with no constructor (`kernel.chiral:884`), and `CK64` unfolds only a non-recursive def whose body is a closed constructor |
| W1a to W1h | a witness field typed by the index, `(0 w (case l ((insecure) Unit) ((secure) Unapplied)))` with `(data Unapplied ())` | at `secure` the checker refuses `unit` (W1b), but a divergent def supplies the erased witness, `(-> I64 Unapplied)` recursing or `(def bot Unapplied bot)`, and loads (W1f, W1g); a `(declare bot2 Unapplied)` loads (W1d). At a constant `k` the field type is stuck, so the producer cannot build (W1e). No program with the field lowers: `con: unknown data` (W1a, W1h, a `Bool` arm included) |
| H5 to H7 | the two-constructor kind and a `(Parcel secure)` that is not a constructor term: `(def forge (Parcel secure) forge)`, `(declare forge (Parcel secure))`, a recursive `(-> I64 (Parcel secure))` | H6 does not lower (`forge does not lower`). H5 and H7 lower, and the run diverges before the seat receives a value |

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
subsumption. Question 5 now closes introduction by giving `secure` no
constructor until `enforcement/N54` keeps constructors. The prior art for kept
constructors is `N54`'s, Haskell 2010's export list naming a type without its
constructors, unpinned there (`docs/arcs/enforcement-arc.md:608`). A grep of
`records/findings.md` for `export list`, `abstract data type`, `smart
constructor` and `module abstraction` pins nothing, and Haskell 2010's modules
chapter is not among the pins FD-156 holds. Owed research, unpinned: where the
`Sec` library closes introduction of a high value.

## 3. The delta

The kernel already carries the index's core: a data-kinded parameter checks,
a mismatch at a constructor index is refused, and a generic consumer lowers. Missing:

1. **The kind.** No `data` with `insecure` and `secure` exists, and no shrednet
   type exists to carry one.
2. **Upgrade transparency.** Erased arguments are explicit, so every holder of a
   produced value names its index. If that name is the literal `insecure`, each
   upgrade rewrites every holder. A name owned by the producer keeps holders
   unchanged only if the kernel can see through it, and globals never unfold
   (`kernel.chiral:785`). `checker-core/CK64` owns that unfolding, open. Until
   it lands, the checker itself holds holders to the constant (§2 V3); once it
   lands a holder naming the literal `insecure` loads again and breaks at the
   upgrade, so the census takes over that count.
3. **No introduction of `secure`.** Constructors are uniform in their
   parameters and nothing is private, so any type naming `secure` builds a
   value at it: a codomain and an erased argument (§2 V4), and a seat's own
   domain at every call that hands it a constructor term, at first order and
   at a higher-order position of either polarity (the `E341` SPEC's S1 to S3).
   Every position a type can name `secure` in introduces it, so no count of
   positions holds it. What holds is a kind with no `secure` to name: until
   `enforcement/N54` keeps each shrednet data's constructors in its producing
   module, `CryptoForm` has the one constructor `insecure`, and a type naming
   `secure` fails to load (§2 H1b to H1d). ⚑ *2026-11-18: this item read that
   a census counts every `secure` outside a seat; the `E341` SPEC's S1 to S3
   introduce at the seat itself, `records/shrednet.md` SN-03.*
4. **Composites.** A record whose fields share one index cannot hold a `secure`
   part beside an `insecure` one, and upgrade rows land part by part (`SN30` waits on
   `K58`, `SN33` on `K42`).
5. **The gate.** Requirement 5's negative fixture and the row's census do not
   exist.

**Verdict:** a real delta, items 1, 2, 4 and 5 built here, item 3 held here by
the kind's single constructor and opened only after `enforcement/N54`, item 2's
kernel half `checker-core/CK64`'s.

## 4. The shapes

### Shape A: a closed data kind, producer-owned index constants, one index per part
- **Form:**
  ```
  (data CryptoForm () (insecure))                  ; the kind, its own module; (secure) joins after N54
  (def parcel-crypto-form CryptoForm insecure)     ; in the parcel's producing module
  (data Parcel ((l CryptoForm)) …)                 ; every shrednet data, first parameter
  (def hear (=> … (Parcel parcel-crypto-form)))    ; a producer returns its constant
  (def relay (=> (0 l CryptoForm) (Parcel l) …))   ; a consumer is generic
  (def put-secret (=> (Parcel secure) Secret …))   ; a seat requiring the applied form, once secure exists
  (data Connection ((lp CryptoForm) (lr CryptoForm) (ls CryptoForm)) …)  ; one index per part
  ```
  A holder writes `parcel-crypto-form`, never `insecure`. The upgrade changes the
  constant's body to `secure`.
- **Costs:** the first data-kinded index in `lib/`, on K27's probed path and
  `E243`'s lowering. A constructor site needs an expected type, since an index
  that no field names bare is never solved (`data.chiral:112-117`). A kernel
  change in another arc: conv unfolds an index constant (`checker-core/CK64`).
  A composite's arity grows with the parts it holds.
- **Forbids:** a third constructor; any type naming `secure` until
  `enforcement/N54` lands, and after it a `secure` value built outside its
  producing module (question 5); a `insecure` value at a `secure` seat; until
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
- **Forbids:** `secure` introduction today by construction, the one gain over A.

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
  types, and E puts the fact where a seat cannot read it. B's one gain over A
  is gone both ways: an erased witness is supplied by a divergent def and loads
  (§2 W1f, W1g), and A leaves `secure` with no constructor until
  `enforcement/N54` makes the producing module the only builder (question 5).
  ⚑ *2026-11-18: this read that A's single loss against B was `secure`
  constructible by annotation, held by a census until `N54`; the `E341` SPEC's
  S1 to S3 broke the census, `records/shrednet.md` SN-03.* A refines the row's mechanism: the row has a producer "return
  `insecure`", and under explicit erased arguments that literal would sit in every
  holder. The producer instead returns its index constant, whose body is
  `insecure`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The index's form | RESOLVED: a closed data kind, with the one constructor `insecure` until `enforcement/N54` and `secure` its second after (question 5) | a one-constructor kind carries V1's whole pattern and lowers (§2 H1a). K27 P2, P4, P5 measure refusal and generic lowering for exactly this form (`crypto-primitives-K27.md:94`, `:96-97`), and it is minted `E212`'s `TagLen`, the tree's settled carrier for a two-valued security parameter (`docs/elements/catalog.md:661`); `E243`'s kind map lowers it (`compile-front.chiral:71-79`); FD-72 lands authenticity terms as indices (`records/findings.md:2742`) |
| 2 | How a holder survives an upgrade | RESOLVED: each producing module owns one index constant per part, and holders name it | explicit erased arguments (`buf.chiral:87`) put the index name in every holder; a producer-owned name is the only one an upgrade can move without touching them. The constant is spelled `<part>-crypto-form` (`SN41` §5 question 4), and its `<part>` is the part's spelling as `SN41` rules it, since the name check matches every component against the reserved words: the arc's pointer takes `Signpost` there, so its constant is `signpost-crypto-form`, never `pointer-crypto-form` (`docs/arcs/parts/shrednet-SN41.md` §5, question 7) |
| 3 | The constant seen through by the kernel | DEFERRED(`checker-core/CK64`) | globals never unfold (`kernel.chiral:785`, whose comment plans the unfolding at `:42`). Needed by the first upgrade row, `SN30`, and not by the insecure build (§2 V1). The minimum is conv unfolding a non-recursive def whose body is a closed constructor term, which is `CK64`'s row as written (`docs/arcs/checker-core-arc.md:682`) |
| 4 | Implicit arguments instead | RESOLVED: not needed | they remove the index from call sites and leave it in every signature that returns a produced value, so question 3 still stands; surface-syntax G1 owns them (`docs/arcs/surface-syntax-arc.md:69`) |
| 5 | Closing `secure` introduction | RESOLVED: `secure` has no constructor and no other form until `enforcement/N54` keeps constructors; then it joins the kind, and only a producing module builds at it | every position a type can name `secure` in introduces it: a codomain and an erased argument (§2 V4), and a seat's domain at first order and at a higher-order position of either polarity, since a constructor takes its index from the expected type unchecked (`kernel.chiral:1441-1448`; the `E341` SPEC's S1 to S3). No count of positions holds that, and a `secure` that seats can name and no constructor carries reopens S1 (§2 H2). So the kind is `(data CryptoForm () (insecure))`. A type naming `secure` fails `load: unknown name secure` (H1b, H1c), another data's `secure` is refused at the kind (H1d), and S1 to S3 fail to load. That holds by construction in every program the loader accepts, in `lib/` and `prog/` or outside them, a `.port` codomain included, since each meets the same name lookup (`surface.chiral:207-219`). A module can still mint an index of its own by a `declare` with no def or a self-referential def (H3, H4). It converts with no constructor (`kernel.chiral:884`) and `CK64` never unfolds it, so it reaches no seat naming the applied form, and none can be written until `secure` exists. Three other candidates fail on today's kernel. A witness field typed by the index loads a divergent witness, leaves the producer unable to build at its constant before `CK64`, and does not lower (W1a to W1h). A witness only the producer can build needs privacy, which is `N54` itself. A constructor whose result index is fixed has no form, since a constructor is a name and fields (`lib/surface/parse.chiral:621-636`), and as a kernel change it would leave the `secure` constructor callable from every module, so no `checker-core` row replaces `N54`. When `N54` lands (`docs/arcs/enforcement-arc.md:608`, blocked on `N53`), each shrednet data keeps its constructors in its producing module, and `(secure)` joins the kind in a row of its own before `SN30`, landing requirement 5's seat fixture: the `E341` SPEC's S0, `insecure` refused at a `secure` seat. The arc row already states this form: `secure` has no introduction form until an upgrade supplies one (`docs/arcs/shrednet-arc.md:169`). A `(Parcel secure)` that is not a constructor term reaches no seat: a `declare` with no def does not lower, and a self-referential or recursive def diverges first (H5 to H7). ⚑ *2026-11-18: this row read DEFERRED(`N54`) with a census counting every `secure` outside a seat's negative position as the whole hold; the `E341` SPEC's S1 to S3 build `secure` at the seat itself and at higher-order positions of either polarity, `records/shrednet.md` SN-03.* |
| 6 | A composite holding parts upgraded by different rows | RESOLVED: one `CryptoForm` parameter per part, fields indexed by those parameters | a single index forces equal parts, and staged rows break that; a meet needs a type-level function over stuck globals; a field indexed by its record's parameter loads and lowers (`records/lenses/gaps.md:405`), and a field naming a concrete index does not (K27 P6). `SN40` names the connection's parts (DEFERRED(`SN40`)) |
| 7 | Subsumption, `secure` accepted at a `insecure` seat | RESOLVED: not built | generic consumers cover it; `v-tcon` is invariant (`kernel.chiral:1026-1050`), and adding an order to one data's constructors is a kernel rule for a single type |
| 8 | Which types carry it | RESOLVED: every `data` in a shrednet module carries at least one `CryptoForm` parameter | the row's census; which constant each type takes is its own row's (`SN7`, `SN10`, `SN16`, `SN21`, `SN23`, `SN24`, `SN25`, `SN40`) |
| 9 | The names of the kind and its two values | RESOLVED by `SN41`: the kind `CryptoForm`, the values `insecure` and `secure`, the module `lib/protocol/shrednet/crypto-form.chiral` | `SN41` §5 questions 1 to 4 (`docs/arcs/parts/shrednet-SN41.md`). `Sealing` and `sealed` fail: the bare word `seal` is `E258`'s loader-guarded block, and the word already carries four other meanings in the arc. `clear` fails exactly against grid's global (`lib/protocol/grid.chiral:134`), which the constructor shadows in any module holding both (§2 V5), and grid keeps it. `insecure` and `secure` are the author's words for the two forms (`docs/goals/own-web.md:122-124`), and no `.chiral`, `.prog` or `.port` file under `lib/` or `prog/` holds either, measured 2026-11-18 at `968dde4d`. None of `CryptoForm`'s, `insecure`'s or `secure`'s components is a reserved word of `SN41` question 7. ⚑ *2026-11-18: this row read DEFERRED(`SN41`) with `Sealing`, `clear` and `sealed` as working names; `SN41` failed all three and the design is re-spelled to its names, `records/shrednet.md` SN-01.* |
| 10 | The shrednet module home | RESOLVED: `lib/protocol/shrednet/`, one `MAP.md` line in this build | `MAP.md:127` places port-protocol data layers in `lib/protocol/`; a subdirectory gives the parameter census a set it can walk. The holder count walks all of `lib/` and `prog/` (question 12) |
| 11 | Which payloads require `secure` | DEFERRED(`SN2`) | its own row |
| 12 | Holders after `CK64` | RESOLVED: the census counts every occurrence of the value name `insecure` over `lib/` and `prog/`, outside an index constant's body under `lib/protocol/shrednet/` | before `CK64` a holder naming the literal is refused when a produced value reaches it (§2 V3); after `CK64` it loads and breaks at the upgrade, against requirement 5's second half. Counting the literal keeps question 2's convention checked across that change, on [[decisions/decision-census-gates]]'s every-site rule. An index constant is a `def` of type `CryptoForm` whose body is a bare constructor. The whole-tree count is exact because no other atom `insecure` exists, where grid's `clear` would have been counted with the value (`SN41` §5 question 4) |

**Position sweep.** Not applicable: a kind with one constructor, two after `N54`, builds,
formats, parses, frees, indexes and crosses nothing.

## 6. The mint packet

- **Elements:** one. The kind, the constant convention, the census and the
  fixtures constrain each other: the kind's single constructor holds
  introduction until `N54` and the census pins that constructor list, and the
  census is the only check on the convention once `CK64` lands.
- **Band:** `UNASSIGNED`. The arc holds no band, and the allocator takes the
  next free number ([[decisions/decision-lane-split]]).
- **Catalog row:**
  `| E<NN> | **The security index: every shrednet value's type says whether its reserved crypto is applied.** A closed kind CryptoForm, its names ruled by shrednet/SN41's name check, is the first parameter of every data under lib/protocol/shrednet/. Its one constructor is insecure; secure joins it only after enforcement/N54 keeps each shrednet data's constructors in its producing module, so until then no type names secure and no secure value is built, by construction. Each producing module owns one index constant per part, whose body is insecure until that part's upgrade row; holders name the constant, consumers are generic in the index, and a composite carries one index per part. A native census over lib/ and prog/ judges every shrednet data for the parameter, the kind's constructor list as insecure alone, and every insecure outside an index constant's body, zero today. Until checker-core/CK64 unfolds a constant, a constant converts only with itself and fails closed at the literal | law | none pinned; Russo, Claessen and Hughes's phantom security levels, owed research | internal | requirement 5 of the shrednet arc. K27's probes measure the form (docs/arcs/parts/crypto-primitives-K27.md:94-97), E212's TagLen is the same closed kind, and E243's kind map lowers it; the audit's probes V1 to V5 measure the constant pattern lowering and failing closed; E341's SPEC probes S1 to S3 build secure from a seat's domain, and the revisit's probes H1 to H7 and W1 measure the one-constructor kind refusing every type that names secure | SH |`
- **Ledger row:**
  `| E<NN> | crypto-form | design | the security index: CryptoForm (insecure; secure joins after enforcement/N54; names ruled by shrednet/SN41) in lib/protocol/shrednet/crypto-form.chiral, index constants per producing module, one index per part on composites, the census judge over lib/ and prog/ (parameter, kind constructor list, insecure count) with its residue file, the refusal fixtures for a type naming secure | shrednet/SN1, E243, checker-core/CK64, enforcement/N54, shrednet/SN41 | SH |`
- **Size:** about seven files and 700 lines. `lib/protocol/shrednet/crypto-form.chiral`,
  about 15 lines. A native census judge, about 350, on `prog/shape-census.prog`,
  671 lines, which walks the declarations of `lib/` and `prog/` and leaves
  verdicts to bash; this one adds the kind's constructor list and one name, and
  no arrow polarity. Its shell
  gate, about 150, on `tools/test/closure-linear.sh`'s 137 with the
  residue-file view of [[decisions/decision-census-gates]], and one phase line
  in `tools/test/run-tests.sh`. A residue file, empty today. Fixtures of 10
  to 20 lines each: R1 a type naming `secure` refused at load, the `E341`
  SPEC's S1 to S3 as written among them (§2 H1b, H1c); R2 another data's
  `secure` at a `CryptoForm` index refused (H1d); R3 the literal `insecure`
  at a holder of the constant refused before `CK64` (V3, H1e); A1 a generic
  consumer at a constant; A2 a def naming the constant lowered and run under
  `E243` (§2 V1, H1a); census row C3 a literal `insecure` in a holder's
  signature, blocking until listed; and K1 a run mutant adding `(secure)` to
  the kind, which turns the gate red. Requirement 5's seat fixture,
  `insecure` refused at a `secure` seat, lands with `secure` after `N54`
  (question 5). ⚑ *2026-11-18: this read C1 a `secure` codomain and C2 a
  `secure` call argument blocking until listed and C4 a `secure` seat
  uncounted, with R1 and R2 at a `secure` seat; the census rule they served
  fell to the `E341` SPEC's S1 to S3, `records/shrednet.md` SN-03.* One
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
- **Phantom feature.** None. No `CryptoForm`, no shrednet type and no data-term
  index exist under `lib/`; the unfolding is `CK64`'s, not built.
- **Shape honesty.** The four shapes were distinct. FIX: the grade and mark carriers
  (`E260`, the binder's grade) and `E214`'s callback brand were unconsidered;
  added as Shape E and a line under B. A closed kind stands: it is `E212`'s
  `TagLen` form, FD-72 lands this kind of fact as an index, and a brand or a
  grade puts it where no seat can name it.
- **Decision discipline.** FIX: question 3 deferred to an owed row that now
  exists, repointed at `checker-core/CK64`. FIX: question 5's census counted
  `secure` "outside an argument position", which misses a codomain and a call
  argument, both measured to introduce `secure` (§2 V4), and walked only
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
