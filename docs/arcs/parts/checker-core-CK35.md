---
row: checker-core/CK35
arc: checker-core
title: a linearity for the type variable
kind: law
origin: new
req: 3, 1
status: blocked
updated: 2026-11-07
---

# checker-core/CK35: a linearity for the type variable

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every type binder states whether its variable may stand for a
  linear type, and E159's binder rule holds through it. A linear type given as
  the argument of a binder whose variable may not stand for one is refused. Inside
  a body whose variable may, a value of that variable's type is linear, so an ω
  seat over it is refused at formation and a drop of it is refused where it
  happens. The two no-closure punch fixtures and `mk` are refused, each read by an
  assertion with an admit control beside it.
- **Boundary:** PRB-127 (`records/lenses/problems.md:1781`) and the no-closure
  half of PRB-101 (`:1420`, the dated paragraph at `:1429`), split from
  `checker-core/CK20` by `records/checker-core.md` CK-11. The closure half is
  `E260`'s (`docs/elements/specs/E260-closure-linear-SPEC.md`). A wildcard arm
  dropping fields is `checker-core/CK32`'s. This row also closes the gap the
  DESIGN audit of `CK20` added to `E260`'s rule 1: inside a body that binds
  `(0 A (type 0))`, a capture of a variable of type `A` reads unrestricted
  (`docs/arcs/parts/checker-core-CK20.md:184-190`).
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree
  records as refusing refuses every case it claims to refuse". The rule is
  `E159`'s binder rule, which [[banks/capability]] shard B.3 states as "A held
  port cannot be *copied* into two authorities" (`docs/banks/capability.md:145-150`).
  Requirement 1 is served by the new refusal's assertion.
- **Goal:** [[goals/self-hosting]], condition 4, through requirements 1 and 3.

## 2. What the tree holds

- **Bank:** [[banks/capability]] shard B names q1 linearity as one of four
  mechanisms where "pulling any one leaks" (`docs/banks/capability.md:131-134`)
  and places it at `is-linear` and `linear-binder-bad` (`:145-150`, whose line
  numbers into the kernel predate today's file). The bank says nothing of type
  variables. No bank holds a refraction of the judgment itself, as the arc
  records.

Every `lib/` citation below is at HEAD `f91daa76`. `lib/typing/kernel.chiral`
has no working-tree edit; `lib/module/loader.chiral` has one, so its lines are
read from `git show HEAD:`.

| what exists | where | rung | reached by |
|---|---|---|---|
| linearity judged on the type: a registered atom or a linear data name, `_ false` for everything else, a type variable's neutral included | `is-linear`, `lib/typing/kernel.chiral:335-340` | IMPLEMENTED | `linear-binder-bad`, `ctor-field-types`, the loader's `linear-bad?` |
| the binder rule, quantity 1 only for a linear type | `linear-binder-bad`, `:370-371`; called at the Pi binder (`infer-pi-lin`, `:1044-1051`, the test at `:1047`) and both let binders (`infer-let2` `:1098`, `check-let2` `:1181`) | ENFORCED, Phase 6 | every compile |
| the Pi domain's universe is inferred before the binder rule runs, and only its level is kept | `infer-pi`, `:1032-1039`: `((v-type l1) (infer-pi-lin sig c q st l1 dom cod))` at `:1038` | IMPLEMENTED | every arrow |
| a universe carries a level and nothing else | `t-type (n I64)`, `lib/surface/syntax.chiral:24`; `v-type (n I64)`, `lib/typing/kernel.chiral:26`; `s-type`, `lib/surface/surface.chiral:36`; the surface spelling `(type N)` alone, `parse-type`, `lib/surface/parse.chiral:214-219` | IMPLEMENTED | every type binder |
| a prim type and an applied data type infer `(type 0)` whatever the registries say | `infer`, `lib/typing/kernel.chiral:950` (`t-primty`), `:953` (`t-tcon` to `check-tcon`); `finish-tcon` answers `(v-type 0)`, `:1252-1258` | IMPLEMENTED | every type |
| cumulativity compares levels only; conversion of two universes compares levels only | `subtype`, `:909-910`; `conv-struct`, `:776` | IMPLEMENTED | `subsume`, `conv` |
| a data type's argument is checked against the parameter's kind | `check-tparams`, `:1240-1251`, the check at `:1248` | IMPLEMENTED | every applied data type |
| a constructor re-judges each field under the type arguments, so a linear field at ω is refused at use | `ctor-field-types`, `:1216-1227`, the refusal at `:1222-1224` | IMPLEMENTED | every constructor |
| application checks the argument against the instantiated domain and scales its usage by the binder quantity; no linearity question is asked of the argument | `infer-app2`, `:1074-1085`, `uscale` at `:1084` | IMPLEMENTED | every application |
| the data field rule on the same `is-linear`, judged against a parameter context built at q0 | `linear-bad?`, `lib/module/loader.chiral:556-557`; `params-ctx` `:560-562`; `check-dparams` keeps the parameter's universe only as `(v-type l)`, `:564-573`; `check-dfields` reads the field type's universe at `:582-583` and asks `linear-bad?` at `:588` (HEAD) | IMPLEMENTED, asserted nowhere (`CK15`) | data install |
| a data type with a quantity-1 field is registered linear by name, before its fields are judged | `grp-register`, `lib/module/loader.chiral` (`E242`, `checker-core/CK31`) | ENFORCED, Phase 45 | every data group |
| `E260`'s rule 1 (`captures-linear?`) and rule 3 (`spine-mark`) ask `is-linear sig` of a captured binder's type and of a domain, and its rule 2 adds `is-linear` a `v-pi` arm reading `m` | `docs/elements/specs/E260-closure-linear-SPEC.md:269-277`; its deliberately unbuilt list names this row for the two punch fixtures, `mk`, a capture of an `A`-typed variable and "a marked closure dropped through `drop`", `:410-414` | DESIGNED (specced) | nothing yet |
| the two punch fixtures read as accepted on purpose: each a `gtf-ka` row naming PRB-101, "RED the day it is refused: that is the signal to give it a `; want:` line and move it to `reject`" | `prog/gate-test-floor.chiral:29-32`, the rows at `:233-234`; the file is untracked at HEAD | IMPLEMENTED | Phase 12 |

**Probes, re-run 2026-11-07 at `f91daa76`.** Each with `(ulimit -s unlimited;
bin/chirality check FILE)` on the working tree's `bin/chirality-bin`, sha256
`de80e2bae703…`, which is the binary CK-11 measured. Imports resolve through the
working tree's `prelude/prelude` and `ports/ports`, neither of which carries an
edit. `tools/test/samples/punch/` is untracked at HEAD (`git ls-files` returns
nothing for it), so the two fixtures exist in the working tree only. The last
five probes are one `compile-main` each over `prelude/prelude` and `ports/ports`
with `drop : (-> (0 A (type 0)) A I64)` defined.

| source | result |
|---|---|
| `tools/test/samples/punch/reject_unbound_linear_drop_at_omega.prog`: `(drop Fd (adopt-fd 5))` | OK, exit 0 |
| `tools/test/samples/punch/reject_unbound_linear_used_twice.prog`: `use2 : (=> (0 A (type 0)) (=> (1 x A) Unit) A Unit)` applies `k` twice to one `(adopt-fd 5)` | OK, exit 0 |
| `mk : (=> (0 A (type 0)) (=> Unit A) I64)`, body `(drop A (gen unit))`, called `(mk Fd (the (=> Unit Fd) (lam (v) (adopt-fd 5))))` | OK, exit 0 |
| `(case (the (Maybe Fd) (some (adopt-fd 5))) ((none) 1) ((some f) 0))` | `load: linear field val`, exit 1 |
| `wrap : (-> (0 A (type 0)) (1 x A) (Maybe A))`, body `(some x)`, called at `Fd` | `load: linear binder usage mismatch`, exit 1: the `1` binder is audited against the ω field |
| `(drop Fd (halt Fd "x"))` | OK, exit 0 |
| `(def f (-> (w m (Maybe Fd)) I64) (lam (m) 0))`, no value of the type built (DESIGN audit, 2026-11-07, at `61fe8f3d`, whose `lib/` is `f91daa76`'s) | OK, exit 0: `check-tparams` admits `Fd` at `(type 0)` and `Maybe` is in no registry |
| `(drop (Maybe Fd) (the (Maybe Fd) (none)))` (same audit) | OK, exit 0 |
| control: `(let ((1 g (adopt-fd 5))) (drop Fd g))` | `load: let binder usage mismatch`, exit 1 |

So a bound linear value reaching an ω seat is refused by usage scaling, a
constructor at a linear type is refused by its field rule, and a fresh value at
a seat a type variable opens is refused by nothing. A data type applied to a
linear type and written only as a type is refused by nothing either: the
field rule fires at a constructor, not at `(Maybe Fd)`. Inside `mk` the seat's
domain is the variable itself, and no check on instantiated types reaches it.

**The census, 2026-11-07, at `f91daa76`.** Method: a reader over the surface
s-expressions of every tracked `.chiral`, `.prog`, `.port` and `.manifest` under
`lib/` and `prog/` (341 files, 9,487 top-level forms, from `git archive HEAD`).
A polymorphic signature is a `def`, `declare` or `extern` whose arrow, flattened
through curried results, holds a binder `(q X (type N))`; it is counted once per
file and name. The linear types are the nullary `porttype` names, the indexed
`porttype` names and every `data` with a field written `(1 f T)`, the rule
`grp-register` applies; each name is resolved through the using file's import
closure, so `lib/lowering/upper/lower.chiral`'s unrestricted `St` is kept apart
from `prog/demo/tomodachi.chiral:47`'s linear one. An instantiation is an
application of a polymorphic name whose argument at a type-binder position is a
linear type, a data type applied to one, or a marked arrow. Type arguments are
explicit at every call in this tree (`(foldl Str (List Binding) …)`,
`prog/prapanca/core/bind.chiral:64`), and no `def` binds a type to a name, so no
instantiation hides behind an alias. A variable forwarded from one polymorphic
body into another is followed to a fixpoint. A constructor whose parameters are
solved from its arguments with no type written is not seen; `ctor-field-types`
already refuses those at a linear type. Script and output are in the session
scratchpad and are not tracked.

| measured | figure |
|---|---|
| polymorphic signatures | **93** (87 names), **129** type binders, every one `(0 X (type 0))` |
| parametric data types | **15** |
| linear types | 9 porttype atoms (`Backend`, `Clock`, `Env`, `Fd`, `LSock`, `Pty`, `Secret`, `Sock`, `Timer`), 1 indexed porttype (`Pool`), 71 data names with a quantity-1 field |
| polymorphic signatures instantiated at a linear type | **2**, both externs: `exit` and `halt`, `lib/ports/process.port:13-14`, `(0 A (type 0))` with `A` in the result only |
| sites | **22**: `halt` 21, `exit` 1, in 4 files (`lib/memory/mem-region.chiral:44`, `prog/demo/sensor-core.chiral`, `prog/demo/tomodachi.chiral`, `prog/demo/wl-client.chiral`), at 8 linear data types (`AllocR`, `FwdR`, `St`, `WPR`, `WPB`, `EnumR`, `CfgR`, `WlUp`). None at a porttype atom |
| `def`s instantiated at a linear type, directly or by a forwarded variable | **0** |
| a polymorphic signature with a quantity-1 binder of a variable's type | **0** |
| parametric data applied to a linear type | **1** site, `(List Env)` in `prog/samples/e106_reject_list_cap.chiral:11`, a rejection sample no gate script names. `(Maybe Fd)` appears nowhere |
| polymorphic signatures binding the variable, or a data type over it, at a quantity other than 1 | **87 of 93**, **115 of 129** type binders, across 21 files; the six that do not are `seal`, `exit`, `halt`, `m-empty`, `s-empty` and `prog/samples/e204_reject_pure_exit.prog`'s `exit` |
| parametric data holding a parameter in a field at ω | **14 of 15** |

The same reader over the tracked `tools/test/samples/` as well (604 files)
adds one data instantiation that a gate reads: `(Ln Cap)` in
`tools/test/samples/e242/P4.chiral:6-8`, where `Ln`'s parameter is `(type 0)`
and its field `(1 x A)`, judged by Phase 45 row P4 against the needle
"function parameter of a linear type at quantity omega"
(`prog/gate-linear-record.chiral:99`, `:122`).

⚑ *Re-taken by the DESIGN audit, 2026-11-07, by `git grep HEAD` over `lib/` and
`prog/`.* The quantified binder `(q X (type N))` occurs 131 times; two sit inside
string literals (`lib/typing/diag.chiral:477`, `prog/gate-seal.chiral:157`),
leaving **129**. They head 91 file-and-name signatures on one line and two more
across a line break (`prog/prapanca/fsm.chiral:23-24`, `:40-41`), **93**, over 87
distinct names, where the table read 85; the figure is corrected. The
parametric data heads number **15** after two comment lines. `halt` and `exit` at
`AllocR`, `FwdR`, `St`, `WPR`, `WPB`, `EnumR`, `CfgR` and `WlUp` number 21 and 1,
**22**, each of those a data type with a `(1 f T)` field; every other `halt` and
`exit` site takes `I64`, `Bytes`, `EmitR`, `(List Asm)`, `Unit` or `Str`. The
porttype heads are the nine atoms and `Pool` the table lists. The method can miss
an instantiation by three roads, and none carries one at HEAD: a type binder
nested in a domain (a rank-2 parameter), which flattening through curried results
does not reach, and the grep for one returns nothing; a polymorphic name used as a
value and applied later through another binder, and every reference to the 87
names outside a head is a call, a comment or a profile's port list; and a type
bound by a `let`, of which there is none. A constructor whose parameters are solved
is the fourth road, closed by `ctor-field-types` as above. The census reads HEAD,
and the working tree carries uncommitted edits to 40 `lib/` files, so the build's
first step re-takes it.

**Prior art.** Linear Haskell names this fork and sides against kinds:
`LINHASKTEX:2693` "is to separate types into two kinds: a linear kind and an
unrestricted" and `LINHASKTEX:2694` "kind. Values with a type whose kind is
linear are linear, and the" others are unrestricted, citing Mazurak 2010 and Tov
2011 as that family; its cost argument is `LINHASKTEX:2737` "In contrast, in a
two-kind system, a function must declare the" exact linearity, and for data
`LINHASKTEX:2746` "is contained in a type, the container type must be linear"
too (pinned under FD-51). Idris 2 puts the multiplicity on binders with
`IDRISQTT:50` "If there is no multiplicity annotation, the argument is
unrestricted." (pinned under FD-26), and FD-65 reads it beside GHC as
languages that added grades to existing code defaulting to the top element.
Rust carries both directions of the default in one language: a type parameter is
`Sized` unless relaxed, `RUSTDST:17` "By default, any type parameter or
associated type has a `Sized` bound, unless it is relaxed using `?Sized`."
(pinned under FD-26), while a generic `T` moves unless bounded `Copy`. System F°
(Mazurak, Zhao and Zdancewic, TLDI 2010), Alms's qualifier-bounded type
variables (Tov and Pucella, POPL 2011) and Rust's `Copy` are unpinned; they are
the owed research `CK20` already lists (`docs/arcs/parts/checker-core-CK20.md`
§6, *Needed and unrostered*). No outward query was run this stage.

## 3. The delta

The kernel judges linearity on the type and quantity on the binder. A type
binder's universe carries a level and no linearity (`syntax.chiral:24`,
`kernel.chiral:26`), and `is-linear` answers `_ false` for the variable's
neutral (`:340`), so inside a polymorphic body a value of the variable's type is
unrestricted, and at instantiation no judgment compares the argument's linearity
with what the body assumed. The registries say which constants are linear, and
the kinds never carry it: `infer` gives `Fd` and every linear data type the
universe `(type 0)` (`:950`, `:1252-1258`). Missing:

1. a linearity on the universe, so a type binder states whether its variable may
   stand for a linear type;
2. the universe a type inhabits stating its linearity, read from the registries
   `is-linear` already reads, so `Fd` and a linear data type inhabit the
   linear-capable universe;
3. cumulativity ordering the two, an unrestricted type admitted where a
   linear-capable variable is bound and refused the other way, which refuses the
   instantiation at the existing `check` of the argument against the binder's
   domain (`infer-app2`, `:1078`) and of a data argument against its parameter
   (`check-tparams`, `:1248`);
4. `is-linear` answering from the context for a variable bound at the
   linear-capable universe, which puts the Pi rule, both let rules, the
   constructor rule, the data field rule and `E260`'s rules 1 and 2 in force
   inside a polymorphic body with no new site;
5. a written form for whichever side the default leaves unwritten, and the
   default itself, which the census in §2 prices;
6. the refusal named and asserted with its controls.

**Verdict:** a real delta. Nothing in the tree carries a linearity on a kind.

## 4. The shapes

`CK20` §4 left three starting shapes (`docs/arcs/parts/checker-core-CK20.md:237-277`).
F and H are restated with today's measurement. G splits by carrier.

### Shape F: re-judge the binder rule at the instantiated seat
- **Form:** `infer-app2` asks `linear-binder-bad sig q dom` of the instantiated
  domain before it scales, the Pi seat's twin of `ctor-field-types`.
- **Costs:** one arm, one `Subject`, and Phase 6's text for a bound value at such
  a seat moves.
- **Forbids:** the two punch fixtures. Not `mk`: the drop sits at `drop A`, where
  the domain is the variable, and `mk`'s instantiated type holds no ω seat at
  `Fd`. Incomplete alone, and under G it is redundant, since every instantiated
  domain is either a constant the formation rule judged or a variable whose kind
  bounds what it may be instantiated at.

### Shape H: bind every call result
- **Form:** the elaborator binds each argument that is a call at a quantity its
  type sets, so `uscale` has a variable to count.
- **Costs:** a rewrite at every application.
- **Forbids:** what F forbids, and it misses `mk` for the same reason: the binder
  over `(gen unit)` has type `A`, binds at ω, and the drop passes.

### Shape G1: the linearity on the universe (System F°'s kinds)
- **Form:** `t-type`, `v-type`, `s-type` and `c-type` gain a `Qty` field beside
  the level: `qw` for a universe of unrestricted types, `q1` for one whose types
  may be linear. `infer` gives a registered atom, a registered data type and a
  marked arrow (`E260`) the `q1` universe, everything else `qw`, and a universe
  inhabits `(type n+1)` at `qw`. `subtype` admits `qw` below `q1` at a level
  that fits; `conv` compares the field by `qeq`. The Pi binder rule reads the
  domain's universe, which `infer-pi` already infers (`:1038`); `is-linear` takes
  the context and answers true for a variable bound at a `q1` universe; the field
  rule reads the field type's universe, which `check-dfields` already infers
  (`loader.chiral:582-583`). A type argument at the wrong universe fails the `check`
  `infer-app2` and `check-tparams` already make. A constructor's type arguments,
  taken from an expected `v-tcon` or solved by `solve-con-params`, meet no kind
  check (`con-with-targs`, `kernel.chiral:1271-1286`); `ctor-field-types` judges
  each field under them (`:1289`), which refuses a linear type in an ω field, so
  the constructor path needs no new site under this shape or G2.
- **Costs:** 50 lines over 11 files construct or match a universe
  (`git grep '(t-type \|(v-type \|(s-type \|(c-type '` over `lib/` and `prog/`,
  `f91daa76`), each gaining a slot, five of them in three lowering files. `is-linear`
  and its two wrappers take the context, over seven call lines. A refusal name for a type argument at the
  wrong universe, or the text reads `type mismatch` between two types the
  printer must tell apart. A surface spelling.
- **Forbids:** a linear type at a binder that did not ask for one, and an
  unrestricted use of a value whose type may be linear. Wanted. It refuses the
  two fixtures at `drop`'s and `use2`'s binder, and `mk` at its own binder or,
  with `mk` written linear-capable, at `drop A` inside it.

### Shape G2: the linearity on the binder, read at each instantiation
- **Form:** the universe stays as it is. A type binder carries a flag, held in
  the context entry, and every site that instantiates a binder (`infer-app2`, the
  constructor parameter solver, `check-tparams`) asks `is-linear` of the argument
  when the flag says unrestricted. `is-linear` reads the flag for a neutral.
- **Costs:** a flag in `Ctx` (`kernel.chiral:421`) and in the Pi's binder, a new
  test at the two instantiation sites G1 reaches by its `check` (`infer-app2`,
  `check-tparams`), the constructor path being the field rule's under either
  shape, and none of the universe edits. Not measured in lines. The kind of `Fd` stays `(type 0)`, so the registries remain the
  only statement of linearity and two judgments say what one type is.
- **Forbids:** what G1 forbids, at the sites someone remembered to give the test.
  An instantiation path added later, a partial application of a type argument or
  a new binding form, is open until it gets one.

## 5. The call

- **Chosen:** Shape G1. F and H miss `mk`. G2 and G1 refuse the same set today,
  and G2 does it with a test bolted onto each site that instantiates a binder,
  while G1 puts the linearity in the universe the type already inhabits, so the
  `check` every instantiation already performs is the refusal. The choice rests
  on that structural reason; G2's line cost was not taken. `kernel.chiral:330`
  states the tree's premise, "linearity is a property of the type", and a
  property of a type is what its universe says. `CK20` question 1 resolved the
  same premise for closures (`docs/arcs/parts/checker-core-CK20.md:346`).

**The rules, as the SPEC will state them.**

1. **Universe.** `(type n q)`, `q` in `{q1, qw}`; `(type n q) : (type n+1 qw)`.
   A `q0` qualifier is refused at parse.
2. **Kind of a type.** `infer` of `t-primty n` is `(type 0 q1)` when `n` is in
   `latoms`, of `t-tcon dn …` is `(type 0 q1)` when `dn` is in `ldatas`, of a
   marked arrow is `q1` once `E260` lands, of a variable is the universe the
   context gives it, and `qw` otherwise. A refinement takes its base's.
3. **Order.** `(type a p) <: (type b q)` iff `a <= b` and `p` fits under `q`,
   with `qw` below `q1`: a type whose values may be used freely may stand where
   the body uses a value exactly once (`qfits`, `lib/typing/qtt.chiral:40-45`,
   admits a `q1` count under a declared `qw`). The reverse is refused.
4. **Linearity.** `is-linear sig c v` is `is-linear sig v` for a constant and,
   for `v-ne (n-var l) _`, true iff the context's type at `l` is a `q1` universe.
   The Pi rule reads the domain's universe directly.
5. **Data.** A parameter's universe is its kind, `check-tparams` checks each
   argument against it, and the field rule reads each field type's universe.
   Linearity of a data type stays per name, `E242`'s rule.
6. **Refusal.** A type argument at a universe whose qualifier does not fit is
   refused in `subsume` as `(r-linear (subj-type-arg) q)`, the evidence shape
   `E157` gave the Pi and let binder rules (`kernel.chiral:361-367`).

**Scope.** Under rule 5 a data type over a linear-capable parameter is linear
whatever its argument, F°'s conservative reading; Alms's qualifier that follows
the argument (`(LBox I64)` unrestricted) is not built, and no consumer of it
exists: §2's census finds no data type applied to a linear type outside two
rejection fixtures.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | **The default.** `(type 0)` unrestricted, with the linear-capable universe written; or `(type 0)` linear-capable, with the unrestricted universe written, as Rust's `Copy` | **NEEDS-AUTHOR** | `records/author-calls.md:756`, opened 2026-11-07 for this row and waiting on the count, now taken. Stated below |
| 2 | Carrier: the universe or the binder | RESOLVED: the universe, Shape G1 | above; `kernel.chiral:330` |
| 3 | The written form of the non-default side | RESOLVED, extending the stated reason of the ruling at `records/author-calls.md:538` | that ruling put a quantity on the arrow head the way a binder writes it, `->1` and `=>1`, because the form "spells the field it sets, reuses the numeral the binder already uses" (`docs/arcs/parts/checker-core-CK20.md:382-383`). The universe's field is a quantity on the head the same way: `(type1 0)` for the linear-capable universe under arm (a), `(typew 0)` for the unrestricted one under arm (b), `w` being the binder's ω (`is-quant`, `lib/surface/parse.chiral:55`). The author's veto stands, since `:538` ruled the arrow alone |
| 4 | Does a data type's linearity follow its argument | RESOLVED: no | zero consumers in §2's census; `E242` registers linearity per name (`checker-core/CK31`). ⚑ FD-166 (2026-11-07): Rust, Move and Austral do make the data type's class follow its arguments; the resolution stands on the census, and `:756`'s (a-i) is the reverse derivation, which no surveyed language has |
| 5 | Dedicated refusal or `type mismatch` | RESOLVED: dedicated, rule 6 | requirement 1 counts arms; the subjects sum at `lib/typing/diag.chiral:80-92` already carries the Pi and let binder subjects |
| 6 | `halt` and `exit` | RESOLVED: under arm (a) both take the linear-capable universe; under arm (b) neither changes | §2: 22 sites instantiate them at linear data. `A` occurs in their results only and neither returns, so a linear `A` mints nothing that runs |
| 7 | `seal`'s result variable, `lib/memory/seal.chiral:18` | DEFERRED to `E258` (`memory-discipline/M9`) | no site seals at a linear result (§2; `tools/test/samples/e258/k4_linear.prog:10` seals at `I64`). Under arm (a) it stays unrestricted until a block must return a linear value, and `E258` owns that signature |
| 8 | Is Shape F still owed beside G1 | RESOLVED: no | §4, F's *Forbids* |
| 9 | Order with `E260` | RESOLVED: whichever builds second carries the seam | `E260`'s rule 1 (`captures-linear?`) and rule 3 (`spine-mark`) call `is-linear sig`, and its rule 2 adds the `v-pi` arm (`docs/elements/specs/E260-closure-linear-SPEC.md:269-277`); rule 2 of this design gives a marked arrow the `q1` universe. The later build passes the context at `E260`'s two calls, sets the arrow's universe from `m` in `infer-pi2` (`kernel.chiral:1052`), and adds G4 and G5 below to its gate. Built first, `E260` leaves open only what `E260-closure-linear-SPEC.md:410-414` already lists as this row's; no case it refuses reopens. Built second, `E260` builds from a SPEC whose step 3 names `is-linear sig` with no context, so its SPEC is revisited first (*Needed and unrostered*) |

### The fork, as it goes to the author

**In plain words.** A type variable today may stand for any type, and its body
treats its values as copyable, so a file handle passed through one can be
dropped or used twice. The fix makes every type variable say whether it may
stand for a linear type. One of the two spellings has to be the plain
`(type 0)`, and the tree has 129 type binders, all written `(0 A (type 0))`.

- **(a) `(type 0)` stays unrestricted; a variable that may stand for a linear
  type is written `(type1 0)`.** Measured cost: **2** signatures change, the
  externs `halt` and `exit`, for their **22** call sites at linear data types. No
  `def` changes, no data declaration changes, and no body changes. One gated
  fixture changes, `tools/test/samples/e242/P4.chiral:6`, whose `Ln` holds a
  `(1 x A)` and is applied at `Cap`, so its parameter becomes `(type1 0)` or
  Phase 45's P4 reads a new refusal. The ungated
  `prog/samples/e106_reject_list_cap.chiral` keeps its rejection and is refused
  earlier, at `(List Env)`, with new text. Every new linear-polymorphic
  function asks for the form. This is the default GHC and Idris 2 chose when
  they added grades to existing code (FD-65), and the direction of Rust's
  `Sized` (`RUSTDST:17`).
- **(b) `(type 0)` becomes linear-capable; an unrestricted variable is written
  `(typew 0)`.** Measured cost: **87 of 93** polymorphic signatures (**115 of
  129** type binders) bind a value of the variable's type, or of a data type over
  it, at a quantity other than 1, and each is refused at formation until its
  binder is written `(typew 0)`. **14 of 15** parametric data types hold a
  parameter in a field at ω, `List`, `Maybe` and `Pair` among them, and each is
  refused at declaration until its parameter is written `(typew 0)`. `halt`,
  `exit`, `seal` and P4 change nothing. A generic function that copies or drops
  its argument says so, as Rust's `Copy` bound does.

The two arms accept and refuse the same programs once written; they differ in
which side carries the mark. The author call is `records/author-calls.md:756`,
`unreviewed`.

## 6. The mint packet

- **Elements:** one. The universe field, the kind of a constant, the order, the
  context-reading `is-linear` and the refusal constrain each other: without rule
  3 the instantiation passes, without rule 2 `Fd` inhabits the unrestricted
  universe and the Pi rule, reading that universe, admits `(w _ Fd)`, and without
  rule 4 the linear-capable body drops what it holds.
- **Band:** `UNASSIGNED`. The arc reserves no block.
- **Catalog row:**
  `| E<NN> | **A type variable states its linearity**: a universe carries a quantity, `(type n q)` with `q1` for a universe whose types may be linear and `qw` for an unrestricted one; a registered atom, a registered data type and a marked arrow inhabit the `q1` universe; cumulativity admits `qw` below `q1`, so a linear type given to an unrestricted type binder or data parameter is refused at the check that instantiates it; `is-linear` answers true for a variable bound at `q1`, so E159's binder rules, the constructor and data field rules and E260's capture rule hold inside a polymorphic body. Refuses PRB-127, the no-closure half of PRB-101 (`reject_unbound_linear_drop_at_omega.prog`, `reject_unbound_linear_used_twice.prog`) and CK-11's `mk`. The default spelling is the author call at `records/author-calls.md:756` | design; `lib/surface/syntax.chiral`, `lib/surface/surface.chiral`, `lib/surface/parse.chiral`, `lib/surface/pretty.chiral`, `lib/typing/kernel.chiral`, `lib/typing/diag.chiral`, `lib/module/loader.chiral`, `lib/ports/process.port` | linear and unrestricted kinds, System F°, Alms (law) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A type variable states its linearity: the universe's quantity, the kind of a linear constant, the order `qw` below `q1`, `is-linear` over a variable, the type-argument refusal. Check: a gate phase with R1 `reject_unbound_linear_drop_at_omega.prog`, R2 `reject_unbound_linear_used_twice.prog`, R3 `mk` at `Fd`, R4 `mk` written linear-capable (its `drop A` refused), R5 an ω binder of a linear-capable variable, R6 an ω let of a value of that variable's type, R7 `(Maybe Fd)` written as a type with no value of it built, `(w m (Maybe Fd))` on a def's binder (it checks today, §2; the constructor form `(some (adopt-fd 5))` is refused today by `load: linear field val` and stands beside it as a control under every mutant), R8 a data declaration with a linear-capable parameter in an ω field, each refused; A1 `(drop I64 5)`, A2 a linear-capable `use1` applied once at `Fd`, A3 the same `use1` at `I64`, A4 `halt` at a linear data type, each admitted; G4 a capture of a variable of linear-capable type into an unmarked closure refused and a partial application over such a variable bound at an ω let refused (E260's rules 1 and 3 given the context), G5 a marked closure given to `drop` refused (E260's unbuilt list, its SPEC `:410-414`), both carried by whichever of this element and E260 builds second, with the mutant `infer-pi2` giving a marked arrow `qw` (G5 checks); four mutants, each with its pinned red set: the qualifier left out of `subtype` (R1, R2, R3, R4, R7 check), `infer` giving a registered atom `qw` (R1, R2, R3, R7 check, and Phase 6's ω Pi-binder rows over a porttype, since rule 4 has the Pi rule read the domain's universe), `is-linear`'s variable arm removed (R6 checks), the field rule ignoring the field's universe (R8 checks); the two punch fixtures given `; want:` lines and their `gtf-ka` rows (`prog/gate-test-floor.chiral:233-234`) removed, Phase 12 reading them refused; the census of targets that check today unchanged but for the sites §5's arm names; BUILD RULE `C1 == C2` | `checker-core/CK35` | SH |`
- **Size:** about 14 files and 190 lines under arm (a). The universe field is 50
  pattern lines over 11 files (measured, §4), about one line each. `infer`'s two
  arms, `finish-tcon` and the universe's own universe about 10. The order in
  `subtype` and `conv` about 4. `is-linear`'s context over its seven call lines
  (`kernel.chiral:371`, `:1047`, `:1098`, `:1181`, `:1223`;
  `loader.chiral:557`, `:588`) about 12, and `check-dparams` and `check-dfields`
  keeping the qualifier about 6. The `Subject` arm and its rows in the
  `diag.chiral` tables about 8, as `CK20` sized its own. The spelling in
  `parse-type` about 6 and the printer about 3. `halt` and `exit` 2 lines, P4 1.
  A gate script with eight refusals, four admits and four mutants, and committing
  the two punch fixtures, which are untracked today, about 100, plus one
  `run_phase` line. Their two `gtf-ka` rows leave `prog/gate-test-floor.chiral`
  and the fixtures gain `; want:` lines, about 4. Arm (b) replaces the 3 signature and fixture lines with 87
  signature lines over 21 files and 14 data declarations, about 100 more lines.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK20` (`E260`),
  `checker-core/CK31` (`E242`), `checker-core/CK15`, `checker-core/CK18`,
  `memory-discipline/M9` (`E258`), `records/lenses/problems.md` PRB-101 and
  PRB-127, `records/checker-core.md` CK-11, [[records/findings]] FD-26, FD-51,
  FD-65.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| pinned sources for System F°, Alms and Rust's `Copy` | §2's prior art names them and no pin in the tree carries any of the three | a `research` run, an `FD` row; the same owed run `CK20` §6 lists |
| ~~the author-call row's text~~ | discharged: `records/author-calls.md:756` now carries "⚑ **Count taken 2026-11-07**" with §5's figures (DESIGN audit, 2026-11-07) | nothing |
| a `revisit` of `E260`'s SPEC, if this row builds first | its step 3 writes rule 1 and rule 3 as calls to `is-linear sig` (`docs/elements/specs/E260-closure-linear-SPEC.md:269-277`), which take a context once this row builds, and its gate carries neither G4 nor G5 | a `revisit` run on that SPEC, triggered by this row's build |
| the spelling under question 3 | it extends the reason of a ruling that named the arrow alone | carried beside question 1 in the same batched call, for the author's veto |
| `E258`'s seal over a linear result | question 7 | `E258`'s own row when a block must return a linear value; nothing in the tree asks today |
| the capability bank's shard B.3 sentence | "A held port cannot be *copied* into two authorities" (`docs/banks/capability.md:150`) is false through a seat a type variable opens until this row builds | the `doc-audit` of [[banks/capability]] `CK20` §6 already names |
