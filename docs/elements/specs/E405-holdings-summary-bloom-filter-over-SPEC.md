---
element: E405
slug: holdings-summary-bloom-filter-over
title: "**The holdings summary: a Bloom filter over a node's open hold, bytes with their own mark that any adjacent asker fetches, judged by its …"
design: arcs/parts/shrednet-SN20.md
status: audited
updated: 2026-11-22
---

# E405 SPEC: **The holdings summary: a Bloom filter over a node's open hold, bytes with their own mark that any adjacent asker fetches, judged by its …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN20.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/holdings-summary.chiral`
  (`protocol/shrednet/holdings-summary`) holds `(HoldingsSummary v k)` and
  `(HoldingsSummaryRead v k)`, generic in the marks' form `v` and the
  party's form `k` with no index constant of its own; the defs
  `holdings-summary-bits-per-mark` 10, `holdings-summary-k` 7 and
  `holdings-summary-publish-canon` `false` (`records/author-calls.md:817`);
  `holdings-summary-build`, which sizes `m` from the hold, salts with the
  FNV-1a-64 of the hold's digests in the order given, and doubles `m` to the
  2 MiB ceiling until its own output passes the reader's judgement, else
  `none`; `holdings-summary-enc`, 34 B of header and the filter;
  `holdings-summary-dec`, which tests the length, the `alg` byte, `k`, the
  expected party's 24 bytes and the fill in that order and answers an arm
  per refusal; and `holdings-summary-claims`. `lib/protocol/shrednet/mark.chiral`
  (`E385`'s) gains three defs that spell the algorithm arm for this module:
  `mark-alg-canon`, `mark-alg-byte`, `mark-alg-of-byte`. Phase 189
  (`tools/test/holdings-summary.sh`, judged by
  `prog/gate-holdings-summary.chiral`) holds the round trip at five hold
  sizes, golden bytes at `n` = 0 and 2, no false negative, byte-identical
  rebuilds, the index rule against the 33 B concatenation, the false positive
  count at `n = 10^4` over `10^5` outsiders, every decoder refusal, all
  sixteen fill bounds at the bound and one past it, the doubling count over
  `n` = 0 to 2,000, the ceiling refusal and the canonical setting, with
  sixteen mutants run on pinned red sets.
- **Chosen shape:** S1 (one Bloom filter), K2 (one FNV-1a-64 per index over
  salt, `i` and the digest), C1 (holdings), G1 (partitioned), D1 (the
  signpost names it, taken by `E402`), P2 by the author's ruling, and the
  two-index face of revisit SN-51: `docs/arcs/parts/shrednet-SN20.md` §5
  (`:281-330`), the face at `:359-386`, §9 (`:640-697`). The router's skip
  (R-a, decision 11, over a party nothing joined, and the hear admitting only a party in `peers-heard` and not joined, decision 12, both since the design's §11 at `:738-811`) and the table's `summaries`, hear and publish land in
  `E381`'s module by its §11 (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:744-863`).
- **Non-goals:** the router check, `summaries`, `hop-table-hear-summary`,
  `hop-table-publish-summary` and the design's gate rows R1 to R7, which
  `E381` §11 carries as G17 to G20 and mutants M25 to M30. The per-grant
  summary and the gated hold (`shrednet/SN27`, `shrednet/SN22`). The secure
  `alg`, a keyed or drawn salt, K1 and K3 (`shrednet/SN32`). Size classes
  for the summary's length (`shrednet/SN36`, `K70`). The signpost's field,
  which `E402` carries. A named profile that turns publishing on (decision 3
  names none). No compiler change.

## 2. What the code forces

Read 2026-11-22 at `82b10673` with the working tree's edits. Text-level: no
build and no probe of the compiler ran; builds go to a remote host this stage
does not use. Every figure marked *mirror* below is the output of a Python
mirror of decisions 5, 7, 8, 9 and 10 as this SPEC fixes them (the FNV loop
of `lib/protocol/apc.chiral:126-130`, whose 203-vector agreement with RFC 9923
is FD-238, `records/findings.md:6762`), run in this stage's scratchpad. The
mirror is a reference for the goldens and the red sets, and Step 0's probe Q1
holds the compiled module to it. **Computed, unpinned.**

`lib/protocol/shrednet/` does not exist. Every shrednet face this element
consumes is an unbuilt SPEC: `E341` and `E342` audited, `E385` audited after
its revisits (SN-25's `mark-digest-cmp` at its `:658`, SN-38's appenders at
`:735-760`), `E394` and `E391` appending to `E385`'s module after it.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `E385`'s module, `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:184-284` | `MarkAlg`, `MarkDigest`, `mark-digest-bytes`, `mark-crypto-form` and `party-crypto-form` (decision 16) | `(data MarkAlg ((l CryptoForm)) (fnv1a-64))` `:193`, `(data MarkDigest ((l CryptoForm)) (mark-digest (bytes Bytes)))` `:195`, `mark-digest-bytes (-> (0 l CryptoForm) (MarkDigest l) Bytes)` `:230`, the two constants `:189-190`; every generic def takes its index as an explicit erased argument, called `(mark-digest-bytes l d)` | agrees. Each face here takes `(0 v CryptoForm) (0 k CryptoForm)` first and is called with both, `E385`'s form; `E381` §11's calls, written without them (`:762`, `:776-777`), carry them at its build; its Step 0 reads this face at `v k` (`:795-800`) |
| `E385`'s census N1, `:74`; the exempt literal, `:381-382`, `:735-750`; `E394` SPEC `:67`, `:188-191`; `E391` SPEC `:769-805` | the summary carries `alg (MarkAlg v)`; the builder sets it, the encoder writes byte 0 as 1, the decoder refuses any other byte (decision 10) | every `fnv1a-64` or `ch-whole` atom in a file other than `mark.chiral` is a census site, and the module's comment holds that only it cases an algorithm arm, so `SN32` replaces arms in one place (`:180-183`). Building `fnv1a-64`, casing it to 1 and constructing it from 1 are three arm atoms. `E394` and `E391` met the same rule by appending to `mark.chiral` and moving the exempt literal (6 to 8, then 8 to 12) | **constrains:** Step 1 appends `mark-alg-canon`, `mark-alg-byte` and `mark-alg-of-byte` to `mark.chiral`, one arm atom each, and moves `prog/gate-mark.chiral`'s exempt literal from its landed value `N` to `N + 3` in the same commit. The summary module spells no arm |
| the exempt literal's order across appenders | none named | `E394` Step 2 reads 6 and writes 8; `E391` Step 2a reads 8 and writes 12 (`E385` SPEC `:735-750`). This element builds after `E385` and before `E381`; `E391` builds after `E381`; `E394`'s place against this element is not fixed | **constrains:** Step 0 reads `N` from the file and Step 1 writes `N + 3`; whichever of `E394` and `E391` lands after this element reads 3 more at its Step 0 (§5, residue 2) |
| FNV-1a-64's home: design decision 5 cites `lib/protocol/apc.chiral:126-130` | the hash `fnv1a` | `E385` Step 1 lifts `fnv1a` and `fnv1a-go` unchanged into `lib/prelude/fnv1a.chiral` (`prelude/fnv1a`) and repoints `apc` (`E385` SPEC `:145-154`) | **constrains:** the module imports `prelude/fnv1a`, never `protocol/apc`; Step 0 waits on `E385` |
| decision 5's input, `salt LE8 ++ [i] ++ digest24`, 33 B per index | one hash of 33 B per index, `k` per insert and per test | building 33 B per mark and index takes `bcat` or a sized fill per call; `bslice` in `lib/` owes a bounds-census verdict (`records/bounds-census.md:3-11`). `fnv1a-go bs i acc` folds byte by byte from `acc` (`apc.chiral:126-129`), so FNV-1a-64 of `P ++ D` is `fnv1a-go D 0 (fnv1a P)` | **constrains:** per summary the module builds, for each `i` below `k`, the 9 B prefix (the salt little-endian, then byte `i`) in one sized fill and keeps `fnv1a` of it; index `i` of a digest is `(% (shr (fnv1a-go d 0 p_i) 1) m)`. The same hash as decision 5, with `k` allocations of 9 B per build and per test call, none per mark. Gate row I1 holds it against `fnv1a` of the 33 B built by `bcat` in a fixture |
| `bbuf-new`, `bbuf-put`, `bbuf-get`, `seal-bytes`, `lib/memory/buf.chiral:59-61`, `:68`; `E391` SPEC `:76` (`E354`'s refinement row) | the builder fills one `Bbuf` of `m/8` bytes by `bbuf-get`, `bor` and `bbuf-put` and snapshots it once; the encoder writes one sized fill (design `:388-390`) | the length is `(w n (refine I64 (>= 0) (< 576460752303423488)))` and every index `(refine I64 (>= 0) (< n))`; a helper taking its length at a plain `(w h I64)` fails `load: cannot prove refinement` (`E354`'s measurement, as `E391` cites it); `seal-bytes` closes a region over a `Bbuf` and answers `Bytes`, as `parcel-zeros` uses it (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:217-223`) | **constrains:** every length guarded `(<i n 0)` and `(<i n 576460752303423488)` before `seal-bytes`, every write and read through a helper guarding `(<i j 0)` and `(<i j n)`, `E354`'s two-guard form; the false arm of a guard the arithmetic makes unreachable answers `unit` in a fill and `true` in the test (§3 Step 2). `seal-bytes` in place of `bbuf-snapshot`, as every `Bytes` maker in the tree's SPECs is written |
| the filter out of the decoder's input | `bits` the filter, bytes 34 on (decision 10) | `bslice` owes a census verdict (above); `bbuf-fill-from` copies with no source offset (`buf.chiral:76-88`); `E354`'s `parcel-copy` copies at an offset (`E354` SPEC `:225-243`), in the parcel module, which `E381` does not import (its Step 0, `:118-127`) | **constrains:** a module loop on `parcel-copy-fill`'s pattern, as `E391`'s Step 2a writes its own (`E391` SPEC `:782-783`); no import of the parcel module, so `E354` is no prerequisite |
| the hold's walks: `length`, `lib/prelude/list.chiral:15-19` | the builder reads `n` and the salt from the hold | `length` is not tail recursive (`(+ 1 (length A t))`); the hold reaches 1,748,866 marks at the ceiling (*computed*, decision 7's bound at `k = 7`) | **constrains:** one tail-recursive walk answers the count and the salt together, and the fill walk is tail recursive; probe Q2 runs a build at the ceiling |
| the refined field `(k (refine I64 (>= 1) (<= 16)))`, design `:370` | the decoder's `k` and the builder's 7 fill it | the checker proves a refinement through `case` guards on a variable: `E354`'s `slot-next (id (refine I64 (>= 1) (<= 65534)))` built after `(<i v 1)` and `(<i 65534 v)` (`E354` SPEC `:167-170`, `slot-id-of` `:254-261`, measured at its `:68`). No def under `lib/` or `prog/` is typed at a refinement (grep `^\(def [a-z0-9-]+ \(refine`), so `holdings-summary-k`, an `I64`, carries no bound | **constrains:** the decoder guards `(<i kb 1)` and `(<i 16 kb)` by `case`, each true arm `hsr-k`; the builder guards the def the same way, each true arm `none`. Probe Q3 loads both |
| a field named `k` beside the parameter `k` | the face as written (design `:369-375`) | `build-fields` elaborates every field type in the parameter context alone (`lib/surface/parse.chiral:606-619`), so the field name shadows nothing in a later field's type; inside a def generic in `(0 k CryptoForm)` a pattern variable named `k` would shadow the index | **constrains:** the field and `hsr-k`'s field keep the name `k`; every pattern binds the count as `nk` |
| a constructor bound by `let`, `E385` SPEC `:67` | none named | `(let (d (mark-digest …)) …)` failed every compile, `load: cannot infer type parameters`; a constructor at a def's result type needs no annotation | **constrains:** no constructor is bound by `let`; each sum is built at the def's result type, and any `let` that must hold one is written under `the` |
| the salt's 8 bytes (decision 10) | little-endian | `bget` answers a byte unsigned (`E385` SPEC `:70`); `unpack-u32`'s sign is unstated in the tree (`E391` SPEC `:78`); `shl` and `bor` over `I64` wrap two's complement (`lib/prelude/prelude.chiral:67-70`) | **constrains:** the encoder writes byte `26 + j` as `(band (shr salt (* 8 j)) 255)` for `j` below 8; the decoder reads the salt as the `bor` of `(shl (bget b (+ 26 j)) (* 8 j))` over `j`, so no `unpack-u32` reading is needed. A salt with its top bit set round-trips: G1's salt `-3750763034362895579` is negative, G2's positive, and C1 decodes and re-encodes both kinds |
| the bit within a byte | design silent | `bor` and `shl` set any bit (`prelude.chiral:67`, `:70`) | **constrains:** index `x` is bit `(band x 7)` of byte `(shr x 3)`, the least significant first, fixed by golden G2. No reader outside this module reads the layout, so nothing interoperates on it and no research is owed |
| `%`, `prelude.chiral:63` | `mod m` (decision 5) | an extern over `I64`; `shr` is logical (`:71`), so `(shr h 1)` is below `2^63` and the remainder is non-negative | agrees, for `m` at least 1. A decoded or built summary has `m` at least 64; a summary built by the open constructor (decision 17) can carry fewer than 8 filter bytes |
| a hand-built summary at the test | decision 17's limit | `holdings-summary-claims` on `bits` of fewer than 8 bytes would divide by `m` = 0 or read past a short filter | **constrains:** `holdings-summary-claims` answers `true` when `(* 8 (blen bits))` is below 64, so the router serves the way, and the bit read is guarded by `(<i j (blen bits))` with a `true` false arm. Neither arm is reachable from the builder or the decoder |
| the party at the encoder; `E391`'s `enc-mark`, its SPEC `:774-775` | the party digest is 24 B (decision 10) | an open-built `MarkDigest` can hold any length; `enc-mark` answers `none` for a digest not 24 long | **constrains:** `holdings-summary-build` answers `none` when the party's bytes are not 24 long, so every built summary encodes the 24 B a reader compares; `holdings-summary-enc`, total, writes the party's bytes below the shorter of 24 and their length |
| the 2 MiB ceiling, `docs/arcs/parts/shrednet-SN17.md:242` (`E391` decision 10) | `m` at most what keeps the encoding within 2 MiB (decision 4) | `8 * (2097152 - 34)` is 16,776,944 bits, a multiple of 8; `64 * 2^18` is 16,777,216, so the last doubling is capped. A hold the ceiling refuses holds more than 1,748,866 marks (*computed*) | **constrains:** a def `holdings-summary-ceiling-bits` 16776944. The builder's body is `holdings-summary-build-under`, which takes the ceiling, refuses one below 64, above the def, or not a multiple of 8, and starts at the ceiling when `10n` passes it, tested before the rounding; `holdings-summary-build` passes the def. Gate row B2 runs the body at a 64-bit ceiling; Q2 measures the full one |
| `E402`'s `Signpost` field `holdings-summary`, its SPEC `:188`; `E342`'s name check, its SPEC `:148-162` | the constructor `holdings-summary` (design `:370`) | `E342` judges every `def`, `declare`, `data`, `extern`, `porttype`, `profile` and `target` head and every arm head; a field name is none of these, and `E402` measured its field free on that reading (its SPEC `:82`). `summary` and `index` are reserved as whole names only | agrees. The constructor is the one top-level `holdings-summary`; `E402`'s field shares the spelling by its decision 17 |
| `E342`'s name check over the module's names | the face's names free (design decision 18, `:330`) | `git grep -w` over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.manifest` and `.profile` at `82b10673` finds no site of `HoldingsSummary`, `HoldingsSummaryRead`, the six `hsr-` arms, the three canonical defs, `holdings-summary-header-width`, `holdings-summary-ceiling-bits`, `holdings-summary-fill-bound`, `holdings-summary-judge`, `holdings-summary-popcount`, `holdings-summary-count-set`, `holdings-summary-put-at`, `holdings-summary-put-word`, `holdings-summary-put-from`, `holdings-summary-copy-fill`, `holdings-summary-copy`, `holdings-summary-prefix`, `holdings-summary-prefixes`, `holdings-summary-index`, `holdings-summary-set`, `holdings-summary-insert`, `holdings-summary-fill`, `holdings-summary-filter`, `holdings-summary-salt`, `holdings-summary-m0`, `holdings-summary-try`, `holdings-summary-build-under`, `holdings-summary-party-same`, `holdings-summary-salt-at`, `holdings-summary-all-set`, `mark-alg-canon`, `mark-alg-byte`, `mark-alg-of-byte`, `hsf-` or `ghs-`; no component is reserved and no whole name a reserved bare word | agrees. Fixtures take `hsf-`, the judge `ghs-`; Step 0 re-greps every name of Step 2 and Phase 139 judges them at build |
| `E341`'s census (Phase 138, `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-36`) | both data `CryptoForm`-first; no constant (decision 16) | every data under the directory takes `CryptoForm` first, and every `insecure` atom outside a four-item `(def <part>-crypto-form CryptoForm insecure)` is a site | agrees: `HoldingsSummary` and `HoldingsSummaryRead` take `(v CryptoForm) (k CryptoForm)`; the module, its fixtures and its judge spell no `insecure` |
| the compiler closure | no generation (design `:536-542`) | no module under `lib/lowering/`, `lib/typing/`, `lib/surface/`, `lib/module/`, `lib/prelude/` or `lib/evidence/` imports a `protocol/` module (`E385` SPEC `:65`) | agrees: the summary module and `mark.chiral` are leaves |
| `tools/test/run-tests.sh`, the phase | one phase line (design `:536-542`) | `run_phase` lines reach 165 (`:433-442`); SPECs claim through 188 (`E389` 185, `E403` 186, `E402` 187, `E404` 188); `Phase 189`, `phase 189` and `run_phase 189` occur nowhere under `docs/`, `records/`, `tools/`, `.planning/`, `lib/` or `prog/`, working tree included | **constrains:** Phase 189, re-grepped at Step 0 |
| the registration witness, `prog/gate-registration.chiral:31-38` | none | every judge is named by a `judge_build` call or the one `JUDGE=` assignment it reads | **constrains:** one `JUDGE=` line, as `tools/test/route.sh:39` |

- **Constraints carried into §3:** Step 0 waits on `E341`, `E342` and
  `E385`; the three arm defs appended to `mark.chiral` with the exempt literal
  moved by 3 in one commit; `prelude/fnv1a` imported; the 9 B prefix states;
  the two-guard form at every `Bbuf` call; an own copy loop; tail-recursive
  walks; `case` guards for the refined `k`; `nk` for the count; no
  `let`-bound constructor; the salt by bytes both ways; bit `x & 7` of byte
  `x >> 3`; `claims` `true` on a filter below 8 bytes; `build` refusing a
  party not 24 long; `holdings-summary-build-under` with the ceiling;
  `hsf-`, `ghs-`; Phase 189; the `JUDGE=` line.
- **Refusals:** none. Every target admits S1, K2 and the two-index face.

**Prior art.** FD-242 (`records/findings.md:6852`) pins the rate, `k`, the
fill refusal's precedent in Squid's reader (above 65% of bits set, its own
comment asking for a rate-based test, which decision 7 makes), double
hashing's condition, and Summary Cache's and Squid's whole-filter exchange.
Squid's digest header carries version, capacity, counts, mask size, bits per
entry and hash count and no peer identity (`SQSTOREDIG:537-544`, design §9,
`:685-690`); this layout carries no count, the reader judging from the bits.
The prefix-state hashing rests on FNV-1a's definition as a per-octet fold
from the offset basis (FD-238, `RFC9923`, as `records/findings.md:6762`
states it). Queries of `records/findings.md` this stage for `lsb`,
`least significant`, `bit order` and `CBIT` found no row on a filter's bit
order within a byte; the order is this tree's alone, read by no other
system, and no research is owed. The gate's form is golden values from a
reference with a run mutant on every row (`records/author-calls.md:549`),
a row no edit can reach declared with its reason (`:550`);
the reference here is the mirror, since no published object fixes this
layout, and Q1 holds the compiled module to it before any golden is written.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check and the probes (writes nothing in the tree)

- **Change:** at the build's HEAD confirm, each by a named anchor: `E341`
  landed (`lib/protocol/shrednet/crypto-form.chiral` holding
  `(data CryptoForm () (insecure))`, `run_phase 138`); `E342` landed
  (`run_phase 139`); `E385` landed (`lib/prelude/fnv1a.chiral` with `fnv1a`
  and `fnv1a-go`; `lib/protocol/shrednet/mark.chiral` with `MarkAlg`,
  `MarkDigest`, `mark-digest-bytes`, `mark-digest-get`, `party-mark`,
  `mark-of`, `party-of`, `mark-digest-cmp`, `mark-crypto-form`,
  `party-crypto-form`; `run_phase 174`). Read the exempt literal `N` in
  `prog/gate-mark.chiral` (6 or 8 by whether `E394` has landed; `E391`
  builds after `E381`, which builds after this element) and the needles of `tools/test/mark.sh`. Re-run §2's name grep
  (every name of Steps 1 and 2, `hsf-`, `ghs-`) and the phase grep for 189;
  confirm `lib/protocol/shrednet/holdings-summary.chiral`,
  `tools/test/samples/e405/`, `prog/gate-holdings-summary.chiral` and
  `tools/test/holdings-summary.sh` absent. Any miss stops the run and
  returns to the session.

  Then three probes over a scratch overlay root placed before `lib` and
  `prog` (`chirality_blob_file "<overlay>:lib:prog"`,
  `bin/chirality-resolve.sh:269`, `E385` §2's method), holding Step 1's
  appended `mark.chiral` and Step 2's module, each through
  `tools/contain/contain.sh` at its fixed cap:

  - **Q3**, the face loads: Step 2's module with Step 3's `rows.chiral`
    compiles under the promoted binary. A `load:` refusal at the refined
    field, at `nk` after the two guards, at a nullary arm of
    `HoldingsSummaryRead` (`hsr-length`, `hsr-other-party`) taking its
    indices from the result type, or at `mark-alg-canon` stops the run and
    returns the text and the line; the shape stands, a refusal there is a
    revisit of this SPEC.
  - **Q1**, the compiled module against the mirror: the rows child prints
    every line §4 takes from the mirror as §4 holds it: `q1 811`, `g1`,
    `g2`, `b1 none 0 d0 1989 d1 12`, the five `c1` lines (their lengths
    rest on no doubling at `n` = 100 and 10,000) and the seven `b2` lines
    (`b2 10 64 none` and `b2 3 64 some` rest on the hash).
    A difference stops the run: the compiled module and the mirror disagree
    with one of decisions 5, 7, 8, 9, 10 or §2's bit order, and the run
    returns which line differs without writing either side's number into a
    golden.
  - **Q2**, the ceiling: one `holdings-summary-build` over 1,700,000 digests
    of `"<j>"` (`m0` at the ceiling, its fill 0.508 under the bound),
    then `holdings-summary-enc` and `holdings-summary-dec`, timed, with the
    peak resident size. Under 60 s and inside the cap, B3 (§4) runs the full
    ceiling over 1,760,000 digests and answers `none`; otherwise B3 is
    dropped, B2 stands for the ceiling, and the reading goes to the ledger.
- **Size:** none in the tree.

### Step 1: the arm's three uses, in `E385`'s module (one commit)

- **Target:** `lib/protocol/shrednet/mark.chiral`, appended after the last
  landed text (`E385`'s §7, or `E394`'s if landed; `E391`'s lands after);
  `prog/gate-mark.chiral`, one literal and its header line.
- **Change:**

  ```

    ; the algorithm arm's three uses outside a mark (E405, the holdings
    ; summary): the arm mark-make builds, its wire byte, and the byte's
    ; parse. Only this module spells an arm (N1).
    (def mark-alg-canon (-> (0 l CryptoForm) (MarkAlg l))
      (lam (l) fnv1a-64))
    (def mark-alg-byte (-> (0 l CryptoForm) (MarkAlg l) I64)
      (lam (l a) (case a (fnv1a-64 1))))
    (def mark-alg-of-byte (-> (0 l CryptoForm) I64 (Maybe (MarkAlg l)))
      (lam (l x)
        (case (=i x 1)
          (true (some fnv1a-64))
          (false none))))
  ```

  In `prog/gate-mark.chiral` the exempt literal moves from `N` to `N + 3`
  and its header line names the three. The text repeats no needle of
  `E385`'s §4 and §7, `E394`'s M1 to M9 or `E391`'s Step 2a: it holds no
  length test, no tail test, no import, no digest recompute and no order.
  Before the commit Phase 174 reads every row ok, each red set as pinned and
  N1 `exempt lib/protocol/shrednet/mark.chiral <N+3>`; Phases 138 and 139
  stay green.
- **Size:** S, 13 lines added, 2 changed.

### Step 2: the module (one commit)

- **Target:** `lib/protocol/shrednet/holdings-summary.chiral`, new.
- **Change:** the module below. Forms and their order are fixed; the bodies
  of `holdings-summary-fill-bound`'s sixteen arms and the byte loops follow
  the pattern shown, and every guard of §2 is written. Its header names the
  element, the design, the byte form, the judgement, the ruling at
  `records/author-calls.md:817`, and the two indices with their holders'
  constants. It spells no `insecure`, no `fnv1a-64`, no `bslice`, no
  `str-sub` and no `bcat`.

  ```
  (import "prelude/prelude")
  (import "prelude/fnv1a")
  (import "memory/buf")
  (import "protocol/shrednet/crypto-form")
  (import "protocol/shrednet/mark")

  (def holdings-summary-bits-per-mark I64 10)
  (def holdings-summary-k I64 7)
  (def holdings-summary-publish-canon Bool false)  ; records/author-calls.md:817
  (def holdings-summary-header-width I64 34)
  (def holdings-summary-ceiling-bits I64 16776944) ; 8 * (2 MiB - 34), E391's mark ceiling

  (data HoldingsSummary ((v CryptoForm) (k CryptoForm))
    (holdings-summary (alg (MarkAlg v)) (k (refine I64 (>= 1) (<= 16)))
                      (party (MarkDigest k)) (salt I64) (bits Bytes)))
  (data HoldingsSummaryRead ((v CryptoForm) (k CryptoForm))
    (hsr-ok (summary (HoldingsSummary v k)))
    (hsr-length) (hsr-alg (byte I64)) (hsr-k (k I64))
    (hsr-other-party) (hsr-fill (set I64) (m I64)))

  ; F[k] = floor(65536 * 0.01^(1/k)) for k = 1 to 16; 0 elsewhere
  (def holdings-summary-fill-bound (-> I64 I64)
    (lam (nk)
      (cond ((=i nk 1) 655) ((=i nk 2) 6553) ((=i nk 3) 14119) ((=i nk 4) 20724)
            ((=i nk 5) 26090) ((=i nk 6) 30419) ((=i nk 7) 33944) ((=i nk 8) 36853)
            ((=i nk 9) 39287) ((=i nk 10) 41350) ((=i nk 11) 43118) ((=i nk 12) 44649)
            ((=i nk 13) 45986) ((=i nk 14) 47165) ((=i nk 15) 48211) ((=i nk 16) 49145)
            (else 0))))

  ; decision 7: X set bits of m pass when X * 65536 <= F[k] * m; below 2^40 for m <= 2^24
  (def holdings-summary-judge (-> I64 I64 I64 Bool)
    (lam (x m nk) (<=i (* x 65536) (* (holdings-summary-fill-bound nk) m))))

  ; set bits of one byte, then of bytes i to the end
  (def holdings-summary-popcount (-> I64 I64)
    (lam (b)
      (let (x (- b (band (shr b 1) 85)))
        (let (y (+ (band x 51) (band (shr x 2) 51)))
          (band (+ y (shr y 4)) 15)))))
  (declare holdings-summary-count-set (-> Bytes I64 I64 I64))
  (def holdings-summary-count-set
    (lam (bs i acc)
      (case (<i i (blen bs))
        (false acc)
        (true (holdings-summary-count-set bs (+ i 1)
                (+ acc (holdings-summary-popcount (bget bs i))))))))
  ```

  Then, each a `declare` and a `def` where it recurses, every `Bbuf` access
  under the two guards:

  - `holdings-summary-put-at` (`=> (row (st s)) (0 s Region) (w n I64) (Bbuf s n) I64 I64 Unit`):
    byte `j` set to `x`, guarded `(<i j 0)`, `(<i j n)`.
  - `holdings-summary-put-word` (`… (Bbuf s n) I64 I64 I64 Unit`, `at w j`):
    for `j` from 0 to 7, `holdings-summary-put-at` of `(+ at j)` with
    `(band (shr w (* 8 j)) 255)`.
  - `holdings-summary-put-from` (`… (Bbuf s n) I64 Bytes I64 I64 Unit`,
    `at src cnt i`): byte `i` of `src` to `(+ at i)` while `i` is below
    `cnt` and below `(blen src)`.
  - `holdings-summary-copy-fill` and `holdings-summary-copy`
    (`(-> I64 Bytes I64 Bytes)`, `cnt b at`): `parcel-copy-fill`'s and
    `parcel-copy`'s bodies (`E354` SPEC `:225-243`) under these names, the
    two length guards answering `(brepeat (pack-u16 0) 0)`.
  - `holdings-summary-prefix` (`(-> I64 I64 I64)`, `salt i`): `fnv1a` of a
    9 B `seal-bytes` fill, `holdings-summary-put-word` of the salt at 0, then
    `holdings-summary-put-at` 8 `i`. `holdings-summary-prefixes`
    (`(-> I64 I64 I64 (List I64))`, `salt nk j`): the prefixes for `j` to
    `nk - 1`, at most 16, so not tail recursive.
  - `holdings-summary-index` (`(-> I64 Bytes I64 I64)`, `p d m`):
    `(% (shr (fnv1a-go d 0 p) 1) m)`.
  - `holdings-summary-set` (`=> (row (st s)) (0 s Region) (w nb I64) (Bbuf s nb) I64 Unit`, `x`):
    `j` = `(shr x 3)` under the two guards; byte `j` becomes
    `(bor (bbuf-get s nb bb j) (shl 1 (band x 7)))`.
  - `holdings-summary-insert` (`… (Bbuf s nb) (List I64) Bytes I64 Unit`,
    `ps d m`): `holdings-summary-set` of each prefix's index.
    `holdings-summary-fill` (`(=> (row (st s)) (0 s Region) (0 v CryptoForm) (w nb I64) (Bbuf s nb) (List I64) (List (MarkDigest v)) I64 Unit)`):
    `holdings-summary-insert` of `(mark-digest-bytes v d)` for each digest,
    tail recursive.
  - `holdings-summary-filter` (`(-> (0 v CryptoForm) (List I64) (List (MarkDigest v)) I64 Bytes)`,
    `ps ds m`): `nb` = `(shr m 3)` under the two length guards, then
    `seal-bytes nb` over `bbuf-new s nb 0` and `holdings-summary-fill`.
  - `holdings-summary-salt` (`(-> (0 v CryptoForm) (List (MarkDigest v)) I64 I64 (Pair I64 I64))`,
    `ds n acc`): one tail-recursive walk answering `(pair n acc)`, `acc`
    stepped by `(fnv1a-go (mark-digest-bytes v d) 0 acc)`, called from
    `0` and `(fnv1a (brepeat (pack-u16 0) 0))`, the offset basis, so no FNV
    constant is spelled here.
  - `holdings-summary-m0` (`(-> I64 I64 I64)`, `n ceil`):
    `t` = `(* holdings-summary-bits-per-mark n)`; `ceil` when `(<i ceil t)`,
    tested first; else 64 when `(<i t 64)`; else `(shl (shr (+ t 7) 3) 3)`.
  - `holdings-summary-try` (`(-> (0 v CryptoForm) (0 k CryptoForm) (MarkAlg v) (refine I64 (>= 1) (<= 16)) (MarkDigest k) I64 (List I64) (List (MarkDigest v)) I64 I64 (Maybe (HoldingsSummary v k)))`,
    `a nk p salt ps ds m ceil`): `bits` the filter at `m`; when
    `(holdings-summary-judge (holdings-summary-count-set bits 0 0) m nk)`,
    `(some (holdings-summary a nk p salt bits))`; else `none` when `m` is
    not below `ceil`; else itself at `(min (* 2 m) ceil)`.

  ```
  (def holdings-summary-build-under
    (-> (0 v CryptoForm) (0 k CryptoForm) I64 (MarkDigest k) (List (MarkDigest v))
        (Maybe (HoldingsSummary v k)))
    (lam (v k ceil p ds)
      (let (nk holdings-summary-k)
        (case (<i nk 1) (true none) (false
        (case (<i 16 nk) (true none) (false
        (cond ((<i ceil 64) none)
              ((<i holdings-summary-ceiling-bits ceil) none)
              ((not (=i (band ceil 7) 0)) none)
              ((not (=i (blen (mark-digest-bytes k p)) 24)) none)
              (else (case (holdings-summary-salt v ds 0 (fnv1a (brepeat (pack-u16 0) 0)))
                ((pair n salt)
                  (holdings-summary-try v k (mark-alg-canon v) nk p salt
                    (holdings-summary-prefixes salt nk 0) ds
                    (holdings-summary-m0 n ceil) ceil))))))))))))

  (def holdings-summary-build
    (-> (0 v CryptoForm) (0 k CryptoForm) (MarkDigest k) (List (MarkDigest v))
        (Maybe (HoldingsSummary v k)))
    (lam (v k p ds) (holdings-summary-build-under v k holdings-summary-ceiling-bits p ds)))
  ```

  - `holdings-summary-enc` (`(-> (0 v CryptoForm) (0 k CryptoForm) (HoldingsSummary v k) Bytes)`):
    `n` = 34 plus `(blen bits)` under the two length guards; one
    `seal-bytes n` fill of zeros, `holdings-summary-put-at` 0
    `(mark-alg-byte v a)`, `holdings-summary-put-at` 1 `nk`,
    `holdings-summary-put-from` 2 the party's bytes 24,
    `holdings-summary-put-word` 26 the salt, `holdings-summary-put-from` 34
    `bits` `(blen bits)`.
  - `holdings-summary-party-same` (`(-> Bytes Bytes I64 Bool)`, `b e j`):
    `(bget b (+ 2 j))` equals `(bget e j)` for every `j` below 24; called
    only after `(blen e)` is 24 and `(blen b)` at least 42.
  - `holdings-summary-salt-at` (`(-> Bytes I64 I64 I64)`, `b j acc`): the
    `bor` of `(shl (bget b (+ 26 j)) (* 8 j))` for `j` from 0 to 7.
  - `holdings-summary-dec` (`(-> (0 v CryptoForm) (0 k CryptoForm) (MarkDigest k) Bytes (HoldingsSummaryRead v k))`,
    `e b`), each test before the read it guards: `hsr-length` when
    `(blen b)` is below 42 or above 2097152; `(mark-alg-of-byte v (bget b 0))`,
    `none` answering `(hsr-alg (bget b 0))`; `kb` = `(bget b 1)`, the two
    `case` guards answering `(hsr-k kb)`; `hsr-other-party` unless
    `(blen (mark-digest-bytes k e))` is 24 and
    `holdings-summary-party-same` holds; `x` =
    `(holdings-summary-count-set b 34 0)` and `m` = `(* 8 (- n 34))`,
    `(hsr-fill x m)` unless `(holdings-summary-judge x m kb)`; else
    `(hsr-ok (holdings-summary a kb e (holdings-summary-salt-at b 0 0) (holdings-summary-copy (- n 34) b 34)))`.
    The fill is counted over the input before the copy, so a refused value
    allocates nothing.
  - `holdings-summary-claims` (`(-> (0 v CryptoForm) (0 k CryptoForm) (HoldingsSummary v k) (MarkDigest v) Bool)`):
    `m` = `(* 8 (blen bits))`; `true` when `(<i m 64)`; else
    `holdings-summary-all-set` over `(holdings-summary-prefixes salt nk 0)`,
    which reads bit `(band x 7)` of byte `(shr x 3)` of `bits` for each
    prefix's index `x`, `true` on a byte past `(blen bits)`, `false` at the
    first clear bit, `true` when every bit is set.

- **Size:** M, about 190 lines.

### Step 3: the fixtures

- **Target:** `tools/test/samples/e405/`, new. Each file opens with a
  one-line header naming its rows; none spells `insecure` or `fnv1a-64`;
  names take `hsf-`. Phase 44 compiles only `tools/test/samples/*.chiral`
  at the top level (`tools/test/user-refusal.sh:62`).
  - `rows.chiral`, no `compile-main`; imports `prelude/prelude`,
    `prelude/list`, `prelude/fnv1a`, `ports/stdio`,
    `protocol/shrednet/crypto-form`, `protocol/shrednet/mark`,
    `protocol/shrednet/holdings-summary`. Every row instantiates `v` at
    `mark-crypto-form` and `k` at `party-crypto-form`. The party `P` is
    `party-of "key"`'s digest, `Q` `party-of "other"`'s; a mark of a string
    is `mark-of`'s digest of its bytes; `D(j)` is the mark of `i64->str j`.
    Entry `hsf-rows` at `(=> I64 I64)` prints, in order, then `end`, and
    answers 0, asserting nothing. Bytes print as space-separated decimals.
    - `c1 <n> <len> <same|differs|refused>` for `n` in 0, 1, 2, 100, 10000
      over `D(0)` to `D(n-1)`: the encoding's length, then whether
      `holdings-summary-dec` with `P` expected answers `hsr-ok` whose
      encoding equals the first;
    - `g1 <bytes>`: the encoding over the empty hold for `P`; `g2 <bytes>`:
      over the marks of `"a"` then `"b"`;
    - `c2 <n> <count>`: members of the hold not claimed, for each `n` of c1;
    - `c3 same|differs`: two builds over `D(0)` to `D(99)`, encoded;
    - `i1 <count>`: over `i` 0 to 15, the digests of `"a"`, `"b"`, `"key"`
      and `m` in 64, 1000, 100000, the cases where
      `(holdings-summary-index (holdings-summary-prefix s i) d m)` differs
      from `(% (shr (fnv1a <33 B>) 1) m)`, the 33 B built by `bcat` of the
      salt's 8 bytes little-endian (`pack-u32` of the low word, then of
      `(shr s 32)`), one byte `i` and the digest, for the salts
      `-3750763034362895579` and `4649524112956081342`;
    - `q1 <count>`: the build over the marks of `"in<j>"`, `j` below 10,000,
      tested against the marks of `"out<j>"`, `j` below 100,000, the count
      claimed;
    - `d1 <count>`: prefixes of `g1`'s bytes of length 0 to 41, the count
      answering `hsr-length`; `d1c <arm>`: `g1`'s bytes with zero bytes up
      to 2,097,153 in all;
    - `d2 <ok> <alg>`: `g1`'s bytes with byte 0 set to each of 0 to 255, the
      counts of `hsr-ok` and of `hsr-alg` carrying that byte;
    - `d3 <byte> <arm> <carried>` for byte 1 at 0, 17 and 255, and
      `d3 <byte> <arm>` at 1 and 16;
    - `d4 tail <arm>`: `g1`'s bytes decoded with `P`'s digest with its byte
      23 set to 1, built by the open constructor under `the`; `d4 other <arm>`:
      decoded with `Q` expected; `d4 short <arm>`: with `P`'s first 23 bytes;
    - `d5 <k> <x> <arm>`: an 8,226 B value, header `1`, `k`, `P`, salt 0,
      and a filter of 8,192 B whose first `x` bits are set, for every `k`
      from 1 to 16 at `x = F[k]` and `x = F[k] + 1`; `d5 ones <arm>`: `k = 7`
      and every bit set;
    - `b1 none <a> d0 <b> d1 <c> …`: for `n` from 0 to 2,000 over `D(0)` to
      `D(n-1)`, the count of `none` and of builds by doublings, read by
      decoding each build and comparing its `m` with `holdings-summary-m0`
      at the ceiling; `none` always printed, each `d<j>` in rising `j` only
      when its count is not zero;
    - `b2 <n> <ceil> <none|some>` for `holdings-summary-build-under` over
      `D(0)` to `D(n-1)`: `10 64 none`, `3 64 some`, `3 56 none` (below 64),
      `3 68 none` (not a multiple of 8), `3 72 some`, `3 16776952 none`
      (above the def), each refusal guard read alone;
    - `p1 <true|false>`: `holdings-summary-publish-canon`.
  - `b3.chiral`, entry `hsf-b3`, compiled only when Q2 admitted B3: the
    build over 1,760,000 marks `D(j)`, printing `b3 none` or `b3 some`.
- **Size:** M, about 230 lines over two files.

### Step 4: the judge

- **Target:** `prog/gate-holdings-summary.chiral`, new.
- **Change:** a raw entry module, entry `gate-holdings-summary-main`,
  importing `prelude/prelude`, `prelude/list`, `prelude/string`,
  `ports/ports`, `runtime/proc`, `evidence/expect`, `evidence/gate-judge`;
  no `protocol/` or `typing/` module, no `extern`, `porttype`, `str-sub` or
  `bslice`, and no atom `insecure` or `fnv1a-64`. Names prefixed `ghs-`.
  Its header lists inputs, rows and mutants, as
  `prog/gate-refine-empty.chiral:1-35` does. Inputs on stdin: `cc <path>`;
  `scratch <dir>`; `set base <dir>` and `mut <H> <dir>` for each mutant of
  §4 (a set holds `rows.blob`, `b3.blob` when present, and the module
  sources it was resolved over); `mode full`. Each blob compiles as a child
  through `gj-run-argv`, then runs as a child, `E385` Step 5's form. Every
  golden of §4 is a literal; the judge computes none. The base set must read
  every row ok. Under `mode full` each `mut` set is first checked to hold a
  module source different from the base set's (equal reads that mutant red
  as unapplied), then judged by the same row functions, its whole red set
  compared with §4's table. A rows child that fails to compile, or exits
  non-zero, or prints no `end`, reds every rows line; H11's red set is that.
  The judge prints one line per row and per mutant and exits 0 only when
  every row is ok and every red set matches.
- **Size:** L, about 280 lines.

### Step 5: the front end

- **Target:** `tools/test/holdings-summary.sh`, new.
- **Change:** the header and body of `tools/test/route.sh`: it judges
  nothing. `CC` from `CHIRALITY_COMPILE`, else `bin/chirality-bin`;
  `judge.sh` sourced; `JUDGE="$REPO/prog/gate-holdings-summary.chiral"` on
  one line. A `set_of LIB DIR` helper resolves each fixture with
  `chirality_blob_file "<lib>:$REPO/prog"`, appends its `compile-main`
  (`(hsf-rows x)`, `(hsf-b3 x)`), and copies
  `protocol/shrednet/holdings-summary.chiral` and
  `protocol/shrednet/mark.chiral` from that lib. The base set resolves over
  `$REPO/lib`. A `mutant LABEL FILE NEEDLE REPL` helper copies `lib/` to a
  scratch directory (refusing a symlink) and applies the edit with
  `route.sh`'s `edit` (`tools/test/route.sh:46-54`; refused unless the
  needle matches once and the file changed; a refused edit hands in the base
  sources, which the judge reads red); §4's mutants are its calls. The judge
  is built with `judge_build "$JUDGE" gate-holdings-summary-main`
  (`tools/test/judge.sh:51`) and run last, its lines on stdin. No `timeout`
  and no stderr file: every deadline is the judge's
  (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 90 lines.

### Step 6: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** `run_phase 189 "the holdings summary: judged from its own bits, every refusal an arm, the builder held to the reader's judge (E405)" holdings-summary.sh`
  after the last `run_phase` line, found by name, cut against the index's
  copy (`git show :tools/test/run-tests.sh`) and staged by
  `git apply --cached`, the line also added to the working copy, so no other
  lane's hunk enters it; `E385` Step 7's procedure.
- **Size:** S, one line.

### Step 7: the ledger

- **Target:** `docs/elements/ledger.md`, the `E405` row at `:658`.
- **Change:** state `built`, naming Phase 189, its rows, its run mutants,
  Q2's reading, and that the router rows are `E381`'s G17 to G20.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule
> in [[working-discipline]]: build-new, test, promote, generations from the
> same blob until two consecutive agree, a non-empty check before every `cmp`,
> a stop at `C4`. A comment-only edit counts. Steps 1, 2 and 4 touch only
> leaves: nothing the compiler imports reaches `protocol/shrednet/` (§2's
> closure row), so they are built and run and owe no generation
> (`docs/definitions/working-discipline.md:23`, `:72`). Nothing is promoted.
> The stage changes `lib/`, `prog/` and `tools/` and runs the suite, so it
> runs as the one gate stage live
> (`docs/decisions/decision-dispatch-cadence.md:56-60`), and as the one
> lib-touching build in flight.

## 4. Conformance gate

- **Baseline:** no summary type exists and no phase reads one; Phase 189 is
  absent; Phase 174 reads `exempt lib/protocol/shrednet/mark.chiral <N>`.
- **Expected:** Phase 189 prints every row ok on the base set and each
  mutant's red set as pinned below; Phase 174 reads `<N+3>` with its rows
  and red sets unchanged; Phases 138 and 139 green.
- **Named phase:** Phase 189, `tools/test/holdings-summary.sh`.

**The rows**, goldens from the mirror (§2) and from the design's computed
figures:

| row | line(s) | holds |
|---|---|---|
| C1 | `c1 0 42 same`, `c1 1 42 same`, `c1 2 42 same`, `c1 100 159 same`, `c1 10000 12534 same` | build, enc, dec round-trip at five sizes; `m0` from `10n` (1,000 bits at 100, 100,000 at 10,000) |
| G1 | `g1 1 7 236 16 91 54 25 74 201 61` then sixteen ` 0`, then `37 35 34 132 228 156 242 203` and eight ` 0` | the empty hold: `alg` 1, `k` 7, `P`'s digest with its zero tail, the salt the offset basis little-endian (FD-238's `""` vector), 64 zero bits |
| G2 | `g2 1 7 236 16 91 54 25 74 201 61` then sixteen ` 0`, then `190 68 92 231 139 109 134 64 0 34 0 15 1 84 129 128` | the marks of `a` then `b`: the salt 4649524112956081342, asymmetric under byte reversal; 14 indices setting 13 bits, bit `x & 7` of byte `x >> 3` |
| C2 | `c2 <n> 0` for each `n` of C1 | no false negative |
| C3 | `c3 same` | decision 9: no draw, one set one encoding. No mutant (`records/author-calls.md:550`): the module reads no entropy, clock or address, so no edit of its text makes two builds over one hold differ; G1 and G2 pin the bytes a draw would move |
| I1 | `i1 0` | the prefix state equals decision 5's 33 B hash, 288 cases |
| Q1 | `q1 811` | 0.811% over `10^5` outsiders at `n = 10^4`, `b = 10`, `k = 7`, against the derived 0.82% and its standard deviation 0.029% (design `:527-532`): within 0.4 deviations. The probe Q1 the design owed, held as a row |
| D1 | `d1 42`, `d1c length` | length refused below 42 and above 2 MiB, before any read |
| D2 | `d2 1 255` | the one `alg` byte |
| D3 | `d3 0 k 0`, `d3 17 k 17`, `d3 255 k 255`, `d3 1 ok`, `d3 16 ok` | `k` in 1 to 16, the byte carried |
| D4 | `d4 tail other-party`, `d4 other other-party`, `d4 short other-party` | the party compared whole with the expected digest's bytes, the tail included; another width refused the same way |
| D5 | `d5 <k> <F[k]> ok` and `d5 <k> <F[k]+1> fill` for `k` 1 to 16 (`F` as decision 7 lists it), `d5 ones fill` | every bound of the table, at the bound and one past |
| B1 | `b1 none 0 d0 1989 d1 12` | every build from 0 to 2,000 marks passes its own judgement; 12 needed one doubling (the first at `n = 21`) |
| B2 | `b2 10 64 none`, `b2 3 64 some`, `b2 3 56 none`, `b2 3 68 none`, `b2 3 72 some`, `b2 3 16776952 none` | at the ceiling a refusal answers `none`; a ceiling below 64, not a multiple of 8, or above the def is refused, each guard by its own line |
| B3 | `b3 none`, only when Q2 admitted it | the full ceiling: 1,760,000 marks pass 1,748,866 |
| P1 | `p1 false` | the canonical setting, `records/author-calls.md:817` |

**The mutants**, each a needle matching once in Step 1's or Step 2's text.
Red sets for H3, H4, H5 and H13 are the mirror's readings under the same
edit; the others are derived from the code path.

| # | edit (file: needle → replacement) | breaks | red set |
|---|---|---|---|
| H1 | summary: `(holdings-summary-judge x m kb)` → `true` | the reader's fill bound | D5 (every `fill` line reads `ok`) |
| H2 | summary: the dec's `holdings-summary-party-same` test → `true` | the party binding | D4 (`tail` and `other` read `ok`; `short` stays refused by the width test) |
| H3 | summary: in `holdings-summary-prefix`, the byte `i` written at 8 → `0` | every index one bit | G2, I1, Q1 (`q1 9520`), B1 (`b1 none 0 d0 2001`); C2 green |
| H4 | summary: `holdings-summary-put-word`'s `(band (shr w (* 8 j)) 255)` → `(band (shr w (* 8 (- 7 j))) 255)` | the salt big-endian | G1, G2, I1, C1, Q1 (`q1 860`), B1 (`d0 1992 d1 9`); see the note below |
| H5 | summary: in `holdings-summary-set`, `(shl 1 (band x 7))` → `(shl 1 (- 7 (band x 7)))` | the builder's bit order apart from the test's | G2, C2 (9,913 of 10,000 unclaimed at `n = 10^4`), Q1 (`q1 908`); B1 green (a byte's popcount is unchanged) |
| H6 | summary: in `holdings-summary-try`, `(<i m ceil)` → `false` | the doubling | B1 (`b1 none 12 d0 1989`) |
| H7 | summary: `(def holdings-summary-publish-canon Bool false)` → `true` | the ruling | P1 |
| H8 | `mark.chiral`: in `mark-alg-of-byte`, `(=i x 1)` → `(<i 0 x)` | the one `alg` byte | D2 (`d2 255 1`) |
| H9 | summary: the dec's `(<i n 42)` → `(<i n 34)` | the length floor | D1 (`d1 34`: lengths 34 to 41 decode) |
| H10 | summary: the dec's `(<i 2097152 n)` → `false` | the ceiling | D1 (`d1c ok`) |
| H11 | summary: the dec's `(<i 16 kb)` → `false` | `k`'s bound | every rows line: the refined field refuses the load (`load: cannot prove refinement`), the type holding the bound |
| H12 | summary: `((=i nk 16) 49145)` → `((=i nk 16) 49146)` | one table entry | D5 (`d5 16 49146` reads `ok`) |
| H13 | summary: in `holdings-summary-salt`, `(fnv1a-go (mark-digest-bytes v d) 0 acc)` → `acc` | the salt ignores the hold | G2, Q1 (`q1 806`), B1 (`d0 1986 d1 15`); G1 green, its salt already the basis; C3 green |
| H14 | summary: in `holdings-summary-claims`, `(<i m 64)` → `true` | a test that reads nothing | Q1 (`q1 100000`); C2 green |
| H15 | summary: in `holdings-summary-build-under`, `(<i holdings-summary-ceiling-bits ceil)` → `false` | the def's cap on the ceiling | B2 (`b2 3 16776952 some`) |
| H16 | summary: in `holdings-summary-try`, the `none` answered when `m` is not below `ceil` → `(some (holdings-summary a nk p salt bits))` | the ceiling refusal: a refused filter published | B2 (`b2 10 64 some`), B3 (`b3 some`) when Q2 admitted it |

H4's mutant edits the one writer both the prefix and the encoder share, so
the indices and the header move together; the decoder reads little-endian,
so C1's re-encoding differs from the first. A mutant that moved the encoder
alone would leave I1 green and redden G1, G2 and C1.

- **Mutant:** H1 to H16, each run by the front end and judged by its pinned
  red set; every row but C3 (declared above) is reddened by a mutant aimed
  at it, D3 by H11's load refusal. H15 and H16 are derived from the code path and read on an
  independent mirror of decisions 4 to 10 at this SPEC's audit. The design's
  list maps as: fill bound dropped H1; party check
  dropped H2 (its R5 half is `E381`'s M29 and G19); index number left out
  H3; doubling dropped H6; canonical setting flipped H7; reorder in place of
  skip, the gated router reading open summaries and the setting ignored by
  the publish are `E381`'s M26, M28 and M30; the branch reading a joined party's summary (R1) and the hear's party test dropped (R6), added by the design's §11 (`docs/arcs/parts/shrednet-SN20.md:526`), are `E381`'s too, numbered by the revisit of its SPEC that `SN18` §17 owes.
- **Done when:** Phase 189 prints every row of the table above ok on the
  base set and every mutant's red set exactly as pinned, Phase 174 reads
  the exempt count `N + 3` with its own rows ok, and Phases 138 and 139 stay
  green.

## 5. Residue and links

- **Deliberately unbuilt:** the router's skip, `summaries`, the hear and the
  publish, and rows R1 to R7, which `E381` §11 builds after this element
  (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:744-863`).
  The gated hold and the per-grant summary (`shrednet/SN27`,
  `shrednet/SN22`). The secure `alg`, a keyed or drawn salt, K1 and K3
  (`shrednet/SN32`, item 4 of the design's "What the call fixes",
  `:404-407`): the index hash is FNV-1a-64 called in this module, so
  `SN32` revisits this module as that item says, and the three arm defs of
  Step 1 move with `mark.chiral`'s arms. Size classes for the length
  (`shrednet/SN36`). Constructors open until `enforcement/N54` (decision
  17): `claims` and `enc` stay total on a hand-built value.
- **For the orchestrating session:**
  1. `E381` §11 (in re-audit, not edited here) calls the face without the
     explicit erased indices (`:762`, `:776-777`); every face here takes
     `(0 v CryptoForm) (0 k CryptoForm)` first, `E385`'s form, so its calls
     carry both. A pointer for its re-audit, no change to its shape.
  2. `E394` Step 2 and `E391` Step 2a read the exempt literal at 6 and 8;
     whichever lands after this element reads 3 more. A pointer each, with
     this SPEC as trigger. `E391`'s `enc-mark` and `dec-mark` can call
     `mark-alg-byte` and `mark-alg-of-byte` in place of their own byte-0
     cases, which moves its literal by less; that is `E391`'s to weigh.
  3. Q2's reading goes to the ledger row; if B3 is dropped, B2 stands for
     the ceiling.
- **Follow-on:** `E381` (its §11), `E402`'s signpost field (`none` until a
  node's setting is on), `shrednet/SN27`, `shrednet/SN22`, `shrednet/SN32`,
  `shrednet/SN36`, `shrednet/SN45` (cover only where a profile turns
  publishing on).
- **Related:** [[arcs/parts/shrednet-SN20]], [[arcs/shrednet-arc]],
  [[elements/specs/E385-insecure-mark-values-address-typed-SPEC]],
  [[elements/specs/E381-router-hop-way-fields-hoptable-SPEC]],
  [[elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC]],
  [[elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC]],
  [[elements/specs/E354-parcel-codec-every-parcel-header-SPEC]],
  [[elements/specs/E402-signpost-fourth-verb-partys-current-SPEC]],
  [[records/author-calls]] `:817`, FD-242, FD-238, FD-96 §5.

Every `E#` named here is already minted.

## 6. SPEC audit, 2026-11-22

**PASS, text-level.** No FLAG. Read with the working tree; no build, probe
or suite run. The stage's mirror was read and run, and its rules checked
against the design: index `(fnv1a(salt LE8 ++ [i] ++ digest24) >> 1) mod m`
(decision 5), `m0` and the ceiling (4, 6), the judgement and `F` (7; the
sixteen values equal both the float formula and the exact integer bound
`100 f^k <= 65536^k`), doubling capped and `none` at the ceiling (8), the
salt folded over the digests in the order given (9), the byte form with the
salt little-endian and bit `x & 7` of byte `x >> 3` (10), and the digest as
`E385`'s `mark-make` writes it. An independent re-implementation of those
rules reproduces G1, G2, `q1 811`, B1 with its first doubling at 21, every
C1 length and the B2 lines; the four mirror red sets (H3, H4, H5, H13) model
their edits faithfully. Ten FIXes:

1. Q1 held only `q1`, `g1`, `g2` and `b1`; the `c1` lengths and two `b2`
   lines are mirror readings too, so Q1 now holds every line §4 takes from
   the mirror before any golden is written.
2. B2's `3 60` read two guards at once (below 64 and not a multiple of 8);
   now `3 56` and `3 68`, each guard by its own line.
3. B2, B3 and C3 had no aimed mutant, against `records/author-calls.md:549`,
   which §2 cites: H15 (the def's cap, red B2) and H16 (a refused filter
   published at the ceiling, red B2 and B3) added; C3 declared per `:550`.
   §1 and §4 count sixteen.
4. B1's line form now says each `d<j>` prints only when not zero, as H3's
   and H6's red readings already assumed.
5. Step 0 read `N` as 6, 8 or 12; `E391` builds after `E381`, which builds
   after this element, so `N` is 6 or 8. Step 1's append point likewise.
6. Step 1 named `E394`'s M1 to M4; its mutants are M1 to M9.
7. Step 1's size: 13 lines added, not 14.
8. §2's `run-tests.sh` span: the 165 line is at `:442`.
9. §2's copy-loop citation into `E391`: `:782-783`, not `:784-786`.
10. §2's prior-art sentence names `:550` beside `:549`.

Residue settled as pointers, appended so no cited line moves: `E381` SPEC's
end (its §11 calls pass `v k`), `E394` SPEC's end and `E391` SPEC's end (the
exempt literal 3 higher once this element lands). Prior art: §2's stands
(FD-242, FD-238); no outside claim was added. Next: implement, after
`E341`, `E342` and `E385` land.

## 7. ⚑ SN-57 carried, and the SPEC re-audit, 2026-11-22

The design's revisit SN-57 (`docs/arcs/parts/shrednet-SN20.md` §11
`:738-811`, re-audited PASS at §12) narrowed decision 11 to a party nothing
joined and made the hear admit a summary only for a party in `peers-heard`
and not in `joined` (decision 12), R1 and R6 following, with two mutants
added to the design's list. Nothing in this module moves: the type, the
builder, the encoder, the decoder, `holdings-summary-claims`, Steps 0 to 7,
the rows and H1 to H16 stand, since the check, the hear and rows R1 to R7 are
`E381` §11's (§1 non-goals, §5). Written in place: §1's chosen-shape line
(`:46`) names the narrowed check and the hear's admission, and §4's mapping
(`:577`) gives the two new design mutants to `E381`, numbered by the revisit
of its SPEC that `SN18` §17 owes. No line moved.

**Re-audit: PASS, text-level, one fix, no FLAG.** No build, probe or suite
run.

- **Citation truth.** The design's §11 spans `:738-811`, §12 follows at
  `:813`; decisions 11 and 12 at `:323-324`; the design citations the SPEC
  already held (`:281-330`, `:359-386`, `:404-407`, `:527-532`, `:640-697`)
  keep their lines, the design having been edited in place. FIX: §4's mapping
  cited the new mutants at `:525-526`; they sit on `:526` alone.
- **Code-forces honesty.** No target this SPEC opens changed; §2's rows stand.
- **Plan sizing.** No step changed.
- **Gate soundness.** Every row keeps its aimed mutant; the two new design
  mutants are router mutants, red on `E381`'s G17 and G19 once its revisit
  writes them, and none is claimed here.
- **Residue.** Every `E#` named is minted. For the session: the `E381` SPEC
  revisit carries the hear's party test and refusal arm, the drop by the same
  test, `hop-table-summary-full` withdrawn as unreachable, G19's two refusals
  and the two mutants (design §11, *"What `E381`'s SPEC must carry"*).

Prior art: FD-247 and FD-242, as the design's §11; no outside claim added
here.
