---
node: decision-xkcp-source-reads
layer: decision
related: [decision-inspiration-policy, records/author-calls, records/findings, records/crypto-primitives, crypto-primitives-K73, crypto-primitives-K19, decision-state-map-range-guard]
status: draft
updated: 2026-10-15
---

# Decision: the reads of XKCP's reference implementation and Motorist source are Tier O breaches, and every fact the tree took from them is restated from documentation, the Keyak specification or a Tier O run

Derived 2026-10-15 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:743`. It is `draft` until the check run that
follows every dissolution has tried to revive an eliminated option, and the
author keeps a veto. Read at `e6d60657`. This run did not open `HXXKCP` or
`KEYAKMOTOR`: every fact attributed to them below is the citing line's own
statement.

## 0. The fork

`HXXKCP` is XKCP's `lib/low/KeccakP-1600/ref-64bits/KeccakP-1600-reference.c`
(`.planning/sources/HXXKCP.meta`), and `KEYAKMOTOR` is XKCP's
`lib/high/Keyak/Motorist.inc` (`records/findings.md:4387`). FD-76 pinned the
first (`records/findings.md:3085`), FD-139 read it (`:4525`), FD-132 pinned the
second (`:4387`), and FD-142 §6 found that none of the three rows cites a tier
or a ruling that admits the read (`:4588`). The question is whether those reads
stand under `docs/decisions/decision-inspiration-policy.md`.

| | option |
|---|---|
| (a) | the reads stand as conformance reading of a reference, Tier R's ground, and the policy names that |
| (b) | the reads are Tier O breaches, recorded as CP-55 recorded KeccakTools' (`records/crypto-primitives.md:508`); each citation moves to `XKCPSNPDOC`, `XKCPMOTORDOC`, `KEYAKV2` or a spec where one states the fact, and each fact none states is re-derived by a Tier O run or withdrawn |
| (c) | the reference implementation is Tier R and the optimized and mode code Tier O |
| (d) | the reads stand unrecorded and the citations stay |
| (e) | a pinned implementation file is readable where the fact taken is a published value, the way the policy reads a known-answer set (`:147`) |

The row listed (a) to (c). (d) and (e) are added here. Each is a complete
answer, so none is refused as an improper split.

## 1. The policy, read whole

**Status.** *"settled 2026-07-06, amended 2026-09-22 by addition"*
(`decision-inspiration-policy.md:3`). The 2026-09-22 addition is §Crypto,
written by a session's revisit (`c07edd93`, CP-05 at
`records/crypto-primitives.md:58`). No author quote appears anywhere in the
policy, and no ruled row of `records/author-calls.md` rules on a tier. The one
ruled row on this policy, `:116`, is on the blocked-egress premise at `:95` and
`:167`; its quoted words are the author's standing instruction on claims that
rest on "no network", and their subject is the VERIFY caveats. They reach no
tier.

**The tiers.** Tier R holds interface contracts and our own code, with musl
admitted as *"SPEC-adjacent"* on *"permissive license, mechanical content, no
identity stake"* (`:22-33`). Tier O is *"observe behavior, never read source"*,
*"run it, compare our output to its output ... but do **not** read its source"*
(`:35-38`). Tier P is the paper-led metatheory (`:50-70`), Tier F the
permissive mechanical substrate (`:83-90`).

**What the stated criteria decide (`:141-150`).** Six rows. Two carry a ⚑:
`:145` (the permutation and sponge at Tier R, *"derived from a settled design
rather than stated by a ruling"*) and `:150` (the donna limb shape at Tier F,
*"Provisional"*, on crypto carrying no identity stake). `:149` carries none. It
reads, whole:

> any third-party implementation source: XKCP, libsodium, BoringSSL, a reference C drop | **O** | the rule of thumb's right half survives here intact, *"a kernel from a repo is a structure we build ourselves"*, and running one to generate a differential corpus without reading it is Tier O entire. Independent of the fork

It names XKCP by name and a reference C drop by kind, and it states that the
byte-identity fork (`:130-139`) does not move it.

**What the stated criteria do not decide (`:152-162`).** Four objects wait on
the byte-identity fork: FIPS 202's named instantiations, the post-quantum
standards, the memory-hard derivation, the PAKE and the combiner. No
implementation source is among them.

**The FLAGs.** Three ⚑ in §Crypto: the byte-identity fork is unanswered
(`:130`), and the two rows above. CP-05 carries a second fork, whether crypto is
identity-bearing the way the checker is, against
`docs/goals/own-web.md:46`'s *"Every layer's crypto is chirality's own"*
(`records/crypto-primitives.md:58`, its element field). That fork is what
`:150`'s ⚑ waits on.

## 2. The principle test

| principle | predicate | (a) | (b) | (c) | (d) | (e) |
|---|---|---|---|---|---|---|
| P1, `PRINCIPLES.md:25-27` | anything that can happen outside the framework is ungoverned | governs, by a new name | governs, under the existing name | governs, by a new split | **fails**: a read under no stated tier is FD-142 §6's ungoverned path, left open | governs, by a new carve-out |
| P5, T1 row, `PRINCIPLES.md:172` | agreement among copies is evidence only when *"the writers must be independent, not just the copies"* | weakens it | keeps it | weakens it for the reference | weakens it | weakens it where the value read is also a gate's expectation |
| P2, P3, P4 | the type is the cost; ports; the safe path cheap | do not bear on a reading policy | | | | |

P5's row is read by analogy, and the limit is stated here. P5 governs truths
the language holds. E244's gate is P5-shaped: chirality's core and XKCP's are
two writers whose outputs must agree, and the expectation is XKCP's own, gate
row 1 runs KEYAKLAKEKAT, XKCP's SUPERCOP `selftest.c` (E244 SPEC `:129`). Tier
O's value is that our writer did not read theirs (`:47-48`, *"the single most
valuable move in the policy"*). The designers wrote the specification and the
code both, so spec and oracle were never independent; what a read costs is the
independence of our implementation choices from XKCP's, and §5's
implementation-only facts are exactly those choices. P5 does not remove (a) or
(c) alone, since a reading policy may trade that independence for a stated
gain. §5 measures the gain.

(d) is out on P1.

## 3. The standing constraints

- `decision-inspiration-policy.md:149`, settled text with no ⚑: XKCP and a
  reference C drop are Tier O. (a) reads XKCP's source under Tier R's ground,
  and (c) moves a reference C drop to Tier R. Each contradicts the row and each
  is a reopening of a settled note, which `.planning/protocol/reconcile.md`'s
  table of the author's answers reserves to the author.
- `decision-inspiration-policy.md:147` makes a known-answer test set readable
  on *"we consume behavior, not structure"*, and names its objects: *"an RFC's
  vectors, `FIPS202` Appendix A, a validation-program file"*. An implementation
  file holding constants is outside that list and inside `:149`'s. (e) extends
  `:147` past its stated objects, a third reopening.
- (c)'s ground inside the policy is musl, admitted on *"no identity stake"*
  (`:31-33`). Whether crypto carries an identity stake is CP-05's open fork and
  `:150`'s ⚑. (c) cannot stand without that fork answered.
- CP-55 (`records/crypto-primitives.md:508`, FIXED) applied `:149` to
  KeccakTools' implementation source as a breach, closed by deletion and
  re-derivation. That is the tree's precedent and (b) is its form.
- `.planning/protocol/reconcile.md` step 4 reads *"behaviour alone for tier O
  systems"*. `docs/decisions/decision-state-map-range-guard.md:29`, `:126`, a
  reconcile's note, cites XKCP's source structure as precedent, which is the
  same breach inside this stage's own output.

## 4. The inspiration test

The fork is about this tree's reading discipline, and the policy is the
tree's answer to it. The published object in question, XKCP, publishes its own
reading surface: XKCPSNPDOC:26 *"The following functions are not actually
implemented. Their documentation"* and XKCPMOTORDOC:19 *"The following type and
functions are not actually implemented. Their"* (FD-142, `records/findings.md:4590`),
and the reference itself defers to it, HXXKCP:19 as FD-142 quotes it,
*"Please refer to SnP-documentation.h for more details."* (`:4588`). The
designers' own arrangement places the contract in documentation and the
implementation behind it. No FD row pins a published clean-room practice, and
no verdict here rests on one: (a) and (c) fall on §3's text and §5's
measurement. A source on clean-room practice would bear on an amendment, which
is the author's (§7).

## 5. The measurement

`grep -rn "HXXKCP\|KEYAKMOTOR" docs records` at `e6d60657`, 2026-10-15: **92
lines in 11 files.** Each line was classed by hand from its own text, in its
strongest class, and each fact's restatement was found at the line cited.

| class | lines | where the fact is restated |
|---|---|---|
| a documentation pin, `KEYAKV2` or a spec states the same fact | **45** | below |
| an implementation-only fact: no documentation pin, `KEYAKV2` or spec states it | **27** | below |
| provenance: a pin list, a record of the read, an owed note | **20** | none needed |

**The 45, by fact.**

| fact | cited at | restated at |
|---|---|---|
| SnP's byte calls, offsets and lengths | HXXKCP:153-187, :355-375 | XKCPSNPDOC:83-170 |
| `AddByte`'s byte is `unsigned char` | HXXKCP:153 | XKCPSNPDOC:90, :94 |
| the permutation updates the caller's one state in place | HXXKCP:208, :223, :228 | XKCPSNPDOC:132-135, a `void` function on a state pointer |
| lane `x + 5y` | HXXKCP:42 | FIPS202:17, *"A[x, y, z] = S [w(5y + x) + z]"* |
| each representation has its own state and functions | HXXKCP | XKCPSNPDOC:26-41 |
| the Motorist reaches its state through SnP alone | KEYAKMOTOR:57-65, :113-122 | XKCPSNPDOC:23-24; XKCPMOTORDOC:39-40 |
| the frame offsets 192 to 195, Ra and Rs | KEYAKMOTOR:18-19, :22-25 | KEYAKV2:383, :664, :668 |
| ωC the last tag's ℓ; ωI 0 or Rs | KEYAKMOTOR:351, :464-472 | KEYAKV2:396, :416 |
| each Piston step's effect on the state | KEYAKMOTOR:158-160, :176, :378, :488, :630 | KEYAKV2:389-416 |
| ℓ ≤ Rs; ℓ 0 at a start without the tag flag | KEYAKMOTOR:621, :657-660 | KEYAKV2:409, :699-700 |
| start: SUV, knot on forget, then the tag | KEYAKMOTOR:688-703, :694-699 | KEYAKV2:677-680 |
| T(0) squeezed in both branches at no call of its own | KEYAKMOTOR:659, :664 | KEYAKV2:697-702, HandleTag's two `Engine.GetTag` calls |
| a wrong T(0) ends the session `failed` | KEYAKMOTOR:670-674 | KEYAKV2:248-250, :705-706; XKCPMOTORDOC:200-202 |
| the knot at Π = 1 is the forget test | KEYAKMOTOR:891-895 | KEYAKV2:687, at Π = 1 |

**The 27, by fact.** Seven facts, each about how XKCP's code is written.

| fact | lines | its use | a Tier O route |
|---|---|---|---|
| `AddBytes` and its siblings assert their bound under `#if DEBUG` alone and a release build writes past the state | `decision-state-map-range-guard.md:29`, `:76`, `:126`, `:182`; `K73.md:76`, `:202`, `:352`; FD-139 `records/findings.md:4512`, `:4519`; `K73.md:190` | option (c) of `:742`, eliminated; *"Precedent that does not transfer"* | run a release build of the reference on an out-of-range call; the caller's contract alone is XKCPSNPDOC:104-105's `@pre` |
| wrap absorbs then reads | E244 SPEC `:491`, `:582`; `K73.md:438` | *"an equal order"*, the core's order derived from KEYAKV2:389, :393 | a tracing SnP written from XKCPSNPDOC, linked under the Motorist |
| unwrap is `AddBytes` of O, and `OverwriteBytes` is called nowhere | E244 SPEC `:492`, `:585`; `K73.md:182`; FD-142 `:4585` | corroboration; the ground is `s ⊕ O = x`, E244 SPEC `:582-585` | the tracing SnP |
| Inject Start written at ωI = Rs alone, Inject End of 0 skipped | E244 SPEC `:494`, `:496`, `:506`, `:666` | the contrast E244 does not take | the tracing SnP |
| the tag compare is `memcmp` | `K19.md:262`, `:661`; FD-133 `records/findings.md:4395`, `:4401` | a remark; the constant-time compare is owed on its own (`K19.md:262`, DEFERRED to `K54`) | none; withdraw |
| the fast paths and lane entries at Π > 1 | `K73.md:77`; FD-142 `:4585` | description; Lake runs Π = 1 | none needed at Π = 1; withdraw |
| codebases spell the round constants in an unsigned 64-bit type | FD-76 `records/findings.md:3065` | a spelling survey for `surface-syntax/SY6` | the published spelling is KECCAKSUM:360 and KECCAKIMPL:1033 |

**No decision rests on any of the 27.** Each is prior art, a contrast, an
eliminated option or corroboration of a derivation the tree holds from
`KEYAKV2` or `XKCPSNPDOC`. So neither read was required for conformance, the
governing question's test for reading source (`decision-inspiration-policy.md:13-16`).

## 6. Eliminations

| option | removed by |
|---|---|
| (a) | §3: contradicts `:149`'s *"XKCP"*, a settled row with no ⚑. §5: its ground, conformance, is measured absent; every fact conformance needs is in `KEYAKV2`, `FIPS202` or `XKCPSNPDOC` |
| (c) | §3: contradicts `:149`'s *"a reference C drop"*, and its musl ground waits on CP-05's identity fork. §5: musl was admitted for documenting the ABI *"more legibly than the man pages in places"* (`:32`); XKCP's documentation states every interface fact the tree took from the reference |
| (d) | §2: P1. §3: CP-55's precedent |
| (e) | §3: extends `:147` past its named objects. §5: each published value taken is published in a documentation pin (KECCAKSUM:360) |

## 7. The surviving option, (b)

The reads of `HXXKCP` and `KEYAKMOTOR` are Tier O breaches under
`decision-inspiration-policy.md:149`. The policy's text stands unchanged. What
(b) owes, each a unit of its own:

1. **A CP row** in `records/crypto-primitives.md`, as CP-55: FD-76, FD-139,
   FD-132, FD-133, FD-142 and the designs and SPECs that cite the two pins read
   XKCP implementation source under Tier O, with §5's measurement.
2. **The 45 lines re-pointed** at the restatements in §5's first table, each
   owner's file by its own run (`revisit` or `doc-audit`), cited lines kept in
   place. `docs/elements/catalog.md:682` and `K73.md:211`'s mint-packet copy of
   it name XKCPSNPDOC and XKCPMOTORDOC.
3. **The 27 lines**: the four facts with a Tier O route are re-derived by one
   run that builds XKCP and observes it, a tracing SnP and a release-build
   overrun, without opening its source; the three without one are withdrawn.
   `decision-state-map-range-guard.md`'s option (c) restates XKCP's caller
   contract from XKCPSNPDOC:104-105, a revisit of that note, its verdict
   unmoved since the option was eliminated on other grounds.
4. **The `findings.md` rows** carry the correction as ⚑ inside their own lines,
   by a `research` or `revisit` run; their line numbers are cited and do not
   move.
5. **No new citation** points into `HXXKCP` or `KEYAKMOTOR`.

## 8. What it leaves open

- **Whether a design written after the read needs re-deriving by a run that
  never read the source.** CP-55 left the same question with the author
  (`records/crypto-primitives.md:508`, its element field). E244 §7's table and
  K73 decision 2 were written by runs that read `KEYAKMOTOR`, and their content
  is restated in `KEYAKV2` and `XKCPSNPDOC` (§5). This note does not answer it.
- **Whether the two pin files stay** in `.planning/sources/` as the record of
  what was read. Removing them breaks cited lines before (b)'s re-pointing
  lands; keeping them leaves a Tier O source readable in the tree.
- **The wider class.** A filter of `.planning/sources/*.meta` URLs for a code
  file extension and a crypto keyword (keccak, xkcp, sha3, keyak, chacha, poly,
  sodium, boring, hacl, jade, crypto, sponge, ascon), 2026-10-15, finds 24 pins
  beyond these two and the two documentation files. Among them are
  `SODIUMCHACHA20REF` (libsodium, named at `:149`); the XKCP files `KEYAKINIT`,
  `KEYAKH`, `KEYAKSUPENC`, `XKCPKRAVMODES`, `XKCPAVR8C` and `XKCPAVR8F`; Go's
  `HXGOSHA3`, `HXGOSHA3W` and `GOSUBTLEXOR`; `HXRUSTKECCAK`, `JADEKECCAKREF`
  and `LIBKECCAKH`; HACL*'s three `Spec.*.fst` files, executable
  specifications held in an implementation repository; and the Linux kernel's
  `EVMCRYPTO` and `KEBLAKE2SH`, GPL source under the license floor
  (`:99-100`). Test files that carry vectors (`KEYAKGEN`, `KEYAKUNIT`,
  `KEYAKLAKEKAT`, `SODIUMCHACHA20`, `JADEHASHCK`) sit between `:147` and `:149`.
  Tree-wide, 249 pins name a code file, most outside §Crypto. None is this
  call's subject, and the crypto ones owe the same sort.
- **An amendment toward (a) or (c)** is the author's to open. It would reopen
  `:149`, and (c) waits on CP-05's identity fork besides.
