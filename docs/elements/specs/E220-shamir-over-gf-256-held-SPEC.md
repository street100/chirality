---
element: E220
slug: shamir-over-gf-256-held
title: "**Shamir over GF(256), held to requirement 3: split and join by Lagrange at zero under 0x11B, coefficients as an argument, x = 0, duplicate …"
design: arcs/parts/crypto-primitives-K59.md
status: implemented
updated: 2026-10-14
---

# E220 SPEC: **Shamir over GF(256), held to requirement 3: split and join by Lagrange at zero under 0x11B, coefficients as an argument, x = 0, duplicate …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K59.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

**The module can be built today, and its gate cannot.** Steps 1 and 2 write the
field and the kernel, which wait on nothing. Steps 3 to 5 are the native gate.
Each of them waits on E208's floor, because every gate is chirality
(`records/author-calls.md:546`) and E208 is the floor a judge is written on.
Until step 3 lands, the module is `built` and not `enforced`.

⚑ **2026-10-14: requirement 5 reaches this module, and steps 6 and 7 carry
it.** This SPEC held the module to requirement 3 alone.
`records/author-calls.md:715`, narrowed, holds every kernel a target links,
Shamir included, to zero allocation in its per-block loop, counted as `K20`'s
`heap-allocated` delta between N and 2N blocks with the returned output's own
bytes outside it (`docs/arcs/parts/crypto-primitives-K20.md:204`). Measured
(§2, probe Z): the per-byte arithmetic allocates 0 B per added byte, and
assembling the output costs L²/2 + 44L + 208 B per join at t = 3 and
3L²/2 + 132L + 240 B per split at n = 3, quadratic in the secret's length L.
Step 6 pins those figures with 0 as the target and is buildable now. Step 7
removes the assembly's allocation and waits on `memory-discipline/M8`, the
in-place indexed write, which no element builds.

- **After this runs:**
  - `lib/crypto/prim.chiral` holds GF(256) under 0x11B as a masked multiply
    with no branch on data, plus the inverse by `a^254`.
  - `lib/crypto/shamir.chiral` holds `sh-split`, which takes its coefficients
    as `Bytes`, and `sh-join`, which is Lagrange at zero. Each returns a closed
    sum, and every refusal is a value: x = 0, a duplicate x, a short set,
    k < 2, n > 255, t > n, a coefficient string of the wrong length, and shares
    of unequal length.
  - A native judge on E208's floor runs a fixture built from the module and
    compares what it prints against four references:
    - TSSDRAFT's EXP and LOG tables, read in place, on all 65,536 pairs;
    - the two FIPS-197 products;
    - the field laws, with associativity and distributivity over all 2^24
      triples;
    - k = 2 secrecy over every index, and TSSDRAFT §9's reconstruction and
      split.

    Each mutant the catalog row names turns at least one row red, M3 (283 → 27)
    included.
- **Chosen shape:** Shape A, the design's §5 call
  (`docs/arcs/parts/crypto-primitives-K59.md:264-272`). The element is the field
  plus split and join, with their native gate in this SPEC's §4.
  `native-protocol/N7` builds it.
- **The calls the design handed to this SPEC, taken here:**
  - **Q2, the field's form: masked.** The multiply has no branch on data and
    reduces by `(band (- 0 hi) R283)` against the unmasked shift. Unlike the
    design's probe, it **reads bit 8 of the polynomial**. §2 gives the
    measurement. The table form is refused (`K54`'s cell,
    `docs/arcs/crypto-primitives-arc.md:826-828`). The peasant form is not
    taken because it branches on secret bits (`docs/examples/N07-shamir-gf256.md:176-178`).
    Because the masked form computes the same product as the peasant form
    (design §2 table, rows 1 and 2), the design's lean is no loss.
  - **The M3 mutant is red, not equivalent.** The design's masked probe reduced
    by `band p 255` (design `:124-125`), which makes 283 → 27 equivalent. The
    form fixed here XORs the whole of `R283` into the shifted value, and it is
    bit 8 of `R283` that clears the bit the shift pushes out. Under 27 that bit
    survives, and the product leaves the byte. §2 measures this. The catalog row
    lists M3 *"under any form that reads bit 8"*, and this is such a form, so
    M3 stays in the list.
  - **Q14, Lagrange weights: computed once per join.** `sh-join` computes the
    t weights from the public x values once per call and then spends t products
    per byte. That is the arc's `t²` to `t` (`docs/arcs/crypto-primitives-arc.md:825-831`),
    gained inside one join. Caching weights across joins under a fixed factor
    set is `key-custody/KC83`'s use, and no row holds it (§5).
  - **The translation's §4 row 12, k ≥ 2: k = 1 is refused as a value.** At
    k = 1 every share *is* the secret, which is the defect the x = 0 refusal
    exists to stop (design §2 `sec0`). The translation leaves this row to this
    SPEC (`docs/translations/shamir-gf256.md:291`). TSSDRAFT:192 admits k = 1,
    SLIP39:149 copies the secret to every share, and Vault refuses it
    (VAULTSHAMIR:148). This SPEC takes Vault's side.
- **Non-goals:** surplus-share agreement `sh-agree` (`native-protocol/N7`,
  design Q15); a bad share, robust decoding, VSS (`K61`) and refresh (`K62`, E221);
  the one-use carrier for coefficients (`K55`) and the draw (E215); the share's
  split brand (E214); the constant-time judgment (`K54`); serialization and any
  share format (`native-protocol/N8`); the migration of the ChaCha and Poly1305
  helpers into `crypto/prim` (`native-protocol/N6`); a test of coefficient reuse
  (design Q10).

## 2. What the code forces

Measured 2026-10-04 at `0338e4c`. The probes are scratch files under
`/root/.claude/hermes/cache/scratch/e220/`, each a raw `.chiral` with a
`compile-main` def, run with `bin/chirality run FILE` or compiled with
`bin/chirality compile FILE -o ELF` with no `--entry`. None is in the tree.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/crypto/` | two new files, `prim.chiral` and `shamir.chiral` (design `:326-328`, N07:320-327) | `lib/crypto/` holds `chacha.chiral`, `keccak-p.chiral` and `poly1305.chiral`. `find lib prog -name 'prim.*' -o -name 'shamir.*' -o -name 'gf256*'` returns nothing | agrees |
| the module header | category A, pure (N07:141-143, :194-198) | `(module crypto/chacha (cat A) (alt upper))` at `lib/crypto/chacha.chiral:15` and the same form at `lib/crypto/keccak-p.chiral:14` | agrees |
| the polynomial constant | `R283` (N07:163) | a hex literal does not lex (`lib/crypto/chacha.chiral:18`, `(def M32 I64 4294967295)` in decimal) | constrains: `(def R283 I64 283)`, in decimal |
| the masked form and M3 | M3 is equivalent under the masked form (design `:115`, `:124-125`, reading `band p 255` at the probe's `gf.prog:23-25`) | probe W below: the masked form that XORs the whole polynomial into `(shl a 1)` equals the peasant form at 283 on all 65,536 pairs, with every product under 256. At 27 some product exceeds 255, and **every product's low byte equals the 283 product** | constrains: M3 is red only through the bits above the byte. The fixture prints each product unclipped, and §4 carries a range row |
| the inverse | `a^254` by square-and-multiply (N07:184-188) | the exponent 254 is a public constant, so the branch on its bits is public. `gf-inv 0` is 0 (N07:185) | agrees: every caller refuses a colliding x before it inverts |
| the byte primitives | `bget`, `blen`, `bslice`, `bcat` and `pack-u32` (N07:147-155) | all are prelude externs (`lib/prelude/prelude.chiral:96-101`) | agrees |
| names | the prefixes `gf-`, `sh-` and `pm-` | `sh-msg` (`lib/module/loader.chiral:282`) and `pm-find`, `pm-mem` and `pm-isect` (`lib/lowering/upper/specialize-singleton.chiral:119`, `lib/lowering/compile-front.chiral:286-290`) are taken. No name N07 uses collides with them | agrees: the implement run greps every new top-level name before it lands |
| the compiler's closure | no file in it imports `crypto/` | `chirality_blob_file "lib:prog" prog/compiler.prog` resolves 857,342 bytes and 78 `end-module` markers, and `grep -c '(module crypto/'` gives 0 | agrees: no generations are owed. Every step re-runs this check and expects 0 |
| the judge floor | E208's floor (design Q8) | `lib/evidence/` holds `ddc`, `harness`, `interp` and `test-floor`. No `expect`, no `gate-judge`, no `tools/test/judge.sh`. The E208 ledger row reads `design` (`docs/elements/ledger.md:479`) | constrains: steps 3 to 5 **wait on E208** steps 1 to 3 (`expect`, `gate-judge`, `judge_build`) |
| the judge's file kind | native (`:546`) | `records/author-calls.md:698`: a judge is raw `.chiral` plus the `.port` files it imports, with no `.prog`, and its entry is a def. E208's SPEC still names `.prog` judges (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:83-89`, `:132-139`). The ruling supersedes it | constrains: the judge is `.chiral`, built through whatever raw-entry form `judge_build` takes when E208 lands |
| the judge's imports | none of what it judges (`docs/arcs/parts/enforcement-N10.md:222`) | the judge cannot import `crypto/prim` or `crypto/shamir`. A fixture that imports them prints, and the judge runs that ELF through `gj-run` (E208 SPEC §1) | constrains: two programs, a fixture built by `$CC` that asserts nothing (the `tools/test/crypto.sh:13-16` idiom) and a judge built by `judge_build` |
| the fixture's output size | none | the product table printed unclipped as three hex digits per product is about 197 KB. A child's stdout is drained in 4,096-byte reads with `nb-bcat` and no cap appears in the routine (`lib/lowering/tal/sys.chiral:1238-1246`). Nothing has measured a capture of that size, and `gj-run` waits on the bounded child run of `records/author-calls.md:703`. That row reads `unreviewed`, narrowed by [[decisions/decision-child-run-deadline]] (`status: narrowed`): what to build is settled, and which roster row seats it, `enforcement/N52` or a new `concurrency` row, is open. No `N52` exists; the enforcement roster ends at `N51` (`docs/arcs/enforcement-arc.md:605`) | constrains: step 3 measures the capture first. If it refuses, the fixture splits by row range into separate entry defs |
| the TSSDRAFT tables | EXP and LOG read in place (design Q3) | the pin TSSDRAFT:290-321 holds 256 hex entries and `:340-371` holds 256 decimal entries, counted. Two entries are placeholders: EXP[255] prints `0x00` at TSSDRAFT:321 and LOG[0] prints `0` at TSSDRAFT:340. The product formula never reaches either, since `(LOG[X] + LOG[Y]) mod 255` is at most 254 and zero operands are taken out first (TSSDRAFT:269-270) | constrains: the generator row runs i from 0 to 253, and the table rows state both placeholders as unread |
| the pin's integrity | read in place under `K24` (design Q7) | the `.meta` carries `sha256`, `lines: 1456` and `bytes: 45627`. No hash exists in `lib/`, so a native judge cannot check the digest. `records/author-calls.md:700` is dissolved into [[decisions/decision-pin-digest]], `draft` until its check run: a SHA-256 in `lib/evidence/`, built inside `crypto-primitives/K24`, and unbuilt | constrains: a fallback row (step 3) checks line and byte counts natively, plus the tables' own structure. The digest row **waits on `:700`** |
| the FIPS-197 anchors | the example's 87 · 131 = 193 and 83 · 202 = 1 (design `:102-103`) | the pin `FIPS197` (2001 edition) holds FIPS197:453 *"For example, {57} • {83} = {c1}, because"* and FIPS197:496 *"For example, {57} • {13} = {fe} because"*. `{53} · {ca} = {01}` is not in the pin (`docs/translations/shamir-gf256.md:378-381`) and is the tree's own computation | constrains: two `pv-fixed` anchors, 87 · 131 = 193 and 87 · 19 = 254. 83 · 202 is no row of its own, because the exhaustive inverse row covers it |
| the phase number | a new phase | the last registered is 38 (`tools/test/run-tests.sh:395`). 39 is claimed by E206's SPEC, and 40 is claimed by both E207's SPEC (`:89`) and E208's (`:279`) | constrains: the gate takes the first free number at step 3's commit, under the 2026-09-06 ruling (`tools/test/run-tests.sh:347-351`) |

**Probe X, exhaustive associativity and distributivity (design §3 item 5).**

| probe | form | work | result | wall |
|---|---|---|---|---|
| `assoc.chiral` | masked at 283, every product recomputed | associativity over 2^24 triples | exit 0 | 2.34 s (ELF); compile 0.10 s; `bin/chirality run` 2.70 s |
| `dist.chiral` | the same | distributivity over 2^24 triples | exit 0 | 1.88 s (ELF) |
| `assoc-m.chiral` | the peasant form at 27, M3 | associativity over 2^24 | **exit 1, red** | 4.69 s (`run`) |
| `tassoc.chiral` | the judge's shape: a 65,536-byte product table built once, then lookups alone | associativity over 2^24 | exit 0 | **0.19 s**, the table build included |

The exhaustive check is affordable. The design extrapolated about 30 s
(`:184-186`). A judge that recomputes products takes 2 to 3 s per law. A judge
that reads the fixture's product table and checks by lookup takes 0.19 s per
law. §3 takes the lookup form. It is also the form that keeps the judge from
multiplying at all: the laws are checked on the module's own table, and the
judge never runs a field multiply of its own. The one exception is the table
reference, which is built from TSSDRAFT's tables and not from a multiply.

**Probe W, the masked form that reads bit 8.** `mulw.chiral` is
`a3 = (bxor (shl a 1) (band (- 0 hi) p))` with no `band 255`, set beside the
peasant form at 283. Exit 15 means all four statements held:

1. At 283, it equals the peasant form on all 65,536 pairs, and every product is
   under 256.
2. At 27, some product exceeds 255.
3. At 27, every product's low byte equals the 283 product.
4. At 285, it differs from the reference on some pair.

So under this form M3 is convicted by the range row, and by the differential
when the fixture prints products unclipped. A fixture that prints one byte per
product would let M3 through. §4 names that as the mutant's own dependency.

**Probe V, where the clip happens (added by the SPEC audit, 2026-10-04).** Two
more scratch probes under step 1's form at 27:
- `assoc-w27.chiral` recomputes associativity over 2^24 triples on unclipped
  products: **exit 1, red**, 2.33 s.
- `v1-w27.chiral` runs TSSDRAFT §9's join of (1, B9FA07E185) and
  (2, F5409B4511), and the split's share 2 from a1 read back. It stores each
  output byte by its low byte, as `pm-b1` does. Exit 15: both hold at 283, and
  **both hold at 27**.

Every output of `sh-split` and `sh-join` is `Bytes`, so the module's own clip
hides M3 from every Shamir-level row: V1, V2 and R1 stay green. The judge's
lookup table is 65,536 bytes, so it holds clipped products and L4 by lookup
stays green as well. Only rows that read the unclipped `mul` section, T3, F1
and F2, convict M3.

**Probe Z, allocation per byte (2026-10-14, at `545984e`).** Scratch probes in
a session scratch directory, `e220-revisit/`, none in the tree,
each a `.prog` with a `compile-main` def run by `bin/chirality run`, read
`heap-allocated` (`ports/process`) around one call. The secret, the
coefficients and the join's shares are bound before the window. t = 3 and
n = 3, and the join is offered the three shares. Three runs each, every figure
identical. Bytes allocated per call:

| secret L | `sh-join` | `sh-split` | arithmetic alone, join | arithmetic alone, split | one L-byte cell |
|---|---|---|---|---|---|
| 32 | 2,128 | 6,000 | 160 | 0 | 56 |
| 64 | 5,072 | 14,832 | 160 | 0 | 88 |
| 1,024 | 569,552 | 1,708,272 | 160 | 0 | 1,048 |
| 2,048 | 2,187,472 | 6,562,032 | 160 | 0 | 2,072 |

- The join fits L²/2 + 44L + 208 B and the split 3L²/2 + 132L + 240 B,
  exactly at all four lengths. Per added byte, with the output's own bytes
  outside the count, the join allocates 91 B between 32 and 64 and 1,579 B
  between 1,024 and 2,048. The split allocates 273 B and 4,737 B per added
  secret byte. The growth is quadratic.
- "Arithmetic alone" folds `sh-at0` (with `sh-take` and `sh-ws` inside the
  window) or `sh-eval1` at x = 1, 2 and 3 over every position into one `I64`,
  and builds no output. Its figure is constant: 160 B of weights and taken list
  for the join, 0 B for the split. The per-byte arithmetic allocates 0 B per
  added byte. Its lanes are parameters already, the shape of the no-product
  quarter rounds `:715` measured at 0 B.
- The whole per-byte cost is the assembly. `sh-ys` and `sh-bytes` run
  `bcat acc (pm-b1 …)` once per position (`lib/crypto/shamir.chiral:66-71`,
  `:172-177`), so position p copies p bytes.
- Neither call makes a once-per-call copy that grows with the message:
  `sh-take` conses the share records and copies no `Bytes`. What `:715` leaves
  open between (a) and (g) has no site in this module.
- **What the zero needs, and what the tree has.** One output cell sized up
  front and written in place, the form Vault takes (below, §5 prior art).
  `lib/prelude/prelude.chiral:96-101` offers `blen`, `bget`, `bslice`, `bcat`,
  `brepeat` and `pack-u32`, and none writes in place. `lib/runtime/` holds no
  byte write. `bput-u8` (`lib/lowering/tal/bytes.chiral:610-619`) returns a
  fresh cell built from a prefix, the byte and a suffix, so L writes into a
  preallocated L-byte cell copy about L² bytes, the same quadratic. The
  in-place indexed write is `memory-discipline/M8`
  (`docs/arcs/memory-discipline-arc.md:107`), `open` and `unminted`, blocked on
  `M9`'s seal (`:108`), which waits on `E39`'s effect-row seat. The author ruled
  that write built properly at `records/author-calls.md:534`. `M4` (`:103`)
  writes its emit buffer through `M8`.
- **Refused today.** A balanced concatenation: its L log L total still grows
  per byte, and `:715` eliminates a nonzero ceiling against the text. Four
  bytes per `pack-u32`: a quarter of the copies, still quadratic. A native TAL
  routine per kernel in the shape of `bover` (`lib/prelude/prelude.chiral:130`):
  no row holds it, and it moves the byte loop out of the source form `K54`
  judges (§4). `K20`'s Q4 homes the `Bytes` path on `M4` and `M8`
  (`docs/arcs/parts/crypto-primitives-K20.md:206`).

- **Constraints carried into §3:**
  - `R283` is decimal, and the multiply reads all of it.
  - The fixture prints products unclipped, in hex text by nibble, and asserts
    nothing.
  - The judge reads the module's outputs and the pins and imports neither
    crypto module.
  - The laws are checked by lookup.
  - The generator row skips EXP[255] and LOG[0].
  - The pin digest waits on `:700`.
  - The gate steps wait on E208 and on the bounded child run `gj-run` needs
    (`records/author-calls.md:703`, its row unseated).
  - The allocation figures are pinned now with 0 as the target, and the zero
    waits on `M8` (probe Z).
- **Refusals:** none. The live code admits Shape A. Choosing the masked form
  that reads bit 8 is within the catalog row's mutant clause and does not
  re-decide the design.

## 3. Change plan (ordered, commit-sized)

**No step touches the compiler's closure.** Every module this plan writes is
under `lib/crypto/`, or is a fixture or a judge. Each step runs the closure
check of §2 before and after. It writes each blob to a file, checks both are
non-empty, `cmp`s them, and expects `(module crypto/` to count 0. A differing
blob stops the step, and from then on the step owes the full recipe of
[[working-discipline]] up to `C4`.

**Open author calls this plan meets, none raised here:**
- `records/author-calls.md:700`, the pin digest, dissolved into a `draft`
  decision that `K24` builds. Step 3 has a fallback, and the digest row waits.
- `:703`, which row seats the bounded child run `gj-run` needs. Step 3 waits
  on the routine whichever row builds it.
- `:704`, the one-use carrier. No step waits on it: the coefficients stay
  `Bytes` (design Q10).
- `:660` and `:672`, the constant-time judgment, which is `K54`'s and comes last.
- `:715`, narrowed: the per-block zero holds this module, through steps 6 and
  7. What it leaves open, a once-per-call copy that grows with the message,
  has no site here (probe Z).

**NEEDS-AUTHOR: none.** Every call this SPEC takes rests on a measurement in §2
or on a document that hands the call to this SPEC.

### Step 1: the field, `crypto/prim`. Waits on nothing. Buildable now
- **Target:** new `lib/crypto/prim.chiral`, `(module crypto/prim (cat A) (alt upper))`,
  importing `prelude/prelude` only.
- **Change:**
  - `pm-at`, `pm-b1` and `pm-empty`, as at N07:145-155.
  - `(def R283 I64 283)` and `gf-add` as `bxor`.
  - `gf-mul-go`, eight steps on a decreasing public counter, with this body:
    - `acc1 = (bxor acc (band a (- 0 (band b 1))))`
    - `hi = (band (shr a 7) 1)`
    - `a3 = (bxor (shl a 1) (band (- 0 hi) R283))`

    There is no `case` on `a`, `b` or `acc`, and no `band 255` on the shift,
    so bit 8 of `R283` does the clearing (probe W).
  - `gf-mul`.
  - `gf-pow`, eight-step square-and-multiply over a public exponent.
  - `gf-inv` as `gf-pow a 254`.
  - A header comment states the form, the measurement it rests on, and that
    `gf-inv 0` is 0.
- **Check:** the closure check. `bin/chirality check` on a scratch root
  importing `crypto/prim` must type-check. Nothing in the suite reaches the
  module yet.
- **Size:** S, about 60 lines.
- ⚑ **Built 2026-10-08** (`6cea452`). 87·131 = 193, 87·19 = 254, and
  a·a⁻¹ = 1 for all 255 nonzero a on a scratch root; blob 897,657 B identical.

### Step 2: split and join, `crypto/shamir`. Waits on step 1. Buildable now
- **Target:** new `lib/crypto/shamir.chiral`, `(module crypto/shamir (cat A) (alt upper))`,
  importing `prelude/prelude`, `prelude/list` and `crypto/prim`.
- **Change:**
  - `(data Share () (share (px I64) (py Bytes)))`, a record with no function
    field (`docs/translations/shamir-gf256.md:299-300`).
  - `SplitR`, which is `sp-ok (List Share)` or one of these refusals:
    - `sp-thresh t`, for t < 2 (§1);
    - `sp-count n`, for n > 255 or t > n (TSSDRAFT:195);
    - `sp-coefs have need`, when the coefficient string is not
      `(t − 1) · blen secret` long.
  - `sh-split secret t n coefs` returns `SplitR`. It emits shares at
    x = 1..n, so x = 0 never arises (N07:236-239). It reads the coefficients
    degree-major per position (N07:228-231) and evaluates by Horner,
    `s xor x·(a1 xor x·(a2 xor …))`.
  - `JoinR` holds `j-ok` and the refusals `j-short`, `j-dupx` and `j-badx`
    from N07:204-208, plus `j-len pos`, for shares of unequal length
    (TSSDRAFT:470-471).
  - `sh-join t shares` checks the count first, then the point scan (`PxR`,
    N07:213, x outside 1..255 and duplicates), then the lengths. Only then
    does it compute the t Lagrange weights at zero,
    `w_i = Π_{j≠i} x_j · inv(x_j xor x_i)`, **once**, and then XOR
    `py_i[p] · w_i` per position (Q14 in §1). It takes the first t shares when
    more are offered (TSSDRAFT:466-468).
  - Branches read only public values: t, n, x and lengths.
- **Check:** the closure check, and `bin/chirality check` on a scratch root.
  The design's split-and-join probe (`sj.prog`) is re-run against the module
  from a scratch root importing it, as a smoke test only. Its rows are not the
  gate.
- **Size:** M, about 170 lines.
- ⚑ **2026-10-08, against the tree.** `sp-ok` is `runtime/proc`'s spawn
  constructor (`lib/runtime/proc.chiral:46`), and a judge imports both. The
  split sum's arms are `spl-ok`, `spl-thresh`, `spl-count` and `spl-coefs`.
  `j-len` carries the 0-based index of the first share whose length differs
  from the first share's. Built in `6cea452`.

### Step 3: the fixture, the front end, the judge and the field differential. **Waits on E208** (steps 1 to 3) **and on the bounded child run of `records/author-calls.md:703`**, whose roster row (`enforcement/N52` or a `concurrency` row) is not yet opened
- **Target:**
  - `tools/test/samples/e220_shamir_fixture.chiral` (new), the raw fixture,
    which asserts nothing;
  - `prog/gate-shamir.chiral` (new), the judge, raw under `:698`, with the
    name and place E208's landed form gives judges;
  - `tools/test/shamir.sh` (new), the front end, which builds and does not
    judge;
  - one `run_phase` line, at the first free number.
- **Change:**
  - **The fixture** imports `crypto/prim` and `crypto/shamir` and prints, by
    nibble, sections the judge parses: `mul`, the 65,536 products in a-major
    order, unclipped, three hex digits each; and `inv`, the 255 inverses.
    Steps 4 and 5 add sections.
  - **The front end:**
    - sources `bin/chirality-resolve.sh` and `judge.sh`;
    - builds the fixture with `$CC` against `lib/`, and against one scratch
      `lib/` copy per module mutant (the `tools/test/crypto.sh:55-61`
      mechanism);
    - builds the judge with `judge_build`;
    - hands the judge, on stdin, the base ELF path, each mutant's label, ELF
      path and the base and mutant source paths, and the pin paths;
    - runs the judge last and returns its exit code.
  - **The judge** imports `evidence/gate-judge` and the preludes only. Its rows
    in this step:
    - **T0, the capture.** The fixture's stdout has the expected section
      lengths. This step measures first whether `gj-run` captures it whole.
    - **T1, the pin fallback.** TSSDRAFT.txt's line and byte counts equal its
      `.meta`, read natively. The label says integrity is not established. A
      row **D, the digest, waits on `:700`**.
    - **T2, the tables' structure.**
      - EXP at TSSDRAFT:290-321 parses to 256 entries.
      - EXP[0..254] is a permutation of 1..255.
      - LOG at TSSDRAFT:340-371 parses to 256 entries.
      - `LOG[EXP[i]] = i` for i in 0..254.
      - EXP[255] and LOG[0] are stated unread (§2).
    - **T3, the generator.** `EXP[i+1] = mul(3, EXP[i])` for i in 0..253,
      with `mul` read from the fixture. This ties the module to the table
      through the published generator.
    - **F1, the differential.** For every pair (a, b), the fixture's product
      equals `EXP[(LOG a + LOG b) mod 255]`, or 0 when either is 0
      (TSSDRAFT:269-270). Label `pv-fixed`, path and lines.
    - **F2, range.** Every product is under 256.
    - **F3, the anchors.** `mul(87, 131) = 193` (FIPS197:453) and
      `mul(87, 19) = 254` (FIPS197:496), each read from the pin line in place,
      with the same fallback as T1.
  - **Mutants in this step,** each a one-token `sed` of `R283` in the scratch
    `lib/`. The judge asserts each mutant source differs from the base source,
    so a `sed` that changed nothing reads red natively:
    - M-11D: `R283 → 285`;
    - M-101: `R283 → 257`;
    - M3: `R283 → 27`.
  - The fixture, the judge and the front end land in one commit with the phase
    line.
- **Fallback while E208 is unbuilt:** none that lands. A gate written before
  E208 would be a shell gate, which `:546` forbids. The fixture and the judge's
  pure row functions can be drafted under `tools/test/samples/_wip/`, which
  nothing dispatches, and committed only with E208's floor.
- **Size:** M to L. About 120 fixture lines, 250 judge lines and 50 shell lines.
- ⚑ **2026-10-08, against the tree.**
  - **Products print as four hex digits, not three.** Under M3 an unclipped
    product reaches 2^15, because `acc` XORs values of `a` up to 15 bits wide.
    Three digits would truncate the bits M3 is convicted on.
  - **`inv` prints the whole 64-bit value.**
  - **T0's capture holds whole.** `gj-run` captured the fixture's 267,934 B of
    stdout in one run, so no split by row range was needed.
  - **The phase number is 42.** 39 and 40 are claimed, and 41 is E208's.
  - **T1 covers both pins.** It checks TSSDRAFT and FIPS197 line and byte
    counts against their `.meta`. The hex reader is the judge's own, since
    K24's pin reader is not on the floor.
  - **V0 is added.** It checks the fixture's TSS §9 inputs against the pin
    lines read in place. The fixture holds the bytes, and the judge holds no
    transcription.
  - **The registration witness went OOM when this judge landed.** Its peak
    was 6.3 GB on an 8 GB host, and any fourth `.chiral` judge pushed it
    over. The cause was the prelude's `str-split "\n"`, which is quadratic
    in arena bytes: 16.7 MB for `row.sh` alone, against 67.7 KB for a linear
    split. `dt-lines` (`lib/evidence/dispatch-table.chiral`) replaces every
    line split in the reader and the witness. Peak is now 422 MB, and the
    witness stays 25 of 25. `evidence/` is outside the compiler closure, and
    the blob is identical.

### Step 4: the laws and k = 2 secrecy. Waits on step 3
- **Target:** `prog/gate-shamir.chiral`.
- **Change:** rows over the `mul` and `inv` sections, by lookup into a
  65,536-byte table the judge builds from the parsed products (probe X's shape):
  - **L1, commutativity:** all pairs.
  - **L2, identity and zero:** `mul(1, a) = a` and `mul(0, a) = 0`.
  - **L3, the inverse:** `mul(a, inv a) = 1` for all 255 nonzero a.
  - **L4, associativity** and **L5, distributivity:** all 2^24 triples, by
    lookup. Measured at 0.19 s per law (§2).
  - **S1, secrecy at k = 2:** for each x in 1..255, the row `a ↦ mul(x, a)` is
    a permutation of 0..255. That is the bijection `a1 ↦ s xor x·a1` of design
    §2, which is SHAMIR79:97-99 over GF(256).
  - **S0:** the row at x = 0 is not a permutation, recorded as the reason
    x = 0 is refused.

  Labels are `pv-meaning`, each citing its law.
- **Mutants:**
  - M-101 must turn L3 red (design §2 table).
  - M-11D must leave L1 to L5 and S1 green. That is recorded as the measured
    fact that the laws convict no irreducible polynomial (design `:164-165`),
    and F1, F3 and step 5's TSS rows carry it.
  - M3 must leave L1 to L5 green, printed as the expected reading. The judge's
    table is bytes, so it holds M3's products clipped, and those equal the 283
    products (probe W, statement 3). Recomputed unclipped, M3 does break
    associativity (probe V, `assoc-w27`), but the judge does not multiply. The
    kill rests on T3, F1 and F2.
- **Size:** S to M, about 120 judge lines.
- ⚑ **2026-10-08, measured.** M3 also turns **L3** red. The printed
  inverse is `gf-pow` over unclipped products, so under 27 it is no byte.
  M3 leaves L1, L2, L4, L5 and S1 green, as stated above.

### Step 5: the vectors, the round trips and the refusals. Waits on step 4
- **Target:** the fixture (new sections) and `prog/gate-shamir.chiral`.
- **Change:**
  - **The fixture's new sections:**
    - **`tss`:** `sh-join 2` over shares (1, B9FA07E185) and (2, F5409B4511),
      and `sh-split 7465737400 2 2 a1`, with `a1 = share1 xor secret` read
      back.
    - **`rt`:** the split and the join at (t, n) in {(2, 3), (3, 5), (5, 8)},
      each with a declared secret and declared coefficients whose **top
      coefficient is nonzero in every byte**. The join runs over the first t,
      the last t, and one interleaved t-subset. It prints every share and every
      joined secret.
    - **`ref`:** one call per refusal:
      - a join offered x = 0;
      - two shares at one x;
      - t − 1 shares;
      - unequal lengths;
      - a split with t = 1;
      - a split with n = 256;
      - a split with t > n;
      - a split with a short coefficient string.

      Each prints its constructor and fields.
  - **The judge's rows:**
    - **V1, the reconstruction.** The join gives `7465737400`. The secret and
      the shares are read in place at TSSDRAFT:1093, :1097 and :1099, so the
      front end hands those as pin-line references and the judge holds no
      transcription.
    - **V2, the split.** Share 2 equals F5409B4511 (design Q5).
    - **R1, the round trips.** Every joined secret equals its declared
      secret. Every split's x values are 1..n, with no 0
      (TSSDRAFT:382, :406-407).
    - **R2, the refusals.** Each refusal is the expected constructor,
      `pv-meaning` citing the translation's §4 rows 3, 4, 6, 7 and 12.
- **Mutants:**
  - **M-X0, a share at x = 0.** `sh-split-go` starts at x = 0. R1's
    x-range row goes red, and R1's round trips go red because the share at 0
    holds the secret.
  - **M-K1, a join from k − 1.** `sh-take t` becomes `sh-take (- t 1)` in the
    join. R1 goes red, because every top coefficient is nonzero. The design
    measured 0 of 65,536 rows surviving at a nonzero top term (`:137-140`).
  - **M-DUP, the duplicate-x refusal skipped.** The `px-dup` arm returns
    `px-clean`. R2's duplicate row goes red.
  - M-11D and M-101 must also turn V1 and V2 red (design §2 table).
  - M3 must leave V1, V2 and R1 green, printed as the expected reading:
    `pm-b1` clips each output byte, and the clipped bytes equal the 283 ones
    (probe V, `v1-w27`).
- **Size:** M, about 100 fixture lines and 150 judge lines.
- ⚑ **2026-10-08, measured red sets**, each pinned whole in the judge:
  - M-11D: T3, F1, F3, V1, V2.
  - M-101: T3, F1, F3, L3, S1, V1, V2, R1-join.
  - M3: T3, F1, F2, F3, L3. F3 reads the unclipped product too.
  - M-X0: V2, R1-join, R1-x.
  - M-K1: V1, R1-join, R2-dupx, R2-len. At t = 2 the join takes one share,
    so neither the duplicate nor the second length is scanned.
  - M-DUP: R2-dupx.

  M3 leaves V1, V2 and R1 green, as the SPEC stated.

### Step 6: the allocation rows, pinned at today's figure. Waits on nothing. Buildable now
- **Target:** the fixture (a new section) and `prog/gate-shamir.chiral`.
- **Change:**
  - **The fixture's `alloc` section** prints, in decimal, the
    `heap-allocated` delta around one call, for `sh-join 3` over three shares
    and `sh-split` at t = 3 and n = 3, at secret lengths 32, 64, 1,024 and
    2,048. Inputs and shares are bound before each window, as in probe Z. Beside
    each it prints the arithmetic-alone figure: `sh-at0`, and `sh-eval1` at
    x = 1, 2 and 3, folded over every position into one `I64`.
  - **The judge's rows:**
    - **Z1, the per-byte arithmetic.** The arithmetic-alone delta between L
      and 2L is 0 B at both pairs, for the join and the split. Target 0,
      measured 0.
    - **Z2, the assembly.** The excess per added length,
      `(A(2L) − A(L)) − o·L` with `o` the output's own bytes per secret byte (1
      for the join, n = 3 for the split), equals its pin exactly. Target 0. The
      pins are probe Z's: join 2,912 B (32 to 64) and 1,616,896 B (1,024 to
      2,048), split 8,736 B and 4,850,688 B. The row prints the figure beside
      the target, and a figure that moves either way is red until it is
      re-pinned (`K20` Q3, `docs/arcs/parts/crypto-primitives-K20.md:205`).
    - Labels `pv-meaning`, citing requirement 5
      (`docs/arcs/crypto-primitives-arc.md:139-140`) and `K20`'s instrument
      (`docs/arcs/parts/crypto-primitives-K20.md:204`).
- **Mutant:** **M-ALLOC**, `gf-mul` returns its product read back through a
  fresh cell, `(pm-at (pm-b1 …) 0)`, a one-site edit in `lib/crypto/prim.chiral`.
  Z1 goes red; its red set is measured and pinned whole, as step 5's are.
- **Check:** the fixture's figures equal probe Z's. A compiled ELF that counts
  differently from `bin/chirality run` is pinned at its own figure, and the
  difference is recorded in this step's ⚑ line.
- **Size:** S, about 40 fixture lines and 60 judge lines.

### Step 7: the per-byte zero. **Waits on `memory-discipline/M8`**, and through it on `M9`'s seal
- **Target:** `lib/crypto/shamir.chiral`, and the pins of Z2.
- **Change:**
  - `sh-join` allocates one cell of `len` bytes before the position loop, and
    `sh-bytes` writes position p into it in place through `M8`'s indexed
    write. `sh-split` allocates its n cells of `blen secret` bytes before its
    loop, and `sh-ys` writes each position in place.
  - The per-position arithmetic, `sh-at0` and `sh-eval1`, is unchanged; Z1
    reads 0 today.
  - The buffers are frozen under `M9`'s seal before the result is built, so
    `sh-split` and `sh-join` stay `->` and the module stays category A.
  - Z2's four pins become 0.
  - The names and forms of the write wait on `M8`'s design, which re-runs over
    a region-indexed handle (`docs/arcs/memory-discipline-arc.md:153`).
- **Mutant:** **M-CAT**, `sh-bytes` restores `bcat acc (pm-b1 …)`. Z2 goes
  red at the join's pins.
- **Prior art:** Vault allocates each share once (VAULTSHAMIR:166) and writes
  each byte in place (`:186`). Its combine allocates the secret once (`:214`)
  and writes each byte in place (`:243`).
- **Size:** S, about 30 module lines changed.

### Owed alongside, by the implement run
- The E220 row in `docs/elements/ledger.md` and its rung in
  `docs/definitions/status-ledger.md` are set at each step. The rung is `built`
  after step 2 and `enforced` after step 5.
- The roster row moves from `specced` to `building` to `built`.
- `native-protocol/N7`'s row cites E220 (design `:333-334`).
- No `LIM` row is owed for secret branches, because the masked form carries
  none (design `:334-335`).

## 4. Conformance gate

| row | checks | lands at step | label | mutants it convicts |
|---|---|---|---|---|
| T0 | the fixture's output whole | 3 | pv-meaning | none; an infrastructure row |
| T1 | the pin's line and byte counts against `.meta` | 3 | pv-fixed, integrity not established | none run. D, the digest, waits on `:700` |
| T2 | EXP and LOG structure, inverse to each other | 3 | pv-fixed | none in the module. The check runs on the reference |
| T3 | `EXP[i+1] = 3·EXP[i]`, i ≤ 253 | 3 | pv-fixed | M-11D, M-101, M3 |
| F1 | the product equals the TSS table on all 65,536 pairs | 3 | pv-fixed | M-11D, M-101, M3 (unclipped print) |
| F2 | every product < 256 | 3 | pv-meaning | M3 (probe W) |
| F3 | 87·131 = 193, 87·19 = 254 (FIPS197:453, :496) | 3 | pv-fixed | M-11D, M-101 |
| L1, L2 | commutativity, identity, zero | 4 | pv-meaning | none named. A guard on the table's shape |
| L3 | `a · a⁻¹ = 1`, all 255 | 4 | pv-meaning | M-101 |
| L4, L5 | associativity, distributivity, all 2^24 triples | 4 | pv-meaning | none named. M3 stays green by lookup on a byte table (probe V) |
| S1, S0 | k = 2 secrecy for every x in 1..255; not at x = 0 | 4 | pv-meaning | none named. S0 records why M-X0 is a defect |
| V1 | TSS §9 reconstruction, read in place | 5 | pv-fixed | M-11D, M-101. M3 stays green, clipped by `pm-b1` (probe V) |
| V2 | TSS §9 split, a1 read back | 5 | pv-fixed, the tree's reading | M-11D, M-101. M3 stays green (probe V) |
| R1 | round trips, x in 1..n | 5 | pv-meaning | M-X0, M-K1 |
| R2 | each refusal as its constructor | 5 | pv-meaning | M-DUP |
| Z1 | the per-byte arithmetic allocates 0 B per added byte, join and split. Target 0, measured 0 (probe Z) | 6 | pv-meaning | M-ALLOC |
| Z2 | PRB-117: the assembly's excess per added length, the output's own bytes outside. Target 0. Measured and pinned: join 2,912 B (32 to 64) and 1,616,896 B (1,024 to 2,048), split 8,736 B and 4,850,688 B (probe Z). 0 after step 7 | 6, pinned at 0 by 7 | pv-meaning | any moved figure; M-CAT once at 0 |

- **Baseline:** neither `lib/crypto/prim.chiral` nor `lib/crypto/shamir.chiral`
  exists, and there is no fixture, no judge and no phase. Phase 31 (`crypto.sh`)
  and phase 38 (`keccak-p.sh`) are untouched.
- **Expected:**
  - After step 3, the phase prints T0 to T3 and F1 to F3 `ok`, with M-11D,
    M-101 and M3 each killed on a named row.
  - After step 5, every row in the table prints `ok`, every mutant is killed on
    at least one named row, and the judge prints `shamir: <p> passed, 0 failed`.
  - M-11D's green on L1 to L5, and M3's on L1 to L5, V1, V2 and R1, are
    printed as the expected reading and not as a failure. M3's only kills are
    T3, F1 and F2, all on the unclipped `mul` section.
  - After step 6, Z1 prints 0 against target 0, and Z2 prints its four pinned
    figures against target 0. After step 7, Z2 prints 0.
- **Named phase:** "Shamir over GF(256) (E220)", `shamir.sh`, at the first free
  number when step 3 lands.
- **Mutant:** six run module mutants, each a one-site `sed` in a scratch
  `lib/` (one token for the three polynomials and M-X0), built by `$CC` and run by the judge: M-11D, M-101, M3, M-X0, M-K1 and
  M-DUP. The judge refuses a mutant whose source equals the base. The catalog
  row's six mutants map one to one. Step 6 adds M-ALLOC and step 7 adds M-CAT,
  each a one-site edit, outside the catalog row's six.
- **Done when:** `tools/test/run-tests.sh` shows the E220 phase green. To get
  there, the native judge, built by `judge_build`, must print every row above
  `ok` and every mutant killed. The closure check must count `(module crypto/`
  at 0, and the front end must hold no verdict code.

**What the gate does not prove.**
- No published vector exists at k ≥ 3 (`docs/translations/shamir-gf256.md:374`),
  so the k ≥ 3 rows are laws.
- The pin's digest is unchecked until `:700`.
- Constant time is `K54`'s judgment: the absence of a data branch is a property
  of the source form, and no row measures it.
- Coefficient reuse is untested here (design Q10).
- Until step 7 lands, Z2 holds the figure and does not meet requirement 5.

## 5. Residue and links

**Deliberately unbuilt, with the home that owns it.**
- The pin digest row: E248 (from `crypto-primitives/K24`), and through it E245 and E247. ⚑ 2026-10-14: this read *"`crypto-primitives/K24`, on `records/author-calls.md:700`"*; `:700` is dissolved into `docs/decisions/decision-pin-digest.md`, and K24 minted as E248 (`0e58ae1`) on `Bits 32`.
- One-use coefficients: `crypto-primitives/K55`, on `:704`. The draw is E215.
- The share's split brand: E214, whose lowering waits on GAP-29
  (`records/lenses/gaps.md:397`). E221 carries a run-time check meanwhile.
- The constant-time judgment: `crypto-primitives/K54`, last by `:672`.
- `sh-agree` and corrupted-share detection: `native-protocol/N7`. A bad share,
  robust decoding and VSS: `K61`. Refresh: `K62` / E221.
- Lagrange weights cached per factor set: `key-custody/KC83`'s use, with no row
  (`docs/arcs/crypto-primitives-arc.md:825-831`).
- The migration of the ChaCha and Poly1305 helpers into `crypto/prim`:
  `native-protocol/N6`.
- A share format, the TSS identifier and serialization: `native-protocol/N8`.
- A raw `FIPS197` pin beside the transcription (translation §9).
- The in-place write step 7 needs: `memory-discipline/M8`, blocked on `M9`
  (`docs/arcs/memory-discipline-arc.md:107-108`).

**Prior art.**
- FD-106 (`records/findings.md:3834`) pins the four forms published systems
  use:
  - TSS's table form, TSSDRAFT:256-270;
  - Vault's branch-free reduction, VAULTSHAMIR:122;
  - ssss's table, SSSSC:64;
  - SLIP-0039, which uses the same field.
- Vault's mask is `-(r >> 7) & 0x1B` on a byte value, the shape the design
  probed and the one that drops bit 8. The form fixed here reduces before
  masking to the byte, so the polynomial's ninth bit is load-bearing and its
  mutant is visible. No pin publishes that observation. It rests on probe W.
- FD-107 (`:3853`) is `K61`'s and bears on no row here.
- The output's form, for steps 6 and 7. Vault's split allocates each share
  once (VAULTSHAMIR:166) and writes `out[i][idx] = y` per byte (`:186`); its
  combine allocates the secret once (`:214`) and writes `secret[idx] = val`
  (`:243`). libsodium's reference ChaCha20 loop holds its words as locals and
  writes into the caller's buffer (pin `SODIUMCHACHA20REF:84-89`, `:217-219`).
  Vault's pin is FD-106's. The libsodium pin is cited at
  `records/author-calls.md:715`, and no `FD` row holds it.
- No further research is owed by this run.

**Revisits this run turned up, none blocking.**
- **The design's M3 equivalence holds for the form it probed and not for every
  masked form.** The design reads *"equivalent in the masked form"*
  (`:150-151`, `:226-227`, Q6) as if it held of the masked form in general.
  Probe W shows it holds only of a mask that drops bit 8. The catalog row's
  wording already allows for this, so nothing changes in the plan. The design's
  §3 item 1 is left for a `revisit` if wanted.
- **`K54`'s cell names Shamir's field arithmetic as a limit.** Under this form
  it carries no secret branch (design drift note `:304-305`). Confirmed
  2026-10-04: the cell at `docs/arcs/crypto-primitives-arc.md:1205` still
  lists *"Shamir's field arithmetic"* among the named limits. The arc's cell is
  owed that note.
- **E208's SPEC names `.prog` judges,** which `records/author-calls.md:698`
  superseded. That is E208's own revisit. Confirmed 2026-10-04 at
  `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:83-89`
  and `:132-139`.
- **E220's ledger row reads *"five named mutants"*** (`docs/elements/ledger.md:491`),
  where the catalog row (`docs/elements/catalog.md:669`) and §4 name six.
  The ledger is owed the count.
- **The design's M3 reach, and the step 4 claim that M3 turns L4 red, assumed
  a check that multiplies.** Probe V shows that under step 1's form M3 shows
  only above the byte. Every `Bytes` output and the judge's byte table clip it.

**Follow-on:** `native-protocol/N7` builds steps 1 to 5. The rows that consume
this field and index are `K61`, `K62` / E221 and `key-custody/KC39`.

**Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K59]],
[[arcs/native-protocol-arc]], [[translations/shamir-gf256]],
[[elements/specs/E208-gate-judge-floor-adopted-native-SPEC]],
[[elements/specs/E205-keccak-p-1600-nr-five-SPEC]], [[working-discipline]],
[[arcs/memory-discipline-arc]], [[arcs/parts/crypto-primitives-K20]],
[[records/author-calls]] `:534`, `:546`, `:698`, `:700`, `:703`, `:704`, `:715`,
[[records/findings]] FD-106, FD-107, `docs/examples/N07-shamir-gf256.md`.
