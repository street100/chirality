---
node: translation-shamir-gf256
layer: reference
related: [translations/README, translations/keccak-sponge, arcs/crypto-primitives-arc, definitions/working-discipline, index]
status: current
updated: 2026-10-04
---

# Translation: shamir-gf256

> One published object rendered into this tree's forms. The mathematics is
> external and stays external. Every quote below carries a pinned citation in
> the form `ID:LINE "span"`, resolvable by `tools/xlat/xlat.sh check`.

The object is Shamir's (k, n) threshold scheme, each secret byte the free term
of its own polynomial over GF(256) under the AES field polynomial 0x11B, joined
by Lagrange interpolation at zero, together with the two published ways to give
a sharing new shares of the same secret: a fresh split, and the addition of a
sharing of zero. Two minted elements read it. E220 (`crypto-primitives/K59`,
design `docs/arcs/parts/crypto-primitives-K59.md`) splits and joins. E221
(`crypto-primitives/K62`, design `docs/arcs/parts/crypto-primitives-K62.md`)
refreshes by a fresh split inside the ceremony and re-issues one holder's share
by interpolation at its index. Arc requirement 1
(`docs/arcs/crypto-primitives-arc.md:98-100`) puts this artifact before either
module. Nothing below designs a module, a gate row or a share format.

## 1. Source

| slot | source | origin, lines | state |
|---|---|---|---|
| construction | `SHAMIR79` | transcribed, 218 | run |
| construction | `TSSDRAFT` | raw, 1,456 | run |
| field | `FIPS197` | transcribed, 2,228 | run, pinned by this run |
| properties | `SHAMIR79` | transcribed, 218 | run |
| limits | `TSSDRAFT` | raw, 1,456 | run |
| known-gaps | `SLIP39` | raw, 433 | run |
| vectors | `TSSDRAFT` | raw, 1,456 | run |
| refresh | `HJKY95` | transcribed, 607 | run |

The manifest is the one `tools/xlat/xlat.sh gather shamir-gf256` prints. No slot is UNRUN, and
two slots are thin, which the rows below name rather than fill. Six pins stand
beside the slots: `SLIP39VEC` (raw, 406), `VAULTSHAMIR` (raw, 246) and `SSSSC`
(raw, 639), read by `records/findings.md` FD-106; and `MPSS07` (transcribed,
5,438) and `CHURP19` (transcribed, 2,977), read with `HJKY95` by FD-110
(`records/findings.md:3896`). `VAULTSHAMIRT` is FD-106's and is not read here.

⚑ **Three slot pins are transcriptions, and the construction is one of them.** A
span absent from a transcription may still be in the source.

- `SHAMIR79` is pdf.js text of a two-column page. Page 1 interleaves the columns
  (lines 1 to 120), and subscripts come through as `~` or vanish, so `D1` reads
  `D~` and the coefficient list reads SHAMIR79:144 "coefficients a~ . . . . . ak_~ in q(x) are randomly chosen". No mangled line is
  leaned on for a symbol.
- `HJKY95` is the Springer copy's own OCR layer. Subscripts are lost and words
  are misread (SHAMIR79's `D` is HJKY's `x`, read as `t`, `z` or `2` in
  places). Quotes below were chosen intact around the errors.
- `FIPS197` is the 2001 edition read by pdf.js one column at a time.
  Superscripts fall onto the line above, so the field polynomial reads
  FIPS197:449 "m(x) = x + x + x + x +1 , (4.1)" with its exponents `8 4 3` on
  FIPS197:448. The hexadecimal form on the next page states it whole,
  FIPS197:452 "or {01}{1b} in hexadecimal notation." The 2023 update
  (`NIST.FIPS.197-upd1.pdf`) was fetched and read and is not pinned. It drops the `{57} • {83}`
  example the tree's anchors rest on, and that is why the 2001 edition is the pin.

**The thin slots.** *Properties*: no pin enumerates the plain scheme's
properties beyond Shamir's own list of four (SHAMIR79:168-197) and his
threshold definition, so §2 gives those and every statement the other pins
add, and claims no enumeration beyond them. *Known gaps*: SLIP-0039 states the
one published caution about partial leakage. The leak from reusing coefficients
across two splits is derived and appears in no pin (FD-106 item 2,
`records/findings.md:3840`). Nothing here supplies a quote for it.

**Obligations, by `xlat obligations` on every pin behind a slot or beside one.**

| pin | binding | weaker |
|---|---|---|
| `SHAMIR79` | 0 | 0 |
| `TSSDRAFT` | 11 | 8 |
| `FIPS197` | 0 | 0 |
| `SLIP39` | 13 | 4 |
| `HJKY95`, `MPSS07`, `CHURP19` | 0 each | 0 each |
| `SLIP39VEC`, `VAULTSHAMIR`, `SSSSC` | 0 each | 0 each |

The scan matches upper-case RFC 2119 keywords, and four of these pins are
transcriptions. Reading the construction sections by hand finds lower-case
duties, disposed here:

| duty | disposition |
|---|---|
| TSSDRAFT:471 "inconsistent.  An error should be reported, and processing must" halt, on shares of unequal length | carried, §4 row 7 |
| TSSDRAFT:484 "error condition has occurred; this fact should be reported, then" the procedure must halt, on two equal indices | carried, §4 row 4 |
| TSSDRAFT:479 "arbitrary, but must be consistent throughout this algorithm.)" | carried, §4 row 5 |
| TSSDRAFT:1032 "The random source must be tested to ensure that it has high min-" entropy | §9 |
| TSSDRAFT:1133 "The confidentiality of the shares generated by TSS should be" protected | §9 |
| HJKY95:54 "Previous shares become obsolete and should be safely erased." | §4 row 13 in part, §9 for the rest |

## 2. Object

**The definition of a threshold scheme.** Shamir divides data `D` into `n`
pieces so that SHAMIR79:95 "knowledge of any k or more D i pieces makes D" easily
computable, and SHAMIR79:97 "knowledge of any k - 1 or fewer Di pieces leaves D"
SHAMIR79:98 "completely undetermined (in the sense that all its"
SHAMIR79:99 "possible values are equally likely)." The abstract states the same
bound, SHAMIR79:21 "k - 1 pieces reveals absolutely no information about D."
No pin uses the words "perfect secrecy". The paper's sense is equiprobability
(FD-106 item 1).

**The construction, as published.** It rests on SHAMIR79:124 "Our scheme is based on polynomial' interpolation:"
k points with distinct `x` fix SHAMIR79:127 "polynomial q(x) of degree k - 1 such that q(x) =yi for all"
points. The pieces are SHAMIR79:133 "D~ = q(1) . . . . . D i = q(i) . . . . . D n = q(n)." with `q(0) = D`,
and k of them rebuild it, SHAMIR79:136 "q(x) by interpolation, and then evaluate D = q ( O ) ."

**The field, as published.** The paper works over the integers modulo a prime,
SHAMIR79:141 "modulo a prime number p forms a field in which inter-" polation is possible,
with SHAMIR79:143 "pick a prime p which is bigger than both D and n." For long data it
splits the secret, SHAMIR79:160 "blocks of bits (which are handled separately) in order to",
and bounds the block from below, SHAMIR79:163 "value of p is n + 1 (there must be at least n + 1 distinct".
⚑ **GF(256) is not in the paper.** It is the reading the tree takes, after
FD-106 item 1: the secrecy argument uses only that one polynomial of degree
k − 1 passes through any k points of a field. The GF(256) form is published by
others. TSS works per octet, TSSDRAFT:959 "Each octet is treated as an element of the finite field GF(256).  The",
and names the difference from Shamir, TSSDRAFT:964 "Shamir's original description treats the secret as a large integer".
SLIP-0039 does the same, SLIP39:80 "Shamir's secret sharing scheme is applied separately to each byte of the shared secret and GF(256) is used as the underlying finite field".

**The field GF(256).** FIPS 197 defines it. Addition is XOR, FIPS197:431 "the XOR operation (denoted by ¯ ) - i.e., modulo 2 - so that 1¯1 = 0 , 1¯ 0 = 1 , and 0 ¯ 0 = 0 .",
so FIPS197:432 "Consequently, subtraction of polynomials is identical to addition of polynomials."
Multiplication is FIPS197:445 "multiplication of polynomials modulo an irreducible polynomial of degree 8. A polynomial is"
whose AES choice is FIPS197:449 `m(x) = x^8 + x^4 + x^3 + x + 1`, FIPS197:452 "or {01}{1b} in hexadecimal notation."
The result is a field, FIPS197:483 "multiplication defined as above, has the structure of the finite field GF(2 )."
Each nonzero element has an inverse by the extended Euclidean algorithm, FIPS197:473 "inverse of b(x), denoted b (x), can be found as follows: the extended Euclidean algorithm [7] is".
Multiplication by `x` is FIPS197:493 "conditional bitwise XOR with {1b}. This operation on bytes is denoted by xtime()."
TSS names the same field, TSSDRAFT:1358 "unique irreducible polynomial with minimum weight of degree 8 over"
GF(2), TSSDRAFT:1361 "used by the Advanced Encryption Standard (AES)." It also defines its
operations by tables, TSSDRAFT:256 "are defined in terms of two tables, the EXP table (Figure 1) and the"
LOG table, with the product TSSDRAFT:269 "operation returns 0x00.  Otherwise, the value EXP[ (LOG[X] + LOG[Y])"
taken TSSDRAFT:270 "   modulo 255] is returned." Its tables are printed in full at TSSDRAFT:290-321
and TSSDRAFT:340-371, beginning TSSDRAFT:290 "0x01, 0x03, 0x05, 0x0f, 0x11, 0x33, 0x55, 0xff," with EXP[0] = 1 and
generator 0x03. Division by zero is an error, TSSDRAFT:274 "the operation returns 0x00.  If Y is equal to 0x00, then the input is".
Both implementations pinned agree on 0x11B. Vault reduces without a branch,
VAULTSHAMIR:122 "r = (-(b >> i & 1) & a) ^ (-(r >> 7) & 0x1B) ^ (r + r)", and `ssss`
takes it from a table whose first triple is SSSSC:64 "4,3,1,5,3,1,4,3,1,7,3,2" (FD-106 item 5).

**The split over GF(256).** TSS gives one octet's share as
TSSDRAFT:386 "f(X, A) =  GF_SUM A[i] (*) X^i" over `i = 0..M−1`, defined only for
TSSDRAFT:382 "The function f takes as input a single octet X that is not equal to". Per secret octet,
TSSDRAFT:413 "An array A of M octets is created, in which the array element A[0]"
holds the secret octet, and TSSDRAFT:415 "..., A[M-1] contain octets that are selected independently and"
TSSDRAFT:416 "uniformly at random.  For each share, the value of f(X,A) is" computed.
The indices: TSSDRAFT:406 "Index is an octet other than the all-zero octet.  All of the Share" and
TSSDRAFT:407 "Indexes used during a share generation process MUST be distinct."
A share is its index and one octet per secret octet, TSSDRAFT:420 "After the procedure is done, each share contains one more octet than".
Shamir's own coefficient condition is SHAMIR79:145 "from a uniform distribution over the integers in [0, p),",
and SLIP-0039's is SLIP39:151 "be generated randomly, independently with uniform distribution."

**The join, Lagrange at zero.** TSS defines the weight
TSSDRAFT:438 "L_i(U) = GF_PRODUCT   -------------" with numerator `U[j]` and denominator
`U[j] (+) U[i]`, TSSDRAFT:442 "excluding the value i.  (This function is equal to ith Lagrange"
function, evaluated at zero.) The denominator is never zero because
TSSDRAFT:452 "expression is never equal to zero because U[i] is not equal to U[j]".
The secret octet is TSSDRAFT:459 "I(U, V) =  GF_SUM  L_i(U) (*) V[i]." With surplus shares,
TSSDRAFT:466 "reconstruction operation is greater than the threshold M, then M"
of them are used, chosen TSSDRAFT:468 "used to select the shares can be arbitrary."
SLIP-0039 states interpolation at any point, SLIP39:134 "\large f_k(x) = \sum_{i=1}^m y_i[k] \prod_{\substack{j=1 \cr j \neq i}}^m \frac{x - x_j}{x_i - x_j}",
which is the re-issue form when `x` is a holder's index.

**The secrecy argument, and its condition.** With k − 1 pieces revealed, for
each candidate `D′` the opponent SHAMIR79:149 "[0, p) he can construct one and only one polynomial"
through them, and SHAMIR79:151 "for the k - 1 given arguments. By construction, these p"
SHAMIR79:152 "possible polynomials are equally likely, and thus there is" nothing to deduce.
The condition is the uniform draw of SHAMIR79:145 above, fresh per secret. The
argument holds per polynomial, so in GF(256) it holds per byte with that byte's
coefficients uniform and independent of every other byte's, as TSSDRAFT:415 and
SLIP39:151 require. The index must be nonzero, since `f(0)` is the secret
(TSSDRAFT:382 above). TSS ties the draw to key quality,
TSSDRAFT:1127 "share generation process by cryptographically strong; it MUST be" suitable for keys.

**Shamir's listed properties**, the paper's own enumeration:

| # | property | pin |
|---|---|---|
| 1 | a piece is no larger than the secret | SHAMIR79:171 "(1) The size of each piece does not exceed the size of the" |
| 2 | with k fixed, pieces can be added or deleted without touching the others | SHAMIR79:173 "(2) When k is kept fixed, D~ pieces can be dynamically" |
| 3 | the pieces can be changed with the secret kept, by a new polynomial with the same free term | SHAMIR79:181 "(3) It is easy to change the D i pieces without changing" and SHAMIR79:183 "q(x) with the same free term. A frequent change of" |
| 4 | tuples of values give a hierarchical scheme | SHAMIR79:188 "(4) By using tuples of polynomial values as Di pieces, we" |

Row 3 carries the published reason for refreshing: SHAMIR79:185 "exposed by security breaches cannot be accumulated"
SHAMIR79:186 "unless all of them are values of the same edition of" the polynomial. Pieces
of two editions do not combine into the secret.

**What the other pins add.** The GF(256) form caps the number of shares,
TSSDRAFT:970 "that the number of shares that can be generated cannot be greater"
than 255. The plain scheme authenticates nothing. TSS adds a hash for that,
TSSDRAFT:510 "A robust TSS system, or RTSS, is one that provides security even when"
shares are crafted, and SLIP-0039 a digest share at a second point,
SLIP39:76 "We propose that given a secret, *T* &minus; 2 shares be generated randomly". SLIP-0039 also
states the open question about partial leakage, SLIP39:400 "we are not aware of any proof that Shamir's secret sharing scheme is secure in scenarios where partial information about the shares is leaked".

**Refresh by a fresh split.** Property 3 above: a new polynomial with the same
free term. This is E221's shape, rebuilt inside the ceremony and split again
(`docs/arcs/parts/crypto-primitives-K62.md:209-219`). Its correctness and its
secrecy are the split's, read twice.

**Refresh by a sharing of zero.** HJKY renew a sharing at each period
HJKY95:53 "in an interactive update protocol, after which they hold completely new shares of"
the same secret, and HJKY95:54 "Previous shares become obsolete and should be safely erased."
They work over a prime field, HJKY95:300 "We assume an initial stage where a secret", at degree k and
threshold k + 1 (one more than this artifact's k − 1 and k). The polynomial is
renewed HJKY95:312 "Z,, we can update this polynomial by adding it to a k degree random polynomial"
with value zero at zero, each server's part chosen at
HJKY95:321 "random by the ith server subject to the condition bi(0) = 0", and each server
adds what the others send to its share. The secrecy claim is
HJKY95:343 "knows no more than k shares (possibly" in each period,
HJKY95:344 "a different set of shares in each period) learns nothing about the secret."
Its condition is a passive adversary, HJKY95:330 "This protocol solves the share renewal problem against a",
and secret channels, HJKY95:334 "with perfect secrecy. This allows us to prove the information-theoretic secrecy of"
the scheme. An active server HJKY95:347 "can cause the destruction of the secret by dealing inconsistent share updates or"
by a nonzero free term, so HJKY95:350 "Namely, we adapt to our scenario Feldman's verifiable secret sharing scheme",
which rests on discrete log (FD-110 item 2). The bound on corruption is
HJKY95:67 "Our solution to the proactive secret sharing problem can support up to k ="
n/2 − 1, and HJKY95:71 "we assume a broadcast channel and synchrony (as in VSS)".
Successors keep the same arithmetic, under asynchrony at MPSS07:885 "n = |U | = 3t + 1, which is optimal for an asynchronous protocol"
and with a changing committee at CHURP19:110 "security against an active adversary that compromises t <n/2 nodes",
and both verify with discrete-log or pairing commitments, MPSS07:696 "Our approach uses a simple Feldman VSS, and the technique for generating new"
and CHURP19:577 "to Exp-CHURP-B that only relies on DL and no trusted setup."

**Share recovery.** A lost share is rebuilt without exposing the others:
HJKY95:484 "A straightforward way to reconstruct the shares zr = f”)(r) for r E B, is to let each"
server send its share, which exposes the secret, so instead every server
HJKY95:489 "deals a random k-degree polynomial" vanishing at the lost index, and the sum is sent so that the holder can
HJKY95:491 "send these new shares to Pr, to allow it to compute zr without letting Pr learn"
the others. E221's `reissue` evaluates at the lost index inside the ceremony
instead, where the secret is already whole (`docs/arcs/parts/crypto-primitives-K62.md:211-217`).
HJKY's form is held for separate holders, K62 Q2, and is not built.

## 3. Conventional

Generated from the binding obligations. `TSSDRAFT` carries 11 and `SLIP39` 13.

| binding line | in the reference shape | bug class | disposition |
|---|---|---|---|
| TSSDRAFT:151 "The key words" | boilerplate | none | none |
| TSSDRAFT:195 "The number of shares N that will be generated MUST be between the" threshold and 255 | N and M as two free integers | N < M, so no set of shares joins; N > 255, so an index repeats or wraps to 0 | carried, §4 rows 3 and 4 |
| TSSDRAFT:407 "Indexes used during a share generation process MUST be distinct." | the index an octet the caller supplies | two shares at one index, so a set of k is a set of k − 1 | carried, §4 row 4 |
| TSSDRAFT:1127 "share generation process by cryptographically strong; it MUST be" key-grade | the coefficients drawn inside the split from any source | a predictable or reused draw, the leak of §8 | carried, §4 row 8 |
| TSSDRAFT:566 "MUST be checked during the reconstruction process, and that" with TSSDRAFT:567 "process MUST halt and return an error if the number of shares" is short | the threshold read from a share's header | a join from k − 1 that returns a wrong secret with no error | carried, §4 row 6 |
| TSSDRAFT:542 "with a particular secret MUST use the same value Identifier.  When" and TSSDRAFT:544 "shares used as input MUST have the same value.  The value of the" | an identifier field in the RTSS format | shares of two splits joined, a wrong secret with no error | carried in substance by the split index, §4 row 9; the field itself passes, §9 |
| TSSDRAFT:522 "MUST support the SHA-256 hash algorithm [SHS]." | RTSS robustness | none in the plain scheme | §9 |
| TSSDRAFT:773 "If a code has a free parameter, the value of that parameter MUST be" | the error-correction layer | none in the plain scheme | §9 |
| TSSDRAFT:913 "operation).  The RTSS data format MUST be used." | the RTSS layer | none in the plain scheme | §9 |
| SLIP39:154 "The source of randomness used to generate the values in steps 3 and 4 above MUST be suitable for generating cryptographic keys." | as TSSDRAFT:1127 | as above | carried, §4 row 8 |
| SLIP39:193 "All shares with a given group index *GI<sub>i</sub>*, 1 &le; *i* &le; *GM*, MUST have the same member threshold" with member indices distinct | per group | as TSSDRAFT:407 | carried, §4 rows 4 and 6 |
| SLIP39:111, :190 to :192, :194 to :196, :208, :243, :305, :426 | SLIP-0039's mnemonic format, groups, checksum, padding, passphrase and BIP-32 use | none in the plain scheme | §9, passes |

Each further row is an assumption the published pseudocode bakes in.

| baked in | in the reference shape | bug class |
|---|---|---|
| the index is an octet, and zero is excluded only by a sentence | TSSDRAFT:382 | a share at `x = 0` is the secret itself (`docs/arcs/parts/crypto-primitives-K59.md:130-133`, `sec0`) |
| the field is fixed by a sentence and two tables | TSSDRAFT:256, TSSDRAFT:1358 | another irreducible polynomial, 0x11D, satisfies every field law and gives other shares (K59 design §2, measured) |
| the coefficients are drawn inside the split | TSSDRAFT:413-416 | one draw reused across two splits; the coefficients cannot be supplied, so the split cannot be tested by a known answer, TSSDRAFT:1021 "The Share Generation algorithm cannot be directly tested using a KAT." |
| the product is a table lookup on the operands | TSSDRAFT:269 | a lookup indexed by a secret byte, which `K54` refuses as a form |
| x coordinates from any source | VAULTSHAMIR:159 "xCoordinates := mathrand.Perm(255)" | public indices from a non-cryptographic generator; harmless to secrecy, since indices are public, but the same call site draws nothing else |
| a join returns whatever it computes | TSSDRAFT:459 | a short set, a mixed set or a tampered share returns a wrong secret and no error |
| a share is an octet string | TSSDRAFT:210 "shares should be treated as unstructured octet strings." | a share of one split offered to the join of another |
| `M = 1` is admitted | TSSDRAFT:192 "to reconstruct the secret.  This value may be any number between one" | at k = 1 every share is the secret. SLIP-0039 copies it outright, SLIP39:149 "2. If *T* is 1, then let *y<sub>i</sub>* = *S* for all *i*, 1 &le; *i* &le; *N*, and return.", and Vault refuses it, VAULTSHAMIR:148 "return nil, fmt.Errorf(\"threshold must be at least 2\")" |
| a division by zero is an input error | TSSDRAFT:274; Vault panics, VAULTSHAMIR:89 "panic(" | unreachable once indices are distinct, by TSSDRAFT:452 |
| old shares are erased by the holder | HJKY95:54 | an old share kept beside a new one |

## 4. Carriers

Precedent counts from the bundle, comments excluded. The carriers named below
as unbuilt or owed are: E220's module (built by `native-protocol/N7`; no
Shamir module exists in `lib/`); E214's split index, whose lowering at a
concrete index waits on GAP-29 (`records/lenses/gaps.md:397`); E215's draw;
`K55`'s one-use carrier for coefficients, blocked on
`records/author-calls.md:704`; and `K54`'s constant-time cell.

| # | precondition | carrier | form | precedent |
|---|---|---|---|---|
| 1 | the field is GF(2^8) under 0x11B, FIPS197:449 and TSSDRAFT:1358 | the polynomial a constant inside the module; no entry takes a polynomial | module constant, as `keccak-sponge` §4 row 9 fixes the round count | none needed |
| 2 | multiplication without a secret-indexed lookup | the masked form, no branch on data, measured equal to the peasant form on all 65,536 pairs (K59 design §2); the table form refused | `K54`'s cell; E220's SPEC fixes the form | VAULTSHAMIR:122 |
| 3 | `M ≤ N ≤ 255`, TSSDRAFT:195 | the share count bounded in the type, and the threshold at most the count | refinement, 9 uses | `lib/memory/mem-linear.chiral:27`, `(refine I64 (>= 0) (< n))` |
| 4 | every index nonzero and the indices pairwise distinct, TSSDRAFT:406-407 | an index a refined byte `(> 0)`; duplicates refused as a value by E220's split and join | refinement built; duplicate refusal a value check, E220 | `lib/ports/sock.port:69`, `(refine I64 (> 0))` |
| 5 | index and value stay paired through the join, TSSDRAFT:479 | a share a record of its index and its value bytes, never two parallel lists | indexed data with no function field, so the lowering gap stays clear | `lib/memory/mem-region.chiral:23-24` |
| 6 | a join reads k shares, TSSDRAFT:566-567 | short sets refused as a value; the threshold carried with the split | value check, E220 | none |
| 7 | shares of one split have equal length, TSSDRAFT:470-471 | the secret length an index on the share | erased index, 33 uses | `lib/ports/pool.port:27` |
| 8 | coefficients uniform, independent, key-grade and fresh per byte per split, SHAMIR79:145, TSSDRAFT:415, TSSDRAFT:1127 | coefficients an argument to the split, drawn through E215's one cap, carried one-use by `K55` | linear binder built; `K55` blocked | linear binder, 142 uses, `lib/typing/reflect-floor.chiral:33` |
| 9 | shares of two splits never join, SHAMIR79:185-186 and TSSDRAFT:542-544 | the split index on every share, E214 | erased index; lowering waits on GAP-29, and E221 carries a run-time comparison until then (`docs/arcs/parts/crypto-primitives-K62.md:297`) | `lib/memory/mem-region.chiral:23-24` |
| 10 | the split and join read no clock, RNG or outside state | `(cat A)`; randomness enters only as the coefficient argument | built | category A module, 16 uses, `lib/crypto/chacha.chiral:15` |
| 11 | a share's value is a secret, TSSDRAFT:1133-1136 | the share's value held under the secrecy label | unbuilt, the label and grade carrier | custody alone, `lib/capability/secret.chiral:21` |
| 12 | `k ≥ 2`, where TSS admits 1, TSSDRAFT:192 | the threshold refined above one, or k = 1 admitted as SLIP39:149 does | open, E220's SPEC | refinement |
| 13 | a refresh consumes the old shares, HJKY95:54 | E221's `refresh` takes k shares of one split linearly and returns n under a new split index | linear binder; the n − k shares held elsewhere are §9's | linear binder, 142 uses |
| 14 | re-issue at a holder's nonzero declared index, SLIP39:134 at `x = x_j` | E221's `reissue` refuses `x = 0` and undeclared indices | value check, E221 | none |

Fourteen preconditions. The form is built for nine of them (rows 3, 4, 5, 7,
8 in part, 9 in part, 10, 13 and 14 in form); rows 1, 2, 6 and 12 are E220's
SPEC to fix; row 11 is unbuilt. None refuses today, since no module exists.

⚑ **The lowering gap stays clear.** A share record carries bytes and an index,
and no function field (`lib/lowering/upper/specialize-singleton.chiral:99-118`).

## 5. Refusals

Derived from §4. Every row is owed, since no module exists.

| no longer constructible | by | today |
|---|---|---|
| a field polynomial other than 0x11B | row 1 | owed, E220 |
| a product read from a table indexed by a secret byte | row 2 | owed, E220's SPEC and `K54` |
| more than 255 shares, or fewer shares than the threshold | row 3 | owed, E220 |
| a share at index zero, or two at one index | row 4 | owed, E220 |
| a join of fewer than k shares returning a value | row 6 | owed, E220 |
| shares of unequal length in one join | row 7 | owed, E220 |
| a split whose coefficients come from anywhere but the one draw, or one draw used twice | row 8 | owed, E215 and `K55`, blocked |
| shares of two splits, or of a split and its refresh, joined | row 9 | owed, E214 and GAP-29; a run-time check in E221 meanwhile |
| a split or join that reads a clock or an RNG | row 10 | owed, refused by derivation once the module is `(cat A)` |
| an old share used after its refresh, where the share passed through `refresh` | row 13 | owed, E221 |
| a re-issue at zero or at an undeclared index | row 14 | owed, E221 |

## 6. Invariant core

The arithmetic does not move. These stay byte-identical with the published
object:

- the field: bytes as polynomials over GF(2), addition XOR, multiplication
  modulo `x^8 + x^4 + x^3 + x + 1`, FIPS197:445 and FIPS197:452, the same field
  TSSDRAFT:1361 and SLIP39:80 name, so every product equals TSSDRAFT's
  `EXP[(LOG[X] + LOG[Y]) mod 255]` for nonzero operands;
- one polynomial per secret byte, its free term the byte and its other `k − 1`
  coefficients the drawn ones, TSSDRAFT:413-416;
- a share's value byte the polynomial at the share's index, TSSDRAFT:386;
- the join, Lagrange at zero, TSSDRAFT:438 and TSSDRAFT:459, which in
  characteristic two needs no sign, TSSDRAFT:264 "operands.  The subtraction operation is identical, because the field";
- a refresh by a fresh split keeps the free term, SHAMIR79:183; a refresh by a
  sharing of zero keeps it by linearity, HJKY95:312 (held under K62 Q2, not
  built; E221 refreshes by the fresh split);
- a re-issue is the interpolating polynomial evaluated at the holder's index,
  SLIP39:134.

The share's encoding is not part of the core. TSS puts the index first,
TSSDRAFT:409 "Each share is initialized to the Share Index associated with that",
and Vault last, VAULTSHAMIR:163 "// output is {y1, y2, .., yN, x}.". The tree's share is a record (§4
row 5), so neither byte layout is adopted, and TSS §9's vector reads index and
value apart, which suits the record. Secret at f(0) is core. SLIP-0039's secret at f(255),
SLIP39:74 "In this specification the shared secret is stored as *f*(255)", is not adopted.

## 7. Laws and pins

The gate rows belong to E220 and E221. This section sorts the instruments and
invents no check.

| law | instrument | reaches |
|---|---|---|
| the field laws: commutativity, associativity, distributivity, `a · a⁻¹ = 1` | law over all pairs | the field's structure; **convicts no wrong irreducible polynomial**, since 0x11D is a field too (K59 design §2, measured) |
| the product equals TSSDRAFT's tables | differential against TSSDRAFT:290-321 and TSSDRAFT:340-371, read in place in the gate | 0x11B itself; the reference holds the polynomial apart from the module |
| the FIPS anchors | pin: FIPS197:453 "For example, {57} • {83} = {c1}, because" and FIPS197:496 "For example, {57} • {13} = {fe} because" | 0x11B at two products |
| split then join returns the secret | law, TSSDRAFT:1026 "secret to the original secret.  Implementations SHOULD perform this" test | the round trip; a join from k − 1 fails it only when the top coefficient is nonzero (K59 design §2) |
| one share at k = 2 leaves every secret equally likely | law, exhaustive per byte over nonzero `x` | SHAMIR79:97-99 at k = 2 in GF(256) |
| no share at index zero | law, TSSDRAFT:1030 "to zero.  This property SHOULD be tested." | §4 row 4 |
| TSS §9 reconstruction | pin, below | the join under 0x11B at k = 2 |
| TSS §9 split | pin, with the coefficient read back as an input, the tree's reading (below) | the split, deterministically |
| refresh keeps the secret and an old share joined with a new one does not | law | §4 rows 9 and 13 |

**The one bare known answer.** TSSDRAFT:1092 "algorithm = TSS",
TSSDRAFT:1093 "secret = 7465737400", TSSDRAFT:1094 "threshold (M) = 2", with
TSSDRAFT:1096 "share index = 1" holding TSSDRAFT:1097 "share = B9FA07E185" and
TSSDRAFT:1098 "share index = 2" holding TSSDRAFT:1099 "share = F5409B4511".
It is a case for reconstruction, TSSDRAFT:1018 "The Secret Reconstruction algorithm can be tested using Known Answer".
TSS says the split has none, TSSDRAFT:1021 above. At k = 2 the case fixes the one coefficient
per byte, `a1 = share1 ⊕ s`, so reading it back as an input checks the split
too (FD-106 item 3, checked there outside the tree). That reading is the
tree's. TSS does not offer it.

**What no vector reaches.** No pin publishes a GF(256) case at k ≥ 3.
`SLIP39VEC` holds 45 cases, SLIP39VEC:3 "1. Valid mnemonic without sharing (128 bits)"
the first, and each passes through SLIP-0039's digest, Feistel and mnemonic
layers, so none isolates a split. No pin publishes a refresh vector by either
shape. The inverse pair `{53} · {ca} = {01}` that the K59 design's anchors
carry (`docs/arcs/parts/crypto-primitives-K59.md:102-103`) is not in the
`FIPS197` pin, where `{53}` appears only as an S-box input, FIPS197:752 "For example, if s = {53}, then the substitution value would be determined by the intersection".
It stands as the tree's computation, and the field-law row reaches it.

**Constants carry no structure.** The field polynomial is the object's one
constant. The tables and the two FIPS products are what reach it, and §7's
first row shows the laws alone do not.

## 8. Push

Generated by crossing the properties the object lacks against the carriers
available.

| lack | source | carrier | owner |
|---|---|---|---|
| the coefficients are not an input, so a split has no known answer | TSSDRAFT:1021 | coefficients an argument, drawn outside the split; the split becomes a pure function with known answers | E220, E215 |
| reuse of one draw across two splits leaks `s ⊕ s′` from one share of each at one index | **derived, in no pin**: FD-106 item 2 (`records/findings.md:3840`), reproduced natively at `docs/arcs/parts/crypto-primitives-K59.md:141-143` | the coefficients one-use, so a second split from one draw does not construct | `K55`, blocked on `records/author-calls.md:704`; E221 holds the reuse as a mutant |
| nothing marks which split a share came from | TSSDRAFT:210; the RTSS identifier is a format field, TSSDRAFT:542 | the split index in the share's type | E214 |
| a short, mixed or tampered set returns a wrong secret silently | TSSDRAFT:459, TSSDRAFT:510 | short and mixed sets refused (rows 6 and 9); a tampered share is not reached by any form here | `K61`, robustness (FD-109) |
| index zero is excluded by prose | TSSDRAFT:382 | a refined index | E220 |
| old shares are retired by an erasure the holder may skip | HJKY95:54 | the old set consumed by `refresh` and its index retired | E221 |

**Where the forms reach past the published object.** Shamir's secrecy
statement is about one polynomial. Its precondition across splits is never
written in any pin, and with one-use coefficients the reuse case has no
spelling. TSS states that share generation cannot be tested. With the draw
outside the split it can be, and the §9 case becomes a split vector as well as
a join vector. Shamir's "same edition" sentence (SHAMIR79:186) becomes a type
error rather than a wrong answer.

## 9. Limits

| limit | why no carrier reaches it | owner |
|---|---|---|
| the paper's field is Z/p, and GF(256) is the tree's reading | a type cannot import a theorem; the argument transfers by unique interpolation in any field (FD-106 item 1) | none; a pin that states the GF(256) argument would close it |
| the coefficient-reuse leak is derived, not published | no pin to quote (FD-106 item 2) | a `research` run, if one is wanted |
| no known answer for share generation, and one case for reconstruction at k = 2 | TSSDRAFT:1021; no case at k ≥ 3 in any pin | E220's gate, by laws and the read-back of §7 |
| the draw's quality, TSSDRAFT:1032 and TSSDRAFT:1127, SLIP39:154 | a type carries no measure of entropy | E215, the kernel's generator |
| share confidentiality, TSSDRAFT:1133 | custody is outside the arithmetic | the seal over each share, `K64`; `key-custody` |
| old shares held on other devices are erased, HJKY95:54 | a linear binder consumes only what the ceremony holds | `key-custody/KC9`, `KC55` |
| a tampered share | plain Shamir authenticates nothing; robust forms need a hash (TSSDRAFT:522) or commitments | `K61`, blocked on `records/author-calls.md:709` |
| HJKY's refresh by a sharing of zero needs verifiable dealing, and every pinned verifier rests on discrete log or pairings | HJKY95:350, MPSS07:696, CHURP19:577; FD-110, not settled (b) | K62 Q2, `native-protocol/N8`, `K40`; not built |
| HJKY's secrecy assumes channels of perfect secrecy and a passive adversary, HJKY95:330-334 | the channel is the wire's | `native-protocol/N8`, if shape A is ever taken |
| the RTSS, error-correction and SLIP-0039 format duties, TSSDRAFT:522, :542, :544, :773, :913 and SLIP-0039's eleven format lines | the tree adopts neither format | passes, unreachable |
| constant time on secret bytes | the masked form is measured branch-free; the rule is `K54`'s | `K54`; `records/author-calls.md:660` |
| spans absent from a transcription | `SHAMIR79`, `FIPS197` and `HJKY95` are transcribed | a raw pin of each; for `FIPS197` the PDF is fetched and could be pinned raw as bytes beside the text |
