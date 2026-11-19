---
row: enforcement/N57
arc: enforcement
title: an effect a program defines, one definition per effect, its kind from a closed set the kernel holds
kind: law
origin: new
req: 1
status: blocked
updated: 2026-11-19
---

# enforcement/N57: an effect a program defines

The row asks whether an effect is a thing a program defines, one definition per
effect, carrying a name, a kind from a closed set the kernel holds, what must
be held to use it, whether a bare `=>` includes it, and what discharges it. It
can come back no. Research is done: [[records/findings]] FD-217 answers a
conditional yes, and FD-218 (`enforcement/N60`) answers that the definition's
name and the user model's tag are one name at the kind, never at the instance.
This design takes `N60`'s N1 (`docs/arcs/parts/enforcement-N60.md:174`): one
declaration per kind, named by module plus name, is the effect definition and
the tag kind at once; a capability kind's declaration is its owning module's
porttype.

**Blocked on four author questions (§5).** The design also leans on the three
`N56` calls at `records/author-calls.md:799-801`, unreviewed; §5 states what
each answer moves.

⚑ audit 2026-11-19 (DESIGN level): PASS on every check that does not wait on the answers; status stays blocked on `records/author-calls.md:805-808` and the design mints once they are answered, under `:799-801`'s reading. Fixes are noted in place.

## 1. The obligation

What must become true:

1. Every label a row names resolves against one table, and every row of that
   table comes from exactly one place: the kernel's built-ins, or one
   definition a module writes. This is the declaration rule the row says
   `N25` Shape B's `(rent (label Str) …)` lacks.
2. The kinds an entry can have are a closed set the kernel holds. A definition
   picks one and cannot add one.
3. A definition says what must be held to use the effect, so the row and the
   capability model name the same thing.
4. Whether a bare `=>` covers an entry, and what may remove it from a row, are
   read off the entry's kind. No definition can widen what `top` covers or
   wash an effect off (FD-143 holds the seal as a trusted primitive).
5. The row owes an answer on resuming twice against a region freed once
   (`docs/arcs/enforcement-arc.md:611`). The capture rule it would extend is
   `docs/decisions/decision-effect-facets.md:57-63`, which grades a
   continuation by what it captures, names linear ports alone, and refuses a
   blanket one-shot rule (`:62`).

⚑ audit 2026-11-19: item 5 cited `decision-effect-facets.md:57-60` as the source of the region case; that text names captured linear ports only, and a region binder is quantity 0, so the region case is the row's (`enforcement-arc.md:611`) and the decision is the rule extended.

It serves requirement 1 (`docs/arcs/enforcement-arc.md`, requirement 1, the
row's `req` cell): a capability sits at ENFORCED or its ledger row says why,
and an effect the kernel cannot name is a capability nothing enforces.

## 2. What the tree holds

Measured 2026-11-19 at `4c7421e8`.

### The banks

- [[banks/effect-and-alarm]] Shard 1 (`docs/banks/effect-and-alarm.md:105`)
  records the bit superseded by `E39`'s row (`:112`); Shard 5,
  recoverable-vs-fatal in the type, rides `E39` and is unbuilt (`:195`). A grep
  of the bank for `N57`, `label table`, `K3` and `K4` finds no line, so the
  bank holds no shard for a program-defined effect.
- [[banks/capability]]: "the TYPE is the authority" (`docs/banks/capability.md:61`).

### The row, built (`E39`)

- **The kind set is already a closed kernel enum, one arm.**
  `(data EKind () (ek-region))` (`lib/typing/effect-row.chiral:20`), compared
  by `ekind-eq` (`:21-22`). `N25`'s K3 fixes it closed, with a crossing arm
  and a region arm, the kernel reading the kind and never comparing a label
  (`docs/arcs/parts/enforcement-N25.md:546`).
- **The label table is a constant.** `(data LabelDef () (label-def (name Str)
  (kind EKind) (arity I64)))` and `label-table` holding `st` alone
  (`lib/typing/effect-row.chiral:25-26`); `label-find-in` already takes the
  table as a parameter (`:27-32`; `label-find` at `:33` passes the constant). K4: one table, an unknown label refused by
  name, `N29` and `N57` add rows and acceptance only grows
  (`docs/arcs/parts/enforcement-N25.md:547`).
- **Every tier's entry carries the kind.** `REnt` (`lib/surface/syntax.chiral:19`),
  `VEnt` (`lib/typing/kernel.chiral:36`), `CEnt` (`lib/surface/surface.chiral:74`).
- **Resolution, three sites.** The elaborator's `row-item` resolves a bare
  symbol and an applied entry through `label-find`
  (`lib/surface/surface.chiral:508`, `:513`); the kernel's `infer-trow`
  re-resolves and checks each argument at `ekind-argty`
  (`lib/typing/kernel.chiral:1084`, `:1102`).
- **Top's coverage is per kind already, for one kind.** The elaborator expands
  `top` into an `(st i)` entry per region binder in scope
  (`lib/surface/surface.chiral:495`), and the kernel re-checks the expansion
  (`trow-top-holds`, `lib/typing/kernel.chiral:1118`). The algebra's order
  reads "Top never covers a region entry or a variable"
  (`lib/typing/effect-row.chiral:12-14`); `row-le` compares entries by set
  inclusion with no kind read (`:57-60`), used by the kernel's `subtype` arm
  (`lib/typing/kernel.chiral:944`).
- **Hand-built entries.** The loader builds `(rent (ek-region) "st" …)` for
  the seal at `lib/module/loader.chiral:491`, `:528`, `:553`.
- **Probes**, single `bin/chirality check` calls through
  `tools/contain/contain.sh`, scratch files outside the tree:
  `(def f (=> (row prnt) I64 I64) …)` exits 1 with `load: unknown row item
  prnt`; `(def f (=> (row (st 3)) I64 I64) …)` exits 1 with `load: type
  mismatch`. Both at 8 MB peak. So the table already refuses an undeclared
  label and an argument of the wrong kind.

### Discharge, built

- **The region kind's one discharge is the seal**, a known-key extern whose
  type is a trust root: `(extern seal (=> (row e) … (1 k (=>1 (row (st s) e)
  (0 s Region) Unit A)) A))` (`lib/memory/seal.chiral:18`), any other type
  refused at load (`jg-seal-type`, `lib/module/loader.chiral:637`; `E258`,
  `docs/elements/ledger.md:511`).

⚑ audit 2026-11-19: the seal's extern is at `lib/memory/seal.chiral:18`, not `:17` (a blank line); corrected here and in §5.
- **No other removal exists.** `E26`'s typed alarm is unbuilt
  (`docs/elements/ledger.md:114`), and `N62` holds named removal with no
  caller until it lands (`docs/arcs/enforcement-arc.md:616`).

### What must be held, built

- `porttype` is an export head (`lib/module/loader.chiral:209`) and the loader
  records the linear porttypes a module mints (`mints-of`, `:234-244`).
- `docs/decisions/decision-capability-model.md:36-40`: the component that owns
  a resource mints its capabilities, and "Each kind is a type that module
  owns". `docs/decisions/decision-effect-facets.md:41-44`: every crossing
  takes its capability as a parameter, so possession and exercise are joined
  by the signatures.
- The profile narrows by intersection, "an ATTENUATION of that closed set,
  never a grant" (`lib/lowering/compile-front.chiral:423`).
- **The porttypes declared today**, ten in seven files, are of two sorts.
  Ambient authority: `Clock`, `Env` (`lib/ports/clock.port:17`, `:19`),
  `Secret` (`lib/capability/secret.chiral:21`), `Backend`
  (`prog/prapanca/backend.chiral:32`). A held resource carrying protocol
  state: `Fd` (`lib/ports/fd.port:16`), `Pty` (`lib/ports/pty.port:14`),
  `Sock` and `LSock`, "same wire, different protocol state"
  (`lib/ports/sock.port:19-20`), `Timer` (`lib/ports/clock.port:18`), and
  `Pool`, the one indexed form, `(porttype Pool (n I64))`
  (`lib/ports/pool.port:13`). A nullary porttype loads as a type constant
  (`lib/lowering/compile-front.chiral:35`). The decision counts both sorts as
  capabilities: shrednet "mints route and socket capabilities"
  (`decision-capability-model.md:36-37`). No `Console` porttype exists; the
  ambient console capability is named and not yet reified
  (`decision-effect-facets.md:43-46`).
- **The namespace is flat.** "chirality has a FLAT global namespace and
  whole-file `import` (no selective or qualified import)"
  (`lib/typing/erased-nf.chiral:10-11`), and "the surface has no
  qualified-constructor syntax" (`lib/surface/pretty.chiral:113-114`). Probe,
  one `bin/chirality check` through `tools/contain/contain.sh` on a scratch
  file declaring `(porttype Kk)` twice: exit 1, `load: atom type redeclared:
  Kk`, 7 MB peak. So a porttype's bare name is already unique in a load.

⚑ audit 2026-11-19: the two bullets above were added by the audit, for shape honesty (§4's held field) and for the phantom qualified-name form §4 and §5 named.

### Rulings and open calls

- `records/author-calls.md:539`, ruled: a bare `=>` is the top row, any effect.
- `:745`, ruled (d): a region is its own kind, a bare `=>` is top over
  capabilities and crossings plus every region in scope; the ruling names
  itself "`N57`'s 'whether a bare `=>` includes it' answered for the region
  kind alone".
- `:735`, direction: modules and programs provide tags that access keys off.
- `:799-801`, unreviewed (`N56`): authority as the row's set of capability
  kinds (Q1), usage intervals in phase 1 (Q2), observe and control as two
  capability kinds (Q3).
- EN-61 item 4 (`records/enforcement-arc.md:655`): a definition per effect and
  a row with one exception are one kernel structure, an enum arm, and differ
  in who fills a table; a crossing effect's definition is its porttype.

### Prior art

FD-217 (`records/findings.md:6343`), the pins it cites:

- A declaration per effect in Eff, Frank, Koka, OCaml 5 and Wyvern; Links
  alone declares none (FD-217 §1).
- A closed, system-held kind set in every typed system read, at most four
  compiler-owned kinds; Effekt's three, AUGEFFCAPT:134 "Capture sets can
  contain (at least) three different kinds of elements:", are handler
  capabilities, regions and builtin resources (§2).
- Removal is trust: Koka, Effekt and Links refuse a program's handler on a
  system effect, EFFEKTCAP20:845; Eff lets a handler erase `std` and lets a
  program define a default discharge, the hole the row names (§3).
- Bare-arrow inclusion and built-in discharge sit on the kind in every
  precedent and on a definition in none (§5, §6).
- Resuming twice against a region freed once has no static answer beyond
  one-shot, Koka's `linear` declaration modifier, or copying state (§7).

FD-218 (`records/findings.md:6370`): the definition's name and the user
model's tag share a name at the kind; authority rides an instance the
definition types, a minted tag with an epoch.

Not read: Effekt's OOPSLA 2022 and ESOP 2022 papers, Yarrow (arXiv 2607.15876),
Hack contexts (FD-217, NOT FOUND). None is owed for this design: §5's calls do
not lean on them.

## 3. The delta

Subtracting §2:

1. **No source form defines a label.** The table is a constant
   (`lib/typing/effect-row.chiral:26`), so a module that mints a capability
   type cannot name its effect, against
   `docs/decisions/decision-capability-model.md:36-40`.
2. **One kind arm of the closed set exists.** The capability arm and a
   program-handled arm are absent, and nothing states their rules.
3. **Nothing ties a label to what must be held.** No table row names a
   porttype.
4. **Top's coverage is coded for the region kind alone.** `row-le` reads no
   kind (`:57-60`), so the day a capability entry exists, a row holding it is
   not below `top`, against `:745`'s "top over capabilities and crossings".
5. **Removal has one rule, the seal's.** Nothing states that a capability
   entry has no program discharge, or what discharges a program-handled one.
6. **No namespace rule.** Nothing refuses two modules defining one label, a
   module defining `st`, or a definition over a porttype another module mints.
7. **The multi-shot answer** is unwritten.

Not missing: the declaration rule's checking half (the probes refuse an
undeclared label and a wrong argument kind), the region kind's coverage and
discharge (ruled and built), the one-bit projection (`row-crosses`).

## 4. The shapes

The tree settles the structure, an enum arm plus a table (EN-61 item 4,
K3, K4). It does not settle who fills the table, which fields a definition
carries, or the kind set. Three shapes.

### Shape A: a plain row, the kernel holds every label

EN-61's "no". Every label is a row of the constant table, added by a kernel
edit. Programs never name effects of their own.

- **Costs:** every capability kind a component mints (shrednet routes, scriba
  canvases, `N87`'s process rights) is a kernel edit, so the owning component
  cannot own its kind, against
  `docs/decisions/decision-capability-model.md:36-40`. `E26`'s typed alarm and
  any user-handled effect have no home.
- **Forbids:** program-defined effects entirely; Links shows this is buildable
  (FD-217 §1) and still keeps two kinds.

### Shape B: a definition carrying all five fields

The row as first written: name, kind, held, bare-arrow inclusion, discharge,
each per definition.

- **Costs:** a definition chooses what `top` covers and how it is removed,
  which is Eff's hole (FD-217 §3) and what the row's own reason for closing the
  kinds refuses. No precedent puts either field on a definition (FD-217 §5, §6).
- **Forbids:** nothing a program could do with it; that is the defect.

### Shape C: a definition carrying name, kind and what is held; the kind carries the rest

One declaration per kind, and the declaration is the definition:

```
(porttype Clock)                   ; lib/ports/clock.port:17, the capability kind Clock
(effect parse-fail (kind handled)) ; a handled kind parse-fail
```

- **Name.** The kind's identity is the owning module plus the declared name,
  resolved by the loader (`docs/arcs/parts/enforcement-N60.md:210`), and that
  pair is what the registry and `N60`'s manifest record. A row writes the bare
  name. The namespace is flat and a second declaration of one name in a load
  is already refused (§2, `atom type redeclared`), so a bare name resolves to
  one kind, and an `effect` head's name enters the same namespace to inherit
  that refusal.

⚑ audit 2026-11-19: the example named a `Console` porttype that does not exist and module paths as qualifiers; it now uses `Clock`. The Name bullet had a row write "the qualified name otherwise", a form the tree lacks (flat namespace, no qualified syntax, §2); the bare name suffices because redeclaration is already refused.
- **Kind.** One arm of the kernel's closed enum. The kind fixes the entry's
  arity and argument type, whether `top` covers it, and what removes it. A
  declaration writes none of these.
- **Held.** For the capability kind, the declaration is the held type: a
  module's `porttype` is its capability kind's definition, EN-61 item 4's "a
  crossing effect's definition is its porttype" read literally, and `N60`'s
  N1 (`docs/arcs/parts/enforcement-N60.md:174`): one declaration is the effect
  definition, the user model's tag kind and the registry's entry. A finer grant
  is a facet type the owner declares, itself a porttype. For the handled kind,
  nothing is held. The region kind takes no definition: `st` stays the
  kernel's, and a region's `s` is its instance (FD-217 §1).
- **Fit with today's porttypes.** Registering every porttype takes both
  sorts §2 lists, ambient authority and held resources, and the decision
  counts both as capabilities (`decision-capability-model.md:36-37`), so the
  fit holds with three consequences stated here. A protocol-state split is
  two kinds: a function that listens and accepts names `LSock` and `Sock`.
  An indexed porttype's label carries no index: the capability arm has arity
  0, so a row names `Pool`, coarser than the type `(Pool n)`, and the type
  stays the authority (`docs/banks/capability.md:61`). A capability entry is
  type-level and erases, so the carrier peel that lowers a porttype to a word
  (`compile-front.chiral:35`) is untouched.
- **Costs:** one export head (`effect`, handled kind only) in the parser and
  loader, every minted porttype registered as a capability label, a label
  registry threaded where the table is read (three sites, §2), a kind-aware
  order, and the kernel-name and row-variable checks (redeclaration is the
  flat namespace's, §2).
- **Forbids:** a declaration widening `top`, naming a discharge, defining a
  region-kind label, or shadowing a kernel label; a capability kind named apart
  from its type; a second namespace for tags.

A sub-shape, a separate head naming its held type
(`(effect console (kind capability) (held Console))`), is `N60`'s N2: two
declarations to keep in step, and a type held by several definitions granted
as a block (`docs/arcs/parts/enforcement-N60.md:175`). `N60` resolves against
it, so this design takes the one declaration.

## 5. The call

**Shape C, NEEDS-AUTHOR on Q1 to Q4.** It is FD-217's condition carried out:
the majority precedent defines each effect once over a closed system-held kind
set, and the two fields that sit on the kind everywhere sit on the kind here.
It adds no kernel structure beyond the row's (EN-61 item 4), and it gives the
capability decision's owning component a place to name its kind.

### The closed kind set

Three arms, Effekt's three (AUGEFFCAPT:134), under Koka's and Links' split of
system-discharged from program-discharged (FD-217 §2).

| kind | who defines a label | arity, argument | held to use it | bare `=>` covers it | what removes it |
|---|---|---|---|---|---|
| `region` | the kernel alone: `st` | 1, at `Region` | the region's binder `s` | every region in scope where the arrow is written (`:745`, ruled, built) | the seal alone, a trust root (`lib/memory/seal.chiral:18`, `loader.chiral:637`) |
| `capability` | the module's `porttype` declaration is the definition | 0 | a value of that porttype, the definition itself (`decision-effect-facets.md:41-47`) | yes (`:745`, "top over capabilities and crossings") | nothing a program writes. It propagates to `main`, where the profile hands the porttype and the manifest attenuates (`compile-front.chiral:423`; FD-217 §3, EFFEKTCAP20:845) |
| `handled` | any module | 0 | nothing | Q3 | a handler for that label, `E26`'s, the one removal a program writes, and only of a `handled` label |

A label resolves to its kind, and the kernel reads the kind (K3). The table is
the kernel's built-ins followed by the closure's definitions.

### What changes in the checker

1. `lib/typing/effect-row.chiral`: `EKind` gains `ek-capability` and
   `ek-handled`; `ekind-eq` extended; three per-kind reads beside it,
   `ekind-arity`, `ekind-top-covers` and `ekind-removable`. `row-le` takes one
   more passed predicate, absorbed-by-top, so `y` holding top is above `x`
   when `x`'s entries outside `y` are all of a covered kind. Region entries and
   variables stay uncovered, which keeps `:12-14` true. K5 holds: the algebra
   reads a passed predicate, never a label.
2. `label-find` takes the table (`label-find-in` already does, `:27`). The
   elaborator's `row-item` (`surface.chiral:508`, `:513`) reads it from `SEnv`,
   the kernel's `infer-trow` (`kernel.chiral:1102`) from `sig`.
   `ekind-argty` (`:1084`) gains the two arms, neither taking an argument.
3. `lib/module/loader.chiral`: every module's minted porttypes
   (`mints-of`, `:234-244`) enter the registry as `capability` labels keyed by
   module plus type name. `lib/surface/parse.chiral` and the loader: an
   `effect` export head beside `porttype` (`loader.chiral:209`), charged to the
   module like the others, taking `(kind handled)` alone, its name entering
   the flat namespace so the existing redeclaration refusal (§2) covers a
   second declaration of one name. The loader refuses, each by name through
   `lib/typing/diag.chiral`'s closed sum: a name the kernel holds (`st`); an
   `effect` head of kind `region` or `capability` (the capability kind's
   definition is its porttype); any clause beyond `kind`; a row variable bound
   under a name that is a label in scope, since `row-item` tries the table
   first (`surface.chiral:508`) and would read the variable as the label.

⚑ audit 2026-11-19: dropped the refusals "a second declaration of one module-qualified name" (held by `atom type redeclared` once the head enters the flat namespace) and "a bare name that resolves to two kinds in scope" (cannot arise in a flat namespace, §2).
4. `trow-top-holds` (`kernel.chiral:1118`) is unchanged: only region entries
   are expanded and re-checked. The seal's trust root is unchanged.
5. `enforcement/N61`'s corpus reruns: no program writes an `effect` head
   today, and no row names a porttype (an unknown label is refused, §2), so
   registering every porttype as a label moves no verdict or byte. K4's
   "acceptance only grows" is the claim the rerun checks.

### Dispositions

| # | decision | disposition |
|---|---|---|
| 1 | definitions over a plain row | NEEDS-AUTHOR Q1 |
| 2 | the kind set | NEEDS-AUTHOR Q2 |
| 3 | bare `=>` over `handled` | NEEDS-AUTHOR Q3 |
| 4 | multi-shot against a region | NEEDS-AUTHOR Q4 |
| 5 | region kind coverage and discharge | RESOLVED, `records/author-calls.md:745`, `lib/memory/seal.chiral:18` |
| 6 | capability kind covered by `top` | RESOLVED, `:745` ("top over capabilities and crossings"), `:539` |
| 7 | capability kind has no program discharge | RESOLVED, `decision-effect-facets.md:41-47` (the profile hands it to `main`) and the row's own reason, FD-143 |
| 8 | who defines a capability label, and in how many declarations | RESOLVED, `decision-capability-model.md:36-40` ("Each kind is a type that module owns") and `N60`'s N1 (`enforcement-N60.md:174`): the owning module's `porttype` is the one declaration |
| 9 | kind identity, no shadowing a kernel label | RESOLVED, module plus name (`enforcement-N60.md:210`), one table (K4, `enforcement-N25.md:547`); module keys are already unique (`E155`, `lib/ports/process.port:3-5`), and a bare name is unique in a load by the flat namespace (`lib/typing/erased-nf.chiral:10-11`, §2's probe) |
| 10 | the handler that removes a `handled` label | DEFERRED to `E26` |
| 11 | crossing entries on externs, named removal | DEFERRED to `enforcement/N62`. ⚑ `N62`'s text says it "adds arms under K3" (`docs/arcs/enforcement-arc.md:616`); under this design the arms land with `N57`'s element and `N62` writes entries against them. The orchestrator amends `N62` at mint. ⚑ audit 2026-11-19: `N25`'s K3 note says the same, "`N62` adds the crossing arm and its labels" (`docs/arcs/parts/enforcement-N25.md:546`), and K3's "crossing arm" is this design's `capability` arm under Q2 (a); both texts are amended together at mint |
| 12 | the user model's allowance keyed by the label | DEFERRED to `enforcement/N60` and `N88`: the allowance keys off the same module-qualified name and is checked beside holding the instance (FD-218; `enforcement-N60.md:174`), and this design's registry is the input `N88`'s mint registry reads |
| 13 | named row bundles over definitions | DEFERRED to `enforcement/N58` |
| 14 | a configurable bare-arrow meaning | DEFERRED to `enforcement/N59`; the per-kind rule here is the canonical default it would narrow |

### Dependence on `records/author-calls.md:799-801`

- **`:799`, authority as the row's capability kinds.** Under (a) the
  `capability` definition is where a capability kind enters the row: its name
  is the kind and the porttype at once. Under (b) authority is a binder grade,
  and the `capability` entry records exercise beside a grade that records the
  right, which is the double count `:799` names; the porttype still names the
  label, and the right moves to the grade. Shape C survives both; what a
  `capability` entry asserts differs under each.
- **`:800`, usage intervals.** Usage is the binder side. No field here moves.
- **`:801`, observe and control as two kinds.** Under (a) `N87` writes two
  `capability` definitions over its process porttypes. This design is the form
  they are written in.

### The four questions, plainly

**Q1. Does a program define effects, one definition each, over a plain row
the kernel fills?**
In plain words: today the kernel holds the one effect name there is, `st`. The
row asks whether a module's own declarations become effect names a row can
list: a module's `(porttype Clock)` is then the effect `Clock`, and
`(effect parse-fail (kind handled))` names an effect a handler can catch.
**Options.** (a) yes, Shape C: one declaration per effect gives its name, its
kind and, for a capability, the type held, and the kind carries bare-arrow
coverage and removal; (b) no, Shape A: the kernel holds every label, and a new
capability kind is a kernel edit. **Recommended: (a).** The capability
decision has the owning component mint its kind, and (b) puts that kind in the
kernel. Both are one enum arm in the checker (EN-61 item 4).

**Q2. Is the kind set region, capability and handled?**
In plain words: every effect is one of three kinds the kernel fixes, and no
program adds a fourth. **Options.** (a) three: region (the kernel's `st`),
capability (the owning module's porttype, removed by nothing a program
writes), handled (any module, removed by `E26`'s handler); (b) two, region and
capability, with `E26`'s alarm a capability; (c) four, splitting crossing from
capability. **Recommended: (a).** Effekt holds exactly these three
(AUGEFFCAPT:134). (b) gives a program a handler over a capability label,
which is the wash the row closes kinds to refuse. (c) splits what
`decision-effect-facets.md:41-44` joins.

**Q3. Does a bare `=>` cover a handled effect?**
In plain words: a function declared with a bare `=>` may already use any
capability and any region in scope. Should it also be allowed to raise an
alarm or other handled effect nobody wrote in its type? **Options.** (a) yes:
`:539` reads "any effect", and an unhandled one reaches `main`, which must
handle it or the program is refused; (b) no: a handled effect is written in
every row that carries it, as Koka assumes `total` (FD-217 §5). **Recommended:
(a).** It reads `:539` literally, moves 0 arrows (no handled label exists),
and `N59` can make the default narrower per profile.

**Q4. When a handled effect's handler resumes, how many times may it resume
inside a region?**
In plain words: resuming twice after the region is gone would use freed
memory. **Options.** (a) the tree's capture rule
(`decision-effect-facets.md:57-63`) extended: a continuation that captures a
value whose type or row names a region entry gets quantity 1, so it resumes
once; (b) every handled effect is one-shot, OCaml's run-time rule; (c) a
per-definition `linear` marker, Koka's. **Recommended: (a).** The once-only
property rides the region kind, where FD-217 §7 places it, and search and
backtracking outside regions stay multi-shot, which the decision keeps on
purpose. It lands with `E26`'s handler. (b) is the blanket rule the decision
refuses, "No blanket one-shot rule" (`decision-effect-facets.md:62`).

### What each answer changes

| answer | the element |
|---|---|
| Q1 (a) | mints as §6 states |
| Q1 (b) | nothing mints; the row closes with a kernel-table note, and each new capability kind is a kernel edit adding a row to `label-table` (`lib/typing/effect-row.chiral:26`) |
| Q2 (a) | three `EKind` arms as §5's table |
| Q2 (b) | two arms; no `effect` head and no handled kind, and `E26`'s alarm is a capability label with no handler over it, so a raised alarm reaches `main` |
| Q2 (c) | four arms; a `crossing` arm beside `capability`, two coverage and removal rules where one stands, and K3's two-arm text stays literal |
| Q2 other | the table's rows move; the per-kind reads and the order keep their shape |
| Q3 (a) | `ekind-top-covers` is true for `handled`; 0 arrows move today (no handled label exists) |
| Q3 (b) | `ekind-top-covers` is false for `handled`; `row-le`'s absorption skips it, a bare `=>` no longer reads `:539` literally for that kind, and each arrow over a raised handled effect writes it; 0 arrows move today |
| Q4 (a) | the element's decision text states the region capture rule; `E26` builds it in the continuation's grade |
| Q4 (b) | `E26` makes every handler one-shot, against `decision-effect-facets.md:62`, which would need a revisit of that decision |
| Q4 (c) | the `effect` head gains a `linear` clause, which the loader's "any clause beyond `kind`" refusal admits |

⚑ audit 2026-11-19: the table above was added by the audit; each question carried a recommendation and its reason, and only Q1 (b) said what changed under the other answer. The registered calls (`records/author-calls.md:806`, `:808`) list two options where Q2 and Q4 here list three; the call texts are not this run's to edit.

### Exposed position

The design formats no output and parses none a gate reads: it adds one source
head the existing reader reads and one arm in the parser's head dispatch
beside `porttype` (`lib/surface/parse.chiral:787`), and its refusals go through
`lib/typing/diag.chiral`'s closed sum. The position check
(`docs/banks/attack-position.md`) does not apply. A program nobody trusted
(Shard 8, `:142`) that writes definitions is held by §5's loader refusals: it
cannot shadow `st`, alias another module's kind (a redeclared name is
refused in the flat namespace, §2), define a capability kind other than by
minting its own porttype, widen `top`, or write a discharge.

## 6. The mint packet

**One element.** The kind arms, the per-kind rules, the definition head and
the namespace check constrain each other: the order's absorption reads the
kind, the kind comes from the definition, and the definition is only sound
under the namespace check. `N62` stays its own row and lands after.

- **Band:** Lane A's `E184-E189` is spent; under the overlap ruling an arc
  mints the next number free tree-wide (`docs/decisions/decision-lane-split.md:40-49`).
  The highest in the catalog at measurement is `E363`.
- **Waits on:** Q1 to Q4. Under Q1 (b) nothing mints and the row closes with
  a kernel-table note. Q4's rule is built with `E26` and stated in this
  element's decision text.
- **Order:** after `N56`'s calls (`:799-801`) and beside `N29`. The element is
  testable before `N29` on a porttype that exists, `Sock`
  (`lib/ports/sock.port:19`).

**The catalog row:**

`| E<NN> | **Effects a program defines**: one declaration per effect kind, identified by module plus name: a module's porttype is its capability kind, and an (effect NAME (kind handled)) head declares a handled kind; the kind is one arm of a closed kernel enum of three, region (the kernel's st alone, covered by a bare => for every region in scope, removed by the seal alone), capability (covered by top, held as a value of the porttype, removed by nothing a program writes) and handled (any module, removed by E26's handler); arity, top coverage and removal read off the kind, never a declaration; row-le absorbs covered kinds under top; the loader refuses a kernel name, an effect head of another kind, a clause beyond kind and a row variable named as a label, and a redeclared name through the flat namespace | law | Koka effect kinds (KOKATYPESKK), Effekt capture-set kinds (AUGEFFCAPT), Links intrinsic effects (LINKSROWS16) | PAPER | records/findings.md FD-217's conditional yes, with FD-218 and enforcement/N60's one declaration: name, kind and what is held come from the declaration, bare-arrow coverage and discharge from the kind, so no declaration widens top or washes an effect off | SH |`

**The ledger row:**

`| E<NN> | effect-def | design | Effects a program defines: porttypes registered as capability kinds, the effect head for handled kinds, three EKind arms with per-kind arity, top coverage and removal, the kind-aware order, the module-qualified label registry and its refusals | enforcement/N57, records/author-calls.md:805-808 | SH |`

**Size.** 7 to 9 files, 300 to 400 lines. Basis: the kind is read at 2 sites
and `ek-region` built at 4 (§2), `label-find` called at 3; the head follows
`porttype`'s path through the parser and loader; three to four refusal arms in
`diag.chiral`; a gate phase with a fixture per refusal and a mutant per
per-kind rule, on Phase 58's shape (`tools/test/effect-row.sh`, `E39`).

⚑ audit 2026-11-19: the ledger row had five cells where the ledger holds six; the provenance cell (`enforcement/N57`, the four calls) is added. The catalog row's refusal list follows §5's corrected list.

**Related, not minted here:** `enforcement/N62` (crossing entries, named
removal), `N60` (the tag), `N58`, `N59`, `N61`, `N87`, `N88`, and `E26`
(the handler).
