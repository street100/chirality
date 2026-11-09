---
row: checker-core/CK35
arc: checker-core
title: a linearity for the type variable
kind: law
origin: new
req: 3, 1
status: blocked
updated: 2026-11-09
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
  ⚑ *2026-11-09: the row named type binders alone. `checker-core/CK57`'s design
  (`docs/arcs/parts/checker-core-CK57.md`) measured a linear value read out twice
  through a container with no constructor and through a global, and hands both here
  (its §6, questions 4 and 11).* No program that checks holds a value of a linear type
  inside a value whose reads copy it out: every element binder of a copying container,
  and every extern that fills or reads one, is the unrestricted universe, so `CK57`'s
  `arrsp`, `arrfd`, `p1_newdup`, `p2_putdrop`, `p3_snapdup`, `p4b_mapfd_poly` and
  `p5b_listwrap_poly` are refused at the type-argument check. A global whose type is
  linear is refused at its `def`, so `p6_globaldef` is refused, and at its `declare`, so
  `p6b_declaredef` is refused (⚑ *2026-11-09, DESIGN audit*). Each refusal is read
  by an assertion with an admit control beside it.
- **Boundary:** PRB-127 (`records/lenses/problems.md:1781`) and the no-closure
  half of PRB-101 (`:1420`, the dated paragraph at `:1429`), split from
  `checker-core/CK20` by `records/checker-core.md` CK-11. The closure half is
  `E260`'s (`docs/elements/specs/E260-closure-linear-SPEC.md`). A wildcard arm
  dropping fields is `checker-core/CK32`'s. This row also closes the gap the
  DESIGN audit of `CK20` added to `E260`'s rule 1: inside a body that binds
  `(0 A (type 0))`, a capture of a variable of type `A` reads unrestricted
  (`docs/arcs/parts/checker-core-CK20.md:184-190`).
  ⚑ *2026-11-09:* PRB-200 (`records/lenses/problems.md:2725`), owned by
  `checker-core/CK57`, whose element cell takes this row's number when it mints, and
  PRB-161 (`:2240`), whose owner cell names this row, join the boundary. A closure over
  a linear value stays `E260`'s; a wildcard arm stays `CK32`'s.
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

### The copying containers and the global, folded from `CK57`

⚑ *2026-11-09: this section did not exist; §2 above predates `E259` (Phase 61),
whose first commit `4171db0c` is an ancestor of neither `f91daa76` nor `bf5c640f`
(`CK57` §2).* The measurement is `CK57` §2's, at `d334e1e0`; `lib/module/loader.chiral`,
`lib/typing/kernel.chiral` and `lib/memory/buf.chiral` are unchanged from there to HEAD
`3aeb504c` (`git diff --stat d334e1e0 HEAD -- lib/` touches four lowering files only),
and `lib/` carries no working-tree edit.

| what exists | where | rung | reached by |
|---|---|---|---|
| five carriers declared with no constructor, two over an element: `(data Buf ((s Region) (A (type 0)) (n I64)))`, `(data Arr ((A (type 0)) (n I64)))` | `lib/memory/buf.chiral:34-38` | ENFORCED, Phase 61 (`E259`) | every buffer program |
| eight externs bind `(0 A (type 0))`: `buf-new`, `buf-put` and `buf-grow` take an `A` at an unwritten seat; `buf-get`, `buf-snapshot`, `buf-from-arr` and `arr-get` copy out or across; `seal-arr` retypes a block's buffer | `buf.chiral:41-47`, `:67` | ENFORCED, Phase 61 | every buffer program |
| the trust root: `buf-fixed-ty` holds each buffer name's type as a literal, the eight `A` binders as `(lxb-p0 (t-type 0) …)`, and `load-extern-buf` refuses a declaration `conv 0` disagrees with (`jg-buf-type`); `lxb-empty?` checks each carrier has no constructor and reads no parameter kind | `lib/module/loader.chiral:561-606`, `:607-613`, the `conv` at `:619` | ENFORCED, Phase 61 | every load of `memory/buf` |
| `load-def` infers a global's type and keeps only `(v-type l)` before checking the body; no linearity question is asked of the type | `lib/module/loader.chiral:392-405`, the match at `:398` | IMPLEMENTED | every `def` |
| ⚑ *2026-11-09, DESIGN audit.* `load-declare` does the same for `(declare name ty)`, and `load-finish` checks a later body-only `def` against the stored type and asks nothing of the type | `load-declare`, `loader.chiral:420-428`, the match at `:427`; `load-finish`, `:435-444` | IMPLEMENTED | every `declare`, 1,892 lines in `lib/` and `prog/` |

The field rule fires only at a declared field, so a carrier with no constructor offers
it nothing, and its externs bind the element at a universe that carries no linearity.
`CK57` §2 names four roads by which a linear value hides in an unrestricted one: (i) a
carrier with no constructor (PRB-200); (ii) a parametric field filled or read inside a
polymorphic body (PRB-127, this row's already); (iii) a closure (`E260`'s); (iv) a
global of a linear type, read at every reference (PRB-161). Its probes, each `check`
OK: `arrsp` and `arrfd` (`arr-get` twice over `(Arr Sp 1)` and `(Arr Fd 1)`),
`p1_newdup` (`buf-new` fills two slots from one `Sp`), `p2_putdrop` (`buf-put`
overwrites a slot holding an `Sp`), `p3_snapdup` (`buf-from-arr` copies an `(Arr Sp 1)`),
`p4b_mapfd_poly` and `p5b_listwrap_poly` (an `Fd` through `m-insert` and `push`, read
twice through polymorphic helpers), `p6_globaldef` (`(def k Sp (sp 20))` read twice);
controls `c1_ctor_direct`, `c2_field_omega` and `p4_mapfd` refused by the field rule,
`c3_arr_i64` admitted. The sources sit in another session's scratchpad and are not
tracked.

**Re-run 2026-11-09 at `3aeb504c`**, `bin/chirality run` on `bin/chirality-bin` sha256
`c455d4ad46b4…` under `tools/contain/contain.sh -m 1024 -t 600`, `Sp` being
`(data Sp () (sp (1 v I64)))`: `arrsp`, an `(Arr Sp 1)` built by `seal-arr` over
`buf-new`, both reads consumed by `case`, exits 40, peak 19 MB; `p6_globaldef` exits 40,
peak 16 MB. Both check.

**The census re-taken at HEAD `3aeb504c`**, by a reader over every tracked `.chiral`,
`.prog`, `.port` and `.manifest` under `lib/` and `prog/` from `git show`, which
reproduces §2's 93 signatures, 87 names, 129 type binders and 15 parametric data types
at `f91daa76` exactly; the script is in the session scratchpad and is not tracked.

| measured | `f91daa76` | `3aeb504c` |
|---|---|---|
| polymorphic signatures (names), type binders | 93 (87), 129 | **99 (96), 134**: the eight `buf.chiral` externs and `host-stop` (`lib/evidence/host-stop.chiral:83`) added, `filter`, `length` and `map-list` gone from `prog/scriba/help.chiral` |
| signatures binding the variable at an unwritten or ω seat | 87 of 93 | **91 of 99**; the eight that do not are §2's six, `host-stop` and `seal-arr` |
| parametric data types | 15 | **17**, `Arr` and `Buf` added; each holds its parameter in no field |
| signatures instantiated at a linear type | 2 (`halt`, `exit`), 22 sites | **3**: `halt` 21 and `exit` 1 at the same eight data types, and `host-stop` 2 at `ObsR` (`lib/evidence/test-floor.chiral:157`, `:162`; `ObsR` holds `(1 bld Builder)`, `:131-134`) |
| a buffer extern instantiated at a linear type | absent | **0**: every call passes `I64` or a refined `I64`, one forwards a variable (`CK57` §2) |
| a `def` whose type is a linear type and no arrow | not counted | **0**, at both commits |
| universe construction or match lines (`git grep '(t-type \|(v-type \|(s-type \|(c-type '`) | 50 over 11 files | **62 over 11 files**, 16 of them in `lib/module/loader.chiral`, eight of those `buf-fixed-ty`'s |

⚑ *2026-11-09, DESIGN audit at HEAD `cd43a827`.* The `def` row covered `(def name ty body)`
alone. The second binding form checks the same program: `p6b_declaredef`, `(declare k Sp)`
then `(def k (sp 20))` read twice through a `(1 x Sp)` reader, `check` OK under
`tools/contain/contain.sh -m 1024 -t 600`, peak 17 MB, beside `p6_globaldef` OK at 18 MB.
A reader over the `def` and `declare` heads of every tracked `.chiral`, `.prog` and `.port`
under `lib/` and `prog/` from `git show` (4,727 `def` lines, 1,892 `declare` lines, a type
on the following line read too), against every `porttype` and every data type holding a
field at quantity 1, finds **0** `def` and **0** `declare` at a linear type that is no
arrow, so rule 8 at both forms refuses nothing in the tree. A `bin/chirality check` over
the compiler root cannot answer this while rule 8 is unbuilt. The same reader reproduces
the 24 linear sites above: `halt` 21, `exit` 1, `host-stop` 2, at nine data types
(`AllocR`, `CfgR`, `EnumR`, `FwdR`, `St`, `WPB`, `WPR`, `WlUp`, and `ObsR` for `host-stop`).
The script is in the audit's scratchpad and is not tracked.

The binder figure at ω (§2's 115 of 129) was not re-taken: this reader counts a binder
by its variable appearing at any non-1 seat and reads 122 of 129 at `f91daa76`, so its
HEAD figure is not comparable.

**Who leans on the answer.** `E296`'s SPEC holds row LA, `arrsp` exiting 40, and M3's LA
present while this row is unbuilt (`docs/elements/specs/E296-value-numbering-over-typed-pool-SPEC.md:130`,
`:256`, `:270`). `E83`'s step 0 requires this row built and lists one probe per route
(`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:151-161`); q5 already
records whether `(def k Sp (sp 21))` is refused, and the list holds no buffer probe.
`lowering-and-emit/LE29`'s cell says a closed constant has no linear component, false
for a linear one (`docs/arcs/lowering-and-emit-arc.md:306`, its ⚑).

**Prior art for the containers.** FD-193 (`records/findings.md:5840`, pinned 2026-11-08):
no system surveyed reads a non-copyable element out of a shared container by copy. One
family keeps the element unrestricted under the container (`linear-base`'s array,
`CKLBARR:120`, `:131`; Rust's fills demand `Copy` or `Clone`, `CKRSARREXPR:54`,
`CKRSVEC:2555`); the other keeps it linear and makes every read a move with the
container's emptiness checked (Rust's `remove` and `mem::replace` beside E0508,
`CKRSE0508:1`; Move's `destroy_empty`, `CKMVVEC:45-46`, `CKMVVECBK:134`). For the
global, no source is pinned and no query was run: Rust refusing a move out of a `static`
(E0507) and Linear Haskell reading a top-level binding at `Many` are the two the row
leans on, returned as owed research (*Needed and unrostered*).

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
7. ⚑ *2026-11-09, from `CK57` §3; the list held six items.* The trust-root literals:
   `buf-fixed-ty` writes the eight `A` binders as `(t-type 0)`, which rule 1's field
   forces to change, and the literal must state the unrestricted universe so that a
   module redeclaring `arr-get` at `(type1 0)` fails `jg-buf-type`. ⚑ *DESIGN audit:* such
   a module must also declare its own `Arr` over a `(type1 0)` parameter, since under arm
   (a) `(Arr A n)` over a linear-capable `A` is refused at `check-tparams` before the
   literal is read; `lxb-empty?` reads no parameter kind (`loader.chiral:607-610`).
8. ⚑ *2026-11-09, from `CK57` question 11.* A global of a linear type refused at its
   `def`: rules 1 to 6 name no global, so their build leaves `p6_globaldef` checking.
   ⚑ *DESIGN audit:* and at its `declare`, which binds a global by the second form and
   leaves `p6b_declaredef` checking (§2, the folded census).
9. ⚑ *2026-11-09.* The assertions for roads (i), (ii) and (iv), and the two gates that
   lean on road (i) (`E296`'s LA, `E83`'s step 0).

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

### The container shapes (`CK57` §4)

⚑ *2026-11-09: §4 weighed type binders alone.* `CK57` weighed three shapes for a
container, each on top of G1.

- **Shape A, refuse a linear element at every copying container.** Each element
  parameter and every extern binding it is the unrestricted universe; `check` of `Sp`
  against it fails at `infer-app2`. `List`, `Maybe`, `Pair` and `Map` are refused at
  the polymorphic binders that fill and read them. Costs eight literal lines inside the
  build G1 already forces, and gate rows; no body changes. Forbids a linear value in any
  buffer, and with it a table of linear handles, which nothing in the tree builds.
- **Shape B, a read that moves the element out.** A separate carrier with a linear
  handle, a per-index initialiser, a swap returning the slot's element, a drain to a
  linear continuation. `Buf` and `Arr` cannot become it: their handle is unrestricted by
  contract (`buf.chiral:10`), `buf-snapshot` and `seal-arr` share a frozen array, and
  `E296` merges two reads of one. A new carrier family with its own trust root, and
  `Arr Sp` still needs Shape A.
- **Shape C, a local refusal at the eight externs.** `infer-app2` asks `is-linear` of
  the type argument at those names. Shape G2 restricted to one module, refused in §5
  below for the same reason: the next container added is open.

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
   `E157` gave the Pi and let binder rules (`kernel.chiral:361-367`). ⚑ *DESIGN audit,
   at HEAD `cd43a827`:* a data type given as the argument reaches no `subsume`: `check`
   sends `t-tcon` to `check-tcon` (`kernel.chiral:1169`), whose `finish-tcon` compares
   `(v-type 0)` with the wanted universe by `subtype` (`:1271`), so the refusal is built
   at both sites. `Sp` against an extern's `A` takes the second.
7. ⚑ *2026-11-09, from `CK57`; the rules stopped at 6.* **Trust root.** Each of
   `buf-fixed-ty`'s eight `A` binders is `(t-type 0 qw)`, so `jg-buf-type` refuses a
   redeclaration at the linear-capable universe, and the carriers' externs refuse a
   linear element at rule 6's check. `Buf`, `Arr`, `List`, `Maybe`, `Pair` and `Map`
   need no rule of their own. ⚑ *DESIGN audit:* the literal guards a redeclaration only.
   The tree's own externs could not be linear-capable in any case: `buf-new`, `buf-put`
   and `buf-grow` take an `A` at an unwritten seat (`buf.chiral:41-42`, `:44`), which rule
   4 refuses at formation over a `q1` variable, and under (a) every carrier over `A` meets
   a `qw` parameter at `check-tparams`. So R9 to R13 are refused at the type-argument
   check, and the mutant that shows it is the qualifier left out of `subtype`.
8. ⚑ *2026-11-09, from `CK57` question 11.* **Global.** A global is read at every
   reference, so it binds at ω. `load-def` already infers the def's type
   (`loader.chiral:395-398`), the match rule 1 forces to read `(v-type l q)`; a `q1`
   universe there is refused as `(r-linear (subj-global) qw)`, E159's binder rule at the
   binding form rules 1 to 6 do not reach. ⚑ *DESIGN audit:* the global has two binding
   forms, and `load-declare`'s match (`loader.chiral:427`) is the second, read by
   `load-finish` with no question of the type; one refusal serves both matches, each a
   line rule 1 already edits. Under rule 2 a global at a marked arrow is
   refused too once `E260` lands; none exists at HEAD.

**Container scope.** ⚑ *2026-11-09.* Every container in the tree holds copyable
values (§2's census: no buffer extern and no container instantiated at a linear type
outside two rejection fixtures), so Shape A costs nothing written, and a container of
linear handles is Shape B's opt-in when a consumer asks. P4 asks for the form: "Enforce
it by making the well-behaved shape (typed, bounded, terminating) the easy, default,
low-ceremony thing, and the risky shape the one you opt into loudly"
(`PRINCIPLES.md:127-129`).

**Scope.** Under rule 5 a data type over a linear-capable parameter is linear
whatever its argument, F°'s conservative reading; ⚑ *DESIGN audit:* that reading is
`E242`'s per-name registration, so it holds for a type that keeps the parameter in a
field at quantity 1 (`Ln`). A parameter held in no field (`Arr`, `Buf`, `TextZipper`)
leaves its type unregistered and unrestricted, `qw` under rule 2, which is what keeps
`(Arr I64 n)` copyable under (a-i) and question 11's `(Arr Sp 1)` formable there; Alms's qualifier that follows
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
| 10 | ⚑ *2026-11-09, from `CK57` questions 1 and 2.* A linear element: refuse it or move it out, and where | RESOLVED: refuse, Shape A, at this row's universe | P4 (`PRINCIPLES.md:126-131`); §2's census; FD-193, where the move-out family needs a linear container and an emptiness check, and `E259`'s handle is unrestricted by contract (`buf.chiral:10`) |
| 11 | ⚑ *2026-11-09, `CK57` question 4.* `Arr` and `Buf` heads under `:756` | DEFERRED with question 1 | both hold their element in no field. Under (a) `(Arr Sp 1)` is refused as a type; under (a-i) both read linear-capable and the type is formable with no value of it buildable, since every way into or out of a carrier is one of the eight pinned signatures. Row R14 takes its want from the ruled arm. `:756`'s census of 15 parametric data types predates both |
| 12 | ⚑ *2026-11-09, `CK57` question 6.* `buf-put`'s overwrite drops the old element (`p2_putdrop`) | RESOLVED: closed by rule 7 | only an unrestricted value can be in the slot it overwrites |
| 13 | ⚑ *2026-11-09, `CK57` question 7.* `E83` | RESOLVED: its step 0 gains `arrsp` refused at check | through road (i) two destructive cases receive one cell; with a same-class constructor between them the second frees a live cell undetected. Its step 0 already requires this row built (`E83` SPEC `:151-161`), so the row is a probe beside q1; q5 already reads rule 8's refusal |
| 14 | ⚑ *2026-11-09, `CK57` question 8.* `E296` | RESOLVED: LA retires when this row builds | `E296`'s SPEC already conditions LA and M3's LA on this row (`:130`, `:256`, `:270`); whichever of `E296` and this element builds second leaves LA out. Rule 3's linear test stays for `i-con` and `i-call` |
| 15 | ⚑ *2026-11-09, `CK57` question 10.* `E293` (`CK46`) shares `finish-tcon` | RESOLVED: whichever builds second carries both fields | `E293` moves a data type's level off its fields at `finish-tcon`, the function rule 2 edits for the qualifier. `E290`, `E291` and `CK56` solve constructor parameters, and the carriers have none |
| 16 | ⚑ *2026-11-09, `CK57` question 11.* A global of a linear type | RESOLVED: rule 8, in this element | PRB-161's owner cell names this row; the refusal reads the universe `load-def` and `load-declare` already infer, at lines rule 1 already edits. §2: no `def` and no `declare` at a linear non-arrow type at HEAD `cd43a827`, so it refuses nothing in the tree. It makes `LE29`'s premise true |

**Which folded parts wait on `:756`.** ⚑ *2026-11-09.* The call has narrowed to (a)
and (a-i), and under both a signature's unwritten `(type 0)` is the unrestricted
universe; they differ at a `data` parameter. Under either survivor: rules 7 and 8, rows
R9 to R13, R15 to R19, A5, A6, G6, mutants MB, MG and MD, and the `E83` and `E296`
dispositions (R19 writes its `Arr` parameter `(type1 0)` so that it reads the same under
both); `buf.chiral`'s eight externs keep their spelling and the literal's term is
`(t-type 0 qw)`. Under (a-i) against (a): R14 alone, through question 11. Arm (b), which
the call's text eliminates and the author has not reviewed, would keep the refusal and
the literal's term and would write `(typew 0)` on all eight buffer externs: seven by formation, as they bind
`A`, or a carrier over it, at an unwritten seat, among the 91 of 99, and `seal-arr` by
`jg-buf-type`, since its unwritten `(type 0)` would read linear-capable against the
literal's `qw` (⚑ *DESIGN audit*; the paragraph read "the seven").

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

⚑ *2026-11-09: arm (a) read "2 signatures change … No `def` changes", and arm (b)
"87 of 93", at `f91daa76`.* At HEAD `3aeb504c` (§2, the folded census) arm (a) changes
3 signatures at 24 sites: `halt`, `exit` and the `def` `host-stop`, whose body calls
`exit` at its own `A` and which `lib/evidence/test-floor.chiral` instantiates at the
linear `ObsR` twice. Arm (b) re-marks 91 of 99 signatures at formation, the seven buffer externs
among the eight new ones, and `seal-arr` by `jg-buf-type`, 92 in all (⚑ *DESIGN audit*). The parametric data types number 17; `Arr` and `Buf` hold
their parameter in no field, so under (b) neither needs a mark. `:756`'s text carries
the `f91daa76` figures.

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
  `| E<NN> | **A type variable states its linearity**: a universe carries a quantity, `(type n q)` with `q1` for a universe whose types may be linear and `qw` for an unrestricted one; a registered atom, a registered data type and a marked arrow inhabit the `q1` universe; cumulativity admits `qw` below `q1`, so a linear type given to an unrestricted type binder or data parameter is refused at the check that instantiates it; `is-linear` answers true for a variable bound at `q1`, so E159's binder rules, the constructor and data field rules and E260's capture rule hold inside a polymorphic body. Every buffer carrier's element (`E259`) is refused at a linear type through the eight trust-root literals at the unrestricted universe, and a global of a linear type is refused at its `def` and at its `declare`. Refuses PRB-127, PRB-200, PRB-161, the no-closure half of PRB-101 (`reject_unbound_linear_drop_at_omega.prog`, `reject_unbound_linear_used_twice.prog`) and CK-11's `mk`. The default spelling is the author call at `records/author-calls.md:756` | design; `lib/surface/syntax.chiral`, `lib/surface/surface.chiral`, `lib/surface/data.chiral`, `lib/surface/parse.chiral`, `lib/surface/pretty.chiral`, `lib/lowering/compile-front.chiral`, `lib/lowering/upper/closconv.chiral`, `lib/lowering/upper/closconv-driver.chiral`, `lib/lowering/upper/seal-erase.chiral`, `lib/typing/kernel.chiral`, `lib/typing/diag.chiral`, `lib/module/loader.chiral`, `lib/ports/process.port`, `lib/evidence/host-stop.chiral` | linear and unrestricted kinds, System F°, Alms (law) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A type variable states its linearity: the universe's quantity, the kind of a linear constant, the order `qw` below `q1`, `is-linear` over a variable, the type-argument refusal. Check: a gate phase with R1 `reject_unbound_linear_drop_at_omega.prog`, R2 `reject_unbound_linear_used_twice.prog`, R3 `mk` at `Fd`, R4 `mk` written linear-capable (its `drop A` refused), R5 an ω binder of a linear-capable variable, R6 an ω let of a value of that variable's type, R7 `(Maybe Fd)` written as a type with no value of it built, `(w m (Maybe Fd))` on a def's binder (it checks today, §2; the constructor form `(some (adopt-fd 5))` is refused today by `load: linear field val` and stands beside it as a control under every mutant), R8 a data declaration with a linear-capable parameter in an ω field, each refused; A1 `(drop I64 5)`, A2 a linear-capable `use1` applied once at `Fd`, A3 the same `use1` at `I64`, A4 `halt` at a linear data type, each admitted; G4 a capture of a variable of linear-capable type into an unmarked closure refused and a partial application over such a variable bound at an ω let refused (E260's rules 1 and 3 given the context), G5 a marked closure given to `drop` refused (E260's unbuilt list, its SPEC `:410-414`), both carried by whichever of this element and E260 builds second, with the mutant `infer-pi2` giving a marked arrow `qw` (G5 checks, and G6); four mutants, each with its pinned red set: the qualifier left out of `subtype` (R1, R2, R3, R4, R7 check, and R9 to R13, R15, R16, and R14 under arm (a)), `infer` giving a registered atom `qw` (R1, R2, R3, R7 check, and Phase 6's ω Pi-binder rows over a porttype, since rule 4 has the Pi rule read the domain's universe), `is-linear`'s variable arm removed (R6 checks), the field rule ignoring the field's universe (R8 checks); the two punch fixtures given `; want:` lines and their `gtf-ka` rows (`prog/gate-test-floor.chiral:231-232`) removed, Phase 12 reading them refused; the census of targets that check today unchanged but for the sites §5's arm names; ⚑ 2026-11-09, from `checker-core/CK57`: R9 `arrsp`, R10 `arrfd`, R11 `p1_newdup`, R12 `p2_putdrop`, R13 `p3_snapdup`, each refused at the type-argument check; R14 `(w a (Arr Sp 1))` on a def's binder with no value built, refused under arm (a) and admitted under (a-i); R15 `p4b_mapfd_poly` and R16 `p5b_listwrap_poly`, refused at `m-insert`'s and `push`'s binder; R17 `p6_globaldef`, refused at its `def` (rule 8); R18 `p6b_declaredef`, `(declare k Sp)` then `(def k (sp 20))` read twice, refused at its `declare` (rule 8); R19 a module declaring the five carriers with `Arr`'s parameter `(type1 0)` and `arr-get` at `(type1 0)`, refused by `jg-buf-type` (rule 7); A5 `c3_arr_i64` and A6 an `I64` global read twice, and the same through `declare`, admitted; G6 a marked closure given to `buf-new`, refused, under the later of E260 and this element; mutant MB, `buf-fixed-ty`'s eight `A` literals written `q1` with `lib/memory/buf.chiral` unchanged (R19 checks; the tree's own eight externs fail `jg-buf-type`, so A5 and every Phase 61 row are refused); mutant MG, `load-def` keeping the level alone (R17 checks); mutant MD, `load-declare` keeping the level alone (R18 checks); `E296`'s LA and M3's LA left out once this element builds; `E83`'s step 0 gaining `arrsp` refused; BUILD RULE `C1 == C2` | `checker-core/CK35` | SH |`
- **Size:** about 14 files and 190 lines under arm (a). The universe field is 50
  pattern lines over 11 files (measured, §4), about one line each. `infer`'s two
  arms, `finish-tcon` and the universe's own universe about 10. The order in
  `subtype` and `conv` about 4. `is-linear`'s context over its seven call lines
  (`kernel.chiral:371`, `:1047`, `:1098`, `:1181`, `:1223`;
  `loader.chiral:557`, `:588` at `f91daa76`; ⚑ at HEAD `cd43a827` the six lines
  `kernel.chiral:371`, `:1057`, `:1108`, `:1196`, `:1238` and `loader.chiral:706`, beside
  the wrapper `linear-bad?` at `:674-675`) about 12, and `check-dparams` and `check-dfields`
  keeping the qualifier about 6. The `Subject` arm and its rows in the
  `diag.chiral` tables about 8, as `CK20` sized its own. The spelling in
  `parse-type` about 6 and the printer about 3. `halt` and `exit` 2 lines, P4 1.
  A gate script with eight refusals, four admits and four mutants, and committing
  the two punch fixtures, which are untracked today, about 100, plus one
  `run_phase` line. ⚑ *DESIGN audit:* both fixtures are tracked at HEAD `cd43a827`
  (`git ls-files tools/test/samples/punch`), so that share is the script alone. Their two `gtf-ka` rows leave `prog/gate-test-floor.chiral`
  and the fixtures gain `; want:` lines, about 4. Arm (b) replaces the 3 signature and fixture lines with 87
  signature lines over 21 files and 14 data declarations, about 100 more lines.
  ⚑ *2026-11-09: the universe-site count was 50 lines over 11 files at `f91daa76`;
  at HEAD `3aeb504c` it is 62 over 11, the eight `buf-fixed-ty` lines and
  `load-def`'s match among them.* The folded share adds about 120 lines over 4 files:
  the eight literal lines and rule 8's arm in `lib/module/loader.chiral` (about 12), the
  global's `Subject` and its `diag.chiral` rows (about 4), ten fixtures of 6 to 10 lines
  under `tools/test/samples/` from `CK57` §2's probes (about 85), the rows and two
  mutants in the gate script (about 18), and `host-stop`'s binder under arm (a), 1.
  Basis: the probe sources and `CK57` §6. ⚑ *DESIGN audit:* rule 8's second match in
  `load-declare` (about 3), R18, R19 and the declared A6 as three more fixtures (about
  25), and mutant MD with the three rows (about 8) bring the folded share to about 155
  lines over the same 4 files, and the element to about 16 files: the 11 that construct or
  match a universe (four of them lowering files, 13 lines at HEAD), `diag.chiral`,
  `process.port`, `host-stop.chiral`, the gate script and its fixtures.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK20` (`E260`),
  `checker-core/CK31` (`E242`), `checker-core/CK15`, `checker-core/CK18`,
  `memory-discipline/M9` (`E258`), `records/lenses/problems.md` PRB-101 and
  PRB-127, `records/checker-core.md` CK-11, [[records/findings]] FD-26, FD-51,
  FD-65. ⚑ *2026-11-09:* `checker-core/CK57`, `checker-core/CK46` (`E293`), `E259`,
  `E83`, `E296`, `lowering-and-emit/LE29`, PRB-200, PRB-161, FD-166, FD-193.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| pinned sources for System F°, Alms and Rust's `Copy` | §2's prior art names them and no pin in the tree carries any of the three | a `research` run, an `FD` row; the same owed run `CK20` §6 lists |
| ~~the author-call row's text~~ | discharged: `records/author-calls.md:756` now carries "⚑ **Count taken 2026-11-07**" with §5's figures (DESIGN audit, 2026-11-07) | nothing |
| a `revisit` of `E260`'s SPEC, if this row builds first | its step 3 writes rule 1 and rule 3 as calls to `is-linear sig` (`docs/elements/specs/E260-closure-linear-SPEC.md:269-277`), which take a context once this row builds, and its gate carries neither G4 nor G5 | a `revisit` run on that SPEC, triggered by this row's build |
| the spelling under question 3 | it extends the reason of a ruling that named the arrow alone | carried beside question 1 in the same batched call, for the author's veto |
| `E258`'s seal over a linear result | question 7 | `E258`'s own row when a block must return a linear value; nothing in the tree asks today |
| the capability bank's shard B.3 sentence | "A held port cannot be *copied* into two authorities" (`docs/banks/capability.md:150`) is false through a seat a type variable opens until this row builds | the `doc-audit` of [[banks/capability]] `CK20` §6 already names |
| `:756`'s census re-taken at HEAD | its figures are `f91daa76`'s: `Arr` and `Buf`, which (a) and (a-i) read differently, and `host-stop`, a third arm-(a) signature and a `def`, are uncounted (§2, the folded census) | the author-call row, by the session |
| ~~a DESIGN audit of the folded piece~~ | discharged 2026-11-09 by a `pipeline-audit` DESIGN run at HEAD `cd43a827`: rule 8 extended to `declare` (R18, MD), rule 6 placed at `finish-tcon` too, MB's red set corrected and R19 added, the arm-(b) count and the stale lines fixed | nothing |
| `E83`'s step 0 gaining `arrsp` | question 13; its probe list holds no buffer probe (`E83` SPEC `:151-161`) | a `revisit` of that SPEC |
| pinned sources for a global of a non-copyable type | rule 8's prior art: Rust's E0507 on a `static` and Linear Haskell's top-level `Many`, neither pinned | a `research` run, an `FD` row |
| the probe sources | `CK57` §2's probes sit in another session's scratchpad; this run's `arrsp` and `p6_globaldef` in its own; none tracked | the build's fixtures, R9 to R17 |
| a [[banks/memory]] shard for the region buffer | no bank names `E259` (`CK57` §2) | MO148, a `doc-audit` of [[banks/memory]] |
