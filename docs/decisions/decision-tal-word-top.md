---
node: decision-tal-word-top
layer: decision
related: [decision-erased-word-level, decision-preserve-check, arcs/enforcement-arc, records/author-calls, records/findings, banks/erasure]
status: draft
updated: 2026-10-03
---

# Decision: the tal checker's word relation is a preorder with `tt-word` on top, and a value leaves the word only at a written cast

Derived 2026-10-03 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`.
It is `draft` until the check run that follows every dissolution has tried to
revive an eliminated option, and the author keeps a veto
([[records/author-calls]], the row this note is cited from).

## 0. The fork

**Which discharge `enforcement/N15` takes for `tal-ty=?`, an intransitive
relation.** `tal-ty=?` (`lib/lowering/tal/check.chiral:68-77`) gives
`tt-word` a `true` arm against every type on either side, so it relates `i64` to
`word` and `word` to `str` and refuses `i64` against `str`. Every type comparison
the checker makes calls it: argument against parameter (`:156`), callee return
against destination (`:164`), returned register against declared return
(`:257`). [[arcs/parts/enforcement-N15]] §5 Q1 raised the call. The
argument-list axis of the same defect (`:90-95`) is Q2 and is outside this note.

**The answer.** Option C. The relation becomes reflexive and transitive with
`tt-word` a top: every one-word type sits below the word, and the word sits
below nothing else. Each comparison reads it in one direction, the produced type
below the expected one. A value moves from `tt-word` to a more specific type only
at an `i-cast` instruction the lowering writes into the artifact, which costs
nothing at run time.

## 1. The options

| # | option | shape |
|---|---|---|
| A | one representation class: every `TalTy` relates to every other | improper split |
| status quo | keep the symmetric, intransitive relation | not at all |
| B | nominal equality, `tt-word` equal to itself alone, a written cast in both directions | proper |
| C | a preorder with `tt-word` on top, a written cast downward only | proper |
| D | C with a run-time test in the cast, the JVM's `checkcast` and WebAssembly's `ref.cast` | proper in form |
| E | specialize every polymorphic def and dispatcher family until no word survives | proper in form |
| F | the checker keeps the symmetric relation and inserts the downward moves itself | proper in form |

F is the option no document wrote down.

## 2. Refused at step 1

**A.** It meets the row by dropping every distinction the checker makes: `G10`,
`G12` and `G15` of Phase 22 stop refusing
(`docs/arcs/parts/enforcement-N15.md:189-198`). That is *"a narrower claim
adopted because the full one is hard"*, which `.planning/protocol/reconcile.md`
§Proper or not at all refuses by name.

## 3. Eliminated

**Status quo, by scope.** "Not at all" is admitted for work out of scope and
never lowers a requirement. [[goals/enforcement]] is open and `N15` serves its
arc's requirement 3, the check agreeing with the compiler
(`docs/arcs/parts/enforcement-N15.md:23-27`).

**F, by the row and by the survey.** F keeps a relation in which the word
relates to every type both ways, which is today's relation and intransitive by
§7's probe. Its published name, gradual typing's consistency relation, has no
pin in the tree (`docs/arcs/parts/enforcement-N15.md` §Needed and unrostered),
and nothing here leans on it. The row asks for a transitive relation and a site the producer
writes (`docs/arcs/parts/enforcement-N15.md:19-22`). FD-17 searched for a
system that discharges a coarse-to-precise flow inside the checker's relation
with no site in the artifact and found none. A checker that writes the casts it
then accepts is also a producer, and
`docs/decisions/decision-split-checker.md:9` keeps the checker a small trusted
core apart from the untrusted producers (`:56`).

**E, by measurement.** Specialization removes the word produced by an
instantiated type variable and leaves the rest. An arrow type lowers to the word
whatever its instantiation (`lib/lowering/compile-front.chiral:71`), and so does
a case with no expected type (`lib/lowering/upper/lower.chiral:304`). The
sites the row names survive E, so E alone leaves the row unmet, and E with a
discharge for the remainder is B, C or D with an optimization added. FD-17 item 2
records Harper and Morrisett classing specialization an optimization, INTENSIONAL:170.

**D, by P2 and by precedent.** A run-time test needs a descriptor on the value.
An `I64` and a `Str` are each one raw word, and erasure drops every annotation
before emission (`docs/banks/erasure.md:86`, shard I), so the descriptor has to
be built. A type argument carried as the descriptor is run-time presence for a
`q=0` binder, which shard A forbids (`docs/banks/erasure.md:78`). A tag boxed
onto the value at the upward move turns a subsumption into a heap allocation on
every polymorphic call. P2 (`PRINCIPLES.md:61-63`) requires *"every effect and
every unit of fuel shows up in the type"*, and P3 (`:87-90`) puts allocation on
the membrane, so an allocation hidden in a type-level move fails both. The
precedent does not transfer: the JVM and WebAssembly test a descriptor every
castable value already carries, WASMGCMVP:472 *"reads the RTT from `$x`"*, and
chirality's values carry none. D's static half is C, so eliminating the test
leaves C.

**B, by P4.** B and C share the relation's transitivity and the `i-cast`. They
differ on one move, a specific value entering a word position. That move cannot
fail. A failed cast from the more precise type to the less precise one is blamed
on the less precise side, BLAME:1194 *"precisely-typed term to a
less-precisely-typed context must be"* BLAME:1195 *"blamed on the
less-precisely-typed context."*, so the claim lives at the later move back down. P4
(`PRINCIPLES.md:125-128`) makes the well-behaved shape the low-ceremony default
and *"the risky shape the one you opt into loudly"*. C does that: the upward move
is free and every written cast is a downward claim. B writes the same cast for
both, about 249 functions' worth of upward casts on the word axis (911 refused
against 662, `docs/arcs/parts/enforcement-N15.md:128`, `:131`, `:135`). The
principle's honest limit names the failure exactly (`PRINCIPLES.md:138-140`): *"the tax lands
on safe code and the opt-out annotation stops being a signal"*. Under B a reader
of the artifact cannot tell a cast that carries a claim from one that carries
none.

## 4. The survivor against the principles

**P1** (`PRINCIPLES.md:25-28`): what happens outside the framework is
ungoverned. Today a word becomes an `I64` with nothing in the artifact naming the
move, so `enforcement/N13`'s value check has no site to convict. Under C every
move that carries a claim is an `i-cast` with its target type written, and the
upward move is a named rule of the checker.

**P2** (`:55-58`, `:61-63`): the cast is zero-width, as System FC's are,
SYSTEMFC:50 *"are erased before running the program, so they are guaranteed to"*
SYSTEMFC:51 *"have no run-time cost."* No spend hides in it.

**P3** (`:83-85`): the relation and the cast are interior to the lowering. C
moves no port and adds no crossing.

**P4** (`:125-128`, honest limit `:134-142`): §3 above. The cliff the limit
names is runtime cost, and C adds none.

**P5** (`:154-157`, `:159-162`): an unchecked downward cast is the unprovable
remainder. [[decisions/decision-preserve-check]] seats static well-typedness at
T0 and value agreement at T1, and `N13`'s T1 rung is the detection for exactly
the casts C writes. The verb is detection and this note names it so. GHC ships
the same unproved cast as a named constructor at a site, GHCTYCOREP:1655 *"It is
vital that `UnivCo` (a coercion that lacks a proper proof)"* tracks what it
depends on.

## 5. Constraints read at their words

- **[[decisions/decision-erased-word-level]]**, settled. Reason 1 (`:44-49`)
  names the two published escapes from an identifying word: GHC's `Any` with no
  equations and Java's `Object` *"a supertype in a directional relation"*. The
  tree took the first where it applies, the kernel's `conv`, which stays an
  equivalence with no `Word`. Its candidate table (`:87-90`) names the second for
  the lowering level, *"a coarse top or word type of the lower language, related
  by subtyping"*, and `E185` resolved that candidate and built it
  (`docs/elements/specs/E185-type-preserving-upper-SPEC.md:100`). C is the
  relation that candidate names. B gives the lowering level the kernel's answer.
  Reason 4 (`:64-68`) describes `tal-ty=?` as the compatibility check; that
  wording owes a revisit, §8.
- **The 2026-09-03 ruling, "The `ck-prog` repair shape"**
  ([[records/author-calls]] §Closed since the hoist). It made two repairs,
  `ck-scrut-dn`'s recovery and the argument-list wildcard (`ddfbc27`). The
  `tt-word` arms of `tal-ty=?` predate it, so the word axis this note settles
  reopens no ruling.
- **The row's own text.** Its title is a disjunction, and §1 asks for a
  transitive relation and a written site wherever an erased word meets a more
  specific position (`docs/arcs/parts/enforcement-N15.md:19-22`). C meets both
  clauses. The design's remark that C stops calling the relation equality
  (`:227-228`) reads the first branch, and the second branch is the one C takes.
- **The kernel's subsumption.** `lib/typing/kernel.chiral` already checks
  cumulativity through a subtype relation
  (`docs/decisions/decision-tool-capability.md:198-199`), so a directional
  relation is a form the tree holds.

## 6. Sources

| system | relation | transfers |
|---|---|---|
| JVM verifier | JVMS4:12830 `isAssignable(X, X).`, JVMS4:12835 transitive through the direct supertype, JVMS4:12844 `isAssignable(int, X)    :- isAssignable(oneWord, X).` | yes. `int` is an unboxed word and the move to `oneWord` is static with no instruction, which is chirality's representation |
| MLton RSSA | MLTONRSSA:24, checking *"based on subtyping"*, FD-16 | yes. A lower IR checked by subtyping over representation types |
| WebAssembly GC | WASMGCMVP:40 *"the common supertype (a.k.a. top) of all internal types"*, its cast checked at run time, FD-16 and FD-17 | the top transfers, the run-time test does not, §3 D |
| System FC | SYSTEMFC:49-51, explicit zero-cost casts justified by type-equality coercions, FD-17 item 5 | at the kernel, where the tree already follows it. Of the lower checkers FD-16 pins that relate a word to other types, Cmm and CompCert use one equivalence class (A) and the three rows above are directional. None uses equality with a cast both ways |
| blame calculus | BLAME:1194-1195, the upward cast is never blamed, FD-17 item 6 | yes. A theorem about casts with no runtime assumption |

`JVMS4` and `MLTONRSSA` are pins FD-14 and FD-16 added; the `isAssignable`
lines are quoted from the same pin. `.planning/RESEARCH-EN15-prior-art.md:412-413`
tabulates the JVM and MLton rows as directional.

## 7. Measured

2026-10-03 at `47ac3a8`, a probe importing `lowering/tal/check`, built by the
committed `bin/chirality-bin` and run at exit 0:

| pair | answer |
|---|---|
| `(tal-ty=? (tt-i64) (tt-word))` | `true` |
| `(tal-ty=? (tt-word) (tt-str))` | `true` |
| `(tal-ty=? (tt-i64) (tt-str))` | `false` |

The census over the compiler's own blob is the design's, 2026-09-30 at
`9a9b047` (`docs/arcs/parts/enforcement-N15.md:125-135`): the live relation
refuses 31 of 1,562 TFns; `tt-word` equal to itself alone refuses 911; `tt-word`
a top with the produced type below the expected refuses 662.

## 8. What it leaves open

Each item is work the survivor queues. None is a reason to build less.

- **The argument-list axis**, `N15` Q2, its own register row. Removing or
  directing the wildcard narrows what the 2026-09-03 ruling accepts, so that
  call reaches the author's ruling and this note does not decide it.
- **`ck-scrut-dn`'s recovery** (`lib/lowering/tal/check.chiral:138-139`, `:261`).
  A case on a `tt-word` scrutinee reads the data name from its first arm, which
  is a downward move with no written cast. The 2026-09-03 ruling made it, the
  design does not name it, and `N15`'s revisit owes its disposition.
- **The run-time truth of a cast** is `enforcement/N13`'s T1 rung.
- **Wording.** `docs/decisions/decision-erased-word-level.md:29-35`, `:64-68`
  and `lib/lowering/tal/ssa.chiral:16-20` describe `tal-ty=?` as the
  compatibility check; under C the downward half lives in the cast rule.
- **`N25`'s effect row.** A new `TalTy` component enters the same preorder,
  stated over the whole of `TalTy`.
