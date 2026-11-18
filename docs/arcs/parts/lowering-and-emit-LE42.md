---
row: lowering-and-emit/LE42
arc: lowering-and-emit
title: a case arm's constructor is resolved inside the scrutinee's own data type in closconv's arm typing and specialize-singleton's projector match, and an arm whose type stays undetermined binds exactly its own binders, each untyped
kind: law
origin: new
req: 5, 8, 1
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE42: a case arm resolved inside its scrutinee's type, above erase

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every case arm that `closconv` types and every projector
  `specialize-singleton` matches is resolved inside the data type the kernel
  checked the case against. Where the pass cannot determine that type, the arm
  binds exactly as many binders as it names, each untyped, so no variable read
  inside the arm takes a neighbour's type. The row's title proposed carrying the
  type on Core's case. §4 measures that form against two others, and §5 takes a
  different one, with the reason.
- **Serves:** requirement 5 of [[arcs/lowering-and-emit-arc]], *"A name a module
  defines for itself cannot be broken by another module defining the same
  name"* (`docs/arcs/lowering-and-emit-arc.md:214`): `runtime/proc`'s `sp-ok`
  breaks the typing of every case on `ports/sock`'s `sp-ok` (probe `s2`, §2).
  Requirement 8, *"Every def that loads lowers, or the refusal names why"*
  (`:245`): `s2` and `s5` load and are refused. Requirement 1 (`:179`) for the
  phase.
- **Goal:** [[goals/self-hosting]] condition 5 through the arc's `goals:` field.
  The claim broken is PRB-188's, *"A program the kernel checks runs as typed"*
  (`records/lenses/problems.md:2613`), on its closconv side.

## 2. What the tree holds

Measured 2026-11-18 at `651f77c2`, `bin/chirality-bin` as shipped. Every compile,
run and count below went through `tools/contain/contain.sh -m 1024 -t 900`, one
at a time, peak 19 MB. Probes are archived in
`records/probes/session-5ac3cc62-le42.tar.xz` under `le42/`. The finding is
PRB-222 (`records/lenses/problems.md`).

- **Bank:** [[banks/erasure]] shard E places closure conversion, the pass that
  builds `$clo` and rewrites applications through `$applyn<n>`, at
  `lib/lowering/upper/closconv.chiral` (`docs/banks/erasure.md:82`).
  [[banks/module]] §4 puts a module's identity in its type and name resolution
  in the surface elaborator (`docs/banks/module.md:363-368`). No bank has a
  shard for constructor resolution and none is owed: the sites are below, each
  in its home, as `LE40` found (`docs/arcs/parts/lowering-and-emit-LE40.md` §2).
- **The class:** type confusion, CWE-843 (`docs/definitions/bug-classes.md:468`),
  the route `LE40` named: a case read through another type's constructor. The
  row designs no primitive in an exposed position of [[banks/attack-position]];
  it changes which declaration a pass reads, so the position sweep does not
  apply.

### Who knows the scrutinee's type

| stage | what its case holds | where | knows the type |
|---|---|---|---|
| surface elaborator, Core | `c-case` scrutinee, arms, default; an arm is a name and binder names | `lib/surface/surface.chiral:72`, `:76` | no; `c-con` alone carries `home` (`:66`) |
| loader, Core to Term | `t-case` the same, `karm` a name and a binder count | `lib/module/loader.chiral:51`, `:55`; `lib/surface/syntax.chiral:37`, `:40` | no |
| kernel | infers the scrutinee, takes `v-tcon dname`, checks each arm against `dname`'s declaration | `lib/typing/kernel.chiral:1672-1685` | yes, and returns no term: `check-case` answers a type and a usage |
| kernel, per arm | refuses an arm name its type lacks (`jg-branch-nonctor`) and a binder count other than the field count (`jg-branch-arity`) | `kernel.chiral:1636-1637`, `:1644-1645` | the arms' names and counts are the checked type's |
| `specialize-singletons`, Term | runs before closconv, after the load | `lib/lowering/compile-front.chiral:518` | its projector's own declared type holds the domain |
| closconv, Core | `term->core` copies `t-case` field for field | `lib/lowering/upper/closconv-driver.chiral:59`, `:62` | best effort, `ty-of` (`closconv.chiral:490-499`) |
| the lowering, TAL | `tail-case` holds the scrutinee register's `tt-data` | `lib/lowering/upper/lower.chiral:403-408` | yes, after closconv; `E294` writes it on `tt-case` (SPEC step 1) |

The type reaches no stage below the kernel as data. The lowering knows it from
register types, and closconv runs before the lowering exists.

### The two reads

| read | today | reached by |
|---|---|---|
| `arm-ctx` (`closconv.chiral:884-888`) over `sv-ctor-fields` (`:873-878`) | the field types of the first constructor of that name in a flat list (`closconv-driver.chiral:87-94`) that keeps the most recently loaded type first (`lib/module/loader.chiral:95-96`); pushes one entry per field found, whatever count the arm binds; `none` padding of the arm's count only when the name is unknown | `cwalk-arms` (`:861-866`) and `rw-arms` (`:1329-1335`), from the `c-case` arms of `cwalk-struct` (`:767`) and `rw` (`:1238-1239`), which hold the scrutinee and the context |
| `proj-idx` (`specialize-singleton.chiral:99-115`) | any global whose body is a one-arm case on its parameter naming the singleton's constructor; the default is bound and never read (`:102`), and the comment at `:95` says `none` | `find-projs` (`:197-198`) over every global, from `process-one` (`:201`); `find-projs` holds each global's type `ty` and drops it |

### Probes, shipped binary

| probe | program | today | why |
|---|---|---|---|
| `s1` | `LE60`'s, `prelude/prelude`, `ports/ports`, `runtime/proc`; inside `((sp-ok a b) … (kw 7 2))`, `kw` returns its first argument and the parameter beside it is `kz : (-> (0 y I64) I64 I64)` | 7 | `kw` reads `kz`'s type; before `LE60` a wrong type only routes the call. On `LE60`'s prototype `F1` it exits 0 (`docs/arcs/parts/lowering-and-emit-LE60.md` §7) |
| `s2` | `s1` with `kz` replaced by `z : I64` | refused, `extern does not lower: higher-order application` | `arm-ctx` takes `SpawnRes`'s `sp-ok` (1 field) for an arm binding 2, so `kw` reads `z`'s `I64` and its application is left unrewritten |
| `s2c` | `s2` without `runtime/proc` | 7 | one `sp-ok` loaded |
| `s5` | `s2` with one arm `((sp-ok a b) …)` and a default | refused, the same text | the same shift |
| `s4` | `prelude/prelude`, `ports/ports`; the program declares `(data Sh () (sp-err (f (-> I64 I64 I64))) (sh0))` and cases `(case s ((sp-err f) (f 7 2)) (_ 0))` on a parameter `s : Sh` | 7 | `Sh` is loaded last, so the first `sp-err` is the right one. With `runtime/proc` added the load refuses it, `sp-err checked against a different data type`, since `proc` builds `sp-err` in source |
| `s4l` | `s4` with the scrutinee `(let (t s) t)` | 7 | the same |
| `s6` | `s4`'s shape on `sp-ok`: `Sh` declares `(sp-ok (f (-> I64 I64 I64)))`, scrutinee `(let (t s) t)` | 7 | the same |

So `arm-ctx` breaks a checked program on today's binary, with no `LE60` in it:
`s2` and `s5` are refused where `s2c` runs. In-tree roots escape by load order.
`lib/evidence/gate-judge.chiral:175` and
`tools/test/samples/e257/e257-show.chiral:68` load both `sp-ok` types and case
on `SpawnRes`'s, which loads last; the roots that case on `SockPairR`'s
(`prog/samples/e125_send_recv_roundtrip.prog:30`,
`prog/samples/e126_socketpair_drain.prog:21`,
`prog/samples/e131_sse_socketpair.prog:18`,
`tools/test/samples/e125_sock_roundtrip.prog:32`) load one. That matches
PRB-187's reading that no root in the tree miscompiles today.

### The census of shared constructor names

A parser over every `data` form (`le42/census.py`), each run under
`contain.sh -m 1024 -t 900`, 12 to 18 MB peak.

| scope | types | constructor names | names two or more types declare | by two or more distinct type names | of those, at different field counts | of those, with an arrow-typed field |
|---|---|---|---|---|---|---|
| `lib/` | 424 | 1,096 | 18 | 8 | 3 | 0 |
| `lib/`, `prog/`, `tools/` | 1,117 | 1,561 | 108 | 17 | 6 | 3, all in `tools/test/samples/` |
| the compiler's import closure (64 files from `prog/compiler.prog`) | 220 | 642 | 0 | 0 | 0 | 0 |

The loader refuses a second type of one name, `load: data redeclared` (`LE40`'s
probe `d0`, `docs/arcs/parts/lowering-and-emit-LE40.md:196`), so only
names declared under distinct type names can meet in one load. Of the 18 in
`lib/`, ten are pairs of one type name in two files (`PR` three times, `SR`, `St`,
`Term`). The eight that can meet:

| name | types, field counts | co-loaded in the tree |
|---|---|---|
| `q0`, `q1`, `qw` | `Qtt` (`lib/typing/effects.chiral`) and `Qty` (`lib/typing/qtt.chiral`), all nullary | no binders, so an arm binds nothing either way |
| `r-ok` 2/2, `r-err` 2/1 | `RR` (`lib/surface/sexp.chiral`), `RunR` (`lib/lowering/tal/eval.chiral`) | no: `tal/eval`'s one importer, `prog/e263-n-ary-return.prog:28`, does not load `surface/sexp` |
| `sp-ok` 2/1, `sp-err` 1/1 | `SockPairR` (`lib/ports/sock.port:38-40`), `SpawnRes` (`lib/runtime/proc.chiral:67-69`) | yes, every root that imports `runtime/proc` after `ports/ports` |
| `v-con` 3/2/2 | `Value` (`lib/typing/kernel.chiral`), `Value` (`lib/evidence/interp.chiral`), `Val` (`lib/lowering/tal/eval.chiral`) | no: `interp` has no importer, and `e263`'s closure holds `tal/eval` without `typing/kernel` |

Across the tree, program types meet library types at `v-ok` (`Walked`,
`prog/unit/recording.chiral`'s `VolumeR`), `sst` (`SrcSt`, `SSt` at 2 and 4
fields), and `det-r`/`det-none` (`DetachR`, a `_wip` sample's `DetR`, an arrow
field). No `lib/` type that shares a name carries an arrow field, so no
fn-bearing singleton in `lib/` shares its constructor's name, and
`specialize-singleton`'s match is unreachable in the tree today.

### What settles part of the shape

- `E294`'s recovery, audited PASS: where the lowering lacks the scrutinee's type
  it *"filters `ds` to the types whose constructor list holds every arm's `cn`
  with `nvars` fields"* and admits only the one type left
  (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:251-262`).
  The rule is sound by the kernel's two arm checks above, since the type the
  kernel checked is always among the survivors. `E294` writes it over the
  lowered `DData`; closconv holds `DataDecl` fields as Core, so the rule carries
  over and the code does not.
- [[decisions/decision-split-checker]]: `kernel-core` is *"one small, trusted …
  derivation checker"*, and elaboration is among the *"untrusted producers"*
  (`docs/decisions/decision-split-checker.md:51-58`).
- The compiler already imports `prelude/map`, an ordered map with `str-cmp`
  (`lib/lowering/compile-back.chiral:19`, `:127-129`;
  `lib/prelude/string.chiral:91`).

### Prior art

GHC's Core case holds a typed case binder and its result type, `Case (Expr b) b
Type [Alt b]` (`.planning/sources/GHCCORE.txt:269`, pinned by FD-16 and FD-17),
and each alternative holds the constructor object itself, `DataAlt DataCon`
(`:296`): the renamer resolves the name once and no later stage looks a
constructor up by its spelling. That is Shape A2 below, with GHC's type checker
as the writer. OCaml's type-directed constructor disambiguation is unpinned:
`grep -i` of `records/findings.md` for `disambiguat` and `type-directed` finds
no row, the gap PRB-188's owner line already names. It is owed to `research`
and does not decide this row, since the tree's elaborator has no types to direct.

## 3. The delta

1. **Closconv's arm typing.** `arm-ctx` takes a constructor by name and pushes
   that constructor's field count. Missing: the candidate types for the arm set,
   the scrutinee's type as a tiebreak, and an arm context of exactly the arm's
   binder count on every path. `s2` and `s5` are the measured failures.
2. **Its carrier.** `SigV`'s constructor list is flat and loses the owning type
   (`closconv.chiral:418`, `closconv-driver.chiral:84-92`). Missing: each
   constructor name's declaring types with their field types.
3. **The projector match.** `find-projs` has the projector's type and does not
   read it. Missing: the domain checked against the singleton's type.
4. **The gate.** No phase runs a program that loads two types sharing a
   constructor name through closconv. Missing: `s1`, `s2`, `s5`, `s4`, `s6`,
   `s4l`, a unit row for the projector match, and mutants.

**Verdict:** a real delta, three library files and a phase.

## 4. The shapes

The tree does not settle where the type comes from. It settles the rule once it
is derived from the arms (`E294`).

### Shape A1: Core's case carries the type, written by the loader, checked by the kernel
- **Form:** `t-case` and `c-case` gain `(dn (Maybe Str))`. The loader's
  `core->term` (`loader.chiral:51`) writes it by `E294`'s arm filter, `none`
  where two types survive; `check-case` refuses a `some dn` other than the
  scrutinee's `dname`; `term->core` copies it; `arm-ctx` and `proj-idx` read it.
- **Costs:** 37 `(t-case` sites in 13 files and 15 `(c-case` sites in 4 files
  gain a binder (some on the other `Term` types of `lib/surface/terms.chiral`
  and `lib/evidence/interp.chiral`); a kernel judgment that checks an
  annotation only the lowering reads; and closconv still needs the tiebreak
  where `dn` is `none`, since the loader knows only the arms.
- **Forbids:** nothing B allows. It answers exactly what B answers, through a
  field and a kernel arm.

### Shape A2: the kernel hands down the scrutinee's type
- **Form:** `check-case` returns the checked term with `dn` filled, so every
  case below the kernel carries the type it was checked at, as GHC's
  alternative carries its `DataCon`.
- **Costs:** `check` and `infer` return a term from every arm, which makes the
  kernel an elaborator, against `decision-split-checker.md:51-58`; the same 52
  sites as A1.
- **Forbids:** no case ever lacks its type. The only shape with no residual.

### Shape B: closconv and specialize-singleton derive the type at the case
- **Form:** `SigV`'s constructor field becomes `(Map Str (List (Pair Str (List
  Core))))`, a constructor name to its declaring types and their field types,
  built once in `build-sigv`. At a `c-case`, `cwalk-struct` and `rw` compute the
  arm set's candidates, every type declaring every arm's name at the arm's
  binder count (`E294`'s rule), and pass the resolved type to the arms. The type
  is the scrutinee's head data name where `ty-of` gives a `c-tcon` among the
  candidates, a `c-con`'s `home`, or a `c-let`'s body by the same steps; else
  the single candidate; else none. `arm-ctx` pushes that type's field types for
  the arm, or exactly as many `none` entries as the arm binds.
  `find-projs` passes `ty`, and a global is a projector of the singleton only
  if `ty`'s first domain is `(t-tcon dname …)`.
- **Costs:** three library files, about 60 lines. One map lookup per arm in
  place of today's linear scan of the 642 constructors the compiler loads, so a
  self-compile does fewer string compares than today.
- **Forbids:** a typed binder in an arm whose set of names and counts two
  loaded types declare, where the scrutinee is a form the derivation does not
  type (a nested case, a primitive's application, an inner lambda's binder,
  which closconv pushes as `none` at `closconv.chiral:764`). There the binders
  are untyped, and an application of one is left unrewritten and refused. That
  includes programs that run today because the right type happens to load last:
  `s8` and `s9` (§7) exit 7 on the shipped binary and are refused under B.
  `LE62` owns the forms (`docs/arcs/lowering-and-emit-arc.md:703`).

### Shape C: refuse to type any shared name
- **Form:** `arm-ctx` answers `none` for every constructor name more than one
  loaded type declares, and always pushes the arm's count.
- **Costs:** about 15 lines.
- **Forbids:** every typed binder of a shared name. `s4` and `s6`, which run
  today, are refused.

## 5. The call

- **Chosen:** Shape B. The arms already determine the type wherever the kernel's
  arm checks leave one candidate, and `E294` audited that rule. A1 carries the
  same answer through 52 sites and a kernel judgment with no reader above the
  lowering. A2 alone has no residual, and it turns the derivation checker into
  an elaborator. C refuses programs that run today on a typed scrutinee (`s4`,
  `s6`); B refuses them only on an untyped one (`s8`, `s9`), which `LE62`
  widens. B's residual fails closed, and no root in the tree reaches it (§2
  census: no `lib/` type sharing a name has an arrow field; the compiler's
  closure shares none).
- **A1 against PRINCIPLES §5.** Under B a tie is decided by one witness,
  closconv's `ty-of`, for a type the kernel already proved, and §5 holds one
  proven copy right where the thing is provable (`PRINCIPLES.md:155-158`). That
  witness is the one closconv already rests every typed read on: each
  application head's routing and `LE60`'s quantities read `ty-of` over the same
  context (`closconv.chiral:490-499`). A1 completed, the loader also deriving
  the tie from the def's declared type and `check-case` refusing a
  disagreement, would make this one read kernel-checked and leave the others as
  they are. The tree places closconv among the untrusted producers whose output
  a check re-reads (`docs/decisions/decision-split-checker.md:56-58`), and that
  check over what lowering produces is `enforcement/N6`, `N13` and `N14`
  (`docs/arcs/lowering-and-emit-arc.md:166`), whose interpreter-against-target
  differential sees a misrouted application as a changed value, the way `F1`
  turned `s1`'s 7 into 0. That check is unbuilt: its two evaluators have no
  importer (`docs/arcs/lowering-and-emit-arc.md:121`, G5). So the agreement §5
  asks of closconv belongs to that check, whole, and A1 buys it for one read at
  52 sites.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where does the type enter: a field on Core's case, or a derivation at the case in closconv | RESOLVED: derivation (B) | `E294` SPEC `:251-262`, the rule audited PASS; `decision-split-checker.md:51-58` keeps `kernel-core` a derivation checker, which A2 breaks; A1's kernel check covers one of closconv's typed reads, where `:56-58` and `docs/arcs/lowering-and-emit-arc.md:166` put the agreement for all of them at the preserve-check (the A1 paragraph above). The row's title named A1; the title above is restated to the obligation |
| 2 | Which types survive an arm set | RESOLVED: every type declaring every arm's name at the arm's binder count | `kernel.chiral:1636-1637`, `:1644-1645`: the checked type is always among them. The data list closconv reads (`sig-datas` after the whole load) holds every type the kernel saw at each def's check, so the survivors include it |
| 3 | Does the scrutinee's type break a tie | RESOLVED: yes, when it is a `c-tcon` among the survivors, a `c-con`'s `home`, or a `c-let`'s body by the same steps | `s4`: two survivors (`Sh` and `SockPairR` at one field), today 7; without the tiebreak the arm is untyped and the application refused. `s7` (§7): two program types declare `mk` at one field each, an arrow in the older and `I64` in the newer, and a case on the older is refused today; the counts cannot separate them, and the parameter's declared type picks the older. A derived type outside the survivors contradicts the kernel and is dropped, so the arm fails closed |
| 4 | What an arm with no single type binds | RESOLVED: exactly as many `none` entries as it names | The defect is the shift (`s2`, `s5`); `push-nones` already does this for an unknown name (`closconv.chiral:868-869`, `:887`) |
| 5 | Widening `ty-of` to a primitive's application, a nested case and an inner lambda's binder | RESOLVED: outside this row | `ty-of` is also `LE60`'s source for a local head's quantities (`docs/arcs/parts/lowering-and-emit-LE60.md` §7). Widening it is its own work, roster row `LE62` (`docs/arcs/lowering-and-emit-arc.md:703`), open and blocked on this row; here the residual is named and fails closed |
| 6 | The residual's refusal text | RESOLVED: today's, a named limit | An untyped binder applied falls to `extern does not lower: higher-order application`, which names the def and leaves the shared constructor unnamed. Requirement 8's naming is the arc's open work (`docs/arcs/lowering-and-emit-arc.md:245`); no root reaches this refusal |
| 7 | Which type a projector belongs to | RESOLVED: its own declared domain | The kernel checked the projector's body against `ty`, so a case on its parameter is a case on `ty`'s first domain; a domain other than a `t-tcon` makes it no projector, the fail-closed path `specialize-singleton.chiral:78-84` already describes |
| 8 | Share `E294`'s code | RESOLVED: the rule is shared and the code is closconv's own | `E294` filters lowered `DData`, which drop types that do not lower (its `drops`); closconv reads `DataDecl` fields as Core |
| 9 | Order against `LE60` | RESOLVED: this row first | `LE60` §7 Finding 1 waits on it; `s1` exits 7 here before and after, and becomes `LE60`'s falsifier under the name-alone mutant |

## 6. The mint packet

- **Elements:** one. The arm typing and the projector match apply one law, a
  constructor resolved inside its own type above erase, and share the gate.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A case arm is resolved inside its scrutinee's own data type above erase**: closconv's SigV maps a constructor name to its declaring types and their field types; at each case cwalk-struct and rw take the types declaring every arm's name at the arm's binder count, choose among them by the scrutinee's head data name (ty-of, a constructor's home, a let's body), and give each arm its type's field types or exactly as many untyped entries as it binds; specialize-singleton's find-projs admits a projector only when its declared domain is the singleton's type | law | type-preserving translation, each phase carrying the type down (FD-15); GHC Core's DataAlt holds the constructor itself (GHCCORE:296); research owed on OCaml's type-directed disambiguation | PAPER | requirement 5 and 8 of the lowering-and-emit arc; unblocks LE60. Measured at 651f77c2: s2 and s5, ports/ports then runtime/proc, are refused because arm-ctx shifts the arm's context by SpawnRes's sp-ok; s2c without runtime/proc exits 7; lib/ holds 8 constructor names under distinct type names, the compiler's closure none | SH |`
- **Ledger row:**
  `| E<NN> | closconv | design | **A case arm is resolved inside its scrutinee's own data type above erase.** SigV's ctors a Map Str to declaring types with field Cores, built in build-sigv; arm-ctx by E294's survivor rule with the scrutinee's head data name as tiebreak, else exactly n none entries; find-projs passes ty and requires its first domain to be t-tcon dname. Check: a native gate, rows s2, s5 (refused today, exit 7), s7 (refused today, exit 3), s4, s4l, s6 with a nested case on unit as its scrutinee, s1, s2c (exit 7), a unit row building a Sig in which a projector-shaped global of another type sharing the singleton's constructor stays unrewritten; mutants MN arm-ctx by name alone (s2, s5, s7 refused), MC survivors by name without counts (s6 refused), MT no tiebreak (s4, s7 refused), MS projector match by name alone (the unit row rewrites); the BUILD RULE converging at C1 == C2. | lowering-and-emit/LE42, PRB-222, PRB-188, LE60, LE62 | SH |`
- **The gate.** Eight fixtures from §2's and §7's probes under
  `tools/test/samples/le42/`, the unit row as a program importing
  `lowering/upper/specialize-singleton`, a front end under `tools/test/` with
  four mutant compiler builds, one `run_phase` line. `s6`'s scrutinee has to
  reach closconv as a form the derivation does not type, or the tiebreak masks
  MC, and B's tiebreak types `(let (t s) t)` whether the `let` arrives folded
  (a variable) or not (a `let` body), so the fixture takes `(case unit (unit
  s))` for the scrutinee (`s6n`, §7, exit 7 today); the SPEC's step 0 prints
  closconv's Core for it to confirm the nested case arrives. `s4l` keeps the
  `let` form for the tiebreak's `let` step. `s1` stays at 7 here and is carried
  into `LE60`'s gate, where on `F1` with MN it exits 0.
- **Image.** The compiler's closure shares no constructor name, so every case in
  it resolves to the type it resolves to today. Every projector-shaped global
  over a fn-bearing constructor in that closure, 44 of them, is `Mach`'s or
  `Alloc`'s and declares its domain as the bare type name, a `t-tcon`, so the
  projector match admits each one it admits today (§7). The BUILD RULE expects
  `C1 == C2`, and a phase's program that loads no shared name emits the bytes
  it emits today.
- **Size:** `lib/lowering/upper/closconv-driver.chiral` (the map in
  `d-datas->ctors` and `build-sigv`, about 12 lines, two imports),
  `lib/lowering/upper/closconv.chiral` (`SigV`'s field and `sv-ctors`, the
  survivor set, the tiebreak, `arm-ctx`, and the two `c-case` sites passing the
  type, about 40), `lib/lowering/upper/specialize-singleton.chiral` (`find-projs`
  and `find-projs-add` with `ty`, about 8). Basis: the three reads in §2 and
  `E294` SPEC's step 2 at a comparable rule. The gate: eight fixtures of five to
  ten lines, a unit program of about 50, a front end of about 80.
- **Related:** [[arcs/parts/lowering-and-emit-LE40]] (`E294`), whose §2 named
  these two reads; [[arcs/parts/lowering-and-emit-LE60]] §7; `LE62`; `E256`,
  which built the dispatch these types steer; `E300`; PRB-187, PRB-188, PRB-222.

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, on `4cfd7de1`, `bin/chirality-bin` sha256
prefix `5c559476497caa011f07296f`. Every compile and run below went through
`tools/contain/contain.sh -m 1024 -t 900`, one at a time, peak 17 to 20 MB.

**Verdict: PASS.** No blocking finding; the FIXes below are applied above.

### Re-runs

`s1` exits 7, `s2` is refused (`compile-main <- go: extern does not lower:
higher-order application`), `s4` exits 7, each from the archive. The census
script re-run over `lib/` reads 424 types, 1,096 names, 18 shared.

### Two types, one name, one count, different field types

Each program imports `prelude/prelude`, declares `k1 : (-> I64 I64 I64)`
returning its first argument, and cases on a parameter.

| probe | program | today | under B |
|---|---|---|---|
| `s7` | `(data B () (mk (f (-> I64 I64 I64))) (bb))` then `(data A () (mk (x I64)) (aa))`; `use : (-> B I64)` cases `((mk f) (f 7 2)) (_ 3)`, called on `bb` | refused, `higher-order application`: `arm-ctx` takes `A`'s `mk`, the newer | survivors `A` and `B`; `ty-of` of the parameter is `(c-tcon B)`, so `f` takes `B`'s arrow and the program exits 3 |
| `s8` | `A` then `B`, `use` called on `(mk k1)`, scrutinee `(case unit (unit b))` | 7, `B` loaded last | refused: a nested case is untyped, two survivors |
| `s9` | `ports/ports`; `(data Sh () (sp-ok (f (-> I64 I64 I64)) (g I64)) (sp-err (m Str)))`, arms `sp-ok`/2 and `sp-err`/1 both match `SockPairR`'s counts, scrutinee `(case unit (unit s))` | 7 | refused, the same |
| `t2` | `s9` with the scrutinee `s` | 7 | `ty-of` gives `Sh`; 7 |
| `t3` | `s9`'s `Sh` loaded, a case on `(socketpair unit)` with `((sp-ok a b) …(kw 7 2))` | 7 | `a`, `b` untyped (a primitive's application); `kw`, an outer variable, keeps its own type; 7 |
| `s6n` | `s6` with the scrutinee `(case unit (unit s))` | 7 | one survivor by count, 7; MC refuses it |

The tiebreak cannot pick a wrong survivor while closconv's context holds the
kernel's binders in order. A data name in a type is a constant, so the head
`ty-of` returns is the declared one wherever it is a `c-tcon`: a parameter's
declared type, a global's codomain after `peel-n-pi`, an annotation the kernel
checked, a constructor's `home`, which the kernel inferred the scrutinee's type
from. A type variable, an alias or a computed type answers no `c-tcon` and
breaks no tie. The context stays in order because every arm under B pushes
exactly the binders Core names (`tc-arms` gives `nnames nv`,
`closconv-driver.chiral:62`; the kernel's arity check fixes `nv`), as `c-lam`
and `c-let` already do. A `c-tcon` outside the survivors is dropped. So the
tiebreak is total (one type or none) and right on the same premise every other
typed read in closconv rests on.

"Exactly its named count, untyped" shifts no neighbour: the arm pushes as many
entries as it binds on every path. An untyped binder's `ty-of` is `none`, so
`LE60`'s L1 reads no quantity at it, and its application is refused before any
dispatcher. No placeholder reaches a reader through it. Under B `s1`'s `kw`
reads its own type, so `F1` returns 7. `s9` and `s8` show the cost, named in
§4 B and owned by `LE62`. A build of B was not run; these are read off the
design and the code it changes.

### The projector match against the image

A parser over the 64 files of the compiler's closure finds two fn-bearing
types, `Mach` (`lib/lowering/mach/mach.chiral`) and `Alloc`
(`lib/memory/alloc.chiral`), and 44 projector-shaped globals over them
(39 `mach-*`, 5 `alo-*`), each typed with the bare type
name as its first domain. Three files did not parse
(`lib/lowering/skip-diag.chiral`, `lib/lowering/x64/mach.chiral`,
`lib/surface/parse.chiral`); none declares a one-line `data` form with an arrow
field.

### FIXes applied

- §2: the probes' home is the archive, and PRB-222 is named.
- §2: `lower.chiral:397-408` read `tail`'s last lines; `tail-case` is `:403-408`.
- §2 prior art: `GHCCORE` is pinned by FD-16 and FD-17; FD-14 cites no GHC Core.
- §4 B and §5: B, too, refuses programs that run today, on an untyped
  scrutinee (`s8`, `s9`); stated beside C's.
- §5: A1's rejection argued on PRINCIPLES §5, with question 1 re-cited.
- §5 question 3: `s7`, the equal-count tie, added.
- §5 question 5: the owed row is `LE62`.
- §6: `s6`'s scrutinee is a nested case unconditionally, since B's tiebreak
  types the `let` form either way and MC would pass it; `s7` added to the gate
  under MN and MT; PRB-222 and `LE62` in the refs; the image paragraph carries
  the projector count.

### Checked and holding

Every other §2 citation opens on what it claims, including `kernel.chiral:1636-1637`,
`:1644-1645`, `:1672-1685`, `closconv.chiral:418`, `:490-499`, `:764`, `:767`,
`:861-888`, `:1238-1239`, `:1329-1335`, `specialize-singleton.chiral:78-84`,
`:95`, `:99-115`, `:197-201`, `E294` SPEC `:251-262`,
`decision-split-checker.md:51-58`, and the `t-case`/`c-case` counts (37 in 13
files, 15 in 4). The band reads `UNASSIGNED`, the rows have the catalog's and
ledger's column counts, and no unminted `E#` is named.

Off this file, for the session: PRB-222's `measured` line and the roster row
both cite `lib/lowering/closconv.chiral:873-888`; the file is
`lib/lowering/upper/closconv.chiral`.
