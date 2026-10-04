---
row: crypto-primitives/K65
arc: crypto-primitives
title: code trusted by its digest. **The problem**: a binary is trusted because its digest matches a pinned one, as `enforcement/N36` pins the R6 base binaries by hash (`docs/arcs/enforcement-arc.md:590`), and because N independent rebuilders derive the same digest, the reproducible-build consensus of `.planning/RUNG2-MICROVM-MAP.md:257-260`. Both rest on a digest a builder cannot collide: a builder who finds two binaries with one digest has a benign one rebuilt and agreed on and ships the other. Today the tree pins with sha256 as tooling, and no row holds which digest carries that trust, at what length or what a pin binds. Candidates: `K50`'s 64-byte commitment over the binary, at 256-bit collision resistance, which assumes the permutation; a tree mode over the binary (`K6`) so a part is checked alone; and the agreement itself signed under `K8` and `K9` by each rebuilder, so the consensus is a set of signatures over one commitment, which assumes rebuilders independent and their keys bound to them (`K42`). Requirement 6: a rebuilder is a key and never a user. Research owed: `KG8`
kind: law
origin: new
req: 2, 3; bound by 6
status: blocked
blocked-on: NEEDS-AUTHOR 4, code shared inside a domain under `records/author-calls.md:685` option (a)
updated: 2026-10-04
---

# crypto-primitives/K65: code trusted by its digest

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** wherever the tree trusts code by a digest instead of by bytes
  held side by side, that digest is one a builder cannot collide. A pin states
  what it binds, and an agreement among rebuilders is a checked verdict over
  named statements, each made by a key.
- **Serves:** requirements 2 and 3 of [[arcs/crypto-primitives-arc]], per the
  arc's assignment at `docs/arcs/crypto-primitives-arc.md:1282` (*"requirement
  2 gains `K63`, `K64` and `K65`; requirement 3 gains `K61` and `K65`"*).
  Requirement 2's third observable: no entry takes a capacity, a rate, a
  suffix or a round count. Requirement 3: *"a differential gate names two
  representations of one object and runs in the suite"*. Requirement 6 binds
  the row (`:1284-1286`): a rebuilder is a key's name and never a user.
- **Goal:** [[goals/own-web]], condition 4, *"Every layer's crypto is
  chirality's own, post-quantum"*.
- **Why it is a row:** the arc's coverage section first read reproducible-build
  consensus as *"determinism and not a primitive"*, and the ⚑ CP-33 at
  `docs/arcs/crypto-primitives-arc.md:292-293` corrected it: *"what they agree
  on is a digest a builder must be unable to collide, which is a primitive"*.

## 2. What the tree holds

Measured 2026-10-04 against the working tree.

- **Bank:** [[banks/evidence-and-split]], the DDC shard. The compare core is
  BUILT as E53 and the floor it would check, E62, is DESIGNED
  (`docs/banks/evidence-and-split.md:225-228`). The second, toolchain-disjoint
  leg was dropped on 2026-09-01, so the DDC half runs with one leg
  (`:229-232`, `:431-434`). [[banks/verification]] holds the self-host fixpoint
  as one instrument. No bank names a digest of code, and none needs building
  for this row: it asks for a carrier the evidence bank's shards consume.

**The tree's two agreement instruments compare bytes, not digests.**

| what exists | where | rung | reached by |
|---|---|---|---|
| the build rule's fixpoint: generations from one blob until two consecutive ones are byte-identical, `cmp C1 C2`, a non-empty guard before every `cmp` | `docs/definitions/working-discipline.md:22-45` | practice, every compiler change | the author's build; no gate |
| *"A fixpoint shows stability and says nothing about correctness"* | `docs/definitions/working-discipline.md:62-65` | doctrine | — |
| DDC's verdict as a value: `ddc-converged` carries the agreed `Bytes`, `ddc-diverged` names two legs, `ddc-bad-quorum` the reason | `lib/evidence/ddc.chiral:37-40` | BUILT (E53, `docs/elements/ledger.md:242`) | `lib/evidence/test-floor.chiral:31` imports it |
| byte equality, and `fixpoint=?` as the same compare named for its role | `lib/evidence/ddc.chiral:46-63` | BUILT | `ddc-fold` (`:97-111`) |
| the quorum gate before any byte is read: under two legs, or provenance not pairwise disjoint, is refused | `lib/evidence/ddc.chiral:88-94`, `:119-140` | BUILT | no assertion since E166's gate was deleted (`:20-22`, `:182`) |
| a leg's provenance: language, toolchain, author, epoch, all strings; the author axis *"assertable only"* | `lib/evidence/ddc.chiral:26-33` | BUILT | `ddc-leg0`, `ddc-leg1` (`:148-149`); `ddc-legc` (`:162`) has zero callers |

**Where a digest stands in for bytes today.**

| what exists | where | rung | reached by |
|---|---|---|---|
| the R6 base binary named by git revision: `E188_BASE_REV` defaults to `4caf5f0`, the binary taken by `git show "$BASE_REV:bin/chirality-bin"`, and `nobase` scored without it | `tools/test/apply-spine.sh:61-70`, `:121-128` | gated; a shallow clone fails (`docs/arcs/enforcement-arc.md:590`) | Phases 25, 27, 28 |
| the same shape twice more: `E185_BASE_REV` at `30b288b`, `E187_BASE_REV` at `21e1b28` | `tools/test/apply-word.sh:114`; `tools/test/defunc-blame.sh:152` | gated | the same phases |
| the repository's object format is `sha1` | `git rev-parse --show-object-format`, run 2026-10-04 | measured | every revision above is a SHA-1 object name |
| the ruling that a gate's verdict may not depend on git history; the pin and the named failure both hold | `records/author-calls.md:553` | ruled | `enforcement/N36`, `open`, `unminted` (`docs/arcs/enforcement-arc.md:590`) |
| which digest N36's pin uses is N36's design | `docs/arcs/crypto-primitives-arc.md:1317-1319` | arc text | — |
| 1,437 source pins, each `.meta` holding a sha256 that `xlat.sh` writes and re-checks | `.planning/sources/*.meta` (counted 2026-10-04); `tools/xlat/xlat.sh:97`, `:113` | built | `ledger-lint` check AL |
| those pins ruled tooling with no adversary: *"where a pin carries trust in code it is `K65`'s"* | `docs/arcs/crypto-primitives-arc.md:1301-1303` | arc text | — |

**The digest the stack has, and its neighbours.**

| what exists | where | rung | reached by |
|---|---|---|---|
| SHAKE256 over Keccak-p[1600, 24] as the one unkeyed instance, a use label absorbed first | `docs/elements/ledger.md:477` (E206) | design | — |
| the commitment is exactly SHAKE256 read to 64 bytes, suffix as published, use label inside the message | `records/author-calls.md:670`, `:673` | ruled | — |
| `g-commit`'s encoding, `0 2 2 0` | `docs/elements/specs/E207-domain-separator-SPEC.md:56` | specced (E207) | — |
| collision separated from the name: a 64-byte commitment once per published value in the signed publication record, witnessed on first sight; a name never checks where a commitment is required | `records/author-calls.md:638` | ruled | — |
| `K50`'s design: Shape A, `Commit` typed apart from every name, `commit-check` to a `Matched` witness, `first-sight` | `docs/arcs/parts/crypto-primitives-K50.md:215`, `:295-330` | designed, `status: blocked` | — |
| whether a value named only by a keyed 16-byte domain name also carries a commitment | `records/author-calls.md:685`; `docs/arcs/parts/crypto-primitives-K50.md:274` | `unreviewed` | blocks `K50` |
| the 24-byte seam name | `docs/elements/ledger.md:488` (E217) | design | — |
| `K42`: the binding is the key's own seam name, carried by an introduction, with the publication record and its log; a witness *"identified by a name and a public key"*, never a user | `docs/arcs/parts/crypto-primitives-K42.md:213`, `:79`, `:266-267` | designed, blocked on its NEEDS-AUTHOR 7 (`:9`, `:297`) | — |
| `K6`, the tree mode | `docs/arcs/parts/crypto-primitives-K6.md:8-9` | designed, blocked | — |
| `K8`, `K9`, the signature | the arc's roster | `open` | — |
| sign what travels, tag everything else | `records/author-calls.md:618` | ruled | — |
| a rung is a grade, and composition takes the weaker | `records/author-calls.md:616` | ruled | — |
| one permutation, one keyed mode | `records/author-calls.md:639` | ruled | — |
| the shipping binary, `bin/chirality-bin` | 1,261,944 bytes, `wc -c` 2026-10-04 | tracked | — |

**Prior art, pinned and not.**

- **Pinned in the tree, and bearing.** FD-52 (`records/findings.md:1234`) reads
  deployed content addresses for who the adversary is. The Go module checksum
  names the publisher explicitly, 32 B of SHA-256 over a sorted per-file digest
  list (`:1285`), and the checksum database's stated goal is that *"even the
  author of a module should not be able to change"* the bits of a version
  (GOSUMDB:68-69, at `:1301`). A Nix store path is 20 B, 80-bit collision
  resistance (`:1284`). *"Every detection mechanism here needs a party other
  than the publisher, standing over time, reading"* (`:1306`). Hardened SHA-1
  in Git detects one attack family and gives no bound (`:1303`), and that is
  the hash naming the R6 bases today. FD-27 (`:388`) pins in-toto's rule that
  subject artifacts *"are matched purely by digest"* (INTOTOSTMT:54, at
  `:396`). FD-72 surface 9 (`:2760`) pins the witnessed log, k of n witnesses,
  and a split view caught by comparison.
- **Read and not bearing.** FD-103 (`records/findings.md:3779`) asks whether a
  test program is a distinct file kind. It bears on `E208`'s judge entry and
  says nothing about digests or rebuilds.
- **From memory and unpinned, owed to `KG8`**
  (`docs/arcs/crypto-primitives-arc.md:1276`, UNRUN). Debian's `.buildinfo`
  records the source, the build dependencies and the output checksums of one
  build. The Reproducible Builds project's rebuilders publish their own results
  beside the archive's. Bitcoin Core's Guix attestations are one signed
  checksum file per builder, collected in one repository, so the consensus is a
  set of signatures over the same digests. SLSA provenance and in-toto
  statements carry a subject digest and the materials it was built from, and
  Sigstore's Rekor logs such statements. As remembered, every one of these uses
  SHA-256. None is pinned here.
- **Agent tier, supporting only.** `.planning/RUNG2-MICROVM-MAP.md:257-260`
  states the consensus and *"chirality gets this free from determinism"*.
  Determinism makes agreement possible. It does not say what a remote party's
  report of agreement is.

## 3. The delta

Subtract §2 and three things remain.

1. **Byte equality has no collision, so the tree's instruments need nothing
   from this row where they run.** `ddc-fold` and `cmp` compare bytes held side
   by side. A digest enters only where both sets of bytes are not present: a pin
   in the tree standing for a binary not held (N36), and a rebuilder elsewhere
   reporting agreement instead of shipping its binary. Today the first is a
   SHA-1 object name and the second has no carrier.
2. **The digest is settled.** `K50`'s `Commit` is SHAKE256 read to 64 bytes
   (`:670`, `:673`). Its adversary is a publisher who builds a collision before
   publishing (`:638`), and a builder is that publisher for a binary. No second
   digest is owed: sha256 would be a second machine against `:639`, and
   `:1301-1303` keeps the `.meta` pins tooling.
3. **What is missing is what a pin binds and what an agreement is.** No record
   says *"source S, built by toolchain T, gives binary B"*. No verdict takes
   such records from several rebuilders and returns converged, diverged or
   refused. No rule says which independence the refusal counts. DDC's
   provenance axes (`lib/evidence/ddc.chiral:26-33`) are the axes a
   trusting-trust attack lives on, while a lying builder is defeated by
   distinct keys, and DDC's `author` axis is a user string (`:31-33`, `"shred"`
   at `:148`), which requirement 6 bars from a crypto module.

The tree mode (`K6`) is not in the delta. Checking part of a binary alone is
what any value fetched in parcels needs, and nothing about code changes it. The
signature over a statement that travels is `K8` and `K9`'s, and the log a
statement enters is `K42`'s, with `K50`'s first-sight rule.

**Verdict:** a real delta, and a small one: a statement over three commitments,
and a consensus verdict over statements with two graded refusals. No new
mathematics.

## 4. The shapes

The tree settles the digest (§3 item 2). The forms differ in what a pin binds
and how agreement is recorded.

### Shape A: the bare commitment
- **Form:** a pin that carries trust in code is a `Commit` over the binary. A
  consensus is a list of `(rebuilder, Commit)` pairs and converges when every
  `Commit` is equal, `ddc-fold` over `Commit` in place of `Bytes`.
- **Costs:** the least. No new record, 64 B a pin.
- **Forbids:** a pin by a name or by a foreign hash. It does not forbid
  agreement with no source named: N parties holding one binary say nothing
  about what it was built from, so the consensus attests possession and not
  reproduction. That is enough for N36's single pin and not for the rebuild
  consensus.

### Shape B: the build statement
- **Form:** a record of three commitments, the source (the resolved blob,
  `docs/definitions/working-discipline.md:26`), the toolchain (the compiler
  binary that ran) and the output, beside the rebuilder's key name, a seam name
  under `K42`'s Shape A. A consensus verdict takes statements and returns one of
  four: converged, carrying the output `Commit`; diverged, naming two keys; not
  comparable, where source or toolchain differ; or refused, under k distinct
  keys. A second grade reads DDC's `prov-disjoint?` for the trusting-trust
  claim, and the verdict carries both grades, composed at the weaker under
  `:616`. The fixpoint is a law of this shape: a converged self-build has its
  toolchain equal to its output. N36's single pin is a statement whose source
  and toolchain its consumer may leave unread.
- **Costs:** 192 B of commitments and a 24 B key name per statement; a fold
  beside `ddc-fold`; a dependency on `K50`'s `Commit` and E217's seam name.
- **Forbids:** agreement on an output without its source and toolchain named; a
  quorum counted by entries rather than distinct keys; a user string as a
  rebuilder.

### Shape C: the logged statement (binary transparency)
- **Form:** Shape B, with each statement entered into `K42`'s witnessed log
  under `K50`'s first-sight rule, so a builder cannot show one binary to one
  reader and another to a second for the same source.
- **Costs:** the log, its witnesses and their cosignatures, which wait on
  `K42`'s NEEDS-AUTHOR 7 and on `K8` and `K9`; and FD-52's standing cost of a
  party reading over time (`records/findings.md:1306`).
- **Forbids:** a split view, detected after the fact.

### Shape D: the tree-hashed binary
- **Form:** the binary committed under `K6`'s tree mode, so a part verifies
  alone.
- **Costs:** `K6` is blocked (`docs/arcs/parts/crypto-primitives-K6.md:8-9`);
  a root in place of a flat commitment.
- **Forbids:** nothing Shape B does not, except a whole-binary fetch before any
  check, which is a property of every chunked value and not of code.

## 5. The call

- **Chosen: Shape B.** It is the least that meets the row. Shape A attests
  possession, and the row's adversary is a builder whose benign binary is
  *rebuilt* and agreed on, which only a statement naming the source makes
  checkable. Shape C is Shape B entered into a log the arc already rosters, so
  it is a consumer of `K42` and `K50` and not this row's mechanism. Shape D is
  `K6`'s, for every chunked value.
- **Without `KG8`.** The shape is chosen on rulings alone: the digest by `:638`,
  `:670` and `:673`, the signature boundary by `:618`, the rebuilder as a key by
  requirement 6. What `KG8` can change is the attribution of §2's unpinned
  practice, and what the toolchain commitment covers, for instance whether a
  published statement also binds a build path or an environment. That is the
  content of one field, held by one commitment either way, so the shape does
  not wait on it. `KG8` is owed before the design audit can read the prior art
  as pinned (§6).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which digest carries trust in code, at what length | RESOLVED | `K50`'s `Commit`, SHAKE256 to 64 bytes: `records/author-calls.md:638`, `:670`, `:673`; one machine, `:639`. A binary is a published value, so its commitment rides `g-commit` (`docs/elements/specs/E207-domain-separator-SPEC.md:56`) like any other |
| 2 | Which independence a quorum counts | RESOLVED | both, as two grades. Distinct keys defeat a lying builder; disjoint provenance defeats a common-mode compiler, which `lib/evidence/ddc.chiral:119-128` already states (*"two runs of the SAME compiler agree with each other by construction"*). A verdict's grade names its rung and composes at the weaker, `records/author-calls.md:616`. The provenance grade reads `prov-disjoint?` (`:88`) and adds no second disjointness routine (`:110-112`) |
| 3 | The threshold k | RESOLVED | a profile's minimum, by requirement 9 (`docs/arcs/crypto-primitives-arc.md:1159-1160`), which is itself the session's writing for the author's veto. The verdict takes k from the profile and states it in its result |
| 4 | **Whether a binary shared only inside a domain, and trusted by its digest, carries a 64-byte commitment even if `records/author-calls.md:685` rules (a)** | NEEDS-AUTHOR | below |
| 5 | Whether N36's pin carries trust in code or is tooling | DEFERRED(`enforcement/N36`) | `docs/arcs/crypto-primitives-arc.md:1317-1319` makes the choice N36's design; this row supplies the carrier if it does |
| 6 | The signature on a statement that travels | DEFERRED(`crypto-primitives/K8`, `K9`) | `records/author-calls.md:618`: what travels is signed. Until then a statement is checked where its bytes are held, as DDC's legs are |
| 7 | The log a statement enters, and the split view | DEFERRED(`crypto-primitives/K42`) | the publication record and witnessed log are `K42`'s (`docs/arcs/parts/crypto-primitives-K42.md:213`); first-sight is `K50`'s |
| 8 | Checking part of a binary alone | DEFERRED(`crypto-primitives/K6`) | the tree mode for every chunked value |
| 9 | A statement's own encoding when it is hashed or signed | DEFERRED(E207) | the domain separator's extension point, specced |
| 10 | Where the verdict lives against E219's census | RESOLVED | the statement in `lib/crypto/`, importing nothing above custody (E219, `docs/elements/catalog.md:668`); the verdict in `lib/evidence/` beside `ddc-fold`, which may import a crypto type. `Prov`'s `author` axis never enters `lib/crypto/` |

### NEEDS-AUTHOR 4, verbatim

**Whether a binary shared only inside a domain, and trusted by its digest,
carries a 64-byte commitment even if `records/author-calls.md:685` rules (a).**
In plain words: `:685` asks whether a value named only by a keyed 16-byte name
inside a domain also carries the 64-byte commitment. Under (a) it does not, so
any member holding the domain key can build two contents under one name at
about 2^64 work. For code that is exactly this row's adversary: a member builds
a benign binary and a second one under one name, has the first rebuilt and
agreed on, and ships the second. **Options.** (i) code is the exception: a
binary trusted by its digest carries a commitment wherever it is shared,
whatever `:685` rules for other values; (ii) code follows `:685`, and under (a)
in-domain code is trusted at the keyed name's 2^64 against an insider. **The
session leans (i)**, since the row's title is a digest a builder cannot
collide, and the lean rests, like `:685`'s, on whether members of one domain
are publishers to each other. Under (b) at `:685` this question lapses. `:685`
stays unanswered here. The question earns a row in [[records/author-calls]],
opened from this design; this run's write surface is the artifact alone, so the
row is the dispatching session's to write.

## 6. The mint packet

- **Elements:** one. The statement and the verdict constrain each other: the
  verdict reads the statement's three commitments and key name, and the
  fixpoint law is stated over both.
- **Band:** `UNASSIGNED`. The arc reserves none
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Waits on:** `crypto-primitives/K50`'s mint for `Commit` (designed, blocked
  on `:685`), and on NEEDS-AUTHOR 4 here.
- **Catalog row:**
  `| E<NN> | **Code trusted by its digest: a build statement over three commitments, and a consensus verdict over statements graded by distinct keys and by disjoint provenance.** A statement holds the Commit of the source blob, of the toolchain binary and of the output, and the rebuilder's seam name, never a user. The verdict takes statements and a profile's k and returns converged with the output Commit, diverged naming two keys, not comparable where source or toolchain differ, or refused under k distinct keys; its provenance grade reads ddc's prov-disjoint?, and the two compose at the weaker. A converged self-build has toolchain equal to output. Where every leg's bytes are held, the verdict over Commit agrees with ddc-fold over Bytes. | law | in-toto statement, SLSA provenance, Debian buildinfo, reproducible-build attestations (KG8 owed); FD-27, FD-52 | external, unpinned except through FD-27 and FD-52 | a digest enters only where bytes are not held side by side, and K50's commitment is the digest a builder cannot collide (records/author-calls.md:638, :670, :673); agreement with no source named attests possession, not reproduction | SH |`
- **Ledger row:**
  `| E<NN> | code-pin | design | code trusted by its digest: BuildStmt over source, toolchain and output Commit and a rebuilder seam name, stmt-consensus with key and provenance grades, the fixpoint law, the differential against ddc-fold | E206, E207, E217, E53, E208 | SH |`
- **The gate,** one native judge on `E208`'s floor, each check naming its
  mutant:
  1. Equal statements from k distinct keys converge and carry the output
     `Commit`. Mutant: the first statement's output returned without a compare.
  2. One output differs: diverged, naming the two keys. Mutant: the last key
     reported in place of the first divergence.
  3. Source or toolchain differs: not comparable, never diverged and never
     converged. Mutant: outputs alone compared, which converges two builds of
     different sources.
  4. k statements from k − 1 keys, one key twice: refused. Mutant: entries
     counted in place of distinct keys.
  5. Distinct keys over one provenance: the key grade passes, the provenance
     grade refuses, and the composed grade is the weaker. Mutant: the stronger
     grade taken.
  6. The fixpoint law: a self-build statement whose toolchain equals its output
     is a fixpoint, and the `C1` of
     `docs/definitions/working-discipline.md:36-41`, emitted by the old
     generator, is not. Mutant: `C1 == C2` read as the fixpoint whatever built
     `C1`.
  7. Differential, requirement 3: on every fixture whose legs' bytes are held,
     the verdict over `Commit` agrees with `ddc-fold` over `Bytes`. Mutant: a
     `Commit` compare over its first 24 bytes, which a fixture differing only
     in its commitment's last byte convicts.
  8. Negative compile, requirements 2 and 6: a seam name or 32 raw bytes handed
     where a `Commit` is required, and an entry taking a length, fail to load;
     a rebuilder field typed `Str` has no spelling. Mutant: one type for name
     and commitment.
- **Size:** two new files and a judge. `lib/crypto/build-stmt.chiral`, about
  60 lines; the verdict in `lib/evidence/`, about 120 lines; a judge `.prog`
  with fixtures, about 180 lines. Basis: `lib/evidence/ddc.chiral` is 213 lines
  with its comments and its fold is 15 (`:97-111`); `K50`'s gate holds eight
  checks of this kind (`docs/arcs/parts/crypto-primitives-K50.md:309-330`).
  `unmeasured` until built.
- **Research owed:** `KG8` (`docs/arcs/crypto-primitives-arc.md:1276`), UNRUN.
  It pins §2's unpinned practice, states what each published statement's
  materials cover, and reports what a builder able to collide the digest
  defeats in each. The design audit reads this design's prior art as owed until
  it lands.
- **Related:** [[arcs/parts/crypto-primitives-K50]],
  [[arcs/parts/crypto-primitives-K42]], [[arcs/parts/crypto-primitives-K6]],
  [[banks/evidence-and-split]], `enforcement/N36`,
  [[definitions/working-discipline]].

Every `E#` named here is already minted. `K50`, `K42`, `K6`, `K8` and `K9` are
named as roster rows, since none holds a number.
