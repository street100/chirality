# Crypto optimization: where the speed comes from

Report only, written 2026-10-03 to prepare an in-session discussion with the
author, the way `.planning/CAPABILITY-USER-MODEL.md` prepared the semiring
discussion. It edits no other file. Every citation below was opened at the line
given on 2026-10-03. Tags: **M** measured in the tree, **E** estimated in the
tree or derived here from tree numbers, **R** implied by a ruling, **P**
proposed here and unruled. An untagged statement is stated in the tree at its
citation. **Every ops-per-byte figure in this file is E**: the tree derives each
one off `k ≈ 9` ops per lane per round, which it has never measured
(`.planning/CRYPTO-MODEL.md:268-272`, `.planning/CRYPTO-TRANSLATION.md:392`).

## 1. The direction

The author, 2026-10-03, verbatim:

> *"Need to expand using crypto to verify crypto, using crypto to cache crypto
> faster at different levels, etc. Can i have you inspect optimization story?
> we should have a very high cieling. Dare i say a lot better than c just
> because of how we csn relayer primtives and abuse type systems and precomp"*

It opens the precomputing discussion the author held back on 2026-09-29, when
the language fixes were to run one by one *"until precomputing"*
(`.planning/DISPATCH-QUEUE.md:50`). The direction of that day was to
*"precompute literally anything that can be"* (`records/author-calls.md:118`).

**The question.** Where does the crypto stack's speed come from, lever by lever?
For each lever: what the tree states, what it has measured, what it claims with
no measurement, and which row makes it real. Then the honest ceiling against C.

**The short answer this file reaches.** Four sources.

1. **The regime.** A keyed construction runs 6 rounds where a public mark runs
   24, at half the output and a smaller capacity, and the tree ranks it the
   largest lever in the stack (`.planning/CRYPTO-TRANSLATION.md:375-382`): ~7
   against ~40 ops per byte, **E**.
2. **Paying once.** Each boundary crossed inward can trade a universally
   checkable proof for a keyed one, once. The tree states this for marks
   (`.planning/CRYPTO-TRANSLATION.md:360-363`) and for checking
   (`docs/definitions/certificate-discipline.md:16-17`) and counts it nowhere.
3. **Precomputation.** Every crypto parameter is static
   (`.planning/CRYPTO-MODEL.md:318-331`). `records/findings.md` FD-55 finds
   that precomputing beats C where it strips generality from a general program,
   and gives at most a linear speedup on a fixed one (`:1499`, `:1531-1533`).
4. **The backend.** The one crypto kernel measured on the shipping binary,
   ChaCha20 at 12.9 to 14.0 MB/s, is dominated by allocation: the same
   arithmetic with no cells runs 3.1 to 3.4x faster
   (`docs/arcs/emitted-speed-arc.md:52-56`). No `gcc` control has been run
   against it (`docs/goals/emitted-speed.md:233-238`).

The tree has measured the fourth on one kernel and a few byte counts under the
third. The first two are statements and estimates. Per byte, the ceiling is
parity with tuned C. Per task, it is set by how many expensive operations the
types let the system skip, which is where C cannot follow safely. §5 carries
both.

## 2. The levers, by level

Columns: what the tree states; what it measured, with the figure, or
`unmeasured`; the row that makes the lever real, or `no row`.

### Type level

| lever | the tree states | measured | to be real |
|---|---|---|---|
| erased width, derived configuration | the target supplies width, budget and access and every other parameter is computed: a person writes `hash` (`.planning/CRYPTO-MODEL.md:318-331`) | unmeasured; the family is unbuilt | `crypto-primitives/K2`, designed (`docs/arcs/crypto-primitives-arc.md:203`); `K13`, the target declaration and its cost model (`:214`) |
| refinements over the parameters | `rate + c = planes × 5 × w`, `c ≥ 2S`, a rotation amount in range (`.planning/CRYPTO-MODEL.md:304-314`) | unmeasured. No speed reaches code today: a refinement lowers to its base at the peel (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:454-456`) | `B9`, fact-carrying lowering (`:278`), wanted by `F15` to `F21` (`:460-466`); goal condition 3, unopened (`docs/goals/emitted-speed.md:79-90`) |
| the round count as a type index | 24 rounds for a public mark and 6 for keyed bulk share one binary; 6 used for an unkeyed mark is broken, and the index makes them two types (`.planning/CRYPTO-TRANSLATION.md:409-422`) | n/a. It buys safety, and the safety is what makes the regime lever shippable | `K2` |
| constant time by construction | named lanes leave a secret-dependent index no spelling, and the round is straight-line and total, so `N5` has nothing left to prove about the permutation (`.planning/CRYPTO-MODEL.md:232-246`) | n/a | the check still has to run on emitted code, a residue none of the four placements reaches (`records/findings.md:2765`); no row |
| totality | `F2` unrolls `(rounds s0 10)` with the termination proof standing in for a trip count; `F1` evaluates a total call at compile time with no fuel (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:415-416`) | unmeasured | `B10`, per-definition totality (`:279`), and `B1` (`:270`); no row |
| named lanes | π is free, ρ needs no table, and with no index there is no bounds check (`.planning/CRYPTO-MODEL.md:232-240`); twenty-five 32-bit lanes exceed a microcontroller's register file (`.planning/CRYPTO-TRANSLATION.md:473-475`) | **M** a named-lane record is an arena cell today: ChaCha20's rounds allocate 4,560 B per 64-byte block, and a four-lane product returns through a cell (`docs/arcs/emitted-speed-arc.md:52-63`) | `emitted-speed/X1`, `X2`, `X3` (`:326-328`); `crypto-primitives/K20` (`docs/arcs/crypto-primitives-arc.md:221`) |
| linearity | a `1` binder licenses in-place update, rewind at last use and destination passing (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:426-437`) | unmeasured; the peel drops the quantity (`:428-430`) | `B9`, `B4` (`:273`); `C12`, whether sponge state is linear (`.planning/CRYPTO-MODEL.md:518`) |
| quantity-0 values | never lifted into emitted code. The chacha `10` reaches precomputation through `enforcement/N32`, since `rounds` takes a run-time `I64` (`records/author-calls.md:118`) | n/a | **R** `enforcement/N32`; the compile-time marker's home is `G3` (`:118`) |

### Representation

| lever | the tree states | measured | to be real |
|---|---|---|---|
| one object, a representation per target | lane-oriented, bit-interleaved or bitsliced Keccak; three limb forms for GF(2^255 − 19); chosen by word width, vector lanes and a widening multiply (`.planning/CRYPTO-TRANSLATION.md:61-65`). `NumProfile` already selects (`:67-71`). Security belongs to the object and cost to the representation (`:54-57`) | unmeasured on this backend. `:439-442` puts Keccak-f[1600] at ~1.7x faster per byte than f[800] on a 32-bit target and names no measurement at that line | `crypto-primitives/K14`, the admission test (`docs/arcs/crypto-primitives-arc.md:215`) |
| the differential as the check | two representations agree at every rung of the ladder, each check naming the mutant it convicts (`docs/arcs/crypto-primitives-arc.md:107-127`). *"The dangerous optimization becomes the checked one"* (`.planning/CRYPTO-TRANSLATION.md:511-512`) | the cost of rungs 1 and 4 is unmeasured (`docs/arcs/crypto-primitives-arc.md:128-134`) | `K15` (`:216`), `K16` (`:217`), `K38` (`:239`) |
| 32-bit lanes inside a 64-bit word | ChaCha20 masks with `M32` on every operation (`lib/crypto/chacha.chiral:18-25`, `.planning/CRYPTO-MODEL.md:102-104`). `qround` is 28 operations, 12 on a machine with a rotate and a 32-bit lane (`docs/goals/emitted-speed.md:133-137`) | **M** a static 35 ops per byte, run at the time 110 to 120 would cost (`docs/arcs/emitted-speed-arc.md:560-562`) | `C32` and `B8`, unscheduled (`:294-295`); no row |
| limb width | Poly1305 runs five 26-bit limbs, every product under 2^53, no `mulhi` (`lib/crypto/poly1305.chiral:11-14`). The small-limb bet holds for X25519 and the lattice moduli (`.planning/CRYPTO-MODEL.md:498-501`) | unmeasured. The grep sweep found no Poly1305 throughput figure anywhere in the tree | `C11` (`.planning/CRYPTO-MODEL.md:517`) |
| the permutation's size | a larger state repays itself: Keccak-f[1600] at ~31 ops per byte against Ascon-p at ~95 (`.planning/CRYPTO-MODEL.md:385-396`); the curve's knee sits at 1600 bits (`:282-283`) | **E**, and only the ratio is what the table supports (`:390-393`) | `C2`, closed against `T9` (`.planning/CRYPTO-TRANSLATION.md:137-141`) |

### Regime

| lever | the tree states | measured | to be real |
|---|---|---|---|
| keyed rounds | 6 in a Farfalle construction against 24 at `b = 1600`; *"the largest optimization in the stack"* (`.planning/CRYPTO-TRANSLATION.md:375-382`) | **E** ~7 ops per byte against ~40 for the unkeyed mark and ~15 for ChaCha20 (`:392-398`) | `crypto-primitives/K19` (`docs/arcs/crypto-primitives-arc.md:220`). `C10` leans toward retiring ChaCha20-Poly1305 and owes a measurement (`.planning/CRYPTO-TRANSLATION.md:404-407`) |
| keyed capacity | 128 to 256 bits against 512; a full-state duplex pushes the rate toward `b` (`:378`) | unmeasured | `K3` (`docs/arcs/crypto-primitives-arc.md:204`), `K22` |
| output length | a 32 B tag against a 64 B mark (`.planning/CRYPTO-TRANSLATION.md:379`) | **E** a 1 GB value at 4 KB chunks carries 262,144 marks, 16.8 MB at 64 B (`:455-456`), so 8.4 MB keyed, derived here | `K22`, which waits on `R24` (`docs/arcs/crypto-primitives-arc.md:223`); `K27` (`:228`) |
| the duplex | one permutation call per block enciphers and authenticates, so authentication is close to free (`.planning/CRYPTO-TRANSLATION.md:389-390`) | unmeasured | `K19` |

⚑ **The 6 rounds rest on thin evidence, and the tree says so.**
`records/findings.md` FD-54 puts the Keccak margin at *"3 of 12 keyed"* and
records that *"the one Farfalle broken at its full round count was Kravatte
6644"* (`:1409`). FD-61 records that *"Farfalle has no proof at all and runs 6
rounds on the argument that no adversary sees both sides of one permutation
call, two of its round schedules fell to key recovery"* (`:1884`). The largest
lever is the one most exposed to cryptanalysis.

### Caching

§4 carries the seven levels: signature to tag, public mark to keyed mark,
verdict to sealed state, ceremony to registers, derivation to materialization,
tree to subtree, and batching under a duplex. The tree states the principle
twice and has counted none of the levels on its own backend.

### Precomputation and materialization

| lever | the tree states | measured | to be real |
|---|---|---|---|
| tables that go | ι from an 8-bit LFSR at compile time (`.planning/CRYPTO-MODEL.md:228`); ρ offsets and π as formulas (`.planning/CRYPTO-TRANSLATION.md:489-490`). Derived against transcribed is still a note to cover (`.planning/CRYPTO-MODEL.md:544`) | n/a | `K2`; `K24`, the vectors as declared data (`docs/arcs/crypto-primitives-arc.md:225`) |
| closed constants built once | a top-level `(def name Bytes ...)` is rebuilt at every reference, 336 B per reference for a 32-byte key and 88 B for a 12-byte nonce (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:381`) | **M** those byte counts, self-hosted | `lowering-and-emit/LE29`, blocked on `enforcement/N23` (`docs/arcs/lowering-and-emit-arc.md:274`) |
| specialization | `specialize` is written, meaning-preserving and called by nothing (`docs/arcs/emitted-speed-arc.md:335`); at most a linear speedup on the program it is handed (`records/findings.md:1499`) | unmeasured | `emitted-speed/X10`; `enforcement/N32` and `N23` (`records/author-calls.md:118`) |
| materialization, the third dial | a large object derived from a seed by a total function costs the seed and the derivation; the ML-KEM matrix is ~190x its seed (`.planning/CRYPTO-TRANSLATION.md:479-486`). `budget`, `access` and `materialization` are independent (`:496-504`), and membrane, totality, erased indices and linearity make the derived form the checked one (`:509-515`) | **M** outside the tree only: pqm4's ML-KEM-1024 decapsulation at 20,352 B, 7,484 B and 3,356 B across three builds (`:505-507`) | `K21` (`docs/arcs/crypto-primitives-arc.md:222`) |
| division by a constant | one `mulhu` and four shift and bit operations, every operation in the `Op` sum today (`records/findings.md:1591`, `:1597`). **P** its crypto consumer is `K25`'s modular reduction at the lattice moduli (`docs/arcs/crypto-primitives-arc.md:226`) | **M** outside the tree: `idiv` at 26 to 35 cycles against a 3-cycle multiply, read at FD-57's pins (`:1597`) | no row; FD-57 proposes one (`:1624`, item a) |
| Lagrange coefficients once per x-set | a join costs `t²` products per byte at eight iterations each (`docs/examples/N07-shamir-gf256.md:121`) | **E** `t` products per byte with the coefficients fixed per public x-set, derived here: 72 iterations to 24 at `t = 3` | no row |
| the compile that precomputes | a precomputing pass runs inside the compile. `LE25` to `LE28` make the compile cheaper and move no emitted byte; `LE29`, the first of the group to change what every program emits, waits on `enforcement/N23` (`docs/arcs/lowering-and-emit-arc.md:270-274`) | **M** `LE28` then `LE27`: self-compile 0.81 s to 0.79 s to 0.73 s, 385 to 358 to 331 MiB (`.planning/DISPATCH-QUEUE.md:358`, `:354`). Name lookup by list scan is 56% of self time (`docs/arcs/lowering-and-emit-arc.md:270`) | `LE25`, `LE26`, `LE29`, `LE30` (`:270-275`). No goal condition holds a compile budget (`records/author-calls.md:117`) |

### The backend

| lever | the tree states | measured | to be real |
|---|---|---|---|
| rotate | the closed `Op` sum (`lib/prelude/prelude.chiral:36-39`) has no rotate, so ρ stays three operations (`.planning/CRYPTO-MODEL.md:225`). `X8` is designed as two 64-bit rotates; it buys ChaCha20 nothing, and its consumer is `K2`'s round, 25 ρ rotations plus 5 in θ (`docs/arcs/emitted-speed-arc.md:431-438`) | **E** two operations saved per rotation, 60 per round at `w = 64`, against ~216 estimated per round (`.planning/CRYPTO-MODEL.md:387`), derived here | `emitted-speed/X8`, designed, next in the arc's order (`docs/arcs/emitted-speed-arc.md:333`, `:468`) |
| widening multiply | **built** 2026-09-09 as `E189`: `mulhi` signed and `mulhu` unsigned (`docs/arcs/emitted-speed-arc.md:420-429`; `lib/prelude/prelude.chiral:73-74`; `lib/lowering/x64/mach.chiral:377-379`) | n/a | the two-slot form `C38` was left untaken, so a full 128-bit product costs two multiplies (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:354`; `B15` at `:284`) |
| products as cells | `ti-cona` always allocates and `ti-ret` carries one slot (`docs/arcs/emitted-speed-arc.md:58-63`) | **M** 4,560 B per block in the rounds, 5,776 B per block, and 3.1 to 3.4x slower than the non-allocating control (`:52-56`). The stream path falls from 1.8 MB/s at 16 KiB to 0.41 MB/s at 128 KiB (`docs/goals/emitted-speed.md:220`) | `X1` to `X3`; `K20`; `D7` (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:379`) |
| inlining | none. A five-step round disassembles to four calls and a tail jump (`docs/arcs/emitted-speed-arc.md:36-42`) | **M** outside this backend: FD-49 prices a surviving step boundary at 5.43x against 1.14x when `gcc -O3` erases it, over C builds of Keccak-f[1600] (`:43-45`) | `X10` to `X12` (`:335-337`) |
| register residence | every operand is loaded from and stored to an `rbp` slot (`records/findings.md:1595`) | **M** the `str-eq` byte loop at 3.4x a `gcc -O2` byte loop, the one self-hosted ratio against `gcc` this file found (`:1595`, quoting `.planning/LANGUAGE-PROFILE-2026-09.md:20`, `:150`) | `B3` and `rd-packed`, on no roster (`records/findings.md:1595`) |
| word-wide byte work | a cell's payload is rounded up to 8 bytes (`lib/lowering/x64/mach.chiral:613-615`), so a word read of the last partial word stays inside the allocation (`records/findings.md:1607`) | **M** the 944 B tail of `chacha-block` is sixteen `pack-u32` and fifteen `bcat` results (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:344`) | `C27`, `C28`, `D11` (`:343-344`, `:383`); no row |
| vector lanes | absent (`B17`, `docs/benchmarks/OPT-CANDIDATES-2026-09.md:286`). The control box carries `aes`, `sha_ni` and `avx2`, and the backend emits none of them (`docs/goals/emitted-speed.md:209-212`) | n/a | no row. The instruction set the emitted code may assume is owed (`docs/arcs/emitted-speed-arc.md:541-548`) |
| constant-time select | `cmov` is absent and is *"the constant-time primitive a cipher wants"* (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:323`); Poly1305's final select is a branch (`lib/crypto/poly1305.chiral:107-110`) | n/a | `C7`, `B7` (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:276`); `native-protocol/N5` |

## 3. Crypto verifying crypto

The session's seed list, checked against the tree and extended. **P** marks a
check with no home.

| level | the check | what it catches | row |
|---|---|---|---|
| the built AEAD | open verifies the tag over aad and ciphertext and decrypts only on a match (`lib/crypto/poly1305.chiral:232-245`); the gate flips one ciphertext byte and expects `op-bad` (`tools/test/crypto.sh:48-49`) | an altered ciphertext | built; rows `G5` and `G6` |
| step and permutation, at build | two representations agree and the laws hold at the smallest member, each check naming its mutant (`docs/arcs/crypto-primitives-arc.md:107-127`, `:189-196`) | a wrong step, including the `z`-invariant mutants no published number reaches at rung 2 (`:193`) | `K15`, `K16`, `K37`, `K38` |
| step and permutation, at run time | **P** forward, then inverse, compared, against an induced fault | a fault in one call | no row. FD-72 read no fault-injection source (`records/findings.md:2765`, `:2808`) |
| configuration | the configuration rides in the domain separator, so two configurations produce different outputs and fail to agree (`.planning/CRYPTO-MODEL.md:357-361`) | downgrade; cross-configuration confusion | `K23`, which holds whether it rides (`docs/arcs/crypto-primitives-arc.md:224`); `K28` (`:229`) |
| mode | a tag bound to use, key, context and nonce through one bind-and-check pair (`records/findings.md:2786-2794`) | key confusion and cross-context decryption (`docs/arcs/crypto-primitives-arc.md:162-168`) | `K36` (`:237`), `K23`, `K30` (`:231`); requirement 8 |
| key | **P** a MAC under the derived key over a fixed label, checked inside the ceremony before the key seals anything | a recombination from a bad share | no row |
| share | each share sealed in its own compartment under its own key, the seal binding id, owner, version and place (`records/author-calls.md:617`) | a tampered share fails its own seal and is named | `key-custody/KC81` (`docs/arcs/key-custody-arc.md:528`), `KC39` |
| freshness | the current version enters the key derivation in the unlocker, so an older share was sealed under a key that no longer exists (`records/author-calls.md:619`) | a share rolled back | `KC47` (`:619`) |
| record and ceremony | the record of each run is chained by a digest over the permutation and sealed in the stall (`docs/arcs/key-custody-arc.md:498`); the ceremony composes it as one checked piece (`:551`) | a removed or altered entry | `KC74`, `KC82`. **P** the other direction, a broken chain refusing the next ceremony, has no row |
| protocol | the transcript hash: a token typed `Auth h` checks only in session `h` (`records/findings.md:2755`); suite and version bound into the transcript (`:2771`) | a relayed token; downgrade | `native-protocol`, with no row id at `:2755`; `K28` |
| judgment | a verdict binds the term digest, the judgment, the semiring set's digest, the checker's measured identity and the run (`records/findings.md:2782`) | a substituted checker; a verdict replayed against another term | queue row `AU1` (`:2814`); no arc row |
| certificate into a mark | a signature over a prior check, reused by content hash, sits below a re-derivation, and its tier is named (`docs/definitions/certificate-discipline.md:58-64`) | a reused signature taken for a fresh proof | `K5` holds the mark (`docs/arcs/crypto-primitives-arc.md:206`); no row for a certificate's mark |
| log | witness cosignatures that refuse a shrink (`records/findings.md:2760`) | a split view; a truncated tail | `KC74`, RQ2 (`:2804`) |
| code identity | diverse double-compiling and measured boot (`records/findings.md:2752`) | a substituted binary; a trojaned compiler | `ownership-and-trust/O1`, `O3`; `chirality-machine/CM15` (`:2752`) |
| tree | a parcel proven to belong to this value alone, verified against the root (`docs/arcs/crypto-primitives-arc.md:207`, `:230`) | a forged path | `K6`, `K29` |

**What holds.** Nine of the fifteen levels have a row, and one of them is
built. Three are partial: the record gating the ceremony, the transcript hash
(an arc named and no row id), and a certificate's mark. The judgment has a queue row only. Two have nothing:
the run-time inverse and key confirmation.

**What the checks cost.** Every run-time row adds work. An inverse doubles the
permutation calls of whatever it guards, and key confirmation adds one MAC per
recombination (**P**, uncounted). Verification is where this story's cost rises,
and §4 is where it falls.

## 4. Crypto caching crypto

### The principle, tested

The session proposes: *each boundary crossed inward converts an expensive,
universally verifiable proof into a cheap, locally verifiable one, once;
crossing outward converts back; inside, nothing is re-verified at the outer
cost.*

The tree states it twice. For marks: *"A storage system pays the 64-byte mark
only at the moment it publishes to someone it has no relationship with"*
(`.planning/CRYPTO-TRANSLATION.md:361-363`), and *"A node's local work is free,
because nothing else has to reproduce it"* (`.planning/CRYPTO-MODEL.md:363-364`).
For checking, the house pattern names *"the certificate-keyed amortization of
checking"* (`docs/definitions/certificate-discipline.md:16-17`).

It holds with three amendments, each from the tree.

1. **A tag caches authenticity and leaves rightness behind.** *"A tag proves
   who answered and that the bytes are unaltered. Rightness needs
   re-derivation"* (`records/findings.md:2764`). The cheap proof is worth the
   check that made it and no more, so its tier is named
   (`docs/definitions/certificate-discipline.md:58-64`) and composition takes
   the weaker rung (`records/author-calls.md:616`). A tagged item cannot meet a
   requirement that names a signature (`:618`).
2. **A cheap proof convinces only its key's holders, and every holder can make
   one.** The keyed regime's verifier is whoever holds the key
   (`.planning/CRYPTO-TRANSLATION.md:348-354`), and a key every verifier holds is
   a published constant (`:343-346`). So "local" means "the holders of one key",
   and a boundary that shares the key shares the power to forge (**P**).
3. **Inside, a check still runs at the inner cost.** Each load and each
   compartment opened checks a tag. The saving per crossing is the outer cost
   minus the inner one, and it needs both measured.

Restated (**P**): *crossing inward, a universally checkable proof is checked
once and replaced by a tag under a key the inside holds, at the tier of the
check that produced it; crossing outward, the universal form is recomputed or
re-signed; inside, a check costs a tag.*

### The levels

| level | inward | what it saves | what it costs | what it assumes | row |
|---|---|---|---|---|---|
| signature to tag | verify a signature once at receipt, then tag the item under the receiver's key | every later check is a MAC over the item. Stored proof per item falls from 7,856 B (SLH-DSA-128s) or ~49,856 B (SLH-DSA-256f) to a 32 B tag (`.planning/CRYPTO-TRANSLATION.md:107-108`, `:379`), ~245x and ~1,560x, derived here. The verify cost is unmeasured | one MAC and 32 B per item; key custody | the receiver's key; a correct verification at receipt | **R** `records/author-calls.md:618` fixes the baseline: tag everything, sign what travels. The conversion step has no row |
| public mark to keyed mark | inside private storage the 64 B unkeyed mark becomes a 32 B keyed one (`.planning/CRYPTO-TRANSLATION.md:360-363`) | **E** ~40 to ~7 ops per byte (`:396-398`); 32 B per reference | the mark a stranger can verify is recomputed on publishing | the owner's key; the 6-round margin, flagged in §2 | `K22`, waiting on `R24` (`docs/arcs/crypto-primitives-arc.md:223`); `K19` |
| verdict to sealed state | **P** the certificate is sealed with the checker's measured identity and version in its context, so a load checks a tag instead of re-running the checker | one checker run per load, uncounted: the tree measures no per-load checker cost | one tag per verdict. Whether a tag survives a checker upgrade is §7 Q2 | the checker was right at that version; the sealing key stays inside | `AU1` (`records/findings.md:2814`); no arc row |
| ceremony to registers | the ceremony recombines, derives the key the operation needs and shreds the whole before it ends (`docs/decisions/decision-ceremony.md:36`, `:52-54`); the first key of one unlock lives in registers only (`docs/arcs/key-custody-arc.md:343`) | ceremonies per operation fall to ceremonies per unlock, uncounted. The whole is never cached, since every recombination runs the ceremony (`docs/decisions/decision-ceremony.md:52-54`) | register exposure: at rung 1 any ring-0 code reads the debug registers (`:174-179`) | register custody, on a deferred track (`:180-182`) | `KC62`, `KC82` (`docs/arcs/key-custody-arc.md:343`, `:551`), unbuilt (`docs/decisions/decision-ceremony.md:187-189`) |
| derivation to materialization | a derived structure is stored once per key or per public set | **M** outside the tree: one algorithm at one security level across a 6x memory range (`.planning/CRYPTO-TRANSLATION.md:505-507`). **E** Lagrange coefficients once per x-set, `t²` to `t` products per byte (§2) | memory, and a stored secret is still a secret | *"Derivation concentrates authority"* (`:523-528`); linearity holds a secret seed under custody (`:515`) | `K21`; the coefficient cache has no row |
| tree to subtree | **P** a verified internal node is tagged locally, so a later parcel under it proves its path up to that node | **E** per later parcel, the hashes between the cached node and the root, out of one hash plus `log(n)` siblings for the whole path (`docs/arcs/crypto-primitives-arc.md:230`) | one tag per cached node | the cached node was verified against the root | `K6`, `K29`; the cache has no row |
| batching under a duplex | **P** many small items absorbed in one duplex session, one tag for the batch | per-item initialization and finalization, uncounted | one bad item fails the batch, and finding it needs per-item tags or a tree | one nonce per batch (`K30`) | `K19`, `K30`; the batch has no row |

**The one cache the tree measured.** A compile cache within one suite run is
sound without a digest, each hit verified by `cmp`, and buys under 2% of the
suite (`.planning/OPTIMIZATION-GAPS-2026-09.md:74`). A cache's worth is a
measurement, and the only one taken came back small.

## 5. The ceiling against C

The author, 2026-10-03, verbatim:

> *"tuned c is the per byte max anyway thats like literally the whole
> specialization throwing away everything else so id say we're shaping up
> fucking rabidly excellently"*

Hand-tuned C is the per-byte ceiling for every language, because it is the full
specialization of one primitive with everything else thrown away. **Claim 1's
ceiling is therefore parity, by definition.** What tuned C throws away to get
there is the types, the typed contexts and the provable equivalence between
representations. **Claims 2 and 3 are built from exactly those, so C cannot
follow there.** C can write the same cache or the same table by hand. What it
cannot do is hold, as a checked fact, the condition under which the cache stays
valid or the equality of the table to its derivation.

### Claim 1: per byte, at the primitive

**The ceiling is parity with XKCP and libsodium.** The tree holds no figure for
either, and the distance to them is unmeasured: no `gcc` run of ChaCha20 was
ever made (`docs/goals/emitted-speed.md:233-238`), and `X5` owes the first
outside control (`docs/arcs/emitted-speed-arc.md:330`).

What the tree has measured on its own backend:

| figure | where |
|---|---|
| ChaCha20 at 12.9 to 14.0 MB/s, 71.3 to 77.7 ns per byte, 178 to 194 cycles per byte by conversion from wall clock | `docs/benchmarks/crypto-kernel-allocation.md:196-198` |
| the same arithmetic with no cells, 3.1 to 3.4x faster | `docs/arcs/emitted-speed-arc.md:54-56` |
| a static 35 ops per byte, run at the time 110 to 120 would cost | `docs/arcs/emitted-speed-arc.md:560-562` |
| the `str-eq` byte loop at 3.4x a `gcc -O2` byte loop | `records/findings.md:1595` |

To reach parity the backend owes, in the order the measured kernel would feel
them: non-allocating products (`X1` to `X3`), inlining (`X11`), register
residence (`B3`, no row), a rotate (`X8`, which helps Keccak and leaves
ChaCha20's 32-bit rotate at four operations), the 32-bit lane (`C32`, no row),
the two-slot multiply (`C38`), vector lanes (`B17`, no row), and the instruction
set they assume (owed, `docs/arcs/emitted-speed-arc.md:541-548`). The order is
**P**, and every step in it is unmeasured.

### Claim 2: per task, at the system level

**The count of expensive operations drops, and every drop needs the types.**
Rounds: 6 keyed against 24 (`.planning/CRYPTO-TRANSLATION.md:377`), safe only
because the round count is a type index (`:409-422`). Re-verification: once per
inward crossing (§4). Re-validation: every bucket F row *"rests on a fact the
type system has already proven and a C compiler would have to recover by
analysis"* (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:396-399`), such as the
guarded read `cc-at` runs on every byte of key, nonce and message (`:462`). The
certificate discipline adds one more: *"a verified transformer must be
conservative once, and a checked artifact lets the producer be reckless every
time"* (`:485-488`).

**Measured: nothing.** No task in the tree has been counted end to end. The
regime lever's security rests on FD-54 and FD-61 (§2), and the cost of a
signature against a tag is a measurement the author already named
(`records/author-calls.md:618`).

### Claim 3: precomputation

**Every crypto parameter is static.** The configuration is derived from the
target (`.planning/CRYPTO-MODEL.md:318-331`), the round constants and offsets
come from formulas (`.planning/CRYPTO-TRANSLATION.md:489-490`), and a run-time
literal reaches precomputation through `enforcement/N32`
(`records/author-calls.md:118`).

**FD-55's evidence applies, with its shape.** Every published win specializes a
general program, an interpreter or a library that handles every size, against
data known before run time. None beats `gcc -O2` on the same fixed algorithm
written in C (`records/findings.md:1531-1533`), and on a fixed program the
speedup is at most linear (`:1499`). For crypto (**P**): against a C library
configured at run time, a build specialized to one configuration wins by the
generality it removes; against XKCP built for one configuration, parity again.
Each win owes the check none of the published systems discharged (`:1533`),
which here is `enforcement/N23`.

### What stays a cost, whatever is done

| cost | why it stays | where |
|---|---|---|
| zeroization on linear drop | the old key is zeroed when it is dropped | `records/findings.md:2759` |
| the shred | the whole exists for one derivation and is shredded before the ceremony ends | `docs/decisions/decision-ceremony.md:36`, `:52-54` |
| the signature at the public seam | a key every verifier holds is a published constant, so strangers get the unkeyed mark and the signature; PQ signatures run 8 to 50 KB | `.planning/CRYPTO-TRANSLATION.md:343-346`, `:450`; `records/author-calls.md:618` |
| the capacity floor | `c ≥ 2S` is fixed by the security target, and small memory means many permutation calls per byte | `.planning/CRYPTO-MODEL.md:255`, `:260-262`, `:285-287` |
| 24 rounds on a public mark | the unkeyed regime gets no reduction | `.planning/CRYPTO-TRANSLATION.md:377` |
| constant time | a tag compare reads every byte wherever a mismatch sits | `lib/crypto/poly1305.chiral:221-227` |

**No ratio against C appears in this file.** The tree holds none for crypto on
the shipping backend. The measurement owed is `X5`'s, and the ratio goal
condition 1 is held to is an unreviewed author call
(`docs/arcs/emitted-speed-arc.md:527-536`).

## 6. What is owed

### Rows

Opening a row is clerical. None of these has a row today.

| owed | home (**P**) |
|---|---|
| key confirmation inside the ceremony | `key-custody`, beside `KC82` |
| the run-time inverse check against faults | `crypto-primitives`, after research 2 |
| the record gating the next ceremony | `key-custody`, the `KC74` and `KC82` seam |
| signature-to-tag conversion as one use of the bind-and-check pair | `crypto-primitives`, beside `K36` |
| the sealed verdict | an arc row for `AU1` |
| the Lagrange coefficient cache, the verified-subtree cache, the duplex batch | `crypto-primitives`, or wherever Shamir lands |
| a constant-time check on emitted code | `lowering-and-emit`, where FD-72 places the residue (`records/findings.md:2765`) |
| register residence, vector lanes, the 32-bit lane, division by a constant | `emitted-speed`, under goal condition 3 or 6 |

### Measurements

1. `k`, per S-box and linear layer in this instruction set. Every **E** figure
   here scales off it (`.planning/CRYPTO-MODEL.md:526-528`).
2. `X5`'s outside control, and beside it XKCP and libsodium on the control box:
   the tuned-C ceiling in numbers (**P** for the second half).
3. Poly1305, and Keccak-f[1600] once `K2` builds, on the shipping binary.
   Neither has a figure.
4. The Farfalle AEAD with both its passes counted
   (`.planning/CRYPTO-TRANSLATION.md:404-407`).
5. A signature verification against a tag check (`records/author-calls.md:618`).
6. The checker's cost per load, which sizes the verdict cache.
7. One task end to end, counting permutation calls, signature checks and
   re-checks per operation (**P**).
8. What a precomputing pass adds to a compile, against a budget no goal holds
   yet (`records/author-calls.md:117`).
9. Cycle counts on bare metal; `perf` is blocked in this microVM
   (`docs/goals/emitted-speed.md:255-260`).

### Research, named and unrun

1. The published per-byte cost of XKCP's Keccak-p[1600] and libsodium's
   ChaCha20-Poly1305 on x86-64, with and without AVX2.
2. Fault-injection countermeasures for permutation-based modes, and what an
   inverse check costs. FD-72 read no source on it (`records/findings.md:2808`).
3. Precedent for caching a verified signature as a local MAC, and its
   invalidation rules.
4. Precedent for caching a checker's verdicts under a key, and what happens to
   them on a checker upgrade.
5. Per-key precomputation in polynomial MACs, and whether a permutation-based
   MAC has an analogue.

## 7. Questions for the author

**Q1. Precomputation: a compiler pass or a library discipline.** *What it is:*
every crypto parameter is static, and something has to compute the derived
constants (round constants, offsets, the configuration, closed key and nonce
values) before run time. The 2026-10-01 ruling keeps erased values out of code
and routes a run-time literal such as ChaCha20's `10` to precomputation through
`enforcement/N32`. *Why it matters:* a compiler pass serves every program,
crypto or not, and its check is built once. A library discipline needs no
compiler change and repeats in every module. *The options:* (a) a compiler
pass: each module writes its derivations as total functions and the compiler
evaluates them at build; (b) a library discipline: each module computes and
stores its own tables, checked by the differential against the derivation; (c)
split by when the value is known: the compiler pass for anything known at build,
and the library's materialization dial for anything known only at run time,
such as a key's tables or a Shamir x-set's coefficients. *Recommendation:* (c).
No compiler sees a run-time key, so per-key work belongs to the library under
any ruling, and everything known at build goes to the compiler, which is where
*"precompute literally anything that can be"* already points. The derivation
stays the source, and the published vectors check it. Ids: `records/author-calls.md:118`; `enforcement/N32`, `N23`;
`lowering-and-emit/LE29`; `emitted-speed/X10`; `crypto-primitives/K21`, `K24`;
`records/findings.md` FD-55.

**Q2. Whether a cached verdict's tag may outlive the checker version that made
it.** *What it is:* a checker's verdict can be sealed under a key with the
checker's identity in the seal, so a later load checks a tag instead of
re-running the checker, and the checker will change version. *Why it matters:*
a tag that outlives its version keeps accepting verdicts a newer checker would
refuse; a tag that dies with it costs one re-check of everything per upgrade.
*The options:* (a) the tag dies with the version: version and measured identity
sit in the seal's context, so a new checker verifies no old tag and re-derives
each verdict at first load; (b) the tag survives when the new version is
declared a conservative extension of the old; (c) the tag survives at a named
lower tier, accepted only where a requirement admits that tier.
*Recommendation:* (a). An upgrade exists largely to revoke what the old checker
got wrong (one critical bug a year has been found in Coq, the reason MetaCoq
certifies a checker for its kernel, `records/findings.md:2780`), and (b) rests
on a declaration nothing checks. (c) is the reused-signature tier the
certificate discipline already names, and a lighter profile can still pick it. Ids: `records/findings.md:2780-2782`;
`docs/definitions/certificate-discipline.md:58-64`;
`records/author-calls.md:616`; queue row `AU1`.

**Q3. Where the signature-to-tag conversion runs.** *What it is:* a signature
checked once at receipt can be replaced by a cheap tag for every later check,
and the question is who may make that tag. *Why it matters:* a tag convinces
only the holders of its key, and every holder can make one. Converting at the
receiver keeps the power to forge with the party that later checks. Converting
at a shared boundary, such as a gateway or a group store, hands that power to
the boundary and to every checker behind it. *The options:* (a) at the receiver
only, under its own key; (b) at any boundary the receiver trusts, under a key
the two share; (c) at the receiver by default, with a group tag as its own named
tier for group storage. *Recommendation:* (c). It is (a) wherever a single
holder exists, and it gives the group regime the tree already lists
(`.planning/CRYPTO-TRANSLATION.md:352`) a tier whose name says "some member made
this", so the rung grade keeps a group tag from meeting a requirement that names
the receiver. Ids: `records/author-calls.md:616`, `:618`;
`.planning/CRYPTO-TRANSLATION.md:343-354`; `records/findings.md:2786-2794`;
`crypto-primitives/K22`, `K36`.

**Q4. Which instruction set the emitted code may assume.** *What it is:*
population count, the BMI bit operations, the vector lanes and every refusal
among the remaining bucket C rows wait on it, while the rotate and the
multiplies run without it (`docs/arcs/emitted-speed-arc.md:547-548`). The tree
holds no answer, and the arc records no author-call row for it (`:546-547`).
*Why it matters:* parity with tuned C at the primitive needs what tuned C
uses. The control box carries `avx2`, `bmi2` and `adx`, and one host settles
nothing. *The options:* (a) baseline x86-64 only; (b) each target profile states its level,
and a binary built for a level refuses a machine below it; (c) one binary that
chooses per machine at run time. *Recommendation:* (b). The target declaration
is already a row and `NumProfile` already selects a representation per target,
so the level is one more fact the profile states and conformance checks. (c)
puts two code paths into every primitive, and the differential would have to
cover both. Ids: `docs/arcs/emitted-speed-arc.md:541-548`;
`docs/goals/emitted-speed.md:144-152`; `records/findings.md:1603`;
`crypto-primitives/K13`.

**Q5. Whether today's words set goal condition 1's ratio.** *What it is:* the
author's 2026-10-03 words name tuned C as the per-byte ceiling. The ratio goal
condition 1 holds the shipping compiler to, against an outside control, is still
an unreviewed author call. *Why it matters:* a ratio set before the first
measurement on this backend is the guess the goal refuses to carry. *The
options:* (a) parity with tuned C on the crypto kernels becomes the ratio; (b)
parity is recorded as the ceiling, and the ratio is ruled once `X5` reports its
first figure; (c) record neither. *Recommendation:* (b). The ceiling is a
definition and can be written today, and the ratio needs `X5`'s number under it.
Ids: `docs/goals/emitted-speed.md:52-64`, `:242-247`;
`docs/arcs/emitted-speed-arc.md:330`, `:527-536`.

## 8. What went stale in the sources

| statement | stands at | what the tree holds now |
|---|---|---|
| `op-mulhi` has no surface extern, and `E189` is minted and unbuilt | `.planning/CRYPTO-MODEL.md:496` | built 2026-09-09 (`docs/arcs/emitted-speed-arc.md:420-429`; `lib/prelude/prelude.chiral:73-74`) |
| the 5-limb GF(2^255 − 19) form is unavailable without `op-mulhi` | `.planning/CRYPTO-TRANSLATION.md:64` | `mulhu` exists, so the form is available at two multiplies per product |
| the `Op` sum has fifteen constructors, and `op-mulhi` is unwritable | `docs/goals/emitted-speed.md:211`, `:284-288`; `docs/benchmarks/OPT-CANDIDATES-2026-09.md:296-297`, `:349` | sixteen, both multiplies bound, which the goal's own `:121-127` already says |
| the quantity-0 lift is `records/author-calls.md:117`, held and unruled | `records/findings.md:1599`, `:1619` | the row is `:118`, ruled 2026-10-01: never lifted |
