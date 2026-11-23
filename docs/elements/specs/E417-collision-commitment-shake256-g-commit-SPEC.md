---
element: E417
slug: collision-commitment-shake256-g-commit
title: "**The collision commitment: SHAKE256 of the g-commit label and a published value, read to 64 bytes, typed apart from every name and by …"
design: arcs/parts/crypto-primitives-K50.md
status: audited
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
| probe 1 | `Commit`, `commit-parse` to `Maybe`, `commit-bytes`, a compare folding 64 bytes with no length test (the lengths-first form is the SPEC audit's probe 1), and a first-sight body generic in a name type and a scope type with both equalities passed in; five verdict cases and the parse at 63, 64 and 65 B, one bit each | exits 255, all eight bits |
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
| the label and length | `g-commit`, tag 0, 512 bits | `DigestUse`'s first arm (`docs/elements/specs/E207-domain-separator-SPEC.md:96`), encoded `0 2 2 0` (`docs/elements/specs/E207-domain-separator-SPEC.md:56`), tag 0 among 0, 1, 5 and 6 (`docs/elements/specs/E207-domain-separator-SPEC.md:108`), `digest-bits` 512 (`docs/elements/specs/E207-domain-separator-SPEC.md:102-103`); `E212`'s table reads `g-commit` at 512 on `records/author-calls.md:638` (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:126`). `E212`'s SPEC is `audited`; `E207`'s reads `draft` (`docs/elements/specs/E207-domain-separator-SPEC.md:6`) after the CP-108 revisit, which added two `DeriveUse` arms and left `g-commit`'s line as the audited text of `d5ef0a0f` holds it. By SP 800-185's `left_encode`, 512 is `02 02 00`, so the label is `00 02 02 00` | agrees: no arm is owed (`docs/arcs/parts/crypto-primitives-K50.md:821-830`); the bytes wait on `E207` step 1 as built, under its bounded re-audit |
| the seam name | `E217`'s `SeamName` and `seam-name-eq` (`docs/arcs/parts/crypto-primitives-K50.md:516-522`) | `E217` step 1 lands both with no hash (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:155-159`), resting on `E214` step 1 for `crypto/keyguar`, which rests on `N54` and `N53` because the same commit lands `crypto/keyix` (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:175-178`, `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:174-175`) | constrains: step 2 (§3) needs none of the three itself and lands after `E217` step 1. `E214`'s CP-109 revisit (`draft`, for bounded re-audit) splits step 1: 1a lands `crypto/keyguar` over `prelude/prelude` alone (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1056`) and owes `E217` the shorter wait (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1222-1224`) and this SPEC the same (`:1225-1226` there), so `E217` step 1, and step 2 here, rest on no `N53` or `N54` once that lands |
| the mark's `alg` and `chunk` | `first-sight` reads `E385`'s `(Mark l)` fields (`docs/arcs/parts/crypto-primitives-K50.md:748-752`) | `MarkAlg` and `Chunking` are one-arm sums at `insecure` (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:193-194`); `E385` exports no reader or equality of either, and its head comment reserves every case over those arms to its own module, which `shrednet/SN32` replaces (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:182-183`) | constrains, twice. The scope equality is an export the mark module owes (§5). With one arm each, no seam fixture spells another `alg` or `chunk`, so the fifth case of check 7 (`docs/arcs/parts/crypto-primitives-K50.md:615`) runs over the verdict body at a fixture scope of two values (probe 1, probe 3) and at the seam once `SN32` lands a second arm |
| the verdict body | one body over two equalities (`docs/arcs/parts/crypto-primitives-K50.md:521-522`) | prelude passes comparators to generic defs (`lib/prelude/set.chiral:17`, `lib/prelude/alist.chiral:15-16`); probe 1 lowers a body generic in the name and the scope, its entry holding `Commit`; an in-domain entry over that record would hold a seam `Commit` for an in-domain value, the crossing `docs/arcs/parts/crypto-primitives-K50.md:502-515` keeps out; the SPEC audit's probe 8 lowers the body generic in the commitment too, at `Commit` and at `(DomCommit kr)` | constrains: `commit-sight` generic in name, scope and commitment, each regime's equalities fixed inside the module so no caller of a regime entry supplies the equality that decides a refusal |
| the refused verdict | "`refused`, carrying both records" (`docs/arcs/parts/crypto-primitives-K50.md:236`) | the signed publication record is `K42`'s type (`docs/arcs/parts/crypto-primitives-K42.md:245-250`, `status: blocked`) | constrains: the verdict carries the two `SightEntry` values, name, scope and commitment; `K42` keeps each beside its signed record |
| the lookup by commitment | the log answers by name and by commitment (`docs/arcs/parts/crypto-primitives-K42.md:259-260`) | a commitment held under one name per `alg` and `chunk` may sit under several names across them (`docs/arcs/parts/crypto-primitives-K50.md:739`) | constrains: the body takes the entry held under the name as `Maybe` and the entries held under the commitment as a `List` over every scope, and does the scope compare itself. It also checks what it is handed: a by-name entry whose name differs from the incoming one, or a by-commitment entry whose commitment differs, is held as absent. Trusting them, the drafted body read a by-name entry under another name with an equal commitment as `fs-seen`, recording nothing, and a by-commitment entry with another commitment as `fs-refused`, false evidence against an honest publisher (SPEC audit probe 7, exit 255). Whether the lookups are complete stays `K42`'s |
| hidden defs | `commit-sight` internal once the regime entries exist | a module exports every def it holds (`lib/module/loader.chiral:198-206`); `E331` makes every definition an export and "`N54` narrows them" (`docs/elements/specs/E331-import-scope-SPEC.md:33-34`), and `N54` has no design (`docs/arcs/enforcement-arc.md:608`) | constrains: `commit-sight` stays exported until `N54`'s form narrows it, at step 3 (§3, the window) |
| the compare | full width, every byte read, no branch on a byte (`docs/arcs/parts/crypto-primitives-K50.md:528-545`) | `te-fold` folds XORs by `bor` and tests once (`lib/crypto/poly1305.chiral:230-236`); `E244`'s compare reads two lengths first, being public (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:756-760`); `bget` past the end returns a byte (probe 7), whatever the heap holds there: the SPEC audit's probe 2 read 0 past a fresh string, and its probe 1 found a 10 B value read against a second evaluation of the same def unequal under a fold with no length test | constrains: `commit-fold` reads 64 bytes only after both lengths equal 64. Before `N54` keeps `commit`, an importer builds one at any width (`docs/arcs/parts/crypto-primitives-K50.md:856-858`), and the length test keeps the fold inside both strings |
| `commit-check`'s input | "recomputes over a value" (`docs/arcs/parts/crypto-primitives-K50.md:168-170`) | the floor runs the whole stack in 4 KB (`records/author-calls.md:628`) and `records/author-calls.md:675` ruled option L; a check over one held `Bytes` gives a floor reader of a large value no `Matched` | constrains: `commit-check` takes the reader's `CommitSt` and the expected `Commit`, so one builder of `Matched` serves a whole taking and a streamed one |
| the census | "the module states a guarantee line" (`docs/arcs/parts/crypto-primitives-K50.md:523-526`); `dom-commit-parse` takes "the keyed name for its index" (`docs/arcs/parts/crypto-primitives-K50.md:550-551`) | an extent declaring an indexed output holds exactly one send exit and one receive exit, and a def whose domain holds an indexed type returns an indexed head, `Wire` from a send exit, or is named (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:266-277`). A receive exit's domain holds `Wire`, no key and no indexed type (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:617-619`), and `(DuplexOut i x-name)` is an indexed type. `dom-commit-bytes`, `(DomCommit i)` to `Bytes`, is named and no exit exists | constrains, and refuses one design line. The one reader becomes the send exit `dom-commit-wire`. `dom-commit-parse` takes `Wire` alone with `i` erased, `E244`'s receive exit form (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:722-723`), lowered by the SPEC audit's probe 4 (exit 65); with the keyed name in its domain it would be no receive exit, and the extent would hold one exit. The name fixed nothing the erased index does not: `wire-duplex-out` makes a `(DuplexOut i x-name)` at any `i` a caller names (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:722-723`, `:742-746`). How the census reads `dom-commit-eq`, a `Bool` from two indexed outputs and no key, and `dom-first-sight`, a `Sight` whose arguments hold `(DuplexOut i x-name)`, is the opener and result rules' (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:311-316`, `:268-271`); `duplex-out-eq` has the first shape and `E214`'s C6 row for `crypto/keyak` prints no named def (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:631`), so one reading covers both modules and is `E214`'s to state (§5) |
| a concrete label in a signature | every in-domain entry generic in `i` (`docs/arcs/parts/crypto-primitives-K50.md:513-515`) | probe 6 lowers `(DOut i xa)` with `i` generic and runs at `kr` | agrees |
| top-level names | the design's verdicts `recorded`, `seen`, `refused`, and `matched`, `mismatch` | each bare word occurs under `lib/` already, and one blob refuses a name two modules define at the label stage (`docs/elements/specs/E206-keccak-sponge-SPEC.md:439-446`) | constrains: constructors carry a module prefix: `fs-recorded`, `fs-seen`, `fs-refused`, `cc-matched`, `cc-mismatch`, `commit-match`, `dc-matched`, `dc-mismatch`, `dom-commit-match` |

- **Constraints carried into §3:** the order of the hashing steps behind
  `E206` step 2; `CommitSt` kept; the scope equality fixed per regime and
  the fifth case's two homes; the entries carried by the refused verdict; the
  lengths tested before the fold; `commit-check` over the stream; the exit
  pair, the parse over `Wire` alone; the handed entries checked; `commit-sight`
  exported until `N54`; the prefixed constructors.
- **Refusals:** one, reported. The census refuses `dom-commit-parse`'s
  keyed-name argument (`docs/arcs/parts/crypto-primitives-K50.md:550-551`):
  a receive exit's domain holds no indexed type, so the parse takes `Wire`
  and an erased `i`, `E244`'s form, and the argument constrained nothing
  `wire-duplex-out` does not already hand any caller. Every other constraint
  keeps Shape A, S1 and the first-sight rule as the design and its audit
  settle them. The census also replaces one export's result type and keeps
  its role, the one reader of the regime.
  `docs/arcs/parts/crypto-primitives-K50.md:438-444` and `:550-551` owe both
  (§5).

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

**The order across elements.** The hash path's checked order is the 25 rows
of `docs/elements/specs/E206-keccak-sponge-SPEC.md:1204-1228`, in one line at
`:1230-1234` there: `E207` 1, 2; `E245`; `E176` 1; `E252`; `E315`'s rest,
`E328`, `E331` (`N53`); `N54`; `E243`; `E214` 1a; `E206` 0; (`E214` 1b,
`E216` 1, `E214` 2); `E247`; `E248` 2 to 4; `E212` 1; `E250`; `E205` 1N to
5; `E251`; `N91`; `records/author-calls.md:831` ruled; `E206` 1, 3, 2, 4, 5;
`E216` 2; `E214` 3 on. The order `:1051-1055` there gives was found not to
build by the same SPEC's re-audit (`:1183-1184`). This element's steps sit
in the checked order so, by its row numbers:

| step | imports from the hash | waits on `N53`, `N54`, `N91` | place |
|---|---|---|---|
| 1, the seam carrier and the verdict body | nothing | none | any time after memopts, row 1 included |
| 2, `first-sight` at the seam | nothing | none of its own | after `E217` step 1, `E385` step 2 and the mark module's scope export (§5). `E217` step 1 rests on `E214` step 1a, row 9, which `E214`'s CP-109 revisit puts on `prelude/prelude` alone (§2), so step 2 can land from row 1 on once those three exist |
| 3, the keep on `commit` | nothing | `N54`, `N53` | from row 7, when `N54` lands after `N53` at row 6; before step 4, which rests on them through `E206` step 1 at row 20 |
| 4, the seam's hashing | `E206` step 3's `initialize`, `absorb`, `pad-tail`, `squeeze`, `end`; `E206` step 2's `digest` | all three, through `E206` step 1 | after row 22, `E206` step 2, which itself follows rows 19 to 21; the R11 pin committed (§4); beside `E217` step 2, which waits on the same `digest` (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:201-206`) |
| 5, the domain carrier | nothing | `N54`, `N53` through `E214` 1b and `E244` step 3 | after step 3 here and `E244` step 3 (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:192-193`), which the checked order does not place: it rests on its own step 1, `E207`, `E212` step 1 and `E214` steps 1 and 2 (rows 1, 14 and 11), and step 5 lands wherever `E244`'s SPEC puts that step |
| 6, the in-domain hashing | as step 4 | all three, through step 4 | after steps 4 and 5 |
| 7, `dom-first-sight` | nothing | none of its own | after step 5 and `shrednet/SN32`'s keyed record with its scope export |

**The earliest point.** Step 1 rests on no step of the hash path and lands
first. The first step that hashes is step 4, and `E206` step 2 is the
earliest point it can land, since `digest` is that step's and the streamed
entries are step 3's, built before it. At that point this element and
`E217` step 2 are the hash's first two consumers, and `E217`'s row 2 reads
step 4's `commit-of` (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:256`).

**The window.** Steps 1 and 2 can land before step 3. In that window a name
handed where a commitment is required fails to load
(`docs/arcs/parts/crypto-primitives-K50.md:99`; row R7), `commit-parse`
gives a commitment from exactly 64 bytes alone (R1), and the body's verdict
holds over what it is handed (R5, R8). What a `Commit` guarantees there, each
limit with its end:

| door | measured | what follows | closed by |
|---|---|---|---|
| `commit` built by an importer over bytes of any length (GAP-28) | probe 1's root builds `commit` directly; design probe 3 built `dom-commit` the same way (`docs/arcs/parts/crypto-primitives-K50.md:788`) | a forged `Commit` of another width equals nothing, itself included, and no read leaves its string (R3); a log holding one refuses every later record under its name, the same record included, a refusal that fails closed | step 3: `N54` keeps `commit` |
| a module later in the blob naming `commit` with no import (PRB-112) | by construction, `docs/elements/specs/E206-keccak-sponge-SPEC.md:263-266` measured the class | as the row above | step 3: `N53` (`E331`) scopes names by import |
| a `Commit` built from a name's bytes | by reading: `commit` over `seam-name-bytes` gives a 24 B value; `commit-parse` over any 64 bytes gives a `Commit` | the 24 B value is the first row's case. Any 64 bytes parse, a name's bytes repeated or another regime's included, since a parsed commitment carries no provenance (`docs/arcs/parts/crypto-primitives-K50.md:573`) | the constructor half at step 3; the parse half never, by design: only `Matched`, from step 4, binds a commitment to a value |
| `commit-sight` called with a caller's own equalities | exported, since every def is (§2, hidden defs) | that caller's verdict decides by its equality; `first-sight`'s callers get the module's | step 3, if `N54`'s export form narrows a def; otherwise a stated limit owed to `N54`'s design (§5) |

So in the window "a `Commit` is 64 bytes" holds only for a value from
`commit-parse`. No `Matched` exists, so nothing claims a binding of publisher
to content. No consumer lands in the window: `K42` and `K65` are `status:
blocked` (`docs/arcs/parts/crypto-primitives-K50.md:450-451`), `shrednet/SN33`
is an open row, and `E217`'s row 2 reads step 4's `commit-of`. A consumer
that lands before step 3 takes its `Commit` from `commit-parse` alone and
claims no width for any other. From step 3 on, every constructor of this module is kept from the
commit that declares it: steps 4 to 7 rest on `N54` and `N53` already, so
no commit holds `commit-st`, `commit-match`, `dom-commit` or
`dom-commit-match` exported, the order `E206` step 0 holds for `b32`
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:978-984`).

**The guarantee line.** `commit-guar`, a def typed `(List KeyGuar)` holding
`nil`, `E214` step 4's form
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:240-245`),
with a comment that no key enters the module and that `(DomCommit i)`'s index
is read off the value's keyed name at `dom-commit-of` and named by the
receiver at `dom-commit-parse`. It enters at the first step that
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
  read for `dom-commit-parse`: a def from an erased `i` and `Wire` to
  `Maybe` of an indexed output counts as the receive exit, as `E244`'s
  `wire-duplex-out` does; and its reading of `dom-commit-eq` and
  `dom-first-sight` is taken as it reads `duplex-out-eq` (§2, the census).
  If either differs, stop and report: C6's expected row is then a revisit of
  this SPEC.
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
  (data SightEntry ((N (type 0)) (S (type 0)) (C (type 0))) (sight-entry (n N) (s S) (c C)))
  (data Sight ((N (type 0)) (S (type 0)) (C (type 0)))
    (fs-recorded) (fs-seen) (fs-refused (held (SightEntry N S C)) (got (SightEntry N S C))))
  (def commit-sight (-> (0 N (type 0)) (0 S (type 0)) (0 C (type 0))
                        (-> N N Bool) (-> S S Bool) (-> C C Bool)
                        (SightEntry N S C) (Maybe (SightEntry N S C)) (List (SightEntry N S C))
                        (Sight N S C)) …)
  ```
  The entry is generic in its commitment, so an in-domain entry holds a
  `(DomCommit i)` and the body never turns one regime's commitment into the
  other's; the regime entry passes `commit-eq` or `dom-commit-eq` (SPEC audit
  probe 8, exit 255 at both). `commit-sight` takes the incoming entry, the
  entry the log holds under its name and the entries it holds under its
  commitment. It first drops a by-name entry whose name differs from the
  incoming one and every by-commitment entry whose commitment differs. Then a held name with another commitment is `fs-refused`; a
  held commitment under another name at an equal scope is `fs-refused`; a
  held commitment under another name at another scope refuses nothing; the
  exact pair held is `fs-seen`; nothing held is `fs-recorded`. `fs-refused`
  carries the held entry and the incoming one. The body is the SPEC audit's
  probe 8, probe 1's with the two drops and the commitment's equality passed
  in. Exported: every def, since nothing
  narrows a def before `N54` (§2): `Commit` as a type, `commit-parse`,
  `commit-bytes`, `commit-eq`, `SightEntry` and `Sight` with their
  constructors, and `commit-sight`, until step 3 narrows it.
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
  `first-sight (-> (0 l CryptoForm) (SightEntry SeamName (Mark l) Commit)
  (Maybe (SightEntry SeamName (Mark l) Commit)) (List (SightEntry SeamName
  (Mark l) Commit)) (Sight SeamName (Mark l) Commit))` calls `commit-sight`
  with `seam-name-eq`
  (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:159`), the
  mark module's scope equality over `alg` and `chunk` (§5), and `commit-eq`. The scope is
  fixed here, so no caller of `first-sight` supplies the equality that
  decides a refusal. `commit-sight` stays exported until step 3 (the
  window). `commit-guar` enters here if step 1 lacked it.
- **Gate rows:** R7; R8 cases 1 to 4. R8's fifth case lands when `SN32`
  gives the mark a second `alg` or `chunk` arm; until then it is pinned
  `waits: SN32`. R5's fifth case convicts the scope mutant over the body and
  covers no seam wiring: with one `alg` and one `chunk`, the mark module's
  scope equality answers true on every pair, so a wiring that answers true
  is equivalent at the seam until `SN32`, and nothing before R8's fifth case
  checks it.
- **Rests on:** step 1; `E217` step 1; `E385` step 2; the scope export (§5).
  Needs none of `N53`, `N54`, `N91` itself.
- **Size:** S, about 10 module lines and 50 judge lines, two negative
  fixtures.

### Step 3: the keep on `commit`
- **Target:** `lib/crypto/commit.chiral`; the gate.
- **Change:** `commit` kept in `N54`'s form; `Commit` stays exported as a
  type; `commit-sight` leaves the exports in `N54`'s export form, if that
  form narrows a def. R3's fixture, which builds `commit` from outside the
  module, now fails to load and becomes R9's first negative. Every R9
  negative and every `M-export` mutant is spelled in `N54`'s form, which has
  no design (`docs/arcs/enforcement-arc.md:608`), as `E206`'s row 7g is
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:1270-1274`).
- **Gate rows:** R9 for `commit` and `commit-sight`. R3 retires here; its mutant, the length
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
    at quantity 1 and the expected `Commit`, ends the state by calling
    `commit-end`, the module's one squeeze, and returns `cc-matched` on
    `commit-eq`, else `cc-mismatch`. A caller holding the whole value runs
    `commit-absorb` once.
  - No entry takes a `DigestUse`, a capacity, a rate, a suffix or a round
    count.
- **Gate rows:** R10, R11, R12, R13, R14, R15; R6 grows to
  `commit-parse`, `commit-of` and `commit-end` for `Commit` and
  `commit-check` alone for `Matched`; R9 grows to `commit-st` and
  `commit-match`.
- **Rests on:** steps 1 and 3; `E206` steps 1, 3 and 2 built (so `N53`,
  `N54`, `N91` and `records/author-calls.md:831`); `E207` step 1; `E212`
  step 1; `E248` steps 1 and 4 for the pin reader the judge uses; the R11
  pin committed (§4), which needs no build and lands in any commit before
  this one. No step claims a commitment's bytes before R11 runs.
- **Size:** M, about 40 module lines, 150 judge lines, four fixtures.

### Step 5: the domain carrier
- **Target:** `lib/crypto/commit.chiral`; the gate.
- **Change:** imports `crypto/keyix` and `crypto/keyak`.
  - `(data DomCommit ((i KeyIx)) (dom-commit (db Bytes)))`, constructor kept
    from this commit.
  - The receive exit `dom-commit-parse (-> (0 i KeyIx) Wire (Maybe
    (DomCommit i)))`: `some` at 64 B of `wire-bytes`, `none` at every other
    length, no byte read. The receiver names `i`, as at `wire-duplex-out`
    (§2, the census; SPEC audit probe 4).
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
- **Change:** `dom-first-sight`, generic in `i`, over entries `(SightEntry
  (DuplexOut i x-name) S (DomCommit i))` with `S` `SN32`'s keyed record,
  calls `commit-sight` with `duplex-out-eq`
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:756-757`),
  the scope equality that record exports over its `alg` and `chunk` (§5),
  and `dom-commit-eq`; the scope is fixed here as at the seam. Probe 8 ran
  the body at a concrete index; the call generic in `i` is unmeasured and is
  measured in this step's commit.
- **Gate rows:** R20; C6 reads `dom-first-sight` as §2's census row says.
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
  and R20's fifth cases included once `SN32` lands its second arm), and each
  of the 42 mutants below reds exactly its pinned set.

**No row passes on zero cases.** Each row prints its case count, and the
judge reds a row whose count is below its pinned floor: R10 at the
byte-aligned records the pin holds (256 by
`docs/arcs/parts/crypto-primitives-K4.md:293`, read as measured), every other
row at the count its table cell states.

**A refusal row pins its diagnostic.** R7, R9, R15 and R17 each read the
load diagnostic of every negative fixture and red on any other: `checked
against a different data type` where one record stands for another (design
probe 2 of 2026-10-04 and probe 1 of its audit, `docs/arcs/parts/crypto-primitives-K50.md:99`,
`:786`), `type mismatch` where one index stands for another (SPEC audit
probe 5), and `N54`'s diagnostic for R9, read when it lands. A negative
that fails to load for another reason passes nothing: under M-noindex the
`ia` against `ib` fixture still fails, with `wrong number of type
parameters` (SPEC audit probe 6), and only the pinned diagnostic reds it.
Each twin loads and runs.

**The values.** Every fixture value of n bytes is the counting value: byte
k is k mod 256. R11's pin, R13 and R14 use it.

**Red sets move as rows land.** Each step's commit re-runs every mutant
already landed and re-pins a red set its new rows grow: M-name-only reds R5
case 4 at step 1, R8 case 4 from step 2 and R20 case 4 from step 7, and
M-cmp24 reds R19 from step 6. The table gives the set after step 7.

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
   (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:255`). R10's
   first link shares any fault in `E207`'s encoder, since `commit-of` and
   `digest` both read it. Its second link does not: check 6 writes the
   label's bytes as literals and reds on that fault in `E206`'s phase, whose
   verdict R10 reads from the suite's run over the tree as committed.
2. **Values minted by an independent implementation and pinned (R11).**
   Eight values of the counting value, at lengths chosen against SHAKE256's
   136 B rate with the label's 4 B in front and at least one pad byte after:

   | value | absorbed | the case |
   |---|---|---|
   | 0 B | 4 B | the empty value |
   | 1 B | 5 B | one byte |
   | 131 B | 135 B | one less than the rate: the last value whose pad fits its block, as one byte |
   | 132 B | 136 B | the rate: the data fills a block, the pad takes a block of its own |
   | 133 B | 137 B | one more than the rate |
   | 136 B | 140 B | the bare message's rate, no edge once the label is in front |
   | 268 B | 272 B | two rates exactly, a third block of pad |
   | 1000 B | 1004 B | eight blocks; the longest byte-aligned `KATSHAKE256` message is 255 B, two blocks with the label |

   Each expected value is SHAKE256 of `00 02 02 00 || m` read to 64 bytes
   by OpenSSL 3.0.20, `openssl dgst -shake256 -xoflen 64` over the label's
   four bytes and the value. The label's bytes are `E207`'s for `g-commit`
   (§2). The SPEC audit checked the tool and minted no value: over the empty
   input the command printed `KATSHAKE256`'s `Len = 0` answer to 64 bytes,
   byte for byte (`.planning/sources/KATSHAKE256.txt:3-5`). **The pin**
   goes under `.planning/sources/`, `E253`'s form for its minted blocks
   (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:383`,
   `:387-388`, `:488-492`): a `.txt` of eight lines, each the value's length
   and its 64 bytes in hex, and a `.meta` naming OpenSSL's version, the mint
   date, the counting value, the label's bytes, the command, and the check
   run before minting, the command over the bare `Len = 0` and longest
   byte-aligned `KATSHAKE256` messages reproducing their first 64 bytes, with
   the `sha256` line every `.meta` carries. Step 4 waits on the pin.
   R11's expected side is computed by no code in this tree, and it reaches
   what R10 does not: values past every `KATSHAKE256` length, and the whole
   composition run by another implementation. Under M-enc over this phase's
   scratch `lib/`, R11 alone reds here, since R10 reads `E206`'s verdict
   from the suite's run.

**The rows.**

| row | what it runs | lands at step | cases |
|---|---|---|---|
| R1, the seam parse | `commit-parse` gives `none` at 0, 63, 65, 128 and 4096 B and `some` at 64; on the 64, `commit-bytes` returns the same 64 bytes | 1 | 6 |
| R2, the compare | `commit-eq` over parsed commitments: equal gives true; differing only at byte 0, 23, 24 and 63 each gives false | 1 | 5 |
| R3, the width in the window | a fixture builds `commit` over 10 B and over 63 B, each bound once by a `let`; each equals nothing, the same bound value included, and a parsed 64 B commitment. The self case is the one M-guard reds: a top-level def is evaluated at each use, and two evaluations read past their ends into each other's bytes (SPEC audit probes 1 and 3) | 1, retires at 3 | 4 |
| R4, the compare's form | read from the file, `E244` row 19's census half (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:780`): `commit-eq`'s body compares the two lengths with 64 and calls `commit-fold`; `commit-fold`'s body holds exactly one `cond`, whose test reads the index against 64 alone, whose recursive arm calls the fold with the accumulator `bor`ed with one `bxor` of the two bytes and holds no `cond`, `case`, equality or `Bool` literal, and whose other arm is the one test of the accumulator against 0; from step 5 `dom-commit-eq` has `commit-eq`'s body over `DomCommit` | 1, grows at 5 | 2, then 3 |
| R5, the verdict body | `commit-sight` over a fixture name of one `I64` and a fixture scope of two arms: nothing held, `fs-recorded`; the pair held, `fs-seen`; the name held with a commitment differing only at byte 63, `fs-refused`; the commitment held under another name at the same scope, `fs-refused`; the commitment held under another name at the other scope, `fs-recorded`; each `fs-refused` carries the held entry first and the incoming second; a by-name entry handed under another name with the same commitment, `fs-recorded`; a by-commitment entry handed with a commitment differing only at byte 63, `fs-recorded` (SPEC audit probe 7) | 1 | 9 |
| R6, the builders | a signature walk over the module's file finds exactly the defs whose result holds `Commit` (`commit-parse` at 1; with `commit-of`, `commit-end` and the reader `matched-commit` from 4), `Matched` (`commit-check` through `CommitChecked`, from 4), `(DomCommit i)` (`dom-commit-parse` at 5; with `dom-commit-of`, `dom-commit-end` and `dom-matched-commit` from 6), `(DomMatched i)` (`dom-commit-check`, from 6), the check 9 of `docs/arcs/parts/crypto-primitives-K50.md:616-621` with the two readers the design's list left out | 1, grows at 4, 5, 6 | one per type present |
| R7, the two types | a `SeamName` handed where `Commit` is required fails to load, and a `Commit` where `SeamName` is required; each twin loads | 2 | 4 |
| R8, first-sight at the seam | R5's first four cases over `SeamName` and marks; the fifth at another `alg` or `chunk` | 2; fifth case with `SN32` | 4, then 5 |
| R9, the keep | an importer builds the constructor and fails to load; a module later in the blob importing neither does the same; an importer cases the value open and fails, for `commit` (3), `commit-st` and `commit-match` (4), `dom-commit` (5), `dom-commit-match` (6); from step 3, an importer calling `commit-sight` fails, if `N54`'s form narrows a def (§3, step 3) | 3, grows | 3 per constructor, and 1 |
| R10, through the label | `commit-of m` equals `digest g-commit m` over every byte-aligned `KATSHAKE256` message, and `E206`'s check 6 at `g-commit` reads `ok` | 4 | 256 plus 1 |
| R11, the minted pin | `commit-of` over the eight values equals the pinned 64 bytes | 4 | 8 |
| R12, the width | `commit-bytes` of every `commit-of` and `commit-end` result in R10, R13 and R14 is 64 B, equal to `digest-bits g-commit` over 8 read by the fixture | 4 | every result |
| R13, streamed against one-shot | a 300 B value cut in two at 0, 1, 131, 132, 133, 136, 268, 299 and 300; in three at 1 and 132; in 300 one-byte pieces: `commit-end` after the pieces equals `commit-of`; from step 6 the same with `dom-commit-end` against `dom-commit-of` | 4, grows at 6 | 11, then 22 |
| R14, the check | over a 300 B value, `commit-check` gives `cc-matched` whose `matched-commit` equals the expected commitment, `commit-of` of the value; one flipped byte at 0 and at the last, the last byte dropped, one byte appended, and the expected `Commit` altered only at byte 63 each give `cc-mismatch` | 4 | 6 |
| R15, no parameter | a fixture handing `commit-start` or `commit-of` a `DigestUse`, a capacity, a rate, a suffix or a round count fails to load; each twin loads (requirement 2, `docs/arcs/crypto-primitives-arc.md:102-106`) | 4 | 10 |
| R16, the domain parse | `dom-commit-parse` gives `none` at 0, 63, 65 and 4096 B and `some` at 64; read back through `dom-commit-wire` and `wire-bytes`, the same 64 bytes | 5 | 5 |
| R17, the regimes | a `(DomCommit i)` where `Commit` is required fails to load, and the reverse; a `(DomCommit ia)` where `(DomCommit ib)` is required fails to load; each twin loads | 5 | 6 |
| R18, the domain compare | R2's cases over `dom-commit-eq` | 5 | 5 |
| C6, the census | `E214`'s census prints `crypto/commit` with arms `empty`, the send exit `dom-commit-wire` and the receive exit `dom-commit-parse`; `dom-commit-eq` and, from step 7, `dom-first-sight` print as the census reads `duplex-out-eq` and a verdict over indexed outputs, `E214`'s reading (§2, §5) | 5, grows at 7 | 1 |
| R19, the in-domain check | `dom-commit-of` over one value and a keyed name gives bytes, through the send exit, equal to `commit-of`'s over the same value (one function, `docs/arcs/parts/crypto-primitives-K50.md:821-830`); `dom-commit-check` gives `dc-matched`, and R14's five mismatch cases give `dc-mismatch` | 6 | 7 |
| R20, first-sight in a domain | R5's first four cases over `(DuplexOut i x-name)` names and `SN32`'s scope; the fifth once `SN32` carries a second arm | 7 | 4, then 5 |

**The mutants,** each run in its step's commit and its red set pinned as
measured. "Run" names the probe that measured it; the rest are predicted.

| mutant | edit | predicted red | step | run |
|---|---|---|---|---|
| M-parse-any | `commit-parse`'s length test dropped | R1 | 1 | writer's probe 4 |
| M-parse-prefix | `commit-parse` accepts at least 64 and keeps the first 64 | R1 (65, 128, 4096) | 1 | |
| M-cmp24 | `commit-fold` stops at byte 24 | R2 (24, 63), R5 cases 3 and 9, R8 case 3, R14 (byte 63), R18, R19 (byte 63), R20 case 3 | 1 | writer's probe 2 |
| M-cmp63 | `commit-fold` stops at byte 63 | as M-cmp24, R2 at 63 alone | 1 | writer's probe 5 |
| M-cmp-from1 | `commit-fold` starts at byte 1 | R2 (byte 0), R18 (byte 0) | 1 | |
| M-self | `commit-eq` folds its first operand against itself | R2 (four differing cases), R5 cases 3 and 9, R8 case 3, R14 (five mismatch cases) | 1 | audit probe 1 |
| M-len-only | `commit-eq` tests both lengths and calls no fold | as M-self | 1 | audit probe 1 |
| M-guard | `commit-eq`'s length tests dropped | R3 (each value against the same bound value) | 1; equivalent from step 3 | audit probes 1 and 3 |
| M-early | `commit-fold`'s recursive arm cases each byte pair and returns false at the first that differs | R4 alone | 1 | |
| M-dom-own | `dom-commit-eq` given an early-exit compare of its own | R4 | 5 | |
| M-name-only | `commit-sight`'s commitment direction dropped | R5 case 4, R8 case 4, R20 case 4 | 1 | |
| M-commit-only | `commit-sight`'s name direction dropped | R5 case 3, R8 case 3, R20 case 3 | 1 | |
| M-last-writer | a held name with another commitment gives `fs-recorded` | R5 case 3, R8 case 3, R20 case 3 | 1 | |
| M-noscope | the body's scope compare answers true | R5 case 5 | 1 | writer's probe 3 |
| M-carry | `fs-refused` carries the incoming entry twice | R5's two carry cases | 1 | |
| M-trust-name | the by-name entry's name check dropped | R5 case 8 (`fs-seen`) | 1 | audit probe 7 |
| M-trust-commit | the by-commitment entries' commitment check dropped | R5 case 9 (`fs-refused`) | 1 | audit probe 7 |
| M-fourth | a def `(-> Bytes Commit)` added | R6 | 1 | |
| M-widen | R7's `Commit`-required site widened to a binder of its own arrow, `E217`'s M4 form (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:258`) | R7 | 2 | |
| M-neq-true | `first-sight` wired with a name equality answering true | R8 case 4 | 2 | |
| M-scope-false | `first-sight` wired with a scope equality answering false | R8 case 4 | 2 | |
| M-export-commit | `commit` exported, in `N54`'s form | R9 | 3 | |
| M-export-sight | `commit-sight` exported, in `N54`'s form, if that form narrows a def | R9 | 3 | |
| M-export-st | `commit-st` exported | R9 | 4 | |
| M-export-match | `commit-match` exported | R9 | 4 | |
| M-export-dom | `dom-commit` exported | R9 | 5 | |
| M-export-dmatch | `dom-commit-match` exported | R9 | 6 | |
| M-label | `g-log-link` in place of `g-commit` in `commit-of` and `commit-start`: another tag at the same 512 bits, so the width holds and the squeeze stays inside `L(u)` | R10, R11 | 4 | |
| M-enc | `E207`'s `left-encode` digits low first, over the scratch `lib/crypto/domain.chiral` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:368`) | R11 alone in this phase | 4 | |
| M-sq32 | `commit-end` squeezes 32 bytes | R12, R13, R14 (`commit-check` ends through `commit-end`) | 4 | |
| M-restart | `commit-absorb` runs its state through `pad-tail`, a squeeze of `commit-width` bytes and the closing entry, drops the bytes, and absorbs the piece into a fresh `initialize g-commit`, so every linear state is consumed and the module loads | R13 at every cut with a non-empty earlier piece | 4 | |
| M-st-label | `commit-start` at `g-log-link`, `commit-of` untouched | R13, R14 | 4 | |
| M-norecompute | `commit-check` ends the state through `commit-end` and gives `cc-matched` over the expected `Commit` with no compare | R14 | 4 | |
| M-param | `commit-start` takes `(w u DigestUse)` and initializes at it | R15 (the negative loads, the twin fails), and every row whose fixture calls `commit-start` with none, which then fails to load: R12, R13, R14 as the fixtures fall | 4 | |
| M-dparse-any | `dom-commit-parse`'s length test dropped | R16 | 5 | |
| M-widen-dom | R17's `Commit`-required site widened to a binder | R17 | 5 | |
| M-noindex | `DomCommit`'s index dropped, one `edit` over its declaration and every `(DomCommit i)` in the module | R17 by its pinned diagnostic (the `ia` against `ib` negative fails with another), every twin and fixture spelling `(DomCommit …)` with an argument | 5 | audit probe 6 |
| M-guar | `commit-guar` deleted | C6 | 5 | |
| M-second-exit | a second def from `Wire` to `(Maybe (DomCommit i))` | C6, R6 | 5 | |
| M-dom-label | `dom-commit-of` at `g-log-link` | R13 (the `dom-commit-end` half), R19 | 6 | |
| M-dom-norecompute | `dom-commit-check` gives `dc-matched` with no compare | R19 | 6 | |
| M-dneq-true | `dom-first-sight` wired with a name equality answering true | R20 case 4 | 7 | |

Forty-two mutants on twenty rows and C6. Ten were run in probe form: four
by the SPEC writer's probes 2 to 5 against probe 1's root at `8378b2af`,
six by the SPEC audit's probes 1, 3, 6 and 7; probe 7 ran M-trust-name and
M-trust-commit in one body, and each case reaches one check alone, since
case 8 hands no by-commitment entry and case 9 no by-name entry. The other
thirty-two are predicted. M-guard has a fixture from step 1 to step 3 alone,
and is recorded equivalent after. The `M-export` mutants and R9 are spelled
in `N54`'s form, unknown until its design. M-label and M-st-label sit at
`g-log-link` because a `g-seam-name` state is bounded to 24 B, and how the
product `squeeze` refuses a read past `L(u)` is unwritten
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:403`), so their red sets
would rest on it. R8's and R20's fifth cases carry no mutant of their own:
M-noscope convicts the body they share, and the seam's wiring waits on
`SN32` (§3, step 2). R18 has none of its own: the shared fold's M-cmp24,
M-cmp63 and M-cmp-from1 red it, and M-dom-own reds R4 for a compare that
leaves the fold.

**Waits on rows outside this SPEC.** R4 and R6 read the module's file
directly, the form of `E206`'s row 7f (`docs/elements/specs/E206-keccak-sponge-SPEC.md:374`),
so PRB-235 reaches neither. C6 is `E214`'s row and carries whatever wait
that row carries when it lands, and its reading of `dom-commit-eq` and
`dom-first-sight` (§2). R8's and R20's fifth cases wait on `SN32`; until
they run, nothing here covers the seam's or the domain's scope wiring, and
no count above counts it covered. R10's second link is `E206`'s check 6,
which lands at `E206` step 3.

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
    module; `first-sight` (step 2) waits on it. Owner: `E385`'s SPEC, whose
    module holds the arms today; `shrednet/SN32` carries the export when it
    replaces them.
  - `docs/arcs/shrednet-arc.md:200`: `SN32`'s keyed record exports the same
    equality for the in-domain `alg` and `chunk`; `dom-first-sight` (step 7)
    waits on it.
  - `docs/arcs/parts/crypto-primitives-K50.md:438-444` and `:550-551`: the
    export list reads `dom-commit-wire`, the send exit, for
    `dom-commit-bytes`, and `dom-commit-parse` over an erased `i` and `Wire`
    alone, by `E214`'s exit rule (§2, the refusal); the check 9 list at
    `:616-621` gains the readers `matched-commit` and `dom-matched-commit`.
  - `docs/arcs/parts/crypto-primitives-K42.md:260`: `first-sight`'s inputs
    are an entry of name, scope and commitment per record, the entry held
    under the name and every entry held under the commitment; the body drops
    a handed entry that does not match, and the lookups' completeness is the
    log's; `fs-refused` carries two entries, and the log keeps each beside
    its signed record.
  - `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:624-640`:
    C6's table gains `crypto/commit` (arms `empty`, `dom-commit-wire`,
    `dom-commit-parse`), entered by whichever of this SPEC's step 5 and
    `E214` step 5 lands second; and one stated reading, for this module and
    `crypto/keyak` alike, of a `Bool` from two indexed outputs with no key
    (`dom-commit-eq`, `duplex-out-eq`) and of a verdict record whose
    arguments hold indexed types (`dom-first-sight`), under the opener and
    result rules at `:268-271` and `:311-316`.
  - `docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:255`: M1b's
    red set {1b} holds only if 1b re-runs `E206`'s check 6 over the
    mutant's scratch `lib/`; read by name from `E206`'s phase, as
    `:219-222` there and R10 here read it, 1b stays green under M1b and
    `E206`'s own phase reds.
  - `.planning/sources/`: the R11 pin and its `.meta`, as §4 lists them,
    committed before step 4.
  - The design's own list at `docs/arcs/parts/crypto-primitives-K50.md:873-891`
    stands, `K54`'s sites at `docs/arcs/crypto-primitives-arc.md:1205` among
    them.
- **Prior art.** The witness's record-and-refuse is FD-72 surface 9
  (`records/findings.md:2760`, RFC9162:2603, AUTLOGW), and compare on arrival
  reaching only a name the receiver holds is GHSHA1DC:157-158 through FD-253,
  both carried from the design. The SPEC's own forks lean on the tree: the
  comparator passed to a generic def is prelude's (`lib/prelude/set.chiral:17`);
  the exit pair, the receive exit over `Wire` alone and the compare's census
  form are `E244`'s; the minted pin is `E253`'s, which also checked its
  command against a published vector before minting. A full-width compare on a public digest stays unpinned, as
  `docs/arcs/parts/crypto-primitives-K50.md:658-659` says. No query ran.
- **Related:** [[arcs/parts/crypto-primitives-K50]],
  [[arcs/crypto-primitives-arc]], `E206`, `E207`, `E208`, `E212`, `E214`,
  `E217`, `E244`, `E253`, `E331`, `E385`; rows `K28`, `K42`, `K54`, `K68`,
  `shrednet/SN17`, `SN32`, `enforcement/N53`, `N54`, `N91`.

Every `E#` named here is already minted.

## 6. SPEC audit, 2026-11-23

Bundle: `python3 tools/pack/pack.py E417 --audit spec`. The whole SPEC was
read against its design (`docs/arcs/parts/crypto-primitives-K50.md`,
`audited`), the hash SPEC's checked order and the census it lands under.
**Verdict PASS, 26 fixes**, each made in place. No author fork. `status:
audited`.

**The probes,** each in this run's scratch folder `e417-audit/`, run by
`CHIRALITY_CONTAIN_MB=512 timeout 60 bin/chirality run`, one at a time.

| probe | form | result |
|---|---|---|
| probe 1 | the compare with both lengths tested, and three mutants beside it: the guard dropped, the first operand folded against itself, lengths alone; values from top-level defs | exits 56: the self and lengths-only compares answer true on commitments differing at byte 63; the guard-dropped compare answers false on a 10 B def against the same def |
| probe 2 | `bget` past the end of a fresh 10 B string, read twice at 10 and at 40 | exits 15: the reads agree and read 0 |
| probe 3 | probe 1's guard-dropped compare on one 10 B value bound by a `let` | exits 2: it answers true on the value against itself, the lengths-first compare false |
| probe 4 | `dom-commit-parse` over an erased `i` and `Wire` alone, called at two key terms, read at a site generic in `i` | exits 65 |
| probe 5 | a `(DomCommit (kd kr))` where `(DomCommit kr)` is required | `load: type mismatch` |
| probe 6 | M-noindex: the declaration's index dropped, a site still writing `(DomCommit kr)` | `load: DomCommit wrong number of type parameters (expected 0, actual 1)` |
| probe 7 | the verdict body dropping unmatched handed entries, beside the drafted body | exits 255: R5's five verdicts hold; the two handed-entry cases give `fs-recorded`; the drafted body gives `fs-seen` and `fs-refused` on them |
| probe 8 | the body generic in the commitment type, run over `Commit` and over `(DomCommit kr)` | exits 255 |

Beside the probes, the audit ran `openssl dgst -shake256 -xoflen 64` over the
empty input on OpenSSL 3.0.20: its 64 bytes equal `KATSHAKE256`'s `Len = 0`
answer. No R11 value was minted.

| # | check | fix |
|---|---|---|
| 1 | citation | §2 called `E207`'s SPEC `audited`; it reads `draft` after CP-108, which left `g-commit`'s line as audited. The label's bytes are now derived beside the citation: `left_encode(512)` is `02 02 00` |
| 2 | citation | step 2's place read `E214`'s step 1 as one step resting on `N54` and `N53`; CP-109 split it, 1a on the prelude alone, and owes this SPEC the change. §2, §3 and §5 follow it, and the owed line on the split is gone |
| 3 | code forces | `dom-commit-parse` took the keyed name beside `Wire`; a receive exit's domain holds no indexed type, so the extent held no receive exit. It takes `Wire` alone, `E244`'s form (probe 4), reported as a refusal of the design line, owed at `K50.md:550-551` |
| 4 | citation | C6 printed "named sites", reading `E244`'s named compare site for `K54` as a census verdict, against `E214`'s C6 row for `crypto/keyak`, which names no def. C6 now prints what `E214`'s rule gives, owed there as one reading for both modules |
| 5 | citation | the order across elements cited `E206`'s `:1051-1055`, which that SPEC's re-audit found does not build; replaced by its checked 25-row order, every step placed by row |
| 6 | gate | R11, the one row over independent bytes, landed "once pinned" while step 4 claimed the commitment's bytes. Step 4 now waits on the pin, which needs no build |
| 7 | gate | R11's lengths named no edge; each length now names its absorbed size and the edge it hits, the counting value is defined, and the pin's contents include a check of the command against two `KATSHAKE256` answers before minting, `E253`'s precedent |
| 8 | gate | R11 was called the only catch for an encoder fault. `E206`'s check 6 writes the label's bytes as literals and reds on it, and R10 reads that verdict; M-enc reds R11 alone within this phase's scratch `lib/`. `E217`'s M1b claims the opposite of the same reading (owed) |
| 9 | code forces | the body trusted the log's lookups: a by-name entry under another name read `fs-seen` and recorded nothing, and a by-commitment entry with another commitment produced a refusal, false evidence against an honest publisher (probe 7). The body drops both; R5 gains two cases; M-trust-name and M-trust-commit |
| 10 | code forces | `SightEntry` fixed its commitment as `Commit`, so `dom-first-sight` would have held a seam `Commit` for an in-domain value. The entry is generic in its commitment and each regime passes its compare (probe 8) |
| 11 | code forces | "`commit-sight` stops being exported" named a capability the tree lacks: every def is exported until `N54`'s form narrows one. It is a window row ending at step 3, with an R9 case and M-export-sight in `N54`'s form |
| 12 | window | the window named two doors; it now states a `Commit` from a name's bytes, a forged off-width `Commit`'s fail-closed effect on `first-sight`, the end of each, and that no consumer lands before step 3 |
| 13 | mutant | M-guard was predicted red on R3; on two evaluations of one def it reads green (probe 1). R3 binds each value once by a `let`, under which M-guard reds (probe 3) |
| 14 | gate | negative rows accepted any load failure; under M-noindex the `ia` against `ib` negative still fails, for another reason (probe 6). R7, R9, R15 and R17 pin their diagnostics (probes 5, 6) |
| 15 | mutant | R4's "branches on its index alone" stated no check M-early must fail; R4 is now `E244` row 19's census half, over `commit-fold` |
| 16 | mutant | no compare mutant read the wrong operand or the lengths alone; M-self and M-len-only added, run in probe 1 |
| 17 | mutant | M-label and M-st-label read a `g-seam-name` state to 64 B, past its 24 B bound, whose refusal `E206` leaves unwritten; both, and M-dom-label, now use `g-log-link`, another tag at 512 bits |
| 18 | mutant | M-restart ended an absorbing state through no entry that takes one; a linear state left unconsumed fails at load and convicts nothing. It now closes the old state through `pad-tail`, a squeeze and the closing entry |
| 19 | mutant | red sets: M-cmp-from1 reds R18 and leaves R14; M-second-exit reds R6; the 63-byte and operand mutants red R5 case 9; M-param fails every fixture calling `commit-start`; a set grows as later rows land, and each step re-pins |
| 20 | gate | R6's expected builders omitted `matched-commit` and `dom-matched-commit`, which return a commitment, so R6 would red on the true module |
| 21 | gate | `commit-check` ended "as `commit-end` does", so M-sq32's R14 rested on a second squeeze site; it calls `commit-end`, and M-norecompute consumes its state |
| 22 | gate | R5's fifth case convicts the body and covers no wiring; with one `alg` and one `chunk` the seam's scope equality answers true on every pair, so a true-wired seam is equivalent until `SN32`, stated and uncounted |
| 23 | residue | the scope export's owner read "`E385` or `SN32`"; it is `E385`'s SPEC, carried by `SN32` |
| 24 | citation | `te-fold` at `lib/crypto/poly1305.chiral:233-239` is `:230-236` |
| 25 | claim | the window said typed code "cannot" put a name at a commitment's place; it fails to load, R7 |
| 26 | citation | §2's probe 1 row described a lengths-first compare; probe 1 folds with no length test |

**The claim.** Every collision sentence was read against
`records/author-calls.md:825` (a). §1 states the fact, the bound with its
assumption, the refusal by construction within one log and at one reader,
and the partial taker's 2^96 against its publisher. No sentence says
"impossible", or "cannot" of a collision. The catalog row is unchanged and
says the fact, the bound and the refusal.

**The charter.**

1. **Citation truth.** Fixes 1, 2, 4, 5, 24, 26. The rest resolve:
   `records/author-calls.md:628`, `:638`, `:675`, `:825`, `:828`, `:831`;
   `records/findings.md:2760`, `:7002`; `docs/elements/catalog.md:848`;
   the design's lines this SPEC cites; `E206` `:144-145`, `:263-266`,
   `:278-281`, `:346`, `:368`, `:374`, `:381-398`, `:439-446`, `:978-998`,
   `:1025-1026`, `:1093-1099`; `E207` `:56`, `:96`, `:102-103`, `:108`;
   `E212` `:126`; `E214` `:174-175`, `:240-245`, `:266-280`; `E217` `:121`,
   `:155-159`, `:175-178`, `:201-206`, `:255-258`; `E244` `:192-193`,
   `:722-723`, `:756-760`; `E385` `:182-183`, `:193-194`; `E253` `:383`,
   `:387-388`, `:488-492`; `lib/prelude/set.chiral:17`,
   `lib/prelude/alist.chiral:15-16`.
2. **Code-forces honesty.** Fixes 3, 9, 10, 11; fix 3 is reported as a
   refusal of a design line and owed to the design.
3. **Plan sizing.** Eight steps, each one commit outside the compiler's
   closure. Step 4 gains the pin, a data commit with no build.
4. **Gate soundness.** Fixes 6 to 8 and 13 to 22. Twenty rows and C6;
   forty-two mutants, ten run in probe form, thirty-two predicted. Every row
   has a mutant that runs at its step, save R8's and R20's fifth cases,
   which wait on `SN32` and are stated uncovered until then, and C6, which
   is `E214`'s.
5. **Residue.** Every `E#` named is minted: `E176`, `E205`, `E206`, `E207`,
   `E208`, `E212`, `E214`, `E216`, `E217`, `E242`, `E243`, `E244`, `E245`,
   `E247`, `E248`, `E250`, `E251`, `E252`, `E253`, `E315`, `E328`, `E331`,
   `E385`. `N54` and `N91` are rows without designs.

**Prior art.** The audit's forks lean on the tree: the receive exit over
`Wire` alone is `E244`'s; the compare's census form is `E244` row 19's; a
minted pin checked against a published vector first is `E253`'s. The body's
checks on handed entries rest on no outside source. No query ran.

**Owed outside this file:** §5's list. Next step: implementation, after the
memopts track, from step 0.
