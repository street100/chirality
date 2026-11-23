---
element: E214
slug: key-context-index-every-keyed
title: "**The key-and-context index: every keyed output carries an erased key term and its use label, so an output used under another opened root …"
design: arcs/parts/crypto-primitives-K36.md
status: audited
updated: 2026-11-23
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
  `Key`, its one byte reader, the wire record and the root introduction
  `with-root`; `lib/crypto/keyguar.chiral` holds the guarantee sum. A keyed
  output used under another opened root, another derivation label or another
  use label fails to load. An output leaves and a received message enters
  through two named exits per keyed module, and `keyix`'s byte reader is the
  third counted exit. Every `crypto/` module and every importer of
  `crypto/keyix` states a guarantee line, the empty one where no key enters,
  and a census judge reads them all; today's keyed modules with no line are
  pinned by name beside the row that moves each onto the index. One phase
  gates all six of the design's checks, each with a mutant that is run.
- **Chosen shape:** Shape A, a brand per opened root and the derivation path
  below it (`docs/arcs/parts/crypto-primitives-K36.md:223-231`, form at
  `:167-173`). The use label is the second index, a `DuplexUse` term (`:236`).
  Run-time context is not indexed (`:237`). The guarantee is one of four arms
  (`:239`). The census rule is the design's check 6 (`:280-284`). Its carrier
  is this SPEC's to pick (`:244`), and §2 picks it. The rule as amended by
  the design's revisit (CP-82, `records/crypto-primitives.md:751`) reads
  every `crypto/` extent (reach), classifies each type by its head, and
  admits an unindexed result only beside an indexed output at the same key
  term (openers), all at `:284`.
- **Non-goals:**
  - The key's carrier. The design leaves it DEFERRED to `E206` and
    `key-custody/KC17` (`:241`). `Key`'s one field is `(kb Bytes)`, as the
    probes ran it (`:74-81`). KC17 replaces the field type, and the index does
    not move. ⚑ *2026-11-23, CP-109: the field is `(kb Bytes32)`, the sponge's 32 B record (`docs/arcs/parts/crypto-primitives-K35.md` §10 item 3); `KC17`'s carrier holds a `Bytes32` built by its opener's one `bytes32-of` and yields it with no parse, so the field type does not move either (`docs/arcs/parts/crypto-primitives-K35.md` §11 item 5; §9).*
  - The root's source. `with-root` takes the opened root's material as the
    same field type. ⚑ *2026-11-23, CP-109: a `Bytes32`, from `KC17`'s opener's one parse, or from `bytes32-of` over a fixture's literal root (§9).* Where a root opens is DEFERRED to `KC17` (`:242`), and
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
stand-ins and `I64` in place of `Bytes`. The audit re-ran at `0edd6e12`
(scratch `.../scratchpad/E214-audit/`): b1, the head with `key-bytes` as the
only reader of a key's field, `seal`, `open` and `derive` reading through it
under a result-generic `with-root`, runs, exit 6; the revisit's alias probes
a1 to a3 (`.../scratchpad/K36-revisit/`) fail as CP-82 records.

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
| `lib/module/loader.chiral:201-215`, `def->export` and `exports-of` (GAP-28) | every constructor leaves its module until GAP-28 closes; nothing ships before it (`:240`) | unchanged: every `def` and `data` charge exports. Q6 forges an output at any brand and label. `enforcement/N54` is `open`, `unminted`, no design (`docs/arcs/enforcement-arc.md:608`); its form is open among an export list, a mark per declaration and a type exported bare | constrains. Steps 1 to 7 wait on N54 built. Step 1's kept constructors are written in whatever form N54 lands |
| name scope by blob order (PRB-112) | an unimported module reaches a kept constructor by blob order (`:240`) | `enforcement/N53` is designed, specced and audited as `E331` (`docs/elements/specs/E331-import-scope-SPEC.md`), unbuilt (`docs/arcs/enforcement-arc.md:607`) | constrains. Check 5's second row waits on `E331` built |
| `E242`, a record with a quantity-1 field is linear at load (`checker-core/CK31`, built, `docs/elements/ledger.md:495`) | PRB-113 makes a key record over a `Secret` duplicable (`:241`) | PRB-113 is FIXED by `E242` (`records/lenses/problems.md:1590-1597`) | agrees. The wait on PRB-113 is discharged. `Key` holds `Bytes` at ω here, so linearity does not bear on this element until KC17 changes the field ⚑ *2026-11-23, CP-109: `Key` holds a `Bytes32` at ω, itself one `Bytes` field at ω (§9); the conclusion holds* |
| the module holding `with-root` (design asks the SPEC to name it, `:288`) | `kr` stays inside its module once GAP-28 allows it (`:168`); a root opens as `E216`'s `(Node i)` (`:170`); `Node` sits beside this element's module (`docs/arcs/parts/crypto-primitives-K35.md:312`) | `with-root` must build `kr`, so under a rule where only the defining module builds a value it sits in `KeyIx`'s module. Its callback takes `(Node i)` and it builds the root node, so `Node` and its constructor must be visible there. A `Node` module that imports `KeyIx` makes that a cycle | constrains. `with-root`, `KeyIx` and `Node` share `lib/crypto/keyix.chiral`: `E216` lands `Node`, `derive-node` and `derive-key` in this file. The alternative is an N54 form that lets a kept constructor reach one named module. Both go to their owners as conditions (§5) |
| `lib/crypto/` and the compiler's closure | not stated | `E244`'s probe counts no `(module crypto/` in the compiler's blob (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:69`). `lib/evidence/blob-owner.chiral:6-12` imports nothing under `crypto/`, `module/`, `lowering/` or `typing/` | agrees. No step touches the compiler's closure, so no generations are owed. Each step re-runs the count and stops if it is non-zero |
| `E207`'s `crypto/domain` (`DeriveUse`, `DuplexUse`, `TagLen`) | the label sums of `docs/elements/specs/E207-domain-separator-SPEC.md:96-98` | `E207` is `design` in the ledger, its SPEC `audited`; `lib/crypto/domain.chiral` does not exist | constrains. Step 1 imports `crypto/domain` and waits on `E207` built ⚑ *2026-11-23, CP-109: step 1b; step 1a imports `prelude/prelude` alone (§9)* |
| the census's carrier (`:244`) | a source scan as `prog/prose-lint.prog` reads files, or a signature walk over the loaded blob | `lib/evidence/blob-owner.chiral` reads a resolved blob into keyed extents (`bo-read`, `:142`; `bo-split`, `:139`; `BoExt` keyed by module name, `:46`), each extent's imports (`bo-imports`, `:159`) and its forms as `Sexp`. `E219`'s census and `E244`'s row 16a run on it (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:63`) | agrees, and picks it: the census is a native judge over `evidence/blob-owner`, reading each `def` and `declare` type and each `data` field as written. A walk over the loaded `Sig` would link `module/` and `typing/` into a judge, which `blob-owner`'s closure rule avoids. It reads the blob, not the checked program, so a fixture the census names need not load (`:284`, mutant b) ⚑ *2026-11-22, CP-99: the carrier is the file listing, each listed file read alone with `surface/sexp`, no blob and no `blob-owner`, since `bo-read`'s extents can be forged or swallowed (PRB-235); §7, the listing* ⚑ *2026-11-22, bounded re-audit: each type is read through the parser's own `parse`, `extract-2` and `parse-field-spec` (`lib/surface/parse.chiral:164`, `:84`, `:599`), so the census holds no second copy of a parser rule (§8, one reader)* |
| the census's reach (`:284` (a)) | every extent under `crypto/` beside every importer of `crypto/keyix`; today's non-carriers pinned whole, each beside the row that moves it, `K55` to `K59` for the keyed ones | `lib/crypto/` holds six modules today: `chacha`, `keccak-p`, `poly1305`, `prim`, `shamir`, `shamir-refresh`, none importing `crypto/keyix`. `keccak-p` is the permutation and `prim` GF(256) arithmetic (`lib/crypto/prim.chiral:1`, `:19-20`), no key entering either. `shamir-refresh` is `E221`, whose row is `K62`, and `K62`'s row owes "the brand (E214)" (`docs/arcs/crypto-primitives-arc.md:1257`); the design's `K55` to `K59` omits it | constrains. A blob reaches only what its root imports, so the tree row's root is written by the front end from `ls lib/crypto/*.chiral` and a grep of `lib/` and `prog/` for `(import "crypto/keyix")`, and a new file joins it unasked. The pinned set: `crypto/chacha` (`K57`), `crypto/poly1305` (`K55`, `K56`, `K58`), `crypto/shamir` (`K59`), `crypto/shamir-refresh` (`K62`). `keccak-p` and `prim` take the empty line in step 4. The `K62` omission is returned to the design as drift (§5) |
| the exits' mark | two named exits per module, counted as `secret-reveal` is (`:238`; `lib/capability/secret.chiral:41`); `keyix`'s byte reader a third (`docs/arcs/parts/crypto-primitives-K36.md:284` (a)) | a census over surface forms cannot tell a send exit returning `Bytes` from a plaintext-returning entry such as `E244`'s `unwrap` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:128`). A keyed module's cipher reads the key's bytes, and `key` kept in `keyix` leaves it no `case` on `Key` | constrains. The exits go through one record, `(data Wire () (wire (wb Bytes)))`: a send exit is a def from an indexed output to `Wire`, a receive exit a def from `Wire` to an indexed output. r7 runs this form. `keyix` holds one reader, `key-bytes`, from `(Key i)` to `Bytes`; b1 runs a cipher through it ⚑ *2026-11-23, CP-109: `key-bytes` returns `Bytes32`, and a cipher reads `b32-bytes` of it (§9)* |
| the guarantee line's carrier | each module states one of four arms (`:239`); every `crypto/` extent states one, the empty one where no key enters, the label sums included (`:284` (a)) | a name is unique blob-wide (`lib/evidence/blob-owner.chiral:24-27`), so a fixed def name collides across modules. `crypto/domain` imports only `prelude/prelude` (`docs/elements/specs/E207-domain-separator-SPEC.md:62`, `:91`) and `keyix` imports `crypto/domain` for `DeriveUse`, so a `KeyGuar` in `keyix` puts `domain`'s line in a cycle | constrains. `(data KeyGuar () (g-brand) (g-path) (g-label) (g-tag))` in its own `lib/crypto/keyguar.chiral`, importing only `prelude/prelude`; each read extent holds exactly one def typed `(List KeyGuar)`, found by its type, its name free |
| the census's type heads (`:284` (b)) | a head that is neither a data type, `Unit` nor a bound type variable is named, never passed | a def of type `(type 0)` does not unfold in conversion at `0edd6e12` (a1 `case scrutinee has a non-data type`, a2 and a3 `type mismatch`). The base types are no `data`: `base-senv` names `I64`, `Str`, `Bytes`, `Region` and `Row` (`lib/surface/parse.chiral:507`); `Unit` is a `data` (`lib/prelude/prelude.chiral:17`). Today's `lib/crypto/` heads are base types, `List` and the modules' own `data` (grep, 2026-11-22) | constrains. A head resolves when it is a `data` or `porttype` declared in the blob, a `base-senv` name, `type`, an arrow, or a binder of the enclosing arrow; any other head is named ⚑ *2026-11-22, CP-99: the live heads include `refine`, in domains at `lib/crypto/keccak-p.chiral:31` and `:60`, so the rule as written named `crypto/keccak-p` and C6 read red on today's tree; the set gains `refine` and the four arrow heads, and reads data parameter kinds (§7, the signature reading)* |
| `seat-at`, the erased-position rule | in force under `E171` at `lib/typing/kernel.chiral:571` (`:243`) | `seat-at` is now at `:635`, under `E171`'s comment at `:621-627` | agrees. Line drift only |

- **Constraints carried into §3:** `E207`, `E331`, `N54` and `E243`'s gate
  before step 1; ⚑ *2026-11-23, CP-109: before step 1b, with `E206` step 0; step 1a waits on none of them (§9).* `with-root` after `E216` lands `Node` in `keyix`; `Wire` as
  the exit mark and `key-bytes` the third; the guarantee found by type, its
  sum in `crypto/keyguar`; the census on `blob-owner`, over every `crypto/`
  extent and every `keyix` importer, with the non-carrier pin; no
  compiler-closure count above zero. ⚑ *2026-11-22, CP-99: the census reads the file listing, and `blob-owner` leaves its closure (§7).*
- **Refusals:** none. Every target admits Shape A. Two of the design's waits
  are discharged (GAP-29 by `E243`, PRB-113 by `E242`), and one of its
  measurements has moved (two roots together now lower). The design's revisit
  took both (CP-82) and amended check 6, which steps 4 to 6 now follow.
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
  column of §2, and b1, a1, a2 and a3 as the audit ran them. List
  `lib/crypto/` against §2's reach row and every head in its signatures
  against the head rule; a new module or a head outside the rule moves the
  pinned set or the expected output, and is reported. Count `(module crypto/`
  and `(module evidence/` in the compiler's blob; both 0. Re-grep for a free
  phase number: `192` occurs nowhere in `tools/test/run-tests.sh` on
  2026-11-22 (the highest `run_phase` is 165), nor as a phase in another
  SPEC or arc. If a row moves, stop and report it.
- **Rests on:** `E207`, `N53`/`E331`, `N54`, `LE34`/`E243`. ⚑ *2026-11-23, CP-109: these four, and `E206` step 0 built, are confirmed before step 1b; before step 1a only the compiler-blob count and the anchor grep run (§9, the steps).* ⚑ *Re-audit 2026-11-23: "the anchor grep" names no check of step 0; before step 1a the compiler-blob count runs alone, with `lib/crypto/keyguar.chiral` confirmed absent (§10).*
- **Size:** S.

### Step 1: the index, the key, its reader, the wire and the guarantee
- **Target:** new `lib/crypto/keyguar.chiral`, `(module crypto/keyguar)`, ⚑ *2026-11-23, CP-109: read `(module crypto/keyguar (cat A) (alt upper))`; a header without both clauses is refused at load (probe 1), and `E206`'s row 7f (ii) reads this coordinate (§9). The step divides: **1a** lands this file alone, **1b** lands `keyix` (§9).*
  importing `prelude/prelude`; new `lib/crypto/keyix.chiral`,
  `(module crypto/keyix)`, importing `prelude/prelude`, `crypto/domain` and ⚑ *2026-11-23, CP-109: read `(module crypto/keyix (cat A) (alt upper))`, by probe 1 (§9).*
  `crypto/keyguar`. ⚑ *2026-11-23, CP-109: and `crypto/keccak-sponge`, for `Bytes32`, from step 1b (§9).*
- **Change:**
  - In `keyguar`: `(data KeyGuar () (g-brand) (g-path) (g-label) (g-tag))`
    and its own line, a def typed `(List KeyGuar)` holding `nil`. Its own
    module because `crypto/domain` states a line and `keyix` imports
    `domain` (§2).
  - In `keyix`: `(data KeyIx () (kr) (kd (p KeyIx) (d DeriveUse)))`.
  - `(data Key ((i KeyIx)) (key (kb Bytes)))`, and its one reader ⚑ *2026-11-23, CP-109: `(data Key ((i KeyIx)) (key (kb Bytes32)))` (§9).*
    `key-bytes (-> (0 i KeyIx) (=> (Key i) Bytes))`, the counted third exit ⚑ *2026-11-23, CP-109: `key-bytes (-> (0 i KeyIx) (=> (Key i) Bytes32))`; a cipher reads `b32-bytes` of its result (§9).*
    (design `:284` (a)): a keyed module's cipher reads the key through it,
    since `key` is kept (b1).
  - `(data Wire () (wire (wb Bytes)))`, with `wire-bytes (-> Wire Bytes)` and
    `bytes-wire (-> Bytes Wire)`. `Wire` keeps no constructor: any bytes may
    enter, and the receiving module's tag refuses them at run time (`:238`).
  - `keyix`'s line: a def typed `(List KeyGuar)` holding `g-brand` and
    `g-path`, the two refusals its key carries.
  - Kept in this module, in N54's form: `kr` and `key`. Exported: `KeyIx`,
    `kd`, `Key`, `key-bytes`, `Wire` and its two converters. `kd` stays
    exported because callers write `(kd i d)` in types and erased arguments;
    an index at `kd` over a rigid brand names no key a caller can make.
  - A head comment of the refusals the module gives (brand, path, label), the
    one it hands to each keyed module (tag), and `key-bytes` as the one place
    a key's bytes come back, citing [[arcs/parts/crypto-primitives-K36]] §5
    and §6, check 6.
- **Rests on:** `E207` built; `N54` for `kr` and `key` kept; `N53`/`E331`
  for the keep to reach later extents. ⚑ *2026-11-23, CP-109: these are step 1b's, with step 1a and `E206` step 0; step 1a rests on nothing outside `prelude/prelude`, since `keyguar` keeps no constructor and imports nothing else (§9).*
- **Size:** S, about 35 lines in two files. ⚑ *2026-11-23, CP-109: 1a about 6 lines, 1b about 30 (§9).*

> `E216` lands `Node`, `derive-node` and `derive-key` in this file between
> steps 1 and 2 (§2, the module holding `with-root`). Not this SPEC's step. ⚑ *2026-11-23, CP-109: between steps 1b and 2 (§9).*

### Step 2: the root introduction
- **Target:** `lib/crypto/keyix.chiral`, def `with-root`.
- **Change:**
  `(def with-root (-> (0 R (type 0)) (=> Bytes (-> (0 i KeyIx) (=> (Node i) R)) R)) …)`, ⚑ *2026-11-23, CP-109: `(=> Bytes32 (-> (0 i KeyIx) (=> (Node i) R)) R)`; a root of another length is refused by `bytes32-of` before any `Node` exists (§9).*
  building the root node from the bytes and calling the callback at `kr`. `R`
  cannot name the callback's `i` (Q7). This is the one site that names `kr`.
  The `Bytes` argument is KC17's opened key once KC17 lands (§1 non-goals). ⚑ *2026-11-23, CP-109: the `Bytes32` argument, from `KC17`'s opener's one `bytes32-of` (§9).*
- **Rests on:** `E216`'s `Node` in this file; `N54` for `kr` kept, so this
  stays the one site that names it, and `N53`/`E331` against a later extent
  naming it by blob order; `LE60`/`E325` for the brand to carry no word at
  the callback (not gated, §2); `KC17` for the argument's carrier.
- **Size:** S, about 6 lines.

### Step 3: the phase, checks 1 to 4
- **Target:** new judge `prog/gate-keyix.chiral` on
  `lib/evidence/gate-judge.chiral`'s `gj-run`; new front end
  `tools/test/keyix.sh` with `edit_def`; fixtures under
  `tools/test/samples/e214/`; one `run_phase` line in
  `tools/test/run-tests.sh`. The form is `E406`'s
  (`docs/elements/specs/E406-socket-write-that-neither-blocks-SPEC.md:76`).
- **Change:** a fixture keyed module `e214/fix` importing `crypto/keyix`,
  `crypto/keyguar` and `crypto/domain`. It defines ⚑ *2026-11-23, CP-109: and `crypto/keccak-sponge`; every fixture root enters `with-root` through `bytes32-of` over its literal, and every fixture module header carries both clauses (§9).*
  `(data FCt ((i KeyIx) (u DuplexUse)) (fct (cb Bytes)))`, `fseal` from
  `(Key i)` and `Bytes` to `(FCt i u)` and `fopen` from `(Key i)` and
  `(FCt i u)` to `Bytes`, each generic in `(0 i KeyIx)` and
  `(0 u DuplexUse)`, its send exit `(FCt i u)` to `Wire` and its receive exit
  `Wire` to `(FCt i u)`, and one `(List KeyGuar)` def holding all four arms.
  Its cipher is a byte-wise add of the key read through `key-bytes`, which
  the rows do not read. ⚑ *2026-11-23, CP-109: read through `b32-bytes` of `key-bytes` (§9).* Rows, each with its fixture root:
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
- **Rests on:** steps 1 and 2; `N54` for `kr` and `key` kept, so a fixture
  reaches a key only through `with-root` and `derive-key` (the rows read the
  types, and do not need `fct` kept, which is step 7's); `E216`'s
  `derive-key`; `E208`'s judge floor (built).
- **Size:** M, about 110 judge lines and eight fixtures of about 20 lines.

### Step 4: the empty guarantee lines in today's unkeyed `crypto/` modules
- **Target:** `lib/crypto/keccak-p.chiral`, `lib/crypto/prim.chiral` and
  `lib/crypto/domain.chiral`.
- **Change:** each gains `(import "crypto/keyguar")` and one def typed
  `(List KeyGuar)` holding `nil`, named for its module (`keccak-p-guar`,
  `prim-guar`, `domain-guar`), with a one-line comment citing
  [[arcs/parts/crypto-primitives-K36]] §6, check 6: no key enters the module.
  These are the design's "the permutation, the label sums" (`:284` (a)), and
  GF(256) arithmetic with them; no other row moves them.
- **Rests on:** step 1; `E207` built. Outside the compiler's closure (§2). ⚑ *2026-11-23, CP-109: step 1a; nothing here reads `keyix` (§9).*
  Re-run, before the commit, every phase whose front end loads one of the
  three modules (grep `tools/test/` for each), phases 42 to 44 among them,
  since `crypto/shamir` imports `crypto/prim` and `ur-census` reads `crypto/`
  extents (`lib/evidence/user-refusal.chiral:57-58`); stop on a red.
- **Size:** S, about 9 lines over three files.

### Step 5: the census, its reach, the lines and the exits
- **Target:** `prog/gate-keyix.chiral`, rows C1 to C6; fixtures
  `e214/census-*` and `tools/test/samples/e214/crypto/bare.chiral`; the front
  end writes the tree row's root.
- **Change:** over `bo-read` of each root's blob, the census reads every
  extent whose module name starts `crypto/` and every extent whose
  `bo-imports` holds `crypto/keyix` (design `:284` (a)). In each read extent: ⚑ *2026-11-22, CP-99: read each listed file alone; a `crypto/` module is a file keyed `crypto/<p>` by its path, an importer a file whose own top-level forms hold `(import "crypto/keyix")`; no extent and no `bo-imports` is read (§7, the listing).* ⚑ *Re-audit: an importer is a file whose import forms name `crypto/keyix` or any module that carries it under `E331`'s `carry` mark, closed transitively (§8, the reach through `carry`).*
  - an **indexed type** is a `data` whose first parameter's kind is `KeyIx`; ⚑ *CP-99: every parameter kind is also classified by step 6's head rule (§7, item 4).* ⚑ *Re-audit: a `data` with exactly one parameter of kind `KeyIx`, at any position, its index the argument there; two or more such parameters are named (§8, the index at any parameter).*
    a **key** is `Key` or `Node`; an **indexed output** is an indexed type ⚑ *2026-11-22: `E216` step 4 adds `Ratchet` to this key set in the commit that declares it (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md`).*
    other than a key; ⚑ *2026-11-23, CP-109: other than a key or an **indexed handle**, an indexed type outside the key set whose every field is a porttype or a handle; a handle owes no exit (§9, indexed handles).* ⚑ *Re-audit: the key set is read first and holds every indexed type with a field, in any arm, whose type spells a key, closed under that rule; a key field never leaves a type an indexed output (§10, key holders).*
  - a `def` or `declare` **names a key** when ⚑ *2026-11-23, CP-109: a domain whose indexed types are all handles names no key (§9).* ⚑ *Re-audit: the result rule still reads that def, and each such def it would name is printed as a **reader** beside the exits and pinned by C6 (§10, readers).* a domain position's type holds
    a key or an indexed type anywhere within it (`:284` (c)); ⚑ *CP-99: under any of `->`, `=>`, `->1`, `=>1`, the binder's quantity and name included in the item scanned (§7, items 1 and 2).*
  - such a def's result head is an indexed type, `Unit`, `Wire`, or a binder ⚑ *Re-audit: `Wire` only for a send exit, whose domain holds no key; a binder only when no function argument feeds it (§8, the result rule's two escapes).*
    of its own arrow, which is parametric and cannot carry a key's bytes
    (`:284` (b)); any other result is named, save the opener of step 6 and
    `keyix`'s byte reader; ⚑ *CP-99: an indexed type is read through `Maybe` here and at the exits (§7, through `Maybe`).*
  - in `crypto/keyix`, exactly one def from a key alone to `Bytes`, printed ⚑ *2026-11-23, CP-109: to `Bytes32`. The result rule's exception reads that def, so a def from a key to `Bytes32` anywhere else is named (row C21, mutant M25; §9).*
    as the byte reader, the third exit;
  - an extent that declares an indexed output holds exactly one send exit
    (an indexed output to `Wire`) and one receive exit (`Wire` to an indexed
    output), and the judge prints both names; ⚑ *CP-99: the receive exit's result is an indexed output or `Maybe` of one, as `E244`'s `wire-duplex-out` returns (§7, through `Maybe`).*
  - the extent holds exactly one def typed `(List KeyGuar)`, and the judge
    prints its arms, or `empty`. An extent with none is a non-carrier: a
    `crypto/` extent in the pinned set prints `pinned` beside its row, and
    any other non-carrier is named.
  The tree row's root is written by the front end, one `import` per ⚑ *CP-99: no root is written; the front end lists `lib/` and `prog/` at any depth and the judge decides the reach (§7, the listing).* ⚑ *Re-audit: every import extension under `$L` and `.prog` roots under `prog/` (§8, the listing front end).*
  `lib/crypto/*.chiral` and per `lib/` or `prog/` module that imports
  `crypto/keyix`, so a new file is read unasked. Rows: **C1** the base
  fixture passes and prints its two exits and four arms; **C2** a fixture
  with a def from `(Key i)` alone to `Bytes` is named; **C3** a `keyix`
  importer with no line is named; **C4** a fixture with two send exits is
  named; **C5** `crypto/bare`, importing no `keyix`, with no line and a def
  from a `Bytes` key to a ciphertext, is named a non-carrier outside the pin;
  **C6** the tree: `keyix` prints `g-brand g-path` and `key-bytes`;
  `keyguar`, `keccak-p`, `prim` and `domain` print `empty`; the non-carrier
  set equals the pin whole, `crypto/chacha` (`K57`), `crypto/poly1305`
  (`K55`, `K56`, `K58`), `crypto/shamir` (`K59`) and `crypto/shamir-refresh`
  (`K62`), and no extent is named. A new keyed module outside the index
  reddens C6, and a module moved onto it shrinks the pin in the same commit. ⚑ *CP-99: C6's expected print gains the rows of §7's C6 table, each in the commit that lands second.* ⚑ *Re-audit: `crypto/otk` also joins the key set (§8).* ⚑ *2026-11-23, CP-109: and §9's C6 rows: `crypto/keccak-sponge` from `E206` step 0, `crypto/nonce-cell` with its handles, `crypto/commit`, `crypto/record`.*
- **Mutants:** **M5** the base fixture gains a def from `(Key i)` alone to
  `Bytes` (the design's mutant c): red {C1}. **M6** the reach cut back to
  `keyix` importers (mutant a): `crypto/bare` passes unread and the tree's
  `crypto/` extents go unread, red {C5, C6}.
- **Rests on:** steps 1 and 4; `lib/evidence/blob-owner.chiral`; `E219`'s
  reading rules. The reach outside `crypto/` is sound only once `N54` keeps
  `key` (and `E216`'s `Node` constructor) in `keyix` and `N53`/`E331` scopes
  names by import, so a module that reads key bytes imports `keyix` and is
  read (`:284` (a)). ⚑ *2026-11-22, CP-99: rests on neither `blob-owner` nor `E219`'s reading rules, and waits on neither `crypto-primitives/K76` nor `records/author-calls.md:830`; rows C13 to C15, mutants M13 to M15 (§7).* ⚑ *Re-audit: rests on `surface/parse` for every type read and on `E331`'s `carry` for the reach; adds rows C19, C20, mutants M18 to M20, M23, M24 (§8).* ⚑ *E407 re-audit: step 5 rests on `lib/evidence/file-listing.chiral` and the emitter `fls_list` in `tools/test/judge.sh`, landed in their own commit before it unless `E407`'s Step 3 landed them (`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md` §7 Step 1b, §8).*
- **Size:** M, about 150 judge lines, the root writer in the front end and
  five fixtures.

### Step 6: the census, what names a key, openers and heads
- **Target:** `prog/gate-keyix.chiral`, rows C7 to C9; fixtures
  `e214/census-*`.
- **Change:** two readings on step 5's census.
  - **Openers** (`:284` (c)): an unindexed result, a plaintext or a
    verify's `Bool`, passes only where the domain also holds an indexed
    output whose first index is the same term, read as written, as a key's ⚑ *Re-audit: "its index", the one `KeyIx`-kinded argument (§8).* ⚑ *2026-11-23, CP-109: an indexed handle is no indexed output, so a handle beside a key admits no unindexed result (row C22; §9).*
    index in that domain. `fopen` passes; a def from a key alone to unindexed
    data is the leak. A body that returns key bytes under an opener's
    signature is outside the census, as the tag's run-time refusal is, and
    the judge's head comment says so.
  - **Heads** (`:284` (b)): every type in a read extent's `def`, `declare`
    and `data` fields is classified by its head. A head resolves when it is a
    `data` or `porttype` declared in the blob, a `base-senv` name
    (`lib/surface/parse.chiral:507`), `type`, an arrow, or a binder of the
    enclosing arrow; any other head, such as a def standing for a type, is
    named and never passed. ⚑ *CP-99: the set also holds the four arrow heads and `refine`, reads data parameter kinds, and names a signature that binds one spelling twice (§7, the signature reading).* ⚑ *Re-audit: read on the parser's `Surf`: `s-arr`, `s-refine`, `s-type`, `s-var`, `s-app`; any other constructor in a type is named (§8, one reader).*
  Rows: **C7** a fixture with a def from `(Node i)` to `Bytes` is named;
  **C8** a fixture opener from `(Key i)` and `(FCt j u)` to `Bytes`, `j` a
  second binder, is named; **C9** a fixture naming a type-level def
  `(def KA (-> KeyIx (type 0)) …)` in a domain is named. C9's fixture need
  not load, since the census reads the blob (a1).
- **Mutants:** **M7** the key set drops `Node`: red {C7}. **M8** the opener's
  same-term test dropped, so any indexed output in the domain admits: red
  {C8}. **M9** the head rule dropped (the design's mutant b): red {C9}.
- **Rests on:** step 5; `E216`'s `Node`. ⚑ *CP-99: rows C11, C12, C16, mutants M11, M12, M16, M17 (§7).* ⚑ *Re-audit: rows C17, C18, mutants M21, M22 (§8).*
- **Size:** S, about 60 judge lines and three fixtures.

### Step 7: forgery, check 5
- **Target:** `prog/gate-keyix.chiral`, rows F1 and F2; fixtures `e214/forge-*`.
- **Change:** **F1** a module importing `e214/fix` builds an `FCt` by its
  constructor and fails to load with N54's `Judg` arm. **F2** a module that
  does not import `e214/fix`, sitting later in the blob, builds one and fails
  to load with `E331`'s arm. The base fixture keeps `fct` in N54's form.
- **Mutant:** **M10** `fct` exported: F1 loads, red {F1}. F2 stays refused by
  `E331`, which is the measure that the two refusals are separate.
- **Rests on:** `N54` built, for `fct` kept; `N53`/`E331` built.
- **Size:** S, about 30 judge lines and two fixtures.

> No step touches the compiler's closure (§2). Each step re-runs the
> compiler-blob count before it commits and stops on a non-zero result. A step
> that finds the count non-zero owes the build rule in [[working-discipline]]:
> build-new, test, promote, generations until two consecutive agree, a
> non-empty check before every `cmp`, a stop at `C4`.

## 4. Conformance gate

- **Baseline:** no `lib/crypto/keyix.chiral` or `lib/crypto/keyguar.chiral`;
  no phase names E214. Q1 to Q9 run as §2's right-hand column, b1 exits 6,
  a1 to a3 fail at load.
- **Expected:** after step 3, K1+, K2+, K3+ and K-wire `ok`, K1 to K4
  refused, M1 to M4 each on their red set; after step 4, the re-run phases
  unchanged; after step 5, C1 to C6 `ok`, M5 and M6 on theirs; after step 6,
  C7 to C9 `ok`, M7 to M9 on theirs; after step 7, F1 and F2 `ok`, M10 on
  its own. `registration.sh` stays green. ⚑ *CP-99: step 5 adds C13 to C15 with M13 to M15, step 6 adds C11, C12, C16 with M11, M12, M16, M17 (§7); `E216` step 4 adds C10, MK1 and MK2.* ⚑ *Re-audit: step 5 also adds C19, C20 with M18 to M20, M23, M24; step 6 adds C17, C18 with M21, M22 (§8).* ⚑ *2026-11-23, CP-109: step 5 also adds C22 with M26 to M28; step 6 adds C21 with M25 (§9).* ⚑ *Re-audit: step 5 also adds M29 to M32, C22 grown to seven fixture modules (§10).*
- **Named phase:** "the key-and-context index (E214)", `keyix.sh`, at the
  number step 0 claims (192 free on 2026-11-22).
- **Mutant:** M1 to M10 above, each run by the front end, each reddening
  exactly its pinned set. An unchanged or empty mutant reads red, as
  `prog/gate-shamir.chiral:641-648` does.
- **Done when:** `tools/test/run-tests.sh` dispatches `keyix.sh`, every row
  prints `ok`, and all ten mutants run and redden exactly their rows. ⚑ *CP-99: seventeen mutants, M1 to M17.* ⚑ *Re-audit: twenty-four, M1 to M24 (§8).* ⚑ *2026-11-23, CP-109: twenty-eight, M1 to M28 (§9).* ⚑ *Re-audit: thirty-two, M1 to M32 (§10).*

## 5. Residue and links

- **Deliberately unbuilt:**
  - The key's carrier and the root's source: `key-custody/KC17` and `E206`
    (design `:241-242`). Condition on KC17: the opened key goes to
    `with-root`'s callback, generic in its brand, as `(Node i)`. ⚑ *2026-11-23, CP-109: the carrier holds a `Bytes32` built by the opener's one `bytes32-of` where custody's bytes enter, and the opened key reaches `with-root` as that `Bytes32` (§9).*
  - The brand's zero run-time presence at the callback: `LE60` (`E325`).
  - A `Node` and a `Key` at one path: `E216`'s check 3.
  - Today's keyed `crypto/` modules on the index: `crypto/chacha`,
    `crypto/poly1305`, `crypto/shamir` and `crypto/shamir-refresh` stay
    pinned non-carriers in C6 until `K55` to `K59` and `K62` move them
    (`docs/arcs/crypto-primitives-arc.md:237`, `:1220-1224`, `:1257`).
  - A body that returns key bytes under an opener's signature: outside a
    census of signatures (design `:284` (c)), refused at run time by the tag.
  - Owed research: how published libraries type key confusion away, with
    sources pinned; an `FD` row under `research`.
- **The design's revisit has run** (CP-82, `records/crypto-primitives.md:751`,
  verdict AMEND, commit `0edd6e12`). It took GAP-29 (`E243` steps 1 and 2),
  PRB-113 (`E242`), the two-root case and `seat-at`'s move, and amended check
  6 (reach, heads, openers), which steps 4 to 6 follow. Still owed, by its
  record and this audit, none of it this SPEC's to write: the catalog row's
  "the derivation path lowers once GAP-29 closes" (`docs/elements/catalog.md:663`);
  GAP-29's lens row once `E243`'s gate lands; a revisit of `E216` to the
  one-file module (`docs/arcs/parts/crypto-primitives-K35.md:312`); and the
  design's "`K55` to `K59` for the keyed ones" (`:284` (a)), which omits
  `crypto/shamir-refresh`, `E221`, whose row `K62` owes the brand
  (`docs/arcs/crypto-primitives-arc.md:1257`).
- **Conditions handed on:** `E216`'s SPEC lands `Node`, `derive-node` and
  `derive-key` in `lib/crypto/keyix.chiral`, or `enforcement/N54`'s design
  admits a kept constructor reaching one named module. `N54`'s design gains
  this element as a consumer: `kr`, `key` and each keyed output's constructor
  kept.
- **Follow-on:** `E216` between steps 1 and 2; `E244` step 3, the first real ⚑ *2026-11-23, CP-109: between steps 1b and 2 (§9).*
  keyed module; `crypto-primitives/K55` to `K59` and `K62`; `E212`'s strict
  sites (its steps 2 to 4 wait on this element built, `E244` step 3 and
  `E243` landed, `docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:142`,
  `:156`).
- **Related:** [[arcs/parts/crypto-primitives-K36]],
  [[arcs/parts/crypto-primitives-K35]], [[arcs/parts/crypto-primitives-K27]],
  [[arcs/crypto-primitives-arc]], [[arcs/enforcement-arc]] `N53`, `N54`,
  [[arcs/lowering-and-emit-arc]] `LE34`, `LE60`, [[banks/erasure]],
  [[records/lenses/gaps]] GAP-28, GAP-29, GAP-32,
  [[records/lenses/problems]] PRB-112, PRB-113, `E207`, `E208`, `E219`,
  `E242`, `E243`, `E244`, `E325`, `E331`, [[working-discipline]].

## 6. SPEC audit, 2026-11-22

**AUDITED**, no FLAG. Fourteen FIXes. Read at `0edd6e12`, after the design's
revisit (CP-82, `records/crypto-primitives.md:751`) amended check 6 in place.
Four probes with `bin/chirality run` under `tools/contain/contain.sh`,
scratch `.../scratchpad/E214-audit/`: b1, `key-bytes` as the only reader of a
key's field under a result-generic `with-root`, exits 6; the revisit's a1 to
a3 re-run and fail as CP-82 records (`case scrutinee has a non-data type`,
`type mismatch` twice).

- **Citation truth.** The design lines (`:74-81`, `:167-173`, `:179`,
  `:223-231`, `:236-244`, `:273`, `:280-288`), `lib/evidence/blob-owner.chiral:6-12`,
  `:24-27`, `:46`, `:139`, `:142`, `:159`, `lib/module/loader.chiral:201-215`,
  `lib/lowering/compile-front.chiral:25`, `:81-83`, `:155-161`,
  `lib/typing/kernel.chiral:621-627`, `:635`, `lib/capability/secret.chiral:41`,
  `tools/test/run-tests.sh:410` (committed; `peel-index.sh` and
  `prog/gate-peel-index.chiral` untracked), `docs/elements/ledger.md:495-496`,
  `enforcement-arc.md:607-608`, `lowering-and-emit-arc.md:701`,
  `K44.md:143-145`, `K35.md:156-168`, `:312`, `K27.md:198-199`, `:250`,
  `E207` SPEC `:96-98`, `E244` SPEC `:63`, `:69`, `:128`, `:174-193`, `E406`
  SPEC `:76`, `records/findings.md:1964`, `records/lenses/problems.md:1590-1597`
  and `docs/banks/erasure.md:78` hold. FIX: the mutant guard is
  `prog/gate-shamir.chiral:641-648`, not the def line alone.
- **Code-forces honesty.** FIX: §1, §2 and the constraints now follow check 6
  as amended (reach over `crypto/`, the non-carrier pin, heads, openers,
  `keyix`'s byte reader as the third exit), and the refusals no longer name
  the revisit as owed. FIX: a new §2 reach row lists today's six `lib/crypto/`
  modules and pins the four keyed ones, `crypto/shamir-refresh` beside `K62`
  (`docs/arcs/crypto-primitives-arc.md:1257`), which the design's "`K55` to
  `K59`" omits. FIX: the guarantee sum moves to `crypto/keyguar`, since
  `crypto/domain` must state a line and `keyix` imports it; a `KeyGuar` in
  `keyix` was a cycle. FIX: `key` kept left a keyed module's cipher no
  reader; step 1 adds `key-bytes` (b1). FIX: the alias claim, unmeasured, is
  now the head rule's §2 row on a1 to a3 and `base-senv`
  (`lib/surface/parse.chiral:507`). The design's waits re-verified: GAP-29
  rests on `E243`'s gate landing (step 0), PRB-113 FIXED by `E242`, `N54`
  `open` and unminted, `N53` `specced` as `E331`; the one-module call for
  `KeyIx`, `with-root` and `E216`'s `Node`, `derive-node`, `derive-key`
  agrees with the design (`:288`), which asks `N54` for no friend-module form.
- **Plan sizing.** FIX: step 4 as written ran every census rule in one step;
  it is now step 4 (the empty lines in `keccak-p`, `prim` and `domain`, S,
  with the phases they feed re-run), step 5 (reach, lines, exits, the tree
  pin, M) and step 6 (openers, heads, the `Node` key, S). Forgery is step 7.
  FIX: steps 2, 3, 5 and 7 now each name what they rest on of `N54` (`kr`,
  `key`, `fct` kept) and `N53`/`E331`; step 1 already did. FIX: §2's GAP-28
  row read "steps 1 to 5". Every step stays outside the compiler's closure
  and re-runs the count.
- **Gate soundness.** FIX: M5 as written, `fopen` returning `Bytes` from the
  key, reddened a legal opener under check 6 (c); it is now the design's
  mutant c, a def from a key alone to `Bytes`. FIX: the design's mutants a
  (reach cut back, red {C5, C6}) and b (head rule dropped, red {C9}) had no
  row; C5, C6 and C9 carry them. Added M8, the opener's same-term test
  dropped (red {C8}), since a rule nothing mutates is aimed at a guess.
  FIX: §4 reads M1 to M10 and rows C1 to C9. `192` is free in
  `tools/test/run-tests.sh` (no occurrence; highest `run_phase` 165).
- **Residue.** Every `E#` named is minted (`E171`, `E206` to `E208`, `E212`,
  `E216`, `E219`, `E221`, `E242` to `E244`, `E325`, `E331`, `E406`). FIX: §5
  drops the two items CP-82 closed and lists what its record leaves owed
  outside this SPEC, the `K62` omission added. `E212`'s steps 2 to 4 wait on
  this element built, `E244` step 3 and `E243` landed
  (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:142`,
  `:156`); this SPEC's follow-on states the same order. The crypto lane's
  hold until memopts finishes stands (the scheduling note), and no wait is
  replaced by a weaker form.
- **Prior art.** FD-62 pins the rank-2 seal; how published libraries bind a
  key to its uses is unsearched and owed (§5), as CP-82 also records.

## 7. Revisit against K76, 2026-11-22

**AMEND, `records/crypto-primitives.md` CP-99.** Status `draft`; a bounded
re-audit of this section and the ⚑ lines it adds follows. Lines 1 to 480 keep
their numbers. Trigger: `docs/arcs/parts/crypto-primitives-K76.md`, its first
audit (`:525-644`), its re-audit (`:646-800`) and its Shape D (`:237-332`),
parked on `records/author-calls.md:830` and `:832`, both open; this run rules
on neither. Text-level, no probe.

### What the trigger reaches

| the SPEC as audited | what moved |
|---|---|
| steps 5 and 6 read extents through `bo-read` (`:260-262`) | a module writes its own `(end-module ...)` or swallows its neighbour's boundary, and every census over `bo-read` is routed around (`records/lenses/problems.md:3104`, PRB-235; probe X4 at `docs/arcs/parts/crypto-primitives-K76.md:577`, which names `E214` steps 4 to 6) |
| importers through `bo-imports` (`:262`) | the resolver reads imports with a grep and the loader with the parser (`records/lenses/problems.md:3119`, PRB-236) |
| "`E219`'s reading rules" (`:299-300`) | the reader walks `->1` and `=>1` generically and never reads a data parameter's kind (`records/lenses/problems.md:2954`, PRB-225; probe P6, `docs/arcs/parts/crypto-primitives-K76.md:107`) |
| `K76`'s consumer text: steps 4 to 6 wait on `K76` and `:830` and read the loader's record (`docs/arcs/parts/crypto-primitives-K76.md:369-377`, Q10 at `:363`) | the record cannot build before `:830` lands (`:325-327`), and whether a gate may trust its reference list is the re-audit's FLAG 1 (`:727-766`) |

The dispatch asked for "the arrow role and the kind walk from `K76`'s table".
`K76` holds no table now: the role table was Shape B′, which the redesign did not choose
(`docs/arcs/parts/crypto-primitives-K76.md:208-228`). The queue line that
asked for it (`.planning/DISPATCH-QUEUE.md:2006`) predates the redesign.

### The census keyed on the file listing

`docs/arcs/parts/crypto-primitives-K77.md:553-578` took `E407` off `:830` by
reading the file listing of `lib/crypto/`. The census here admits the same
key. What it reads, and where each fact comes from:

| fact | from a resolved blob, as written | from the listing |
|---|---|---|
| which modules are read | extents keyed `crypto/`, and extents whose `bo-imports` holds `crypto/keyix` | files under `lib/crypto/` at any depth; files under `lib/` and `prog/` whose own top-level forms hold `(import "crypto/keyix")`, read by the judge ⚑ *re-audit: every import extension, `.prog` roots, and the `carry` closure (§8)* |
| each module's forms | `bo-split` at in-band markers | the file read alone by `read-all-str` (`lib/surface/sexp.chiral:272`) |
| which names are keys, indexed types, `Wire`, `KeyGuar` | declarations in read extents | declarations in read files. A module that names `KeyIx`, `Key` or `Node` imports `crypto/keyix` once `E331` scopes names by import, so every indexed type is declared in a read file ⚑ *re-audit: false as written; under `E331` a module sees `keyix`'s names through any import that carries it (`docs/elements/specs/E331-import-scope-SPEC.md:20-22`), so the reach is the `carry` closure (§8)* |
| which heads are declared types (step 6) | `data` and `porttype` declared in the blob | `data` and `porttype` declared at top level in any listed file; a head that a read file defines by `def` or `declare` is named before that set is consulted |

**No fact the census reads is one only a resolved blob carries.** The blob
gave extents, which the listing gives without an in-band marker, and the
closure that compiled together, which the census never needed: it reads
signatures as written, and a fixture it names need not load (`:99`, probe a1).
Steps 5 and 6 wait on neither `K76`, `records/author-calls.md:830` nor `:832`.

- **The front end** lists as `E407`'s Step 4 does
  (`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:266-283`):
  `find` following no link, NUL-counted, over `$L` whole and `prog/`, and for
  a fixture row over that row's directory under `tools/test/samples/e214/`.
  One `module <key>` line per file, the key the path below the listed root
  less `.chiral` (`MAP.md:54-64`), so a fixture at
  `tools/test/samples/e214/<row>/crypto/bare.chiral` keys `crypto/bare`, and
  `files` and `links` counts. It writes no root and decides no verdict. ⚑ *Re-audit: as written it listed `.chiral` alone and held `prog/` to the module-key grammar, which 12 of today's `prog/*.chiral` paths miss (`prog/samples/e106_reject_drop_tail.chiral`, `prog/demo/_ref.chiral`); §8, the listing front end, replaces this bullet's predicates.*
- **The judge** drops `evidence/blob-owner` from its imports and reads each
  listed file itself. Row **C14**: red unless `links` is 0, the `module` lines
  number exactly `files`, each key fits the path grammar and no key repeats,
  across `lib/`, `prog/` and the fixture directory (`E407`'s W1 form,
  `docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:243-246`). ⚑ *Re-audit: and at least one file; under a red C14 nothing else is judged; the rule lives in one shared module (§8).*
- A file whose text fails to read as a complete datum sequence is named `unread <key>`.
  A top-level `(end-module ...)` in a listed file is named, since only the
  resolver writes one (`lib/typing/kernel.chiral:207`).

What the listing catches that the blob form missed: a forged marker files
nothing, since no extent is built; a swallow's opening file is `unread` and
named, and its closing file's forms are read as its own; a file in a
subdirectory of `lib/crypto/` is read whether anything imports it or not
(row C13).

What the listing does not catch:

- a module outside `lib/`, `prog/` and the row's fixture directory, as the
  blob form's root writer (`:281-283`) did not; ⚑ *re-audit: owner and reach in §8, the limits*
- a name told apart from another by its binding: the census identifies
  names by spelling, as the blob form did. Before `E331`, blob order scopes
  names (PRB-112), which step 5 already rests on (`:300-303`). The declared
  set spans every listed file, so a head spelled like a `data` some unrelated
  file declares passes unless a read file defines that spelling; under
  `E331` an alias that hides a key must name `KeyIx`, `Key`, `Node` or an
  indexed type, sits in a read file, and is named; ⚑ *re-audit: owner `enforcement/N53` (`E331`), §8*
- what links: the census reads text per file, as the blob form read text per
  extent, and judges no linked program; ⚑ *re-audit: owner in §8*
- a swallow's real effect: in a blob the swallowed forms are never installed,
  and the census reads them anyway, which can only add names. ⚑ *re-audit: no hole; a swallow's opening file is `unread` and red, owner of the defect PRB-235 (§8)*

### The signature reading, held by the census

The census needs from a signature its domain items, its result head, its
binder names and every head classified. None of these is a resolution fact
the loader alone holds, provided every shape outside the census's closed set
is named, a false positive and a visible red.

1. **Arrows.** `->`, `=>`, `->1` and `=>1` read alike
   (`lib/surface/parse.chiral:183-186`). Every item but the last is a domain
   item; the last is the codomain, read again when it is an arrow. Under `=>`
   and `=>1` a first item headed `row` (`lib/surface/parse.chiral:423-427`)
   is scanned as a domain item and read as no binder. ⚑ *Re-audit: read as the parser's one `s-arr` with its `lin` and `row` fields, no head list of the census's own (§8, one reader).*
2. **What names a key.** A key or an indexed type spelled anywhere in a
   domain item, the binder's quantity and name included. The test reads no
   binder shape, so no binder reading hides a key:
   `(->1 (0 i KeyIx) (1 k (Key i)) Bytes)` names a key and its `Bytes` result
   is named (row C11).
3. **Binders.** An item is a binder exactly when the parser's `try-qbinder`
   takes it: three items, the quantity token `0`, `1` or `w`, then a symbol
   (`lib/surface/parse.chiral:49-80`). Binder names serve the result rule (a
   binder of its own arrow) and the opener's same-term test alone. A
   signature that binds one spelling twice is named (row C16), so within one
   signature a spelling is one binder. ⚑ *Re-audit: a binder is an `sbind` the parser built (`lib/surface/parse.chiral:491-495`), its name `"_"` when `try-qbinder` refused the item; no copy (§8).*
4. **Kinds.** A `data` parameter is `(name kind)` as `build-params` takes it
   (`lib/surface/parse.chiral:580-595`). Every parameter kind is classified by
   the head rule as a field type is, so a kind spelled as a def is named
   (row C12), the class of P6. ⚑ *Re-audit: split by `extract-2` and read by `parse`, as `build-params` does (§8).*
5. **Heads.** The closed set of `:318-323` gains the four arrow heads with
   their items, and `refine`: its first item is classified as a type, and its
   predicates (`lib/surface/parse.chiral:389-395`) are classified as no type
   and scanned for key spellings only. `lib/crypto/keccak-p.chiral:31` and
   `:60` type domains `(refine I64 (>= 0) (< 5))`, so the rule as written
   named `crypto/keccak-p`, and §2's head row (`:103`) read the live heads as
   base types, `List` and each module's own `data`. ⚑ *Re-audit: held; read on `s-refine`'s `base` and `atoms` (§8, item 6 of the press).*
6. **Forms read.** `def`, `declare` and `extern` types; `data` and `porttype`
   fields and parameter kinds. Any other top-level head in a read file save
   `import` and `module` is named. `lib/crypto/` holds no `extern`,
   `porttype`, `target` or `profile` today (grep). ⚑ *Re-audit: a `def` with no type of its own is read at its name's `declare` in the same file, and named where none is (`lib/crypto/prim.chiral:48-49`); §8.*

The copied piece is `try-qbinder`'s rule, a second reading of one parser
function, the class of `docs/arcs/parts/crypto-primitives-K76.md:465`. A
quantity token the parser adds makes its binder an unknown head here, named.
A token the parser drops leaves the census reading a binder where the parser
reads an application, which can pass a global head as a binder result; that
window opens only on a parser change, and C11's `w` and `1` binders and C16
hold today's reading. `records/findings.md:2308` (FD-67) and `:2546` (FD-70)
pin the published rule that two readers of one input agree by one grammar.
`K76`'s record, once built, would retire the copy; moving onto it is a later
revisit and no wait. ⚑ *Re-audit: superseded. The census reads through the parser's own functions, so no rule is copied and this window does not open (§8, one reader).*

### Through `Maybe`

`E244`'s receive exit is
`(=> (0 i KeyIx) (w u DuplexUse) Wire (Maybe (DuplexOut i u)))`
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:722-723`).
A receive exit is a def whose domain holds `Wire`, no key and no indexed type,
and whose result is an indexed output or `(Maybe <indexed output>)`. The
result rule of `:268-271` reads `Maybe` the same way, since `none` carries no
bytes. Row **C15**: a fixture keyed module whose receive exit returns
`(Maybe (FCt i u))` passes and prints both exits.

### C6, the rows today's SPECs add

Each enters C6's expected print in whichever commit lands second, the
census's or the module's.

| module | prints | added by |
|---|---|---|
| `crypto/keyak` | `g-brand g-path g-label g-tag`; `duplex-out-wire`, `wire-duplex-out` | `E244` step 3 (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:893-903`) |
| `crypto/keyak-core` | `g-tag` | `E244` step 1 or 3 (`:867-879` there) |
| `crypto/keccak-sponge-core` | `empty` | `E206` step 1 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:374`) |
| `crypto/keccak-sponge` | `empty` | `E206` step 3 (`:374` there) ⚑ *2026-11-23, CP-109: `E206` step 0, which creates the file with its line (`docs/elements/specs/E206-keccak-sponge-SPEC.md:349`; §9)* |
| `crypto/mark` | `empty`, no exit | `E217` step 1 (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:167-172`, `:261`, `:328`) |
| `crypto/otk` | `g-brand g-path` | `E246` step 1 (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:177-180`) |
| `crypto/chacha-key`, `crypto/chacha-core` | `pinned` beside `K57`, or their own lines | `E253` step 4 (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:661-671`) |
| `crypto/keyix` | unchanged; the key set gains `Ratchet`, row C10 | `E216` step 4 (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:280-292`) |
| `crypto/keccak-state` | no line is stated, so C6 names it once both land | `E251` (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:18`), owed a line there ⚑ *2026-11-23, CP-109: under the hash path's order `E251` lands before `E214` step 5, so the line is owed in `E251`'s step 1, which then rests on step 1a (§9)* |

### Rows and mutants

| row | fixture | verdict | step |
|---|---|---|---|
| C11 | defs from `(Key i)` to `Bytes` under `->1`, `=>1`, and `->` with a `w` binder | each named as a def from a key, with no head named | 6 |
| C12 | `(def KA (type 0) KeyIx)` and `(data KT ((i KA)) (kt (b Bytes)))` | `KA` named as a head | 6 |
| C13 | `crypto/forge`, C5's form, ending in `(end-module "e214/elsewhere")`; `crypto/sw-a` ending inside an open `(import "prelude/prelude"`, `crypto/sw-b` closing it with a def from a `Bytes` key to a ciphertext | `crypto/forge` a non-carrier outside the pin and its marker named; `crypto/sw-a` `unread`; `crypto/sw-b` a non-carrier | 5 |
| C14 | the clean listing, and each listing fault of the judge bullet above | green on the clean tree, red on each fault | 5 |
| C15 | a receive exit returning `(Maybe (FCt i u))` | passes, both exits printed | 5 |
| C16 | `(-> (0 i KeyIx) (=> (Key i) (-> (0 i KeyIx) (0 u DuplexUse) (=> (FCt i u) Bytes))))` | named, `i` bound twice | 6 |

| mutant | the edit | red set |
|---|---|---|
| M11 | the arrow set cut to `->` and `=>` ⚑ *re-audit: the judge reads `s-arr` only at `lin` 0* | {C11}: the `->1` and `=>1` fixtures are named for their head |
| M12 | parameter kinds left out of the head rule | {C12} |
| M13 | the judge reads the fixture directory as one text split at its `end-module` forms, today's `bo-read` ⚑ *re-audit: for C13's row only, each listed file followed by the `(end-module "<key>")` the resolver writes; §8* | {C13} |
| M14 | a symlink under the scratch `lib/crypto/` | {C14} |
| M15 | the receive exit read without `Maybe` | {C15} |
| M16 | the double-binding test dropped | {C16}: the inner `i` passes as the key's |
| M17 | `refine` dropped from the head set | {C6}: `crypto/keccak-p` named |

### Unchanged by this trigger

`:186`, "the one site that names `kr`", holds. `ratchet` passes each callback
the child's path, `(kd i (d-ratchet rs-node))` and `(kd i (d-ratchet rs-next))`
(`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:124`), and
`E216`'s row R1 holds the symbol `kr` to one def (`:380` there).

### Found outside this trigger's reach and left as written

- **A binder result carries key bytes.** The result rule passes a binder of
  the def's own arrow as parametric (`:268-270`, design `:284` (b)). A def
  typed `(-> (0 R (type 0)) (0 i KeyIx) (=> (-> Bytes R) (Key i) R))` whose
  body applies its function argument to `(key-bytes k)` names a key, returns
  `R`, passes, and hands `Bytes` out when called at `R := Bytes` with the
  identity. It is an exit the census does not count. By reading; unprobed.
  Owed a revisit of `docs/arcs/parts/crypto-primitives-K36.md:284` (b). ⚑ *Re-audit: closed by the feeding rule, row C17, mutant M21; the design's line is owed the same rule (§8).*
- **An index at a later parameter.** `E246`'s `Otk` takes `KeyIx` as its
  third parameter (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:164`),
  so under `:263` it is no indexed type and no key, and a def from an `Otk`
  alone to `Bytes` names no key. `E246` reads the rule the same way (`:91`
  there). Owed a revisit with `E246` as trigger: either any parameter of kind
  `KeyIx` indexes, or `Otk` joins the key set. ⚑ *Re-audit: closed by both, row C19, mutant M23; `E246` owes `Otk` in the key set (§8).*

**Prior art.** `docs/arcs/parts/crypto-primitives-K77.md:553-578` is the
tree's precedent for the listing. FD-67 and FD-70 pin the single-grammar rule
the copied binder reading answers to. No query ran this run; the
parser-differential `research` run `K76` carries
(`docs/arcs/parts/crypto-primitives-K76.md:792-796`) is still owed.

## 8. Bounded SPEC re-audit of §7, 2026-11-22

**AUDITED**, no FLAG. Twelve FIXes. Bound: §7 and the ⚑ lines it appended,
plus what in lines 1 to 480 §7 contradicts. Text-level, read at `8d993d97`;
no probe ran. Every FIX below is marked ⚑ on the line it corrects.

### The listing front end

§7's front end listed `*.chiral` alone and held `prog/` to the module-key
grammar. Measured today: 12 `prog/*.chiral` paths and 45 `prog/*.prog` paths
miss that grammar (`prog/demo/_ref.chiral`,
`prog/samples/e106_reject_drop_tail.chiral`), so C14 read red on the clean
tree. The importable extensions are three (`bin/chirality-resolve.sh:65`,
`MAP.md:28`), so a `lib/crypto/<p>.port` or `.manifest` module went unread,
and a `.prog` root under `prog/` that imports `crypto/keyix` went unread.
The front end, replacing the predicates of §7's bullet:

- **Import roots.** `$L`, the `lib/` under test, and for a fixture row `$F`,
  that row's directory. `files` counts the NUL entries of
  `find "$L" "$F" -type f \( -name '*.chiral' -o -name '*.port' -o -name '*.manifest' \) -print0`; ⚑ *E407 re-audit: listed by the shared emitter, `fls_list L "$L"` and for a fixture row `fls_list F "$F"`, each call printing its own `files <tag> <n>` and `links <tag> <k>` over `-type f` and the extensions of `CHIRALITY_EXTS` (`fls_list <tag> <root> [<sub>]`, `docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md` §7 Step 1b); the predicate is the emitter's, stated there once.*
  `-type f` is the resolver's own test (`bin/chirality-resolve.sh:181`). Each
  entry prints `module L <key> <ext>` or `module F <key> <ext>`, the key the
  path below its root less the extension, held to `E407`'s grammar
  (`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:244-246`). ⚑ *E407 re-audit: the grammar is tags L and F of `fls-read` in `lib/evidence/file-listing.chiral`; that SPEC's §7 moved it out of W1.*
  Every `lib/` path meets it today (measured).
- **Program roots.** `files` adds the NUL entries of
  `find prog -type f \( -name '*.chiral' -o -name '*.prog' \) -print0`. Each ⚑ *E407 re-audit: listed by `fls_list P "$JB_REPO/prog"`, an absolute root, with its own `files P <n>` and `links P <k>`.*
  prints `root <path>`, the path below `prog/` with its extension, held to
  segments of `a-z`, `0-9`, `_` and `-` led by a letter, digit or `_`,
  joined by `/`, ending `.chiral` or `.prog`. All 280 of today's `prog/`
  sources meet it (measured). A `.prog` is a root and never an import target
  (`MAP.md:28-31`), so a program root holds no module key.
- **Links.** `links` counts `find "$L" prog "$F" -type l -print0`. ⚑ *E407 re-audit: one `links <tag> <k>` per call, each 0. The front end writes the calls' whole output to one file and hands it as `listing <path>`; the judge gives every line of that file to `fls-read`, so no file name reaches a stdin line (`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md` §8).*
- **The judge** opens `<root>/<key><ext>` or `prog/<path>` only after C14
  passes. With `links` 0 no component of a listed path is a link, and the
  grammars admit no `..` and no leading `/`, so every opened path sits under
  its root.

Each attack, on paper:

| attack | what the judge sees | row |
|---|---|---|
| a name holding a newline and a copy of a real entry's line | one NUL entry, two lines: the lines outnumber `files`, and the copied key repeats | C14 red (M18) |
| a symlink to a file outside the tree | `links` at least 1, whatever its target | C14 red (M14) |
| a symlink to a directory | `find` with no `-L` does not descend; `-type l` counts it | C14 red |
| a space, a leading dash, an upper-case letter or a dot in a name; `a.chiral.chiral` | a key outside the grammar (`a.chiral` holds a dot) | C14 red |
| `crypto/prim.port` beside `crypto/prim.chiral` | the key `crypto/prim` twice, the resolver's own collision refusal (`bin/chirality-resolve.sh:183-192`) | C14 red (M19) |
| a fixture key equal to a `lib/` key | the key repeats across `L` and `F` | C14 red |
| a `.port` module under `lib/crypto/` declaring a key reader | listed and read like any module | C6 red (M20) |
| a FIFO named `x.chiral` | not `-type f`, unlisted; the resolver's `[ -f ]` does not resolve it either | none owed |

**One listing reader.** The judge half of this rule (the counts, the
grammar per root tag, no repeat, at least one entry) is one pure module,
`lib/evidence/file-listing.chiral`, prefix `fl-`, importing only the ⚑ *E407 re-audit: prefix `fls-`; `fl-` is taken (`lib/lowering/compile-front.chiral:272`, `:274`).*
preludes, so `E407`'s W1 and this census read a listing by one function. It ⚑ *E407 re-audit: `E407`'s row W8.*
lands in its own commit, size S, about 40 lines, before whichever of this
SPEC's step 5 and `E407`'s Step 3 lands first, and the other imports it. ⚑ *E407 re-audit: the same commit holds the emitter `fls_list` in `tools/test/judge.sh` and `fls-emitter`, size S, about 75 lines; the second lander, re-read on HEAD, takes the import branch; each judge holds `tools/test/judge.sh` to one `fls_list` definition through `fls-emitter`, imports `evidence/file-listing`, and defines no `fls-` def (`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md` §8, "Two landers").*
Outside the compiler's closure; step 0's `(module evidence/` count holds it
at 0. `E407` owes the line, and owes its own listing the two other import
extensions under `$L/crypto` (returned below).

C14 is green on the clean listing with at least one entry. Under a red C14
the judge judges nothing else, as `E407`'s W8 does ⚑ *(W1 before `E407`'s §7)*
(`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:246`),
and a row left unjudged stays outside the red set, so a listing mutant's
red set is {C14}.

### One reader of the parser's grammar

The live code allows the census to read through the parser itself, and it
does. `parse` is recognition only and takes no environment
(`lib/surface/parse.chiral:11-14`, `:164-170`); `parse-binder` is built on
`try-qbinder` (`:491-495`); `extract-2` (`:84`) and `parse-field-spec`
(`:599`) split a data parameter and a field. The precedent is live:
`tools/test/samples/e39/holds.prog:14-16` imports `surface/parse` and runs
the front end in process for phase 58 (`tools/test/run-tests.sh:414`). The
closure condition of `records/author-calls.md:545`, that a judge's closure
hold no module defining what it judges, holds: `surface/parse` imports
`module/loader` and `typing/diag` (`lib/surface/parse.chiral:43-46`) and
nothing under `crypto/`, which step 0's count keeps at 0. The judge's build
links the loader, as `holds.prog`'s does; its build time is unmeasured.

What the census reads, each from a parser value:

- a `def`, `declare` or `extern` type: `parse`'s `Surf`. `s-arr` carries
  the binders as `sbind` records, the codomain, the row and `lin`
  (`lib/surface/surface.chiral:37`, `:47`), so `->`, `=>`, `->1`, `=>1` and
  a `=>`'s row are the parser's reading. A binder is an `sbind` whose name
  is other than `"_"`. `s-refine`, `s-app`, `s-var` and `s-type` are read by
  §7's head rule; any other constructor in a type, and any `p-err`, is
  named;
- a `data` parameter: `extract-2`, then `parse` on its kind; a field:
  `parse-field-spec`, then `parse` on its type;
- a `def` with no type of its own: the type of its name's `declare` in the
  same file (`lib/crypto/prim.chiral:48-49`), and named where the file holds
  none;
- an import form: `(import "<key>")` or `(import "<key>" carry)` read off
  `read-all-str`'s forms, the shape `E331`'s pre-scan refuses others by
  (`docs/elements/specs/E331-import-scope-SPEC.md:62`). The loader accepts
  any shape today (`lib/surface/parse.chiral:1408`), so every other shape is
  named, and a disagreement with the loader reads red. When `E331`'s
  pre-scan lands, the census calls it; `enforcement/N92` owns the resolver's
  side.

The census keeps its own closed sets (top-level heads, type heads), and
each errs toward naming: a form it does not know is a visible red. C16
stays: the elaborator admits a shadowed binder, and the census refuses one
so that a spelling is one binder.

### The result rule's two escapes

**Through a function argument (§7's first hole).** In a def that names a
key, a binder whose kind is `(type n)` is **fed** when, within a domain
item, it is spelled under a head other than an arrow, or it is the final
codomain (read through nested `s-arr` codomains) of an arrow-typed domain
item one of whose binders is none of: quantity 0, a key, an indexed type,
`Unit`, an unfed binder. Fed is the least set closed under that rule,
iterated to a fixpoint over the signature's binders. A binder result passes
only unfed; a fed one is named.

| signature | reading |
|---|---|
| `(-> (0 R (type 0)) (0 i KeyIx) (=> (-> Bytes R) (Key i) R))` | `R` fed by `Bytes`: named |
| the same with `(-> S R)` and `(-> Bytes S)` | `S` fed, so `R` fed: named |
| `R` only inside `(Sink R)`, a data whose field is `(-> Bytes R)` | spelled under a head: named |
| `with-root` (step 2, `:184`) | the callback's binders are quantity 0 and `(Node i)`: passes |
| `E216`'s `ratchet` (`docs/arcs/parts/crypto-primitives-K35.md:487-491`) | `S` by `work`, binders quantity 0 and `(Node j)`; `R` by `go`, binders quantity 0, `(Ratchet k)` and unfed `S`: passes |

`Wire` is outside the clean set, since `bytes-wire` makes a `Wire` of any
bytes (step 1, `:161-163`). An opener written in continuation form is
named, and an opener is written direct.

**Through `Wire`.** The result rule passed `Wire` for any def naming a key,
so `(-> (0 i KeyIx) (=> (Key i) Wire))` returned a key's bytes as a wire
record and was no send exit, which takes an indexed output (`:274`). A
`Wire` result now passes only where the domain's one run-time item is an
indexed output and holds no key; that def is the send exit and is counted.
`E244`'s `duplex-out-wire`
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:720-721`)
and the fixture's send exit pass.

Neither escape was probed. Both rows read signatures, and a signature the
census names need not load.

### The index at any parameter (§7's second hole)

An indexed type is a `data` with exactly one parameter of kind `KeyIx`, at
any position, and its index is the argument there; a `data` with two such
parameters is named. Every indexed type in the tree's SPECs has one: `Key`
and `FCt` (step 1, step 3), `Node` and `Ratchet` (`E216`), `DuplexOut`
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:709`),
and `Otk`, `(data Otk ((s Src) (n I64) (i KeyIx)) (otk (1 kb Kb)))`
(`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:164`). The
opener's same-term test reads that one index (`:313`).

`Otk` holds key bytes, so it joins the key set beside `Key`, `Node` and
`Ratchet`, written into the judge by `E246` step 1 in the commit that
declares it, as `E216` step 4 writes `Ratchet`. Until that line lands `Otk`
reads as an indexed output, `crypto/otk` owes two exits it does not hold,
and C6 names it, so the omission is red. With `Otk` a key, a def from an
`Otk` alone to `Bytes` is a key to `Bytes` and is named. `E217`'s
`NameVerdict` has no `KeyIx` parameter and stays unindexed
(`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:119`).

### The reach through `carry`

§7 (`:515`) read "a module that names `KeyIx`, `Key` or `Node` imports
`crypto/keyix` once `E331` scopes names by import". Under `E331` a module's
exports include those of each import it marks `carry`
(`docs/elements/specs/E331-import-scope-SPEC.md:20-22`), so `app/user`
importing `app/relay`, which imports `crypto/keyix` with `carry`, names
`Key` and `key-bytes` with no import of `keyix`, and went unread. The reach
is now a closure the judge computes from every listed file's import forms:
the set starts at `crypto/keyix` and gains each module that imports a member
with `carry`; a file is read when any of its import forms names a member.

### The limits, each with its owner

| what the census does not read | why this census cannot close it | owner |
|---|---|---|
| a root outside `prog/`: a gate fixture under `tools/test/samples/` (`e219-roots/`, `e220_shamir_fixture.chiral`, the `e221_` fixtures import `crypto/` today), or any file handed to `bin/chirality run`. A module resolves only under a rootspec root, which the census lists as `$L`, and a root is appended from any path (`bin/chirality-resolve.sh:262-300`) | a root's path is an argument, so no listing of the tree bounds it | `crypto-primitives/K80` (`docs/arcs/crypto-primitives-arc.md:1468`), a census of primitive outputs outside `lib/crypto/` keyed through this index; a gate fixture is its own phase's |
| two names told apart only by binding, before `E331` | blob order scopes names (PRB-112) | `enforcement/N53` (`E331`), step 5's wait at `:300-303` |
| the linked program | the census reads text per file; a body is outside a census of signatures (`:382-383`) | the run-time tag (§5) and the first row of this table for roots |
| a swallowed form's absence from the load | no hole: the swallow's opening file reads `unread` and is named, so the census never reads fewer forms than the loader installs | the defect is PRB-235's: `crypto-primitives/K76`, `records/author-calls.md:830` |

None of the four is a hole this census closes by a wider listing: the first
is bounded by no tree path, and the other three are closed elsewhere or red.

### `refine` (§7 item 5)

Held. `parse-refine` gives `s-refine` with its base and its atoms
(`lib/surface/parse.chiral:389-395`), each atom an operator and an operand
term (`:397` onward). The base is classified by the head rule, so
`(refine KA (>= 0))` names `KA`, which is what C6 and C9 exist to refuse; an
operand is a term the predicate compares with the value and is scanned for
key spellings only. `lib/crypto/keccak-p.chiral:31` and `:60` pass. A
`refine` result is outside the result rule's set and is named.

### Rows and mutants added

| row | fixture | verdict | step |
|---|---|---|---|
| C17 | the three fed signatures of the table above; twin C17+ of `ratchet`'s form | each named; C17+ passes and prints nothing named | 6 |
| C18 | `(-> (0 i KeyIx) (=> (Key i) Wire))`, and a def from `(Key i)` and `(FCt i u)` to `Wire` | both named | 6 |
| C19 | `(data KO ((n I64) (i KeyIx)) (ko (kb Bytes)))` in a module with no exits, and a def from `(KO n i)` alone to `Bytes` | the module named for its missing exits, the def named | 5 |
| C20 | `app/relay` importing `crypto/keyix` with `carry`; `app/user` importing `app/relay` alone, stating the empty line, with a def from `(Key i)` alone to `Bytes` | `app/user` read, its def named | 5 |

| mutant | the edit | red set |
|---|---|---|
| M18 | in the scratch `lib/crypto/`, a file named `prim`, a newline, and a copy of `crypto/prim`'s listing line | {C14} |
| M19 | `crypto/prim.port` beside `crypto/prim.chiral` in the scratch lib | {C14} |
| M20 | `crypto/stub.port` in the scratch lib, holding `(extern stub-leak (-> (0 i KeyIx) (=> (Key i) Bytes)))` | {C6}: a non-carrier outside the pin, its extern named |
| M21 | the feeding test dropped | {C17} ⚑ *re-audit 2026-11-23: {C17, C22}, since C22's `peek-k` stops printing as a reader (§10)* |
| M22 | `Wire` admitted as a result beside a key | {C18} |
| M23 | the indexed type read at the first parameter only | {C19} |
| M24 | the reach cut to direct importers of `crypto/keyix` | {C20} |

M13 is restated for C13's row alone: the front end hands that row one text,
each listed file followed by the `(end-module "<key>")` the resolver writes
(`lib/typing/kernel.chiral:205-208`), and the judge splits it as `bo-split`
did. Applied to every row it would red each fixture row; for C13 alone
`crypto/forge`'s marker is consumed and `crypto/sw-a` has no extent, so
{C13} holds.

### Gate soundness

- Every mutant M11 to M24 names the row it reddens (§7's table, M11 and M13
  restated, and the table above).
- No row passes on reading nothing. C14 needs at least one entry; C6 expects
  `keyix`, `keyguar`, `keccak-p`, `prim` and `domain` printed and the pin
  whole; each fixture row's verdict names a file or a def it read, and C1,
  C15 and C17+ print what passed.
- Red sets on today's tree: M11 reaches C11 alone (`lib/crypto/` holds no
  `->1` or `=>1`, grep); M16 reaches C16 alone (`lib/crypto/` binds one name
  in one signature, `lib/crypto/shamir-refresh.chiral:184`); M17's {C6}
  rests on `lib/crypto/keccak-p.chiral:31` and `:60`. M15 also reds C6 once
  `crypto/keyak` lands with `wire-duplex-out`; the commit that lands second
  pins M15's set as {C6, C15}.

### Charter

- **Citation truth.** §7's lines into `lib/surface/parse.chiral` (`:49-80`,
  `:183-186`, `:389-395`, `:423-427`, `:580-595`),
  `lib/surface/sexp.chiral:272`, `lib/typing/kernel.chiral:207`,
  `MAP.md:54-64`, the `E407` spans, `E244`'s `:722-723`, PRB-225, PRB-235,
  PRB-236, FD-67 and FD-70 hold.
- **Code-forces honesty.** FIX: `:515`'s claim was false under `carry`. FIX:
  §7's listing read red on today's `prog/` and missed two import extensions
  and `.prog` roots.
- **Plan sizing.** The shared listing module is its own S commit. Step 5
  grows by the reach closure and C19, C20; step 6 by C17, C18. Both stay one
  commit each, outside the compiler's closure.
- **Gate soundness.** FIX: C14's "at least one" and its scope under red;
  M13 made to reach C13 alone; M18 to M24 added. §4 reads twenty-four
  mutants.
- **Residue.** Every `E#` named is minted (`E39`, `E216`, `E217`, `E244`,
  `E246`, `E331`, `E407`).

### Owed outside this SPEC

- `docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:239-246`
  and `:267-283`: W1's listing half read through
  `lib/evidence/file-listing.chiral`, and the listing of `$L/crypto` taking
  `.port` and `.manifest` beside `.chiral`, or a `crypto/<p>.port` module
  has no row owed under W4.
- `docs/elements/specs/E246-one-time-key-key-material-SPEC.md:91`: `Otk`
  joins the key set in step 1's commit (`:164-170`); `:92` still names
  `blob-owner` as the instrument.
- `docs/arcs/parts/crypto-primitives-K36.md:284`: (b) gains the feeding rule
  and `Wire` beside a key; the indexed type reads its one `KeyIx` parameter
  at any position.
- `docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:119`: quotes
  the first-parameter rule; its conclusion holds.
- `records/crypto-primitives.md`: a row for this re-audit after CP-99.

**Prior art.** `E407`'s listing audit
(`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:495-504`)
is the tree's precedent for the front end, and
`tools/test/samples/e39/holds.prog` for a gate reading through the parser.
FD-67 and FD-70 pin the single-grammar rule the census now meets by calling
the parser. No outside query ran; the parser-differential research `K76`
carries stays owed.

## 9. Revisit against K35 §10 and §11, 2026-11-23

**AMEND, `records/crypto-primitives.md` CP-109.** Status `draft`; a bounded
re-audit of this section and the ⚑ lines it adds follows. Lines 1 to 972
keep their numbers. Trigger: `docs/arcs/parts/crypto-primitives-K35.md` §11
(`:949-1115`), its lines owed for this SPEC at `:1074-1082`, read with §10
(`:783-947`) and the hash SPEC's order and step 0
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:1135-1341`). The dispatch
added two consumers' questions, handled below: the census class
`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:89` asks for, and
the modules `E415` and `E417` add. Read in the working tree at `cd236627`.

**The probes.** Run by `bin/chirality run` from the repository root, 512 MB
cap, from this run's scratch folder `e214-rev2/`.

| probe | form | result |
|---|---|---|
| 1 | `(module scratch/keyguar)`, then `KeyGuar` and a `(List KeyGuar)` def holding `nil` | `load: (module <name> (cat A|B|C) (alt upper|tal|metal))`, exit 1 |
| 2 | probe 1 with `(module scratch/keyguar (cat A) (alt upper))` | exits 7 |

### What the trigger reaches

| line | said | now |
|---|---|---|
| `:46-50` | `Key`'s field `(kb Bytes)`; `with-root` takes the root as the same type | `Bytes32` both; `KC17`'s carrier holds a `Bytes32` (`docs/arcs/parts/crypto-primitives-K35.md:1075`) |
| `:95`, `:101`, `:98`, `:107` | `Key` over `Bytes`; `key-bytes` to `Bytes`; step 1 waits on `E207` and the rest | `Bytes32`; the waits are step 1b's |
| `:143` | step 0 confirms one set of waits | per step: none for 1a, five for 1b |
| `:147-150` | one step, two files, bare module headers | 1a and 1b; both headers carry `(cat A) (alt upper)`; `keyix` imports `crypto/keccak-sponge` (`docs/arcs/parts/crypto-primitives-K35.md:1076`) |
| `:157-160` | `(kb Bytes)`; `key-bytes` returns `Bytes` | `(kb Bytes32)`; returns `Bytes32` (`docs/arcs/parts/crypto-primitives-K35.md:1077`) |
| `:174-178` | step 1 rests on `E207`, `N54`, `N53`; `E216` lands between 1 and 2 | 1a on nothing outside `prelude/prelude`; 1b on 1a, `E206` step 0 and the old list; `E216` between 1b and 2 |
| `:184`, `:187` | `with-root` over `Bytes`, KC17's opened key | over `Bytes32`, from the opener's one parse (`docs/arcs/parts/crypto-primitives-K35.md:1078`) |
| `:201-209` | the fixture imports three modules; its cipher reads `key-bytes` | it imports the sponge too, roots enter through `bytes32-of`, the cipher reads `b32-bytes` of `key-bytes` (`docs/arcs/parts/crypto-primitives-K35.md:1079`) |
| `:249` | step 4 rests on step 1 | on step 1a |
| `:272` and the result rule's exception (`:270`) | the byte reader is the one def from a key alone to `Bytes` | to `Bytes32`; row C21, mutant M25 (`docs/arcs/parts/crypto-primitives-K35.md:1080`) |
| `:375`, `:402` | KC17's condition; `E216` between steps 1 and 2 | the carrier holds a `Bytes32`; between 1b and 2 |
| `:634` | C6's `crypto/keccak-sponge` row moves at `E206` step 3 | at `E206` step 0 (`docs/arcs/parts/crypto-primitives-K35.md:1081`) |

Where this SPEC says "step 1" with no half named, it means 1a and 1b both.

### The module lines

`docs/elements/specs/E206-keccak-sponge-SPEC.md:1330-1332` owes `:147` the line
`(module crypto/keyguar (cat A) (alt upper))` so that row 7f (ii) reads green
on its first run. The line is right, and the reason is stronger than the
row. The parser takes `module` with exactly two clauses, `(cat …)` then
`(alt …)`, and refuses any other shape as `k-shape`
(`lib/surface/parse.chiral:1293-1327`, message at `:1210`), so a bare
`(module crypto/keyguar)` fails every load that reaches it (probe 1). Step 1a
as written could not commit a loading file, and 7f (ii) would never run. The
same holds for `keyix` at `:149`. Both modules bind no crossing and rest on
proof, category A by `docs/definitions/axis-typeability.md:17-18`, as every
live `lib/crypto/` module and the prelude declare
(`lib/crypto/keccak-p.chiral:14`, `lib/prelude/prelude.chiral:15`). With the
clauses, the module, its sum and its line load and run (probe 2). Fixture
module headers carry both clauses for the same reason.

### Step 1, divided

- **1a.** `lib/crypto/keyguar.chiral`, `(module crypto/keyguar (cat A) (alt
  upper))`, importing `prelude/prelude` alone: `KeyGuar` and `keyguar-guar`,
  a `(List KeyGuar)` def holding `nil`, with the head comment of `:152-155`.
  Every constructor of `KeyGuar` is exported, since every module's line
  builds one; nothing here is kept. So 1a rests on nothing outside the
  prelude. `N54` has nothing to keep here, `N53` nothing to scope, `E207`
  goes unimported, and `E243`'s peel meets no index. Gate: none of its own; `E206`'s row 7f
  (ii) reads its coordinate from `E206` step 0, and C6 prints it `empty`
  from step 5.
- **1b.** `lib/crypto/keyix.chiral`, `(module crypto/keyix (cat A) (alt
  upper))`, importing `prelude/prelude`, `crypto/domain`, `crypto/keyguar`
  and `crypto/keccak-sponge`. `KeyIx`; `(data Key ((i KeyIx)) (key (kb
  Bytes32)))`; `key-bytes (-> (0 i KeyIx) (=> (Key i) Bytes32))`; `Wire`
  and its converters; `keyix`'s line `g-brand g-path`; `kr` and `key` kept.
  The import of the sponge points in K35 §7's direction: a key module above
  the sponge, the sponge naming no key
  (`docs/arcs/parts/crypto-primitives-K35.md:969-972`). `keyix` imports
  the product module only and never the core, `N91`'s condition.

### The steps and their waits

| step | lands | rests on |
|---|---|---|
| 0 | nothing | before 1a, the compiler-blob count and the anchor grep ⚑ *re-audit: the count alone, `keyguar.chiral` absent (§10)*; before 1b, `E207`, `N53`/`E331`, `N54` and `E243`'s phase 46 confirmed, and `E206` step 0 built |
| 1a | `crypto/keyguar` | `prelude/prelude` alone |
| 1b | `crypto/keyix` over `Bytes32` | 1a; `E206` step 0 (`Bytes32`, which itself rests on 1a, `N54`, `N53`); `E207` built; `N54` for `kr` and `key`; `N53`/`E331`; `E243` |
| 2 | `with-root` over `Bytes32` | `E216` step 1 (`Node`, after 1b); `N54`; `N53`/`E331`; `LE60`/`E325` ungated; `KC17` for the carrier |
| 3 | the phase, K1 to K4 | 1b and 2; `E216` step 2's `derive-key`, and through it `E206` step 5; `N54`; `E208` |
| 4 | empty lines in `keccak-p`, `prim`, `domain` | 1a; `E207` built |
| 5 | the census, C1 to C6, C13 to C15, C19, C20, C22 | 1b and 4; the listing commit (`:742-747`); `surface/parse`; `N54` and `N53`/`E331` for the reach |
| 6 | the census readings, C7 to C9, C11, C12, C16 to C18, C21 | 5; `E216` step 1 |
| 7 | forgery, F1, F2 | `N54`, `N53`/`E331` built; step 3's fixture |

Against the checked order
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:1202-1234`): 1a sits at row
9, 1b and 2 at row 11, 3 to 7 at row 25. No step is placed before anything
it rests on. Two placements carry more than the step needs. Row 9's
right-hand column (`docs/elements/specs/E206-keccak-sponge-SPEC.md:1212`)
gives 1a the waits of `:174-175`, which are 1b's: 1a can land at any point,
row 1 included, and `E206` step 0 still waits at row 10 on `N54` and `N53`
itself, so no row moves. Row 8's `E243` is 1b's precondition and no longer
1a's. Step 4 rests on 1a and `E207` alone and may land from row 1 on;
landing it at row 25 is allowed. One consequence of the order is binding:
`E251` lands at row 17, before step 5, so C6 reads `crypto/keccak-state`
when step 5 lands, and `E251` owes its line in its step 1 (`:639`).

### `Bytes32` at every key byte

`Bytes32` lives in `crypto/keccak-sponge` with `b32` kept from `E206` step 0
(`docs/arcs/parts/crypto-primitives-K35.md:826-833`), so `keyix` reads and
builds a key's field only through what the sponge exports: `derive`'s result
in `E216`'s `derive-key`, and `with-root`'s argument. Neither parses.
`key-bytes` hands the record out unopened, and a keyed module reads its bytes
through `b32-bytes`. `Bytes32` has no `KeyIx` parameter, so the census reads
it as neither key nor indexed type
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:374`, CP-106's ⚑).

### The byte reader, C21 and M25

The result rule (`:268-271`) admits an indexed type, `Unit`, `Wire` for a
send exit, or an unfed binder, save the opener and `keyix`'s byte reader.
`Bytes32` is a `data` declared in a listed file, so its head resolves and a
`Bytes32` result is outside the admitted set: a def naming a key that returns
one is named, unless it is the byte reader. The exception at `:272` therefore
reads "exactly one def from a key alone to `Bytes32`" in `crypto/keyix`;
read as `Bytes`, it finds no reader, and the result rule names `key-bytes`,
both red on C6.

| row | fixture | verdict | step |
|---|---|---|---|
| C21 | in `e214/c21`, a def from `(Node i)` alone to `Bytes32`, and a def from `(Key i)` alone to `Bytes32` | both named; the exception holds in `crypto/keyix` alone | 6 |

| mutant | the edit | red set |
|---|---|---|
| M25 | the result rule admits `Bytes32` | {C21}. Once `E216` step 4 lands C10's twin, a def from `(Ratchet i)` alone to `Bytes32` (`docs/arcs/parts/crypto-primitives-K35.md:1094`), the commit landing second pins {C21, C10's twin} |

### Indexed handles

`E414`'s `crypto/nonce-cell` declares `NonceCell`, `NonceTok`, `CellDead`,
`FailCap` and `CapDead`, each `((i KeyIx) (m NonceMode))` over one field of a
porttype from `ports/nonce`, and the sums `NextR`, `AdmitR`, `FailR` over
those
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:197`, `:267-273`).
Under `:263-265` each is an indexed output, so the module owes two exits it
does not have, and `nonce-take-chacha` and `nonce-take-duplex`, a token alone
to 8 B of `Bytes` (`:279-280` there), are named. Read the other way, the rule
holds a hole: a token is an indexed output at index `i`, so a def from `(Key
i)` and `(NonceTok i m)` to `Bytes` passes the opener's same-term test
(`:313`) and can return the key's bytes.

The census exists to stop a key's bytes leaving through a result. A handle
carries none, so the rules that guard a key's bytes do not apply to it, and
the rule that lets an unindexed result out beside an output must not accept
it. The class:

- **Which types.** An **indexed handle** is an indexed type outside the key
  set whose every field, in every arm, is a porttype declared in a listed
  file or a handle. The set is the least one closed under that rule, so
  `NextR`, `AdmitR` and `FailR` join once their fields' records have, and a
  type that refers to itself through a field joins only through a ⚑ *re-audit: never joins; the least set grows from the empty one and a self-referring field is never in it first, so the type is an indexed output (§10)*
  non-recursive arm. Fields are read by `parse-field-spec` and `parse`, as
  every field is (§8, one reader). A field of any other type, `Bytes`,
  `Bytes32`, `I64`, a key, an indexed output or a binder among them, leaves ⚑ *re-audit: a field spelling a key makes the type a key, read before this rule (§10, key holders)*
  the type an indexed output, which owes exits and is named where it has
  none. The rule errs toward naming.
- **Exits.** An extent whose indexed types are all handles owes no exit.
- **What names a key.** A domain whose indexed types are all handles names
  no key, so the result rule does not read its def: `nonce-take-chacha` ⚑ *re-audit: it reads the def, and what it would name prints as a reader (§10)*
  passes. Its bytes are public by the field rule, and E414's own census C2 ⚑ *re-audit: the field rule holds a handle's value free of bytes; bytes a crossing reads off its port are a body effect, and a porttype such as `Pool` takes and returns `Bytes` (`lib/ports/pool.port:27`, `:30`, `PoolReadR` at `:19`). The takes are printed as readers and pinned (§10, readers)*
  reads the module's exports
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:404-406`).
  The census leaves the takes uncounted. `E414`'s §2 asked for a count ⚑ *re-audit: counted, as `E414` asked; the count pins every unindexed result out of a handle, which is the door the class opens (§10)*
  (`:89` there), and a count of readers over a record that holds no key
  bytes would state nothing about key bytes.
- **Openers.** A handle is no indexed output, so it never satisfies the
  opener's same-term test. A def from `(Key i)` and a handle to an
  unindexed result is named.
- **Results.** A handle is an indexed type, so a def naming a key may return
  one, as `nonce-admit-*` and `E246`'s indexed verdict do, and a callback ⚑ *re-audit: `E246`'s verdict alone (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:544-551`); `nonce-admit-*` take a `FailCap` and no key (`:290-291` there), so they name no key and return an indexed type, no reader (§10)*
  binder of handle type is clean under the feeding rule (§8).
- **Print.** The judge prints each extent's handles by name, beside its
  line and exits, so C6 pins the handle set per module. ⚑ *re-audit: and its readers by name (§10)*

| row | fixture | verdict | step |
|---|---|---|---|
| C22 | `e214/c22/ports/h.port` declaring `(porttype RawH)`; `e214/c22/hmod` importing `crypto/keyix`, `crypto/keyguar` and it, stating its line, with (a) `(data HTok ((i KeyIx)) (htok (1 h RawH)))`, `(data HR ((i KeyIx)) (hr-live (1 t (HTok i))) (hr-dead))` and `htake (-> (0 i KeyIx) (=> (1 t (HTok i)) Bytes))`; (b) `hleak (-> (0 i KeyIx) (=> (Key i) (1 t (HTok i)) Bytes))`; (c) `(data HB ((i KeyIx)) (hb (1 h RawH) (b Bytes)))` and `hbr (-> (0 i KeyIx) (=> (HB i) Bytes))` | (a) prints handles `HTok HR`, no exit owed, `htake` not named; (b) named; (c) `HB` an indexed output, the module named for its missing exits, `hbr` named ⚑ *re-audit: (a) "no exit owed" and (c) "named for its missing exits" cannot both hold of one module; the fixtures sit in modules of their own, (a) also prints `htake` as a reader, (c) gains `HO`, and (d) to (f) join (§10, C22)* | 5 |

| mutant | the edit | red set |
|---|---|---|
| M26 | the handle class dropped, every indexed type outside the key set an output | {C22}: (a)'s module named for its exits and `htake` named. Once `crypto/nonce-cell` lands, the commit landing second pins {C6, C22} |
| M27 | a handle accepted as the opener's indexed output | {C22}: (b) passes |
| M28 | the field rule reads each arm's first field only | {C22}: (c)'s `HB` reads as a handle and `hbr` passes. Every indexed output in the tree's SPECs holds `Bytes` first (`FCt` at `:203`, `DuplexOut` at `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:709-710`, `DomCommit` at `docs/elements/specs/E417-collision-commitment-shake256-g-commit-SPEC.md:308`, C19's `KO`), so no other row moves ⚑ *re-audit: `DomCommit` is at `:346` there; `DomMatched` (`:369` there) holds a `DomCommit` first and `OtkR` an `Otk` first (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:268`), neither a porttype nor a handle, so the conclusion holds; under M28 (c)'s `HO` also moves (§10)* |

### C6, the rows this revisit adds

Each enters C6's expected print in whichever commit lands second, the
census's or the module's.

| module | prints | added by |
|---|---|---|
| `crypto/keyguar` | `empty` | step 1a; the existing C6 list (`:290`) |
| `crypto/keccak-sponge` | `empty` | `E206` step 0 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:349`), replacing `:634`'s step 3 |
| `crypto/nonce-cell` | `g-brand`; handles `NonceCell NonceTok CellDead FailCap CapDead NextR AdmitR FailR`; no exit ⚑ *re-audit: readers `nonce-take-chacha nonce-take-duplex` (§10)* | `E414` step 2 (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:262`, `:295`) |
| `crypto/commit` | `empty`; exits `dom-commit-wire` and `dom-commit-parse` | `E417` steps 1 and 5 (`docs/elements/specs/E417-collision-commitment-shake256-g-commit-SPEC.md:165-174`, `:319-320`), under the finding below ⚑ *re-audit: read in the working tree, the line at `:180-189` there and the exits at `:348-353`; `dom-commit-parse` takes `Wire` alone (§10)* |
| `crypto/record` | its line, from its SPEC | `E415`, minted and unspecced; the design names `lib/crypto/record.chiral` (`docs/arcs/parts/crypto-primitives-K63.md:352`) and a line is owed by the census's reach over every `crypto/` file (`:262`) |

### Found outside this trigger's reach and left as written

- **`E417`'s receive exit.** `dom-commit-parse` is `(-> (0 i KeyIx)
  (DuplexOut i x-name) Wire (Maybe (DomCommit i)))`
  (`docs/elements/specs/E417-collision-commitment-shake256-g-commit-SPEC.md:310-311`).
  §7 defines a receive exit as a def whose domain holds `Wire`, no key and
  no indexed type (`:618`), and `(DuplexOut i x-name)` is an indexed type, so
  the census counts no receive exit in `crypto/commit` and names it. `E417`'s
  step 0 stops on exactly this reading
  (`docs/elements/specs/E417-collision-commitment-shake256-g-commit-SPEC.md:186-189`).
  Owed: a revisit of this SPEC with `E417` as trigger, on whether an indexed
  output beside `Wire` that fixes the result's index may stand in a receive ⚑ *re-audit: decided; the census rule stands and `E417`'s signature was wrong. Its own §2 refused the argument (`docs/elements/specs/E417-collision-commitment-shake256-g-commit-SPEC.md:92`, `:102-108`), and its step 5 in today's working tree reads `(-> (0 i KeyIx) Wire (Maybe (DomCommit i)))` (`:348-351` there). No revisit is owed here (§10)*
  exit.
- **`K63`'s sealing call in `keyix`.** The audit-record design puts `KC81`'s
  sealing call in `keyix`, reading `rb` and returning a sealed carrier beside
  the successor (`docs/arcs/parts/crypto-primitives-K63.md:566`). A def in
  `keyix` from a key to an unindexed carrier is named by the result rule, and
  C6 prints `key-bytes` alone for `keyix`. `K63` calls it a byte exit the
  census does not count, owed to `key-custody/KC17` and `KC81` (`:564`
  there). It reaches this census when `KC81`'s design gives the def's type.

### Rows and mutants

Rows C21 (step 6) and C22 (step 5). Mutants M25 (step 6), M26 to M28 (step
5): twenty-eight in all, M1 to M28, each with its red set above. ⚑ *Re-audit: M29 to M32 at step 5, thirty-two in all (§10).*

### Prior art

The width in the type is K35 §10's, pinned there: Cryptol's `[n]`
(HXCRYPTOL:31, :336-337) and Jasmin's sized arrays (JASMINCCS:1336-1339). A
handle that carries an index and no secret is the `runST` seal's `STRef s`,
a reference branded by the region it was made in and holding no claim on
what it names, under FD-62 (`records/findings.md:1964`). No query ran; the
module grammar and the build order are this tree's own.

### Owed outside this SPEC

- `docs/elements/specs/E206-keccak-sponge-SPEC.md:1077` and `:1276`, and the
  CP-106 ⚑ on `:374`: a bare `(module crypto/keyguar)` is refused at load
  (probe 1), so the coordinate is owed for 1a's commit to load; 7f (ii)
  follows.
- `docs/elements/specs/E206-keccak-sponge-SPEC.md:1211-1212`: row 9's waits
  are 1b's; 1a rests on `prelude/prelude` alone; row 8's `E243` is 1b's. No
  row moves. ⚑ *Re-audit: the lines are `:1212` (row 9) and `:1214` (row 11), whose 1b gains `E207`, `N53`, `N54` and `E243` through its step 0; text in §10.*
- `docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:175-178`:
  `E217` step 1 rests on `E214` step 1a, which rests on the prelude alone;
  `N54` and `N53` drop out of that wait.
- `docs/elements/specs/E417-collision-commitment-shake256-g-commit-SPEC.md:84`
  and `:130`: the split it asks for is made; `crypto/keyguar` lands free of
  `N54` and `N53`. ⚑ *Re-audit: in today's working tree the ask is at `:613-615` there, beside `:84`.*
- `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:89` and
  `:570-571`: the class is indexed handles (§9); `crypto/nonce-cell`'s C6
  row prints its line, its eight handles and no exit; the takes are not
  counted. ⚑ *Re-audit: the takes are counted, printed as readers, as `E414` asked (§10).*
- `docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:18`:
  `keccak-state-guar`, `nil`, in step 1, resting on `E214` step 1a.
- `docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:161-162`:
  step 1 rests on `E214` step 1b (K35's list at
  `docs/arcs/parts/crypto-primitives-K35.md:1087` already names the line).
- `docs/arcs/parts/crypto-primitives-K36.md:284`: the indexed type's reading
  gains the handle class.
- `records/crypto-primitives.md`: CP-109.

## 10. Bounded SPEC re-audit of §9, 2026-11-23

**AUDITED**, no FLAG. Eleven FIXes, each marked ⚑ on the line it corrects.
Bound: §9 (`:974-1239`), the ⚑ lines it put on `:48` to `:639`, and what
earlier §9 contradicts. Read at `3c99e2b7`; `E417` read in the working tree,
where its own audit is editing it today. Probes 1 and 2 re-ran from this
run's scratch folder `e214-reaudit2/` and reproduced: exit 1 with the
`k-shape` message (`lib/surface/parse.chiral:1210`), and exit 7. No other
probe ran. Every row below reads signatures, and a signature the census
names need not load (`:99`).

### The handle class under attack

| attack | the rule's reading | row, mutant |
|---|---|---|
| a porttype field beside a `Bytes` field | an indexed output, owing exits | C22 (c) `HB`, M28 |
| a porttype field in one arm, `Bytes` in a second constructor | an indexed output: every field of every arm is read | C22 (d) `HS`, M29 |
| a sum with a handle arm and a byte arm | the same reading | C22 (d), M29 |
| a handle field beside an indexed output's field | an indexed output | C22 (c) `HO`, M32 |
| a handle in a handle in a record holding a key | the two inner types are handles; the record is a key holder | C22 (e), M30 |
| a porttype whose crossings take and return `Bytes`: `pool-write` and `pool-read` (`lib/ports/pool.port:27`, `:30`) | a handle by the field rule; the door it opens is closed on the read side | C22 (f), M31 |

**Key holders.** §9 listed a key among the field types that leave a type an
indexed output (`:1134`). An indexed output owes a send exit, and a send
exit's domain holds no key (`:268` ⚑), but a domain item `(HK i)` spells no
key, so a record holding `(Key i)` left through its own send exit as a
`Wire`. The same reading names `crypto/otk` for two exits it does not hold
once `E246` step 6 declares `OtkR`, whose `otk-ok` arm holds an `Otk`
(`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:268`), and again
at step 4's `OtkC0R` (`:232` there). The rule: the key set is the least set
holding `Key`, `Node`, `Ratchet`, `Otk` and every indexed type one of whose
fields, in any arm, spells a member anywhere in its type, read as "names a
key" reads a domain item (`:266-267`). It is read before the handle class. A
holder owes no exit, a def from it alone to `Bytes` is named, and its send
exit is named by `:268`'s ⚑. A porttype applied to a key, `(Box (Key i))`,
makes a holder. C19's `KO` holds `Bytes` and stays an output.

**Readers.** The field rule keeps bytes out of a handle's value. A handle's
port is reached through crossings, which are body effects, the limit §8
states for the linked program (`:873`). `Pool` shows the door. `stash`, from
`(Key i)` and `(HP i)` to `(HP i)`, can write the key's bytes into the pool
and passes, its result an indexed type. `peek`, from `(HP i)` to `Bytes`,
names no key under §9 and went unread; before §9 it was named, since `HP`
read as an indexed output (`:263-265`). A rule over a porttype's crossings
would refuse `nonce.port`'s `RawCap`, which takes `I64`s at `fail-cap-new`
and beside the cap at `fail-cap-admit`
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:205-206`), so
the census reads the read side. In a def whose domain's indexed types are
all handles, the result rule runs with the feeding rule (§8), and each def
it would name is a **reader**, printed by name beside the module's exits.
C6 pins the readers per module, so an unindexed result out of a handle lands
only in a commit that edits C6's expected print. That is the count `E414`
asked for (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:89`).
A def from handles to an indexed type is outside the print, as a keyed
module's body that builds an output from a key's bytes is outside the census
(`:315-317`).

The class as it now reads: an indexed handle is an indexed type outside the
key set, every field of every arm a porttype declared in a listed file or a
handle, the least such set; it owes no exit, a domain of handles alone names
no key, and every def the result rule would name in such a domain is printed
as a reader and pinned by C6.

### The closed hole and the tree's seals

C22 (b)'s `hleak`, from `(Key i)` and `(HTok i)` to `Bytes`, is named: its
result is outside the admitted set, and the opener's exception needs an
indexed output, which a handle is not (`:313` ⚑). M27 reddens it. Every entry
the tree's SPECs give a key and a token returns an indexed type and passes
the result rule outright:

| entry | signature | reading |
|---|---|---|
| `E244`'s `seal` | `(Key i)`, `(NonceTok i nm-duplex)` and the message to `(DuplexOut i (x-seal t))` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:197`, `:709-713`; `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:561`) | indexed result; out through `duplex-out-wire`, the counted send exit |
| `E244`'s `start` | `(Key i)`, the token and the label to a session | indexed result |
| `E246`'s `otk-chacha0` | `(Key j)` and `(NonceTok j nm-chacha)` to `OtkC0R` holding `(Otk s-chacha0 32 j)` (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:536-541`) | indexed result, a key holder |
| `E246`'s `otk-chacha0-open` | `(Key j)`, `(FailCap j nm-chacha)` and bytes to the verdict whose every arm holds a `FailCap` or a `CapDead` (`:544-551` there) | a handle result, admitted |
| `E414`'s opens | `(Node i)`, an `Epoch` and a callback over `(Key j)` and `(NonceCell j m)` to `R` (`:284-286` there) | `R` unfed: the callback's binders are quantity 0, a key and a handle |

None is named.

### The split and the order

Step 1a's file imports `prelude/prelude` alone and holds a nullary sum and
a `(List KeyGuar)` def holding `nil`, both from the prelude; probe 2 loads
that form with both clauses. It keeps nothing, so `N54` has nothing to keep,
and it names nothing of `keyix`, so `N53`, `E207` and `E243` bear on nothing
in it. Against `docs/elements/specs/E206-keccak-sponge-SPEC.md:1204-1228`
every step sits after what it rests on; 1a may land at row 1. `E206` step 0
rests on `E214` 1a, `N53`, `N54` and `E208` (`:1040` there), so it still waits
at row 10 on rows 6 and 7. Step 0's "anchor grep" named no check, and is cut
to the compiler-blob count (FIX at `:143`, `:1055`). The hash SPEC owes two
lines, neither moving a row:

- `docs/elements/specs/E206-keccak-sponge-SPEC.md:1212`, row 9, right-hand
  column: "`prelude/prelude` alone, and its step 0's compiler-blob count
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1055-1056`)".
- `docs/elements/specs/E206-keccak-sponge-SPEC.md:1214`, row 11: `E214` 1b on
  row 10 and on `E207`, `N53`, `N54` and `E243` (rows 1, 6, 7, 8) through its
  step 0 (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1055`,
  `:1057`). Row 8's citation at `:1211` there reads `:1055` for 1b's step 0.

### `E417`'s receive exit

The census rule stands, and `E417`'s signature was the side in error. A
receive exit is where untrusted wire becomes an indexed output at an index
the receiving code names, and the receiving module's tag refuses wrong bytes
at run time (`:161-163`). An indexed argument constrains nothing there:
`wire-duplex-out` hands any caller a `(DuplexOut i x-name)` at any `i`
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:722-723`),
which `E417`'s own §2 measured
(`docs/elements/specs/E417-collision-commitment-shake256-g-commit-SPEC.md:92`).
Admitted, an indexed argument would let a receive exit read an output's bytes
beside the wire, an exit and a reader in one def. `E417`'s working tree
already agrees: its step 5 takes `Wire` alone (`:348-351` there) and its §2
refusal says why (`:102-108` there). This SPEC gains no case, and `E417`'s
next touch owes nothing on this point.

### Guarantee lines

| module | line | where | state |
|---|---|---|---|
| `crypto/keccak-state` | `keccak-state-guar`, `nil` | `E251` step 1 | owed. `E251` sits at row 17, before step 5 at row 25, so without it C6 names the module on step 5's first run |
| `crypto/commit` | `commit-guar`, `nil` | `docs/elements/specs/E417-collision-commitment-shake256-g-commit-SPEC.md:180-189` | held, at step 1 or 2 |
| `crypto/nonce-cell` | `nonce-cell-guar`, `g-brand` | `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:295` | held |
| `crypto/record` | from its SPEC | `E415`, unspecced; the file at `docs/arcs/parts/crypto-primitives-K63.md:352` | owed by `E415`'s SPEC |
| `crypto/keccak-sponge` | `empty` | `docs/elements/specs/E206-keccak-sponge-SPEC.md:349` | held, at step 0 |

### C22 as it now reads

Fixtures under `tools/test/samples/e214/c22/`. Each module `m<x>` declares
`(cat A) (alt upper)`, imports `crypto/keyix`, `crypto/keyguar` and
`ports/h`, and states its line. Step 5.

| fixture | holds | verdict |
|---|---|---|
| `ports/h.port` | `(porttype RawH)`, `(porttype RawP)`, `(extern rawp-put (=> (1 p RawP) Bytes RawP))`, `(extern rawp-get (=> (1 p RawP) Bytes))` | unread, being outside `crypto/` and importing no `keyix`; its porttypes are declared in a listed file |
| (a) `ma` | `HTok`, `HR` and `htake` as at `:1157` | handles `HTok HR`; no exit owed; reader `htake`; nothing named |
| (b) `mb`, importing `ma` | `hleak` as at `:1157` | `hleak` named |
| (c) `mc`, importing `ma` | `HB` and `hbr` as at `:1157`; `(data HO ((i KeyIx)) (ho (1 t (HTok i)) (o (HB i))))`, `hor (-> (0 i KeyIx) (=> (HO i) Bytes))` | `HB` and `HO` indexed outputs; `mc` named for its missing exits; `hbr` and `hor` named |
| (d) `md` | `(data HS ((i KeyIx)) (hs-h (1 h RawH)) (hs-b (b Bytes)))`, `hsr (-> (0 i KeyIx) (=> (HS i) Bytes))` | `HS` an indexed output; `md` named for its missing exits; `hsr` named |
| (e) `me`, importing `ma` | `(data HN ((i KeyIx)) (hn (1 t (HTok i))))`, `(data HK ((i KeyIx)) (hk (1 n (HN i)) (k (Key i))))`, `hkr (-> (0 i KeyIx) (=> (HK i) Bytes))` | handle `HN`; `HK` a key holder, no exit owed; `hkr` named |
| (f) `mf` | `(data HP ((i KeyIx)) (hp (1 p RawP)))`, `stash (-> (0 i KeyIx) (=> (Key i) (1 h (HP i)) (HP i)))`, `peek (-> (0 i KeyIx) (=> (1 h (HP i)) Bytes))`, `peek-k (-> (0 R (type 0)) (0 i KeyIx) (=> (1 h (HP i)) (-> Bytes R) R))` | handle `HP`; `stash` passes; readers `peek peek-k`; nothing named |

| mutant | the edit | red set |
|---|---|---|
| M26 | as at `:1161` | {C22}: `ma` and `mf` named for their exits, `htake` and `peek` named |
| M27 | as at `:1162` | {C22}: `hleak` passes |
| M28 | as at `:1163` | {C22}: `HB` and `HO` read as handles, `hbr` and `hor` print as readers |
| M29 | the field rule reads each type's first arm only | {C22}: `HS` reads as a handle, `md` owes no exit, `hsr` prints as a reader |
| M30 | the holder rule dropped, a key field leaving an indexed output | {C22}: `me` named for its missing exits. Once `E246` step 6 lands `OtkR`, the commit landing second pins {C6, C22} |
| M31 | no reader printed: the result rule left unread in a domain of handles alone | {C22}: `ma` and `mf` print no reader. Once `crypto/nonce-cell` lands, the commit landing second pins {C6, C22} |
| M32 | the field rule admits any indexed type outside the key set in place of a handle | {C22}: `HO` reads as a handle, `hor` prints as a reader |

### Gate soundness

- Each mutant M25 to M32 names its row, and no two share a red verdict:
  M28 moves `HB` and `HO`, M29 `HS`, M32 `HO` alone, M30 `me`'s exits alone,
  M31 the reader prints alone. `HR`'s nullary arm and its first arm being a
  handle keep M29 off (a), and the holder rule read first keeps M28 and M32
  off (e).
- M21's red set grows to {C17, C22}, since `peek-k`'s `R` is fed by `Bytes`
  and stops printing as a reader (FIX at `:903`). No other earlier mutant
  reaches C22: its types take `KeyIx` first (M23), hold no `Node` (M7),
  return no `Wire` (M22) and no `Bytes32` (M25), and a handle is no indexed
  output, so M8 leaves `hleak` named.
- No row rests on a load. Every verdict is a reading of text, a mutant edits
  the judge or a scratch fixture, and a fixture module that would fail to
  load still prints its verdict, as C9's does (`:327-328`).
- No row passes on reading nothing: C22's passing modules `ma` and `mf`
  print their handles and readers, and C21 prints both named defs.
- C21 and M25 hold as §9 wrote them. Under M25 nothing in today's or the
  SPECs' tree returns `Bytes32` from a key outside `keyix`, so C6 does not
  move until `E216`'s C10 twin lands, as §9 states.

### Charter

- **Citation truth.** FIX: `:1150` gave `nonce-admit-*` as key-naming defs;
  they take a `FailCap` alone. FIX: `E417`'s lines moved under its audit
  (`:1163`, `:1175`, `:1189`, `:1227`). FIX: the hash SPEC's owed line
  missed row 11 (`:1221`). §9's lines into `lib/surface/parse.chiral`,
  `lib/crypto/keccak-p.chiral:14`, `lib/prelude/prelude.chiral:15`,
  `docs/definitions/axis-typeability.md:17-18`, K35 §10 and §11, the `E206`
  order and the `E414` spans hold.
- **Code-forces honesty.** Probes 1 and 2 reproduce. FIX: "public by the
  field rule" (`:1140`) is false for a porttype whose crossings move bytes,
  measured at `lib/ports/pool.port:27`, `:30`. FIX: a self-referring type
  never joins a least set (`:1131`).
- **Plan sizing.** Step 1a is one file of about 6 lines; 1b holds `keyix`.
  Step 5 grows by the holder rule, the reader print and four fixture modules,
  and stays one commit outside the compiler's closure.
- **Gate soundness.** FIX: C22's one module held two contradictory verdicts
  (`:1157`). FIX: the holder rule, the reader print, M29 to M32, and M21's
  set; §4 reads thirty-two mutants.
- **Residue.** Every `E#` named is minted: `E206`, `E207`, `E216`, `E217`,
  `E243`, `E244`, `E246`, `E251`, `E331`, `E407`, `E414`, `E415`, `E417`.

### Found outside this bound and left as written

- `E246`'s `otk-mac` returns an unindexed `TagR` from an `Otk`
  (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:235`), and
  `Otk` is a key since §8, so the result rule names it. Owed to `E246`: an
  indexed tag, or a revisit of this SPEC with `E246` as trigger.
- `E417` hands this SPEC the reading of `dom-commit-eq`, a `Bool` from two
  indexed outputs and no key, and expects C6 to print it among "named sites"
  (`docs/elements/specs/E417-collision-commitment-shake256-g-commit-SPEC.md:92`,
  `:609-612`). By `:268-271` and `:311-314` such a def names a key and its
  `Bool` meets no key's index, so it is named; §7's C6 row for `crypto/keyak`
  (`:631`) prints no named def beside `E244`'s `duplex-out-eq`, and C6 names
  no extent (`:293`). Owed: a revisit of this SPEC with `E417` as trigger, on
  an equality over indexed outputs.

### Prior art

`E414`'s design asked for the readers' count before this run did. A handle
holding an index and no secret stays `runST`'s `STRef s` under FD-62
(`records/findings.md:1964`). The any-field reading for holders and the
all-fields reading for handles are this census's own; no outside query ran.

### Owed outside this SPEC

- `docs/elements/specs/E206-keccak-sponge-SPEC.md:1212` and `:1214`: the two
  lines of the order section above.
- `docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:18` and `:62`:
  `keccak-state-guar` holding `nil`, `(import "crypto/keyguar")`, and step 1
  resting on `E214` step 1a.
- `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:89` and
  `:570-571`: the takes are counted as readers, and `crypto/nonce-cell`'s C6
  row prints them.
- `docs/elements/specs/E246-one-time-key-key-material-SPEC.md:235`: `otk-mac`'s
  result, above. `OtkR` (`:268` there) and `OtkC0R` (`:232` there) are key
  holders and owe no exits.
- `docs/arcs/parts/crypto-primitives-K36.md:284`: the key set's holders and
  the readers beside the handle class.
- `records/crypto-primitives.md`: a row for this re-audit after CP-109.
