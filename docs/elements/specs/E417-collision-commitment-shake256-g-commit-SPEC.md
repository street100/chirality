---
element: E417
slug: collision-commitment-shake256-g-commit
title: "**The collision commitment: SHAKE256 of the g-commit label and a published value, read to 64 bytes, typed apart from every name and by …"
design: arcs/parts/crypto-primitives-K50.md
status: draft
updated: 2026-11-23
---

# E417 SPEC: **The collision commitment: SHAKE256 of the g-commit label and a published value, read to 64 bytes, typed apart from every name and by …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K50.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/crypto/commit.chiral` holds `Commit` at the seam
  and `(DomCommit i)` inside a domain, each a 64-byte carrier made only by
  entries that name `g-commit` inside the module or by one parse of exactly
  64 bytes; `commit-check` and `dom-commit-check` recompute over a streamed
  value and compare all 64 bytes to a `Matched` or `(DomMatched i)` witness;
  `first-sight` and `dom-first-sight` decide one witness-log record by one
  verdict body; and phase `the collision commitment (E417)` gates all of it
  with a native judge.
- **Chosen shape:** Shape A on S1, the computation streamed through
  `E206`'s Shape L entries (`docs/arcs/parts/crypto-primitives-K50.md:202-203`,
  with its ⚑ marks), with the in-domain twin of
  `docs/arcs/parts/crypto-primitives-K50.md:502-515`, the full-width compare
  of `docs/arcs/parts/crypto-primitives-K50.md:528-545`, and the first-sight
  rule with its commitment direction scoped to one `alg` and one `chunk`
  (`docs/arcs/parts/crypto-primitives-K50.md:733-741`). The design's catalog
  row at `docs/arcs/parts/crypto-primitives-K50.md:302` is the minted row at
  `docs/elements/catalog.md:848`, and this SPEC proposes no change to it.
- **The claim,** in the three kinds `records/author-calls.md:825` (a) rules,
  as the catalog row and `docs/arcs/parts/crypto-primitives-K50.md:422-431`
  state it:
  - **A fact.** Two values with one commitment exist: the input is unbounded
    and the output 64 bytes.
  - **A bound under one named assumption.** Finding two values with one
    commitment costs about 2^256 tries if Keccak-p[1600, 24] behaves as a
    random permutation (FIPS202:32 through `records/findings.md:7002`,
    FD-253; `docs/elements/specs/E206-keccak-sponge-SPEC.md:1093-1099`).
  - **By construction, within one log and at one reader.** A witness log
    that holds a name's first record refuses a second commitment under that
    name, and refuses a second name under a held commitment at the same
    `alg` and `chunk`; `commit-check` refuses a value whose recompute
    differs. A log that never saw the first record detects nothing.
  - **A stated limit.** A partial taker checks the name alone
    (`records/author-calls.md:638`) and keeps the 24-byte name's figure of
    about 2^96 against its publisher under the same assumption
    (`docs/arcs/parts/crypto-primitives-K50.md:741`).
- **Non-goals:** the publication record, the log's storage, cosignatures, k
  of n and where a refusal goes (`crypto-primitives/K42`); the signature over
  the record (`K8`, `K9`); `CommitAlg` (`K28`, `status: blocked`); the
  grade carrier that would refuse an in-domain commitment's bytes re-parsed
  at the seam (`K68`); the emitted code of the in-domain compare (`K54`); the
  compare-on-insert law over a store of content (`shrednet/SN17`) and the
  census over closed sets (`docs/arcs/parts/crypto-primitives-K50.md:715-727`).
  Residue lives in §5.

## 2. What the code forces

Measured at `8378b2af` with seven probes, each a root in this run's scratch
folder run by `CHIRALITY_CONTAIN_MB=512 timeout 60 bin/chirality run`.

| probe | form | result |
|---|---|---|
| probe 1 | `Commit`, `commit-parse` to `Maybe`, `commit-bytes`, a compare reading both lengths' worth of 64 bytes by one fold, and a first-sight body generic in a name type and a scope type with both equalities passed in; five verdict cases and the parse at 63, 64 and 65 B, one bit each | exits 255, all eight bits |
| probe 2 | probe 1 with the fold stopping at byte 24 | exits 251: the name re-paired with a commitment differing only at byte 63 reads unrefused |
| probe 3 | probe 1 with the scope compare answering true | exits 239: a held commitment under a second name at another scope reads refused |
| probe 4 | probe 1 with the parse's length check dropped | exits 95: the 63 and 65 B rows fail |
| probe 5 | probe 1 with the fold stopping at byte 63 | exits 251 |
| probe 6 | `(DomCommit i)` over a fixture `Ix`, its parse generic in `i` taking a keyed name at the concrete use `xa`, called at `kr` and read at a strict site generic in `i` | exits 64 |
| probe 7 | `bget` at index 70 of a 1-byte string | exits 3: the read past the end returns a byte and traps nothing |

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/crypto/commit.chiral` | a new module (`docs/arcs/parts/crypto-primitives-K50.md:645`) | absent; `crypto/commit`, `Commit`, `commit-of`, `CommitSt`, `DomCommit`, `commit-sight`, `dom-commit-wire` occur nowhere under `lib/` or `prog/` | agrees |
| the compiler's closure | none named | `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` prints 0, the count `docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:121` reads | agrees: no generation chain; each step re-runs the count |
| `E206`'s product surface | `initialize`, `absorb`, `pad-tail`, `squeeze`, `end` and `digest` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:346`) | unbuilt; `digest` lands at `E206` step 2 and the streamed entries at step 3, built in the order 0, 1, 3, 2 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:1025-1026`), steps 3 and 2 after `records/author-calls.md:831` rules (`docs/elements/specs/E206-keccak-sponge-SPEC.md:1054`) | constrains: the hashing steps wait on `E206` step 2 (§3) |
| `E206`'s product state | a streamed commitment over one state (`docs/arcs/parts/crypto-primitives-K50.md:439-440`) | a caller holding a bare `ShakeAbs` from `initialize g-seam-name` could end it into a `Commit` if `commit-end` took one | constrains: `CommitSt`, one quantity-1 field of `ShakeAbs` in `E242`'s form, constructor kept, made only by `commit-start` |
| the label and length | `g-commit`, tag 0, 512 bits | `DigestUse`'s first arm (`docs/elements/specs/E207-domain-separator-SPEC.md:96`), encoded `0 2 2 0` (`docs/elements/specs/E207-domain-separator-SPEC.md:56`), tag 0 among 0, 1, 5 and 6 (`docs/elements/specs/E207-domain-separator-SPEC.md:108`), `digest-bits` 512 (`docs/elements/specs/E207-domain-separator-SPEC.md:102-103`); `E212`'s table reads `g-commit` at 512 on `records/author-calls.md:638` (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:126`). Both SPECs `audited` | agrees: no arm is owed (`docs/arcs/parts/crypto-primitives-K50.md:821-830`) |
| the seam name | `E217`'s `SeamName` and `seam-name-eq` (`docs/arcs/parts/crypto-primitives-K50.md:516-522`) | `E217` step 1 lands both with no hash (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:155-159`), resting on `E214` step 1 for `crypto/keyguar`, which rests on `N54` and `N53` because the same commit lands `crypto/keyix` (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:175-178`, `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:174-175`) | constrains: step 2 (§3) needs none of the three itself and lands after `E217` step 1 |
| the mark's `alg` and `chunk` | `first-sight` reads `E385`'s `(Mark l)` fields (`docs/arcs/parts/crypto-primitives-K50.md:748-752`) | `MarkAlg` and `Chunking` are one-arm sums at `insecure` (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:193-194`); `E385` exports no reader or equality of either, and its head comment reserves every case over those arms to its own module, which `shrednet/SN32` replaces (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:182-183`) | constrains, twice. The scope equality is an export the mark module owes (§5). With one arm each, no seam fixture spells another `alg` or `chunk`, so the fifth case of check 7 (`docs/arcs/parts/crypto-primitives-K50.md:615`) runs over the verdict body at a fixture scope of two values (probe 1, probe 3) and at the seam once `SN32` lands a second arm |
| the verdict body | one body over two equalities (`docs/arcs/parts/crypto-primitives-K50.md:521-522`) | prelude passes comparators to generic defs (`lib/prelude/set.chiral:17`, `lib/prelude/alist.chiral:15-16`); probe 1 lowers a body generic in the name and the scope | constrains: `commit-sight` generic in both, the scope fixed per regime inside the module so no caller supplies the equality that decides a refusal |
| the refused verdict | "`refused`, carrying both records" (`docs/arcs/parts/crypto-primitives-K50.md:236`) | the signed publication record is `K42`'s type (`docs/arcs/parts/crypto-primitives-K42.md:245-250`, `status: blocked`) | constrains: the verdict carries the two `SightEntry` values, name, scope and commitment; `K42` keeps each beside its signed record |
| the lookup by commitment | the log answers by name and by commitment (`docs/arcs/parts/crypto-primitives-K42.md:259-260`) | a commitment held under one name per `alg` and `chunk` may sit under several names across them (`docs/arcs/parts/crypto-primitives-K50.md:739`) | constrains: the body takes the entry held under the name as `Maybe` and the entries held under the commitment as a `List` over every scope, and does the scope compare itself |
| the compare | full width, every byte read, no branch on a byte (`docs/arcs/parts/crypto-primitives-K50.md:528-545`) | `te-fold` folds XORs by `bor` and tests once (`lib/crypto/poly1305.chiral:233-239`); `E244`'s compare reads two lengths first, being public (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:756-760`); `bget` past the end returns a byte (probe 7) | constrains: `commit-fold` reads 64 bytes only after both lengths equal 64. Before `N54` keeps `commit`, an importer builds one at any width (`docs/arcs/parts/crypto-primitives-K50.md:856-858`), and the length test keeps the fold inside both strings |
| `commit-check`'s input | "recomputes over a value" (`docs/arcs/parts/crypto-primitives-K50.md:168-170`) | the floor runs the whole stack in 4 KB (`records/author-calls.md:628`) and `records/author-calls.md:675` ruled option L; a check over one held `Bytes` gives a floor reader of a large value no `Matched` | constrains: `commit-check` takes the reader's `CommitSt` and the expected `Commit`, so one builder of `Matched` serves a whole taking and a streamed one |
| the census | "the module states a guarantee line" (`docs/arcs/parts/crypto-primitives-K50.md:523-526`) | an extent declaring an indexed output holds exactly one send exit and one receive exit, and a def whose domain holds an indexed type returns an indexed head, `Wire` from a send exit, or is named (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:266-277`). `dom-commit-bytes`, `(DomCommit i)` to `Bytes`, is named and no exit exists | constrains: the one reader becomes the send exit `dom-commit-wire`, and `dom-commit-parse` takes `Wire`, the receive exit, with the keyed name fixing `i` as the design has it; `E244`'s receive exit also carries an argument beside `Wire` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:722`). `dom-commit-eq` and `dom-first-sight` are named sites, as `duplex-out-eq` is (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:1005`) |
| a concrete label in a signature | every in-domain entry generic in `i` (`docs/arcs/parts/crypto-primitives-K50.md:513-515`) | probe 6 lowers `(DOut i xa)` with `i` generic and runs at `kr` | agrees |
| top-level names | the design's verdicts `recorded`, `seen`, `refused`, and `matched`, `mismatch` | each bare word occurs under `lib/` already, and one blob refuses a name two modules define at the label stage (`docs/elements/specs/E206-keccak-sponge-SPEC.md:439-446`) | constrains: constructors carry a module prefix: `fs-recorded`, `fs-seen`, `fs-refused`, `cc-matched`, `cc-mismatch`, `commit-match`, `dc-matched`, `dc-mismatch`, `dom-commit-match` |

- **Constraints carried into §3:** the order of the hashing steps behind
  `E206` step 2; `CommitSt` kept; the scope equality fixed per regime and
  the fifth case's two homes; the entries carried by the refused verdict; the
  lengths tested before the fold; `commit-check` over the stream; the exit
  pair and the named sites; the prefixed constructors.
- **Refusals:** none. Every constraint above keeps Shape A, S1 and the
  first-sight rule as the design and its audit settle them. The census row
  replaces one export's result type and keeps its role, the one reader of
  the regime; `docs/arcs/parts/crypto-primitives-K50.md:438-444` owes the
  rename (§5).

## 3. Change plan (ordered, commit-sized)

Memopts lands first: nothing here is implemented until the memopts track
finishes, the order every crypto SPEC states
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:278-281`,
`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:127-128`).
Builds and suite runs go to shredtower from a worktree of HEAD carrying this
element's edits alone, and land one at a time under the lock
(`records/author-calls.md:828`). Every step touches `lib/crypto/` and
`tools/test/` outside the compiler's closure (§2), so no compiler is rebuilt
or promoted; each step re-runs the closure count and expects 0. Each step's
rows and mutants land in its commit, each mutant run and its red set pinned
there as measured.

**The order across elements.** The hash path builds `E207`; `N53`, `N54`;
`E214` 1a; `E206` 0; `E214` 1b; `E216` 1; `E214` 2; `E205` 2 to 5, `E245`,
`E250`, `E251` (`E252`, `E176`), `N91`, `E248` 1 and 4, `E212` 1; `E206` 1,
3, 2, 4, 5, with 3 and 2 after `records/author-calls.md:831` rules
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:1051-1055`). This element's
steps sit in it so:

| step | imports from the hash | waits on `N53`, `N54`, `N91` | place |
|---|---|---|---|
| 1, the seam carrier and the verdict body | nothing | none | any time after memopts; before any hash-path step |
| 2, `first-sight` at the seam | nothing | none of its own | after `E217` step 1 and the mark module's scope export (§5); `E217` step 1 rests on `E214` step 1 and so on `N54` and `N53` as `E214` now reads, and lands before them only if `E214`'s SPEC splits `crypto/keyguar` into a step free of them |
| 3, the keep on `commit` | nothing | `N54`, `N53` | as soon as both land; before step 4 in every order, since step 4 rests on them through `E206` step 1 |
| 4, the seam's hashing | `E206` step 3's `initialize`, `absorb`, `pad-tail`, `squeeze`, `end`; `E206` step 2's `digest` | all three, through `E206` step 1 | after `E206` step 2, the fourth of `E206`'s 0, 1, 3, 2; beside `E217` step 2, which waits on the same `digest` (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:201-206`) |
| 5, the domain carrier | nothing | `N54`, `N53` through `E214` 1b and `E244` step 3 | after `E244` step 3 (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:192-193`) and step 3 here |
| 6, the in-domain hashing | as step 4 | all three, through step 4 | after steps 4 and 5 |
| 7, `dom-first-sight` | nothing | none of its own | after step 5 and `shrednet/SN32`'s keyed record with its scope export |

**The earliest point.** Step 1 rests on no step of the hash path and lands
first. The first step that hashes is step 4, and `E206` step 2 is the
earliest point it can land, since `digest` is that step's and the streamed
entries are step 3's, built before it. At that point this element and
`E217` step 2 are the hash's first two consumers, and `E217`'s row 2 reads
step 4's `commit-of` (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:256`).

**The window.** Steps 1 and 2 can land before step 3. In that window typed
code that keeps to the exported entries cannot put a name where a
commitment is required (`docs/arcs/parts/crypto-primitives-K50.md:99`; row
R7), parses a commitment from exactly 64 bytes alone (R1), and gets the
verdict the body gives over what it is handed (R5, R8). Two doors stay open:

| door | measured | closed by |
|---|---|---|
| `commit` built by an importer over bytes of any length (GAP-28) | probe 1's root builds `commit` directly; design probe 3 built `dom-commit` the same way (`docs/arcs/parts/crypto-primitives-K50.md:788`) | step 3: `N54` keeps `commit` |
| a module later in the blob naming `commit` with no import (PRB-112) | by construction, `docs/elements/specs/E206-keccak-sponge-SPEC.md:263-266` measured the class | step 3: `N53` (`E331`) scopes names by import |

So in the window "a `Commit` is 64 bytes" holds only for a value from
`commit-parse`. The compare tests both lengths before its fold, so a value
of another width equals nothing and no read leaves its string (R3). No
`Matched` exists in the window, so nothing claims a binding of publisher to
content. From step 3 on, every constructor of this module is kept from the
commit that declares it: steps 4 to 7 rest on `N54` and `N53` already, so
no commit holds `commit-st`, `commit-match`, `dom-commit` or
`dom-commit-match` exported, the order `E206` step 0 holds for `b32`
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:978-984`).

**The guarantee line.** `commit-guar`, a def typed `(List KeyGuar)` holding
`nil`, `E214` step 4's form
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:240-245`),
with a comment that no key enters the module and that `(DomCommit i)`'s index
is read off the keyed name a caller holds. It enters at the first step that
lands after `crypto/keyguar` exists, and at step 2 at the latest, since
`crypto/mark` imports `crypto/keyguar`. A `crypto/` extent with no line is
named by the census (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:277-280`),
and the census lands at `E214` step 5, after every step here in the hash
path's order.

### Step 0: re-measure (writes nothing)
- **Order:** the memopts track has finished; HEAD and `bin/chirality-bin`
  recorded.
- **Anchors:** `crypto/commit`, `Commit`, `CommitSt`, `DomCommit`,
  `commit-sight`, `SightEntry`, `commit-fold`, `dom-commit-wire`, `fs-refused`
  occur nowhere under `lib/`, `prog/`, `tools/`; the closure count prints 0.
- **Landed since:** which of `E206` (steps 0 to 5), `E207` step 1, `E212`
  step 1, `E214` (1a, 1b, 2, 5), `E217` step 1, `E244` step 3, `E248` steps 1
  and 4, `E385` step 2, `N53`, `N54`, `N91` and `shrednet/SN32` is built, and
  whether `records/author-calls.md:831` is ruled. Each moves the place of a
  step in the table above. Where `E214` step 5 is built, its classifier is
  read for `dom-commit-parse`: a def from `Wire` and a keyed name to `Maybe`
  of an indexed output counts as the receive exit. If it does not, stop and
  report: the exit's form is then a revisit of this SPEC.
- **Phase number:** the next free at implement time, grepped across
  `tools/test/run-tests.sh`, `docs/`, `records/`, `.planning/`; titled `the
  collision commitment (E417)`.

### Step 1: the seam carrier, the compare, the verdict body, the harness
- **Target:** new `lib/crypto/commit.chiral`, `(module crypto/commit (cat A)
  (alt upper))`, importing `prelude/prelude` alone (and `crypto/keyguar`
  with `commit-guar` if it exists); new `tools/test/crypto-commit.sh`; new
  judge `prog/gate-crypto-commit.chiral`; fixtures under
  `tools/test/samples/e417/`; one `run_phase` line in
  `tools/test/run-tests.sh`.
- **Change:**
  ```
  (data Commit () (commit (cb Bytes)))          ; commit kept from step 3
  (def commit-width I64 64)                      ; E207 digest-bits g-commit 512, E212 :126
  (def commit-parse (-> Bytes (Maybe Commit)) …) ; blen = 64 gives some, every other length none, no byte read
  (def commit-bytes (-> Commit Bytes) …)         ; the one reader
  (def commit-fold (-> Bytes Bytes I64 I64 Bool) …) ; 64 XORs folded by bor, one test after the walk
  (def commit-eq (-> Commit Commit Bool) …)      ; both lengths = 64, then commit-fold
  (data SightEntry ((N (type 0)) (S (type 0))) (sight-entry (n N) (s S) (c Commit)))
  (data Sight ((N (type 0)) (S (type 0)))
    (fs-recorded) (fs-seen) (fs-refused (held (SightEntry N S)) (got (SightEntry N S))))
  (def commit-sight (-> (0 N (type 0)) (0 S (type 0)) (-> N N Bool) (-> S S Bool)
                        (SightEntry N S) (Maybe (SightEntry N S)) (List (SightEntry N S))
                        (Sight N S)) …)
  ```
  `commit-sight` takes the incoming entry, the entry the log holds under its
  name and the entries it holds under its commitment. A held name with
  another commitment is `fs-refused`; a held commitment under another name at
  an equal scope is `fs-refused`; a held commitment under another name at
  another scope refuses nothing; the exact pair held is `fs-seen`; nothing
  held is `fs-recorded`. `fs-refused` carries the held entry and the incoming
  one. The body is probe 1's. Exported: `Commit` as a type, `commit-parse`,
  `commit-bytes`, `commit-eq`, `SightEntry` and `Sight` with their
  constructors, and `commit-sight` until steps 2 and 7 land, when it is
  internal and the two regime entries are its only callers.
- **The harness,** `E206`'s form
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:381-398`): the front end
  builds and never judges, each module mutant an `edit` over a scratch `lib/`
  under `JB_LIB`, resolved under `CHIRALITY_NO_CACHE=1`; the judge imports
  `evidence/gate-judge`, `evidence/expect`, `evidence/pin` and
  `evidence/pin-text` and never `crypto/commit`.
- **Gate rows:** R1, R2, R3, R4, R5, R6 (§4).
- **Rests on:** `E208` (implemented) for the floor; memopts. No hash, no
  label, no `E214`, no `E217`.
- **Size:** M, about 45 module lines, 110 judge lines, three fixtures and the
  front end. Unmeasured.

### Step 2: `first-sight` at the seam
- **Target:** `lib/crypto/commit.chiral`; the gate.
- **Change:** imports `crypto/mark` (`E217`), the mark's module (`E385`) and
  `protocol/shrednet/crypto-form`.
  `first-sight (-> (0 l CryptoForm) (SightEntry SeamName (Mark l)) (Maybe
  (SightEntry SeamName (Mark l))) (List (SightEntry SeamName (Mark l))) (Sight
  SeamName (Mark l)))` calls `commit-sight` with `seam-name-eq`
  (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:159`) and
  the mark module's scope equality over `alg` and `chunk` (§5). The scope is
  fixed here, so no caller of `first-sight` supplies the equality that
  decides a refusal. `commit-sight` stops being exported. `commit-guar`
  enters here if step 1 lacked it.
- **Gate rows:** R7; R8 cases 1 to 4. R8's fifth case lands when `SN32`
  gives the mark a second `alg` or `chunk` arm; until then it is pinned
  `waits: SN32` and R5's fifth case convicts the scope mutant over the body.
- **Rests on:** step 1; `E217` step 1; `E385` step 2; the scope export (§5).
  Needs none of `N53`, `N54`, `N91` itself.
- **Size:** S, about 10 module lines and 50 judge lines, two negative
  fixtures.

### Step 3: the keep on `commit`
- **Target:** `lib/crypto/commit.chiral`; the gate.
- **Change:** `commit` kept in `N54`'s form; `Commit` stays exported as a
  type. R3's fixture, which builds `commit` from outside the module, now
  fails to load and becomes R9's first negative.
- **Gate rows:** R9 for `commit`. R3 retires here; its mutant, the length
  test dropped, is then equivalent from outside the module, since no value
  of another width reaches it, the argument
  `docs/elements/specs/E206-keccak-sponge-SPEC.md:994-998` makes for
  `derive`'s length check. The test stays: it is the compare's form
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:756-760`)
  and costs two compares.
- **Rests on:** `N54`; `N53` (`E331`) for the keep to reach later extents.
- **Size:** S, one line and 30 judge lines, two negative fixtures.

### Step 4: the seam's hashing
- **Target:** `lib/crypto/commit.chiral`; the gate.
- **Change:** imports `crypto/keccak-sponge` and `crypto/domain`.
  - `CommitSt`, one quantity-1 field of `E206`'s `ShakeAbs` (`E242`'s form),
    constructor `commit-st` kept from this commit.
  - `commit-start`, of no argument, cases nothing: `initialize g-commit`
    wrapped in `commit-st`. `commit-absorb` takes a `CommitSt` at quantity 1
    and one piece, forwards to `absorb` and rewraps. `commit-end` takes the
    last `CommitSt`, runs `pad-tail`, `squeeze` of `commit-width` bytes and
    `end`, and wraps the 64 bytes in `commit`. Every state-yielding call is a
    `case` scrutinee, `E206`'s rule
    (`docs/elements/specs/E206-keccak-sponge-SPEC.md:144-145`).
  - `commit-of (-> Bytes Commit)`: `digest g-commit` over the value, wrapped.
    It reaches the sponge through `digest` and the streamed entries through
    the four calls above, so R13 compares two routes of this module.
  - `(data Matched () (commit-match (mc Commit)))`, constructor kept;
    `(data CommitChecked () (cc-matched (m Matched)) (cc-mismatch))`;
    `matched-commit (-> Matched Commit)`; `commit-check` takes a `CommitSt`
    at quantity 1 and the expected `Commit`, ends the state as `commit-end`
    does, and returns `cc-matched` on `commit-eq`, else `cc-mismatch`. A
    caller holding the whole value runs `commit-absorb` once.
  - No entry takes a `DigestUse`, a capacity, a rate, a suffix or a round
    count.
- **Gate rows:** R10, R11 once pinned, R12, R13, R14, R15; R6 grows to
  `commit-parse`, `commit-of` and `commit-end` for `Commit` and
  `commit-check` alone for `Matched`; R9 grows to `commit-st` and
  `commit-match`.
- **Rests on:** steps 1 and 3; `E206` steps 1, 3 and 2 built (so `N53`,
  `N54`, `N91` and `records/author-calls.md:831`); `E207` step 1; `E212`
  step 1; `E248` steps 1 and 4 for the pin reader the judge uses.
- **Size:** M, about 40 module lines, 150 judge lines, four fixtures.

### Step 5: the domain carrier
- **Target:** `lib/crypto/commit.chiral`; the gate.
- **Change:** imports `crypto/keyix` and `crypto/keyak`.
  - `(data DomCommit ((i KeyIx)) (dom-commit (db Bytes)))`, constructor kept
    from this commit.
  - The receive exit `dom-commit-parse (-> (0 i KeyIx) (DuplexOut i x-name)
    Wire (Maybe (DomCommit i)))`: `some` at 64 B of `wire-bytes`, `none` at
    every other length, no byte read. The keyed name fixes `i`
    (`docs/arcs/parts/crypto-primitives-K50.md:551`).
  - The send exit `dom-commit-wire (-> (0 i KeyIx) (DomCommit i) Wire)`, the
    regime's one reader, in place of the design's `dom-commit-bytes` (§2).
  - `dom-commit-eq`, both lengths then `commit-fold`, the one fold both
    regimes share.
- **Gate rows:** R16, R17, R18; R4 grows to both compares calling one fold;
  R6 grows to `dom-commit-parse`; R9 grows to `dom-commit`; C6 for
  `crypto/commit` in the commit that lands second of this and `E214` step 5.
- **Rests on:** step 3; `E214` step 1b for `KeyIx` and `Wire`; `E244` step
  3 for `(DuplexOut i x-name)`.
- **Size:** S, about 20 module lines and 70 judge lines, three negative
  fixtures.

### Step 6: the in-domain hashing
- **Target:** `lib/crypto/commit.chiral`; the gate.
- **Change:** `dom-commit-of (-> (0 i KeyIx) (DuplexOut i x-name) Bytes
  (DomCommit i))` and `dom-commit-end`, the same over a `CommitSt`, each
  `g-commit` with no key (`docs/arcs/parts/crypto-primitives-K50.md:490-497`);
  `(data DomMatched ((i KeyIx)) (dom-commit-match (dc (DomCommit i))))`,
  constructor kept; `(data DomChecked ((i KeyIx)) (dc-matched (m (DomMatched
  i))) (dc-mismatch))`; `dom-matched-commit`; `dom-commit-check` over a
  `CommitSt` and the expected `(DomCommit i)` by `dom-commit-eq`.
- **Gate rows:** R19; R13 grows to `dom-commit-end`; R6 and R9 grow.
- **Rests on:** steps 4 and 5.
- **Size:** S, about 25 module lines and 60 judge lines.

### Step 7: `dom-first-sight`
- **Target:** `lib/crypto/commit.chiral`; the gate.
- **Change:** `dom-first-sight` calls `commit-sight` with `duplex-out-eq`
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:756-757`)
  and the scope equality `SN32`'s keyed record exports over its `alg` and
  `chunk` (§5); the scope is fixed here as at the seam.
- **Gate rows:** R20; C6's named sites gain `dom-first-sight`.
- **Rests on:** step 5; `shrednet/SN32` minted and built with that export.
- **Size:** S, about 8 module lines and 40 judge lines.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Every step here sits outside the
> compiler's closure (§2), so the generations clause reaches none; each step
> re-runs the count and stops if it reads other than 0.

## 4. Conformance gate

- **Baseline:** the tree holds neither a phase, a module nor a judge for
  this element (§2, the anchors).
- **Expected:** one phase green after each step, its rows as the step lists
  them, every mutant red on its pinned set; phases 39 (`E206`), `E214`'s and
  `E217`'s unchanged except the C6 row this element adds.
- **Named phase:** `the collision commitment (E417)`, its number the next
  free at step 1.
- **Done when:** after step 7 the phase prints R1 to R20 and C6 `ok` (R8's
  and R20's fifth cases included once `SN32` lands its second arm, and R11
  once its pin exists), and each of the 37 mutants below reds exactly its
  pinned set.

**No row passes on zero cases.** Each row prints its case count, and the
judge reds a row whose count is below its pinned floor: R10 at the
byte-aligned records the pin holds (256 by
`docs/arcs/parts/crypto-primitives-K4.md:293`, read as measured), every other
row at the count its table cell states.

**Where the expected bytes come from.** Two sources, each with a precedent.

1. **The published vectors through the label (R10).** The judge reads
   `KATSHAKE256` through `pin-open` with the digest from its `.meta`, as
   `E206` does (`docs/elements/specs/E206-keccak-sponge-SPEC.md:388-393`).
   Those vectors are SHAKE256 of the bare message, so no published byte is a
   commitment. R10 holds `commit-of m` equal to `digest g-commit m` over
   every pinned message and reads `E206`'s check 6 at the `g-commit` arm by
   name (`docs/elements/specs/E206-keccak-sponge-SPEC.md:368`), the check
   that pins `digest g-commit` to the core's root over the literal bytes `00
   02 02 00` and the input, the root itself pinned to `KATSHAKE256` by
   `E206`'s check 1. `E217` reads its label the same way
   (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:255`).
2. **Values minted by an independent implementation and pinned (R11).** Eight
   values, 0, 1, 131, 132, 133, 136, 268 and 1000 bytes of the fixture's
   counting pattern (the label's 4 B put the first block's edge after 131 and
   132 bytes of value and the second's after 268), each SHAKE256 of `00 02
   02 00 || m` read to 64 bytes by OpenSSL 3.0.20: `openssl dgst -shake256
   -xoflen 64` over the label's bytes and the value. Run 2026-11-23 in the
   session sandbox, the command prints 64 bytes for the empty value. The pin
   goes under `.planning/sources/` with a `.meta` naming the OpenSSL version,
   the mint date, the command and the eight values, `E253`'s form for its
   minted blocks
   (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:383`,
   `:387-388`, `:488-492`), and R11 lands only once pinned. R11 is the one row
   whose expected side no code in this tree computes: an `E207` encoder fault
   moves `digest` and `commit-of` together and leaves R10 green, and R11
   reds it (mutant M-enc).

**The rows.**

| row | what it runs | lands at step | cases |
|---|---|---|---|
| R1, the seam parse | `commit-parse` gives `none` at 0, 63, 65, 128 and 4096 B and `some` at 64; on the 64, `commit-bytes` returns the same 64 bytes | 1 | 6 |
| R2, the compare | `commit-eq` over parsed commitments: equal gives true; differing only at byte 0, 23, 24 and 63 each gives false | 1 | 5 |
| R3, the width in the window | a fixture builds `commit` over 10 B and over 63 B; each equals nothing, itself and a parsed 64 B commitment included | 1, retires at 3 | 4 |
| R4, the compare's form | read from the file: `commit-eq`'s body tests two lengths and calls `commit-fold`; `commit-fold`'s body branches on its index alone and tests its accumulator once, after the walk; from step 5 `dom-commit-eq` calls the same fold | 1, grows at 5 | 2, then 3 |
| R5, the verdict body | `commit-sight` over a fixture name of one `I64` and a fixture scope of two arms: nothing held, `fs-recorded`; the pair held, `fs-seen`; the name held with a commitment differing only at byte 63, `fs-refused`; the commitment held under another name at the same scope, `fs-refused`; the commitment held under another name at the other scope, `fs-recorded`; each `fs-refused` carries the held entry first and the incoming second (probe 1) | 1 | 7 |
| R6, the builders | a signature walk over the module's file finds exactly the defs whose result holds `Commit` (`commit-parse` at 1; with `commit-of`, `commit-end` from 4), `Matched` (`commit-check` through `CommitChecked`, from 4), `(DomCommit i)` (`dom-commit-parse` at 5; with `dom-commit-of`, `dom-commit-end` from 6), `(DomMatched i)` (`dom-commit-check`, from 6), the check 9 of `docs/arcs/parts/crypto-primitives-K50.md:616-621` | 1, grows at 4, 5, 6 | one per type present |
| R7, the two types | a `SeamName` handed where `Commit` is required fails to load, and a `Commit` where `SeamName` is required; each twin loads | 2 | 4 |
| R8, first-sight at the seam | R5's first four cases over `SeamName` and marks; the fifth at another `alg` or `chunk` | 2; fifth case with `SN32` | 4, then 5 |
| R9, the keep | an importer builds the constructor and fails to load; a module later in the blob importing neither does the same; an importer cases the value open and fails, for `commit` (3), `commit-st` and `commit-match` (4), `dom-commit` (5), `dom-commit-match` (6) | 3, grows | 3 per constructor |
| R10, through the label | `commit-of m` equals `digest g-commit m` over every byte-aligned `KATSHAKE256` message, and `E206`'s check 6 at `g-commit` reads `ok` | 4 | 256 plus 1 |
| R11, the minted pin | `commit-of` over the eight values equals the pinned 64 bytes | 4, once pinned | 8 |
| R12, the width | `commit-bytes` of every `commit-of` and `commit-end` result in R10, R13 and R14 is 64 B, equal to `digest-bits g-commit` over 8 read by the fixture | 4 | every result |
| R13, streamed against one-shot | a 300 B value cut in two at 0, 1, 131, 132, 133, 136, 268, 299 and 300; in three at 1 and 132; in 300 one-byte pieces: `commit-end` after the pieces equals `commit-of`; from step 6 the same with `dom-commit-end` against `dom-commit-of` | 4, grows at 6 | 11, then 22 |
| R14, the check | `commit-check` over the value gives `cc-matched` whose `matched-commit` is the expected commitment; one flipped byte at 0 and at the last, the last byte dropped, one byte appended, and the expected `Commit` altered only at byte 63 each give `cc-mismatch` | 4 | 6 |
| R15, no parameter | a fixture handing `commit-start` or `commit-of` a `DigestUse`, a capacity, a rate, a suffix or a round count fails to load; each twin loads (requirement 2, `docs/arcs/crypto-primitives-arc.md:102-106`) | 4 | 10 |
| R16, the domain parse | `dom-commit-parse` gives `none` at 0, 63, 65 and 4096 B and `some` at 64; read back through `dom-commit-wire` and `wire-bytes`, the same 64 bytes | 5 | 5 |
| R17, the regimes | a `(DomCommit i)` where `Commit` is required fails to load, and the reverse; a `(DomCommit ia)` where `(DomCommit ib)` is required fails to load; each twin loads | 5 | 6 |
| R18, the domain compare | R2's cases over `dom-commit-eq` | 5 | 5 |
| C6, the census | `E214`'s census prints `crypto/commit` with arms `empty`, the send exit `dom-commit-wire`, the receive exit `dom-commit-parse`, and the named sites `dom-commit-eq` and, from step 7, `dom-first-sight` | 5, grows at 7 | 1 |
| R19, the in-domain check | `dom-commit-of` over one value and a keyed name gives bytes, through the send exit, equal to `commit-of`'s over the same value (one function, `docs/arcs/parts/crypto-primitives-K50.md:821-830`); `dom-commit-check` gives `dc-matched`, and R14's five mismatch cases give `dc-mismatch` | 6 | 7 |
| R20, first-sight in a domain | R5's first four cases over `(DuplexOut i x-name)` names and `SN32`'s scope; the fifth once `SN32` carries a second arm | 7 | 4, then 5 |

**The mutants,** each run in its step's commit and its red set pinned as
measured; the sets below are the predicted ones.

| mutant | edit | predicted red | step |
|---|---|---|---|
| M-parse-any | `commit-parse`'s length test dropped (probe 4) | R1 | 1 |
| M-parse-prefix | `commit-parse` accepts at least 64 and keeps the first 64 | R1 (65, 128, 4096) | 1 |
| M-cmp24 | `commit-fold` stops at byte 24 (probe 2) | R2, R5 case 3, R14, R18 | 1 |
| M-cmp63 | `commit-fold` stops at byte 63 (probe 5) | R2, R5 case 3, R14, R18 | 1 |
| M-cmp-from1 | `commit-fold` starts at byte 1 | R2 (byte 0), R14 | 1 |
| M-guard | `commit-eq`'s length tests dropped | R3 | 1; equivalent from step 3 |
| M-early | `commit-fold` returns false at the first differing byte | R4 alone | 1 |
| M-dom-own | `dom-commit-eq` given an early-exit compare of its own | R4 | 5 |
| M-name-only | `commit-sight`'s commitment direction dropped | R5 case 4 | 1 |
| M-commit-only | `commit-sight`'s name direction dropped | R5 case 3 | 1 |
| M-last-writer | a held name with another commitment gives `fs-recorded` | R5 case 3 | 1 |
| M-noscope | the scope compare answers true (probe 3) | R5 case 5 | 1 |
| M-carry | `fs-refused` carries the incoming entry twice | R5 carry | 1 |
| M-fourth | a def `(-> Bytes Commit)` added | R6 | 1 |
| M-widen | R7's `Commit`-required site widened to a binder of its own arrow, `E217`'s M4 form (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:258`) | R7 | 2 |
| M-neq-true | `first-sight` wired with a name equality answering true | R8 case 4 | 2 |
| M-scope-false | `first-sight` wired with a scope equality answering false | R8 case 4 | 2 |
| M-export-commit | `commit` exported | R9 | 3 |
| M-export-st | `commit-st` exported | R9 | 4 |
| M-export-match | `commit-match` exported | R9 | 4 |
| M-export-dom | `dom-commit` exported | R9 | 5 |
| M-export-dmatch | `dom-commit-match` exported | R9 | 6 |
| M-label | `g-seam-name` in place of `g-commit` in `commit-of` and `commit-start` | R10, R11, R12 | 4 |
| M-enc | `E207`'s `left-encode` digits low first, over the scratch `lib/crypto/domain.chiral` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:368`) | R11 alone in this phase | 4 |
| M-sq32 | `commit-end` squeezes 32 bytes | R12, R13, R14 | 4 |
| M-restart | `commit-absorb` ends its state and starts a fresh `initialize g-commit` before each piece | R13 at every cut with a non-empty earlier piece | 4 |
| M-st-label | `commit-start` at `g-seam-name`, `commit-of` untouched | R13, R14 | 4 |
| M-norecompute | `commit-check` gives `cc-matched` with no compare | R14 | 4 |
| M-param | `commit-start` takes `(w u DigestUse)` | R15 | 4 |
| M-dparse-any | `dom-commit-parse`'s length test dropped | R16 | 5 |
| M-widen-dom | R17's `Commit`-required site widened to a binder | R17 | 5 |
| M-noindex | `DomCommit`'s index dropped, one `edit` over its declaration and every `(DomCommit i)` | R17 (the `ia` against `ib` row) | 5 |
| M-guar | `commit-guar` deleted | C6 | 5 |
| M-second-exit | a second def from `Wire` to `(DomCommit i)` | C6 | 5 |
| M-dom-label | `dom-commit-of` at `g-seam-name` | R19 | 6 |
| M-dom-norecompute | `dom-commit-check` gives `dc-matched` with no compare | R19 | 6 |
| M-dneq-true | `dom-first-sight` wired with a name equality answering true | R20 case 4 | 7 |

Thirty-seven mutants on twenty rows and C6. Probes 2 to 5 measured four of
them against probe 1's root at `8378b2af`; the rest are predicted. M-guard
has a fixture from step 1 to step 3 alone, and is recorded equivalent after.
R8's and R20's fifth cases carry no mutant of their own: M-noscope convicts
the body they share. R18 has none of its own: the shared fold's M-cmp24 and
M-cmp63 red it, and M-dom-own reds R4 for a compare that leaves the fold.

**Waits on rows outside this SPEC.** R4 and R6 read the module's file
directly, the form of `E206`'s row 7f (`docs/elements/specs/E206-keccak-sponge-SPEC.md:374`),
so PRB-235 reaches neither. C6 is `E214`'s row and carries whatever wait
that row carries when it lands.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the publication record, the log, its cosignatures, k of n, where a
    refusal goes, and whether the log keeps a second signer's record of a
    pair it has seen: `crypto-primitives/K42`;
  - the seal on the in-domain record at rest and on the wire, which keeps an
    in-domain commitment from a guesser outside the domain
    (`docs/arcs/parts/crypto-primitives-K50.md:775-779`): `K42`;
  - the grade carrier that refuses a `(DomCommit i)`'s bytes, read through
    `dom-commit-wire` or taken from the opened record, rebuilt at the seam by
    `commit-parse` (`docs/arcs/parts/crypto-primitives-K50.md:790-797`): `K68`,
    a named limit until it lands;
  - the emitted code of `dom-commit-eq` and `dom-commit-check`, a secret
    compare: `K54`; this SPEC claims the source form and R4 reads it;
  - `CommitAlg` as a field: `K28`, by a revisit with `K28` as its trigger;
  - the fifth first-sight case at the seam and in a domain: `shrednet/SN32`'s
    second `alg` or `chunk` arm;
  - the compare-on-insert law over a store of content (`shrednet/SN17`) and
    the census gate over closed sets, the two rows `records/author-calls.md:825`
    (a) adds, homed as `docs/arcs/parts/crypto-primitives-K50.md:715-727`
    leaves them.
- **Follow-on:** `E217` row 2 runs once step 4 lands; `K42`, `K65` and
  `shrednet/SN33` consume `Commit` and `Matched`.
- **Owed in other files:**
  - `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:182`:
    the mark module exports one equality over two marks' `alg` and `chunk`,
    since its head comment reserves every case over those arms to that
    module; `first-sight` (step 2) waits on it. Owner: the shrednet lane,
    `E385` or `shrednet/SN32`.
  - `docs/arcs/shrednet-arc.md:200`: `SN32`'s keyed record exports the same
    equality for the in-domain `alg` and `chunk`; `dom-first-sight` (step 7)
    waits on it.
  - `docs/arcs/parts/crypto-primitives-K50.md:438-444`: the export list reads
    `dom-commit-wire`, the send exit, for `dom-commit-bytes`, and
    `dom-commit-parse` over `Wire`, by `E214`'s exit rule (§2).
  - `docs/arcs/parts/crypto-primitives-K42.md:260`: `first-sight`'s inputs
    are an entry of name, scope and commitment per record, the entry held
    under the name and every entry held under the commitment; `fs-refused`
    carries two entries, and the log keeps each beside its signed record.
  - `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:277-280`:
    C6's expected rows gain `crypto/commit` (arms `empty`, the exit pair, the
    named sites), entered by whichever of this SPEC's step 5 and `E214` step 5
    lands second.
  - `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:174-175`:
    whether `crypto/keyguar` lands in a step free of `N54` and `N53`, which
    decides whether step 2 can land before them.
  - `.planning/sources/`: the R11 pin and its `.meta`.
  - The design's own list at `docs/arcs/parts/crypto-primitives-K50.md:873-891`
    stands, `K54`'s sites at `docs/arcs/crypto-primitives-arc.md:1205` among
    them.
- **Prior art.** The witness's record-and-refuse is FD-72 surface 9
  (`records/findings.md:2760`, RFC9162:2603, AUTLOGW), and compare on arrival
  reaching only a name the receiver holds is GHSHA1DC:157-158 through FD-253,
  both carried from the design. The SPEC's own forks lean on the tree: the
  comparator passed to a generic def is prelude's (`lib/prelude/set.chiral:17`);
  the exit pair and the named compare site are `E244`'s; the minted pin is
  `E253`'s. A full-width compare on a public digest stays unpinned, as
  `docs/arcs/parts/crypto-primitives-K50.md:658-659` says. No query ran.
- **Related:** [[arcs/parts/crypto-primitives-K50]],
  [[arcs/crypto-primitives-arc]], `E206`, `E207`, `E208`, `E212`, `E214`,
  `E217`, `E244`, `E253`, `E331`, `E385`; rows `K28`, `K42`, `K54`, `K68`,
  `shrednet/SN17`, `SN32`, `enforcement/N53`, `N54`, `N91`.

Every `E#` named here is already minted.
