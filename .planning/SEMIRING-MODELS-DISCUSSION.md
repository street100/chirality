# Semiring models: the discussion

Opened 2026-10-01 from the key-stall session, when the compartment boundary
question (`.planning/KEY-STALL-DISCUSSION.md`, A15 and A16) needed ownership
pre-outlined first. Worked through with the author in session.

## The author's direction, verbatim

| # | ruling |
|---|---|
| M1 | *"we need to preoutline how ownership and etc takes effect. I was thinking about changing semiring to have a extendible set of things to interpret, an interpreter, and capability and ownership models to plug directly into it. The goal is that theres an optimal semiring level understanding so you can just have a capability and user model to use normally or modify and use modified that just translates to things inherently before what a program itself even needs to worry about (besides error handling configurations and etc.)"* |
| M2 | Both: new factors and new interpretations. The base `0, 1, w` stays, the grade values go beyond `w`, and they are values the semiring is built to interpret extensibly, so capability and ownership become richer models of what can happen. The author, 2026-10-01: *"both, i think theres documentation but we want to have the base 0,1,w but we also want to have more than just w, and specifically they are values the semiring becomes built to interpret in an extendible way, so we can also build capability and ownership into more advanced models about what can happen that carry direct to in more valuable ways, able to be extended. we need to think about the range of things and sort out the most effective picture"* |
| M3 | Types alone can be cheated, so the crypto supplies verification primitives directly to the types, and breaking the rules is made as hard as possible. The author, 2026-10-01: *"Typing can be cheated by attackers if we dont also give primitives for crypto verification directly to types right? i want to make breaking the rules soooooo fucking hard"* |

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

## The range of grade values, draft

Every family below is known from the graded-type literature and is unpinned here.

| family | values | what it says about a value | `0, 1, w` inside it |
|---|---|---|---|
| exact count | the naturals | used exactly `n` times | `0` and `1` |
| interval | `[lo, hi]` over the naturals with infinity | used at least `lo` and at most `hi` times | `0 = [0,0]`, `1 = [1,1]`, `w = [0,∞]`. Affine is `[0,1]`, relevant is `[1,∞]`, at most `n` is `[0,n]` |
| indexed bound | an interval whose ends are terms | used as many times as a value says, such as a list's length | the constant intervals |
| fractional share | a fraction in `(0, 1]` | `1` writes, a fraction views, fractions sum back to `1` to write again | `1` |
| principal | a set of principals from the user model | whose it is, who may use it | everyone |
| secrecy | a lattice, the reserved information-flow seat | how secret, where it may flow | the bottom |
| scope | a nesting of scopes | the region of the program where the grade holds | the whole program |
| event-indexed | counts per event: per open, per epoch | `1` per open is K3's one operation. No clock appears, which keeps K7's rule that only the stall reads time | |
| cost | time and space, built | what using it spends | |

## The most effective picture, draft

**A value's grade is a product of independent axes, and each axis is an
extensible algebra.**

| axis | starts as | answers |
|---|---|---|
| multiplicity | intervals, with `0, 1, w` as three of their points | how many times |
| share | fractions | read or write, and how a view splits off |
| principal | the user model's principals | whose |
| secrecy | the lattice | where it may flow |
| scope | scopes, and events within a scope | where and while what |
| cost | time and space | what it spends |

**The capability model is rules over these axes for a crossing.** A crossing is
allowed when its capability is held with multiplicity left, enough share, the
right principal, a permitted flow, and inside its scope. **The ownership model**
is the principal axis together with its transfer rules: a linear move hands
ownership over, and a share split hands a view over.

**The extension rule that keeps old code meaning the same.** Each refinement of
an axis comes with a map from the coarser algebra into the finer one that
preserves the operations. `0, 1, w` into intervals is the first such map. A
program typed under the base keeps its type under every refinement, so an
extension is conservative, and the interpreter checks the map at staging the
way it checks the laws.

## Grades with witnesses, from M3

**Where typing alone is cheated.** A type is a claim the compiler proved about
code it compiled, and it is erased before the program runs. Four paths go
around it:

| path | what goes around the type |
|---|---|
| bytes from outside | data read from disk, from another process or another stall was never typechecked |
| a patched binary | X9 edits the compiled program and the checks it compiled in are gone |
| erased indices | a 0-quantity index such as `K36`'s key and context index exists only at compile time |
| a hostile compiler | the type checker itself was tampered with, which the trusting-trust edge names |

**The rule.** Every grade that carries security is enforced twice, once by the
type at compile time and once by a cryptographic witness at run time, and the
two must agree. It is `PRINCIPLES.md` §5's split truth with agreement required,
and `docs/definitions/certificate-discipline.md`'s producer trusted for nothing
with a small checker re-checking.

| axis | its run-time witness |
|---|---|
| multiplicity | a counter sealed in the stall, or a one-use nonce the stall marks spent. `1` per open is a nonce consumed at the open |
| share | a capability token: a tag over the compartment, the share, the principal, the scope and the epoch, under a key the holder never sees. Splitting a share adds a caveat to the token, and a caveat can only narrow it. Chained-tag tokens such as macaroons are the unpinned precedent |
| principal | the token names its principal, and the tag covers that name |
| secrecy | a value's level is bound into its seal's associated data, so a value moved to a lower level fails to open |
| scope and events | the scope and the epoch are in the tag, so a token outside its scope fails to verify |
| erased indices | each index that carries security is bound into the seal's associated data at run time, so the erased type index and the binding check one fact twice |
| the binary | a stall releases nothing to a binary whose measured identity differs from the reproducible build's. This bites at G4 and at G2 for the owner's own stall |

**Where the witness has its strength.** A check run inside a process the
attacker already controls can be patched out with the rest of it. The witness
bites when its verifier sits where the attacker cannot reach: the person's
token, a G4 device, another stall, or a later honest run. So the verifying key
lives with an anchor, and breaking a rule takes breaking the type, breaking the
cryptography, and reaching the anchor, all three.

## Open

- What the ownership algebra's carrier is: principals, or something finer.
- The revisit of `decision-graded-kernel.md` once this settles.

## Joined into the grade thread (2026-10-01)

This file was opened without reading `docs/decisions/decision-grade-factors.md`,
settled the same day from `.planning/GRADE-ARCHITECTURE.md`. Its rulings are
carried there under "A second thread, joined here", and the revisit is
[[records/enforcement-arc]] EN-42, verdict REOPEN. The thread continues in
`.planning/GRADE-ARCHITECTURE.md`.
