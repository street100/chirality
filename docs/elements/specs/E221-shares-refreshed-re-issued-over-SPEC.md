---
element: E221
slug: shares-refreshed-re-issued-over
title: "**Shares refreshed and re-issued over E220: refresh consumes k shares of one split, rebuilds inside the ceremony, and splits the same …"
design: arcs/parts/crypto-primitives-K62.md
status: implemented
updated: 2026-10-08
---

# E221 SPEC: **Shares refreshed and re-issued over E220: refresh consumes k shares of one split, rebuilds inside the ceremony, and splits the same …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K62.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

**The module can be built as soon as E220's module lands. The gate cannot be
built until E208 lands.** Step 1 writes the module and waits only on E220's
steps 1 and 2. Steps 2 and 3 are the native gate. They wait on E208's floor,
because every gate is chirality (`records/author-calls.md:546`), and on the
bounded child run that E208's `gj-run` needs (`records/author-calls.md:703`).
That run's roster row is not yet opened. No `enforcement/N52` exists, since the
enforcement roster ends at `N51` (`docs/arcs/enforcement-arc.md:605`). Until
step 2 lands, the module is `built` and not `enforced`.

- **After this runs:**
  - `lib/crypto/shamir-refresh.chiral` holds:
    - `RShare`, an E220 `Share` under a run-time split index;
    - `sr-join`, E220's join behind an index check;
    - `sr-refresh`, which joins k shares of the current split and splits the same
      secret again under the caller's fresh coefficients and a strictly greater
      index. Its share-list parameter is quantity 1;
    - `sr-reissue`, which evaluates the current split at one holder's declared
      nonzero index.

    Every refusal is a value: x = 0, an undeclared x, a set whose shares carry
    two indices, a set whose index is not the ceremony's current one, a new
    index that does not climb, and E220's own join and split refusals passed
    through.
  - A native judge on E208's floor runs a fixture built from the module and
    checks what it prints against references it computes itself, by lookup in
    a product table parsed from TSSDRAFT's EXP and LOG. It never runs a field
    multiply and never imports a crypto module. Each mutant the catalog row
    names turns at least one row red.
- **Chosen shape:** Shape B, the design's §5 call
  (`docs/arcs/parts/crypto-primitives-K62.md:267-286`). The re-split happens
  inside the ceremony, plus re-issue at an index. The element is its own module
  over E220 and not a section of E220's file (Shape D refused, design
  `:244-256`). `native-protocol/N7` builds it beside E220.
- **The calls the design handed to this SPEC, taken here:**
  - **One `lib/` file or a section of E220's module (design `:330-331`):
    its own file.** E220's SPEC is `audited`, and its file and mutant list are
    fixed by its catalog row. A section would widen both, which is Shape D.
  - **The split index climbs: `nix > cur`, not only `nix ≠ cur`.** The design
    writes i′ ≠ i (`:212`). The run-time guard compares a set's index with the
    ceremony's current one. If an index could recur (1 → 2 → 1), an old set
    would pass that comparison again. A strictly climbing index makes "the old
    set refused" hold across any number of refreshes. This tightens the
    design's inequality and does not change its shape (§5 revisit note).
  - **Which set is consumed.** `sr-refresh`'s set parameter is quantity 1.
    `sr-reissue` and `sr-join` read their set at ω. The design consumes on
    refresh only (`:210-211`; translation §4 row 13), and a ceremony may
    re-issue to two missed holders from one joined set.
- **Non-goals:**
  - Shares of zero, for separate holders or on the masks (design Q2 and Q15).
  - The mask variant. It stays with `key-custody/KC31` and `KC82` (Q15).
  - What a reseal does with an absent factor. `records/author-calls.md:582`,
    `KC33`, stays unanswered (Q4).
  - When a refresh runs (`KC82`, Q6).
  - Where `cur` is kept between ceremonies (`KC82`'s register custody).
  - The seal and the delivery of a re-issued share (`K64`, `native-protocol/N8`).
  - A bad share (`K61`).
  - Changing k across a refresh. `sr-refresh` keeps the joined t and takes n as
    an argument under E220's `t ≤ n ≤ 255`.
  - One-use coefficients (`K55`, `:704`). They stay `Bytes`, as in E220.
  - E214's brand (GAP-29).
  - Constant time (`K54`).

## 2. What the code forces

Measured 2026-10-04 at `acb601b`. The probes are raw `.chiral` files under
`/root/.claude/hermes/cache/scratch/e221/`, each with a `compile-main` def and
run with `bin/chirality run FILE`. Wall times include the compile. None is in
the tree. The design's own probe, `k62/rf.prog`, re-ran in 2.94 s.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| E220's module | `sh-split` and `sh-join` to compose (design `:328-330`) | `lib/crypto/` holds `chacha`, `keccak-p` and `poly1305`, and nothing named `prim` or `shamir`. E220's SPEC is `audited`. Its step 2 plans `Share`, `SplitR`, `sh-split`, `JoinR` and `sh-join` (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:213-238`). `sh-take` appears only in its M-K1 mutant (`:370`), and the point scan is named only as `PxR` (`:231-232`). `sh-px` and `sh-take` are the worked example's names (`docs/examples/N07-shamir-gf256.md:249-250`) | constrains: step 1 **waits on E220 step 2** and re-reads those names as landed |
| a point other than zero | the join's weights with 0 replaced by x_j (design `:218-219`) | E220's `sh-join` computes weights at zero only (E220 SPEC `:231-235`). No exported weight takes a point | constrains: E221 holds its own `sr-w-at`, w_i(u) = Π_{j≠i} (u ⊕ x_j)·inv(x_i ⊕ x_j), over `crypto/prim`'s `gf-mul` and `gf-inv`. E220's weight is not widened |
| a split index on a share | E214's brand, with a run-time comparison until GAP-29 (design Q8) | E220's `Share` is `(share (px I64) (py Bytes))` with no index. E214 is `design`, and its lowering waits on GAP-29 (`records/lenses/gaps.md:397`) | constrains: `(data RShare () (rshare (six I64) (sh Share)))` wraps E220's record. It has no function field, so the lowering gap stays clear (translation §4 row 5) |
| "the old set consumed linearly" | a linear binder (design `:210-211`; translation §4 row 13) | Probes `c-once`, `c-twice`, `l-once`, `l-twice` and `c-twice-w`, below. A quantity-1 parameter is honoured for a caller that binds the set at 1. A caller that binds it at ω refreshes twice, and both compile, because a record or `List` never registers as linear (`records/lenses/problems.md` PRB-113, open, no owner) | constrains: the binder is written, and it carries a compile row. Against an ω holder the guarantee is the run-time index comparison. §4 states the limit |
| a quantity-1 field in the set | not assumed | Probes `e-ok`, `e-dup`, `e-drop` and `u-mut`. A token field at quantity 1 refuses a double use only when the caller is at 1 as well, and with the field at ω (`u-mut`) an ω caller still compiles. A quantity-1 field read inside an ω argument is refused for scaling (`b9`, `c3`) | constrains: not taken. It adds nothing over the parameter until PRB-113 closes |
| the stale mix | *"an old share joined with a new one wrong on every row"* (catalog row; design bit 1) | Probe `rf3`. Under Shape B's fresh split, old-at-1 and new-at-2 join to s on **exactly 256 of 65,536** rows, the rows where the old a1 equals the new coefficient. The design measured 0 because it refreshed by adding zero with b1 = 91 ≠ 0 | constrains: the gate's row asserts 256 at the declared coefficients, and the refusal does not rest on wrongness. A wrong secret 255 times in 256 is still silent, so the index check carries the refusal (§5 revisit) |
| names | the prefixes `sr-`, `rf-`, `ri-` and `sj-` | `grep -rnoE '\((def|declare|data) (sr-…|rf-…|ri-…)'` and `'\((jr|sx|ri|rf|sr)-'` over `lib/` and `prog/` return nothing | agrees: the implement run greps every new top-level name again before it lands |
| the compiler's closure | no file in it imports `crypto/` | the E220 SPEC's check gives 0 `(module crypto/` (E220 SPEC `:98`) | agrees: no generations are owed, and each step re-runs the check |
| the judge floor and its file kind | E208, native (design Q11) | as E220 §2: no `gate-judge` and no `judge_build`, and E208's ledger row reads `design` (`docs/elements/ledger.md:479`). A judge is raw `.chiral` plus the `.port` files it imports (`records/author-calls.md:698`), and imports nothing it judges | constrains: steps 2 and 3 **wait on E208** steps 1 to 3 and on the bounded child run of `:703`, which `gj-run` needs. That call reads `unreviewed`, and its roster row is not yet opened. No `enforcement/N52` exists (`docs/arcs/enforcement-arc.md:605`) |
| the fixture's output size | none | the k = 2 domain printed through the module is about 6 × 256 B × 256 splits ≈ 393 KB raw, ≈ 786 KB as hex. That is four times E220's unmeasured 197 KB | constrains: T0 measures the capture first. If it fails, the fixture splits by a1 range into separate entry defs, the E220 fallback |
| the phase number | a new phase | the last registered phase is 38 (`tools/test/run-tests.sh:395`). 39 and 40 are claimed by the E206, E207 and E208 SPECs (E220 SPEC `:106`), and E220 takes the next | constrains: the first free number when step 2 commits |

**The probes, run.**

| probe | what it holds | result | wall |
|---|---|---|---|
| `rf2.chiral` | A mini module in Shape B: split, Lagrange at a point, index scan, `refresh` and `reissue`, under E220's masked multiply reading bit 8 of `R283`. Eight rows: the round trip at (2, 3) and (3, 5) over a 10-byte secret with a new index; reissue at x = n equal to the split's share; the refusals (x = 0, x > n, a mixed set, refresh to the same index); a table from EXP and LOG equal to the multiply on 65,536 pairs; then, by lookup alone, k = 2 refresh keeping s on all (s, a1), the stale mix at exactly 256, reissue at 3 exact, and k = 3 keeping s on all (s, a1) | exit 255, all eight green | 0.50 s |
| `rf3.chiral` | the k = 2 domain through the module's own calls, the fixture's shape. A 256-byte secret 0..255, 256 splits (one per a1), each refreshed at b1 = 91 under index 2 | exit 15: join = s on 65,536 of 65,536; reissue(3) = new share 3 on 65,536; forged mix = s on 256; the mix refused by index on 256 of 256 | 0.77 s |
| `cur` / `cur-m` | the old set offered after refresh, against the current index 2. In `cur-m` the comparison is skipped | 7 / **6**. The old set alone joins to s with no comparison, so the comparison is the whole guard | <0.2 s |
| `rr` / `rr-m` / `m-relabel` | the reuse row: each new share differs from the old share at its x in every byte, and the mix does not give s. `rr-m` hands the refresh the old coefficients. `m-relabel` evaluates the old polynomial under the new index | 3 / **0** / **0** | 0.12 s |
| `c-once` / `c-twice` / `c-once-mlin` / `c-twice-w` | refresh with `(1 s RSet)`. A caller at 1 refreshes once; a caller at 1 refreshes twice; the once-caller against a refresh declared at ω; the twice-caller at ω | 2 / **refused** (`linear binder usage mismatch`) / **refused** / 2 (PRB-113) | <0.1 s |
| `l-once` / `l-twice` | the same with a quantity-1 `(List RS)` parameter, one `case` at the top, and head and tail read freely | 7 / **refused** | <0.1 s |
| `climb` / `climb-m` / `climb-pre` | added by the SPEC audit. A quantity-1 `(List RS)` refresh that checks `(<i cur nix)` inside its top case: nix < cur refused, nix = cur refused, nix > cur accepted. `climb-m` weakens the check to `(not (=i cur nix))`, the design's i′ ≠ i. `climb-pre` puts the climb check before the case | 7 / **6** (nix < cur accepted) / **refused** (`linear binder usage mismatch`, `l` unused on the refusal arm) | <0.2 s |
| `p-sock` / `p-vec` | an ω binder of a `porttype` (`Secret`) and of a record with a quantity-1 field (`SockVec`) | refused at load / **0**, the PRB-113 gap reproduced | <0.1 s |

**Mutants, run against `rf2`.** Each is a one-token `sed` of the base.
`cmp` confirmed every mutant file differs from the base.

| mutant | change | exit | bit gone |
|---|---|---|---|
| M-OLDIX | refresh splits under `six` (the old index) and not `nix` | 254 | 1, the new-index check |
| M-WX | reissue evaluates at `x + 1` | 253 | 2, reissue exact |
| M-X0 | reissue's x = 0 arm compares against 999 | 251 | 4, the refusals |
| M-MIX | the index scan's mixed arm continues | 251 | 4, the refusals |
| M-REUSE | the refresh is handed the old coefficient string | **255** | none. The round trips are blind to reuse, so the reuse row `rr` is owed and convicts it (0) |

- **Constraints carried into §3:**
  - Own file; E220's names re-read as landed.
  - Its own point weight, `sr-w-at`.
  - `RShare` wraps `Share`.
  - The index climbs.
  - Quantity 1 on `sr-refresh` only, with PRB-113 stated as the limit.
  - The stale-mix row asserts 256 at the declared coefficients.
  - A reuse row of its own.
  - The judge's table is parsed from TSSDRAFT and read by lookup.
  - T0 measures the capture.
  - The gate steps wait on E208 and on the bounded child run of `:703`.
- **Refusals:** none. The live code admits Shape B. The climbing index and the
  stale-mix count refine the design's wording without changing its shape, and
  §5 names both as revisits.

## 3. Change plan (ordered, commit-sized)

**No step touches the compiler's closure.** Each step runs E220's closure check
before and after. It writes each blob to a file, checks both are non-empty,
`cmp`s them, and expects `(module crypto/` to count 0. A differing blob stops
the step, which then owes the full recipe of [[working-discipline]] up to `C4`.

**Open author calls this plan meets, none answered here:**
- `records/author-calls.md:582` (`KC33`), what a reseal does with an absent
  factor. It stays unanswered. `sr-reissue` is arithmetic any of its options
  can call.
- `:704`, the one-use carrier. The coefficients stay `Bytes`, and no step waits
  on it.
- `:660` and `:672`, constant time, `K54`'s.

**NEEDS-AUTHOR: none.** Every call this SPEC takes rests on a measurement in §2
or on a document that hands the call to this SPEC. The open calls above are
named and left open, and no step needs one of them answered.

### Step 1: the module, `crypto/shamir-refresh`. Waits on E220 step 2. Buildable once E220's module lands
- **Target:** new `lib/crypto/shamir-refresh.chiral`,
  `(module crypto/shamir-refresh (cat A) (alt upper))`, importing
  `prelude/prelude`, `prelude/list`, `crypto/prim` and `crypto/shamir`.
- **Change:**
  - `(data RShare () (rshare (six I64) (sh Share)))`.
  - `IxR`, which is `ix-one six`, `ix-mixed a b` or `ix-none`, and `sr-ix-scan`
    over a `(List RShare)`. This is `rf2`'s `ix-scan`.
  - `sr-w-at u xi l`, the Lagrange weight at the point u. `sr-at u l` gives the
    bytes of the interpolation at u.
  - `SJoinR`, which is `sj-ok Bytes` or one of these refusals:
    - `sj-stale have cur`;
    - `sj-mixed a b`;
    - `sj-join JoinR`, E220's refusal carried whole.

    `sr-join cur t l` checks in this order: the index scan, then `six = cur`,
    then E220's `sh-join t` over the stripped shares.
  - `RefreshR`, which is `rf-ok (List RShare)` or one of these refusals:
    - `rf-stale have cur`;
    - `rf-mixed a b`;
    - `rf-noclimb cur nix`, for nix ≤ cur;
    - `rf-join JoinR`;
    - `rf-split SplitR`.

    `(declare sr-refresh (-> I64 I64 I64 Bytes I64 (1 l (List RShare)) RefreshR))`,
    the arguments being cur, t, n, coefs, nix and l. The body cases `l` once
    at the top and reads the head and tail at ω (`l-once`'s form). Every check
    sits inside that case's `cons` arm, in this order: the climb, the index
    scan, the stale case. It then joins by `sh-join`, calls
    `sh-split secret t n coefs` and wraps every share at `nix`. A climb check
    written before the case leaves `l` unused on its refusal arm, and the load
    refuses it (`linear binder usage mismatch`, probe `climb-pre`).
  - `ReissueR`, which is `ri-ok RShare` or one of these refusals:
    - `ri-zero`;
    - `ri-undecl x`, for x < 0 or x > n;
    - `ri-stale have cur`;
    - `ri-mixed a b`;
    - `ri-join JoinR`.

    `sr-reissue cur t n x l` checks x first, then the index scan, then the
    stale case. It then runs E220's `sh-join t` over the stripped shares,
    whose count, point and length checks run before any inverse
    (E220 SPEC `:231-235`). E220 exports no point scan by name, so a
    `JoinR` refusal returns `ri-join` whole. Only on `j-ok` does it return
    `rshare cur (share x (sr-at x (ms-take RShare t l)))`, with `ms-take` from
    `prelude/list` (`lib/prelude/list.chiral:95`). The join's secret is
    discarded.
  - Branches read only public values: indices, x, t, n and lengths.
  - A header comment cites the design, `records/author-calls.md:604-605`, and
    PRB-113's limit on the quantity-1 parameter.
- **Check:**
  - The closure check, and `bin/chirality check` on a scratch root that imports
    the module.
  - `rf2`, `rf3` and `cur` re-run from a scratch root against the module, as a
    smoke test only.
- **Size:** M, about 110 lines.
- ⚑ **Built 2026-10-08** (`abe9167`). A scratch root refreshed at (2, 3), read
  the old set back as `sj-stale`, re-issued at 3 equal to the new share 3, and
  answered `rf-noclimb` and `ri-zero`; a quantity-1 caller compiled once and was
  refused twice. Blob 897,657 B identical, `(module crypto/` 0.
- ⚑ **2026-10-08, against the tree.**
  - **A variable pattern arm does not bind.** `(r (sj-join r))` loads as
    `unknown name r`, so each pass-through binds the result with `let` and
    cases it with `_`.
  - **`sr-reissue` also refuses x > 255** as `ri-undecl`, beside x < 0 and
    x > n, so no x reaches E220's join that its `j-badx` would refuse.
  - **`sr-at-all`** evaluates the joined polynomial at 1..n. Only M-KEEP calls
    it, so the M-KEEP rewrite is one needle.

### Step 2: the fixture, the front end, the judge and the run-time rows. **Waits on E208** (steps 1 to 3), **the bounded child run of `records/author-calls.md:703`** (its roster row not yet opened), and step 1
- **Target:**
  - `tools/test/samples/e221_refresh_fixture.chiral` (new), raw, which asserts
    nothing;
  - `prog/gate-shamir-refresh.chiral` (new), the judge, raw under `records/author-calls.md:698`, named
    and placed as E208's landed form gives judges;
  - `tools/test/shamir-refresh.sh` (new), the front end, which builds and does
    not judge;
  - one `run_phase` line, at the first free number.
- **Change:**
  - **The fixture** imports `crypto/shamir-refresh` and `crypto/shamir`. It
    prints, by nibble, sections the judge parses. Every secret and coefficient
    string is declared in the fixture and printed beside its outputs.
    - **`dom`**, `rf3`'s domain: secret 0..255, old coefficient a1 in 0..255,
      new coefficient 91. For each a1 it prints:
      - the three new shares;
      - `sr-join 2 2` of the first two;
      - `sr-reissue 2 2 3 3`;
      - E220's raw `sh-join` of the stripped forged mix (old py at x = 1, new
        py at x = 2);
      - `sr-join 2 2` of the real mix as a constructor.
    - **`k3`**: refresh at (t, n) = (3, 5) of a declared 256-byte secret, old
      a2 = 83, new coefficients (7, 200) per byte. It prints the new shares and
      the joins over the first, last and one interleaved triple, plus
      `sr-reissue` at x = 5 over the first three.
    - **`ix`**: the new index of every `rf-ok`, plus the old set offered again
      to `sr-join` and `sr-refresh` after its refresh, with the constructors.
      The `sr-refresh` call passes a climbing nix (3 at cur = 2), since the
      climb is checked first and nix ≤ cur would answer `rf-noclimb` before
      the stale case is reached.
    - **`ref`**: one call per refusal, each printed as its constructor and
      fields:
      - reissue at x = 0;
      - reissue at x = n + 1;
      - reissue with x = −1;
      - a mixed set to each of the three entries;
      - refresh of a set at cur with nix = cur and with nix < cur;
      - refresh of t − 1 shares (`rf-join`);
      - refresh with a short coefficient string (`rf-split`).
    - **`rr`**: old and new splits at (2, 3) under coefficient strings that
      differ in every byte, printing both sets.
  - **The front end:**
    - sources `bin/chirality-resolve.sh` and `judge.sh`;
    - builds the fixture with `$CC`, and one per module mutant in a scratch
      `lib/` copy, the `tools/test/crypto.sh:55-61` mechanism;
    - builds M-REUSE as a fixture copy with the `rr` section's new
      coefficient string set to its old one;
    - builds the judge with `judge_build`;
    - hands the judge, on stdin, the ELF paths, labels, base and mutant source
      paths, and the TSSDRAFT pin path;
    - runs the judge last and returns its code.
  - **The judge** imports `evidence/gate-judge` and the preludes only. Where
    E220's step 3 lands its TSSDRAFT table parser as a module that imports no
    crypto module, the judge imports it. Otherwise it holds its own copy. It
    builds a 65,536-byte product table from EXP and LOG
    (TSSDRAFT:290-321, :340-371, i ≤ 254 as in E220 §2) and evaluates every
    reference by Horner with lookups. Rows:
    - **T0, the capture.** Section lengths as expected, measured first (§2).
    - **RT2, k = 2 kept.** On all 65,536 rows, each new share equals the
      judge's own s ⊕ x·91, and the `sr-join` output equals s.
    - **RT3, k = 3 kept.** The new shares equal the judge's Horner of
      (s, 7, 200), and every printed join equals s.
    - **RI, re-issue exact.** On all 65,536 rows, `sr-reissue` at 3 equals the
      judge's s ⊕ 3·91, and at (3, 5) it equals its x = 5 value.
    - **MX, the stale mix.** The raw forged join equals s on exactly the 256
      rows where a1 = 91, which the judge computes by index alone, and differs
      on the other 65,280. The real mix is `sj-mixed` on all 256 splits.
      Label `pv-meaning`, citing SHAMIR79:185-186 (*"same edition"*).
    - **IX, the index.** Every `rf-ok` share carries the new index, and the old
      set offered after refresh is `sj-stale` and `rf-stale`.
    - **RF, the refusals.** Each is its expected constructor, citing translation
      §4 row 14 and design Q8.
    - **RR, no reuse.** Each new share differs from the old share at its x in
      every byte, and the mix of the two does not give the secret. `pv-meaning`,
      citing FD-106 item 2 as derived and unpinned.
  - **Mutants in this step**, each a `sed` in the scratch `lib/`, one token
    except M-STALE (two sites) and M-KEEP (a short rewrite). The judge asserts
    each mutant source differs from its base, so a `sed` that changed nothing
    reads red natively:
    - M-OLDIX: `nix` → `six` in the split's wrap;
    - M-CLIMB: the climb `(<i cur nix)` → `(not (=i cur nix))`, the design's
      i′ ≠ i. RF's nix < cur call then returns `rf-ok` (probe `climb-m`:
      7 → 6);
    - M-WX: `sr-at x` → `sr-at (+ x 1)`;
    - M-X0: the x = 0 test → an unreachable constant;
    - M-MIX: the scan's mixed arm continues;
    - M-STALE: the `six = cur` comparison in `sr-join` and `sr-refresh` →
      `true`;
    - M-KEEP: `sh-split …` → `sr-at`, evaluated at 1..n over the joined set
      (`m-relabel`'s form);
    - M-REUSE: the fixture mutant above.
  - The fixture, the judge, the front end and the phase line land in one
    commit.
- **Fallback while E208 is unbuilt:** none that lands. A gate written before
  E208 would be a shell gate, which `:546` forbids. Drafts can sit under
  `tools/test/samples/_wip/`, which nothing dispatches.
- **Size:** M to L. About 140 fixture lines, 260 judge lines and 50 shell lines.
- ⚑ **Built 2026-10-08, against the tree.**
  - **The phase number is 43.** 41 is E208's and 42 is E220's.
  - **The judge holds its own table parser.** E220's step 3 landed its parser
    inside `prog/gate-shamir.chiral`, not as a module, so the judge parses
    TSSDRAFT:290-321 and :340-371 itself and builds the product table from them.
  - **The `dom` block is fixed-layout and read by offset**: 518 bytes of
    `dsec`, then 256 lines of 3,099 bytes. The capture is 799,871 B, and
    `gj-run` held it whole, so no split by a1 range was needed.
  - **The `ix` and `ref` sections run over a 16-byte secret**, the `rr` set's.
    RF holds eleven rows: re-issue at 0, at n + 1 and at −1; a mixed set to
    each entry; refresh at nix = cur and nix < cur; t − 1 shares; a short
    coefficient string; and re-issue from the old set.
  - **M-OLDIX and M-KEEP red more rows than §4 names.** M-OLDIX wraps the new
    shares at index 1. With cur = 2, every later call reads them as stale, so
    RT2, RT3, RI, MX, IX, three RF-mix rows, RF-rf-short and RF-rf-coefs go
    red. M-KEEP never calls `sh-split`, so MX's forged mix gives s on every
    row, and RF-rf-coefs reads `rf-ok`. Each red set is pinned whole.

### Step 3: the compile rows. Waits on step 2
- **Target:** `tools/test/samples/e221_c1_once.chiral` and
  `e221_c2_twice.chiral` (new), the judge, and the front end.
- **Change:**
  - **C1:** a caller that binds a `(List RShare)` at quantity 1 and refreshes
    it once must compile (`c-once` and `l-once`'s form).
  - **C2:** the same caller refreshing it twice must be refused with
    `linear binder usage mismatch` (`c-twice`, `l-twice`).
  - The judge runs `$CC` on each through `gj-run` and reads the exit code and
    stderr. The front end passes paths only.
  - **M-LIN:** `sr-refresh`'s `(1 l …)` → `l` at ω. Measured on the probe
    (`c-once-mlin`), C1 goes red, since the once-caller is then refused.
  - C2 stays refused under M-LIN. It is the refusal row and convicts no
    mutant, which is recorded as such.
- **Size:** S, about 30 sample lines and 40 judge lines.
- ⚑ **Built 2026-10-08, against the tree.** The compiler reads its blob only
  on stdin, and a `gj-run` child inherits the judge's stdin, already at EOF.
  The C rows therefore run `gj-run-argv` over `/bin/sh -c 'exec "$0" <"$1"
  >/dev/null' CC BLOB`. The shell only opens the file. The exit code and stderr
  are the compiler's, and the verdict is the judge's. The front end resolves
  each blob per lib/, base and mutant, and passes paths only. C2's refusal row
  is `ex-has` on the compiler's stderr. M-LIN reds C1 alone.

### Owed alongside, by the implement run
- The E221 row in `docs/elements/ledger.md` and its rung in
  `docs/definitions/status-ledger.md`: `built` after step 1, `enforced` after
  step 3.
- The roster row moves `specced` → `building` → `built`.
- `native-protocol/N7`'s row cites E221.

## 4. Conformance gate

| row | checks | step | label | mutants it convicts |
|---|---|---|---|---|
| T0 | the fixture's output whole | 2 | pv-meaning | none; an infrastructure row |
| RT2 | k = 2: new shares equal the judge's reference, and the join gives s, on 65,536 rows | 2 | pv-meaning | M-OLDIX (no `rf-ok` at the expected index), M-KEEP (shares off the reference) |
| RT3 | k = 3, first, last and interleaved triples | 2 | pv-meaning | M-KEEP |
| RI | re-issue equals the reference at x = 3 (k = 2, 65,536 rows) and x = 5 (k = 3) | 2 | pv-meaning | M-WX |
| MX | the raw stale mix equals s on exactly the 256 rows a1 = 91; the real mix refused | 2 | pv-meaning | M-MIX |
| IX | the new index on every share; the old set `sj-stale` and `rf-stale` after refresh | 2 | pv-meaning | M-OLDIX, M-STALE (`cur-m`: 7 → 6) |
| RF | each refusal as its constructor | 2 | pv-meaning | M-X0, M-MIX, M-CLIMB (nix < cur gives `rf-ok`; `climb-m`: 7 → 6) |
| RR | the new shares differ from the old in every byte; the mix does not give s | 2 | pv-meaning | M-REUSE, M-KEEP (`rr-m`, `m-relabel`: 3 → 0) |
| C1 | a caller at 1 refreshes once: compiles | 3 | pv-meaning | M-LIN |
| C2 | a caller at 1 refreshes twice: refused | 3 | pv-meaning | none; the refusal row |

- **Baseline:** no `lib/crypto/shamir-refresh.chiral`, no fixture, no judge and
  no phase. E220's phase does not exist yet either.
- **Expected:**
  - After step 2, every row from T0 to RR prints `ok`, and M-OLDIX, M-CLIMB,
    M-WX, M-X0, M-MIX, M-STALE, M-KEEP and M-REUSE are each killed on a named
    row.
  - After step 3, C1 and C2 print `ok` and M-LIN is killed. The judge prints
    `shamir-refresh: <p> passed, 0 failed`.
- **Named phase:** "Shares refreshed and re-issued over E220 (E221)",
  `shamir-refresh.sh`, at the first free number when step 2 lands.
- **Mutant:** nine are run. Eight are module `sed`s built by `$CC` (M-STALE
  edits two sites and M-KEEP rewrites one call; the rest are one token).
  M-REUSE is a fixture `sed`. The catalog row's five map onto them:
  - coefficients reused → M-REUSE and M-KEEP;
  - the old split index kept → M-OLDIX;
  - reissue at x = 0 → M-X0;
  - reissue at a wrong x → M-WX;
  - the old set still accepted after refresh → M-STALE at run time and M-LIN at
    compile time.

  M-MIX and M-CLIMB are added. M-CLIMB holds the SPEC's own tightening of the
  design's i′ ≠ i: without it a recurring index (1 → 2 → 1) would let an old
  set pass the stale comparison again, and no other row sees the change. Five
  of the nine were measured on `rf2` (§2). M-STALE, M-KEEP, M-LIN and M-CLIMB
  were measured in their probe forms (`cur-m`, `rr-m` and `m-relabel`,
  `c-once-mlin`, `climb-m`).
- **Done when:** `tools/test/run-tests.sh` shows the E221 phase green. The
  native judge, built by `judge_build`, prints every row above `ok` and every
  mutant killed. The closure check counts `(module crypto/` at 0, and the front
  end holds no verdict code.

**What the gate does not prove.**
- **The old set held at ω.** A caller that binds the set at ω refreshes twice
  and compiles (`c-twice-w`, PRB-113). There, the run-time index comparison is
  the guard, and it holds only while the ceremony keeps `cur` and the index
  climbs.
- **The n − k shares the ceremony never held.** Nothing consumes them. They
  fail by index at the next `sr-join` (translation §9: `KC9`, `KC55`).
- **Secrecy across one refresh.** Under Shape B this is two independent fresh
  splits, so it is E220's S1 row at x = 1 and x = 2 and adds no row here (design
  bit 5).
- **No published refresh vector exists** (translation §7), so every row is a
  law or a self-computed reference.
- **The quality of the draw and one-time use** belong to E215 and `K55`. RR
  sees reuse only as fixture output.
- **Constant time** is `K54`'s judgment.
- **The pin's integrity.** The judge reads TSSDRAFT's tables in place and holds
  no pin row of its own. E220's T1 row checks the pin's line and byte counts in
  the same suite (E220 SPEC `:271-273`). The digest row waits on
  [[decisions/decision-pin-digest]] (`draft`), into which
  `records/author-calls.md:700` is dissolved and which `crypto-primitives/K24`
  builds.

## 5. Residue and links

**Deliberately unbuilt, with the home that owns it.**
- Shares of zero for separate holders: `native-protocol/N8` and
  `crypto-primitives/K40` (design Q2). FD-110 is pinned, and its verifiable
  form rests on discrete log (FD-110 items 2 and 7).
- On the masks: `key-custody/KC31` and `KC82` (Q15).
- The absent factor at a reseal: `key-custody/KC33`, on
  `records/author-calls.md:582`, unanswered.
- The recovery path: `KC55`.
- The schedule and the custody of `cur`: `KC82`.
- The seal and delivery of a re-issued share: `crypto-primitives/K64` and
  `native-protocol/N8`.
- A wrong share offered to refresh: `K61`, on `:709`.
- One-use coefficients: `K55`, on `:704`. The draw is E215.
- The brand: E214, on GAP-29.
- A record that registers as linear: PRB-113, with no owner. The language
  lane's load-time `linear-ty` call would close the ω-holder limit.
- Constant time: `K54`.

**Prior art.**
- Shape B is Shamir's own property 3: SHAMIR79:181 *"(3) It is easy to change
  the D i pieces without changing"*, and SHAMIR79:183 *"q(x) with the same free
  term. A frequent change of"*.
- The pieces of two editions do not combine, SHAMIR79:185-186. Both are cited
  through FD-106 and the translation's §2.
- Re-issue is SLIP39:134's interpolation at x = x_j (translation §2).
- FD-110 pins HJKY95, MPSS07, CHURP19 and GHL22 for Shape A, which is held. It
  corrects the design's from-memory note that every holder must be live: HJKY
  excludes a silent holder (FD-110 item 3). That bears on Q2 only.
- No pin publishes a refresh vector (translation §7).
- No new query was run, and no research is owed by this run.

**Revisits this run turned up, none blocking.**
- **The catalog row and design §2 bit 1: "wrong on every row".** That holds for
  the add-zero form the design measured. Under the chosen fresh split, the
  stale mix gives s on 1 row in 256, where the old and new coefficients
  coincide (`rf3`). The refusal rests on the index, as Q8 already says, and the
  wording is owed a `revisit` of the catalog row and the design.
- **Design `:212`, i′ ≠ i.** The run-time guard needs i′ > i, or an index that
  recurs re-admits an old set. This SPEC takes the climb, and the design is
  owed the note.
- **Translation §4 row 13**, *"linear binder"*, reads as built. The binder
  holds only against a caller at quantity 1, and PRB-113 is the gap. The
  translation is owed the note.

**Follow-on:** `native-protocol/N7` builds steps 1 to 3 after E220. The
consumers are `key-custody/KC82` (the ceremony), and `KC33`, `KC55` once
`:582` is ruled.

**Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K62]],
[[arcs/key-custody-arc]], [[arcs/native-protocol-arc]],
[[translations/shamir-gf256]],
[[elements/specs/E220-shamir-over-gf-256-held-SPEC]],
[[elements/specs/E208-gate-judge-floor-adopted-native-SPEC]],
[[working-discipline]], [[records/author-calls]] `:546`, `:582`, `:604`, `:605`,
`:698`, `:703`, `:704`, `:709`, [[records/findings]] FD-106, FD-110,
`records/lenses/problems.md` PRB-113.
