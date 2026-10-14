---
node: decision-instrument-word-width
layer: decision
related: [records/author-calls, arcs/crypto-primitives-arc, arcs/parts/crypto-primitives-K24, arcs/parts/crypto-primitives-K66, decisions/decision-pin-digest, decisions/decision-numeric-width-pluggable, decisions/decision-self-verification, records/lenses/unspoken, index]
status: settled
updated: 2026-10-14
---

# Decision: a test instrument's fixed-width words are `Bits n` at their width, so the pin hash runs on `Bits 32`

Dissolves `records/author-calls.md:734` by the reconcile stage
(`.planning/protocol/reconcile.md`), on 2026-10-14. The check run that follows
every dissolution ran 2026-10-14 and held; its corrections are applied. The author keeps a veto in the next batch. The author asked for this
call, 2026-10-14: *"Research im not sure. No shortcuts"*. So the sources were
pinned before the options were weighed.

## The fork

`lib/evidence/` will hold a SHA-256 that checks every pin a native judge reads
([[decisions/decision-pin-digest]], option (a)). SHA-256 computes on 32-bit
words. The `Bits n` family ruled at `records/author-calls.md:626` types a
fixed-width bit pattern by its width. The question is whether the instrument's
words are that type, or `I64` values masked to 32 bits as
`lib/crypto/chacha.chiral:22-29` writes them.

| # | option | shape |
|---|---|---|
| a | registered. The family stops at `lib/crypto`, and a test instrument may use masked `I64` | enters as final, on K24's claim (below) |
| b | registered. The family reaches every module that does bit arithmetic, test instruments included | proper |
| c | unlisted. Instruments move onto the family on a fixed date, or once it is built | interim |
| d | unlisted. Per width: the family wherever its width is built, masked `I64` at an unbuilt width | interim at the unbuilt width |
| e | unlisted. The instrument typed by the family, its arithmetic also checked against a masked-`I64` copy | proper in form |
| f | unlisted. By contact: the family where an instrument's values share a type with a crypto step, as `:674`'s inverses do, and masked `I64` where they share none, as the hash's do | enters as final |
| g | unlisted. The hash on `Bits 64` masked to 32, so width 32 need not be built | enters as final |
| h | unlisted. No native hash | not at all |
| i | unlisted. An opaque 32-bit word type in `lib/evidence/` over `I64` | interim, or a second width carrier |

**The answer.** Option (b), read at this call's subject. A test instrument in
`lib/evidence/` that computes on fixed-width bit patterns types them as
`Bits n` at their width, as `lib/crypto` does. K24's SHA-256 runs on `Bits 32`.
Whether the family reaches modules outside `lib/crypto` and `lib/evidence/` is
outside this call and stays open (below).

## Refused at step 1

- **(c)** schedules the proper type for later behind a masked form, which
  §Proper or not at all refuses by name. [[decisions/decision-pin-digest]] said
  so of this hash before the call was opened: an `I64` SHA-256 moved onto
  `Bits 32` once the family lands *"is the interim §Proper or not at all
  refuses"* (`docs/decisions/decision-pin-digest.md:244-246`).
- **(d)** is (c) at each unbuilt width. At a width the family has not built, it
  is either the same interim or a claim that masked `I64` is final there, which
  is (a) at that width and is tested as (a).
- **(i)** is a width carrier beside the ruled family. Replaced when width 32
  lands, it is (c). Final, it contradicts `:626`'s one family and K66 decision 2
  (`docs/arcs/parts/crypto-primitives-K66.md:235`), and its operations are
  masked `I64`.

## Is (a) a stand-in

(a) enters the list only because K24's design says the masked form is final
and owes no move (`docs/arcs/parts/crypto-primitives-K24.md:300-304`,
`:322-323`), which `docs/decisions/decision-pin-digest.md:246-248` demands of
it. The design gives three grounds (`:306-320`).

1. **The family's four expansions have nothing to carry.** Read one by one, this
   holds. The bytes are public, so the secrecy label has no subject today; the
   lane shapes are Keccak's; byte order is one load and one store, checked by
   229 known answers; the constants are derived, so no hex is spelled. It is
   silent on the ruling the expansions extend. `:626` puts width in the type,
   *"a width mismatch is a type error"*. The hash's words are 32-bit patterns,
   which is the case the family exists for: K66 states its problem as a word
   whose width *"is a fact about the code and never about its type"*
   (`docs/arcs/parts/crypto-primitives-K66.md:4`). No ground in the design says
   why the width should stay a fact about the code here.
2. **The hash is outside the stack.** That places the module in `lib/evidence/`
   and keeps it from importing crypto (`docs/decisions/decision-pin-digest.md:203-209`,
   `:228`). It says nothing about the word type, and `records/author-calls.md:674`,
   ruled today, types a `lib/evidence/` instrument over the family's `Bits 64`, whose values
   are the Keccak lanes of the steps they undo. So the directory admits the
   family, and the hash's own case is decided below, on its own grounds.
3. **Waiting holds every native port that reads a pin.** That is an open
   precondition of the proper answer, which `.planning/protocol/reconcile.md`
   §Proper or not at all calls queued work and *"never a reason to recommend
   less"*.

So the one ground that bears on the width is the schedule. On that ground (a)
is *"a narrower claim adopted because the full one is hard"*
(`.planning/protocol/reconcile.md:122`), which §Proper refuses whether or not a
later move is owed. It is tested below as
the design states it, and it falls there too.

## Eliminations

| option | removed by |
|---|---|
| a | `records/author-calls.md:674`: the family already reaches a test instrument in `lib/evidence/` by ruling, so *"stops at `lib/crypto`"* is false as written. In its narrowest form it is (f); `docs/decisions/decision-numeric-width-pluggable.md:10-11` as well: the masked form is right only while `I64` holds a 33-bit sum, which builds code that silently re-hardcodes 64-bit. |
| f | P5's floor clause and P4 (below). Its line is the one `:674` drew for the inverses, and `:674`'s reason there is pairing an inverse with its step. Applied the other way, it leaves every word outside that pairing untyped as to width, with no reason given beyond the schedule; `docs/decisions/decision-numeric-width-pluggable.md:10-11` as well: the masked form is right only while `I64` holds a 33-bit sum, which builds code that silently re-hardcodes 64-bit. |
| g | `:626` and `:668`: the word would be typed at a width it does not have, the family's rotate is at 64 so a 32-bit rotate stays the two-shift form, and an eight-digit FIPS constant is `Bits 32` by `:626`, so a 32-bit mismatch stays untyped, and masking is still held at each site by hand. K66 decision 2 admits a width *"with the consumer row that moves onto it"* (`docs/arcs/parts/crypto-primitives-K66.md:235`), so width 32's cost is owed with its consumer and is no reason to type a word wrongly |
| e | P5's T1 catch, `PRINCIPLES.md:172`: *"One writer updating all N gets agreement that is all wrong."* The `I64` copy would come from the same writer as the typed one. The independent writers already exist: NIST's known answers and GNU `sha256sum`'s digests in each `.meta` (`docs/arcs/parts/crypto-primitives-K24.md:220`, `:255`). The copy differs only in word semantics, so the one fault it could catch, the family's lowering, is already caught by the known answers. The copy adds no integrity and keeps the masked form in the tree |
| h | [[decisions/decision-pin-digest]], `settled`: a native judge checks a pin with a SHA-256 in chirality |

## The principles, option by option

The survivors of step 1 against the error are (a), its narrow form (f), and
(b). Each predicate is tested where it can tell them apart.

- **P1, `PRINCIPLES.md:25-26`.** *"You can only mediate what the framework can
  express."* Under (a) and (f) a 32-bit word is an `I64` held to 32 bits by a
  `band` with `M32` at each site, and a missed mask is a width fault the type
  cannot see. Measured 2026-10-14 in the form the hash would copy:
  `lib/crypto/chacha.chiral` masks at `:24`, `:29`, `:59` and `:121`, and
  `lib/crypto/poly1305.chiral` names `M32` ten times. Under (b) the width is in
  the type and the fault cannot be written. P1 makes the width expressible
  under every option and does not say a module must use it; the interior is
  P3's (`:84-86`), so P1 does not separate them, and the mask count is read
  under P4 and P5.
- **P2, `PRINCIPLES.md:55-58`.** The predicate is effect typing with no exempt
  category. `sha256 (-> Bytes Bytes)` has the same type and the same empty
  effect row under every option (`docs/arcs/parts/crypto-primitives-K24.md:243`).
  P2 does not separate them.
- **P3, `PRINCIPLES.md:78-86`.** Govern the ports, the interior is free. The
  hash's only port is the pin read, the same under every option, and its words
  are interior. P3 does not separate them. It also does not exempt an interior
  from typing: the interior is free of mediation, and the type checker still
  reads it.
- **P4, `PRINCIPLES.md:126-127`.** *"Enforce it by making the well-behaved shape
  (typed, bounded, terminating) the easy, default, low-ceremony thing"*, *"and
  the risky shape the one you opt into loudly"* (`:128`). (a) and (f) admit the
  masked form with no marker. Under
  (a) and (f) the untyped word is the default in a directory, and the typed one
  is opted into. Once the family is built, (b) is also the lower ceremony
  form, since each mask disappears. P4 separates the options.
- **P5, `PRINCIPLES.md:154-155` and `:191-197`.** *"A single source of truth is
  right when the thing is provable (P2, the type is the proof)"*. A word's width
  is provable by type, so (b) holds it at T0. (a) and (f) hold it only by the
  known answers, which is detection. The rung clause would admit a lower rung
  on purpose, *"floor the rest on purpose"*, but only where *"finite resources
  force a lower rung"*, and then *"the shortfall is a visible fact in the type,
  not a silent hole"* (`:193-195`). The resource here is the schedule, which
  §Proper refuses as a reason, and a masked `I64` shows nothing in the type.
  Even a deliberate floor would need a type that names it. The rung clause also
  says *"Spend the strong rungs where they are load-bearing"* (`:197`); the
  verdict does not separate the options, since a mask fault, like a family
  fault, can only redden a pin, and the strong rung costs nothing once width 32
  is built, so flooring saves only the schedule. P5 removes (a) and (f).
- **The honest limits.** P4's, that the gradient holds only as far as the
  checker accepts safe code without ceremony (`:138-142`): the family's
  operations are typed at the operands' width with no annotation beyond the
  type, so the limit does not bite. P5's verb honesty (`:159-162`): (b)
  prevents a width fault; the known answers still detect a wrong algorithm,
  under every option.

## The standing constraints

- `records/author-calls.md:626`, ruled: spelled width on the family; width, byte
  order and the secrecy label carried by it. Its expansion 1 builds the widths,
  *"the ones the canonical profile needs"*, so that adding one is straightforward.
  (b) adds width 32 by that route.
- `records/author-calls.md:668`, ruled: the family owns the rotate, at its
  width. The hash's rotate is a primitive at 32 under (b); under (a) and (f) it
  is the two-shift form, the shape `docs/translations/keccak-p.md` §3 lists as
  a bug class. The ruling's subject is Keccak's rotate, so it is cited here for
  where the rotate lives and stops short of the hash.
- `records/author-calls.md:674`, ruled today: the inverses in `lib/evidence/`
  are typed over the same `Bits 64` lane type and secrecy label as the steps
  they undo. That removes (a) as written. (b) is consistent with it.
- [[decisions/decision-pin-digest]], `settled`: the hash is a test instrument
  in `lib/evidence/` importing no crypto module (`:228`). (b) keeps that. The
  family is the kernel's type and its operations are no `lib/crypto` module
  (`docs/arcs/parts/crypto-primitives-K66.md:4`). The note's `:244-248` admits
  `I64` only if final, which the section above tests.
- [[decisions/decision-numeric-width-pluggable]], direction set 2026-08-10:
  *"nothing is built that silently re-hardcodes 64-bit"* (`:13`), and `I64` is
  *"the default profile"* (`:19`). `(band (+ a b) M32)` is right only because
  `I64` holds the 33-bit sum, so the masked form depends on `I64` being 64
  bits. `Bits 32` does not.
- UNS-55, the author's direction (`records/lenses/unspoken.md:763`): a secret
  is producible only where it is declared able to be. The hash reads public
  bytes, so the secrecy label has no subject at the instrument today, and it
  does not decide this call. Under (b) the instrument's words carry the public
  label when the grade seat lands (`docs/arcs/crypto-primitives-arc.md:1186-1187`),
  which is what HACL* writes for a public word (below). The width decides.

## The goals

- [[goals/enforcement]] condition 5, `docs/goals/enforcement.md:61`:
  *"Chirality's own tooling is chirality's."* Every option keeps the hash
  native. The condition is what refuses libjade's precedent (below).
- [[goals/enforcement]] condition 4, `docs/goals/enforcement.md:52`: *"A
  passing gate means the property holds."* Under every option the hash's
  verdict rests on NIST's answers and GNU's digests. Under (b) the hash's gate
  also runs the family's width-32 lowering against those answers.
- [[decisions/decision-self-verification]], `draft`: its Knight and Leveson
  reading (`:185-187`) puts coincident failure in shared writing. The shared
  word type creates no common mode with the anchor, whose writers are outside
  chirality. A family fault makes the hash disagree with the carried digest,
  which reddens a pin. It cannot green one. The same holds of a missed mask
  under (a), so verdict integrity does not separate the options; the width is
  decided by prevention at writing (P4, P5).
- [[goals/self-hosting]]: its five conditions concern the compiler's
  fixpoint and its rows. The hash is no compiler element. Not touched.

## The inspiration test

The question: how do typed or verified crypto toolchains type their reference
layer, and is a reference that shares the code's word type a weakness.

- **HACL\*.** The specification is the reference the code is proved against,
  and it is typed with the same machine words. HACLSTAR:367 "integers ( uint32 , uint64 ,. . . ) and immutable finite-length sequences".
  SHA-2's specification fixes the width per algorithm,
  HACLSPECSHA2:20 "| SHA2_224 | SHA2_256 -> 32",
  and its words are labelled machine integers,
  HACLHASHDEFS:185 "-> uint_t (word_t a) SEC".
  The library has a public word of the same family,
  HACLINTTYPES:228 "type pub_uint32 = uint_t U32 PUB",
  beside the secret one,
  HACLINTTYPES:185 "type uint32 = uint_t U32 SEC".
  It answers the shared-bug question at the specification, by running it
  against published vectors:
  HACLSTAR:489 "have been run against multiple test vectors taken from the".
  What it bakes in: a word type with width and a secrecy index throughout. Chirality's
  family is that type, so the answer transfers. The paper admits unbounded
  integers in a spec, HACLSTAR:364 "infinite precision integers ( int ) and natural numbers ( nat ) without",
  HACLSTAR:365 "worrying about how they would be implemented on 32-bit or 64-bit",
  and its own example types a field element over `int` (HACLSTAR:405, :409), so
  the word type at SHA-2 is a choice, by the algorithm's mathematics.
- **Cryptol.** Cryptol has unbounded integers, HXCRYPTOL:31 "len : {n, a} (fin n) => [n]a -> Integer",
  and still a literal's type is its width, HXCRYPTOL:337 "bit sequences of a fixed length (i.e., they have type ``[n]`` for",
  and the SHA-2 specification is written over a width parameter,
  CRYPTOLSHA2:34 "type w : #", constrained to the two widths,
  CRYPTOLSHA2:35 "type constraint (w % 32 == 0, 32 <= w, 64 >= w)",
  with its rotate typed at that width,
  CRYPTOLSHA2:111 "ROTR : {n} (n < w) => [w] -> [w]".
  The reference is the word-typed object. It transfers.
- **Jasmin.** The language types by size alone, JASMINCCS:1320 "terpretation: types only distinguish between sizes, whereas signed".
  libjade's hash harness is C adapted from SUPERCOP,
  JADEHASHCK:2 "Adapted from SUPERCOP."
  The oracle sits outside the language. That bakes in a host language for the
  tooling, which [[goals/enforcement]] condition 5 refuses here, so it does not
  transfer.

**The shared-type question.** Neither typed toolchain gives its reference a
second word semantics. HACL\* checks the shared semantics once, at the
specification, against vectors written elsewhere. Here those vectors are
NIST's known answers and GNU's digests. A shared word type is a strength
where the anchor's writers are independent (`PRINCIPLES.md:172`). The hash's
gate then checks the family as well as the hash.

## Measured

2026-10-14. K66's gate reads no pin: `grep -n 'pin-open\|planning/sources'
docs/arcs/parts/crypto-primitives-K66.md` matches only prose. So (b) opens no
cycle: K66 at width 32, then K24, then E205 step 1N. The masked sites are
counted under P1 above. K24's 0.23 s and 31,744 KB
(`docs/arcs/parts/crypto-primitives-K24.md:219`) were measured on `I64` and are
owed again on `Bits 32`.

## What this does not decide

- **Modules outside `lib/crypto` and `lib/evidence/`.** (b) as registered says
  *"every module that does bit arithmetic"*. The call's subject is test
  instruments. The prelude's `unpack-u32` and the 32-bit constant in
  `lib/lowering/compile-emit.chiral` stay open.
- **ChaCha20 and Poly1305.** Both run on masked `I64` in `lib/crypto`, and
  `docs/arcs/parts/crypto-primitives-K57.md:192` keeps the words out of its
  delta, written before the family had a row. K66 decision 2 names ChaCha20 as
  a width-32 consumer once a row moves it. That move is owed by a `revisit` of
  `K57` and `K56` against K66, and this note leaves it to them.
- **The secrecy label's default at an instrument.** It waits on the grade seat.
- **K24's size and cost on `Bits 32`.** Owed to K24's revisit.

## What it unblocks

- **K24.** A `revisit` moves Q13 to `Bits 32`, adds `crypto-primitives/K66` and
  width 32 to the ledger dependency, retypes `sha256-k`, `sha256-h0` and the
  FIPS 180-4 word parser, and re-measures size and cost. The re-audit then
  runs (`docs/arcs/parts/crypto-primitives-K24.md:556-559`).
- **E205 step 1N.** It waits on K24, and K24 now waits on K66 at width 32 and
  on the family's lowering below 64, which K66 lists as needed and unrostered
  (`docs/arcs/parts/crypto-primitives-K66.md:304`), now rostered as
  `crypto-primitives/K71` with masking below 64 in its scope. Keccak's own steps
  2 to 5 wait through 1N on a width Keccak does not use; that is a precondition,
  which §Proper calls queued work. E205 steps 2 to 5 wait on
  width 32 through step 1N, as K66's audit recorded
  (`docs/arcs/parts/crypto-primitives-K66.md:441-442`).
- **K66.** Its packet holds under this answer (`:378-385`). Width 32 enters
  with K24's revisit, under decision 2.

## The check

Owed: the adversarial check run that follows every dissolution, given this note
and the register row.
