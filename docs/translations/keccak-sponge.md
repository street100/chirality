---
node: translation-keccak-sponge
layer: reference
related: [translations/README, translations/keccak-p, arcs/crypto-primitives-arc, definitions/working-discipline, index]
status: current
updated: 2026-10-03
---

# Translation: keccak-sponge

> One published object rendered into this tree's forms. The mathematics is
> external and stays external. Every quote below carries a pinned citation in
> the form `ID:LINE "span"`, resolvable by `tools/xlat/xlat.sh check`.

The object is Keccak[c], the sponge over Keccak-p[1600, 24] with multi-rate
padding. Hashing, output of any length, the 64-byte commitment and key
derivation come from it. The permutation is [[translations/keccak-p]], which
this artifact cites and does not restate. The roster row is
`crypto-primitives/K3`, whose design at `docs/arcs/parts/crypto-primitives-K3.md`
§5 fixes this shape: two artifacts, this one for the unkeyed sponge and the
sponge keyed by its input, and `keyak` for the 12-round duplex as Keyak
arranges it. Nothing below designs the keyed duplex.

## 1. Source

| slot | source | origin, lines | state |
|---|---|---|---|
| construction | `FIPS202` | transcribed, 1,871 | run |
| properties | `SPONGEFUNCS` | transcribed, 3,661 | run |
| limits | `KECCAKREF` | transcribed, 2,594 | run |
| known-gaps | `KECCAKCRYPT` | raw, 961 | run |
| vectors | `KATSHAKE256` | raw, 8,193 | run |

No slot is UNRUN. The gather manifest was written from the design's §6
(`docs/arcs/parts/crypto-primitives-K3.md:365-373`). Five pins stand beside the slots:
`SPONGEINDIFF` (transcribed, 730), the indifferentiability proof
`records/findings.md` FD-61 read; `KATSHA3256`, `KATSHA3512` and `KATSHAKE128`
(raw, 8,193 each), pinned with `KATSHAKE256` by FD-86; and `RFC9861` (raw,
1,313), whose binding lines `docs/translations/keccak-p.md` §3 deferred to the
row that translates a mode.

⚑ **Four of the pins are transcriptions, and the construction is one of them.**
A span absent from a transcription may still be in the source. `FIPS202` holds
one line per PDF page and drops every minus sign and the XOR symbol in the lines
quoted here. Its capacity reads FIPS202:27 "The capacity, denoted by c, is the positive integer br. Thus, r + c = b." with the subtraction `b − r` lost, its absorb step reads FIPS202:28 "6. For i from 0 to n1, let S = f (S (Pi || 0c))." with the XOR and the subtraction gone, and its definition reads FIPS202:29 "KECCAK[c] = SPONGE[KECCAK-p[1600, 24], pad10*1, 1600 c]." with `1600 − c` lost.
Where `FIPS202` lost a symbol, this artifact leans on the sponge algorithm in
`KECCAKREF` §1.3 and `SPONGEFUNCS` §2.2, both of which print it whole.
`SPONGEFUNCS` and `KECCAKREF` render the small-capital names in a substituted
script, so a quote below avoids them.

**Obligations, by `xlat obligations` on every pin behind a slot or beside one.**

| pin | binding | weaker |
|---|---|---|
| `FIPS202` | 0 | 0 |
| `SPONGEFUNCS` | 0 | 0 |
| `KECCAKREF` | 0 | 0 |
| `SPONGEINDIFF` | 0 | 0 |
| `KECCAKCRYPT` | 0 | 0 |
| `KATSHAKE256`, `KATSHA3256`, `KATSHA3512`, `KATSHAKE128` | 0 each | 0 each |
| `RFC9861` | 7 | 15 |

The scan matches upper-case RFC 2119 keywords, and four of the slot pins are
transcriptions. Reading the sponge's sections by hand finds lower-case duties.

| duty | disposition |
|---|---|
| KECCAKREF:223 "shall never be considered as an input." on the root state | carried, §4 |
| KECCAKREF:257 "shall be smaller than or equal to that for a random" oracle, the flat claim | §2 states it, §9 carries it |
| SPONGEFUNCS:2013 "We now show how the fundamental property above implies that the padding rule must be" sponge-compliant | carried, §4, by fixing pad10*1 inside the module |
| SPONGEFUNCS:2921 "mation, the value of the capacity used in the claim shall be high enough to oﬀer a suﬃcient" resistance against collisions, with SPONGEFUNCS:2925 "permutation, this imposes the same lower bound onc: c should be chosen suﬃciently large" | carried, §4, by the capacity floor per use |
| SPONGEFUNCS:2721 "N used in the expression for the workload shall include all calls tof and f −1 of which results" | §9 |
| SPONGEFUNCS:2943 "Deﬁnition 14. Given a capacitycclaim, the success probablity of any aĴack should be not higher than" | the flat claim's definition, §9 with KECCAKREF:257 |
| SPONGEFUNCS:422 "shall be short" | binds the duplex's input, `keyak`'s |
| RFC9861:1020 "input must be an injective encoding of secret and diversification" material, of a sponge used for key derivation | carried, §4 row 13; the encoding is `K23`'s and `K35`'s |
| RFC9861:1024 "but it needs to have sufficient min-" entropy, the same input | §9 |
| RFC9861:1009 "multi-target preimage attacks with T targets, the output should be at" least RFC9861:1010 "least 256+log_2(T) bits" | passes to `K27`, the length per site, and to `K5` and `K22`, whose names meet many targets |

Every other lower-case `must`, `shall` or `should` in those sections describes an
adversary, a designer or a bound. The three `RFC9861` rows are its key-derivation
paragraph and its multi-target sentence, read beside the slots because the
sponge keyed by its input is this artifact's. `FIPS202`'s four federal duties at `FIPS202:5`
and `FIPS202:6` are carried by `docs/translations/keccak-p.md` §9
(`docs/translations/keccak-p.md:354-355`), which names the six SHA-3 functions
as the 24-round modes; they were carried there and passed nowhere, and §9 here
points at those rows. `RFC9861`'s seven binding lines are disposed as the design
assigns them (`docs/arcs/parts/crypto-primitives-K3.md:259-270`): four in §3,
of which `RFC9861:994` and `:1005` also reach §4's row 3; two passed on as
unreachable in §9; and one boilerplate, also in §9.

## 2. Object

**The sponge.** The construction takes FIPS202:27 "Input: string N, nonnegative integer d." and returns FIPS202:28 "Output: string Z such that len(Z) = d."
Its parameters are a function, a padding rule and a rate, FIPS202:27 "The rate r is a positive integer that is strictly less than the width b." The capacity is the rest of the width, KECCAKREF:219 "the width b. The valuec = b −r is called thecapacity."
The algorithm, from `KECCAKREF`, where it prints whole: the input is padded, KECCAKREF:232 "P = M||pad[r](|M|)", the state starts at zero, KECCAKREF:233 "s = 0b", each block is XORed into the outer part and permuted, KECCAKREF:235 "s = s ⊕(Pi||0b−r)", then output is read a rate at a time, KECCAKREF:238 "Z = ⌊s⌋r", with a permutation between reads, KECCAKREF:241 "Z = Z||⌊s⌋r", and truncated, KECCAKREF:243 "return ⌊Z⌋ℓ". Its one precondition is KECCAKREF:228 "Require: r < b".
FIPS 202's Algorithm 8 states the same steps, reading the first block before any further permutation, FIPS202:28 "8. Let Z = Z || Trunc r (S).", and permuting only to continue, FIPS202:28 "10. Let S = f(S), and continue with Step 8."
The two parts of the state are treated differently, SPONGEFUNCS:363 "absorbing phasefollowed by thesqueezing phase", and the phases come in that order once.

**The output is a prefix of one infinite string.** FIPS202:28 "Note that the input d determines the number of bits that Algorithm 8 returns, but it does not affect their values."
FIPS202:28 "In principle, the output can be regarded as an infinite string, whose computation, in practice, is halted after the desired number of output bits is produced."
The consequence for two lengths over one input: FIPS202:33 "Truncd(SHAKE128(M, d+e)) is identical to SHAKE128(M, d). The same property holds for SHAKE256."
FIPS 202 names what that costs, FIPS202:33 "XOFs have the potential for generating related outputs", and for key derivation it names the remedy, FIPS202:34 "by incorporating the length and/or type of the derived key into the message input to the KDF."

**The padding.** Multi-rate padding is KECCAKREF:144 "Deﬁnition 1. Multi-rate padding, denoted bypad10∗1, appends a single bit 1 followed by the" minimum number of zeros and a final 1 to a multiple of the block.
In FIPS 202, FIPS202:28 "2. Return P = 1 || 0j || 1." with FIPS202:28 "1. Let j = ( m 2) mod x." both minus signs lost, so `j = (−m − 2) mod x`.
Its length is bounded, SPONGEFUNCS:336 "bits and at most the number of bits in a block plus one." after at least 2 bits.

**The root state.** KECCAKREF:222 "Initially, the state has value0b, called theroot state. The root state has a ﬁxed value and" KECCAKREF:223 "shall never be considered as an input. This is crucial for the security of the sponge construc-" tion.

**Keccak[c].** At this tree's one width and one permutation (`records/author-calls.md:78`, `:661`, `:667`), FIPS202:29 "When restricted to the case b = 1600, the KECCAK family is denoted by KECCAK[c]; in this case r is determined by the choice of c."
The permutation is Keccak-p[1600, 24], which [[translations/keccak-p]] §2 renders. The input block size in bits is the rate, FIPS202:31 "In general, the input block size (in bits) of a sponge function is its rate."

**The published instances, and the suffix.** Each instance appends a suffix to the message before Keccak[c] pads it.

| instance | definition | capacity |
|---|---|---|
| SHA3-256 | FIPS202:29 "SHA3-256(M) = KECCAK[512] (M || 01, 256)" | 512 |
| SHA3-512 | FIPS202:29 "SHA3-512(M) = KECCAK[1024] (M || 01, 512)" | 1024 |
| SHAKE128 | FIPS202:30 "SHAKE128(M, d) = KECCAK[256] (M || 1111, d)" | 256 |
| SHAKE256 | FIPS202:30 "SHAKE256(M, d) = KECCAK[512] (M || 1111, d)" | 512 |

The suffix is the published domain separator, FIPS202:29 "The suffix supports domain separation; i.e., it distinguishes the inputs to KECCAK[c] arising from the SHA-3 hash functions from the inputs arising from the SHA-3 XOFs".
For a byte-aligned message the suffix and the padding meet in the last bytes, FIPS202:37 "XOF q = 1 M || 0x9F XOF q = 2 M || 0x1F80 XOF q > 2 M || 0x1F || 0x00 80" and for the hashes FIPS202:37 "Hash q = 1 M || 0x86 Hash q = 2 M || 0x0680 Hash q > 2 M || 0x06 || 0x00 80".

**The uses this tree runs it at.** From the design's parameter table
(`docs/arcs/parts/crypto-primitives-K3.md:231-235`):

| use | instance | nr | c | rate | d | traced to |
|---|---|---|---|---|---|---|
| the collision commitment | SHAKE256 read to 64 bytes | 24 | 512 | 1088 bits, 136 B | 512 bits | `records/author-calls.md:670`, `:639`, `:638` |
| key derivation | the sponge keyed by its input | 24 | `K4`'s | `K4`'s | `K27`'s per site | `:639`; the module, `docs/arcs/crypto-primitives-arc.md:205` |

The commitment's rate is KATSHAKE256:1 "# Keccak(SakuraSequential|11)[r=1088, c=512], or SHAKE256 as in FIPS 202 standard". Each use keeps its published suffix, and `K23` separates uses by a prefix inside the message (`records/author-calls.md:673`). ⚑ 2026-10-03, CP-18: this said whether each use keeps the published suffix is `K23`'s (the design's question 6), which `:673` settled.

**Strength.** FIPS202:32 "SHAKE256 d min(d/2, 256) min(d, 256) min(d, 256)" gives collision, preimage and second preimage strength in bits.
The generic floor beneath it: FIPS202:33 "A random function whose output length is d bits cannot provide more than d/2 bits of security against collision attacks" and d bits against preimages.
At the commitment's d = 512 all three read 256 bits.
`RFC9861` states the same floor as a duty on the 12-round member, RFC9861:1005 "achieve 256-bit security strength, L, the chosen output length, MUST", which §3 renders for Keccak[c].

**The flat sponge claim.** KECCAKREF:256 "Claim 1. The expected success probability of any aĴack against" Keccak[r, c] with a workload equivalent to `N` calls to the permutation or its inverse KECCAKREF:257 "shall be smaller than or equal to that for a random" oracle plus `1 − exp(−N(N + 1)2^−(c+1))`, KECCAKREF:261 "−N(N + 1)2−(c+1)".
The claim is made at the construction's own capacity, KECCAKREF:267 "Note that the claimed capacity is equal to the capacity used by the sponge construction."
Its proof base is SPONGEINDIFF:8 "duced in [4] is indiﬀerentiable from a random oracle when bei ng used", SPONGEINDIFF:9 "with a random transformation or a random permutation and dis cuss its".
The designers' strategy pairs that proof with a permutation KECCAKREF:2403 "calling a permutation (or transformation) that should not have structural properties with the" exception of a compact description; [[translations/keccak-p]] §2 carries that stance for the permutation.

**The designers' reasons for the construction.** KECCAKREF:2410 "Variable-length output It can generate outputs of any length and hence a single function", KECCAKREF:2412 "Flexibility Security level can be incremented at the cost of speed by trading in bitrate for" capacity, and of the padding, KECCAKREF:2420 "tion. We have chosen the simplest padding rule that allows to use the same permutation in" combination with different rates.

**Conformance latitude.** FIPS202:31 "Similarly, a conforming implementation of a SHA-3 XOF may restrict the set of supported values for the output length." and FIPS202:31 "a conforming implementation may replace the given set of steps with any mathematically equivalent set of steps."

**The property enumeration.** `SPONGEFUNCS` is the designers' treatment of the
construction. Every property of the sponge with `f` a permutation that its
§§2.1.2, 2.2, 2.4, 2.5, 3.1, 5.9 to 5.11, 6.1, 6.2, 6.3, 6.5 and 6.6 state is
below, 47 rows counted from the pinned body, where a row may carry several
sentences of one subsection. Left out, each for its reason:

- the definitions of §2.1, random oracle, random transformation, random permutation and generic attack, and the simple padding of SPONGEFUNCS:326, which this object does not use;
- the duplex of §2.3 and its equivalence in §6.4, which are `keyak`'s;
- the modes table of §3.2 and the tree hashing of §3.3, which are modes over the object (`K4`, `K6`);
- chapter 4, duplex applications, `keyak`'s;
- §§5.1 to 5.8, the algorithms behind the attack costs, with Table 5.1, whose large-`N` form Table 5.2 is (row 21);
- every case of §§5.9, 5.10 and 6.2 to 6.3 stated for `f` a random transformation, with Theorems 6 and 8, since this object's `f` is a permutation, and the lemmas of §6.3, which are steps of its proofs;
- §§7.1 and 7.1.1, on how a claim is expressed against a random sponge; §§7.1.2 and 7.2 are read after the table;
- chapter 8, the properties of an iterated permutation in sponge use, which bind `f`; [[translations/keccak-p]] §2 enumerates the permutation's.

| # | property | § | pin |
|---|---|---|---|
| 1 | multi-rate padding is sponge-compliant and injective; its result is nonempty and its last block holds a 1 | 2.1.2 | SPONGEFUNCS:334 "Clearly, this padding rule is sponge-compliant as well as it is injective and cannot result" |
| 2 | multi-rate padding appends between 2 bits and a block plus one | 2.1.2 | SPONGEFUNCS:336 |
| 3 | multi-rate padding is the simplest rule that allows one `f` at several rates | 2.1.2 | SPONGEFUNCS:329 "plest padding rule that allows securely using the samef with diﬀerent rates (see Section6.5)" |
| 4 | the inner `c` bits are never directly affected by input and never output | 2.2 | SPONGEFUNCS:376 "by the input blocks and never output during the squeezing phase. The capacityc actually" |
| 5 | the capacity sets the attainable security level | 2.2 | SPONGEFUNCS:377 "determines the aĴainable security level of the construction, as proven in Chapters5 and 6." |
| 6 | output block `j` is the outer part of the state after absorbing the padded input and `j` zero blocks, and every state traversed is the absorb of a prefix of the padded input followed by zeros | 2.4.1 | SPONGEFUNCS:473 "Zj = absorb(P||0rj ), j ≥0, (2.3)" and SPONGEFUNCS:477 "absorb(P′) for anyP′preﬁx ofP||0¥, withP = M||pad[r](|M|), including the empty string." |
| 7 | the primary attacks follow from the finite state and bound what any sponge can offer | 2.5 | SPONGEFUNCS:499 "the security that a sponge function can oﬀer and are as such fundamental." |
| 8 | absorbing and squeezing are each hard to invert | 2.5 | SPONGEFUNCS:509 "So, the two auxiliary functions of the sponge construction are hard to invert." |
| 9 | two paths to one state are generically hard to find | 2.5 | SPONGEFUNCS:510 "it is generically hard to ﬁnd two diﬀerent paths to the same state" |
| 10 | a state collision in absorbing gives equal outputs | 2.5 | SPONGEFUNCS:516 "puts: absorb(P) = absorb(Q) implies that the squeezing part will give the same output" |
| 11 | a state collision across squeezing makes the output periodic | 2.5 | SPONGEFUNCS:519 "sequence displays periodicity." |
| 12 | a state collision implies an inner collision, and an inner collision yields a state collision easily | 2.5 | SPONGEFUNCS:525 "not true. However, it is very easy to produce a state collision from an inner collision." |
| 13 | about `2^(b−|Z|)` states squeeze to a given output, and for an output longer than the width one exists with about that probability | 2.5 | SPONGEFUNCS:536 "The expected number of states that squeeze to a given stringZ is 2b−|Z|." and SPONGEFUNCS:537 "probability that such a state exists is≈2b−|Z|." |
| 14 | an output longer than the width likely fixes one state | 2.5 | SPONGEFUNCS:542 "If |Z|> b, it is likely that there is only a single solution and that output binding results in" |
| 15 | the sponge has one input and no IV; modes structure that input | 3.1 | SPONGEFUNCS:560 "some other constructions, a sponge function does not have a so called initial value (IV) that" |
| 16 | partitioning the input domain makes independent functions | 3.1.1 | SPONGEFUNCS:569 "separation . It suﬃces to partition the domain in multiple cosets." |
| 17 | a namespace prefix realizes domain separation, and the namespace's owner fixes the output length | 3.1.1 | SPONGEFUNCS:584 "FNS[ns](data) , F(UTF8(ns)||08||encodens(data))," and SPONGEFUNCS:586 "separation: two inputs, formaĴed using diﬀerent namespaced conventions, will thus always" differ; SPONGEFUNCS:589 "The namespace owner can decide what is the output length, if not arbitrarily long, or in" |
| 18 | a key in the input makes a PRF | 3.1.2 | SPONGEFUNCS:592 "One can turn a sponge function into a keyed function by including in the input a secret key" |
| 19 | the key first allows precomputation and resists generic attacks better | 3.1.2 | SPONGEFUNCS:598 "precomputation (see Section3.1.3) and results in beĴer resistance against generic aĴacks." |
| 20 | a key padded to a block lets the keyed state be stored and reused, and the inputs that change least often go first | 3.1.3 | SPONGEFUNCS:605 "for this particular keyK, one can start directly from the stored state value, saving a call tof ." and SPONGEFUNCS:606 "In this respect it is best to place the input parameters that change least oĞen at the beginning." |
| 21 | the primary attack costs with `f` a permutation at a large rate, and their workloads: `2^x` for a linear cost, about `2^(1+x/2)` for a quadratic one | 5.9 | SPONGEFUNCS:1794 "permutation r o1 2−(c+1) N2 2−(c+2) N2 2−(c+r) N (|Z|r −1)2−cN 2−(|Z|−r) N" and SPONGEFUNCS:1787 "cost functions, i.e.,cp(N) =2−x N2, we obtainW = √π2x/2 ≈21+x/2." |
| 22 | the capacity is the parameter that matters, the rate only for cycles | 5.9 | SPONGEFUNCS:1797 "Clearly, the most important parameter is the capacityc." |
| 23 | with a permutation a path to an inner state costs about `2^(2+c/2)` | 5.9 | SPONGEFUNCS:1802 "about 22+c/2. On the other hand" |
| 24 | with a permutation the output cycles after about `2^(c+r−1)` blocks | 5.9 | SPONGEFUNCS:1803 "about 2(c+r+3)/2 blocks if f is a random transformation while this is2c+r−1 if f is a random" |
| 25 | an inner collision costs about `2^((c+3)/2)` and gives output collisions at any digest length; output collisions match a truncated random oracle below `n = c`, and go through an inner collision above | 5.10.1 | SPONGEFUNCS:1815 "In a random sponge, the expected workload to generate an inner collision is of the order" and SPONGEFUNCS:1819 "If n > c, the best strategy to generate an output collision is to use an inner collision; ifn < c," |
| 26 | multicollisions are no weaker than a random oracle's at `c > 2n` | 5.10.1 | SPONGEFUNCS:1824 "So takingc > 2n, a random sponge" |
| 27 | a path to the root's inner state gives unlimited second preimages, at a workload above inner collisions | 5.10.2 | SPONGEFUNCS:1869 "ﬁnding ﬁrst a path to a given inner state and this has expected workload2(c+4)/2, higher than" |
| 28 | with a permutation a second preimage costs between `2^((c+3)/2)` and `2^((c+4)/2)`, and second preimages match a truncated random oracle at `c > 2n` | 5.10.2 | SPONGEFUNCS:1849 "If f is a random permutation the expected workload is between2(c+4)/2 if |P|r ≪2c/2" and SPONGEFUNCS:1872 "pre-images as a truncated random oracle ifc > 2n as a 2nd pre-image implies an inner" |
| 29 | with a permutation a preimage costs about `2^(n−r) + 2^(c/2)` below the width, and preimages match a truncated random oracle at `n < c/2` | 5.10.3 | SPONGEFUNCS:1882 "sponge function with a random permutationf in this way is hence2n−r + 2c/2 if n < b. If" and SPONGEFUNCS:1886 "resistance against pre-images as a truncated random oracle ifn < c/2." |
| 30 | length extension needs the state recovered from the output, where a random oracle has no such weakness at all | 5.10.4 | SPONGEFUNCS:1898 "is possible to do this if one can recover the stateabsorb(P) with P a padded message from" and SPONGEFUNCS:1905 "that of a random oracle, as a random oracle does not exhibit the length extension weakness" |
| 31 | no large input-output correlation below `N = 2^(c/2)`, and likewise no large differential propagation | 5.10.5 | SPONGEFUNCS:1912 "will not appear in a random sponge as long asN < 2c/2." and SPONGEFUNCS:1913 "large diﬀerential propagation probabilities between input and output." |
| 32 | exhaustive key search costs `2^(|K|−1)` for any keyed function, so an attack above that workload is no threat | 5.11 | SPONGEFUNCS:1927 "requires guessing about2|K|−1 key values." and SPONGEFUNCS:1929 "2|K|−1 are therefore not a threat." |
| 33 | keystream prediction by state recovery costs `2^c`, no threat while `|K| < c` | 5.11.1 | SPONGEFUNCS:1941 "case of a large bitrate, the expected workload of this is2c calls to f , so as long as|K|< c this" |
| 34 | with a permutation, a recovered state runs back to the key when the key fills one block; a detected output cycle predicts the whole keystream | 5.11.1 | SPONGEFUNCS:1947 "for anyIV. If the keyK is in a singler-bit block, the value of this state allows the adversary" and SPONGEFUNCS:1951 "in part of an output sequenceZ, the adversary can predict the full sequenceZ." |
| 35 | with a permutation and the key in blocks of its own, tags recover the state after the key, which forges any tag, and a key in one block is recovered; MAC forgery by state recovery is no threat while `|K| < c − log2(m)` for `m` messages under one key | 5.11.2 | SPONGEFUNCS:1972 "separate r-bit blocks, the adversary can recover the state of the sponge just aĞer absorbing", SPONGEFUNCS:1974 "key ﬁts in a singler-bit block, the adversary can even recover the key. Note however that" and SPONGEFUNCS:1978 "c −log2(m) with m the maximum number of messages that can be MACed with the same" |
| 36 | a keyed sponge meets inner collisions at a data complexity of `2^(c/2)` blocks, after which forgery is easy | 5.11.2 | SPONGEFUNCS:1981 "expected data complexity of this is2c/2 blocks. Once an inner collision is observed, MAC" |
| 37 | a key after the message admits offline inner collisions, and a path to a state in a target message's absorb gives a second message under the same MAC | 5.11.2 | SPONGEFUNCS:1985 "by the key:t = ⌊F(M||K)⌋n. In this case, an adversary has the advantage that she can try" and SPONGEFUNCS:1988 "message, leading to a second message with the same MAC." |
| 38 | inner collisions are the only departure from a random oracle | 6.1 | SPONGEFUNCS:2053 "formly and independently distributed if no inner collisions occur during the queries." |
| 39 | that property forces the padding to be sponge-compliant, which makes the map from an input and an output block's index to that block's path injective | 6.1.1 | SPONGEFUNCS:2013 and SPONGEFUNCS:2029 "sponge-compliance imposes that the mapping from(M, i), with i the index of the output" |
| 40 | the distinguishing advantage with a permutation is bounded by `1 − e^(−N(N+1)/2^(c+1)) + N(N−1)/2^(r+c+1)`, against an adversary with no access to `f` | 6.2 | SPONGEFUNCS:2160 "Theorem 7. The ROdistinguishing advantage of the sponge construction when calling a random" and SPONGEFUNCS:2187 "this is with respect to an adversary that has no query access tof" |
| 41 | the differentiating advantage with a permutation is bounded, which is indifferentiability; the bound equals the probability of an inner collision at cost `N`, so it is tight, and it is better than a transformation's | 6.3 | SPONGEFUNCS:2576 "Theorem 9. The ROdiﬀerentiating advantage of the sponge construction calling a random permu-", SPONGEFUNCS:2598 "quence of queries of total costN, as derived in Section5.4.2. It follows that this bound is as" and SPONGEFUNCS:2600 "Remarkably, using a random permutation results in a beĴer bound than using a random" |
| 42 | sponges sharing one `f` under multi-rate padding are jointly as strong as the one with the smallest capacity; simple padding does not suffice, multi-rate padding separates the rates' domains, and the proof rests on the inner part being the state's last `c` bits | 6.5 | SPONGEFUNCS:2658 "Theorem 10.Given a random permutation (or transformation)f , diﬀerentiating the array of sponge", SPONGEFUNCS:2656 "simple padding is no suﬃcient", SPONGEFUNCS:2673 "pre-processing implements domain separation between the diﬀerentr values for a given" and SPONGEFUNCS:2715 "the sponge construction as the inner part of the state is systematically its lastc bits." |
| 43 | a smaller-capacity instance on the same `f` does not weaken another instance on its own | 6.5 | SPONGEFUNCS:2719 "security of that sponge instance. This is naturally not the case, as an adversary has access to" |
| 44 | any attack succeeds at most as on a random oracle plus the differentiating advantage, for preimages `q2^−n + N²2^−(c+1)`; preimage resistance at random-oracle level needs `c ≥ 2n`, collision resistance `c > n` | 6.6 | SPONGEFUNCS:2726 "is upper bounded by the sum of the success probability of the same aĴack on a random oracle", SPONGEFUNCS:2737 "sponge function is upper bounded byq2−n + N22−(c+1). If we assume that messages consist" and SPONGEFUNCS:2744 "level to pre-image aĴacks as a random oracle if its capacity is at least twice its output length." and SPONGEFUNCS:2745 "Making the same exercise for the resistance against collisions results in the conditionc > n." |
| 45 | the bound gives a provable lower workload for every generic attack, and multicollisions, long-message second preimages and herding all need inner collisions, so none costs below `√π2^(c/2)` | 6.6.1 | SPONGEFUNCS:2754 "implies strict upper bounds for the success probability, and hence a provable lower bound for", SPONGEFUNCS:2763 "the sponge construction the workload of these aĴacks cannot be below√π2c/2. As a maĴer" and SPONGEFUNCS:2764 "of fact, all these aĴacks imply the generation of inner collisions and hence they pose no threat" |
| 46 | randomized hashing raises the floor to `min(2^n, 2^(c/2))`, which stops at `2^(c/2)` for `c` between `n` and `2n` and gains nothing below `n` | 6.6.2 | SPONGEFUNCS:2774 "collision is min(2n/2, 2c/2) and for generating a second pre-imagemin(2n, 2c/2). Hence, if" and SPONGEFUNCS:2777 "from 2n/2 to 2c/2. If c < n, randomized hashing does not signiﬁcantly increase the security" |
| 47 | on a random oracle a key before or after the message gives a PRF at advantage `q2^−|K|`; a keyed sponge is bounded by `q2^−|K| + N²2^−(c+1)`, so its generic level needs `|K| < (c + 1 + a)/2` | 6.6.3 | SPONGEFUNCS:2788 "to the same random oracle. Note that the same reasoning is valid ifK is appended to the", SPONGEFUNCS:2801 "expressed in terms of the number of queriesq is upper bound byq2−|K|.", SPONGEFUNCS:2810 "q2−|K|+ N22−(c+1)." and SPONGEFUNCS:2816 "|K|< c + 1 + a" |

§§7.1.2 and 7.2 add the flat claim's definition, SPONGEFUNCS:2943, and the designers'
parameter advice, SPONGEFUNCS:2930 "Nowadays, a capacity ofc = 256 seems to oﬀer already a comfortable security margin." and SPONGEFUNCS:2931 "By further takingc = 512, one can say that when truncated ton = 256 bits, the random". Both are claims about choosing a capacity, and §4 and §9 read them.

## 3. Conventional

Generated from the binding obligations. The slot pins carry none (§1).
`RFC9861` carries 7, and they bind TurboSHAKE and KangarooTwelve on the
12-round member. The design gives this artifact four of them: two as the
reference shape of a sponge's interface (`docs/arcs/parts/crypto-primitives-K3.md:263-264`),
and two as the output-length floor, with the per-site length passed to `K27` (`:266-267`).

| binding line | in the reference shape | the same law for Keccak[c] | bug class |
|---|---|---|---|
| RFC9861:270 "output MUST be the same as if the function was called with M equal to" the concatenation | an incremental input interface, permitted at RFC9861:268 "Note that an implementation MAY propose an incremental input" | the absorb of KECCAKREF:235 runs over the padded input's blocks, and only the end of the input is padded | a piece padded or permuted on its own, or a partial block permuted before the next piece arrives |
| RFC9861:275 "in the requested order, it MUST be the same as if the function was" called with the summed length | an incremental output interface | FIPS202:28's prefix sentence (§2) | a request that permutes before its first byte, or drops the unread tail of a rate block |
| RFC9861:994 "security strength, L, the chosen output length, MUST be large enough" | the output length as a free integer | the floor of FIPS202:33 | a short length accepted where a strength is claimed |
| RFC9861:1005 "achieve 256-bit security strength, L, the chosen output length, MUST" | as RFC9861:994 | 256-bit collision strength needs 512 bits of output, RFC9861:1011 "output should be at least 512 bits." | a commitment read out shorter than 64 bytes |

Each further row is an assumption the published pseudocode bakes in.

| baked in | in the reference shape | bug class |
|---|---|---|
| the capacity is an integer, the rate its complement | KECCAKREF:228's one precondition and FIPS202:27 | a capacity of 0, of 1600 or above, or of 256 for a 256-bit collision claim passes |
| the suffix is part of the message | FIPS202:30's `M || 1111` | a caller forgets the suffix, appends it twice, or appends another use's |
| the suffix and the padding are separate steps | FIPS202:28's `pad(r, len(N))` over the suffixed `N` | a byte-wide implementation writes `0x1F` and `0x80` to the same last byte by assignment, where FIPS202:37 shows them merged as `0x9F` at q = 1 |
| the state starts as a value | KECCAKREF:233 `s = 0b` | a constructor that accepts a starting state lets a caller absorb from a state of its choosing, against KECCAKREF:223 |
| absorbing ends once | Algorithm 8 has no step from squeezing back to absorbing | an incremental interface that absorbs after squeezing, which is the duplex's behaviour (SPONGEFUNCS:394 "Unlike a sponge function that is stateless in between calls, the") under the sponge's name |
| the output length leaves the output's bits unchanged | FIPS202:28 | two keys derived from one input at two lengths, the shorter a prefix of the longer, FIPS202:33 |
| the key is bytes in the message | SPONGEFUNCS:594 "either M = K||M′or M = M′||K. Traditionally, such a function is called a pseudo-random" | a key after the message, row 37 of §2; and nothing marks the absorbed bytes secret |
| bits enter least significant first in each byte | FIPS202:35 "3. For each pair of integers (i, j) such that 0 i < m and 0 j < 8, let T [8i + j] = bij." | a suffix written from the top of the byte |

## 4. Carriers

Precedent counts from the bundle, comments excluded. Unbuilt carriers below:
the `Bits n` family with its byte order (`records/author-calls.md:626`), the
secrecy label on it (`:626`, expansion 4), the grade carrier (queue row GS2),
the key-and-context index (`K36`, `docs/arcs/crypto-primitives-arc.md:237`),
and an output length carried in a type (`K27`, `:228`). No sponge module exists
(`K4`, unminted), so a carrier whose form is built still refuses nothing until
`K4` uses it.

| # | precondition | carrier | form | precedent |
|---|---|---|---|---|
| 1 | `0 < c < 1600` and `r = 1600 − c`, FIPS202:27 and KECCAKREF:228 | the capacity as an erased index on the module's signature, ranging over the closed set of capacities in use; the rate derived from it at build | the erased index at `I64` is built; an erased index over a closed set is new, as in `docs/translations/keccak-p.md` §4 | erased index, 33 uses, `lib/ports/pool.port:27`; refinement, 7 uses, `lib/memory/mem-linear.chiral:27` |
| 2 | each use's capacity at or above its floor: 256-bit collision strength needs inner collisions at `2^(c/2)` out of reach, SPONGEFUNCS:2923 "inner collisions, for which the expected complexity is of the order2c/2, both forf a random", so `c ≥ 512` for the commitment (requirement 2's precondition, rendered here) | the capacity derived from a use label at build; no caller names a capacity | closed sum built; the use label's encoding is `K23`'s | closed sum, 155 uses, `lib/prelude/ord.chiral:14` |
| 3 | the output at least twice the collision strength, FIPS202:33 and RFC9861:1005 | the output length as a type index, 64 bytes for the commitment | unbuilt, `K27` | none |
| 4 | the padding is pad10*1 after the use's suffix, and sponge-compliant, SPONGEFUNCS:2013 | the module pads; it exports no padding function and takes no padding argument | module unbuilt | none in the bundle |
| 5 | the state starts at the root and the root is never input, KECCAKREF:223 | the state an opaque type whose one constructor takes no argument and yields the root | opaque form built as a porttype; an opaque pure state type is unbuilt | `lib/capability/secret.chiral:21`, whose comment at `:19` reads "No constructor exists" |
| 6 | absorbing precedes squeezing, once, SPONGEFUNCS:363 | the phase as an index on the state type, a closed sum of two; absorb takes an absorbing state, the first squeeze turns it | indexed data built at an `I64` index; an index ranging over a closed sum is new, as row 1's closed set. The record carries no function field, so the lowering gap stays clear | indexed data, 15 uses; `lib/memory/mem-region.chiral:23-24`, indexed by `(n I64)` |
| 7 | one state threaded once, so a copy cannot be squeezed twice into repeated output | a linear binder on the state | built; whether the sponge state is linear is open, `C12`, decided at the design of `K4` (`docs/arcs/crypto-primitives-arc.md:1147`) | linear binder, 142 uses, `lib/typing/reflect-floor.chiral:33` |
| 8 | the function reads no clock, RNG or state outside its input | `(cat A)`, an empty effect row by derivation | built | category A module, 15 uses, `lib/crypto/chacha.chiral:15` |
| 9 | every use runs at 24 rounds, `records/author-calls.md:639` | the module calls the permutation with its round index fixed at 24, and takes no round count | owed, `crypto-primitives/K2` and `K4` | the permutation's index, `docs/translations/keccak-p.md` §4 |
| 10 | uses are separated in the input domain, FIPS202:29 and SPONGEFUNCS:569 | the use label as a closed sum, its encoding absorbed before the message | closed sum built; the encoding is `K23`'s | closed sum, 155 uses |
| 11 | in key derivation, the absorbed key is a secret, SPONGEFUNCS:592 | the secrecy label in on the key and out on the derived key | unbuilt: label and grade carrier. `records/author-calls.md:660` is `unreviewed` | custody alone: the opaque `Secret`, `lib/capability/secret.chiral:21`, which refuses no branch on what it reveals |
| 12 | in key derivation, the derived key is indexed by its key and context | erased key and context terms on the derived key | unbuilt, `K36` | the erased index idiom, `lib/memory/mem-region.chiral:23-24` |
| 13 | in key derivation, the length and type of the derived key enter the input, FIPS202:34, and the whole input is an injective encoding of key and context, RFC9861:1020 | the derivation absorbs its output-length index and its use label, in an encoding fixed as injective | unbuilt, `K27` and `K23`; the encoding is `K23`'s and `K35`'s | none |
| 14 | in key derivation, the key first and padded to its own block, SPONGEFUNCS:598 and SPONGEFUNCS:603 "keyed sponge the keyK is padded to a complete input block, one can compute the state" | the derivation takes the key as its own argument and absorbs it first | the mode's choice, `K35` and `K4` | none |
| 15 | bits enter each byte least significant first, FIPS202:35, and the suffix and padding bytes are FIPS202:37's | byte order as a named, typed operation on `Bits n` | unbuilt, `Bits n`; the permutation's lane load is `docs/translations/keccak-p.md` §4's | none |

Fifteen preconditions. The carrier form is built for seven of them (rows 1 in
part, 2, 5 in part, 6 in part, 7, 8, 10) and unbuilt for eight. None refuses today,
since `K4` is unminted.

**Requirement 2's precondition** (`docs/arcs/crypto-primitives-arc.md:102-106`)
is rows 1 and 2. At one width with the capacities above, a state too small for
its capacity never arises; the refusal that bites is a capacity below its use's
floor, a commitment at 256 among them. The gate row that shows it is `K4`'s.
The arc's text still places the refusal on the permutation, and moving it is
the revisit `records/crypto-primitives.md:146` names.

**Requirement 9's four placements** (`docs/arcs/crypto-primitives-arc.md:1150-1195`),
as the design states them (`docs/arcs/parts/crypto-primitives-K3.md:295-300`):

| placement | the commitment and a hash | key derivation |
|---|---|---|
| type indices | the round count, 24; the capacity per use; a use label (`K23`); the output length (`K27`, unbuilt) | the same, and the derived key's key and context (`K36`, unbuilt) |
| grades in and out | public in, public out | the secrecy label in on the key and out on the derived key (label and grade carrier unbuilt, GS2) |
| witness | none; the sponge makes no check, and comparing a recomputed commitment is `K50`'s | none |
| effects | none; the sponge is stateless between calls, SPONGEFUNCS:394 | none |

**The absorbed key, settling nothing.** Unkeyed, the sponge handles no secret.
In key derivation the absorbed key is a secret, and the rule for how a secret
may drive time is `records/author-calls.md:660`, `unreviewed`, with
`records/findings.md` FD-88 as its research. This artifact takes no position on
it.

⚑ **The lowering gap stays clear.** An index on a record whose fields
hold functions does not lower (`lib/lowering/upper/specialize-singleton.chiral:99-118`).
Rows 1, 6 and 9 put their indices on the signature and on a state record that
carries no function field.

## 5. Refusals

Derived from §4. Every row is owed, since no module exists; the right column
names what it waits on.

| no longer constructible | by | today |
|---|---|---|
| a capacity of 0, of 1600 or above, or outside the set in use | row 1 | owed, `K4`; the closed-set index is new |
| a commitment at a capacity below 512 | row 2 | owed, `K4`, and `K23` for the label |
| a commitment read out shorter than 64 bytes | row 3 | owed, `K27` |
| a caller-supplied padding, or a message with no suffix or the wrong one | rows 4 and 10 | owed, `K4` and `K23` |
| a sponge started from a state of the caller's choosing | row 5 | owed, `K4` |
| absorbing after squeezing under the sponge's name | row 6 | owed, `K4`; the closed-sum index is new |
| one state squeezed twice into repeated output | row 7 | owed, `K4`, and `C12` open |
| a use that reads a clock, an RNG or outside state | row 8 | owed, `K4`; refused by derivation once the module is `(cat A)` |
| a commitment or a derivation at 12 rounds | row 9 | owed, `K2` and `K4` |
| a derived key whose type omits its key and context | row 12 | owed, `K36` |
| two derivations from one input at two lengths, prefix-related | row 13 | owed, `K27` and `K23` |
| a secret key driving a branch or an index | row 11 | owed, and `records/author-calls.md:660` is `unreviewed` |
| a lane or a byte read in the wrong bit order | row 15 | owed, `Bits n` unbuilt |

## 6. Invariant core

The arithmetic does not move. Every form of this object computes the same output
from the same input, capacity, suffix and length, and these stay byte-identical:

- the permutation, Keccak-p[1600, 24], with everything [[translations/keccak-p]] §6 lists;
- the state's starting value, KECCAKREF:233;
- the capacity and the rate: for the commitment `c = 512` (`records/author-calls.md:670`) and a rate of 1088 bits or 136 bytes, KATSHAKE256:1; for any other capacity a use adopts, the rest of the width, KECCAKREF:219, and no vector here pins a capacity other than 256, 512 or 1024 (§7);
- the absorb, each rate block XORed into the outer part and the whole permuted, KECCAKREF:235, and the bytes of a block entering the lanes as `docs/translations/keccak-p.md` §6 orders them;
- the suffix, `1111` for SHAKE256, FIPS202:30 "SHAKE256(M, d) = KECCAK[512] (M || 1111, d)", and `01` for the hashes, FIPS202:29 "SHA3-256(M) = KECCAK[512] (M || 01, 256)", appended to the message bit string before padding;
- multi-rate padding after the suffix, KECCAKREF:144 and FIPS202:28 "2. Return P = 1 || 0j || 1.", and for a byte-aligned message the last bytes of FIPS202:37, `0x1F` opening the XOF's padding and `0x06` the hash's;
- bits within a byte least significant first on input, FIPS202:35, and on output by the inverse map, FIPS202:36 "3. For each pair of integers (i, j) such that 0 i < m and 0 j < 8, let bij = T [8i + j].";
- the squeeze, the first rate block read before any further permutation, FIPS202:28, and its bytes leaving the lanes in the order `docs/translations/keccak-p.md` §6 gives an output block;
- the output's first `d` bits, so the commitment is the first 64 bytes of SHAKE256's output, FIPS202:28.

**The published vectors apply unmodified, since each use keeps the published
suffix.** SHAKE256's suffix `1111` gives KATSHAKE256's 2,048 answers, and §7
names which entries a gate reads. The commitment is exactly SHAKE256, suffix
included, with its use label inside the message, so those answers check the
bytes it ships (`records/author-calls.md:673`). ⚑ 2026-10-03, CP-18: this said
the suffix was `K23`'s to keep or replace, and that a separator of this tree's
own would take the commitment off the vectors. A form that computes the same output another way is conforming,
FIPS202:31's equivalent-steps sentence, and owes the list above. The formulas
stay as published, and a change of arrangement owes its own evidence
(`records/author-calls.md:621`).

## 7. Laws and pins

The gate rows belong to `crypto-primitives/K4`; this section sorts the
instruments and invents no check.

| law | instrument | reaches |
|---|---|---|
| incremental absorb equals the absorb of the concatenation | law on split points of each pinned input, against the one-shot answer | §3's first row, the RFC9861:270 shape |
| incremental squeeze is a prefix of the longer squeeze | law: the first `d` bytes of a 512-byte answer equal the `d`-byte answer for every `d` read | §3's second row; FIPS202:28 and FIPS202:33 |
| padding is between 2 bits and a block plus one, and the padded length a multiple of the rate | law on every message length modulo 136 bytes | §2 rows 1 and 2 |
| padding is injective | law on message pairs differing in length by one byte across the block boundary | §2 row 1 |
| the commitment is SHAKE256 read to 64 bytes | pin, below; the commitment keeps the published suffix (`records/author-calls.md:673`). ⚑ 2026-10-03, CP-18: was "while the commitment keeps the published suffix (§6)", a condition `:673` settled | the whole object at `c = 512` |
| a refused capacity or length does not construct | a negative compile row | §5 |

**Which entries a gate reads.** `KATSHAKE256` holds 2,048 entries, message
lengths from KATSHAKE256:3 "Len = 0" to KATSHAKE256:8191 "Len = 2047" bits,
each with 512 bytes squeezed. 256 of them are byte-aligned, and a byte-oriented
input reaches those 256 alone. The gate reads each twice: in full, which spans four
136-byte rate blocks with three permutations between reads, and at its first
64 bytes, which is the
commitment. The empty message's commitment is the first 128 hex digits of the
line, KATSHAKE256:5 "Squeezed = 46B9DD2B0BA88D13233B3FEB743EEB243FCD52EA62B81B82B50C27646ED5762FD75DC4DDD8C0F200CB05019D67B592F6FC821C49479AB48640292EACB3B7C4BE".
The padding's byte cases sit at the block boundary:

| entry | message bytes | last-byte case, FIPS202:37 |
|---|---|---|
| KATSHAKE256:4291 "Len = 1072" | 134 | q = 2, `0x1F80` |
| KATSHAKE256:4323 "Len = 1080" | 135 | q = 1, `0x9F` |
| KATSHAKE256:4355 "Len = 1088" | 136 | a full block, the padding in a block of its own |
| KATSHAKE256:3 "Len = 0" | 0 | the padding alone, one block |

The 1,792 entries of other bit lengths reach an input of any bit length, which no
ruling asks for; their message encoding goes unquoted here, and no gate reads them.

**The pins beside it.** KATSHA3256:1 "# Keccak(input|01)[r=1088, c=512] truncated to 256 bits, or SHA3-256 as in FIPS 202 standard" runs the commitment's capacity under the other suffix, so it pins the suffix and the hash padding of FIPS202:37 at the same rate.
KATSHA3512:1 "# Keccak(input|01)[r=576, c=1024] truncated to 512 bits, or SHA3-512 as in FIPS 202 standard" and KATSHAKE128:1 "# Keccak(SakuraSequential|11)[r=1344, c=256], or SHAKE128 as in FIPS 202 standard" pin capacities no use here runs.
They reach the module only if `K4` admits those capacities, which §4's row 1 refuses unless one is a use's; `K4`'s key derivation capacity decides whether `KATSHAKE128` is read.

**Constants carry no structure.** The suffix bits and the padding bytes are the
object's only constants beyond the permutation's, and the byte-aligned entries
at the four boundary lengths above are what reach them.

## 8. Push

Generated by crossing the properties the object lacks against the carriers
available.

**What the object lacks, and what reaches it.**

| lack | source | carrier | owner |
|---|---|---|---|
| the output length does not enter the output, so two lengths over one input are prefix-related | FIPS202:33, FIPS202:34 | the length as a type index, absorbed in key derivation | `K27`, `K35`, `K23` |
| the message is the only input, with no IV, key or domain beside it | SPONGEFUNCS:560 | the use label and the key as typed arguments the module absorbs in a fixed order, key first | `K23`, `K35`, `K4` |
| uses on one permutation are jointly as strong as the smallest capacity among them | SPONGEFUNCS:2658, SPONGEFUNCS:2719 | the closed set of capacities on the 24-round module makes the smallest one a visible line of the module | `K4`, choosing key derivation's capacity |
| the round count is invisible to the use | `docs/translations/keccak-p.md` §8's push | the round index fixed at 24 inside the sponge module | `K2`, `K4` |
| collision attacks reach 6 of 24 rounds and preimage attacks 5; distinguishers on the sponge reach 9, KECCAKCRYPT:369 "This allowed them to build distinguishers for the different SHA-3 variants up to 9 rounds" | KECCAKCRYPT:249 "This optimization enables them to construct collision attacks on up to 6 rounds, with a complexity of 2<sup>232.29</sup> on 6-round SHAKE256." and KECCAKCRYPT:225 "yielding different preimage attacks with complexities ranging from 2<sup>100.5</sup> for 5-round SHAKE128 to 2<sup>254.33</sup> for 5-round SHAKE256." | none; a type changes which calls can be written and adds no rounds | the permutation's margin, `docs/translations/keccak-p.md` §8 |

**Where the forms reach past the standard.** The standard states the capacity
as a parameter and its floor in a table; with the capacity derived from the use
label, a commitment at 256 is unwritable. It states the root state in a sentence;
with an opaque state and one argument-free constructor, no other start exists.
It states the prefix property as a caution to protocol designers; with the length
in the type and in the derivation's input, the related-output key pair of
FIPS202:34's example does not construct.

**One push across neighbours.** If a name is read from the same sponge over the
same content under the same suffix, FIPS202:33 makes a 24-byte name the
commitment's first 24 bytes. `records/author-calls.md:638`
gives them two carriers; the use label keeps their outputs independent, and
its encoding is `K23`'s.

**What the neighbouring rows read here.** Each stays its own.

| row | reads | designs |
|---|---|---|
| `K4`, the sponge module (`docs/arcs/crypto-primitives-arc.md:205`) | the object, §4's fifteen carriers, the capacity floor, §7's entries | the module, its gate rows, key derivation's capacity, `C12` |
| `K50`, the commitment (`:848`) | Keccak[512] read to 64 bytes, the strength of FIPS202:32 at d = 512, §6's vectors | the type, the record, the witnesses |
| `K5`, the mark, and `K22`, the regime split (`:206`, `:223`) | the unkeyed sponge, the output-length floor, the prefix relation above | the name's length and its type |
| `K35`, key derivation (`:236`) | the sponge keyed by its input, §2 rows 18 to 20 and 47, FIPS202:34 | the hierarchy and its inputs |
| `K23`, the domain separator, and `K28`, the `alg` field (`:224`, `:229`) | the published suffixes, SPONGEFUNCS:584's namespace form, the instance table of §2 | the encoding and the closed sum; the published suffix stays (`records/author-calls.md:673`). ⚑ 2026-10-03, CP-18: this listed whether the published suffix stays among `K23`'s designs |
| `K6`, the tree mode (`:207`) | the Sakura compatibility of FIPS202:30 "The italicized suffix (i.e., 11) provides compatibility for RawSHAKE128 and RawSHAKE256 with the Sakura coding scheme [6]." and `RFC9861:369`, passed on in §9 | the tree mode |

## 9. Limits

| limit | why no carrier reaches it | owner |
|---|---|---|
| the flat sponge claim, KECCAKREF:257, with its definition at SPONGEFUNCS:2943 | a claim bounds an attacker's success, and a type changes which calls can be written | the permutation's design; `docs/translations/keccak-p.md` §2's stance |
| SPONGEFUNCS:2721, the workload `N` counts every call to the permutation and its inverse | an attacker's count is outside the program | none |
| the federal duties of `FIPS202:5` and `FIPS202:6`, which bind the 24-round modes this object instantiates | carried by `docs/translations/keccak-p.md:354-355`; no form reaches a person's legal duty | outside this tree's scope as written |
| RFC9861:259 "not support a domain separation byte, D MUST be the `1F`." | it binds TurboSHAKE's default byte, and no use runs a 12-round sponge (`records/author-calls.md:639`) | passes, unreachable |
| RFC9861:369 "that does not support a customization string parameter, C MUST be the" empty string | it binds KangarooTwelve, which this tree adopts nowhere | passes to `K6` if its tree mode takes that form |
| `RFC9861:178`, the RFC 2119 boilerplate | it defines keywords and binds nothing | none |
| constant time on the absorbed key in key derivation | the label and the grade carrier are unbuilt, and the rule is undecided | `records/author-calls.md:660`, `unreviewed`; `records/findings.md` FD-88 |
| exhaustive search on a derived key's source key, SPONGEFUNCS:1927 | it holds for any keyed function | `K35`, by key length |
| the source key's min-entropy, RFC9861:1024 | a type carries no measure of the entropy behind a value | `K35`, by the key's source |
| the 1,792 bit-length entries of each answer file | no ruling asks for an input of any bit length, and their encoding is unquoted | none until a bit-string input is asked for |
| spans absent from a transcription | `FIPS202`, `KECCAKREF`, `SPONGEFUNCS` and `SPONGEINDIFF` are transcribed, and a duty or property missing from one may be in its source | a raw pin of each |
