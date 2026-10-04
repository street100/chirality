---
row: crypto-primitives/K61
arc: crypto-primitives
title: a share that is wrong. **The problem**: a tampered or corrupted share rebuilds a wrong secret under `K59`, and recombination alone neither detects it nor names it. `key-custody/KC2` asks for robust decoding that names a tampered share and the count tolerated (`docs/arcs/key-custody-arc.md:283`), and `docs/decisions/decision-quorum-store.md:44-45` keeps verifiable sharing as residue owed its own row. Candidates: robust decoding as Reed-Solomon error correction over `K59`'s field, which corrects up to `(n - k)/2` bad shares with no added data and assumes enough honest shares present, from memory and unpinned; each share sealed in its own compartment so a changed share fails its own seal, the session's reading at `records/author-calls.md:617`, which assumes the seal binds the share's id, version and place (`records/findings.md` FD-72 surface 2) and leaves rollback to `key-custody/KC47`; and verifiable secret sharing, which lets a holder check a share against the dealer's public commitments. Classic VSS rests on discrete log, Feldman's on its hardness and Pedersen's on its binding, both from memory and unpinned, and Shor breaks it (`.planning/CRYPTO-MODEL.md:45`), so a post-quantum VSS rests on hash commitments or lattices and is `KG4`'s to find. Requirement 8 indexes a share by its split under `K36`, which `K59` already states. Research owed: `KG4`
kind: primitive
origin: new
req: 1, 3, 8
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K61: a share that is wrong

The roster row's full cell is in the frontmatter `title` and at
`docs/arcs/crypto-primitives-arc.md:1256`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a join is offered shares, some of which may be wrong. It returns
  one of two things. Either it returns the secret, every share it refused named
  by index and the count it tolerated, or it refuses and names why. It never
  returns a wrong secret silently. Each wrong share arrives in one of two ways.
  Its own seal fails, the case ruled at `records/author-calls.md:617`. Or its
  seal opens and its value is still wrong, which only redundancy among the
  shares can catch. `key-custody/KC2` asks for exactly this: *"robust decoding
  of shares, how it names a tampered share and how many bad shares it
  tolerates"* (`docs/arcs/key-custody-arc.md:283`). `key-custody/KC58` and
  `KC79` wait on it (`:339`, `:503`). Verifiable sharing is the residue
  `docs/decisions/decision-quorum-store.md:44-45` assigns to this row. §5 puts
  its scope to the author.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]], *"Correctness is
  checked by laws and by a differential, beside the vectors."* Also
  requirement 1, *"Every primitive here is a translation before it is a
  module."*, and requirement 8, *"A keyed module's output is indexed by the key
  and the context that produced it"*. These three are the row's own `1, 3, 8`
  (`docs/arcs/crypto-primitives-arc.md:1256`).
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-04. The bank comes first.

- **Bank:** [[banks/evidence-and-split]], Shard 4, the tier ladder
  (`docs/banks/evidence-and-split.md:158-161`). It defines **T2**, plain
  Shamir, as *"the warning case (secrecy without C's integrity)"*, and **T3**
  as *"verifiable split = C"*. This row is the move from T2 to T3.
  [[banks/effect-and-alarm]] Shard 4 lists *"repair from survivors (robust
  decoding corrects *t* bad shares)"* (`docs/banks/effect-and-alarm.md:177`,
  again at `:412`) as one named counter-effect. This row is the decoder that
  counter-effect calls. No bank covers secret sharing, as the K59 design found
  (`docs/arcs/parts/crypto-primitives-K59.md:47-51`). The concept is one kernel
  plus routed carriers, so it needs no bank of its own.

**The shards.**

| what exists | where | rung | reached by |
|---|---|---|---|
| Shamir's field, split and join, refusing a short set, a duplicate x and x = 0 as values | E220 (`docs/elements/catalog.md:669`, `docs/elements/ledger.md:491`), built by `native-protocol/N7` (`docs/arcs/native-protocol-arc.md:66`) | minted, `design`. No module: `grep -ril shamir lib/ prog/` returns nothing | — |
| surplus-share agreement, `sh-agree`: it joins the first t and checks every offered share against that curve, so *"one corrupted share among k >= t+1 surfaces wherever it sits"* | `docs/examples/N07-shamir-gf256.md:267-295`; EXAMPLE audit PASS (`docs/arcs/native-protocol-arc.md:66`) | DESIGNED, example only. The K59 design left it with `N7` (`docs/arcs/parts/crypto-primitives-K59.md:290`) | nothing |
| the drift the K59 design handed this row: *"What recombination over exactly t shares cannot do is detect. What surplus shares give is detection without naming."* | `docs/arcs/parts/crypto-primitives-K59.md:299-303` | reported, not edited | — |
| the split index on the wire, which the K59 design hands to this row and `N8`: TSSDRAFT's 16-octet identifier or SLIP-0039's 15-bit id | `docs/arcs/parts/crypto-primitives-K59.md:286`; TSSDRAFT:540-546 | DEFERRED there to `K61` and `N8` | — |
| the split index as a type: a share branded by its split | E214 (`docs/elements/catalog.md:663`); `K36`'s cell (`docs/arcs/crypto-primitives-arc.md:237`) | minted, `design`. Lowering at a concrete index waits on GAP-29 (`records/lenses/gaps.md:397`) | — |
| the custody composition: Shamir shares, *"each share sealed in its own compartment under its own key"*, navigation under a register-held key. The session's reading, for the author's veto: *"each share's seal binds its context (id, owner, version, place) … so a tampered share fails its own seal and is named"*, *"per-share Shamir commitments become a profile choice beside it"*, and rollback is `KC47`'s | `records/author-calls.md:617`; `key-custody/KC39` (`docs/arcs/key-custody-arc.md:320`); `KC81` (`:528`) | ruled. The reading is open to veto | — |
| the seal itself: the 12-round duplex as the one keyed mode | `records/author-calls.md:639`; `crypto-primitives/K19` (`docs/arcs/crypto-primitives-arc.md:220`), `open`; the composition is `K64` (`:1259`), `open` | ruled construction, no module | — |
| the built AEAD, which does not commit to its key | `lib/crypto/poly1305.chiral`; FD-101 (`records/findings.md:3737`); `K58`'s cell | built, gated (phase 31) | phase 31 |
| the store's demand: *"a corrupted share is detected instead of silently absorbed"* | `docs/decisions/decision-quorum-store.md:36-38` | DECIDED | — |
| the store's residue: *"verifiable secret sharing is residue and gets its own row rather than an unminted deferral"* | `docs/decisions/decision-quorum-store.md:44-45` | DECIDED | — |
| the split store with *"the return track with disagreement handling"* | `native-protocol/N8` (`docs/arcs/native-protocol-arc.md:67`) | `open`, not started | — |
| the response to alteration, which consumes a named share | `key-custody/KC58` (`docs/arcs/key-custody-arc.md:339`), waits on `KC2` | `open` | — |
| a Reed-Solomon or Berlekamp-Welch decoder | none: `grep -rniE 'berlekamp\|reed.solomon' lib prog` returns nothing | absent | — |
| the one unkeyed hash: SHAKE256 at 24 rounds | E206 (`docs/elements/catalog.md:655`); `records/author-calls.md:639`, `:670`, `:673` | minted, `design` | — |
| the check at unlock: an unkeyed check value is an offline guessing oracle | `crypto-primitives/K60` (`docs/arcs/crypto-primitives-arc.md:1255`), `open`; FD-107 (`records/findings.md:3853`) | open | — |

**Prior art.**

- **FD-109** (`records/findings.md:3879`, answering `KG4`). Berlekamp-Welch
  corrects e wrong shares of a degree-t polynomial when *"n ≥ t + 1 + 2e"*
  (RSS12:336, :341). It needs no assumption and adds no bytes. Plain Shamir is
  robust *"if (and only if) t < n/3"* (RSS12:82), and robust sharing is
  impossible at *"t ≥ n/2"* (RSS12:84). Between n/3 and n/2 there are two
  unconditional options. Per-pair MACs cost *"Ω(nκ) bits"* per share
  (RSS12:132). Cramer-Damgård-Fehr costs O(κ + n) bits, and its
  *"reconstruction has exponential (in n) running"* time (RSS12:160). Above
  that, only commitments remain. Hash-commitment VSS (ABCP23; ΠLA in PIVSS24)
  is post-quantum in the QROM for n ≥ 2t + 1 (PIVSS24:98-100). At (512, 255) it
  sends 32 B per share privately and broadcasts 48 B (ΠLA) or 80 B (ABCP) per
  share, by FD-109's division of PIVSS24:1246-1247. Verifying a share costs one
  evaluation plus two hashes (PIVSS24:383). A low-entropy secret takes a
  randomizer, c_i = H(f_i, r_i, γ_i) (PIVSS24:1199-1201). GHL22's lattice PVSS
  proves correct sharing with bulletproofs over a DL group (GHL22:25), so its
  verifiability falls to Shor.
- **FD-107** (`records/findings.md:3853`). Feldman's commitments include the
  constant term's exponentiation, so they are an offline test for a guessable
  secret, and Pedersen's reveal nothing. Both rest on discrete log.
- **FD-101** (`records/findings.md:3737`). ChaCha20-Poly1305 is CMT-1-insecure.
  Keyak states no commitment claim, and the nearest published analysis breaks
  Xoodyak's full-state keyed duplex at 2^32. This bears on the seal, read below.
- **Two pinned designs in the tree, read this run.** TSSDRAFT §4's robust
  sharing appends H(S) to the secret before splitting and checks it after
  joining (TSSDRAFT:515-522). On failure, *"the operation MAY be tried on a
  different set of shares"* (:524-526). That is detection by trial, and nothing
  is named. SLIP-0039 places a 4-byte HMAC digest of the secret at share index
  254 (SLIP39:376). It then concedes that *"an attacker who has knowledge of T −
  1 share values can reduce the entropy of the shared secret to m − 32 bits"*
  (SLIP39:378). That is FD-107's oracle in a published form, and it is why
  SLIP-0039 requires m ≥ 128. Neither design names a share.
- **Soundness of ΠLA over a small field.** The challenge d is drawn from an
  exceptional set. Where the largest such set is smaller than 2^λ, *"the dealer
  needs to amplify the soundness error rate in a standard manner by repeating
  the protocol l = ⌈λ/ log k⌉ times"* (PIVSS24:1221-1229). E220's field is
  GF(256), so k = 256. At λ = 128 that gives **l = 16 repetitions**: the dealer
  runs 16 proofs, and a holder checks 16 openings. This run's arithmetic, not
  stated by the pin. Every ABCP and ΠLA cost FD-109 cites is for a 256-bit
  field (PIVSS24:1233), measured over SHA-256 (:1269).

**The bound at the quorums in use.** The bound n ≥ k + 2e, with k = t + 1 in
FD-109's notation, gives e = 0 at 2-of-3 and e = 1 at 3-of-5. FD-109 states
this as the session's reading. This run adds the argument for 2-of-3. With one
wrong share among three, each pair of points fixes a line. The pair of good
shares gives the true line, and the two pairs that include the bad share give
two other lines. No line passes through all three points, and each candidate
passes through exactly two, so `sh-agree` sees disagreement and nothing can
pick the true line. That is K59's drift note in numbers. Argued, not run by
probe.

**What the seal changes, this run's reading.** Under `:617`, a share whose
seal fails is known to be bad before any decoding. A bad share at a known
position is an erasure. A bad share at an unknown position is an error. Any k
good shares rebuild by Shamir's threshold alone (FD-106,
`records/findings.md:3834`), so with failing seals named the join tolerates
**n − k** named shares: 1 at 2-of-3 and 2 at 3-of-5. Decoding unaided tolerates
⌊(n − k)/2⌋. The seal turns errors into erasures, and that roughly doubles the
count tolerated at no added bytes beyond the seal `KC81` already pays.

**What the seal leaves.** A share whose seal opens can still be wrong in three
ways:

- **(i) Rollback.** An older, validly sealed share is put back. That is
  `KC47`'s (`docs/arcs/key-custody-arc.md:328`, ruled through `:619`).
- **(ii) A key the attacker holds or can guess.** The compartment key is
  derived in registers (`KC81`, `KC62`), so a storage attacker lacks it, and a
  seal with plain integrity is enough. A key-commitment break (FD-101) needs an
  adversary who holds both keys. It reaches a swapped share only where a
  compartment key is guessable, as with a password factor (`K60`'s case), or
  where an insider holds the keys. Which transform the lock seal takes is
  `records/author-calls.md:701`, unanswered.
- **(iii) A wrong dealing.** The dealer wrote a wrong share, before any seal.
  Only redundancy among the shares or a commitment from the dealer reaches it.

## 3. The delta

Subtract §2 and four things remain.

1. **No join returns names.** E220's join refuses short sets, duplicate x and
   x = 0 (`docs/elements/catalog.md:669`). Nothing takes per-share seal
   verdicts, skips failing shares, and returns the secret beside the indices it
   refused. `sh-agree` detects and does not name
   (`docs/arcs/parts/crypto-primitives-K59.md:299-303`).
2. **No decoder exists** for the seal-valid wrong share. Of §2's three ways,
   only (iii), and (ii) where seals cannot reach, are this row's. At
   n ≥ k + 2 a decoder over E220's field names one such share. Below that it
   can only detect. Nothing states this bound as a typed result, which is what
   `KC2` asks for: *"how many bad shares it tolerates"*.
3. **No gate holds the bound.** Requirement 3 needs mutants that must go red.
   Four are needed: a decoder that returns the wrong secret at e beyond its
   bound, a join that uses a share whose seal failed, a 2-of-3 join that names
   a share it cannot name, and a decoder that names the wrong index.
4. **Verifiable sharing has no form and no consumer named.** Hash-commitment
   VSS is the only post-quantum form pinned (FD-109). It protects a holder or a
   joiner against a **dealer** it does not trust. In the custody path, the
   dealer is the owner's own ceremony (`KC82`, `docs/arcs/key-custody-arc.md:551`),
   and the threat `:617` answers is to storage. No row in either arc names a
   dealer the joiner distrusts. `K40`'s shares over disjoint routes come
   closest (`docs/arcs/crypto-primitives-arc.md:563`), and it consumes Shamir
   as a transport. Its published solve, PSMT, is error correction over the
   routes, not VSS.

The split index on the wire (§2, handed down by K59 Q11) is serialization, and
TSSDRAFT's 16-octet identifier is its published form. That serialization is
`N8`'s. This row's join compares indices and is indifferent to their encoding.

**Verdict:** a real delta, items 1 to 3, buildable now. Item 4 is a question of
scope that §5 hands to the author.

## 4. The shapes

### Shape A: decode only, no seal verdict in the join
- **Form:** an errors-only decoder over E220's field. It takes n offered shares
  and returns the secret and the indices it corrected while e ≤ ⌊(n − k)/2⌋,
  and otherwise `sh-agree`'s detection without names. The seal stays entirely
  outside the join.
- **Costs:** no added bytes. One decoder: Berlekamp-Welch, a linear system over
  GF(256) per byte column (WIKIBW:28), or enumeration over k-subsets with an
  agreement count, which is `sh-join` C(n, k) times (10 joins at 3-of-5).
- **Forbids:** a named share at 2-of-3. It tolerates half of what the seal's
  erasures give, so at 3-of-5 it names 1 where a seal-aware join names 2. It
  discards information `:617` already pays for.

### Shape B: seal verdicts as erasures, decoding over what opened
- **Form:** the join takes each share beside its seal verdict: opened, or
  failed with its index. Shares that failed their seal are named and dropped as
  erasures. Over the m shares that opened: at m = k it joins and reports no
  check; at m = k + 1 it detects a seal-valid wrong share (`sh-agree`) and
  refuses without naming it; at m ≥ k + 2e it names and corrects up to e. The
  result is a closed sum: `ok` carries the secret, the erased indices, the
  corrected indices and the margin left; `refused` carries the reason and every
  index that is known. The seal is `K19` and `K64`'s, and the join reads only
  its verdict.
- **Costs:** Shape A's decoder over the opened shares, plus one closed result
  type. No bytes beyond the seal `KC81` pays. Under E214, the brand on a share
  is the same split's brand, so the join also refuses shares of two splits at
  load.
- **Forbids:** a join that consumes an unopened share. The seal's verdict is
  typed in, so a share that never reached a seal does not enter. That is
  wanted: `:617` is the ruled composition.

### Shape C: hash-commitment VSS (ΠLA over SHAKE256) beside the shares
- **Form:** at split, the dealer publishes c_i = H(f_i, r_i, γ_i) and the
  response polynomial z under a challenge d = H(c_1 … c_n, c'_1 … c'_n)
  (PIVSS24:1119-1141, :1199-1201), with H being E206's SHAKE256 under a label
  per `:639`. A holder checks its share in one evaluation plus two hashes. A
  joiner checks each offered share before the join, which names every bad share
  whose commitment fails, at erasure strength.
- **Costs:** per share, the γ randomizer and r_i privately, and a hash output
  of broadcast, 48 B at FD-109's division for a 256-bit field. Over GF(256) the
  proof repeats 16 times at λ = 128 (PIVSS24:1227-1229), so z and c' are
  carried 16 times over. This run has not measured the bytes at GF(256). A
  commitment store sits beside the shares, and it must be sealed or keyed so it
  is no oracle (FD-107). The γ randomizer hides f_i, as PIVSS24:1199-1201
  states, and the scheme's security rests on the QROM proof
  (PIVSS24:1208-1212).
- **Forbids:** a dealer giving a holder an inconsistent share undetected, which
  neither A nor B forbids. A commitment kept per share is the oracle at a finer
  grain unless γ carries a full key's entropy, by FD-107's last clause.

### Shape D: a check on the rebuilt secret (TSSDRAFT §4, SLIP-0039's digest)
- **Form:** append H(S) or a keyed digest to the secret before splitting, check
  it after joining, and retry other subsets on failure (TSSDRAFT:515-526).
- **Costs:** a hash width on every share. C(n, k) joins in the worst case.
- **Forbids:** nothing new. It detects and names only by trial. Its check value
  is an offline test of a low-entropy secret, which SLIP39:378 concedes and
  FD-107 names. That is `K60`'s problem, and `K60` is open. **Rejected** here.
  It stays a `K60` candidate.

### Refused outright: Feldman and Pedersen
Shor breaks both (`.planning/CRYPTO-MODEL.md:45`, from the cell), and Feldman
is also FD-107's guessing oracle. Each is listed only as the shape FD-109
replaces with Shape C.

**Does the tree settle it?** In part. `:617` settles that the seal carries the
first line, which rules Shape A down to a sub-part of B. The decoder's inner
form, Berlekamp-Welch against enumeration over k-subsets, is settled by
neither, and §5 defers it to the SPEC. Whether C is built at all is not settled
by any document, so §5 asks.

## 5. The call

- **Chosen: Shape B**, the join that reads seal verdicts as erasures and
  decodes over what opened. It is the only shape that uses the ruled
  composition (`records/author-calls.md:617`). It gives `KC2` the count it asks
  for as a typed value: n − k named by seal, plus ⌊(m − k)/2⌋ named among the m
  that opened. It needs no assumption past the seal's own, and it adds no
  bytes. Shape A is its inner part. Shape D is `K60`'s. Shape C is held for the
  author (Q1).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is a hash-commitment VSS (Shape C) built at all, and for which dealer? | **NEEDS-AUTHOR** | No document names a dealer the joiner distrusts. In custody the dealer is the owner's ceremony (`KC82`), and `:617`'s seal answers the storage threat. `decision-quorum-store.md:44-45` says VSS *"gets its own row"*, and this is that row. Building C costs a commitment store, 16 proof repetitions over GF(256) at λ = 128 (PIVSS24:1227-1229), and a new oracle surface that FD-107 requires be keyed or carry γ at full entropy. Not building it leaves a wrong dealing caught only at n ≥ k + 2 by decoding. Text below |
| 2 | Which bad shares are this row's and which belong elsewhere | RESOLVED | a share whose seal fails is named by the seal and consumed as an erasure here (`:617`). Rollback is `KC47`'s (`docs/arcs/key-custody-arc.md:328`). A seal-valid wrong share is this row's decoder's. §2's (i) to (iii) |
| 3 | The count tolerated, stated | RESOLVED | n − k by seal (Shamir's threshold, FD-106); errors among the m opened shares up to ⌊(m − k)/2⌋ (RSS12:336, FD-109); detection without names at m = k + 1 (`docs/examples/N07-shamir-gf256.md:267-281`). At 2-of-3: 1 by seal, 0 by decoding. At 3-of-5: 2 by seal, or 1 by decoding with all five opened |
| 4 | The decoder's inner form: Berlekamp-Welch or enumeration over k-subsets | DEFERRED(this element's SPEC) | both decode uniquely within the bound. Enumeration reuses E220's `sh-join` and costs C(m, k) joins, 10 at 3-of-5. Berlekamp-Welch costs a GF(256) linear solve per byte column and is new field code (WIKIBW:28). Lean: **enumeration** at the quorum sizes in use, measured by the SPEC |
| 5 | Whether the canonical profile's n carries surplus, e.g. 3-of-5 over 2-of-3, so a seal-valid wrong share is named | DEFERRED(`key-custody/KC83`) | the factor set is the profile's (`docs/arcs/key-custody-arc.md:552`; `records/author-calls.md:605`, `:611`). This row states what each (n, k) buys (Q3) |
| 6 | Does the per-share seal need key commitment for a swapped share to fail | DEFERRED(`crypto-primitives/K19`; `key-custody/KC14`) under `records/author-calls.md:701`, unanswered | a storage attacker lacks the register-derived compartment key, so a seal with plain integrity is enough. Commitment matters only where a compartment key is guessable or held by the attacker (§2 (ii)). This row reads the verdict and does not choose the transform |
| 7 | What the seal binds (id, owner, version, place) | DEFERRED(`crypto-primitives/K64`) | the layered seal's composition (`docs/arcs/crypto-primitives-arc.md:1259`). FD-72 surface 2 via `:617`'s reading |
| 8 | Shares of two splits offered to one join | DEFERRED(`E214`) | the brand refuses at load (`docs/elements/catalog.md:663`). At run time the join also compares the split index and refuses a mismatch. The wire's encoding is `native-protocol/N8`'s (`docs/arcs/native-protocol-arc.md:67`) |
| 9 | What happens to a named share | DEFERRED(`key-custody/KC58`) | refuse, raise the alarm, quarantine and rebuild (`docs/arcs/key-custody-arc.md:339`). This row returns the names and does not act on them |
| 10 | `sh-agree`: N7's or this element's | RESOLVED: this element consumes it as the m = k + 1 case of Shape B; `N7` builds both | K59 Q15 left it with `N7` *"beside `K61`"* (`docs/arcs/parts/crypto-primitives-K59.md:290`). Detection and naming answer to one bound, so one gate covers both. `N7`'s row already holds *"corrupted-share detection"* (`docs/arcs/native-protocol-arc.md:66`) |
| 11 | A check value on the rebuilt secret (Shape D) | DEFERRED(`crypto-primitives/K60`) | it is the check at unlock and its oracle (`docs/arcs/crypto-primitives-arc.md:1255`; FD-107; SLIP39:378) |
| 12 | The hash, if Q1 builds C | RESOLVED conditionally: E206's SHAKE256 under its own label | one machine (`records/author-calls.md:639`, `:670`, `:673`). PIVSS24 measured SHA-256 (:1269), so its timings do not transfer |
| 13 | The gate's language and file kind | DEFERRED(`E208`) | native (`records/author-calls.md:546`), raw `.chiral` plus `.port` (`:698`) |
| 14 | The translation (requirement 1) | owed: a `translate` run before the module, quoting RSS12, WIKIBW, MASSEY93 and TSSDRAFT §4, or the K59 translation widened | K59 Q12 owes `docs/translations/shamir-gf256.md`. Robust decoding is a section of that object (FD-109 reads Shamir's scheme as a Reed-Solomon code through MASSEY93:76), so the cheaper route is one artifact. The `translate` run decides |
| 15 | Constant time | DEFERRED(`crypto-primitives/K54`) | decoding branches on which shares agree, a function of the shares and so of the secret. Enumeration's control flow depends on which subset agrees. A named `K54` site, as E220's field is |

**NEEDS-AUTHOR, Q1, put plainly.** *Is a verifiable secret sharing built at
all, and if so, for whom? Today every split in the tree is dealt by the owner's
own ceremony, and each share is sealed in its own compartment, so a tampered
share fails its seal and is named. The one wrong share no seal catches is one
the dealer itself wrote wrong. A hash-commitment VSS (ΠLA over SHAKE256,
post-quantum, no discrete log) catches that, but it costs a commitment kept per
share, 16 proof repetitions over GF(256), and a stored value that must itself
be sealed or randomized so it is not a password-guessing oracle. Options: (a)
build it now, as this element's second half; (b) don't build it, and the
residue at `docs/decisions/decision-quorum-store.md:44-45` is answered by the
seal plus decoding, with a dealer the joiner distrusts named a limit; (c) hold
it until a row names a distrusted dealer, `native-protocol/N8`'s holders or
`crypto-primitives/K40`'s routes, and open it there. Recommended: (c). No
consumer today needs it, and the element minted here does not depend on the
answer.*

## 6. The mint packet

- **Elements:** one, the seal-aware robust join and its gate. Decoder and gate
  constrain each other, since the mutant set depends on the decoder's form
  (Q4), so they mint as one, on the ground the K59 design used
  (`docs/arcs/parts/crypto-primitives-K59.md:276`). Shape C is not in it. Q1
  decides whether it ever is, and where.
- **Band:** `UNASSIGNED`. The arc holds no reserved block, so the mint takes the
  next free number tree-wide. E220 is the highest at `docs/elements/catalog.md:669`.
- **Catalog row:**
  `| E<NN> | **A wrong share, named: a join that takes each share beside its seal's verdict, drops every failed share as a named erasure, and decodes over the shares that opened, returning the secret with every refused and corrected index and the margin left, or a refusal naming what it knows.** Tolerates n − k by seal and ⌊(m − k)/2⌋ seal-valid wrong shares among m opened; at m = k + 1 detects without naming (sh-agree). Mutants: a join that uses a share whose seal failed, a decoder past its bound returning a secret, a 2-of-3 join that names a share, a corrected index off by one, and shares of two splits joined | primitive | Reed-Solomon decoding of Shamir shares (RSS12:82, :336, :341; WIKIBW:28; MASSEY93:76); TSSDRAFT §4 (TSSDRAFT:515-526) as the detecting predecessor | SPEC | No decoder exists. E220's join refuses and does not name, and N07's sh-agree detects and does not name. The seal per share is ruled at records/author-calls.md:617, which turns errors into erasures, so the count tolerated roughly doubles at no added bytes. Built by native-protocol/N7 beside E220. VSS is not in it (author call) | SH |`
- **Ledger row:**
  `| E<NN> | shamir-robust-join | design | the seal-aware robust join over E220: verdicts in, erasures named, errors decoded within ⌊(m − k)/2⌋, sh-agree's detection at m = k + 1, a closed result naming every index; its native gate holds the bound at 2-of-3 and 3-of-5 and five named mutants; the decoder's form is the SPEC's | E220, E214, E208, N7, K19, K64, KC58, KC83, K54 | SH |`
- **Size:** about 80 to 150 lines of module and 150 to 250 of judge and
  fixture. Basis: `sh-agree` with its helpers is about 30 lines
  (`docs/examples/N07-shamir-gf256.md:267-295`), and enumeration adds a subset
  walk and an agreement count over `sh-join`. Berlekamp-Welch would add a
  GF(256) linear solve. The judge follows the K59 design's probe sizes (153 and
  70 lines, `docs/arcs/parts/crypto-primitives-K59.md:324-325`). One `lib/`
  file, `lib/crypto/shamir-robust.chiral` or a section of E220's module (the
  SPEC chooses), plus one judge and one fixture. Not measured by probe here.
- **Waits on:** E220's module, built by `N7`; the translation (Q14); E208's
  floor. `K19` and `K64` gate only the verdict's producer, which a fixture
  stands in for. `:701` gates only Q6's case.
- **Owed outside this file**, none written here, since this run's write surface
  is this artifact alone:
  - an author-calls row for Q1;
  - `K61`'s cell drift, from K59: *"recombination alone neither detects it nor
    names it"* holds only at exactly k shares;
  - bank drift at `docs/banks/effect-and-alarm.md:177` and `:412`: *"robust
    decoding corrects *t* bad shares"* should read ⌊(n − k)/2⌋, and n − k
    where seals name them;
  - `key-custody/KC2`'s research is answered by FD-109 plus Q3 here, which its
    row may cite.
- **Research owed**, not blocking the mint:
  - ΠLA's bytes per share over GF(256) with 16 repetitions, which is measured
    nowhere (only if Q1 builds C);
  - a lattice VSS whose proofs are lattice-based too (FD-109 §5, not looked
    for);
  - McEliece-Sarwate 1981 and Tompa-Woll 1986, unread (FD-109 §5);
  - Keyak's key commitment, which FD-101 §5 reads by transfer and which no
    source checks.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/key-custody-arc]],
  [[arcs/native-protocol-arc]], `docs/arcs/parts/crypto-primitives-K59.md`,
  `docs/examples/N07-shamir-gf256.md`, [[banks/evidence-and-split]],
  [[records/findings]] FD-101, FD-106, FD-107, FD-109.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
