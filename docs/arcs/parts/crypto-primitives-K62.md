---
row: crypto-primitives/K62
arc: crypto-primitives
title: refreshing shares. **The problem**: B9 reseals under a fresh key, challenge and masks at every open (`.planning/KEY-STALL-CONTENTS.md:79`), which kills a share held on another device at the first open it missed, `key-custody/KC9` and `KC55` (`docs/arcs/key-custody-arc.md:290`, `:336`). A refresh that keeps the secret and changes every share also bounds what a slow attacker gathers across epochs. Candidates: proactive secret sharing, each holder adding a fresh sharing of zero, which keeps the secret and assumes the holders present at the refresh, from memory and unpinned; re-dealing from the recombined secret inside the ceremony (`key-custody/KC82`), which assumes the secret whole there and every holder reachable; and a reseal that keeps the shares and changes only their seals and masks, which keeps a missed device's share valid and assumes a share's exposure is not what the reseal guards. Each fresh sharing draws `K55`'s one-time coefficients from `K18`'s source. Requirement 6 holds: a holder is a place or a device and never a user. Research owed: `KG5`
kind: primitive
origin: new
req: 1, 4, 8
status: audited
updated: 2026-10-04
---

# crypto-primitives/K62: refreshing shares. **The problem**: B9 reseals under a fresh key, challenge and masks at every open (`.planning/KEY-STALL-CONTENTS.md:79`), which kills a share held on another device at the first open it missed, `key-custody/KC9` and `KC55` (`docs/arcs/key-custody-arc.md:290`, `:336`). A refresh that keeps the secret and changes every share also bounds what a slow attacker gathers across epochs. Candidates: proactive secret sharing, each holder adding a fresh sharing of zero, which keeps the secret and assumes the holders present at the refresh, from memory and unpinned; re-dealing from the recombined secret inside the ceremony (`key-custody/KC82`), which assumes the secret whole there and every holder reachable; and a reseal that keeps the shares and changes only their seals and masks, which keeps a missed device's share valid and assumes a share's exposure is not what the reseal guards. Each fresh sharing draws `K55`'s one-time coefficients from `K18`'s source. Requirement 6 holds: a holder is a place or a device and never a user. Research owed: `KG5`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a secret held as Shamir shares over E220's field can be given a
  new set of shares of the same secret, with the old set unable to combine with
  the new one. A holder that missed the change can be given its share of the
  new set again, without the secret leaving the ceremony that makes it. The
  fresh coefficients enter through requirement 4's one discipline, and each set
  carries its own split index under requirement 8.
- **Serves:** requirement 4 of [[arcs/crypto-primitives-arc]] (`:135`),
  *"Randomness enters through one discipline and everything downstream of it is
  deterministic and reproducible."* The arc assigns `K62` to requirement 4 at
  `:1282`. Also requirement 8 (`:162`), *"A keyed module's output is indexed by
  the key and the context that produced it"*, since a share set is indexed by
  its split, and requirement 1 (`:98`), *"Every primitive here is a translation
  before it is a module."* §5 disposes all three. Requirement 6 (`:142`) binds
  as the cell says: a holder is an index `x` and a place, never a user.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04. The bank comes first.

- **Bank:** [[banks/evidence-and-split]], Shard 4, the tier ladder
  (`docs/banks/evidence-and-split.md:157-161`). T2 is plain Shamir and T3 a
  verifiable split. Refresh moves no share along that ladder: a refreshed set
  is still T2 under the seal `:617` adds. No bank covers secret sharing, as the
  K59 and K61 designs found (`docs/arcs/parts/crypto-primitives-K59.md:47-51`,
  `docs/arcs/parts/crypto-primitives-K61.md:53-55`). The concept is one kernel
  plus routed carriers, so it needs no bank of its own. The one tree text that
  names refresh as a mechanism is
  `docs/definitions/secure-datum-model.md:93`: *"Moving target / proactive
  refresh. Re-derive / re-encrypt / relocate on a timer, so a slow scrape races
  rotation"*. Its next bullet (`:95-96`) counts a split as a multiplier only
  *"when combined with encryption + refresh + windowing"*.

**The shards.**

| what exists | where | rung | reached by |
|---|---|---|---|
| Shamir's field, split and join, coefficients as an argument, refusing a short set, duplicate x and x = 0 | E220 (`docs/elements/catalog.md:669`, `docs/elements/ledger.md:491`), built by `native-protocol/N7` | minted, `design`. No module: `grep -ril shamir lib/ prog/` returns nothing | — |
| the coefficient-reuse leak: one a1 at one x across two splits gives s ⊕ s′ | `docs/arcs/parts/crypto-primitives-K59.md:141-143` (`ru`, measured); FD-106 item 2, derived and unpinned (`records/findings.md:3834`) | measured | — |
| the draw: Shamir's split takes `k − 1` coefficients per secret byte, per split | E215's consumer table, `docs/arcs/parts/crypto-primitives-K18.md:262`; `docs/elements/ledger.md:486` | E215 minted, `design` | — |
| the one-use carrier the coefficients ride | `crypto-primitives/K55` (`docs/arcs/crypto-primitives-arc.md:1220`), blocked on `records/author-calls.md:704` | designed, blocked | — |
| a share branded by the split it came from | E214 (`docs/elements/catalog.md:663`); `K36`'s cell names *"a Shamir share under the split it came from"* (`docs/arcs/crypto-primitives-arc.md:237`) | minted, `design`; lowering at a concrete index waits on GAP-29 (`records/lenses/gaps.md:397`) | — |
| the seal-aware robust join, which consumes E220's field and split index | `crypto-primitives/K61`, `docs/arcs/parts/crypto-primitives-K61.md:261-267` | designed, blocked on `records/author-calls.md:709` (VSS) | — |
| no root: what must encrypt everything is a root split into pieces *"that never exist whole outside a ceremony"* | `records/author-calls.md:599` | ruled | — |
| the whole stays only inside the ceremony, for the derivation, then is shredded | `records/author-calls.md:604` (`.planning/ROOT-AUDIT.md` Q1, option (b), `:141-145`) | ruled | — |
| every recombination is a ceremony with factors present, register custody, an atomic section, derive, shred | `records/author-calls.md:605`; `key-custody/KC82` (`docs/arcs/key-custody-arc.md:551`) | ruled; `KC82` designed, blocked | — |
| the weaker path is taken and named: *"Threshold operation on shares, Q1's option (c), stays the stronger rung and is unbuilt"* | `.planning/ROOT-AUDIT.md:228` (R36), agent tier, supporting only | reading | — |
| recovery: *"a re-sharing ceremony from K of the remaining factors, with no recovery key held whole between ceremonies"* | `.planning/ROOT-AUDIT.md:107` (R40), `:133`, agent tier, supporting only | proposed | — |
| each share sealed in its own compartment; navigation under a register-held key | `records/author-calls.md:617`; `key-custody/KC81` (`docs/arcs/key-custody-arc.md:528`) | ruled | — |
| freshness: *"each update derives the next key and shreds the last"*, so an older sealed share fails to open | `records/author-calls.md:619`, the session's reading for the author's veto | ruled, reading open | — |
| what happens at a reseal to an absent factor | `records/author-calls.md:582`, `key-custody/KC33` (`docs/arcs/key-custody-arc.md:314`). Its crypto-lane note: *"Put to the author after `key-custody/KC9`'s research on share refresh"* | `unreviewed` | — |
| B9: *"every open ends by resealing the bundle under a fresh key, a fresh `r` and fresh masks, answered by the factors still present"* | `key-custody/KC31` (`docs/arcs/key-custody-arc.md:312`, *"every open reseals under a fresh key, challenge and masks"*); `.planning/KEY-STALL-CONTENTS.md:79`, agent tier, supporting only | draft | — |
| the research rows | `KG5` (`docs/arcs/crypto-primitives-arc.md:1273`); `key-custody/KC9` (`docs/arcs/key-custody-arc.md:290`) | both unrun. No `FD` row answers either | — |
| a published source on proactive sharing | none. `grep -rniE 'proactive\|herzberg\|shares? of zero\|reshar' --include=*.md` finds only the arc row, `KG5` and `secure-datum-model.md:93`, beside one false match at `records/findings.md:253` (*"aresharedby"*). Nothing under `.planning/sources/` | absent | — |

**Prior art, from memory and unpinned.** `KG5` has not run, so none of the
following has a pin. Herzberg, Jarecki, Krawczyk and Yung (CRYPTO 1995)
refresh by having each holder deal a sharing of zero and every holder add the
sub-shares it receives to its own share. The secret is never rebuilt, and an
adversary who holds fewer than k shares in each period learns nothing across
periods. Their share recovery rebuilds a lost holder's share from k others,
each blinded by a sharing of zero at the lost index. Their adversary is
mobile, and the holders are separate parties on a synchronous broadcast
channel. Feldman commitments make their refresh verifiable, and that part
falls to Shor (`.planning/CRYPTO-MODEL.md:45`, as cited in `K61`'s cell). Later
asynchronous and dynamic-committee forms exist. The session does not hold
their names reliably enough to list.

**Measured 2026-10-04, this run.** The probe is
`/root/.claude/hermes/cache/scratch/k62/rf.prog`, run with
`bin/chirality run`: exit 63, all six checks green, 2.85 s wall. It uses the
K59 probe's masked multiply at 0x11B (`docs/arcs/parts/crypto-primitives-K59.md:92-93`)
over one byte, with coefficients as inputs and nothing drawn. Refresh is
written as adding a sharing of zero, f′(x) = f(x) + g(x) with g(0) = 0:

- **bit 0, the secret is kept at k = 2.** The refreshed shares at x = 1, 2
  join to s on all 65,536 (s, a1) at b1 = 91: 0 failures.
- **bit 4, the secret is kept at k = 3.** The refreshed shares at x = 1, 2, 3,
  with a2 = 83 and g = 7x + 200x², join to s on all 65,536 (s, a1): 0
  failures.
- **bit 1, an old share does not combine with a new one.** Joining an old
  share at x = 1 with a refreshed share at x = 2 returns s on **0 of 65,536**
  rows at b1 = 91. The error is b1 · x2 · x1 / (x1 ⊕ x2), so the mix returns
  a **wrong secret, not a refusal**.
- **bit 2, the control.** At b1 = 0, which is no refresh, the same mix
  returns s on **all 65,536** rows. The bit-1 check can see a failure.
- **bit 3, rejoin.** A holder at x = 3 that missed the refresh is given its new
  share f′(3) by Lagrange at the point 3 over the refreshed shares at 1 and 2:
  0 failures over 65,536.
- **bit 5, secrecy across one refresh at k = 2.** An adversary takes the old
  share at x = 1 and the refreshed share at x = 2, one share in each period.
  For every s, (a1, b1) is recovered from that pair on all 2^24
  (s, a1, b1): 0 failures. The map is therefore a bijection for each s, so
  the pair is uniform whatever s is.

Two readings follow from the algebra. Neither needs a source, and each is
argued from the measured identities.

- **A fresh split and an added sharing of zero give the same new shares.**
  f + g with g uniform among polynomials of degree k − 1 and g(0) = 0 is
  uniform among polynomials with constant term s. A fresh split of s is the
  same distribution. The two shapes differ only in where the work runs and
  who must be present. The output does not differ.
- **In one stall, what adding zero costs depends on where the masks sit.**
  `KC31` keeps a share at rest only as `mask_i = share_i ⊕ o_i`
  (`docs/arcs/key-custody-arc.md:312`; `.planning/KEY-STALL-CONTENTS.md:77`,
  supporting). Addition in GF(256) is XOR, so a sharing of zero adds to the
  mask directly: mask_i ⊕ g(x_i) = (share_i ⊕ g(x_i)) ⊕ o_i. On the masks,
  adding zero needs no factor answer and unmasks no share. Measured by the
  design audit, `/root/.claude/hermes/cache/scratch/k62/mask.prog`, exit 7,
  three checks green over all 65,536 (s, a1) at k = 2: the refreshed masks,
  stripped, join to s; they strip to f + g; and the share at x = 1 changed on
  every row. What it does not buy is a bound against a factor answer already
  taken: o_i is unchanged and storage shows each mask's difference g(x_i).
  Only a new challenge changes o_i, and that needs every factor's answer.
  Shape B meets the same at the mask layer, since re-masking n new shares
  needs n answers. Where a share sits unmasked under its compartment's seal
  (`records/author-calls.md:617`, `KC81`), adding zero opens all n shares at
  once in one process, any k of which determine s, so its never-whole
  property rests on separate holders. Where the masks sit in `:617`'s
  composition is `KC31`'s to settle (`docs/arcs/key-custody-arc.md:312`).

## 3. The delta

Subtract §2 and four things remain.

1. **No refresh operation exists.** E220 splits and joins
   (`docs/elements/catalog.md:669`). Nothing takes a share set and returns a
   new set of the same secret under a new split index while consuming the old
   set. A fresh split of the joined secret is two E220 calls, but nothing
   states the composition's obligations: fresh coefficients through E215 and
   `K55`, a new index under E214, and the old set consumed.
2. **No rejoin operation exists.** E220's join evaluates at zero. Nothing
   evaluates the shared polynomial at a holder's nonzero index to re-issue
   that holder's share (§2 bit 3). The refusal it needs is the one that
   matters most: a re-issue at x = 0 is the secret itself.
3. **A stale share mixed in is silent.** Measured, bit 1 returns a wrong
   secret and does not refuse. E220's run-time refusals (short set, duplicate
   x, x = 0) cannot see it. Only the split index can, as E214's brand at load
   and as a run-time index comparison, and nothing yet ties a refresh to a new
   index.
4. **No gate holds any of it.** Requirement 3's mutants for this operation are
   unnamed: coefficients reused across the refresh (the K59 leak), the old
   index kept, a re-issue at x = 0 or at the wrong x, and a refresh that leaves
   the old set usable.

Not this row's delta, and routed in §5: whether B9 keeps the bundle key or
rotates it (`KC31`), what a reseal does with an absent factor (`KC33`, `:582`),
the recovery path (`KC55`), when a refresh runs (`KC82`'s profile), and how a
re-issued share reaches another device (the seal, `K64`, and the wire,
`native-protocol/N8`).

**Drift, reported and not edited:**

- The cell reads B9 as a refresh that kills a missed share. B9 reseals under a
  *fresh key* (`.planning/KEY-STALL-CONTENTS.md:79`), so the secret itself
  changes at every open. No refresh that keeps the secret saves a missed
  device's share under B9 as drafted. Only re-issuing a share of the new key
  at the device's index does that, which is item 2 here. A refresh keeps the
  secret only where custody keeps it, and that choice is `KC31`'s.
- The cell says adding zero *"assumes the holders present"* and re-dealing
  *"every holder reachable"*. In one stall, adding zero opens all n shares at
  once where they sit under seals, and needs no factor where they sit as
  `KC31`'s masks (§2). Re-dealing joins k, then delivers to all n. Under
  both, a missed holder needs item 2.

**Verdict:** a real delta, items 1 to 4: one small element over E220. The
shape choice in §4 can be made without `KG5` for the consumer the tree has.

## 4. The shapes

### Shape A: a sharing of zero added per holder (HJKY, from memory and unpinned)
- **Form:** each holder i deals g_i with g_i(0) = 0 and sends g_i(x_j) to
  holder j. Each holder adds what it receives to its own share. Share recovery
  rebuilds a lost share from k blinded contributions. The secret is never
  rebuilt.
- **Costs:** n draws of k − 1 coefficients each per refresh, against Shape B's
  one. n² sub-shares, each sealed to its receiver. Every holder must be live at
  the refresh, and a holder that misses it needs the recovery protocol. The
  published form verifies dealings with Feldman commitments, which fall to
  Shor. A post-quantum verifiable form would be `K61`'s hash-commitment VSS,
  held at `records/author-calls.md:709`. In the stall, where shares sit
  unmasked under their seals, it opens all n at once in one process and its
  never-whole guarantee is gone. Where `KC31` keeps the masks, it runs on them
  with no factor present and bounds nothing against an answer already taken
  (§2). It re-issues no lost share without k shares joined at a point.
- **Forbids:** the secret whole at any point, but only where the holders are
  separate. That is Q1's option (c), *"never whole"*, which
  `records/author-calls.md:604` did not take for the stall.

### Shape B: re-split inside the ceremony, plus re-issue at an index
- **Form:** two operations over E220. `refresh` takes k shares of split index
  i, consumed linearly. It joins them inside the ceremony, splits the same
  secret with fresh coefficients under split index i′ ≠ i, and returns the n
  new shares under i′. `reissue` takes k shares of index i and a holder's
  nonzero index x_j. It returns f(x_j) under index i, and it refuses x = 0 and
  any x outside the set's declared indices. Both run only where E220's join
  runs, inside `KC82`'s ceremony.
- **Costs:** one draw of k − 1 coefficients per byte per refresh, already
  E215's split row. One Lagrange evaluation at a point for re-issue, the same
  weights as the join with 0 replaced by x_j (§2 bit 3). k shares to join.
  Where `KC31` keeps the masks, re-masking the n new shares needs each
  factor's answer (§2), which is `records/author-calls.md:582`'s question. The
  secret is whole inside the ceremony, and every open already makes it whole
  there (`records/author-calls.md:605`), so a refresh run at an open adds no
  new whole moment. Delivery to every holder stays, and a missed holder is
  re-issued at a later ceremony.
- **Forbids:** a refresh outside the ceremony, and a refresh by holders that
  share no ceremony, which is Shape A's case. It also forbids an old and a new
  set combining, by the index.

### Shape C: keep the shares, change only seals and masks
- **Form:** the polynomial is unchanged. Each refresh reseals each share under
  a fresh compartment key and fresh mask.
- **Costs:** no draw for coefficients. It keeps a missed device's share valid
  as a share.
- **Forbids:** nothing an adversary gathers over time. Measured, bit 2: at
  b1 = 0 an old share combines with a later one on every row. A share read in
  one period plus k − 1 read later rebuild s, so this shape gives no
  cross-epoch bound, which the cell names as a purpose of the row. It holds
  only where exposure is of the seals and never of a share value. Under
  `records/author-calls.md:619` an older sealed copy fails to open, so a
  stored copy of the old seal does not reach the share either. That is
  `KC47`'s and the seal's guarantee, not refresh.

### Shape D: no element; fold refresh and re-issue into E220's SPEC
- **Form:** E220's SPEC, not yet written, gains the two operations.
- **Costs:** it widens a minted element whose catalog row and mutant list are
  fixed (`docs/elements/catalog.md:669`). That needs a `revisit` of E220 in
  place of a mint. E220's own design put refresh outside it, K59 Q16:
  *"refresh | not this row's: `K61`, `K62`"*
  (`docs/arcs/parts/crypto-primitives-K59.md:291`). `K61`'s packet also keeps
  its join as its own element beside E220
  (`docs/arcs/parts/crypto-primitives-K61.md:305-311`). That is a design
  precedent only: `K61` is blocked on `records/author-calls.md:709` and
  unminted.
- **Forbids:** nothing B allows. It moves the same work into another
  element's scope.

**Does the tree settle it?** For the consumer that exists, yes:
`records/author-calls.md:604` and `:605` put every recombination in the
ceremony and take Q1's option (b). §2 shows that Shape A's gain in one stall
exists only on the masks, which `KC31` has not placed, and that it reaches no
lost share. Which shape a set of separate holders would need is not settled.
No row today names such holders as refreshing a split (`native-protocol/N8`'s
store, `crypto-primitives/K40`'s routes), so that half waits on those rows,
with research `KG5` owed.

## 5. The call

- **Chosen: Shape B**, re-split inside the ceremony plus re-issue at an index,
  minted as its own element over E220 (not D). The tree's one dealer is the
  owner's ceremony (`KC82`; `records/author-calls.md:605`). Its shares are
  sealed per compartment of one stall (`:617`). In that setting the new shares
  of A and B have the same distribution (§2). A's one gain in the stall, a
  refresh with no share unmasked, exists only on the masks, whose place is
  `KC31`'s, and even there it bounds nothing against an answer already taken
  (§2). Re-issue to a holder that lost its share is a Lagrange evaluation over
  k shares under any shape, so the ceremony is needed for it in any case. Run
  at an open, B adds no whole moment that the open does not already make
  (`:604`, `:605`). Run apart from an open (Q6), it is a ceremony of its own,
  whole only inside it, as `:599` and `:605` allow.
  It meets the no-root ruling (`:599`) on the path the tree took and named
  (R36). C gives no bound across epochs (§2 bit 2). Choosing B needs no
  attribution to HJKY, since its correctness is a fresh Shamir split, pinned
  at SHAMIR79:97-99 through FD-106, and re-issue is the same Lagrange
  interpolation at a nonzero point. Shape A is held for separate holders
  under Q2, and on the masks under Q15.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Shape for the tree's one dealer: re-split in the ceremony, or shares of zero | RESOLVED: Shape B | `records/author-calls.md:599`, `:604`, `:605`; §2's equal-distribution reading and its mask reading, measured by the audit's probe. Supporting only: `.planning/ROOT-AUDIT.md:228` (R36), `:107` (R40, recovery as a re-sharing ceremony) |
| 2 | Shape for separate holders (other devices as parties, `N8`'s holders, `K40`'s routes): shares of zero, its recovery, and its verifiability | DEFERRED(`native-protocol/N8`; `crypto-primitives/K40`) | research `KG5` (`docs/arcs/crypto-primitives-arc.md:1273`) is owed first and named in §6. It is a research row and not a roster row, so it owns no deferral. Shape B does not depend on it: its correctness is SHAMIR79:97-99. Every attribution in §2's prior art is from memory and unpinned. No row names separate holders refreshing a split. Its verifiable form meets `K61`'s VSS question at `records/author-calls.md:709`, unanswered and not answered here |
| 3 | Whether B9 keeps the bundle key across an open or rotates it | DEFERRED(`key-custody/KC31`) | `.planning/KEY-STALL-CONTENTS.md:79` rotates. A refresh keeps the secret only where custody does (§3 drift) |
| 4 | What a reseal does with an absent factor | DEFERRED(`key-custody/KC33`), the open call at `records/author-calls.md:582` | not answered here. This row supplies `reissue`, which any of `:582`'s options can call. The note there waits on `KC9`'s research, which `KG5` shares. Where `KC31` keeps the masks, a refresh re-masks each new share under each factor's answer (§2), the same absence |
| 5 | The recovery path after a lost device | DEFERRED(`key-custody/KC55`) | `reissue` is the arithmetic. Who may call it, with which factors, is the ceremony's (`KC82`, `KC83`) |
| 6 | When a refresh runs: at every open, on a schedule, or on an alarm | DEFERRED(`key-custody/KC82`) | a refresh is a recombination, so it is a ceremony with factors present (`records/author-calls.md:605`), and its period is a profile setting. A schedule apart from opens costs a factor round each period. `secure-datum-model.md:93` prices the multiplier as refresh rate over scrape rate |
| 7 | The coefficients as one-use material | DEFERRED(`crypto-primitives/K55`; `E215`) | `K55` is blocked on `records/author-calls.md:704`. Until its carrier lands, coefficients are an argument as in E220. Reuse across a refresh is the K59 leak (`docs/arcs/parts/crypto-primitives-K59.md:141-143`), and the gate holds it as a mutant |
| 8 | Old and new sets combined (requirement 8) | DEFERRED(`E214`), with a run-time check here | the brand refuses at load once GAP-29 lowers (`records/lenses/gaps.md:397`). Until then, and on the wire, `refresh` returns a new split index and `reissue` and the join compare it. Measured, the silent case is a wrong secret (§2 bit 1) |
| 9 | What the seal over a re-issued share binds, and how it reaches the device | DEFERRED(`crypto-primitives/K64`; `native-protocol/N8`) | `:617`'s per-share seal binds id, owner, version and place by its reading. The device's delivery is the wire's |
| 10 | A wrong share offered to `refresh` | DEFERRED(`crypto-primitives/K61`) | refresh joins first, so it inherits the robust join's verdict. A refresh over a wrong join re-shares a wrong secret, and the gate's round trip catches it only against a known secret |
| 11 | The gate's language and file kind | DEFERRED(`E208`) | native (`records/author-calls.md:546`), raw `.chiral` plus `.port` (`:698`) |
| 12 | The translation (requirement 1) | owed: a `translate` run, folded into K59's owed `docs/translations/shamir-gf256.md` if `KG5` pins nothing new | Shape B quotes only SHAMIR79 (FD-106). If Q2 ever takes Shape A, HJKY needs its own pin and translation first |
| 13 | Constant time | DEFERRED(`crypto-primitives/K54`) | re-issue's weights read only public indices. The field is E220's, and so is its form |
| 14 | Position (requirement 7) | not claimed | per ceremony, declared under `K33` where `KC82` runs it |
| 15 | A sharing of zero added to the masks with no factor present, for a refresh run apart from an open | DEFERRED(`key-custody/KC31`; `key-custody/KC82`) | it exists only if `KC31` keeps masks under `:617`'s seals (§2, the audit's probe). It makes no whole moment, where B run apart from an open makes one inside a ceremony (`:605`), and it bounds nothing against a factor answer already taken. When a refresh runs is `KC82`'s (Q6) |

No question here is the author's. Every RESOLVED row rests on a cited ruling
or on this run's measurement. Q4 is an open author call, `:582`, which this run
does not answer.

## 6. The mint packet

- **Elements:** one, `refresh` and `reissue` over E220 with their native gate.
  The two operations share the split-index rule and one mutant list (the old
  index kept, x = 0 re-issued), so they constrain each other and mint as one,
  on the ground the K59 and K61 designs used
  (`docs/arcs/parts/crypto-primitives-K59.md:276`,
  `docs/arcs/parts/crypto-primitives-K61.md:305-309`). Shape A is not in it.
- **Band:** `UNASSIGNED`. The arc holds no reserved block (bundle: *"reserved
  element block: **none**"*), so the mint takes the next free number
  tree-wide. E220 is the highest at `docs/elements/catalog.md:669`.
- **Catalog row:**
  `| E<NN> | **Shares refreshed and re-issued over E220: refresh consumes k shares of one split, rebuilds inside the ceremony, and splits the same secret under fresh coefficients and a new split index; reissue evaluates the split at one holder's nonzero index for a holder that missed a refresh, refusing x = 0 and undeclared indices.** Measured over GF(256): the secret kept at k = 2 and k = 3, an old share joined with a new one wrong on every row (a wrong secret, not a refusal), re-issue exact, one old and one new share uniform whatever the secret. Mutants: coefficients reused across the refresh, the old split index kept, reissue at x = 0, reissue at a wrong x, the old set still accepted after refresh | primitive | Shamir 1979 (SHAMIR79:97-99) through FD-106 | SPEC | E220 splits and joins and has no refresh or re-issue. Under records/author-calls.md:604-605 every recombination is in the ceremony, so a re-split at an open adds no whole moment, and re-issue to a lost holder joins k shares under any shape. Shares of zero for separate holders wait on native-protocol/N8 and K40, with research KG5 owed and unpinned; on the stall's masks they wait on KC31. Built by native-protocol/N7 beside E220 | SH |`
- **Ledger row:**
  `| E<NN> | shamir-refresh | design | refresh (join, fresh split, new split index, old set consumed) and reissue at a nonzero index over E220, inside KC82's ceremony; its native gate holds the round trip at k = 2 and 3, the stale-mix row, re-issue against the refreshed set, and five named mutants; shares of zero for separate holders wait on N8 and K40, research KG5 owed | E220, E214, E215, E208, K55, K61, KC82, N7 | SH |`
- **Size:** about 40 to 80 lines of module and 120 to 200 of judge and
  fixture. Basis: this run's probe holds the refresh, the stale mix, re-issue
  at a point and the cross-epoch check in 105 lines, of which about 20 are the
  field (`rf.prog`). `refresh` composes E220's `sh-join` and `sh-split`
  (`docs/examples/N07-shamir-gf256.md:257`), and `reissue` is the join's
  weights with 0 replaced by x_j. One `lib/` file or a section of E220's
  module (the SPEC chooses), one judge and one fixture.
- **Waits on:** E220's module, built by `N7`; E208's floor; the translation
  (Q12). `K55` (`:704`) and GAP-29 gate only the carrier and the brand, not the
  operations or the gate.
- **Owed outside this file**, none written here, since this run's write surface
  is this artifact alone:
  - `K62`'s cell drift (§3): B9 rotates the key, and the two presence
    assumptions;
  - `KC55` and `KC33` may cite `reissue` as the arithmetic of a re-issue to a
    missed device, and `:582`'s note may cite Q1 here;
  - `docs/definitions/secure-datum-model.md:93`'s *"proactive refresh"* is
    satisfied in the stall by Shape B at the cadence `KC82`'s profile sets,
    and the HJKY sense is only for separate holders.
- **Research owed:** `KG5`, unrun and not blocking this mint. It owes a pin
  for Herzberg, Jarecki, Krawczyk and Yung 1995 (shares of zero, share
  recovery, the mobile adversary and its period), its asynchronous and
  dynamic-committee successors, any post-quantum verifiable refresh, and how a
  holder that missed a refresh rejoins. `KC9` asks the same and can take the
  same `FD` row. Every attribution in §2's prior art is from memory and
  unpinned until then.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/key-custody-arc]],
  [[arcs/native-protocol-arc]], `docs/arcs/parts/crypto-primitives-K59.md`,
  `docs/arcs/parts/crypto-primitives-K61.md`,
  `docs/arcs/parts/key-custody-KC82.md`, [[banks/evidence-and-split]],
  [[records/findings]] FD-106.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
