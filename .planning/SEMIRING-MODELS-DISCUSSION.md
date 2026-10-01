# Semiring models: the discussion

Opened 2026-10-01 from the key-stall session, when the compartment boundary
question (`.planning/KEY-STALL-DISCUSSION.md`, A15 and A16) needed ownership
pre-outlined first. Worked through with the author in session.

## The author's direction, verbatim

| # | ruling |
|---|---|
| M1 | *"we need to preoutline how ownership and etc takes effect. I was thinking about changing semiring to have a extendible set of things to interpret, an interpreter, and capability and ownership models to plug directly into it. The goal is that theres an optimal semiring level understanding so you can just have a capability and user model to use normally or modify and use modified that just translates to things inherently before what a program itself even needs to worry about (besides error handling configurations and etc.)"* |

## What the tree holds today

| where | what it settles |
|---|---|
| `docs/decisions/decision-graded-kernel.md` | the kernel semiring is parametric over its grade set, and `{0,1,w}` is one instance. The factor width is fixed at usage × time × space × information flow, so adding a factor later is no change to the trusted structure. Totality is a property and staging a modality, both kept out of the semiring |
| `docs/decisions/decision-effect-facets.md` | a capability has two facets. Possession is a linear port value, carried by the usage grade. Exercise is the effect row, the crossings a term performs. Spends are grades |
| `docs/decisions/decision-reflective-floor.md` | the judgment is staged in and frozen at staging completion, changed only by certified succession |
| `docs/arcs/crypto-primitives-arc.md` requirement 6 | nothing in the crypto layer names a user, which keeps the layer above it stratified |

**Two consequences for M1.** Capability already spans two algebras: the usage
grade for possession and the effect row for exercise. So "plug into the
semiring" means plugging into both. And M1's extensible set reopens the fixed
factor width that `decision-graded-kernel.md` settled, which is the author's to
reopen and is reopened here on purpose.

## Draft outline, for review

| layer | what it is | what it never does |
|---|---|---|
| D0 the kernel judgment | parametric over an algebra signature: a semiring for grades, an effect algebra for rows | reads what any grade means |
| D1 the algebras | each one a named module: its carrier, its operations, its order, its laws. Usage, time, space and information flow are the built-in ones. Ownership, the user model and the compartment view grade would be new ones | |
| D2 the interpreter | at staging, checks each algebra's laws, exhaustively over a finite carrier and by proof otherwise, then composes the algebras into the product the kernel runs on. An algebra that fails its laws does not stage | runs after staging completes (the reflective floor) |
| D3 the models | a capability model and a user model, each a named profile over D1's algebras. The default is used as is. A modified model is a new profile and passes the same law check | changes anything at run time |
| D4 the program | carries the grades its types imply, with no ownership code of its own | configures anything except its error handling |

**Why it stays sound.** A product of semirings is a semiring. The kernel uses
only the signature's operations, so any algebra that satisfies the laws can
join without touching the judgment. The trusted structure becomes the
signature and the law checker, where today it is the fixed factor list. The
global principle that modularity is conformance applies: every model is named
and checked, and arbitrary configuration has no seat.

## How ownership would take effect for compartments, under the outline

| piece | where it sits |
|---|---|
| holding a compartment | a linear value, possession, in the usage grade |
| whose it is | a grade in the ownership algebra, from the user model |
| a view | a crossing in the effect row, allowed when the possession grade permits it |
| handing ownership over | a linear move |
| sharing a view without write | attenuation, an operation the capability model's algebra defines |
| the compartment boundary | where the ownership grade is assigned, which answers the boundary question by construction |

## Open

- Whether the extension point is new factors, new interpretations of the fixed factors, or both.
- What the ownership algebra's carrier is: principals, or something finer.
- The revisit of `decision-graded-kernel.md` once this settles.
