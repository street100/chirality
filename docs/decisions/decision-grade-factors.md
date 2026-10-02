---
node: decision-grade-factors
layer: decision
related: [decisions/decision-graded-kernel, decisions/decision-effect-facets, decisions/decision-brokers, records/findings, records/author-calls, arcs/enforcement-arc, permission-model, modules-broker]
status: settled
updated: 2026-10-01
---

# Decision: the grade product holds six factors, authority and availability among them

⚑ **Reopened in part, 2026-10-01, the same evening.** After the G3 ruling
(13:21 EDT) the author gave M1 to M3 in `.planning/SEMIRING-MODELS-DISCUSSION.md`
(17:29 to 17:37 EDT and after): the grade set becomes an extensible set of
algebras with an interpreter and capability and user models plugged into it
(M1), the values range past `0, 1, w` and each axis is an extensible algebra
(M2), and every security grade carries a run-time witness (M3). M1 reopens the
fixed factor width on purpose. What this note settles about authority and
availability stands as the ruling of record until that discussion settles; the
frozen width, the count of six and the closed carriers below are the parts it
reopens. This note was written after M1 and did not read it.

⚑ **2026-10-01, revisited against M1 to M3: REOPEN, [[records/enforcement-arc]]
EN-42.** Parts 1 to 6 stand as the content of the built-in algebras. The frozen
width, the closed usage carrier, the third layer's scope and `enforcement/N30`'s
design against six factors wait on the author's ruling that row records. ⚑ **Ruled 2026-10-02 by the author: option (a), supersede.** A new decision settling the signature, the law checker, the lax refinement map and the witness rule replaces this note and `decision-graded-kernel` point 1's freeze, carrying parts 1 to 6 as the built-in algebras.

## The fork

`docs/decisions/decision-graded-kernel.md:39-49` froze the grade product at four
factors, usage, time, space and information flow, so that adding a factor later
would change no trusted structure (`:43-46`). Its point 3 kept binding time out
of the product as a modality (`:66-69`). The four hold no authority factor, so
the judgment checks none of the invariants `docs/modules/modules-broker.md:52-55`
gives Adhikara, and the brokers uphold all four.

`.planning/GRADE-ARCHITECTURE.md` carried the question from the author's words
of 2026-10-01 (`:11-33`) through two research rows, [[records/findings]] FD-64
on binding time and FD-65 on authority as a grade, to a ballot of six parts,
queue row `G3` (`:285`).

The window is now. The factor list locks when `E38` is built
(`docs/elements/catalog.md:168`), which is `enforcement/N30`
(`docs/arcs/enforcement-arc.md:574`), and nothing of it is built. A factor added
today costs planning. Added after, it is a change to the trusted kernel
(`.planning/GRADE-ARCHITECTURE.md:233-235`).

## The ruling, 2026-10-01

`records/author-calls.md:544` records it: ruled by the author in session, every
part on the recommended option, in the author's words *"I take your
recommendations"*.

| part | ruled |
|---|---|
| 1. authority as a factor | yes: the set of capabilities a term needs, `+` union, `·` intersection, `0` the empty set, attenuation as subsumption |
| 2. its order | superset order, as the graded papers write it, with the law table restated in it |
| 3. has against does | the authority factor is what the effect row checks at an arrow, and a linear capability value bounds it |
| 4. the root grant | authority is minted only from a linear port value the profile hands down, and a plain value cannot be wrapped into it |
| 5. the default for code that mentions no authority | none needed, fixed |
| 6. binding time | joins as an availability factor, with `E57`'s modality kept for multi-stage code |

Revocation and delegation stay with the brokers under every part (`:544`).
Information flow's default is left open.

## The factor set

The product is pointwise, as Granule builds it (FD-65 §1, `AUGIFCSEC:664-666`).
A product of semirings is a semiring, so the product's laws are each factor's
laws (`.planning/GRADE-ARCHITECTURE.md:204`). The width is six:

| factor | carrier | order `≤` | `+` | `·` | `0` | `1` | read off |
|---|---|---|---|---|---|---|---|
| usage | `{0, 1, ω}` | `qfits`: `ω` admits every value, `0` and `1` only themselves | `qadd`, `1 + 1 = ω` | `qmul` | `0`, erasure | `1` | `lib/typing/qtt.chiral:14`, `:17`, `:24`, `:40` |
| time | the naturals with `∞` | numeric, `∞` on top | addition | multiplication, with `0 · ∞ = 0` | `0` | `1` | `docs/decisions/decision-graded-kernel.md:40-42`, `:46-47` |
| space | the naturals with `∞` | numeric, `∞` on top | addition | multiplication, with `0 · ∞ = 0` | `0` | `1` | the same |
| information flow | a lattice of labels, trivial at first; the two-point instance is `{L, H}` | `L ≤ H` | meet | join | `H` | `L` | `docs/decisions/decision-graded-kernel.md:48-49`; FD-65, `AUGIFCSEC:686-689` |
| authority | sets of capabilities | `⊇` | `∪` | `∩` | `∅` | `⊤`, the set of every capability | parts 1 and 2; FD-65 §1, `AUGIFCSEC:1112` |
| availability | `{S, D}`, static and dynamic | `S ≤ D` | meet | join | `D` | `S` | part 6; derived below |

**Authority.** A binder's grade is the set of capabilities the term needs from
its context (`.planning/GRADE-ARCHITECTURE.md:214-216`). `+` joins two
subterms' needs. `·` narrows a capability used inside a narrower grant. `0 = ∅`
is the pure case and annihilates. This is Granule's `SetOp`, the semiring its
`cap` primitive takes its token at, and the Granule paper counts it among the
non-interfering semirings (FD-65 §1 and §6, `AUGIFCSEC:1111-1112`,
`AUGGRPRIM:781`). Hack ships the same reading in production: a caller holds
every capability its callee requires (FD-65 §1, `AUGHACKINTRO:56`).

**Availability.** A binder's grade is the latest stage by which its value must
arrive: `S` by compile time, `D` by run time. Two uses take the earlier, so `+`
is meet. A use inside a term demanded only at run time may arrive at run time,
so `·` is join. An unused binder demands nothing, so `0 = D`, and it annihilates
because `D ∨ r = D`. `1 = S` is the unit of join. The shape is the two-point
information-flow semiring's (`AUGIFCSEC:686-689`) with `S` in `L`'s place. That
placement is the one Abadi, Banerjee, Heintze and Riecke give binding time, which
they translate into the calculus they use for information flow (FD-64 §6,
`DCCABS:181`), and the classical discipline is a two-point annotation per
variable with congruence (FD-64 §8, `PEBOOK:7559`). **No published source
carries binding time as a factor beside usage** (FD-64 §6 and §9). The
operations are this tree's, derived from those two sources, and
`enforcement/N30`'s design owes their check.

Usage and availability vary independently
(`.planning/GRADE-ARCHITECTURE.md:198-203`). `(ω, S)` is a value needed at run
time and known at compile time, the one value a lift could embed. `(0, S)` is a
compile-time value erased from run time. `records/author-calls.md:118` ruled that
a quantity-0 value is never lifted, so availability gives `(0, S)` no route into
emitted code.

## Three layers

| layer | holds | in this tree |
|---|---|---|
| the grade algebra | each factor's carrier, operations and laws | the table above. `lib/typing/qtt.chiral:7-10` calls the grade instance the swappable seat |
| interpretation | what a grade means at an arrow and in the effect row: the check a supply meets, where a supply comes from, the default for a term that mentions no factor | parts 3, 4 and 5, below |
| runtime enforcement | the events no type decides: revoke, expiry, audit reconciliation against live state, grants decided on runtime facts | the component broker, `docs/decisions/decision-brokers.md:26-29` |

FD-65 §3 and §7: **no surveyed source shares one grade algebra between a static
checker and a runtime enforcer.** The static systems erase the grade before run
time: Granule's evaluator discards the token (`AUGGREVAL:721`) and Pony's
constructor does not read its authorization at run time (`AUGPONYAUTH:31`). The
runtime systems carry none: revocation is a flag on a forwarder
(`OCAPMYTHS:540-541`, `AUGPROXIES:741`). One result separates algebra from
interpretation, a non-interference proof that holds of every semiring meeting
named axioms (`AUGIFCSEC:115-116`, `:932-937`), and it leaves `SetOp`'s
interpretation open (`AUGIFCSEC:1113`). So the first boundary has one precedent
and the second has none. `docs/modules/modules-broker.md:52-53` gives Adhikara
the role of an algebra both halves read, and that role has no published
counterpart.

## The authority laws, in superset order

`r ≤ s` when `r ⊇ s`. `1 = ⊤` is the least element and `0 = ∅` the greatest,
which are the non-interfering semiring's two unit axioms (`AUGIFCSEC:936-937`).
A supply `c` meets a requirement `r` when `c ≤ r`. `+` is union, so
`r + s ≤ r` and `r + s ≤ s`: a term needs everything either subterm needs.

| Adhikara invariant, `docs/modules/modules-broker.md:54-55` | law in superset order | what stays dynamic |
|---|---|---|
| monotonic attenuation | `·` only increases: `r ≤ r · s` and `s ≤ r · s`, the form `AUGIFCSEC:943` states | nothing |
| no spontaneous rights | a requirement `r` is met only by a supply `c ≤ r`; `0 · r = 0`; every supply traces to a linear port value the profile hands down (part 4) | the grant event that supplies it |
| revocation transitivity | a derived right is `r · s` with `r ≤ r · s`, so it lies inside its source and a revoke of `r` reaches it | the revoke event and the expiry deadline, both the component broker's |
| translation preserves or reduces rights | a translation `h` between the instances at two layers is monotone, and over the capabilities both name, `r ≤ h(r)` | the wire |

This table restates `.planning/GRADE-ARCHITECTURE.md:72-77`, which is written in
the subset order, and supersedes it, which is FD-65's first repair (§6). The
subset-order table read revocation as a revoked `r` zeroing every product
(`:76`). That reading is withdrawn. FD-65 §2 finds revocation a runtime forwarder
in every source and no static grade system that revokes. No source states any of
the four invariants as a semiring law (FD-65 §7), so the middle column is this
tree's reading.

## Has and does: the row, the value, the root

- **The row is checked as the authority factor.** At an arrow, the effect row's
  join for sequencing is the factor's `+` and its subsumption at application is
  the factor's order (`docs/arcs/enforcement-arc.md:569`). `->` is the empty row
  (`docs/decisions/decision-effect-facets.md:38`), which is `0`. A bare `=>` is
  the top row (`records/author-calls.md:539`), which is `1`.
- **A linear capability value bounds it.** Possession stays the linear port
  values of `docs/decisions/decision-effect-facets.md:32-33`. No surveyed source
  lets an authority grade absorb linear possession (FD-65 §5), and where a system
  holds both, the requirement set plays the effect row's part and the value
  bounds it.
- **The root.** An authority grade is minted only from a linear port value the
  profile hands down, the way `docs/decisions/decision-effect-facets.md:44-46`
  hands `main` its capabilities. Promoting a plain value into an authority grade
  is refused. FD-65 §5 and §6 find the no-ambient-authority property only where
  the root cannot be minted: Granule promotes a closed unit to any set
  (`AUGGRCAPS:9`) and Hack's default is a large ambient set (`AUGHACKAVAIL:120`),
  while Pony's private constructor (`AUGPONYAUTH:21`), a declassification
  capability with no constructor (`AUGIFCSEC:1389`) and Craig et al.'s
  capability-safe `import` (`AUGCEFREE:287`) close it. This repairs
  `.planning/GRADE-ARCHITECTURE.md:228-229`, FD-65's second repair.
- **The default.** A term that mentions no authority needs none: its authority
  grade is fixed at `0`, as Hack's `[]`, Scala's `->` and Effekt's `/ {}` are
  (FD-65 §4 and §6). Authority it is handed as a parameter it carries and does
  not originate (`.planning/GRADE-ARCHITECTURE.md:99`). Holding is a separate fact
  from crossing (`docs/decisions/decision-effect-facets.md:90-95`), so a helper
  that moves a port it never exercises keeps the empty row.

## Binding time and `E57`

Availability is binding time per binder, the two-level fragment. It moves
binding time for two-level code out of point 3's staging layer and into the
product. `E57` (`docs/elements/catalog.md:199`) stays the home of multi-stage
code: quote, splice and a code type, which a factor cannot give
(`.planning/GRADE-ARCHITECTURE.md:210-212`; FD-64 §8). `E57` stays on the
build-deferred ownership-and-trust track (`docs/elements/catalog.md:54-55`).

## What the ruling leaves open

**Information flow's default.** A fixed public default lets a basic helper
launder a secret it is handed (`.planning/GRADE-ARCHITECTURE.md:100`), and no
surveyed source defaults an unmentioned grade to the caller's (FD-65 §4 and §7).
Granule writes the label variable out (`GRANULEINTRO:558`). The working file's
open question 5 carries it (`.planning/GRADE-ARCHITECTURE.md:275-277`).

## What this does not decide

- **Where the authority factor sits on the Pi.** The row seat read as the
  factor, or a sixth grade component beside the row seat
  (`docs/decisions/decision-effect-facets.md:77-86`), is `enforcement/N25`'s and
  `N30`'s design. So is the row's entry representation, which that decision left
  to `E39` (`:159-161`).
- **The other defaults.** The working file proposes either stage for
  availability and inferred or unbounded for time and space
  (`.planning/GRADE-ARCHITECTURE.md:101-102`). Either stage is a polymorphic
  default, which no surveyed source uses, and Hack documents that an unbounded
  polymorphic context cannot be called from a default caller (FD-65 §4,
  `AUGHACKAVAIL:139`).
- **Whether an `(ω, S)` value crosses into emitted code, and at which types.**
  Zig and Rust cross scalars implicitly at a marked parameter; the staging
  designs lift through a serializer per type, absent at function types and at
  resources (FD-64 §1, §2, §5 and §8). The `:118` ruling settles quantity 0 only.
- **Open questions 2, 3 and 4** of `.planning/GRADE-ARCHITECTURE.md:267-274`:
  where rules that read several factors at once live, whether interpretation is
  in the trusted base, and how a broker is added.
- **Extension past six.** Whether a seventh factor enters by certified
  succession (`docs/decisions/decision-reflective-floor.md:9`) is unruled.
  Granule adds a semiring by changing its implementation (FD-65 §3,
  `AUGIFCSEC:675-676`), and no source surveyed gates the step.
- **Information flow's enforcement stage.** It stays at stage 7 to 8
  (`docs/decisions/decision-graded-kernel.md:100`).

## What it unblocks

- `enforcement/N30`, `E38`: the cost grades, designed against six factors
  (`docs/arcs/enforcement-arc.md:574`).
- `enforcement/N25`, `E39`: the effect row, which now has what it is checked as
  (`docs/arcs/enforcement-arc.md:569`; [[arcs/parts/enforcement-N25]]).

## What it amends

Each amendment is dated 2026-10-01 and leaves the earlier text in place.

- [[decisions/decision-graded-kernel]] point 1: the product gains authority and
  availability.
- [[decisions/decision-graded-kernel]] point 3: binding time for two-level code
  moves into the product as availability, and `E57` keeps multi-stage code.
- [[decisions/decision-effect-facets]]: the effect row is checked as the
  authority factor, and the carrier's grade seats are six.
- [[decisions/decision-brokers]]: the emergent broker is the authority factor,
  and an authority grade is minted only from a linear port value.
- `.planning/GRADE-ARCHITECTURE.md:72-77` and `:228-229` are superseded by this
  note's law table and root rule.
