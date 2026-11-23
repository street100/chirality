---
element: E217
slug: mark-values-name-at-ruled
title: "**The mark's name: a value's seam name at the ruled 24 bytes, and a size no accepted byte passes**"
design: arcs/parts/crypto-primitives-K5.md
status: draft
updated: 2026-11-22
---

# E217 SPEC: **The mark's name: a value's seam name at the ruled 24 bytes, and a size no accepted byte passes**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K5.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**What this element is, since 2026-11-22.** The filename keeps the slug the
element minted under, when `E217` was the whole mark. The design's revisit
against `shrednet/SN39` (§7, `crypto-primitives-K5.md:343-516`, record `CP-86`)
rescoped it, and its DESIGN re-audit passed after 11 fixes (§8, `:518-640`).
`E217` is now the seam name alone: `SeamName`, `seam-name-of` over the
`g-seam-name` label, the parse that refuses every length but 24 B, the write
bound at the stated size, one verdict sum, and the seam check returning
`held`, `short`, `over` or `mismatch`. No key enters it. This SPEC was first
written before the rescope (`c7c28681`, `status: blocked`) and is rewritten in
place here.

**What left, and where it went** (design §7 item 1, `:361-377`):

| left `E217` | now |
|---|---|
| `SeamMark`, `SeamAlg`, `Chunk`, the mark-level maker and check | `E385`'s `(Mark l)`, `(MarkAlg l)`, `(Chunking l)`, `(MarkDigest l)`, `mark-of`, `mark-check` in `lib/protocol/shrednet/mark.chiral`; the seam arm, `chunked n` and `mark-check`'s body calling this element's seam check at `shrednet/SN32` (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:494`) |
| `(DomMark i)`, `DomAlg`, `K6`'s `(DomMark i b)`, the keyed check and its witness | the keyed record at `shrednet/SN32` (`docs/arcs/parts/shrednet-SN39.md:280-281`, `:303`), over `E244`'s `name`, this element's write bound and its verdict sum |
| `(KName i)`, `kname-of`, the keyed parse at 16 B, its two exits, its compare | `E244` step 3's `name` under `x-name` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:174-191`); the exits, the 16 B refusal, check 8 and a compare reading every byte are owed by a revisit of that SPEC (design `:376`, `:456-465`) |

The earlier plan's steps 3 to 5 and gate rows 3b, 6 and 8 left with them.
Its steps 1 and 2 held under the rescope and are carried below, re-cut so the
work that needs no hash lands apart from the work that does.

Under the author's standing order no crypto-lane step is implemented before
the memopts track finishes. This plan is for a later implement wave, and every
wait below is a wait.

## 1. Deliverable

- **After this runs:** `lib/crypto/mark.chiral` (`crypto/mark`) holds
  `SeamName`, made only by `seam-name-of` (SHAKE256 over
  `enc(g-seam-name) || m` read to 24 B, `E206`'s `digest` at `g-seam-name`) or
  by `seam-name-parse` at exactly 24 B; its byte reader and a plain compare;
  `accept-put`, the one entry by which bytes join an accepted value, each
  write's end refined `(>= 0) (<= size)`; one verdict sum `(NameVerdict W)`
  with arms `held`, `short`, `over`, `mismatch`; the seam witness `SeamHeld`;
  `seam-check` over a name, a size and the bytes received; and the guarantee
  line `mark-guar`, `nil`. A native judge on `E208`'s floor runs gate rows 1,
  2, 3a, 4, 5, 7 and 9 (§4), each with the mutant it convicts.
- **Chosen shape:** Shape A for the seam name (design §5, `:243-250`, and its
  §7 mark): `SeamName` is a record of its own beside `K50`'s `Commit` and
  beside `E244`'s output. `size` stays outside the digest and acceptance holds
  it (`:207-224`); no entry takes a length and the parse refuses every length
  but 24 (`:234-239`).
- **Non-goals:**
  - the mark record and everything in the table above;
  - the commitment, `commit-of` and `Commit` (`crypto-primitives/K50`), and
    the refusal of a seam name where a commitment is required, which is
    `K50`'s check (`docs/arcs/parts/crypto-primitives-K50.md:98-99`, P2);
  - the name-to-value store and the mark's wire form (`shrednet/SN17`,
    `E391`; design Q13, Q14 at `:280-281`);
  - `K48`'s generators: this element states the entry they emit through, and
    each generator's emitting through it is a condition on `K48` (`:217`);
  - a ceiling on a claimed size and the fetch it draws (`E391`;
    `shrednet/SN21`, `docs/banks/attack-position.md:569`);
  - constant time: the seam name is public, anyone computes it (Q13, `:280`;
    sweep row CWE 208, `:625`).

## 2. What the code forces

Read 2026-11-22 at `5e5c2c32`. Probes S1 to S6 compiled and run by
`bin/chirality run` under its default 1024 MB containment, sources in this
run's scratchpad. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| S1 | `(data NameVerdict ((W (type 0))) (held (w W)) (short) (over) (mismatch))` read at `SeamHeld`, a record over a `SeamName` and `Bytes`; `held`'s witness cased and its bytes read | lowers and runs, exit 52 (the expected `2 + 10 × 5`) |
| S2 | `(data Holder () (holder (n (KName kr))))`, a record field at a concrete data-term index | `load: data-group: unknown name kr` |
| S3 | a parse `some` at `(=i (blen b) 24)` over 24, 8 and 25 B | exit 1: 24 accepted, 8 and 25 refused |
| S4 | the bound typed `(=> (w n I64) (refine I64 (>= 0) (<= n)) I64)`, called from a `->` def under the guards | `load: effectful application at a pure seat (use => not ->)` |
| S5 | the bound typed `(-> (w n I64) (refine I64 (>= 0) (<= n)) I64)`, called from a `->` def at end 10, size 10, guarded `e >= 0` and `not (size < e)` | lowers and runs, exit 10 |
| S6 | S5 with the guards removed, end 40 against size 10 | `load: cannot prove refinement` |

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/crypto/mark.chiral` | a new module | absent; `lib/crypto/` holds `chacha`, `keccak-p`, `poly1305`, `prim`, `shamir`, `shamir-refresh` | agrees |
| `E206`'s entry for the seam name | `seam-name-of` is `E206`'s `digest` at `g-seam-name` (Q6 resolved by `records/author-calls.md:675`, `:273`) | `E206`'s SPEC is under revisit today. Its audited design gives `digest`, a fixed-length label and a message to the label's length of output, one shot over `start`, `absorb`, `finish`, `squeeze` (`docs/arcs/parts/crypto-primitives-K4.md:250`). It builds after `E205`, `E245`, `E251`, `E207`, `E212`, `E242` (built), `enforcement/N53` (`E331`), `enforcement/N54` and the importer refusal its Q17 names (`:348`, `:436`), which `enforcement/N91` holds since today (`docs/arcs/enforcement-arc.md:1698`) | constrains: `seam-name-of` calls `digest` alone and no step reaches `E206`'s state |
| the unlabelled root | check 1 compares against `E206`'s unlabelled SHAKE256 over `01 01 C0 \|\| m`, as `K23`'s rows do (design `:301-304`) | `K4` Q17 puts the root in a module whose importers are named, the sponge's module and the gate's fixture roots (`crypto-primitives-K4.md:436`). `K23` hands `E206` rows that run `g-seam-name` against the root (`docs/arcs/parts/crypto-primitives-K23.md:306-310`), and `K4`'s checks 1 to 7 carry no such row (`crypto-primitives-K4.md:290-300`) | constrains: row 1 splits. 1a needs only `digest`; 1b reaches the root only when the root module's importer list names this gate's fixture root, or `E206`'s gate carries `K23`'s row and 1b reads it there. Owed by the `E206` revisit (§5) |
| `g-seam-name` | `01 01 C0` (`:201-203`) | `E207` SPEC prints `g-seam-name` `1 1 192` (`docs/elements/specs/E207-domain-separator-SPEC.md:56`), one of twelve arms and sixteen strings (`:344`); `E212` SPEC holds 192 (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:127`) | agrees |
| the verdict sum | one sum over a witness type (design `:367`; §8 `:535`, `:558` spell it `(Verdict W)`) | S1 lowers. `Verdict` is defined at `lib/typing/kernel-core.chiral:39`, `lib/typing/totality.chiral:50` and `lib/lowering/tal/spec.chiral:50`, and the loader refuses a second definition of one name in a blob (`lib/evidence/blob-owner.chiral:23-27`) | constrains: the sum is `NameVerdict`. The arms `held`, `short`, `over`, `mismatch` are defined nowhere under `lib/` or `prog/` (grep, `5e5c2c32`) |
| the write bound | end `(refine I64 (>= 0) (<= n))`, bare-variable guards, pure (P5 to P7, P10, P11 at `:104-110`; effects none, `:259`) | S4: an `=>` bound is refused at a pure seat, so the earlier draft's `(=> (w n I64) …)` would not call from `seam-check`; S5 and S6 hold the bound at a `->` arrow with an unerased size | constrains: `accept-put` is `(-> (w n I64) …)`. The end is bound to a variable before its guard (P11) |
| a record field at a concrete data-term index | does not load (P4, `:103`) | S2: still refused after `E243` steps 1 and 2 (`aff047bc`, `e81a2950`), which give a def at a concrete type index | agrees, and no longer needed: `SeamName`, `SeamHeld` and `NameVerdict` hold no field at a concrete index |
| `E214`'s census | `crypto/mark` states the empty line and declares no indexed type (design `:368`, `:384-385`, §8 point 1 `:556-559`) | every `crypto/` module states a line, the empty one where no key enters (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:30`); the census reads every `crypto/` extent, the front end importing each `lib/crypto/*.chiral` so a new file is read unasked (`:259-261`, `:280-282`); exactly one `(List KeyGuar)` def per extent, its arms printed or `empty` (`:276-279`); an indexed type is a `data` whose first parameter's kind is `KeyIx` (`:262-264`), and only an extent declaring one owes exits (`:273-275`); C6 pins the tree's rows whole (`:289-294`) | constrains: `mark-guar` from the first commit; `NameVerdict`'s first parameter has kind `(type 0)`, so no exit is owed; whichever of step 1 and `E214` step 5 lands second adds `crypto/mark` to C6's expected rows, printing `empty` |
| the gate's file names | one native judge (`:299`) | `E385` takes `tools/test/mark.sh` and `prog/gate-mark.chiral` (phase 174, E385 SPEC `:27-28`); `tools/test/crypto-mark.sh` and `prog/gate-crypto-mark.chiral` are absent | constrains: this gate is `crypto-mark` |
| the compiler's closure | outside it | `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` prints 0 | agrees: no generation chain (§3 note) |
| `crypto/`'s import rule | imports from `crypto/` and `prelude/` | `ur-allowed` admits `prelude/`, `crypto/`, `capability/secret` (`lib/evidence/user-refusal.chiral:45-49`) | agrees: `crypto/mark` imports `prelude/prelude`, `crypto/keyguar`, `crypto/domain`, `crypto/keccak-sponge` |

- **Constraints carried into §3:** step 1 imports no hash; `seam-name-of`
  over `digest` alone; `accept-put` at a `->` arrow; the sum named
  `NameVerdict`; `mark-guar` from step 1; C6's row; the gate's file names;
  row 1 split at the root's reach.
- **Refusals:** none. The rescope closed the earlier draft's R1 and R2, and
  nothing the live files hold refuses Shape A for the seam name.

## 3. Change plan (ordered, commit-sized)

> Every step touches `lib/` or `prog/` and owes the build rule in
> [[working-discipline]]. `crypto/mark` and the gate sit outside the
> compiler's closure (§2), so the compiler's blob is unchanged and no
> generation chain runs. The executor re-counts the closure before each commit
> (`chirality_blob_file "lib:prog" prog/compiler.prog`, zero `crypto/`
> modules); a non-zero count puts the step under the full recipe, `C4` the
> stop. A comment-only edit counts.

**Which steps wait on `E206`.** Step 1 does not: the parse, the byte reader,
the compare, the verdict sum, the witness record, the write bound and the
guarantee line call no hash. Step 2 waits on `E206`, and row 1b in step 3
waits on its root's reach.

### Step 1: the seam name's type and parse, the verdict sum, the write bound, the line, the phase
- **Target:** new `lib/crypto/mark.chiral`; new `prog/gate-crypto-mark.chiral`
  and `tools/test/crypto-mark.sh`; fixtures under `tools/test/samples/e217/`;
  one `run_phase` line in `tools/test/run-tests.sh`.
- **Change:** `(module crypto/mark (cat A) (alt upper))`, importing
  `prelude/prelude` and `crypto/keyguar`.
  - `(data SeamName () (seam-name (sb Bytes)))`;
    `seam-name-parse (-> Bytes (Maybe SeamName))`, `some` at exactly 24 B and
    `none` at every other length, the length tested before the value exists
    and no byte read (S3); `seam-name-bytes (-> SeamName Bytes)`;
    `seam-name-eq (-> SeamName SeamName Bool)`, a plain byte compare (Q13).
    The 24 is a module constant with a comment citing `E212`'s 192 for
    `g-seam-name`.
  - `(data NameVerdict ((W (type 0))) (held (w W)) (short) (over) (mismatch))`
    (S1). `(data SeamHeld () (seam-held (n SeamName) (b Bytes)))`, made only
    inside `seam-check` (step 2).
  - `accept-put (-> (w n I64) Bytes (refine I64 (>= 0) (<= n)) Bytes Bytes)`:
    the bytes accepted so far, the end, the part, the bytes after it (S5).
  - `mark-guar (List KeyGuar)` holding `nil`, `E214` step 4's form
    (`E214` SPEC `:240-245`), a comment saying no key enters this module.
  - The judge prints rows 3a and 5; the front end builds row 5's two
    fixtures; the phase takes the next free number at implement time, titled
    `the seam name (E217)`.
  - If `E214` step 5 is built first, this commit adds `crypto/mark` to C6's
    expected rows in `prog/gate-keyix.chiral`, printing `empty` (row 9).
- **Gate rows:** 3a, 5, and 9 once `E214` step 5 is built.
- **Rests on:** `E214` step 1 built, for `crypto/keyguar`
  (`E214` SPEC `:147-153`); `E208`'s judge floor (built,
  `docs/elements/ledger.md:479`). The witness is forgeable until
  `enforcement/N54` keeps `seam-held` in its module and `E331` scopes names
  by import (Q15, `:282`); no row here claims otherwise.
- **Size:** M, about 40 module lines, 80 judge lines, two negative fixtures,
  the front end and one phase line. `unmeasured`.

### Step 2: `seam-name-of` and the seam check
- **Target:** `lib/crypto/mark.chiral`; the judge.
- **Change:** imports gain `crypto/domain` and `crypto/keccak-sponge`.
  - `seam-name-of (-> Bytes SeamName)`: `E206`'s `digest` at `g-seam-name`
    over the bytes, the label named inside the def, so no caller passes a
    label or a length (`:234-239`; `crypto-primitives-K4.md:250`).
  - `seam-check (-> SeamName (refine I64 (>= 0)) (List Bytes) (NameVerdict SeamHeld))`:
    over the parts in order, each part's end bound by a `let` to the count
    so far plus the part's length, then guarded `e >= 0` and `not (size < e)`
    and written through `accept-put`; the guard's false branch is `over`; a
    list ending below `size` is `short`; at exactly `size`, `seam-name-of`
    over the accepted bytes is compared with the name by `seam-name-eq`,
    `held` with `(seam-held n b)` or `mismatch`. Pure and total over the bytes
    handed in (placements, `:254-259`).
- **Gate rows:** 1a, 7.
- **Rests on:** step 1; `E206` steps 1 and 2 built, after `E205`, `E245`,
  `E251`, `E207`, `E212`, `E242` (built), `enforcement/N53` (`E331`),
  `enforcement/N54` and `enforcement/N91` (`crypto-primitives-K4.md:348`,
  `:436`; `docs/arcs/enforcement-arc.md:1698`); `E207` built, for
  `g-seam-name` (`E207` SPEC `:56`). `seam-name-of` is the module's only use
  of the hash and calls `digest` alone; whether `E206` lands as one module or
  two, this step names `digest`'s module at implement time.
- **Size:** M, about 35 module lines and 80 judge lines. `unmeasured`.

### Step 3: the rows that read other elements' outputs
Three gate-only commits, each landing when its wait clears. No `lib/` change.
- **Target:** `prog/gate-crypto-mark.chiral`; fixtures under
  `tools/test/samples/e217/`; the front end.
- **3.1, row 1b:** `seam-name-of m` equals `E206`'s unlabelled sponge over
  `01 01 C0 || m` read to 24 B. Waits on step 2 and on `E206` stating the
  reach: its root module's importer list naming this gate's fixture root
  (`K4` Q17, `crypto-primitives-K4.md:436`, under `enforcement/N91`), or its
  gate carrying `K23`'s label-to-root row for `g-seam-name`
  (`crypto-primitives-K23.md:306-310`), in which case 1b reads that row's
  verdict by name and states so. 1a stands meanwhile and 1b prints its wait.
- **3.2, row 4:** a fixture handing `E244`'s `name` output where `SeamName`
  is required fails to load; its twin, a `SeamName` at the same site,
  compiles (re-spelled, design `:449-452`). Waits on `E244` step 3 built
  (`E244` SPEC `:174-191`, itself after its step 1, `E207` with its revisit,
  `E212` and `E214`), which names the output type the fixture spells.
- **3.3, row 2:** over one `m`, `seam-name-of m` is no prefix of
  `commit-of m`. Waits on `crypto-primitives/K50`, `designed` and unminted
  (`docs/arcs/crypto-primitives-arc.md`, roster row `K50`), minting,
  specifying and building `commit-of` (`crypto-primitives-K50.md:164-167`).
  The row is the design's and survives the rescope (`:449`, `:488-490`).
- **Size:** S each, about 15 judge lines and one fixture.

## 4. Conformance gate

- **Baseline:** `5e5c2c32`. No `crypto/mark`, no `crypto-mark.sh` phase, no
  seam-name row in any gate. `tools/test/run-tests.sh` prints its phases and
  the unported ones by name.
- **Expected:** a new phase, `tools/test/crypto-mark.sh` judged by
  `prog/gate-crypto-mark.chiral` on `E208`'s floor (`records/author-calls.md:546`):
  rows 3a and 5 green after step 1; 1a and 7 joining with step 2; 1b, 4 and 2
  joining with step 3, each printing its wait by name until then; `E214`'s
  C6, once built, printing `crypto/mark` `empty` (row 9); every earlier
  phase unchanged.
- **Named phase:** the next free number at implement time, titled
  `the seam name (E217)`.

| row | checks | mutant, red set |
|---|---|---|
| 1a | over three values (0 B, 1 B, 200 B), `seam-name-of m` equals `digest` at `g-seam-name` over `m`, and its bytes are 24 long | **M1** `E207`'s `g-seam-name` length at 512 (`02 02 00`, the design's mutant; `E207`'s own M5 at its `:169`), so the name reads 64 B: red {1a, 1b}. **M2** `seam-name-of` names `g-commit`: red {1a, 1b, 2} |
| 1b | over the same values, `seam-name-of m` equals the unlabelled sponge over `01 01 C0 \|\| m` read to 24 B | M1, M2 as above. **M1b** `E207`'s `left_encode` writing 192's bytes high first, so `digest` and `seam-name-of` move together: red {1b} alone, the case 1a cannot see |
| 2 | over one `m`, the seam name is no prefix of `commit-of m` | M2 |
| 3a | `seam-name-parse` refuses 0, 16, 23, 25 and 4096 B and accepts 24; on the 24, `seam-name-bytes` returns the same 24 bytes | **M3a** a parse that reads any length: red {3a}. **M3c** a parse that accepts at least 24 and keeps the first 24: red {3a} (25 and 4096) |
| 4 | negative compile: `E244`'s `name` output where `SeamName` is required fails to load; its twin compiles | **M4** the fixture's `SeamName`-required site widened to a binder of its own arrow, so the negative loads: red {4} |
| 5 | negative compile: an unguarded write past `size` fails to load (S6); its guarded twin compiles (S5) | **M5** `accept-put`'s end typed plain `I64`, so the negative loads: red {5} |
| 7 | `seam-check` over one value: `size + 1` is `over`; `size − 1` is `short`; one flipped byte is `mismatch`; the exact bytes in one part and in two parts are `held`; size 0 with no parts is `held` for the empty value's name; the 24 B of the insecure form's shape, the value's 8 B FNV-1a-64 then 16 zero bytes, parsed and checked against the exact bytes, is `mismatch` | **M7a** the exact-count test dropped, so `short` reads `held`: red {7}. **M7b** the recompute dropped, `held` at the exact count: red {7} |
| 9 | `E214`'s C6 prints `crypto/mark` `empty` and names no exit | **M9** `mark-guar` deleted, so `crypto/mark` is a non-carrier outside the pin: red {C6} |

Row 7's FNV-1a-64 is computed by the fixture through the module that holds
`fnv1a` when step 2 lands, `protocol/apc` today (`lib/protocol/apc.chiral:126-130`)
or `prelude/fnv1a` once `E385` lifts it (E385 SPEC `:18`); byte order does
not bear on the verdict.

**Position sweep, carried from design §8 (`:602-627`).** Each class is held
by a row and its mutant, or stated as construction or a limit:

| class (CWE) | held here by |
|---|---|
| input not validated before use (20) | row 3a; the parse and `seam-name-of` are the only makers |
| syntactically invalid input accepted (1286, 228) | row 3a, M3a |
| trailing data accepted (349) | row 3a at 25 and 4096 B, M3c; row 7's `over` |
| validated before canonicalized (180); data amplification (409) | row 3a's round trip: one encoding, the value holds the input's 24 B and no more |
| read past the input (125, 126, 805) | construction: the parse reads the length alone (S3); the check reads parts handed in whole |
| a quantity read from the input (1284) | row 5, M5 |
| offset arithmetic overflow (190) | construction: each end bound to a variable and guarded before the write (P10, P11, S5); a count plus one part's length stays far below `2^63` |
| wrong byte order (198) | row 1b's known answer |
| a malformed input crashing the reader (617, 248) | row 3a at 0 B; the parse and check are total |
| a name read at a weaker form (757) | row 7's insecure-form case, M7b |
| authenticity not verified (345, 347) | row 7's `mismatch` cases, M7b; collision on the name alone costs 2^96 (`records/author-calls.md:638`); the publisher bound is `K50`'s |
| fields inconsistent (1288, 240); deserialized into objects (502, 1287); recursion (674, 776); a length field (130) | construction: no fields, no type selected by a byte, no nesting, no length field |
| two readers disagree (436, 115) | at `shrednet/SN32`: `(Mark l)`'s secure digest made only by `seam-name-of` or this parse (design `:387-396`, condition 2) |
| a size claimed by one party drawing a fetch (406, 405, 400) | limit: `E391`, `shrednet/SN21` |
| a compare timed to reveal content (208) | limit: the seam name is public; the keyed compare is `E244`'s revisit |
| a forged witness (345) | limit: until `enforcement/N54` and `N53` (`E331`) land |

- **Done when:** the phase prints every built row green on the clean tree,
  each mutant above reddens exactly its pinned set on a run, and rows 1b, 4
  and 2 report their waits by name until their dependencies build.

## 5. Residue and links

- **Prior art:** FIPS 202 §6.2 for SHAKE256 (`.planning/sources/FIPS202.txt`,
  pinned under FD-13); SP 800-107 §5.1 for a truncated digest's collision
  resistance at half its length (`SP800107:497-498`, read by FD-52); the
  self-certifying name, a claim held by recompute, FD-118
  (`records/findings.md:4087`); FNV-1a-64 for row 7's insecure-form case,
  RFC 9923, FD-238 (`:6762`). The parse follows the parcel decoder's sweep
  (`docs/banks/attack-position.md:326-354`). No query was run and no source
  is unpinned.
- **Deliberately unbuilt, each with its home:** the mark record, its sums and
  check (`E385`, then `shrednet/SN32`); `chunked n`'s root
  (`crypto-primitives/K6`, then `SN32`); the keyed record and keyed check
  (`SN32`); the keyed name, its exits, its 16 B refusal, check 8 and its
  every-byte compare (`E244`, by a revisit of its SPEC); the commitment and
  row 2 (`crypto-primitives/K50`); the generators that emit through
  `accept-put` (`crypto-primitives/K48`); the store and the wire form
  (`shrednet/SN17`, `E391`); which name a sealed value carries
  (`crypto-primitives/K22`); a claimed size's ceiling (`shrednet/SN21`); the
  witness's forgery (`enforcement/N54`, `enforcement/N53`, `E331`).
- **Collision:** `records/author-calls.md:825`, what "collision impossible" is
  held to, is open and held for a later batch. No step or row here depends on
  its answer: its options bear on the permutation, a bound under an
  assumption, and stores and closed sets, and `E217` holds no store (design
  `:491-494`, §8 point 4). Not answered here.
- **Follow-on, owed outside this SPEC:**
  - the `E206` revisit states row 1b's reach: the root module's importer list
    naming `prog/gate-crypto-mark.chiral`'s fixture root, or a gate row of its
    own tying `digest` at each `DigestUse` label to the root over
    `enc(u) || m`, which `K23` hands it (`crypto-primitives-K23.md:306-310`)
    and `K4`'s checks do not carry (`crypto-primitives-K4.md:290-300`);
  - the `E244` SPEC's revisit, already owed (design `:456-465`, `:637-638`),
    names `name`'s output type, which row 4's fixture spells;
  - `E214`'s C6 gains `crypto/mark` `empty`, in whichever commit lands second.
- **Drift found:** `Verdict` is taken three times in `lib/` (§2), so the
  design's `(Verdict W)` (`:535`, `:558`) is `NameVerdict` here; the earlier
  draft's `=>` bound would be refused at the check's pure seat (S4); E385 SPEC
  `:495` still reads *"`E217` stays minted without a SPEC"*; design `:330`
  cites this file's earlier line numbers (`:149`, `:176`), which this rewrite
  moved.
- **Related:** [[arcs/crypto-primitives-arc]] `K5`, `K4` (`E206`), `K6`,
  `K19` (`E244`), `K22`, `K23` (`E207`), `K27` (`E212`), `K36` (`E214`),
  `K48`, `K50`; [[arcs/shrednet-arc]] `SN16` (`E385`), `SN17` (`E391`),
  `SN21`, `SN32`, `SN39`; [[arcs/enforcement-arc]] `N53` (`E331`), `N54`,
  `N91`; `E205`, `E208`, `E242`, `E243`.
