---
element: E217
slug: mark-values-name-at-ruled
title: "**The mark: a value's name at the ruled length, typed by regime, and a size no accepted byte passes**"
design: arcs/parts/crypto-primitives-K5.md
status: blocked
updated: 2026-11-22
---

# E217 SPEC: **The mark: a value's name at the ruled length, typed by regime, and a size no accepted byte passes**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K5.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**This SPEC is blocked.** Two settled artifacts written after the design
moved the ground under it, and neither has reached the design yet.

- **R1, `shrednet/SN39`** (`docs/arcs/shrednet-arc.md:207`, `closed`; design
  audited PASS, `docs/arcs/parts/shrednet-SN39.md:361-363`). Its question 2
  (`shrednet-SN39.md:276`) takes the records `SeamMark` and `(DomMark i)` and
  the sums `SeamAlg` and `DomAlg` out of `E217`, which keeps the names, their
  constructions, the parses at 24 and 16 B, the write bound at `size` and the
  check over a name, a size and bytes. Shrednet builds the record as `(Mark l)`
  under `E341`'s index (`E385`, SPEC audited), and `shrednet/SN32` adds the
  seam name as its secure arm and the keyed regime as its own record
  (`shrednet-SN39.md:280-281`). `K6`'s owed `(DomMark i b)` follows the keyed
  record to `SN32` (`:281`). The revisit of `K5` this owes
  (`shrednet-SN39.md:317`, residue 1) has not run: the design names neither
  `SN39` nor shrednet (grep, 2026-11-22).
- **R2, `E244` step 3** (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:174-179`,
  audited). It builds `name` under `x-name` at 16 B, N `enc(x-name)` alone,
  its output indexed `(… i u)` under `E214`'s brand and the `DuplexUse` term
  (`docs/arcs/parts/crypto-primitives-K19.md:250-252`, `:261`). That resolves
  this design's question 4 (`crypto-primitives-K5.md:271`, DEFERRED to `K19`,
  `K30`) and gives the keyed name a second producer and a second type beside
  this design's `kname-of` and `(KName i)`. Once `enforcement/N54` keeps
  `E244`'s constructors in its module, `crypto/mark` cannot read that output's
  bytes to re-wrap them as a `(KName i)`.

The plan in §3 is drafted against the design as it stands. Each step names
the property outside this element it rests on and says what the revisit
would do to it. Steps 1 and 2 hold under both triggers. Steps 3 and 5 leave
`E217` under R1. Step 4 is re-cut under R2. The revisit is a `revisit` of
`docs/arcs/parts/crypto-primitives-K5.md` against `SN39` and `E244` step 3.
It resolves from those two settled artifacts and opens no author question.

Under the author's standing order no crypto-lane step is implemented before
the memopts track finishes. This plan is for a later implement wave, and every
wait below is a wait.

## 1. Deliverable

- **After this runs:** `lib/crypto/mark.chiral` (`crypto/mark`) holds
  `SeamName`, made only by `seam-name-of` (SHAKE256 over `enc(g-seam-name) || m`
  read to 24 B) or by a parse of exactly 24 B; `(KName i)`, 16 B under `x-name`,
  indexed by `E214`'s key term; the write bound, each accepted write's end
  refined `(>= 0) (<= size)`; and the check over a name, a size and the bytes
  received, answering `held` with a witness, `short`, `over` or `mismatch`.
  Under the design as it stands it also holds `SeamMark` and `(DomMark i)`
  over `SeamAlg` and `DomAlg`, `Chunk` and the mark-level check (R1 removes
  these). A native judge on `E208`'s floor runs the design's eight checks
  (`crypto-primitives-K5.md:299-321`) and the mutant each convicts.
- **Chosen shape:** Shape A, two name records and a mark record per regime
  (`crypto-primitives-K5.md:243-250`). The keyed name's construction is the
  12-round duplex under `x-name` (`:186-199`); `size` stays outside the digest
  and acceptance holds it (`:207-224`); no entry takes a length and each parse
  refuses every length but its own (`:234-239`).
- **Non-goals:**
  - `chunked n`'s digest, `K6`'s root (`:225-232`); a `chunked` mark has no
    producer here.
  - The commitment, `commit-of` and `Commit` (`crypto-primitives/K50`).
  - The name-to-value store and the mark's wire form (`:280`, `:281`): goal
    condition 3 holds no arc.
  - `K48`'s generators. This element states the entry they emit through; each
    generator's emitting through it is a condition on `K48` (`:215-218`).
  - The insecure `fnv1a-64` arm and the `CryptoForm` index (`E385`, `E341`),
    and the keyed record shrednet takes at `SN32`.
  - Constant time: a name is public within its regime (`:280`, question 13).

## 2. What the code forces

Read 2026-11-22 at `5d333f16`. Probes compiled and run by `bin/chirality run`
under its default 1024 MB containment, sources in this run's scratchpad.
**Measured, unpinned.**

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/crypto/mark.chiral` | a new module | absent; `lib/crypto/` holds `chacha`, `keccak-p`, `poly1305`, `prim`, `shamir`, `shamir-refresh` | agrees |
| the record's owner | `SeamMark`, `(DomMark i)`, `SeamAlg`, `DomAlg` in this module (`crypto-primitives-K5.md:147-151`, `:243`) | `shrednet-SN39.md:276`, `:280-281` move them to shrednet; `E385` builds `(Mark l)`, its check `mark-check` and the arms `mc-held` to `mc-mismatch` (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:18-34`), and leaves *"`mark-check`'s body calling `E217`'s check"* to `SN32` (`:494-495`) | **refuses**, R1 |
| the keyed name's producer | `kname-of` over the duplex under `x-name`, placement and nonce DEFERRED to `K19`, `K30` (`:271`) | `E244` step 3 builds `name` under `x-name`, N `enc(x-name)`, output `(… i u)` (`E244` SPEC `:174-179`; `K19.md:261`) | **refuses**, R2 |
| `E206`'s entry for the seam name | one-shot or streamed, DEFERRED to `records/author-calls.md:675` (`:273`) | `:675` ruled 2026-10-06: the sponge waits for its linear record, no one-shot interim ships. `E206` step 2's `digest` takes a fixed-length label and a message and returns the label's length, composed over `start`, `absorb`, `finish`, `squeeze`, `end` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:152-160`) | constrains: `seam-name-of` is `digest` at `g-seam-name`. A streamed name is the same entries over the linear state, which `E206` owns |
| `g-seam-name` and `x-name` | `01 01 C0`; `x-name` `0x84`, 128, no fields (`:186-199`) | `E207` SPEC prints `g-seam-name` `1 1 192` (`docs/elements/specs/E207-domain-separator-SPEC.md:56`) and holds `x-name` at 132, `132 1 128` (`:278`); `E212` SPEC's table holds 192 and 128 (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:127`, `:132`) | agrees. `E207`'s SPEC is under revisit today for `x-seal` and `d-commit`; `x-name` waits on nothing there (`:282`) |
| a record indexed by its own `KeyIx` parameter | lowers (P2, `crypto-primitives-K5.md:101`) | Q1: `(KName i)` built by a def generic in `i` and read at the concrete `kr` from `compile-main`: lowers and runs, exit 16. `E243` steps 1 and 2 give a def at a concrete type index on the released binary | agrees |
| a record field at a concrete data-term index | does not load (P4, `:103`) | Q2: `(data Holder () (holder (n (KName kr))))`: `load: data-group: unknown name kr`, as `E212` SPEC §2 row P6 records | agrees. Under Shape A no field here names a concrete brand: `(DomMark i)`'s field is `(KName i)` at its own parameter |
| the write bound | end `(refine I64 (>= 0) (<= n))`, bare-variable guards (P5 to P7, P10, P11; `:104-110`) | not rerun: Q4, P6's negative over the bound, sat in the containment queue past 120 s (*"0 MB claimable"*) and was dropped | agrees, on the design's measurement and the audit's rerun (`:117`) |
| `E214`'s census (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:256-305`) | `E214`'s check reads `(KName i)`, a type with one label, as carrying it (`:152-154`) | the census reads every `crypto/` extent; each holds exactly one def typed `(List KeyGuar)`, the empty one where no key enters; an extent declaring an indexed output holds exactly one send exit (indexed output to `Wire`) and one receive exit (`Wire` to indexed output); an unindexed result passes only beside an indexed output at the same key term (`:260-305`); `Wire` at `:161-162` | constrains: `crypto/mark` states its line from its first commit; the keyed parse is the receive exit over `Wire`; the keyed check's verdict passes as an opener beside `(KName i)` |
| the census's tree row | `keyix`, `keyguar`, `keccak-p`, `prim`, `domain` print `empty` or their arms; a new `crypto/` file is read unasked (`E214` SPEC `:286-292`) | a `crypto/mark` with no line is named and reddens C6 | constrains: whichever of this element's step 1 and `E214` step 5 lands second adds `crypto/mark` to C6's expected rows |
| blob-wide names | the design's names: `SeamName`, `seam-name`, `KName`, `kname`, `seam-name-of`, `kname-of`, `held`, `short`, `over`, `mismatch`, `whole`, `chunked` | the loader refuses a second definition of one name in a blob (`lib/evidence/blob-owner.chiral:24-26`). None of these is defined under `lib/` or `prog/` (grep, `5d333f16`); `E385` prefixes its arms `mc-` and its chunk arm `ch-whole` | constrains: one verdict sum `(Verdict W)` over the witness type, so the two regimes share `held`, `short`, `over`, `mismatch` without a second spelling |
| the gate's file names | one native judge (`:299`) | `E385` takes `tools/test/mark.sh` and `prog/gate-mark.chiral` (phase 174, E385 SPEC `:26-27`) | constrains: this gate is `tools/test/crypto-mark.sh` and `prog/gate-crypto-mark.chiral` |
| the compiler's closure | outside it | `chirality_blob_file "lib:prog" prog/compiler.prog` holds no `crypto/` module (count 0, `5d333f16`) | agrees: no generation chain (§3 note) |
| `crypto/`'s import rule | imports from `crypto/` and `prelude/` | `ur-allowed` admits `prelude/`, `crypto/`, `capability/secret` (`lib/evidence/user-refusal.chiral:45-49`) | agrees |

- **Constraints carried into §3:** `seam-name-of` over `E206`'s `digest`; a
  `(List KeyGuar)` line in `crypto/mark` from step 1; the keyed parse as the
  receive exit; one `(Verdict W)`; the gate's file names; C6's row for
  `crypto/mark`.
- **Refusals:** R1 and R2 above. Both are new information against the
  design and both go to one `revisit` of `docs/arcs/parts/crypto-primitives-K5.md`
  with this run as the trigger. This SPEC does not re-decide either.

## 3. Change plan (ordered, commit-sized)

> Every step touches `lib/` or `prog/` and owes the build rule in
> [[working-discipline]]. `crypto/mark` and the gate sit outside the
> compiler's closure (§2), so the compiler's blob is unchanged and no
> generation chain runs. The executor re-counts the closure before each commit
> (`chirality_blob_file "lib:prog" prog/compiler.prog`, zero `crypto/`
> modules); a non-zero count puts the step under the full recipe, `C4` the
> stop. A comment-only edit counts.

### Step 1: the seam name, its parse, the gate's phase
- **Target:** new `lib/crypto/mark.chiral`; new `prog/gate-crypto-mark.chiral`
  and `tools/test/crypto-mark.sh`; one phase line in `tools/test/run-tests.sh`.
- **Change:** `(module crypto/mark (cat A) (alt upper))`, importing
  `prelude/prelude`, `crypto/keccak-sponge`, `crypto/domain` and
  `crypto/keyguar`. `(data SeamName () (seam-name (sb Bytes)))`;
  `seam-name-of (-> Bytes SeamName)` as `E206`'s `digest` at `g-seam-name`,
  the label named inside the def; `seam-name-parse (-> Bytes (Maybe SeamName))`,
  `some` at exactly 24 B and `none` at every other length;
  `seam-name-bytes (-> SeamName Bytes)`; `seam-name-eq (-> SeamName SeamName Bool)`,
  a plain byte compare (question 13). `mark-guar (List KeyGuar)` holding `nil`,
  a comment citing [[arcs/parts/crypto-primitives-K36]] §6 check 6: no key
  enters yet. The judge and front end print rows 1 and 3a; the phase line names
  the phase by its next free number at implement time.
- **Gate rows:** 1 (`seam-name-of m` against `E206`'s unlabelled SHAKE256 over
  `01 01 C0 || m` read to 24 B, mutant M1 the label's length at 512); 3a (the
  seam parse refuses 16, 23, 25 B and accepts 24, mutant M3a a parse that reads
  any length).
- **Rests on:** `E206` steps 1 and 2 built, itself waiting on `E205`, `E245`,
  `E251`, `E207`, `E212`, `E242` (built), `enforcement/N53` (`E331`) and
  `enforcement/N54`, unminted (`docs/arcs/parts/crypto-primitives-K4.md:348`);
  `E207` built, for `g-seam-name`'s encoding; `E214` step 1 built, for
  `crypto/keyguar`; `E208`'s judge floor (implemented). If `E214` step 5 is
  built first, this commit adds `crypto/mark` to C6's expected rows, printing
  `empty`.
- **Under the revisit:** holds (`shrednet-SN39.md:276` keeps the name, its
  construction and its parse).
- **Size:** M, about 40 module lines, 80 judge lines, the front end and one
  phase line.

### Step 2: the write bound and the seam check
- **Target:** `lib/crypto/mark.chiral`; the judge.
- **Change:** `(data Verdict ((W (type 0))) (held (w W)) (short) (over) (mismatch))`.
  `(data SeamHeld () (seam-held (n SeamName) (b Bytes)))`, made only inside
  the check. `accept-put (=> (w n I64) Bytes (refine I64 (>= 0) (<= n)) Bytes Bytes)`,
  the one entry by which bytes join an accepted value, its end bound to a
  variable before its guard (P11). `seam-check (-> SeamName (refine I64 (>= 0)) (List Bytes) (Verdict SeamHeld))`:
  each part's end is guarded `e >= 0` and `not (size < e)` and written through
  `accept-put`; the guard's false branch is `over`; a list ending below `size`
  is `short`; at exactly `size` the digest is recomputed and compared, `held`
  or `mismatch`. Pure and total over the bytes handed in (placements table,
  `:254-259`).
- **Gate rows:** 5 (negative compile: an unguarded write past `size` fails to
  load, its guarded twin compiles; mutant M5 the end typed plain `I64`); 7
  (over `size + 1`, `size − 1`, one flipped byte and the exact value: `over`,
  `short`, `mismatch`, `held`; mutant M7 the exact-count test dropped, so
  `short` reads `held`).
- **Rests on:** step 1. The witness is forgeable until `enforcement/N54` keeps
  `seam-held` in its module and `E331` scopes names by import (question 15,
  `:282`); that is a stated limit, and the row tests only values made through
  the check.
- **Under the revisit:** holds; this is *"the check over a name, a size and
  bytes"* `shrednet-SN39.md:276` leaves here, and `SN32`'s `mark-check` calls
  it.
- **Size:** M, about 45 module lines, 70 judge lines and two negative fixtures.

### Step 3: `SeamMark`, `SeamAlg`, `Chunk`
- **Target:** `lib/crypto/mark.chiral`; the judge.
- **Change:** `(data SeamAlg () (shake256-seam))`; `(data Chunk () (whole) (chunked (n (refine I64 (>= 1)))))`;
  `(data SeamMark () (seam-mark (alg SeamAlg) (name SeamName) (size (refine I64 (>= 0))) (chunk Chunk)))`;
  `seam-mark-of (-> Bytes SeamMark)` at `whole`, with `size` the byte length;
  the four readers; `seam-mark-check (-> SeamMark (List Bytes) (Verdict SeamHeld))`,
  which reads `alg`, refuses a `chunked` mark as `mismatch` until `K6`, and
  calls step 2's `seam-check` on the name and `size`.
- **Gate rows:** 6 (negative compile: `chunked 0` and a mark built from an
  unchecked size fail to load, P8 and P9; mutant M6 `n` typed plain `I64`).
- **Rests on:** step 2; `K6` for a `chunked` producer.
- **Under the revisit:** leaves `E217` (R1). `(Mark l)` in `E385` holds the
  record, and `SN32` adds `chunked n`. Row 6 goes with it. This step is not
  built before the revisit returns.
- **Size:** S, about 30 module lines and two negative fixtures.

### Step 4: the keyed name and its exits
- **Target:** `lib/crypto/mark.chiral`; the judge.
- **Change, as the design stands:** imports `crypto/keyix` and `crypto/keyak`.
  `(data KName ((i KeyIx)) (kname (kb Bytes)))`; `kname-of (-> (0 i KeyIx) (Key i) Bytes (KName i))`
  under `x-name`, the label named inside the def; the send exit
  `kname-wire (-> (0 i KeyIx) (KName i) Wire)`; the receive exit
  `wire-kname (-> (0 i KeyIx) Wire (Maybe (KName i)))`, `some` at exactly 16 B
  and `none` at every other length, which is the keyed parse; `kname-eq`.
  `mark-guar` moves from `nil` to the arms the key term carries, `g-brand` and
  `g-path` by `i` and `g-label` by the one fixed label, the one-label reading
  the design states as Shape A's cost (`:152-154`).
- **Gate rows:** 3b (the receive exit refuses 15, 17, 24 B and accepts 16,
  mutant M3b any length); 4 (negative compile: a `(KName i)` where `SeamName`
  is required fails to load, its twin compiles, P3; mutant M4 one name record
  for both); 8 (under one key, one N and one value, `kname-of` differs from
  the first 16 B of `x-tag t128`'s output; mutant M8 `x-name` aliased to
  `x-tag t128`).
- **Rests on:** `E244` step 3 built (`name`, `tag`), itself on `E205`, `E251`,
  `E207` with its revisit, `E212` and `E214`; `E214` steps 1 to 6 built;
  `E207`'s `x-name` (`E207` SPEC `:278`); `E212`'s 128 for `x-name`;
  `crypto-primitives/K30` pricing the repeated key and N before this step
  gates (`:199`), with `K19` question 7's three conditions already stated
  (`K19.md:251`).
- **Under the revisit:** re-cut (R2). `E244`'s `name` already computes the
  keyed name and indexes it `(… i x-name)`; which element owns the
  computation and which type a keyed name is (`(KName i)` here, or `E244`'s
  output at `x-name`) is the revisit's. Row 8 may move into `E244`'s row 2.
  Not built before the revisit returns.
- **Size:** M, about 40 module lines, 60 judge lines, one negative fixture.

### Step 5: `(DomMark i)`, `DomAlg`, the keyed check
- **Target:** `lib/crypto/mark.chiral`; the judge.
- **Change:** `(data DomAlg () (duplex-name))`;
  `(data DomMark ((i KeyIx)) (dom-mark (alg DomAlg) (name (KName i)) (size (refine I64 (>= 0))) (chunk Chunk)))`;
  `dom-mark-of`; readers; `(data KHeld ((i KeyIx)) (k-held (n (KName i)) (b Bytes)))`;
  `kname-check (-> (0 i KeyIx) (Key i) (KName i) (refine I64 (>= 0)) (List Bytes) (Verdict (KHeld i)))`
  over step 2's `accept-put`, and `dom-mark-check` over it. The verdict is
  unindexed at its head and passes `E214`'s opener reading beside `(KName i)`
  at the same `i`.
- **Gate rows:** row 7's four cases over a keyed mark, the same mutant M7.
- **Rests on:** step 4; `E214` steps 5 and 6.
- **Under the revisit:** `(DomMark i)` and `DomAlg` leave `E217` (R1); the
  keyed record is shrednet's at `SN32`, and `K6`'s `(DomMark i b)` goes with
  it (`shrednet-SN39.md:281`). `kname-check` stays only if the revisit keeps
  the keyed name here (R2).
- **Size:** S, about 30 module lines and 30 judge lines.

## 4. Conformance gate

- **Baseline:** `5d333f16`. No `crypto/mark`, no `crypto-mark.sh` phase, no
  mark row in any gate. `tools/test/run-tests.sh` prints its phases and the
  unported ones by name.
- **Expected:** a new phase, `tools/test/crypto-mark.sh` judged by
  `prog/gate-crypto-mark.chiral` on `E208`'s floor (`records/author-calls.md:546`),
  green on rows 1, 3a, 5 and 7 after step 2, rows 6, 3b, 4 and 8 joining with
  steps 3 and 4; every earlier phase unchanged; `E214`'s C6, once built,
  printing `crypto/mark` with its line.
- **Named phase:** the next free number at implement time, titled
  `the mark (E217)`.
- **Mutant:** each row carries the design's mutant, run by the phase on a
  pinned red set: M1 `g-seam-name`'s length byte at 512 (`02 02 00`), red {1};
  M3a and M3b a parse of any length, red {3a} and {3b}; M4 one record for both
  names, red {4}; M5 the end a plain `I64`, red {5}; M6 `n` a plain `I64`, red
  {6}; M7 the exact count dropped, red {7}; M8 `x-name` aliased to
  `x-tag t128`, red {8}. Row 2 (the seam name is no prefix of `commit-of m`;
  mutant `g-commit`'s label in `seam-name-of`) waits on `crypto-primitives/K50`
  building `commit-of` and is declared unrun until then.
- **Done when:** the phase prints every row green on the clean tree, each
  mutant above reddens exactly its pinned set, and row 2 reports its wait by
  name until `commit-of` exists.

## 5. Residue and links

- **Prior art:** carried from the design. FIPS 202 §6.2 for SHAKE256
  (`.planning/sources/FIPS202.txt`; FD-13); SP 800-107 §5.1 for a truncated
  digest's collision resistance at half its length (`SP800107:497-498`, the
  pin FD-52 also reads); Keyak v2 for the duplex (`KEYAKV2`, FD-86); a keyed
  duplex call under one fixed nonce per key, FD-99 (`records/findings.md:3695`);
  the self-certifying name `SN39` leans on, FD-118 (`:4087`); E112's
  `block-id`, FNV-1a-64 (`lib/protocol/apc.chiral:126-130`), now lifted by
  `E385` with RFC 9923's vectors (FD-238). No query was run and no source is
  unpinned.
- **Deliberately unbuilt:** `chunked n`'s root (`crypto-primitives/K6`); the
  commitment and row 2 (`crypto-primitives/K50`); the generators that emit
  through `accept-put` (`crypto-primitives/K48`); the store and the wire form
  (no row; goal condition 3 unopened); which name a sealed value carries
  (`crypto-primitives/K22`); `alg`'s migration (`crypto-primitives/K28`);
  constant time, unneeded for a public name (`crypto-primitives/K54`
  otherwise); the witness's forgery until `enforcement/N54`.
- **Follow-on:**
  - a `revisit` of `docs/arcs/parts/crypto-primitives-K5.md` against
    `shrednet/SN39` (R1, `shrednet-SN39.md:317`) and `E244` step 3 (R2). The
    same revisit can close question 6 under `records/author-calls.md:675`
    (ruled) and record question 4 as resolved by `K19` questions 6 to 8;
  - `revisit`s of `crypto-primitives/K28` and `K42`, which `SN39` §6 residue
    2 and 4 already name;
  - `docs/decisions/decision-domain-commitment.md:211-212` leaves the
    in-domain commitment's index type, `(KName i)` beside `SeamName`, to `K50`
    question 9 and `K5`; R2 decides which type that is.
- **Drift found:** the design's frontmatter reads `status: draft` though its
  DESIGN audit passed (`d712765b`); its question 6 cites `:675` as
  `unreviewed`, ruled since 2026-10-06; its waits name PRB-113 and GAP-28,
  now `E242` (built) and `enforcement/N53` and `N54` as `K4.md:348` restates
  them; `shrednet-arc.md:134` still reads *"`SN16` builds the mark record
  `E217` defines"*, which `SN39` residue 7 names.
- **Related:** [[arcs/crypto-primitives-arc]] `K5`, `K6`, `K19` (`E244`),
  `K22`, `K23` (`E207`), `K27` (`E212`), `K28`, `K30`, `K36` (`E214`), `K48`,
  `K50`; [[arcs/shrednet-arc]] `SN1` (`E341`), `SN16` (`E385`), `SN32`,
  `SN39`; `E205`, `E206`, `E208`, `E242`, `E243`, `E331`.
