---
row: lowering-and-emit/LE48
arc: lowering-and-emit
title: a data type the front half drops reaches the user
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-09
---

# lowering-and-emit/LE48: a data type the front half drops reaches the user

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every data type `front-load` holds either lowers, or carries a drop record
  naming the type, the constructor, the field and why the field has no carrier; a def the
  entry reaches that names a dropped type, in its signature, a constructor or a case, fails
  the compile with that text, escaped once.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]] (`docs/arcs/lowering-and-emit-arc.md:245`),
  "Every def that loads lowers, or the refusal names why".
- **Goal:** [[goals/self-hosting]], through the arc's condition (`docs/goals/self-hosting.md:64`).

## 2. What the tree holds

Measured 2026-11-09. Probes and the census instrument sit in the session scratchpad's `le48/`
(`dprobe.prog`, `census.sh`, `e1` to `e5`); `d1` to `d3` are `LE43`'s, in `le43/`. Every
compile ran through `bin/chirality` under its 1024 MB containment. No compiler was built and
no suite ran.

### 2.1 The bank

[[banks/erasure]] shard G (`docs/banks/erasure.md:84`) is the def-level form of the rule this
row lacks at the field level: `ty-kept-doms` drops every domain of quantity 0 before the peel
sizes the rest (`lib/lowering/compile-front.chiral:199`; the bank cites `:159-163`, stale).
No bank names `datas->n-k`, `field-tys->n` or the field peel (grep of `docs/banks/` for the
three names and for `no runtime carrier`: 0 hits).

### 2.2 The drop site and the sizing rule

| piece | today, at `file:line` |
|---|---|
| the drop | `datas->n-k` (`lib/lowering/compile-front.chiral:390-396`) keeps a type when `ctors->n` answers and recurs past it when it does not, keeping nothing |
| the field walk | `field-tys->n` (`:374-381`) binds the field's quantity `q` and never reads it; the comment above it (`:370-372`) states the drop as designed, "a def using it then fails to lower too, cleanly" |
| the sizing rule | `term->ntalty` (`:89-101`): `I64`, `Str`, `Bytes`, a name on `porttype-str?` (`:57-59`, `Backend` alone) or on `porttype-word?` (`:42-49`, six names), a `t-tcon` whose flagged arguments size, a refinement, a type variable, an arrow; every other term answers `none` (`:101`) |
| a `t-tcon` naming a dropped type | sizes as `(nt-data dn …)` (`:96`); the arm reads `km` for flags alone, and `km` is built from every loaded type (`:80-82`), dropped ones included |
| the reason text | `why-ty` (`:285-290`) already names the term and "has no runtime carrier", or the type argument that fails; `peel-why` (`:345-357`) uses it for defs, and nothing uses it for a data field |
| the record channel | `peel-globals` (`:366-367`) files a dropped def as `(sk-peel nm why)` (`lib/lowering/skip-diag.chiral:15`); `datas->n-k` files nothing |
| the bridge | `bridge-sig`'s `fr-ok` (`:489`) passes the lowered list; `FR` (`:456`) has no field for drops |
| the back half's sites | `tail-case` skips `case on unknown data` when `find-data` misses (`lib/lowering/upper/lower.chiral:402`); a constructor of an unknown type skips `con: unknown data` (`:343`) |

The declared port types, by grep of `^(porttype` over `lib/` and `prog/`: `Backend`, `Clock`,
`Env`, `Fd`, `LSock`, `Pool`, `Pty`, `Secret`, `Sock`, `Timer`. `Pool` is indexed and kept off
the list on purpose (`compile-front.chiral:40`). `Pty` (`lib/ports/pty.port:14`) and `Secret`
(`lib/capability/secret.chiral:21`) are on neither list. `porttype-str?`'s comment calls the
lists a stopgap whose registry is `E123` §6's deferred refinement (`compile-front.chiral:52-54`).

### 2.3 Why a type cannot be sized: the shapes

`dprobe` runs `front-load`, then `ctors->n` over each loaded type, and prints every field
`term->ntalty` refuses with its quantity and `why-ty`'s text.

| shape | probe | the field | `why-ty` |
|---|---|---|---|
| S1, a kept field of universe type | `d2`, `d3` | `Px.px.t`, `q=2`, `(type 0)` | `(type 0) has no runtime carrier` |
| S2, an erased field of universe type | `d1` | `Px.px.t`, `q=0`, `(type 0)` | the same; the quantity is never read, so an erased field drops its type |
| S3, a port type on neither list | `e1`, every root importing `ports/ports` | `PtyReadR.pty-bytes.p`, `pty-hup.p`, `PtyAcqR.pty-ok-c.p`, `q=1`, `Pty` | `Pty has no runtime carrier` |
| S4, a type argument that does not size | `why-targs` (`compile-front.chiral:296-300`) | none in the census | `type argument <j> of <T>: …` |

| S5, an annotated arrow the peel does not see through | `tools/test/samples/e7/a/a4.chiral` | `A.mk-a.f`, `q=2`, `(the (type 0) (-> (w x0 I64) A))` | `… has no runtime carrier`; `term->ntalty` has no `the` arm, while `kind-univ?` evaluates through `the` (`compile-front.chiral:76`) |

S3 is the shape the tree meets: `lib/ports/ports.chiral` imports `ports/pty`, so every root
loading the port surface drops `PtyAcqR` and `PtyReadR`, and `prog/scriba/samples/t7_pty_cap.prog`
drops `PtyVec` beside them.

### 2.4 What happens downstream: each probed

| probe | source | today |
|---|---|---|
| `d2` | S1, `get` cases on `Px`, unreached | compiles, exits 7; nothing names `Px` |
| `d3` | S1, `get (mk n)` reached | fails: `compile-main <- mk: body: I64`; the cause is the type passed as a value at `(px I64 x)`, and neither `Px` nor `t` is named |
| `d1` | S2, the field erased, `mk` reached | fails with `d3`'s text |
| `e1` | S3, `mk` builds `pty-rerr "boom"`, the entry cases on it | fails: `compile-main: extern does not lower: case on unknown data`; neither `PtyReadR` nor `Pty` is named |
| `e3` | S3, `ports/pty` imported, no def names it | compiles, exits 7 |
| `e4` | `W`'s field is `Px`, dropped; `W` lowers; the entry cases on `W` then on `Px` | fails: `case on unknown data` |
| `e5` | as `e4`, the entry reads `W`'s `k` alone; `mk` builds `(py x)` | fails: `compile-main <- mk: extern does not lower: con: unknown data` |

No probe miscompiled: every reached use of a dropped type ends at one of the back half's two
unknown-data skips (`lower.chiral:343`, `:402`) or at the body peel, and the entry then has no
label. `e4` and `e5` show the cascade the sizing rule leaves open: `W` lowers with a field
typed `(nt-data Px)` (`compile-front.chiral:96`) whose type the back half does not hold.

### 2.5 The census

`dprobe` over the 504 roots `LE43` listed (the files under `lib/`, `prog/` and
`tools/test/samples/` holding `^(def compile-main`, `le43/roots.txt`), one at a time under
`tools/contain/contain.sh -m 1024 -t 60`, none timed out.

| outcome | roots |
|---|---|
| resolve error | 9 |
| `front-load` refuses (refusal fixtures; `LE43`'s census met 156) | 155 |
| loads, drops 0 types | 199 |
| loads, drops 2 (`PtyAcqR`, `PtyReadR`) | 139 |
| loads, drops 3 (`t7_pty_cap`: the two and `PtyVec`) | 1 |
| loads, drops 1 (`e7/a/a4`: `A`, S5) | 1 |

`prog/compiler.prog` loads 224 types and drops 2, `PtyAcqR` and `PtyReadR`. Joined against
`LE43`'s census output (`le43/out/`, 2026-11-08), 130 of the 141 dropping roots compile their
entry today and 11 do not. `t7_pty_cap` compiles with three defs silently gone over its dropped
types, `one-vec` and `acquire-then-read` at `case on unknown data` and `open-pty-cap` at
`con: unknown data`: a scriba sample whose pty defs are absent from its image. The census'
other unknown-data skips (`e258/v_variable_block`: `compile-main` at `con: unknown data`,
`$applyn1` and `$applyn2` at `case on unknown data`) come from a root that drops no type, so
they name a type no loaded declaration holds and lie outside this row.

### 2.6 What composes

| element | state | what it shares with this row |
|---|---|---|
| `E294` | design (`docs/elements/ledger.md:547`) | its SPEC adds `datas-drops km ds`, a second walk beside `datas->n-k` answering each dropped type's name and constructor arities, carried on `FR` and `CEnv` as `drops` (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:245-249`, `:106`); `case-sty`'s recovery counts dropped types and skips `case on unknown data` when one dropped type and no lowered type fit (`:107`). Its probe `w3` measured `Dz`, `PtyAcqR` and `PtyReadR` dropped (`:27`) |
| `E303` | design (`docs/elements/ledger.md:556`) | the fatal pattern: an internal erase refusal fails the compile naming the def and erase's text, and the extern kind fails when reached with an unreached record discarded on success (`docs/arcs/parts/lowering-and-emit-LE43.md`, §5 questions 1 and 9) |
| `E295` | design (`docs/elements/ledger.md:548`) | `str-shown`, applied once where source text joins a message (`docs/elements/specs/E295-*-SPEC.md:32`) |

## 3. The delta

1. **No record.** `datas->n-k` drops with nothing filed (§2.2), so the reason `why-ty` can
   already state is computed for no data field.
2. **No refusal names the type.** Every reached use fails under another text: `body: I64`,
   `case on unknown data`, `con: unknown data` (§2.4).
3. **The cascade is open.** A type whose field names a dropped type lowers (`e4`, `e5`), so the
   drop set stays open under reference, and a def whose signature names a dropped type peels.
4. **Two shapes are sizing defects.** S2 drops a type over a field that needs no carrier, the
   field-level gap shard G closes for domains; S3 drops two library types over a port type the
   stopgap list misses. Each is its own fix in the sizing rule (§5 question 4).
5. **The drop list exists twice once `E294` lands:** `datas->n-k` and `datas-drops` walk the
   same constructors to the same verdict.

## 4. The shapes

### Shape A: fatal at the drop

`datas->n-k` answers its drops; `bridge-sig` fails the compile when any exists, naming each.

- **Costs:** about 15 lines in `compile-front`.
- **Forbids:** loading a type that does not size. §2.5: 130 roots that compile today fail, `prog/compiler.prog` among them, every one over a library type it never names.

### Shape B: a drop record, fatal when reached

`datas->n-k` answers lowered types and drops in one walk, each drop
`(name, why, constructor arities)`, closed under reference (a type with a field naming a
dropped type drops, its reason naming the inner type). The drop set reaches three sites:

1. the peel: `term->ntalty`'s `t-tcon` arm refuses a dropped name, and `why-ty` answers
   `<T> is dropped: <why>`, so a def whose kept signature names it files `sk-peel` with the
   type's reason;
2. the back half's two unknown-data skips (`lower.chiral:343`, `:402`) and `E294`'s recovery
   read the reason from `drops` and skip `<T> is dropped: <why>`;
3. the entry: a reached def's skip already fails the compile through the entry's skip chain
   (`d3`, `e1`); the text it carries becomes the type's.

An unreached drop is a record discarded on success, as `E303`'s extern kind.

- **Costs:** about 40 lines over `compile-front` and `lower`, and the field `E294` adds.
- **Forbids:** a reached def naming a dropped type compiling or failing under any other text;
  a second walk over the constructors.

### Shape C: size every field

Elide quantity-0 fields from the layout (S2), read a port type's carrier from its declaration
(S3), box a kept universe field as a word (S1).

- **Costs:** S2 changes constructor layout through `erase`; S3 is `E123` §6's registry; S1 lowers
  a type as a runtime value, which no element designs.
- **Forbids:** nothing reaching the user. It leaves every shape C does not cover silent, so it
  composes with A or B and replaces neither.

## 5. The call

- **Chosen:** Shape B. Shape A fails 130 roots that compile today, the compiler among them (§2.5). The refusal is fatal exactly where a def needs the type,
  which is requirement 8's observable (`docs/arcs/lowering-and-emit-arc.md:245-247`), and the
  unreached drop is `E303`'s extern kind: a record, sound because no emitted byte depends on it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does any drop fail the compile outright? | RESOLVED: a drop fails when a reached def names it | §2.5's census; `LE43` §5 question 9 settled the same for an unreached extern-kind def |
| 2 | One walk or two? | RESOLVED: one; `datas->n-k` answers both lists and `E294`'s `datas-drops` is never written, or goes if built first | `docs/definitions/design-principles.md` names a second statement of one rule the worst defect class |
| 3 | Is the drop set closed under reference? | RESOLVED: closed, by iterating the walk until no new drop | `e4`, `e5`: `W` lowers over a field whose type the back half lacks |
| 4 | Are S2, S3 and S5 fixed here? | DEFERRED(roster rows owed): S2, an erased field elided from a constructor's layout; S3, a port type's carrier read from its declaration, `Pty` and `Secret` on neither list; S5, `term->ntalty` seeing through `the` as `kind-univ?` does | both change the sizing rule; this row reports whatever it still refuses. Neither row exists yet and this run writes no arc row: the orchestrator opens them |
| 5 | The reason's text | RESOLVED: `constructor <cn> field <fn>: <why-ty>`, the first refusing field; a cascade drop reads `constructor <cn> field <fn>: <T'> is dropped` | `why-ty` (`compile-front.chiral:285-290`) is the text the def peel already uses |
| 6 | How is it escaped? | RESOLVED: the record carries raw names; the one renderer that joins it into a message applies `str-shown`, once | `E295` SPEC `:32`; `LE43` §5 question 4 for the same split on `xr-extern`'s op. The SPEC names which renderer, `leaf-label` or the skip text's join, and checks one escape on each route |
| 7 | Order against `E294` and `E303` | RESOLVED: after `E294`, either order with `E303` | `E294` adds `drops` to `FR` and `CEnv` and the recovery this row's text replaces; `E303` touches erase, which no drop reaches (every probe ends in `lower` or the peel, §2.4) |
| 8 | Do unreached drops print on success? | DEFERRED(`E184`) | `LE43` §5 question 5: surfacing unreached skips is a question over every skip kind |

## 5a. The position sweep: [[banks/attack-position]] Shard 3, the terminal

The row joins source names (a type, a constructor, a field) and a pretty-printed field type into
a message a terminal reads. The classes are `LE43` §5a's for the same position
(`docs/arcs/parts/lowering-and-emit-LE43.md`, §5a), held the same way: `E295`'s escape at the one
join (question 6). The echoed length is linear in the dropped types a reached def names, each
name bounded by its source.

## 6. The mint packet

- **Elements:** one. The one walk, the closure, the three readers and the text constrain each
  other: the readers need the reason the walk computes.
- **Band:** `UNASSIGNED`. The arc reserves no block.
- **Catalog row:**
  `| E<NN> | **A data type the front half drops reaches the user**: datas->n-k answers lowered types and drops in one walk closed under reference, each drop its name, constructor arities and the first refusing field's why-ty; term->ntalty refuses a dropped name, lower's two unknown-data skips and E294's recovery name the type and its reason; a reached def naming a dropped type fails the compile with that text, escaped once by str-shown | law | none | internal | requirement 8, PRB-205: a drop filed nothing and every reached use failed under another text | lowering-and-emit/LE48 |`
- **Ledger row:**
  `| E<NN> | erase | design | **A data type the front half drops reaches the user.** datas->n-k answers (lowered, drops) in one walk, iterated until closed, each drop (name, why, arities), E294's datas-drops not written; term->ntalty's t-tcon arm and why-ty refuse a dropped name; lower.chiral:343 and :402 and E294's recovery skip naming the type and reason. Check: a phase, R1 d3 refused naming Px, px, t and (type 0) has no runtime carrier, R2 e1 naming PtyReadR and Pty, R3 e5 naming W's drop through Px, R4 d1 refused naming Px until the S2 row lands, R5 t7_pty_cap compiling with one-vec, acquire-then-read and open-pty-cap recorded naming PtyVec or PtyReadR and Pty, R6 a type and field name holding byte 27 printing \x1b once, U1 d2 and e3 compile and exit 7, U2 every root's ELF byte-identical to the base binary's; mutants MR (the record dropped, R1 red), MC (closure off, R3 red), MP (t-tcon arm reading no drop set, R1 red), ME (no str-shown, R6 red); BUILD RULE C1 == C2 | lowering-and-emit/LE48, PRB-205 | SH |`
- **Size:** 2 files in `lib/` and the phase. `compile-front.chiral` about 30 lines (the walk's
  second list and reason, the iteration, the `t-tcon` arm, `why-ty`'s arm); `lower.chiral` about
  10 at the two skips and `E294`'s recovery. The basis is §2.2's spans and `E294`'s plumbing,
  which this row reuses whole.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE43`, `lowering-and-emit/LE40`, `E294`, `E295`, `E303`, `E184`, PRB-205.

⚑ *2026-11-19, from `lowering-and-emit/LE70`'s design: once `LE70` lands, `SkReason`'s arms and sites carry a refusal profile (`tools/test/census/refusal-skip.chiral`); a build here that adds, removes or moves a `SkReason` arm or site moves the profile in its own commit.*
