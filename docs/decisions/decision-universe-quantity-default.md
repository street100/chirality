---
node: decision-universe-quantity-default
layer: decision
related: [design-principles, decision-effect-facets, decision-inspiration-policy, arcs/parts/checker-core-CK35, arcs/parts/checker-core-CK20, records/author-calls, records/findings]
status: superseded
updated: 2026-11-07
---

# Decision: an unwritten type universe is the unrestricted one, and a variable that may stand for a linear type is written `(type1 0)`

⚑ **Superseded 2026-11-07 by its adversarial check, which narrowed the call: `records/author-calls.md:756`.** An unlisted option (a-i) survives, a `data` parameter's universe read off the quantities its fields write, as `E242` reads the data type's own linearity, against which the only case is the regularity of `docs/definitions/design-principles.md:22-23`, `status: draft`; the signature half holds under both survivors. The text below is kept as the derivation's record; the row carries the corrections.

Derived 2026-11-07 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:756`. It is `draft` until the check run that
follows every dissolution has tried to revive an eliminated option, and the
author keeps a veto, the spelling included.

## 0. The fork

`checker-core/CK35` gives the universe a quantity, `(type n q)`, with `q1` for a
universe whose types may be linear and `qw` for an unrestricted one
(`docs/arcs/parts/checker-core-CK35.md:285-305`). The surface spells a universe
`(type N)` alone (`lib/surface/parse.chiral:214-219`), and all 129 type binders in
the tree's signatures are written `(0 X (type 0))` (§1). One of the two universes
is the unwritten one. The call is which, and how the other is spelled.

| option | what it is |
|---|---|
| (a) | `(type 0)` is `qw`. A linear-capable variable is written `(type1 0)` |
| (b) | `(type 0)` is `q1`. An unrestricted variable is written `(typew 0)` |
| (c) | no written form. A binder's quantity is inferred from what the body does with the variable |
| (c') | (c) for a `def`, with a default and a written form for an `extern` or `declare`, which has no body |
| (d) | no default. Every type binder writes `(type1 0)` or `(typew 0)`, and a bare `(type 0)` is refused at a binder |
| (e) | a split default: a signature's type binder and a `data` parameter default to different universes |
| (h) | an opt-in check. `(type 0)` keeps today's meaning, admitting any type and treating its values as unrestricted, and only `(type1 0)` is checked |

Two further options leave the question where it is. Shape G2, the quantity on the
binder (`CK35.md:260-272`), is the carrier, resolved at `CK35.md:316`, and its flag
needs a default over the same census. Quantity polymorphism, a variable over
`{q1, qw}`, is the form `LINHASKTEX:2738-2740` says a two-kind system needs for
reuse. It is a third form beside the default: an unwritten `(type 0)` still means
one of the two, and `CK35.md:318` finds no consumer for a qualifier that follows
its argument.

## 1. What was measured

2026-11-07 at HEAD `cf5d0522`. `lib/typing/kernel.chiral`, `lib/surface/parse.chiral`,
`lib/ports/process.port` and `lib/prelude/prelude.chiral` are unchanged from the
`f91daa76` the design read (`git diff --stat f91daa76 HEAD` over the four is empty).
The files are `git grep -l -E '\(type [0-9]+\)' HEAD -- lib prog`, 30 of them, each
read as s-expressions from `git show HEAD:<file>` with comments and strings dropped.
A bare arrow domain counts as ω, as `parse-binder` reads it
(`lib/surface/parse.chiral:493`). The reader sits in the session scratchpad,
untracked, as the design's did.

| measured | figure |
|---|---|
| type binders in `def`, `declare` and `extern` signatures | **129** |
| polymorphic signatures, by file and name | **93**, over 87 names |
| of those, binding a value of the variable's type, or of a data type over it, at ω | **87**. The six that do not: `seal`, `exit` twice, `halt`, `m-empty`, `s-empty` |
| parametric data types | **15**, of which **14** hold a parameter in an ω field. `TextZipper` is the one that does not |
| `halt` and `exit` at a linear type, `git grep -n -E '\((halt\|exit) [A-Za-z(]' HEAD -- lib prog` | **22**: `halt` at `WlUp` 7, `St` 3, `EnumR` 3, `CfgR` 3, `WPB` 2, `WPR` 1, `FwdR` 1, `AllocR` 1, and `exit` at `WPB` 1. Each of the eight is a `data` with a quantity-1 field (`prog/demo/wl-client.chiral:17`, `:34`, `:69`, `:115`, `:159`; `prog/demo/tomodachi.chiral:47`; `prog/demo/sensor-core.chiral:12`; `lib/memory/mem-region.chiral:31`). The other sites take `Unit`, `Str`, `I64`, `Bytes`, `EmitR`, `Obs` or a `List` |
| the gated fixture | `tools/test/samples/e242/P4.chiral:6`, `(data Ln ((A (type 0))) (mk (1 x A)))`, applied at `Cap` |

Every figure matches the design's census (`CK35.md:118-129`, `:138-157`).

**Where the surface leaves a quantity unwritten, it is ω.** A binder with none is
`(sbind 2 "_" ty)` (`lib/surface/parse.chiral:493`), a let binding with none is
`(lbind 2 name valS)` (`:279`), and the unmarked arrow is the unrestricted one,
with `->1` and `=>1` written for the linear arrow by the ruling at
`records/author-calls.md:538`.

**A def that never mentions linearity.** Under (a) its variable is `qw`. The body
may copy and drop a value of type `A`, and a linear type given at the call is
refused by the `check` against the binder's domain (`CK35.md:293-296`, rule 3).
Under (b) its variable is `q1`. A linear type enters, and the body is held to one
use of each value or the signature is refused at formation, as 87 of 93 would be.
(b) is the arm whose unmarked def reads linear-safe in its body. (a) reads the same
def as unrestricted and keeps it safe at its callers. Once written, the two arms
accept and refuse the same programs (`CK35.md:355-356`), so neither default leaves
a hole.

## 2. Eliminations

| option | what removed it |
|---|---|
| (b) | **P4 at its own stated condition.** `PRINCIPLES.md:127-129` makes the well-behaved shape "the easy, default, low-ceremony thing" and the risky shape the marked one. Under (b) the mark carries no risk: a copy at a `(typew 0)` variable can never copy a linear value, since rule 3 refuses the instantiation. So `(typew 0)` marks safe code, on 87 of 93 signatures and 14 of 15 data types (§1). `PRINCIPLES.md:139-141` names that failure: "where a conservative check cannot see safety, the tax lands on safe code and the opt-out annotation stops being a signal." The reader-side statement is `docs/definitions/design-principles.md:82-85`, a mark that is "pure extraneous load with no safety bought", and `:87-88` already counts `(0 A (type 0))` as that load. `:68-70` prefers the verbose-but-safe form, which does not apply: (b) refuses no program (a) admits. **Its one written reason does not survive.** "A generic function that copies or drops its argument says so, as Rust's `Copy` bound does" (`CK35.md:352-353`) asks that ω be written. The surface writes 1 and leaves ω unwritten at the binder, the let and the arrow (§1), the arrow's form being the author's ruling at `records/author-calls.md:538`. Under (b) the universe becomes the one quantity site that writes ω and leaves 1 unwritten, the break `design-principles.md:22-23` calls the worst class of defect. Rust's `Copy` is unpinned (`CK35.md:174-177`), and §3's table takes nothing from it |
| (c) | **P2.** `PRINCIPLES.md:61-62` puts a process's cost in the weight of its type. With the kind inferred from the body, the written signature stops saying which types a def admits, and one copy added inside a body changes what every caller may pass. `design-principles.md:77-79` lists "the grade a value carries" as signal, the thing to write. **Incomplete as stated.** `halt` and `exit` are externs (`lib/ports/process.port:13-14`) with no body to infer from, and 22 sites take them at linear types (§1). With no written form they cannot admit one, so (c) either refuses those 22 or becomes (c') |
| (c') | (c)'s P2 failure on every `def`, plus a default and a written form for bodiless signatures, so it carries this fork for externs and an inference for the rest. One form, `(0 A (type 0))`, would then mean an inferred universe in a `def` and a fixed one in an `extern`, against `design-principles.md:22-23`. GHC declares linearity in a language that infers most else: `AUGGHCLIN:65-66` "Linear and multiplicity-polymorphic arrows are *always declared*, never inferred." (FD-65, `records/findings.md:2152`). This tree writes every `def`'s type, so that assumption holds here more strongly |
| (d) | **P4.** No shape is the low-ceremony default (`PRINCIPLES.md:127-129`). All 129 binders and 15 data parameters carry a mark (§1), (b)'s tax among them, and `design-principles.md:72-75` spends verbosity "only where it carries meaning". It also breaks the ω-unwritten convention of §1 |
| (e) | **Regularity.** A parameter written `(A (type 0))` in a `data` and a binder written `(0 A (type 0))` in a signature would sit in different universes (`design-principles.md:22-23`). Either half keeps (b)'s cost on its side, and the halves couple: with signatures defaulting to `q1` and data to `qw`, a def over `(List A)` meets `List`'s `qw` parameter at `check-tparams` (`CK35.md:300-302`) and is refused until marked, so the 87 stand. With the split reversed, 14 data declarations are refused until marked |
| (h) | **P1 and E164.** `PRINCIPLES.md:26-28`: "Anything that can happen outside it is, by definition, ungoverned, a hole". Under (h) every unmarked binder, 129 of 129, admits `Fd` and lets the body drop it, the probes at `CK35.md:81-83`. `docs/elements/ledger.md:312`: "A discipline nobody declares is not enforced, it is merely available." Under (h) linearity through a type variable holds only where a writer declared it. Under (a) and (b) the unmarked binder is checked at every instantiation, so the cheap path is the governed one and E164's predicate holds for both |

**P4's owed decision is a different question.** `PRINCIPLES.md:142-143` leaves owed
what to sacrifice when a conservative check cannot see safety: reject safe code,
demand annotation, or coarsen the type. Both arms take the same one, demand
annotation. Under (a) the identity at `Fd` needs `(type1 0)`. Under (b) a list
length at `I64` needs `(typew 0)`. This fork decides only where the annotation
falls, and P4's first paragraph says it falls on the unusual shape.

## 3. The surviving option, (a)

`(type 0)` is the `qw` universe. A type variable that may stand for a linear type
is written `(type1 0)`. Quantity 1 is the marked side at all four quantity sites,
`(1 b T)` on a binder, `(1 x v)` on a let, `->1` on an arrow and `(type1 0)` on a
universe, and ω is unwritten at all four.

| test | (a) |
|---|---|
| P1, `PRINCIPLES.md:26-28` | both universes are expressible |
| P2, `:61-62` | the universe a binder takes is in its written type, unwritten only where it is ω, as at every other quantity site |
| P3, `:85-86` | a porttype at an unmarked binder is refused at the `check` the instantiation already makes (rule 3), so the membrane holds through a type variable |
| P4, `:127-129`, `:139-141` | the mark lands on 2 of 93 signatures, `halt` and `exit`, the code that carries a linear value through a variable, and stays a signal. No data declaration changes, and `P4.chiral:6` changes one line |
| P5, `:156-157` | does not apply. Linearity is proven on a typeable value, rung T0 (`:172`) |
| `:538` | its stated reason, "it reads as the binder quantities the kernel already writes, `(1 b T)`", is the spelling's reason. `(type1 0)` puts the numeral on the universe's head as `->1` puts it on the arrow's. `:538` ruled the arrow alone, so the spelling stands under the author's veto with the rest of this note |
| `:546` | every gate is written in chirality. It governs the language of `CK35`'s gate and divides no default |
| `decision-effect-facets.md:57-63` | a continuation's quantity "is fixed by what it captures", with "No blanket one-shot rule". The design's rule 2 holds the same stance for types, a type's universe read from the registries (`CK35.md:289-292`), under either arm. The clause's subject is continuations, so no elimination here rests on it |
| E164, `docs/elements/ledger.md:312` | the unwritten path is the checked one (§2, (h)) |

**What the sources say.** Read under `docs/decisions/decision-inspiration-policy.md`.

| source | answer | what it bakes in | here |
|---|---|---|---|
| GHC, FD-65 (`records/findings.md:2152`) | the unmarked arrow is `%Many` (`AUGGHCLIN:54`), and a linear arrow is always declared (`:65-66`) | generalising existing libraries "in a backwards-compatible" manner (`:312`) | the compatibility reason does not transfer: the 129 binders sit in 30 files of one tree (§1), so a re-mark is a finite edit. The direction holds on §1's ratio, which is what this tree writes and so what its next generic code is likely to write. The declared form transfers to (c') |
| Idris 2, FD-65 | `IDRISQTT:50` "If there is no multiplicity annotation, the argument is unrestricted." | grades on binders | the tree's own binder default, `parse.chiral:493` |
| Linear Haskell, pinned under FD-51 (`records/findings.md:1230`) | against kinds as the carrier: `LINHASKTEX:2737-2738` a two-kind function "must declare the" exact linearity, and `:2746` "the container type must be linear" | linearity on arrows, retrofitted into an existing language (`:2706`) | the carrier is resolved against it (`CK35.md:316`). Its container point falls equally on both arms through rule 5 (`CK35.md:300-302`): a data type over a `q1` parameter is linear whatever its argument, so a list of `Fd` is its own type under either default. Under (b) the same point is the cascade §1 counts, 14 data types and the signatures over them |
| Rust `Sized`, FD-26 | `RUSTDST:17` "By default, any type parameter or associated type has a `Sized` bound, unless it is relaxed using `?Sized`." | | (a)'s direction: the default lets the body do more and admits fewer types, and the relaxation admits more and lets the body do less |
| GHC #18799, FD-152 row 11 (`records/findings.md:5063`) | role inference treated the multiplicity as phantom, so `coerce` changed it | | bears on the carrier. Rule 3's `conv` compares the quantity (`CK35.md:238-239`), under either default |
| Rust `Copy`, System F°, Alms | unpinned (`CK35.md:174-177`) | | not read. No elimination rests on them |

Step 6 does not stop the run: no elimination leans on an unpinned source.

## 4. What it leaves open

- **The check run** and **the author's veto**, the spelling `(type1 0)` included.
- **The census is HEAD's.** The working tree carries uncommitted `lib/` edits, so the
  build's first step re-takes it (`CK35.md:155-157`).
- **`seal`** stays `qw` until a sealed block returns a linear value, `E258`'s
  (`CK35.md:321`).
- **The prior-art pins** for Rust `Copy`, System F° and Alms stay owed to `CK35`'s
  SPEC (`CK35.md:395`). This verdict does not wait on them.
- **Trigger.** P4's count reopens if generic code instantiated at linear types stops
  being the rare case. Today it is 2 of 93 signatures, at 22 sites, all of them
  `halt` and `exit`.

**Limits.** The 87 is read off signatures. A body that copies a value bound at
quantity 1 is uncounted, and §1 finds one signature, `seal`, with a quantity-1
binder over a variable's type, so the count of what (b) refuses is a floor. The
regularity argument rests on `docs/definitions/design-principles.md`, which is
`status: draft`, and on the convention `:538` ruled for the arrow.
