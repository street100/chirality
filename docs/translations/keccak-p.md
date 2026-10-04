---
node: translation-keccak-p
layer: reference
related: [translations/README, arcs/crypto-primitives-arc, definitions/working-discipline, index]
status: current
updated: 2026-10-03
---

# Translation: keccak-p

> One published object rendered into this tree's forms. The mathematics is
> external and stays external. Every quote below carries a pinned citation in
> the form `ID:LINE "span"`, resolvable by `tools/xlat/xlat.sh check`.

The object is Keccak-p[1600, nr]. Keccak-f[1600] is its instance at `nr = 24`
and Keccak-p[1600, 12] is its 12-round member. The tree carries one width,
1600 (`records/author-calls.md:78`), and no smaller member exists as a module or
as a test instance (`records/author-calls.md:661`). Ascon-p is no second
permutation (`records/author-calls.md:667`). The roster row is
`crypto-primitives/K1`, and its design at `docs/arcs/parts/crypto-primitives-K1.md`
fixes this shape.

## 1. Source

| slot | source | origin, lines | state |
|---|---|---|---|
| construction | `FIPS202` | transcribed, 1,871 | run |
| steps | `KECCAKSUM` | raw, 481 | run |
| margin | `KECCAKCRYPT` | raw, 961 | run |
| vectors | `KECCAKIV1600` | raw, 1,667 | run |
| properties | `KECCAKREF` | transcribed, 2,594 | run |
| limits | `KECCAKMARGIN` | raw, 242 | run |
| known-gaps | `KECCAKCRYPT` | raw, 961 | run |

No slot is UNRUN. The last three rows were added to the object's gather
manifest, because the gather floor names `properties`, `limits` and
`known-gaps` and the manifest named none of them.
Each points at a pin the tree already held: `KECCAKREF` was read by
`records/findings.md` FD-58, and `KECCAKMARGIN` and `KECCAKCRYPT` by FD-54.
The `limits` slot holds no usage bound, because a bare permutation has none.
The bound the sponge carries belongs to a mode: its claim bounds an attack's
success at a workload of `N` calls to the permutation, which KECCAKREF:257 "shall be smaller than or equal to that for a random" oracle.
The slot holds the designers' margin claim in its place.
Three more pins are quoted beside the slots: `RFC9861` (raw), `KECCAKIMPL`
(transcribed) and `KECCAKTRAILS` (transcribed). `KECCAKIV200`, `KECCAKIV400`
and `KECCAKIV800` sit in the manifest's note and serve no width this tree
builds, so nothing here reads them.

⚑ **Four of the pins are transcriptions, and two of them carry the object's
definition.** A span absent from a transcription may still be in the source.
`FIPS202` holds one line per PDF page and drops every Greek letter, and the
minus signs in the lines quoted here. Its round function reads FIPS202:25 "Rnd(A, ir) = (((((A)))), ir)." with all five step names gone, and its round loop reads FIPS202:26 "2. For ir from 12 + 2l nr to 12 + 2l 1, let A = Rnd(A, ir)." with both subtractions gone.
`KECCAKREF` renders θ, ρ, π, χ and ι as `q`, `r`, `p`, `c` and `i`. Where
`FIPS202` lost a symbol, this artifact leans on `KECCAKREF:166` for the
composition and on the raw pseudocode of `KECCAKSUM` and `RFC9861`.
`KECCAKSUM` disowns the role of a definition, KECCAKSUM:160 "In no way should this introductory text be considered as a formal and reference description",
so §2 quotes none of it, and §3 reads it as the conventional shape.

**Binding obligations: none in the six pins behind the seven slots.** `xlat
obligations` reads 0 binding and 0 weaker lines in each of `FIPS202`, `KECCAKSUM`, `KECCAKCRYPT`,
`KECCAKIV1600`, `KECCAKREF` and `KECCAKMARGIN`. The scan matches upper-case
RFC 2119 keywords. Reading the six by hand finds lower-case duties in two.
`FIPS202`'s announcement holds four, two at FIPS202:5 and two at FIPS202:6,
and the pin's tail repeats the same four at FIPS202:1681, :1686, :1737 and
:1743. §9's first two rows carry all four. `KECCAKREF` holds two that bind the sponge, the root state
that KECCAKREF:223 "shall never be considered as an input." and the claim at
KECCAKREF:257, and §3 defers them with `RFC9861`'s. Every other lower-case
`must`, `shall` or `should` in the six describes, defines notation, or
addresses the reader. `RFC9861` carries 7 binding lines and §3 disposes them.

## 2. Object

**Signature.** The permutation takes FIPS202:26 "Input: string S of length b; number of rounds nr." and returns FIPS202:26 "Output: string S of length b."
It is the generalization FIPS202:14 "by converting the number of rounds nr to an input parameter", with domain FIPS202:15 "the permutation is defined for any b in {25, 50, 100, 200, 400, 800, 1600} and any positive integer nr".
The family's widths are KECCAKREF:150 "where b = 25 ×2ℓ and ℓ", and at this tree's width the quantities are the last column of FIPS202:15 "b 25 50 100 200 400 800 1600 w 1 2 4 8 16 32 64 l 0 1 2 3 4 5 6": `b = 1600`, `w = 64`, `l = 6`.
The object KECCAKREF:151 "is a permutation overZb" of the `b`-bit strings.

**The two members in use.** The full count is KECCAKREF:214 "nr = 12 + 2ℓ.", 24 at `l = 6`, and FIPS202:26 "KECCAK-f [b] = KECCAK-p[b, 12 + 2l]".
At this width, FIPS202:26 "Consequently, the KECCAK-p[1600, 24] permutation, which underlies the six SHA-3 functions, is equivalent to KECCAK-f [1600]."
A smaller count runs the last rounds of the full one: the rounds of Keccak-p FIPS202:26 "match the last rounds of KECCAK-f [b], or vice versa".
The 12-round member is RFC9861:281 "the permutation used in SHAKE and SHA-3 functions reduced to its last" twelve rounds.
`nr` takes the two values `records/author-calls.md:639` puts in use: 12 for the
keyed duplex, 24 for the unkeyed commitment and key derivation.

**The state.** String bit and state bit are related by FIPS202:17 "A[x, y, z] = S [w(5y + x) + z]", the same map as KECCAKREF:160 "s[w(5y + x) +z] =a[x][y][z]."
The way back concatenates lanes into planes, FIPS202:18 "Then S = Plane (0) || Plane (1) || Plane (2) || Plane (3) || Plane (4)."
A byte becomes bits least significant first, FIPS202:35 "3. For each pair of integers (i, j) such that 0 i < m and 0 j < 8, let T [8i + j] = bij." over the digits of FIPS202:35 "b. Let bi0 bi1 bi2 bi3 bi4 bi5 bi6 bi7 be the unique sequence of bits such that".

**The round.** A round is KECCAKREF:166 "R = i ◦c ◦p ◦r ◦q, with", applied right to left: θ, ρ, π, χ, then ι.
The five step mappings, each its own primitive with its published definition
(`records/author-calls.md:621`):

| step | definition | effect, in the standard's words |
|---|---|---|
| θ | KECCAKREF:167 "q : a[x][y][z] ←a[x][y][z] +" the parities of two columns | FIPS202:21 "The effect of is to XOR each bit in the state with the parities of two columns in the array." |
| ρ | KECCAKREF:176 "r : a[x][y][z] ←a[x][y][z −(t + 1)(t + 2)/2]," | FIPS202:22 "The effect of is to rotate the bits of each lane by a length, called the offset" |
| π | KECCAKREF:189 "p : a[x][y] ←a[x′][y′], with" its matrix, in FIPS202's form FIPS202:23 "[x, y, z]= A[(x + 3y) mod 5, x, z]" | FIPS202:23 "The effect of is to rearrange the positions of the lanes" |
| χ | KECCAKREF:200 "c : a[x] ←a[x] + (a[x + 1] +1)a[x + 2]," | FIPS202:24 "The effect of is to XOR each bit with a non-linear function of two other bits in its row" |
| ι | KECCAKREF:201 "i : a ←a + RC[ir]." | FIPS202:25 "The effect of is to modify some of the bits of Lane (0, 0) in a manner that depends on the round index ir." |

The rounds differ in their constant alone, KECCAKREF:203 "the value of the round constantsRC[ir], these rounds are identical."
The constant is KECCAKREF:205 "RC[ir][0][0][2j −1] =rc[j + 7ir] for all0 ≤j ≤ℓ," with `rc` the LFSR of KECCAKREF:210 "xt mod x8 + x6 + x5 + x4 + 1".
A rotation moves bits toward higher `z`, KECCAKREF:347 "denote byROT(a, d) a translation ofa over d bits where bit in positionz is mapped to position" `z + d mod w`.

**The property enumeration.** `KECCAKREF` chapter 2 is the designers' list of
the permutation's properties. §§2.1 to 2.3 state the structural ones. Every
property those sections state of the permutation and its steps is below, 41
rows counted from the pinned body, where a row may carry several sentences of
one paragraph. Left out are §2.1's facts about the state space under
translation, KECCAKREF:311 to :323, which describe states rather than the
object, and the recipes behind rows 27 to 30, KECCAKREF:387 to :422 and :429
to :447, which are algorithms for computing them.

| # | property | step | pin |
|---|---|---|---|
| 1 | a permutation of the `b`-bit strings | whole | KECCAKREF:151 |
| 2 | every step but ι is invariant under translation along `z` | round | KECCAKREF:329 "With the exception ofi, all step mappings of theKђѐѐюј- f round function are translation-" |
| 3 | lane operations are Boolean and rotations alone | round | KECCAKREF:346 "on the lanes are limited to bitwise Boolean operations and rotations." |
| 4 | χ is the only nonlinear step | χ | KECCAKREF:365 "c is the only nonlinear mapping inKђѐѐюј- f ." |
| 5 | χ is invariant in all directions and of degree two | χ | KECCAKREF:367 "is translation-invariant in all directions and has algebraic degree two" |
| 6 | χ is invertible and its inverse is of another degree | χ | KECCAKREF:371 "c is invertible but its inverse is of a diﬀerent nature thanc itself." |
| 7 | χ costs one XOR, one AND and one NOT per bit | χ | KECCAKREF:377 "AND and one NOT operation per state bit." |
| 8 | θ is linear and aimed at diffusion | θ | KECCAKREF:463 "The q mapping is linear and aimed at diﬀusion" |
| 9 | θ has a published inverse | θ | KECCAKREF:507 "The inverse ofq corresponds with the multiplication by the polynomial that is the inverse" |
| 10 | θ is the identity on the column parity kernel | θ | KECCAKREF:805 "parity, q is the identity. We call this set of states thecolumn parity kernel" |
| 11 | π transposes lanes and fixes the origin | π | KECCAKREF:615 "a 2 by 2 matrix with elements inGF(5). It follows that the lane in the origin" |
| 12 | π's inverse is the inverse matrix | π | KECCAKREF:617 "The inverse ofp is deﬁned byM−1." |
| 13 | π puts 24 lanes in one cycle and the origin alone | π | KECCAKREF:685 "the lanes in a cycle of length 24 on the one hand and the origin on the other." |
| 14 | ρ's inverse turns the same offsets the other way | ρ | KECCAKREF:676 "are the same but the direction is reversed." |
| 15 | ρ's offsets are triangular numbers modulo the lane | ρ | KECCAKREF:677 "The 25 translation constants are the values deﬁned byi(i + 1)/2 modulo the lane length." |
| 16 | at a 64-bit lane the 25 offsets are distinct | ρ | KECCAKREF:680 "that for lane lengths 64 and 32, all translation constants are diﬀerent." |
| 17 | ι's constant has `l + 1` active bits | ι | KECCAKREF:700 "in which the round constant can diﬀer from 0, isℓ + 1." |
| 18 | ι's bits come from a maximum-length LFSR, in one lane | ι | KECCAKREF:703 "output of a maximum-length LFSR. The constants are only added in a single lane of the state." |
| 19 | θ comes first for the sponge, and the other order is arbitrary | round | KECCAKREF:709 "The reason why the round function starts withq is due to the usage ofKђѐѐюј- f in the sponge" |
| 20 | θ is invariant under translation in all directions | θ | KECCAKREF:463 "The q mapping is linear and aimed at diﬀusion and is translation-invariant in all direc-" |
| 21 | θ's branch number is as low as 4, with high diffusion on average | θ | KECCAKREF:467 "has a branch number as low as 4" |
| 22 | θ costs two XORs per bit | θ | KECCAKREF:469 "low gate count: two XORs" |
| 23 | through θ and χ, each input bit of a round reaches 31 output bits | round | KECCAKREF:470 "each bit at the input of a round potentially aﬀects 31" |
| 24 | θ's inverse is dense, about half its coefficients set | θ | KECCAKREF:539 "the Hamming weight of the polynomial ofq−1 is of the orderb/2." |
| 25 | a mask crosses θ by θ's transpose | θ | KECCAKREF:552 "As q is linear, we havev = qT(u)" |
| 26 | χ is `5w` S-boxes applied in parallel to 5-bit rows | χ | KECCAKREF:366 "It can be seen as the parallel application of5w S-boxes operating on5-" |
| 27 | a differential over χ holds zero or a power of two of the inputs, its output differences an affine space | χ | KECCAKREF:383 "over c is either zero or a power of two." |
| 28 | of the 31 nonzero row differences, 5 have weight 2, 15 weight 3 and 11 weight 4 | χ | KECCAKREF:407 "Among the 31 non-zero diﬀerences, 5 have weight 2, 15 weight 3" |
| 29 | a correlation over χ has magnitude zero or `2^(-wc(u)/2)` | χ | KECCAKREF:428 "the magnitude of a correlation overc is either zero or equal to2−wc(u)/2." |
| 30 | of the 31 nonzero row masks, 10 have weight 2 and 21 weight 4 | χ | KECCAKREF:446 "Of the 31 non-zero mask, 10 have weight 2 and 21 have weight" |
| 31 | π transposes lanes for long-term diffusion, and without it low-weight periodic trails exist | π | KECCAKREF:608 "The mapping p is a transposition of the lanes that provides dispersion aimed at long-" and KECCAKREF:609 "would exhibit periodic trails of low weight." |
| 32 | π's matrix permutes a slice's six axes in one cycle | π | KECCAKREF:635 "single cycle of length 6" |
| 33 | π and ρ are bit transpositions, each one's transpose its inverse | π, ρ | KECCAKREF:638 "Moreover, we havepT = p−1" and KECCAKREF:690 "Moreover, we haverT = r−1" |
| 34 | π can be computed by addressing alone | π | KECCAKREF:588 "Note that in an eﬃcient programp can be implemented implicitly by addressing." |
| 35 | π and ρ cost wiring alone in hardware | π, ρ | KECCAKREF:636 "requires no gates but results in wiring." and KECCAKREF:688 "In hardware its computational cost corresponds to wiring." |
| 36 | ρ translates within lanes to disperse bits between slices | ρ | KECCAKREF:673 "translations within the lanes aimed at providing inter-slice" |
| 37 | ρ's nonzero offsets go to the 24 lanes of π's cycle, starting from (1, 0) | ρ | KECCAKREF:686 "translation constants are allocated to the lanes in the cycle, starting from(1, 0)." |
| 38 | ι is there to break symmetry, and without it every round would be equal | ι | KECCAKREF:694 "is aimed at disrupting sym-" |
| 39 | ι's disruption reaches every lane after one round | ι | KECCAKREF:704 "the disruption diﬀuses throughq and c to all lanes of the state aĞer a single" |
| 40 | ι costs one XOR in software | ι | KECCAKREF:707 "In soĞware, it is a single bitwise XOR instruction." |
| 41 | an injective mapping invariant along `z` preserves a state's `z`-period, which every step but ι is | round | KECCAKREF:326 "If a is injective and translation-invariant in the direction of thez axis, a preserves the" |

§7's table sorts which check reaches which row, row 20 along `z` alone. Rows
3, 7 and 19, 21 to 25, 27 to 36, and 39 to 41 are published properties no
check of the gate tests.

§§2.4 to 2.7 and chapters 3 and 4 hold the cryptanalytic properties: trails,
CICO problems, keyed strength, symmetry, and the small member's statistics.
This artifact quotes from them only what §7, §8 and §9 lean on, and enumerates
none of them. Chapter 4's §4.3 is about Keccak-f[25], which this tree does not
carry.

**The security stance.** The designers' strategy asks of the permutation that it KECCAKREF:2403 "calling a permutation (or transformation) that should not have structural properties with the" exception of a compact description.
The round function and its inverse have degree KECCAKREF:2244 "The Kђѐѐюј- f round function and its inverse have low algebraic degrees, 2 and 3 respectively."
The designers' margin claim, on which the 12-round member rests, is that Keccak KECCAKMARGIN:165 "has a <strong>thick safety margin</strong>" and KECCAKMARGIN:165 "should stand by its security claim even if the number of rounds is divided by two".

## 3. Conventional

Generated from the binding obligations, and the slot pins carry none (§1).
`RFC9861`'s 7 binding lines bind two modes on the 12-round member, TurboSHAKE
and KangarooTwelve, the tree hash built on it. One is the RFC 2119
boilerplate. TurboSHAKE carries the default domain byte and two incremental
interfaces, KangarooTwelve the customization default, RFC9861:369 "C MUST be the"
empty string, and the two output-length floors bind both. None is a duty of the
permutation, and each is deferred to the row that translates a mode on it.
`KECCAKREF`'s two lower-case duties (§1) bind the sponge and are deferred with
them.

With no obligation to generate from, the bug classes come from the published
reference shape, the pseudocode in `KECCAKSUM` and `RFC9861`. Each row is an
assumption that shape bakes in.

| baked in | in the reference shape | bug class |
|---|---|---|
| the round count comes from the width, and rounds count from 0 | KECCAKSUM:171 "is given by $n = 12+2l$, where $2^l = w$. This gives 24 rounds for" and the loop KECCAKSUM:173 "for i in 0…n-1" | a 12-round call indexed from round 0 runs the first twelve rounds, where FIPS202:26 places the member at the last |
| the 12-round member carries its own constant table, indexed from 0 | RFC9861:1115 "RC[0]  =" holds what KECCAKIV1600:15 "RC[12][0][0] = 000000008000808B" names round 12 | one table shared by both counts and indexed by the loop counter |
| ρ and π are one step | KECCAKSUM:184 "# ρ and π steps" and RFC9861:1146 "# rho and pi" | no seam at which ρ alone meets its dump; under `records/author-calls.md:621` a fusion is a composition that owes a proof of equality |
| the lane's byte order lives in a sentence | RFC9861:1174 "is interpreted as a 64-bit word in little-endian format." | a big-endian load round-trips on its own host and fails every published vector |
| one rotation formula over all 25 lanes, the origin's offset 0 among them | KECCAKSUM:185 "B[y,2*x+3*y] = rot(A[x,y], r[x,y])," and KECCAKIV1600:30 "RhoOffset[0][0] =  0" | a rotate built from two shifts shifts by the full width at the origin. The tree's one rotate has that form, `lib/crypto/chacha.chiral:24-25`, and a shift of 64 has never run here (`docs/arcs/parts/crypto-primitives-K1.md:160-168`) |
| the round count is an integer argument | the tree's own precedent, `lib/crypto/chacha.chiral:76-80`, a runtime `I64` | 0 or a negative count passes, outside FIPS202:15's positive domain, and a count nobody ruled runs |
| the state's secrecy is invisible | no pseudocode line marks it | nothing stops a secret state from driving a branch or an index; `records/author-calls.md:660` is open |

## 4. Carriers

Precedent counts from the bundle, comments excluded. Three carriers the rows
below name are unbuilt: the `Bits n` family with its rotate and byte order
(`records/author-calls.md:626`), the secrecy label on it (`:626`, expansion 4),
and the grade carrier (queue row GS2). One binder over a closed set that is both index and value is a
fourth form with no `lib/` use over a sum. A row resting on one says so. ⚑ 2026-10-03, CP-17: the fourth form was an erased index over a closed set, which `records/author-calls.md:671` replaced.

| precondition | carrier | state | precedent |
|---|---|---|---|
| the state is 1600 bits, 25 lanes of 64 | a record of 25 named lanes, each `Bits 64`, the lanes typed by shape (`:626`, expansion 2) | unbuilt: `Bits n` | a named-lane record at `I64`, `lib/crypto/chacha.chiral:42-45` |
| `nr` is a positive count, and two are in use | one binder on the permutation's signature that is both index and value, quantity ω, over the two-member sum `(data Nr () (n12) (n24))`, its only type index (`docs/arcs/parts/crypto-primitives-K1.md:315`; no width index, the session's reading at `records/author-calls.md:661`, for the author's veto). The sum has no member for 0 or for any count but 12 and 24. ⚑ 2026-10-03, CP-17: this said an erased index at quantity 0, ranging over a closed sum or a refinement as `crypto-primitives/K2`'s design would choose. The E205 SPEC's probe B measured that a quantity-0 index cannot be cased on and that a separate witness carries no tie to it, and the author ruled the one binder (`records/author-calls.md:671`) | ruled; probe B checks it, lowers it, and refuses a state at one count where the other is named (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:93-107`); module unbuilt | a quantity-ω index that is also a value, at `I64`, `lib/protocol/grid.chiral:131`. Erased index, 33 uses, every erased value index in `lib/` at `I64`. `lib/ports/pool.port:27`, `lib/memory/mem-region.chiral:23-24`. Closed sum, 155 uses, and refinement, 7 uses; no use of either as an index's type |
| the rounds run are the last `nr` of 24 | a two-arm case on the round-count binder that selects the first round, 12 for `n12` and 0 for `n24`, with no runtime start argument. ⚑ 2026-10-03, CP-17: this said the first round index is derived from `nr` at build, which `records/author-calls.md:671` replaced | `crypto-primitives/K2`'s design, `docs/arcs/parts/crypto-primitives-K2.md:450` | probe B's two-arm case, `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:93-107`; none in `lib/` |
| each step is its own primitive (`:621`) | five functions, each with its own signature, and any fused step a composition owing a proof of equality | ruled, unbuilt | none in the tree |
| a lane rotates by a fixed offset toward higher `z` | rotate as a primitive at the width, per `:626` "rotate is a primitive at it" | unbuilt: `Bits n` | the 32-bit rotate from shifts, `lib/crypto/chacha.chiral:24-25` |
| a lane's bytes load least significant first | byte order as a named, typed operation at every load and store of `Bits n` (`records/author-calls.md:626`, expansion 3) | unbuilt: `Bits n` | none in the tree |
| the permutation reads no clock, no RNG and no state outside its input | `(cat A)`, an empty effect row by derivation | built | category A module, 15 uses. `lib/crypto/chacha.chiral:15` |
| a secret state drives no branch, index or variable-time operation | the secrecy label on `Bits n` and a grade in and out | unbuilt: label and grade carrier. `records/author-calls.md:660` is open | none for a label. The opaque `Secret` of `lib/capability/secret.chiral:21` holds custody of bytes and refuses no branch on what it reveals |
| the object is a bijection | no carrier. The gate's check 7 samples it | the session's reading at `records/author-calls.md:661`, for the author's veto | `records/lenses/limits.md` LIM-24 |

**What the steps are made of, settling nothing.** The steps are XOR, AND, NOT
and rotation by fixed offsets: KECCAKREF:346 for the lane operations, KECCAKREF:377 for χ's gates, and the offsets of KECCAKREF:677 fixed by the lane's coordinates.
Where the constant-time judgment lives is `records/author-calls.md:660`, and this
artifact takes no position on it.

**Requirement 9's placements** (`docs/arcs/crypto-primitives-arc.md:1150-1195`)
are the design's at `docs/arcs/parts/crypto-primitives-K1.md:311-318`: the round
count is the only type index, on the session's reading below; grades in and out are owed, since the secrecy
label and the grade carrier are unbuilt; the permutation returns no witness; and
it has no effects. The carriers above are those placements' forms.

**The width index, on the session's reading.** The module carries no width
index and a lane is 64 bits. This is the session's first reading at
`records/author-calls.md:661`, for the author's veto. The first row above rests
on it.

⚑ **One carrier is refused, and none above walks into it.** An index on a
record whose fields hold functions does not lower:
`lib/lowering/upper/specialize-singleton.chiral:99-118` matches a projector as
exactly one `t-lam`. Carrying `nr` as an index on a record of the five step
functions would hit it, so that shape is refused here. The index sits on the
permutation's signature, and the state record carries no index and no function
field.

## 5. Refusals

Derived from §4. A row whose carrier is unbuilt refuses nothing yet, and the
right column says which.

| no longer constructible | by | today |
|---|---|---|
| a 12-round call running rounds 0 to 11 | the two-arm case on the round-count binder. ⚑ 2026-10-03, CP-17: was the first round derived from `nr` at build (`records/author-calls.md:671`) | owed, `crypto-primitives/K2` |
| a round count outside the admitted set, 0 among them | the binder over the two-member sum, which has no member for another count; a binder at `I64` would refuse nothing. ⚑ 2026-10-03, CP-17: was the erased index over a closed set (`records/author-calls.md:671`) | owed, `crypto-primitives/K2` |
| a state of another width, or a lane of another width than 64 | lanes of `Bits 64`, on the session's reading at `records/author-calls.md:661`, for the author's veto | owed, `Bits n` unbuilt |
| a lane read at the wrong position | lanes typed by shape | owed, `Bits n` unbuilt |
| a load or store with no byte order named | the typed byte-order operation | owed, `Bits n` unbuilt |
| a step that reads a clock, an RNG or outside state | `(cat A)` | refused today, by derivation |
| a secret driving a branch or an index | the secrecy label | owed, and `records/author-calls.md:660` is open |

A fused step with no proof of equality is refused by the ruling at
`records/author-calls.md:621` and convicted by check 1's per-step dumps. No type
refuses it.

## 6. Invariant core

The arithmetic does not move. Every form of this object computes the same
1600-bit output from the same input and the same `nr`, and these stay
byte-identical across all of them:

- the 200-byte input and output strings, under FIPS202:17's map and FIPS202:18's concatenation, with bits in a byte as FIPS202:35 orders them;
- bit `z` of a lane is the coefficient of `2^z` when the lane is a 64-bit word, under the convention KECCAKIMPL:1327 "The bits within a byte or within a CPU word are numbered from zero onwards, with the" bit `i` the coefficient of `2^i`, which FIPS202:17's map and FIPS202:35's byte order give together;
- the lane's bytes, least significant first, KECCAKIMPL:1346 "The bytes within a CPU word are numbered from zero onwards, with the byte at oﬀset" `i` the coefficient of `256^i`, with the consequence KECCAKIMPL:1379 "The consequence of the two conventions jointly is that the bytes consisting an input block" need no shuffle when the state is KECCAKIMPL:1381 "an array of lanes on a lile-endian processor. Similarly, the bytes consisting an output block". The published dump shows it: round 23 leaves lane (0, 0) as the first word of KECCAKIV1600:1660 "2D5C954DF96ECB3C 6A332CD07057B56D" and the output's first bytes are KECCAKIV1600:1666 "3C CB 6E F9 4D 95 5C 2D";
- a rotation moves bit `z` to `z + d mod 64` (§2), which on that word KECCAKIMPL:1376 "becomes a rotation “to the le” by" `d` positions;
- the 24 round constants, from KECCAKIV1600:3 "RC[00][0][0] = 0000000000000001" to KECCAKIV1600:26 "RC[23][0][0] = 8000000080008008";
- the 25 offsets, from KECCAKIV1600:28 "+++ The rho offsets +++" to KECCAKIV1600:54 "RhoOffset[4][4] = 14";
- the step order of KECCAKREF:166, and the round window of FIPS202:26 "2. For ir from 12 + 2l nr to 12 + 2l 1, let A = Rnd(A, ir).", rounds `24 − nr` to 23 at this width, so 12 rounds are rounds 12 to 23;
- the state after each step of each round, read through FIPS202:17's map, which the 240 dumps pin. A form that holds its state another way, interleaved, byte-wide or updated in place, converts back to the plain state and meets every dump at each step boundary it keeps, which is check 9 (`docs/arcs/crypto-primitives-arc.md:1066-1070`). A fused step meets the dumps at its own boundaries and owes its proof of equality (`records/author-calls.md:621`).

**The published vectors apply unmodified**, which is what makes this a
translation. The dumps pin the instance at 24 rounds on two chained inputs,
KECCAKIV1600:56 "+++ Example with the all-zero input +++" and KECCAKIV1600:862 "+++ Example taking the previous output as input +++", and from the state after round 11's ι they pin the 12-round member.
`RFC9861`'s TurboSHAKE vectors run that member inside a sponge. The same
reading pins every count from 1 to 24 on the same two inputs, from the state
after round `23 − nr`'s ι, the input itself at 24. A count above 24 runs rounds before round 0, as in
FIPS202:26 "in this case, the preceding rounds for KECCAK-p[1600, 30] are indexed by the integers from 6 to 1."
with both minus signs lost, and no vector here reaches one. Only 12 and 24 are
in use (§2).

The forms themselves are other rows' work: the 32-bit bit-interleaved form under
`crypto-primitives/K14`, the byte-wide form `K51`, the state updated in place
`K52`, and the narrow-word target `K53`. Each owes the list above and
nothing more.

## 7. Laws and pins

The gate this object is checked by is the arc's ten checks at
`docs/arcs/crypto-primitives-arc.md:1016-1078`, each with its pins and its
named mutant. This section sorts them by instrument and invents none.

| check | instrument | reaches | arc |
|---|---|---|---|
| 1, each step of each round | pin: the 240 dumps | the whole object on two inputs, naming the step and round of any disagreement | `:1018` |
| 2, χ over a row | law, exhaustive at the row | properties 4 to 6, and 26 | `:1024` |
| 3, π over 25 positions | law, exhaustive at the positions | properties 11 to 13 | `:1030` |
| 4, ρ's offsets | law on the 1600 unit states, and a pin on the 25 offsets | properties 14 to 16, and 37 | `:1036` |
| 5, ι's constants | pin on the 24 constants, and a law on the LFSR that derives them | properties 17 and 18 | `:1042` |
| 6, θ | law on unit states, sampled linearity, the kernel identity | properties 8 to 10 | `:1048` |
| 7, inverse round trip | law on samples, at 24 and 12 rounds | property 1, on samples alone | `:1054` |
| 8, symmetry without ι | law | properties 2 and 38, and 20 along `z` alone | `:1060` |
| 9, each representation against the plain form | law on the inputs of checks 1 and 7 | §6's invariant core, form by form | `:1066` |
| 10, the 12-round member | pin: the last twelve rounds of each dump, the 12 constants, TurboSHAKE's vectors | the member as the last rounds of the full count | `:1072` |

**Constants carry no structure, so a vector is the only instrument that reaches
them.** The 24 constants and the 25 offsets are pinned by `KECCAKIV1600`, and
checks 4 and 5 also derive them from their generators, KECCAKREF:205 and KECCAKREF:677, so a build-time derivation and the published table must agree.

**Published evidence, no check.** The table is of minimum weights KECCAKTRAILS:111 "for diﬀerential trails inKeccak-f as summarized in Table 1.", a range `[x,y]` a lower bound and the lightest trail known. At this width, its last column, two and three rounds are exact, KECCAKTRAILS:120 "2 8 [BDPV11] 8 [BDPV11] 8 [BDPV11] 8 [BDPV11]" and KECCAKTRAILS:121 "3 20 [BDPV11] 24 [this work] 32 [this work] 32 [DV12]", and four to six rounds are ranges, KECCAKTRAILS:122 "4 46 [BDPV11] [48,63] [this work] [48,104] [this work] [48,134] [this work]", KECCAKTRAILS:123 "5 [50,89] [this work] [50,147] [this work] [50,247] [this work] [50,372] [this work]" and KECCAKTRAILS:124 "6 [92,142] [this work] [92,278] [this work] [92,556] [this work] [92,1112] [this work]".
For 12 rounds, KECCAKTRAILS:1140 "From the lower bound on6 rounds we can also infer a lower bound of184 for 12 rounds," KECCAKTRAILS:1141 "which is the number of iterations used in Keyak."

What the gate does not prove is at `docs/arcs/crypto-primitives-arc.md:1080-1090`,
and §9 carries it.

## 8. Push

Generated by crossing the properties the object lacks against the carriers
available.

**What the object lacks.** The known-gaps slot finds a structural property the
designers' stance asks the permutation not to have: a KECCAKCRYPT:813 "propose a new zero-sum distinguisher of full 24-round" Keccak-f.
The designers state it plainly, KECCAKREF:2329 "The zero-sum partitions distinguish the 24 rounds ofKђѐѐюј- f [1600] from a randomly-" KECCAKREF:2330 "chosen permutation, although without implying a distinguisher onKђѐѐюј itself", and KECCAKREF:2331 "Not increasing the number of rounds, strictly speaking, contradicts the hermetic sponge" strategy. They kept 24 rounds because KECCAKREF:2333 "these distinguishers can in no way be used to aĴackKђѐѐюј for many reasons".
**No carrier reaches it.** A type changes which calls can be written, and a
property of the permutation's algebra is the object's.

The 12-round member's margin is the designers' claim (§2) beside the published
keyed record: KECCAKCRYPT:715 "general attack on the full-state keyed duplex with" Keccak-p[1600, 9] at 2^90.
No carrier adds margin. The index fixes which counts exist.

**Where the forms reach past the standard.** The standard states the round
window as a step of an algorithm, FIPS202:26, and a caller can still run the
wrong one. With the first round selected by a case on the round-count binder, the wrong member is
unwritable. The standard states byte order in prose; a typed byte-order
operation makes an unnamed one a type error. The standard indexes lanes by
coordinates; lanes typed by shape make a lane mix-up a type error. The first
rests on `crypto-primitives/K2`'s round window, that case, and the other two on
`Bits n`, and none of the three is built. ⚑ 2026-10-03, CP-17: the first said the round window is derived from the index at build, which `records/author-calls.md:671` replaced.

**A push this object does not own.** The two counts serve different uses under
`records/author-calls.md:639`, 12 keyed and 24 unkeyed, and a commitment run at
12 rounds is a use error the permutation cannot see. The permutation's
placements carry no use label (`docs/arcs/parts/crypto-primitives-K1.md:315`),
so tying a count to its use belongs to the mode rows, `K4` and `K19`.

## 9. Limits

| limit | why no carrier reaches it | owner |
|---|---|---|
| the construction pin's duty on the permutation's use, FIPS202:5 "Federal departments and agencies shall only use implementations of the KECCAK-p permutations within FIPS-approved or NIST-recommended modes of operation" | it binds federal agencies, and the pins name no FIPS-approved or NIST-recommended mode at 12 rounds; whether one exists is unpinned. FIPS202:5 "The six SHA-3 functions can be considered as modes of operation (modes) of the KECCAK-p[1600,24] permutation." names the 24-round modes alone | outside this tree's scope as written |
| the three other duties in the construction pin's announcement: that this standard or FIPS 180 FIPS202:5 "must be implemented wherever a secure hash algorithm is required for Federal applications, including as a component within other cryptographic algorithms and protocols. This Standard may be adopted and used by non-Federal Government organizations. 7. Specifications", that cryptographic devices and FIPS202:6 "technical data regarding them are subject to Federal export controls. Exports of cryptographic modules implementing this Standard and technical data regarding them must comply with these Federal regulations", and that the responsible authority in each agency or department FIPS202:6 "shall assure that an overall implementation provides an acceptable level of security. This Standard will be reviewed every five years in order to assess its adequacy." | each binds a federal application, an exporter or an agency's authority, and no form in this tree reaches a person's legal duty | outside this tree's scope as written, as the first row |
| bijectivity over every state | the gate shows each step a bijection and the whole on samples, `docs/arcs/crypto-primitives-arc.md:1080-1090`. The session's second reading at `records/author-calls.md:661`, for the author's veto | `records/lenses/limits.md` LIM-24 |
| a shift by the full width at the origin's zero offset | ⚑ measured 2026-10-03 in the E205 SPEC (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md`): the tree masks a shift count, so a two-shift rotate at offset 0 returns its input. §3's fifth row shows the reference shape reaching it | `crypto-primitives/K2`, question 8 of `docs/arcs/parts/crypto-primitives-K1.md:249` |
| constant time on a secret state | the label and the grade carrier are unbuilt, and the tree has no timing model | `records/author-calls.md:660`, open |
| the bit-interleaved intermediate values | KECCAKIMPL:2161 "KeccakPermutationIntermediateValues32BI.txt" sits in no pin, so check 9 compares against the plain form alone | `crypto-primitives/K14` |
| a vector for the 12-round duplex as Keyak arranges it | the ladder cites none (`docs/arcs/crypto-primitives-arc.md:1072-1078`) | `K24`, before `K19` is gated |
| spans absent from a transcription | `FIPS202` and `KECCAKREF` are transcribed, and a duty or property missing from either may be in its source. `KECCAKIMPL`, which §6's bit and byte conventions quote, and `KECCAKTRAILS`, which §7 quotes, are transcribed too | a raw pin of each |
