---
element: E214
slug: key-context-index-every-keyed
title: "**The key-and-context index: every keyed output carries an erased key term and its use label, so an output used under another opened root …"
design: arcs/parts/crypto-primitives-K36.md
status: draft
updated: 2026-11-22
---

# E214 SPEC: **The key-and-context index: every keyed output carries an erased key term and its use label, so an output used under another opened root …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K36.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

> **Scheduling.** The author's standing order holds the crypto lane until the
> memopts track finishes, so this plan is for a later implement wave. Every step
> names the property outside this element it rests on, so a revisit can hold or
> amend it one step at a time.

## 1. Deliverable

- **After this runs:** `lib/crypto/keyix.chiral` holds `KeyIx`, the indexed
  `Key`, the wire record and the guarantee sum, and the root introduction
  `with-root`. A keyed output used under another opened root, another
  derivation label or another use label fails to load. An output leaves and a
  received message enters through two named exits per keyed module. Each keyed
  module states its guarantee, and a census judge reads every module that
  imports `KeyIx` for the index. One phase gates all six of the design's checks,
  each with a mutant that is run.
- **Chosen shape:** Shape A, a brand per opened root and the derivation path
  below it (`docs/arcs/parts/crypto-primitives-K36.md:223-231`, form at
  `:167-173`). The use label is the second index, a `DuplexUse` term (`:236`).
  Run-time context is not indexed (`:237`). The guarantee is one of four arms
  (`:239`). The census rule is the design's check 6 (`:280-284`). Its carrier
  is this SPEC's to pick (`:244`), and §2 picks it.
- **Non-goals:**
  - The key's carrier. The design leaves it DEFERRED to `E206` and
    `key-custody/KC17` (`:241`). `Key`'s one field is `(kb Bytes)`, as the
    probes ran it (`:74-81`). KC17 replaces the field type, and the index does
    not move.
  - The root's source. `with-root` takes the opened root's material as the
    same field type. Where a root opens is DEFERRED to `KC17` (`:242`), and
    the condition handed to KC17 is that the opened key goes to a callback
    generic in its brand.
  - `Node`, `derive-node` and `derive-key`. They are `E216`'s
    (`docs/arcs/parts/crypto-primitives-K35.md:156-168`). This element orders
    around them (§3).
  - A real cipher. The gate's keyed module is a fixture. The first real one is
    `E244` (`crypto-primitives/K19`), whose step 3 waits on this element
    (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:174-193`).
  - Export control and import scope. They are `enforcement/N54` and
    `enforcement/N53` (`E331`). This element consumes them.
  - Tag lengths. `TagLen` and the site table are `E212`'s
    (`docs/arcs/parts/crypto-primitives-K27.md:198-199`, `:250`).

## 2. What the code forces

Measured 2026-11-22 at `68b95881` by reading and by ten scratch programs run
with `bin/chirality run` and `bin/chirality check`. Scratch:
`/tmp/claude-0/-workspace-chirality/01bd206f-5f32-4090-bda4-88d70dc32200/scratchpad/E214-spec/p/`.
The common head is the design's (`:74-81`) with the two label sums as two-arm
stand-ins and `I64` in place of `Bytes`.

| # | form | at `cbeccad` (design) | at `68b95881` |
|---|---|---|---|
| Q1 | seal and open inside one `with-root` callback | runs, exit 6 | runs, exit 6 |
| Q2 | sealed under an outer brand, opened under an inner one | `load: type mismatch` | `load: type mismatch` |
| Q3 | sealed at `x-seal`, opened at `x-tag` | `load: type mismatch` | `load: type mismatch` |
| Q4 | sealed under `(kd i d-link)`, opened with the `d-route` key | `load: type mismatch` | `load: type mismatch` |
| Q5 | Q4 with `d-link` on both sides | `call target not lowered: derive` | **runs, exit 6** |
| Q6 | `open` handed the bare constructor `(ct 2)` | runs | runs, exit 253 |
| Q7 | an output returned out of its callback through `R` | `load: unknown name i` | `load: unknown name i` |
| Q9 | a def whose signature names `(Key kr)` | `call target not lowered` | **runs, exit 9** |
| r2a, r2b | two roots in use together: the inner callback uses the outer's output, as a partial application and as an inline closure | `con: unknown data`; `lambda stays upper` (`:179`) | **run, exit 18 each** |
| r7 | `with-root` generic in `(0 R (type 0))`; an output sent out of one opening as a wire record, received into a second opening and opened under a derived key | unmeasured (`:179`) | **runs, exit 6** |

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/compile-front.chiral`, the peel at a concrete index (GAP-29) | the derivation path and every strict site wait on GAP-29 (`:240`, `:285-288`) | `E243` steps 1 and 2 landed 2026-10-10 (`aff047bc`, `e81a2950`): the kind map `kmap-of` (`:81-83`) and `sk-peel` (`:25`). Q5, Q9 and the two-root cases lower. Phase 46 is registered (`tools/test/run-tests.sh:410`); its front end `tools/test/peel-index.sh` and judge `prog/gate-peel-index.chiral` are uncommitted in the working tree | agrees. The GAP-29 wait is discharged for every form this element writes. The plan rests on `E243`'s gate landing (step 0) |
| `lib/lowering/compile-front.chiral:155-161`, erased arguments at a local head (`lowering-and-emit/LE60`, `E325`, SPEC `audited`; `LE35` folded into it 2026-11-18) | the brand is shard A, no run-time presence (`docs/banks/erasure.md:78`) | `with-root` calls its callback, a local, at `kr`. `LE60`'s row measures the peel keeping an erased argument at a local head (`docs/arcs/lowering-and-emit-arc.md:701`), so the brand is passed as a word until `E325` lands. A `KeyIx` term has a constructor form, so the call lowers either way (Q1, r7); a type argument has none, which is GAP-32's failing case (`docs/arcs/parts/crypto-primitives-K44.md:143-145`) | constrains. No gate row reads whether the brand is passed. The zero run-time claim holds at a global head now and at the callback once `E325` lands (§5) |
| `lib/module/loader.chiral:201-215`, `def->export` and `exports-of` (GAP-28) | every constructor leaves its module until GAP-28 closes; nothing ships before it (`:240`) | unchanged: every `def` and `data` charge exports. Q6 forges an output at any brand and label. `enforcement/N54` is `open`, `unminted`, no design (`docs/arcs/enforcement-arc.md:608`); its form is open among an export list, a mark per declaration and a type exported bare | constrains. Steps 1 to 5 wait on N54 built. Step 1's kept constructors are written in whatever form N54 lands |
| name scope by blob order (PRB-112) | an unimported module reaches a kept constructor by blob order (`:240`) | `enforcement/N53` is designed, specced and audited as `E331` (`docs/elements/specs/E331-import-scope-SPEC.md`), unbuilt (`docs/arcs/enforcement-arc.md:607`) | constrains. Check 5's second row waits on `E331` built |
| `E242`, a record with a quantity-1 field is linear at load (`checker-core/CK31`, built, `docs/elements/ledger.md:495`) | PRB-113 makes a key record over a `Secret` duplicable (`:241`) | PRB-113 is FIXED by `E242` (`records/lenses/problems.md:1590-1597`) | agrees. The wait on PRB-113 is discharged. `Key` holds `Bytes` at ω here, so linearity does not bear on this element until KC17 changes the field |
| the module holding `with-root` (design asks the SPEC to name it, `:288`) | `kr` stays inside its module once GAP-28 allows it (`:168`); a root opens as `E216`'s `(Node i)` (`:170`); `Node` sits beside this element's module (`docs/arcs/parts/crypto-primitives-K35.md:312`) | `with-root` must build `kr`, so under a rule where only the defining module builds a value it sits in `KeyIx`'s module. Its callback takes `(Node i)` and it builds the root node, so `Node` and its constructor must be visible there. A `Node` module that imports `KeyIx` makes that a cycle | constrains. `with-root`, `KeyIx` and `Node` share `lib/crypto/keyix.chiral`: `E216` lands `Node`, `derive-node` and `derive-key` in this file. The alternative is an N54 form that lets a kept constructor reach one named module. Both go to their owners as conditions (§5) |
| `lib/crypto/` and the compiler's closure | not stated | `E244`'s probe counts no `(module crypto/` in the compiler's blob (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:69`). `lib/evidence/blob-owner.chiral:6-12` imports nothing under `crypto/`, `module/`, `lowering/` or `typing/` | agrees. No step touches the compiler's closure, so no generations are owed. Each step re-runs the count and stops if it is non-zero |
| `E207`'s `crypto/domain` (`DeriveUse`, `DuplexUse`, `TagLen`) | the label sums of `docs/elements/specs/E207-domain-separator-SPEC.md:96-98` | `E207` is `design` in the ledger, its SPEC `audited`; `lib/crypto/domain.chiral` does not exist | constrains. Step 1 imports `crypto/domain` and waits on `E207` built |
| the census's carrier (`:244`) | a source scan as `prog/prose-lint.prog` reads files, or a signature walk over the loaded blob | `lib/evidence/blob-owner.chiral` reads a resolved blob into keyed extents (`bo-read`, `:142`; `bo-split`, `:139`), each extent's imports (`bo-imports`, `:159`) and its forms as `Sexp`. `E219`'s census and `E244`'s row 16a run on it (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:63`) | agrees, and picks it: the census is a native judge over `evidence/blob-owner`, reading each `def` and `declare` type and each `data` head as written. A walk over the loaded `Sig` would link `module/` and `typing/` into a judge, which `blob-owner`'s closure rule avoids |
| the exits' mark | two named exits per module, counted as `secret-reveal` is (`:238`; `lib/capability/secret.chiral:41`) | a census over surface forms cannot tell a send exit returning `Bytes` from a plaintext-returning entry such as `E244`'s `unwrap` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:128`) | constrains. The exits go through one record, `(data Wire () (wire (wb Bytes)))`: a send exit is a def from an indexed output to `Wire`, a receive exit a def from `Wire` to an indexed output. r7 runs this form |
| the guarantee line's carrier | each module states one of four arms (`:239`) | a name is unique blob-wide (`lib/evidence/blob-owner.chiral:24-27`), so a fixed def name collides across modules | constrains. `(data KeyGuar () (g-brand) (g-path) (g-label) (g-tag))` in `keyix`; each keyed module holds exactly one def typed `(List KeyGuar)`, found by its type, its name free |
| `seat-at`, the erased-position rule | in force under `E171` at `lib/typing/kernel.chiral:571` (`:243`) | `seat-at` is now at `:635`, under `E171`'s comment at `:621-627` | agrees. Line drift only |

- **Constraints carried into §3:** `E207`, `E331`, `N54` and `E243`'s gate
  before step 1; `with-root` after `E216` lands `Node` in `keyix`; `Wire` as
  the exit mark; the guarantee found by type; the census on `blob-owner`; no
  compiler-closure count above zero.
- **Refusals:** none. Every target admits Shape A. Two of the design's waits
  are discharged (GAP-29 by `E243`, PRB-113 by `E242`), and one of its
  measurements has moved (two roots together now lower). Both are reported to
  the design's next revisit (§5).
- **Prior art.** The callback generic in its brand is `runST`'s rank-2 seal,
  and the escape refusal (Q7) is the same side condition: FD-62
  (`records/findings.md:1964`) pins `runST`, Koka's `run` and `letregion`, each
  discharging a region by its being free in neither context nor result type.
  Haskell 2010's export of a type without its constructors is the prior art for
  N54, unpinned and owed on N54's own row. How a published library types key
  confusion away (a keyset bound to a primitive, a named brand on a value) was
  not searched in this run: no `FD` row matches "brand", "phantom" or "key
  confusion" (grep of `records/findings.md`, 2026-11-22). It is owed research
  (§5).

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions, re-measured (no tree write)
- **Target:** none.
- **Change:** confirm each wait: `E207` built (`lib/crypto/domain.chiral`
  exists, its phase green); `E331` built; `N54` designed, built, and its form
  read; `E243`'s phase 46 committed and green. Re-run Q1 to Q9, r2a, r2b and
  r7 on HEAD with `E207`'s real sums in the head, expecting the right-hand
  column of §2. Count `(module crypto/` and `(module evidence/` in the
  compiler's blob; both 0. Re-grep for a free phase number: `Phase 192`,
  `phase 192` and `run_phase 192` occur nowhere on 2026-11-22. If a row moves,
  stop and report it.
- **Rests on:** `E207`, `N53`/`E331`, `N54`, `LE34`/`E243`.
- **Size:** S.

### Step 1: the index, the key, the wire and the guarantee
- **Target:** new `lib/crypto/keyix.chiral`, `(module crypto/keyix)`,
  importing `prelude/prelude` and `crypto/domain`.
- **Change:**
  - `(data KeyIx () (kr) (kd (p KeyIx) (d DeriveUse)))`.
  - `(data Key ((i KeyIx)) (key (kb Bytes)))`.
  - `(data Wire () (wire (wb Bytes)))`, with `wire-bytes (-> Wire Bytes)` and
    `bytes-wire (-> Bytes Wire)`. `Wire` keeps no constructor: any bytes may
    enter, and the receiving module's tag refuses them at run time (`:238`).
  - `(data KeyGuar () (g-brand) (g-path) (g-label) (g-tag))`.
  - Kept in this module, in N54's form: `kr` and `key`. Exported: `KeyIx`,
    `kd`, `Key`, `Wire`, `KeyGuar` and its arms. `kd` stays exported because
    callers write `(kd i d)` in types and erased arguments; an index at `kd`
    over a rigid brand names no key a caller can make.
  - A head comment of the refusals the module gives (brand, path, label) and
    the one it hands to each keyed module (tag), citing
    [[arcs/parts/crypto-primitives-K36]] §5.
- **Rests on:** `E207` built; `N54` for `kr` and `key` kept; `N53`/`E331`
  for the keep to reach later extents.
- **Size:** S, about 25 lines.

> `E216` lands `Node`, `derive-node` and `derive-key` in this file between
> steps 1 and 2 (§2, the module holding `with-root`). Not this SPEC's step.

### Step 2: the root introduction
- **Target:** `lib/crypto/keyix.chiral`, def `with-root`.
- **Change:**
  `(def with-root (-> (0 R (type 0)) (=> Bytes (-> (0 i KeyIx) (=> (Node i) R)) R)) …)`,
  building the root node from the bytes and calling the callback at `kr`. `R`
  cannot name the callback's `i` (Q7). This is the one site that names `kr`.
  The `Bytes` argument is KC17's opened key once KC17 lands (§1 non-goals).
- **Rests on:** `E216`'s `Node` in this file; `LE60`/`E325` for the brand to
  carry no word at the callback (not gated, §2); `KC17` for the argument's
  carrier.
- **Size:** S, about 6 lines.

### Step 3: the phase, checks 1 to 4
- **Target:** new judge `prog/gate-keyix.chiral` on
  `lib/evidence/gate-judge.chiral`'s `gj-run`; new front end
  `tools/test/keyix.sh` with `edit_def`; fixtures under
  `tools/test/samples/e214/`; one `run_phase` line in
  `tools/test/run-tests.sh`. The form is `E406`'s
  (`docs/elements/specs/E406-socket-write-that-neither-blocks-SPEC.md:76`).
- **Change:** a fixture keyed module `e214/fix` importing `crypto/keyix` and
  `crypto/domain`. It defines `(data FCt ((i KeyIx) (u DuplexUse)) (fct (cb Bytes)))`,
  `fseal` and `fopen` generic in `(0 i KeyIx)` and `(0 u DuplexUse)` over a
  `(Key i)`, its send exit `(FCt i u)` to `Wire` and its receive exit `Wire`
  to `(FCt i u)`, and one `(List KeyGuar)` def holding all four arms. Its
  cipher is a byte-wise add of the key, which the rows do not read. Rows, each
  with its fixture root:
  - **K1 brand:** a key derived under `d-link` from an outer root seals; one
    derived alike from a second, nested root opens it. Fails to load. Twin K1+
    under one root runs and prints the message.
  - **K2 label:** an `x-seal` output opened at `x-tag`. Fails to load. Twin
    K2+ at `x-seal` runs.
  - **K3 path:** sealed under `(kd i d-link)`, opened with the `d-route` key.
    Fails to load. Twin K3+ under `d-link` both sides runs (Q5 today).
  - **K4 scope:** a def generic in `(0 i KeyIx)` returns `(FCt i x-seal)` out
    of a `with-root` call whose callback sealed it. Fails to load.
  - **K-wire:** an output sent through the exit out of one opening and
    received into a second opening of the same root bytes runs (r7); the same
    with different root bytes fails the fixture's tag at run time and prints
    the refusal.
- **Mutants** (each by `edit_def` on a scratch `lib/` under `JB_LIB`, red set
  pinned whole):
  - **M1** `with-root`'s brand hoisted to a parameter, `R` fixed to `I64`:
    K1 loads. Red {K1}.
  - **M2** `fopen` given a second label variable decoupled from the output's:
    K2 loads. Red {K2}.
  - **M3** `derive-key` returning `(Key i)` from `(Node i)`: K3 loads. Red
    {K3, K3+}, since K3+'s types no longer meet. A `Node` and a `Key` at one
    path is `E216`'s check 3, and this phase does not convict it (`:273`).
  - **M4** `with-root`'s brand hoisted with `R` free: K1 and K4 load. Red {K1,
    K4}.
- **Rests on:** steps 1 and 2; `E216`'s `derive-key`; `E208`'s judge floor
  (built).
- **Size:** M, about 110 judge lines and eight fixtures of about 20 lines.

### Step 4: the census
- **Target:** `prog/gate-keyix.chiral`, rows C1 to C4; fixtures
  `e214/census-*`.
- **Change:** over `bo-read` of each fixture root's blob, for each extent
  whose `bo-imports` holds `crypto/keyix`:
  - an **indexed type** is a `data` whose first parameter's kind is `KeyIx`;
  - a **key** is `Key` or `Node`;
  - each `def` or `declare` whose arrow names a key in a domain position has
    a result whose head is an indexed type, `Unit`, or `Wire`;
  - the extent holds exactly one send exit (an indexed type to `Wire`) and
    one receive exit (`Wire` to an indexed type), and the judge prints both
    names;
  - the extent holds exactly one def typed `(List KeyGuar)`, and the judge
    prints its arms.
  `crypto/keyix` itself is exempt as the index's own extent. Rows: **C1** the
  base fixture passes and prints its exits and four arms; **C2** a fixture
  with a def from `(Key i)` to `Bytes` is named; **C3** a fixture with no
  guarantee def is named; **C4** a fixture with two send exits is named.
- **Mutants:** **M5** the base fixture's `fopen` returns `Bytes` from the
  key: red {C1}. **M6** the judge's key set drops `Node`: a census fixture
  with `(Node i)` to `Bytes` passes, red {C5}, where C5 is that fixture named.
  Row C5 is added with M6.
- **Rests on:** `lib/evidence/blob-owner.chiral`; `E219`'s reading rules.
- **Size:** M, about 140 judge lines and four fixtures.

### Step 5: forgery, check 5
- **Target:** `prog/gate-keyix.chiral`, rows F1 and F2; fixtures `e214/forge-*`.
- **Change:** **F1** a module importing `e214/fix` builds an `FCt` by its
  constructor and fails to load with N54's `Judg` arm. **F2** a module that
  does not import `e214/fix`, sitting later in the blob, builds one and fails
  to load with `E331`'s arm. The base fixture keeps `fct` in N54's form.
- **Mutant:** **M7** `fct` exported: F1 loads, red {F1}. F2 stays refused by
  `E331`, which is the measure that the two refusals are separate.
- **Rests on:** `N54` built; `N53`/`E331` built.
- **Size:** S, about 30 judge lines and two fixtures.

> No step touches the compiler's closure (§2). Each step re-runs the
> compiler-blob count before it commits and stops on a non-zero result. A step
> that finds the count non-zero owes the build rule in [[working-discipline]]:
> build-new, test, promote, generations until two consecutive agree, a
> non-empty check before every `cmp`, a stop at `C4`.

## 4. Conformance gate

- **Baseline:** no `lib/crypto/keyix.chiral`; no phase names E214. Q1 to Q9
  run as §2's right-hand column.
- **Expected:** after step 3, K1+, K2+, K3+ and K-wire `ok`, K1 to K4
  refused, M1 to M4 each on their red set; after step 4, C1 to C5 `ok`, M5 and
  M6 on theirs; after step 5, F1 and F2 `ok`, M7 on its own.
  `registration.sh` stays green.
- **Named phase:** "the key-and-context index (E214)", `keyix.sh`, at the
  number step 0 claims (192 free on 2026-11-22).
- **Mutant:** M1 to M7 above, each run by the front end, each reddening exactly
  its pinned set. An unchanged or empty mutant reads red, as
  `prog/gate-shamir.chiral:641` does.
- **Done when:** `tools/test/run-tests.sh` dispatches `keyix.sh`, every row
  prints `ok`, and all seven mutants run and redden exactly their rows.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The key's carrier and the root's source: `key-custody/KC17` and `E206`
    (design `:241-242`). Condition on KC17: the opened key goes to
    `with-root`'s callback, generic in its brand, as `(Node i)`.
  - The brand's zero run-time presence at the callback: `LE60` (`E325`).
  - A `Node` and a `Key` at one path: `E216`'s check 3.
  - A census over keyed modules that do not import `crypto/keyix`. The
    design's check 6 reads importers alone (`:280`), and today's built keyed
    modules, `lib/crypto/chacha.chiral`, `poly1305.chiral` and
    `shamir.chiral`, import nothing of it; `crypto-primitives/K55` to `K59`
    move them onto the index (`docs/arcs/crypto-primitives-arc.md:237`, CP-32).
    The arc row asks that every keyed module carry it. Owed: a `revisit` of the
    design on whether the census names `crypto/` extents that do not import the
    index.
  - A type alias of `Key`, `Bytes` or `Wire` escapes a census over surface
    forms. Owed to the same revisit.
  - Owed research: how published libraries type key confusion away, with
    sources pinned; an `FD` row under `research`.
- **Owed to the design's revisit, this run the trigger:** GAP-29's wait is
  discharged by `E243` steps 1 and 2 (Q5, Q9 lower); PRB-113's by `E242`; the
  two-root case at `:179` now lowers (r2a, r2b); `seat-at` moved to
  `lib/typing/kernel.chiral:635`.
- **Conditions handed on:** `E216`'s SPEC lands `Node`, `derive-node` and
  `derive-key` in `lib/crypto/keyix.chiral`, or `enforcement/N54`'s design
  admits a kept constructor reaching one named module. `N54`'s design gains
  this element as a consumer: `kr`, `key` and each keyed output's constructor
  kept.
- **Follow-on:** `E216` between steps 1 and 2; `E244` step 3, the first real
  keyed module; `crypto-primitives/K55` to `K59`; `E212`'s strict sites.
- **Related:** [[arcs/parts/crypto-primitives-K36]],
  [[arcs/parts/crypto-primitives-K35]], [[arcs/parts/crypto-primitives-K27]],
  [[arcs/crypto-primitives-arc]], [[arcs/enforcement-arc]] `N53`, `N54`,
  [[arcs/lowering-and-emit-arc]] `LE34`, `LE60`, [[banks/erasure]],
  [[records/lenses/gaps]] GAP-28, GAP-29, GAP-32,
  [[records/lenses/problems]] PRB-112, PRB-113, `E207`, `E208`, `E219`,
  `E242`, `E243`, `E244`, `E325`, `E331`, [[working-discipline]].
