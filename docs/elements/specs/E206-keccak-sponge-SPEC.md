---
element: E206
slug: keccak-sponge
title: "**The sponge over Keccak-p[1600, 24]: SHAKE256 alone, every use a label inside the message**"
design: arcs/parts/crypto-primitives-K4.md
status: audited
updated: 2026-11-23
---

# E206 SPEC: **The sponge over Keccak-p[1600, 24]: SHAKE256 alone, every use a label inside the message**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K4.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**This SPEC is blocked.** §2 measured two properties of Shape L and of the
`start` entry that the live code does not hold: a record with a quantity-1
field falls outside the kernel's linear types, so one state squeezes twice and
compiles; and every def and every data constructor a module holds is
exported, so a caller builds a state of its choosing. Both are new information
against the design, and both are a `revisit` of
`docs/arcs/parts/crypto-primitives-K4.md` with this run as the trigger. The plan
in §3 is drafted against the design as audited, and each step names the
property it rests on, so the revisit can hold or amend it step by step. ⚑ **2026-11-22, revisit CP-87 against CP-80 and the design's re-audit (`docs/arcs/parts/crypto-primitives-K4.md` §7).** This read `status: blocked`. Refusal 1 is discharged by `E242`. Refusal 2 is now the design's stated wait on `enforcement/N53` (`E331`), `enforcement/N54` and `enforcement/N91`, under `records/author-calls.md:675`. Every step is written and every wait named (§6), so the SPEC reads `draft` until a SPEC audit.

## 1. Deliverable

- **After this runs:** `lib/crypto/keccak-sponge.chiral` holds SHAKE256 over
  Keccak-p[1600, 24] as the one unkeyed instance, Keccak[512] with the suffix
  `1111` and a rate of 136 B, its capacity, suffix and round count constants of
  the module; an absorbing and a squeezing state that each hold `E205`'s state
  once; the entries `start`, `absorb`, `finish`, `squeeze`, `end`, `digest` and
  `derive`; and `tools/test/keccak-sponge.sh` runs the design's seven checks
  with every mutant they name. ⚑ *2026-11-22, CP-87: two modules. `crypto/keccak-sponge-core` holds the state records, the root and the unlabelled sponge, its importers named as the sponge module and the gate's fixture roots (design question 17); `crypto/keccak-sponge` holds the entries over it in records of its own. Each states a guarantee line for `E214`'s census (§6).* ⚑ *2026-11-22, CP-91: the entry `start` is `initialize` and `finish` is `pad-tail`; the name `end` waits on `records/author-calls.md:831`; the sponge module imports no `crypto/keyix` (§8).* ⚑ *2026-11-23, CP-106: the product module also holds `Bytes32` with its kept constructor `b32`, `B32Of`, the parse `bytes32-of` and the reader `b32-bytes`, landed at step 0 ahead of the core; `derive` takes a `Bytes32` parent and returns a `Bytes32` (§10).*
- **Chosen shape:** Shape A with Shape L, the design's call at
  `docs/arcs/parts/crypto-primitives-K4.md:218`, with the surface at `:243-251`
  and the gate at `:288-299`. Key derivation at capacity 512 is the design's
  reading at `:304`, standing for the author's veto.
- **Calls carried open, settled here by neither:** key derivation at capacity
  512 stands for the author's veto (`docs/arcs/parts/crypto-primitives-K4.md:304`,
  "512 for key derivation is this design's reading"). Whether having no capacity
  spelling meets requirement 2 is the revisit owed at
  `records/crypto-primitives.md:146`; a "no" there reopens the design's
  requirement 2 paragraph at `:272-277` and gate check 7 at `:299`
  (`:318`). Step 4 below writes check 7's capacity, suffix and round count rows
  against the design as it stands. ⚑ *2026-11-22, CP-87: the `:146` revisit is answered by CP-20 and CP-21 (design question 16 RESOLVED, `docs/arcs/parts/crypto-primitives-K4.md:318`); check 7's capacity, rate, suffix and round-count rows stand. Capacity 512 for key derivation stays open to the author's veto.*
- **Non-goals:** a MAC or any tagged output (`records/author-calls.md:639` moves
  it to `crypto-primitives/K19`); any width other than 1600 and any small member
  (`:78`, `:661`); SHA3-256, SHA3-512 or SHAKE128 (design question 1 at `:303`);
  the commitment's type and record (`K50`); the label's encoding (`K23`); each
  label's output length (`K27`); the derived key's key-and-context index (`K36`);
  the derivation tree (`K35`); password hashing (`K34`); constant time on the
  absorbed key (`K54`); vectors as declared data (`K24`); zero allocation per
  call (`K20`); the state updated in place (`K52`); the secrecy label and grade
  carrier (`docs/arcs/crypto-primitives-arc.md:1186-1189`). Residue in §5.

## 2. What the code forces

Measured 2026-10-03 at `d0b36b4`. Every probe is a scratch file under the
session scratchpad compiled with `bin/chirality compile <file> -o <elf>` and
run; the files are removed. A probe's `St` is a two-field `I64` record standing
for `E205`'s 25-lane state, `Sq` a record holding it in a field, `Out` the
squeeze's result of a value and the next state.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the state's linearity | "any quantity-1 field makes its record linear, `lib/surface/data.chiral:327-328`", rung ENFORCED (`docs/arcs/parts/crypto-primitives-K4.md:91`); Shape L forbids one state squeezed twice (`:190`) | the kernel reads a data type as linear when its name is in the `ldatas` registry (`lib/typing/kernel.chiral:325-330`). The one load path that adds a name to it is `porttype` (`lib/surface/parse.chiral:707`); `linear-ty` at `lib/surface/data.chiral:362` is the walk the comment at `:327-331` describes, and no load path calls it. Probe P1: `(data Sq () (sq (1 s St)))`, a caller declared `(=> Sq I64)` squeezes its `q` twice, compiles, runs, and returns 8, the two squeezes reading the same value 4 | **refuses**: a quantity-1 field does not make its record linear, and repeated output from one state compiles ⚑ *2026-11-22, CP-87: agrees on `E242` (`checker-core/CK31`, built). Re-run at `b620cf4e`: P1's caller `(=> Sq I64)` is refused at load, "function parameter of a linear type at quantity omega"; the caller `(=> (1 q Sq) I64)` squeezing twice, "linear binder usage mismatch"; one squeeze exits 4 (CP-80's R1a to R1c).* |
| check 7's mutant | the state's field made quantity ω, "under which the double-squeeze row compiles" (`:299`) | P2: with the caller's binder written `(1 q Sq)`, the double squeeze is refused, "linear binder usage mismatch" (`lib/typing/diag.chiral:366`), with the field at quantity 1 and equally at ω. P1 compiles with the field at quantity 1. The row's outcome follows the caller's binder annotation, and the field's quantity moves it in neither direction | **refuses**: the mutant is unconvictable, so the row as designed passes by looking at nothing ⚑ *2026-11-22, CP-87: agrees on `E242`. With every quantity-1 field of the state records and the squeeze result made ω, P1's program compiles and exits 8, both reads 4 (R1d, re-run at `b620cf4e`). The mutant's form under the two-module split is §6's.* |
| `start`, "no caller starts from a state of its choosing or skips the label" (`:245`) | the state reachable only through `start` | a module exports every def and every data declaration it holds, by kind (`lib/module/loader.chiral:198-206`), with no form that hides one. The state records' constructors are importable, so a caller builds an absorbing state from any lanes and skips the label; a `case` on a squeezing state reads its lanes, the absorbed key's state among them. The translation records the carrier as unbuilt: "an opaque pure state type is unbuilt" (`docs/translations/keccak-sponge.md:261`) | **refuses**: the guarantee at `:245` has no carrier in the live tree ⚑ *2026-11-22, CP-87: still unheld, and now a named wait. The design takes `records/author-calls.md:675` option L and question 17: the row holds once `enforcement/N54` keeps the constructors, `enforcement/N53` (`E331`) bounds a name to its importers, and `enforcement/N91` refuses an unnamed importer of the root's module (`docs/arcs/parts/crypto-primitives-K4.md:245`, `:436`). CP-80's R2a (exit 39) and R2b (exit 5) re-ran from their built binaries; they were not rebuilt.* |
| a linear field binder | entries thread the state (`:184`) | P3: a field bound at quantity 1 may be cased inline, put in a quantity-1 constructor field, or passed as a direct argument to a quantity-1 parameter; inside the argument of a quantity-ω function, `+` included, or under an unannotated `let`, its use scales to ω and is refused, "field binder usage mismatch" (`lib/typing/diag.chiral:368`, raised at `lib/typing/kernel.chiral:1197`). An unconsumed one is refused the same way | constrains: every entry declares its state parameter `(1 q …)`, and every call yielding a state is a `case` scrutinee |
| `E205`'s permutation call | the module passes `n24` (`:274`) | `E205`'s count is `(w k Nr)` over `(data Nr () (n12) (n24))` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:198-200`), its state `St` with no index (`:167`). No line of `:191-205` states the state parameter's quantity. P3: the field binder handed to a quantity-ω parameter is refused; rebuilding the record from its unrestricted fields, `(case s ((st a b) (fw (st a b))))`, compiles and runs | constrains: unless `E205` step 4 declares its state parameter at quantity 1, each permutation call unpacks and rebuilds the 25 lanes; cost unmeasured | ⚑ *2026-10-15, CP-68: the condition is met; E205 step 4 declares `keccak-p`'s state at quantity 1 (E205 SPEC `:200`), so no permutation call rebuilds the 25 lanes.*
| the derived key from custody | "a key read through custody" (`:251`) | `Secret` is a porttype read by the extern `secret-reveal`, an `=>` arrow (`lib/capability/secret.chiral:21`, `:41`). A `(cat A)` module is fenced when it binds a crossing (`lib/module/loader.chiral:296-301`); a call to an imported extern from a `(cat A)` module is unprobed | constrains: step 5 measures it first; `derive` waits on `K36` either way ⚑ *2026-11-22, CP-91, superseded by `docs/arcs/parts/crypto-primitives-K35.md` §7 item 2: `derive` takes the parent's bytes as `Bytes` from `crypto/keyix`, so the sponge reads no `Secret`, calls no custody extern, and the probe leaves this SPEC (§8).* |
| the module file and its category | `(module crypto/keccak-sponge (cat A) (alt upper))` on `lib/crypto/chacha.chiral:15` | no `lib/crypto/keccak-sponge.chiral`; `E205`'s `lib/crypto/keccak-p.chiral` is being built at its step 1 | agrees ⚑ *2026-11-22, CP-87: the module line is `lib/crypto/chacha.chiral:19`. Neither `lib/crypto/keccak-sponge.chiral` nor `lib/crypto/keccak-sponge-core.chiral` exists, and no name §6 adds is declared under `lib/`, `prog/`, `docs/elements/specs/` or `docs/arcs/`.* ⚑ *2026-11-22, SPEC audit (§7): the new names hold; the entry `finish` is defined at `lib/surface/data.chiral:168`, and `start` and `end` are `E244`'s, so a blob holding both fails at the label stage (§6, residue).* ⚑ *2026-11-22, CP-91: `start` is renamed `initialize` and `finish` `pad-tail`, both free in `lib/` and `prog/`; `end` waits on `records/author-calls.md:831` (§8).* |
| the byte layer | bits least significant first, FIPS202:35, and the lane load of `docs/translations/keccak-p.md` §6 (translation row 15 at `docs/translations/keccak-sponge.md:271`) | `Bytes` with `bcat`, `bslice`, `bget`, `blen` and `pack-u32` (`tools/test/crypto.sh` fixture); the lane is `Bits 64`, unbuilt (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:57`) | constrains: the load and the read wait on the `Bits n` family's row ⚑ *2026-11-22, CP-87: the load and the read are `E251`'s, `ks-xor-in`, `ks-xor-byte` and `ks-out` in `crypto/keccak-state` over `E250`'s `load-le 64` and `store-le` at `E245`'s `Bits 64` (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:18`, its §5 hand-off). The sponge writes no lane load.* |
| the build rule | no file in the compiler's closure imports `crypto/` | `E205`'s SPEC measured the closure count at 0 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:64`) | agrees: no generations owed; each step re-runs that count |
| the gate harness | a gate beside `tools/test/crypto.sh` | fixture prints, bash asserts (`tools/test/crypto.sh:13-16`); a module mutant is a `sed` over a scratch `lib/` copy, refused when it changes nothing (`:55-61`); `build_raw` at `:226-234`. Phase 37 is the last registered (`tools/test/run-tests.sh:389`) and `E205` claims 38 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:141`); `registration.sh` grades the dispatch table against `tools/test/` (`tools/test/run-tests.sh:402-405`) | agrees: the gate registers phase 39 with its first step ⚑ *2026-11-22, SPEC audit (§7): the harness is `E208`'s native judge with `E248`'s pin reader, as `E205` and `E244` write it; §6 "The gate's harness". Phase 39 is still free and claimed by this SPEC alone (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:563`)* |
| the vectors | `KATSHAKE256` entries at `docs/translations/keccak-sponge.md:366-381` | `.planning/sources/KATSHAKE256.txt` and its `.meta` are present | agrees ⚑ *2026-11-22, SPEC audit (§7): read through `E248`'s `pin-open` and its `Len`/`Msg` record parser, step 4 and step 1 of `docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md` (`:211-217`, `:88-127`); step 1 waits on E248 step 4* |

**Probe P1, repeated output.** `sqz` declared `(=> (1 q Sq) Out)` returns the
state's first field and a state with the field advanced. A caller declared
`(=> Sq I64)` runs `(sqz q)` twice on its one `q`, consuming each result's state
by an inline `case`, and returns the sum of the two values: 8 from a state
holding 4, both reads equal.

**Probe P2, the binder decides.** The same caller declared `(=> (1 q Sq) I64)`:
refused with the field at quantity 1, refused with the field at ω. A caller of
one squeeze, `(=> Sq I64)`, compiles and returns 9. A caller that drops the
squeezed state is refused, "field binder usage mismatch".

**Probe P3, the field binder.** `(case (out 2 (sq (st 4 1))) ((out v q2) (end q2)))`
compiles and returns 5; `(+ v (end q2))` and `(let ((r (end q2))) (+ v r))` are
refused. `(case s ((st a b) (fw (st a b))))` with `fw` declared `(-> St St)`
compiles and runs; `(fw s)` is refused.

- **Constraints carried into §3:** every entry's state parameter is `(1 q …)`;
  every state-yielding call is a `case` scrutinee; the permutation call rebuilds
  the lanes unless `E205` takes its state at quantity 1; `derive` measures the
  custody call before it is written; the byte layer waits on `Bits n`. ⚑ *CP-91, superseded: `derive` makes no custody call (§8).*
- **Refusals:** two, and they make this SPEC `blocked`. ⚑ *2026-11-22, CP-87: the design's revisit (CP-80) and re-audit answered both. Refusal 1 is discharged by `E242`; refusal 2 is a wait on `N53`, `N54` and `N91` that the design states, with no step worked around it (§6). Neither blocks the SPEC now.*
  1. **C12 has no carrier.** A data record holding the state in a quantity-1
     field is no linear type (`lib/typing/kernel.chiral:325-330`,
     `lib/surface/parse.chiral:707`), so Shape L's forbid at
     `docs/arcs/parts/crypto-primitives-K4.md:190` and the double-squeeze row
     of check 7 at `:299` do not hold, and check 7's mutant convicts nothing.
     The design's carrier row at `:91` states the rung as ENFORCED.
  2. **`start` has no carrier.** Exported constructors
     (`lib/module/loader.chiral:198-206`) leave the guarantee at `:245` unheld.
  The revisit of `docs/arcs/parts/crypto-primitives-K4.md` has this SPEC as its
  trigger. Forms it could weigh, decided here by none: registering a record with
  a quantity-1 field as linear through `linear-ty`, a change to the loader that
  owes the build rule and an element of its own; a module-private or opaque
  pure type, the unbuilt carrier at `docs/translations/keccak-sponge.md:261`;
  or a state that never leaves the module, Shape N at `:206-214`.

## 3. Change plan (ordered, commit-sized)

Every step touches `lib/crypto/keccak-sponge.chiral` or `tools/test/`, outside
the compiler's closure (§2), so `docs/definitions/working-discipline.md`'s
generations clause does not reach it: no compiler is rebuilt or promoted. Each
step re-runs the closure count and expects 0. Each step's gate rows land with
it, and each module mutant runs in the scratch `lib/` copy of
`tools/test/crypto.sh:55-61`. ⚑ *2026-11-22, SPEC audit: mutants are `edit`s over a scratch `lib/` under `JB_LIB`, `E208`'s form; §6 "The gate's harness".*

**Waits common to every step.** The revisit of the design (§2's two refusals);
`E205` through its step 4, the permutation, which waits on its step 3, on the
`Bits n` family's row and on `records/author-calls.md:668`
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:164-205`); the `Bits n`
family itself, ruled at `records/author-calls.md:626` with no roster row and no
code. `E205` step 1 is being built now and unblocks none of these. ⚑ *2026-11-22, CP-87: the design's revisit ran. The common waits are §6's: the order holding the crypto lane until memopts finishes; `E205` steps 2 to 5; `E245`; `E250`; `E251` (with `E252` and `E176` under it); `enforcement/N53` (`E331`), `N54` and `N91`; `E214` step 1 for the guarantee lines. `E242` is built.* ⚑ *2026-11-23, CP-106: read `E214` step 1a, `crypto/keyguar` alone. Step 0 waits on that, on `N53` and on `N54`, and on none of the rest (§10 item 1).*

### Step 1: the module, the states, and the unlabelled sponge. Rests on refusals 1 and 2 ⚑ *2026-11-22, CP-87: rests on `E242` (built) and waits on `N53`, `N54`, `N91`; two modules, gate rows checks 1 to 3; restated in §6*
- **Target:** new `lib/crypto/keccak-sponge.chiral`, `(module crypto/keccak-sponge (cat A) (alt upper))`;
  new `tools/test/keccak-sponge.sh`; one `run_phase 39` line in
  `tools/test/run-tests.sh`. ⚑ *2026-11-23, CP-106: step 0 creates `lib/crypto/keccak-sponge.chiral`, the front end, the judge and the `run_phase 39` line; step 1 creates `lib/crypto/keccak-sponge-core.chiral` and adds checks 1 to 3 to the gate step 0 registered (§10 item 1).*
- **Change:** the constants: rate 136, the suffix and first pad byte `0x1F`,
  the last pad bit `0x80`, the count `n24`, each a def with no parameter. The
  absorbing and squeezing states as the revisit settles them. `absorb` XORs
  each full 136 B block into the outer 17 lanes and calls `E205`'s permutation
  at `n24`, keeping a partial tail. `pad-tail` ⚑ *read `finish` until 2026-11-22, CP-91 (§8)* ⚑ *SPEC re-audit 2026-11-22: since the SPEC audit step 1 lands the core alone, so the body here is the core's `sc-finish`; the product `pad-tail` forwards to it at step 3 (`:358`)* XORs `0x1F` at the tail's end and
  `0x80` into byte 135, XOR both, so the 135-byte case yields `0x9F` (FIPS202:37),
  and permutes. `squeeze` reads the outer lanes before any further permutation
  (FIPS202:28) and permutes only when a read passes the block. `end` ⚑ *CP-91: its name waits on `records/author-calls.md:831`* ⚑ *SPEC re-audit 2026-11-22: the body step 1 lands is the core's `sc-end`, which clashes with nothing (§8 item 2), so step 1 does not wait on `records/author-calls.md:831`; the product `end` is step 3's and that wait is step 3's and step 2's* consumes the
  last state and overwrites it. The byte-to-lane load and read follow FIPS202:35-36
  on `Bits 64`. Every state parameter `(1 q …)`; every state-yielding call a
  `case` scrutinee (§2). The fixture reaches the root state through the form
  the revisit gives it; `initialize` is step 3's. ⚑ *read `start` until 2026-11-22, CP-91 (§8)*
- **Gate rows:** checks 1 to 5 of §4.
- **Size:** L, about 150 module lines and 200 gate lines, unmeasured, on the
  design's estimate at `docs/arcs/parts/crypto-primitives-K4.md:341-346`.
- **Waits on:** the common waits.

### Step 2: `digest`. Waits on step 1 and on `K27` ⚑ *2026-11-22, CP-87: `K27`'s length is `E207`'s `digest-bits`, checked by `E212` step 1; restated in §6*
- **Target:** `lib/crypto/keccak-sponge.chiral`, def `digest`; the gate.
- **Change:** `digest` takes a fixed-length label and a message and returns the
  label's length of output, one shot over `initialize`, `absorb`, `pad-tail`, `squeeze`
  and `end`. ⚑ *2026-11-22, CP-91: the line above read `start` and `finish`; this step calls `end` and waits on `records/author-calls.md:831` for its name (§8).*
- **Gate rows:** check 6's first half on `digest`, against check 1's answer for
  the encoded input.
- **Size:** S, about 20 module lines and 40 gate lines.
- **Waits on:** `K27`'s length index (`docs/arcs/crypto-primitives-arc.md:228`),
  and step 3 for `initialize`. ⚑ *read `start` until 2026-11-22, CP-91 (§8)*

### Step 3: `initialize` and the label. Waits on step 1 and on `K23` ⚑ *2026-11-22, CP-87: `K23` is `E207`, `start` takes a `DigestUse`; checks 4 and 5 land here; restated in §6* ⚑ *2026-11-22, CP-91: read `start` in this heading until this date; the step lands the product `end` and waits on `records/author-calls.md:831` for its name (§8)*
- **Target:** `lib/crypto/keccak-sponge.chiral`, def `initialize`; ⚑ *read `start` until 2026-11-22, CP-91 (§8)*; the gate.
- **Change:** `initialize` ⚑ *read `start` until 2026-11-22, CP-91 (§8)* takes `K23`'s label and returns an absorbing state at the
  root with the label's encoding absorbed. It is the one way a caller reaches a
  state, by whatever carrier the revisit settles for refusal 2.
- **Gate rows:** check 6's label rows: two labels over one input differ; the
  output equals SHAKE256 of the label's encoding and the message, against step
  1's unlabelled sponge.
- **Size:** S, about 15 module lines and 40 gate lines.
- **Waits on:** `K23`'s label type and encoding (`docs/arcs/crypto-primitives-arc.md:224`).

### Step 4: check 7's negative compile rows. Waits on steps 1 and 3, and on the revisit owed at `records/crypto-primitives.md:146` ⚑ *2026-11-22, CP-87: the `:146` wait is gone (CP-21); the state rows rest on `E242`, the boundary rows on `N53`, `N54`, `N91`; `E207`'s `DeriveUse` row joins; restated in §6*
- **Target:** `tools/test/keccak-sponge.sh` only.
- **Change:** scratch programs that must fail to elaborate: absorb after `pad-tail` ⚑ *read `finish` until 2026-11-22, CP-91 (§8)*;
  one state squeezed twice; a capacity, a suffix or a round count supplied to an
  entry. Each row reads the diagnostic, and a positive twin of each compiles.
- **Size:** M, about 100 gate lines.
- **Waits on:** refusal 1's revisit for the double-squeeze row and its mutant;
  the `:146` revisit for the capacity, suffix and round count rows, whose "no"
  reopens them.

### Step 5: `derive`. Waits on steps 2 and 3, on `K36`, and on the custody probe ⚑ *2026-11-22, CP-87: `K36` is `E214`; `derive` starts from the core's root; restated in §6* ⚑ *2026-11-22, CP-91, superseded by §8 item 1: `derive` is over `Bytes`; it waits on neither `K36`'s key type nor a custody probe*
- **Target:** `lib/crypto/keccak-sponge.chiral`, def `derive`; the gate.
- **Change:** first, a probe: a `(cat A)` module calling `secret-reveal`
  (§2). Then `derive` takes a fixed-length derivation label, a key through
  custody and a context, absorbs label, key, context and length in that order
  in one block, and returns `K36`'s key type of the label's length. The one-block ⚑ *CP-91, superseded: it takes the parent's bytes and returns 32 B of `Bytes` (§8)*
  form holds while label, context and length total 103 B or less
  (`docs/arcs/parts/crypto-primitives-K4.md:146-149`); those lengths are `K23`'s
  and `K35`'s, and the step asserts the bound on the encoded input.
- **Gate rows:** check 6's derivation rows: reproduces byte for byte, equals
  SHAKE256 of its encoded input, two labels differ; one permutation call per
  derivation at the bound.
- **Size:** M, about 30 module lines and 60 gate lines.
- **Waits on:** `K36`'s key-and-context index (`docs/arcs/crypto-primitives-arc.md:237`);
  `K23` and `K35` for the input lengths; the custody probe's result. ⚑ *CP-91, superseded: `K36` and the custody probe drop; `K23` is `E207`, and the context's length is `E216`'s design (§8)*

## 4. Conformance gate

The design's seven checks at `docs/arcs/parts/crypto-primitives-K4.md:291-299`,
each with the mutant it convicts, under `records/author-calls.md:549`.

| # | check | lands at step | mutants run |
|---|---|---|---|
| 1 | the 256 byte-aligned `KATSHAKE256` entries, all 512 bytes (`docs/translations/keccak-sponge.md:366-370`) | 1 | the suffix `0x06` in place of `0x1F`; a rate of 168 B; `n12` in place of `n24` |
| 2 | each entry's first 64 bytes equal the 64-byte read (`:370-373`) | 1 | a squeeze that permutes before its first read |
| 3 | the boundary entries at 0, 134, 135 and 136 bytes, KATSHAKE256:3, :4291, :4323, :4355 (`:376-381`) | 1 | the suffix and pad written to byte 135 by assignment, red at 135 bytes |
| 4 | absorb split at every point of each pinned input equals the one-shot answer (`:359`) | 1 | each piece padded on its own |
| 5 | every prefix length of a 512-byte squeeze equals the shorter squeeze (`:360`) | 1 | the unread tail of a rate block dropped |
| 6 | a digest and a derivation reproduce byte for byte and equal SHAKE256 of their encoded input; two labels over one input differ (`docs/arcs/crypto-primitives-arc.md:137-138`) | 2, 3, 5 ⚑ *CP-106: and 0, row a* | the label left unabsorbed ⚑ *2026-11-23, CP-106: rows a to d join this check with five mutants, row a at step 0 and rows b to d at step 5 (§10 item 3)* |
| 7 | negative compile rows: absorb after `pad-tail`; one state squeezed twice; a capacity, suffix or round count supplied (`docs/translations/keccak-sponge.md:364`) | 4 | as designed, the field made quantity ω, which §2 shows convicts nothing. The revisit names the replacement ⚑ *2026-11-22, CP-87: the field mutant convicts on `E242`; checks 1 to 3 and 6 reach the unlabelled root through the core's importer list, checks 4 and 5 land at step 3 from a labelled `start`, and check 7's rows and mutants are §6's* ⚑ *read `finish` until 2026-11-22, CP-91 (§8)* ⚑ *SPEC re-audit: and read `initialize` for the `start` in the CP-87 note* ⚑ *2026-11-23, CP-106: row 7g, a builder of `b32` outside the sponge module refused at load, lands at step 0 with its mutant (§10 item 3)* |

- **Baseline:** no `lib/crypto/keccak-sponge.chiral`, no
  `tools/test/keccak-sponge.sh`, no phase 39. Phase 31 runs `crypto.sh`
  (`tools/test/run-tests.sh:367`) and is untouched.
- **Expected:** after step 1, checks 1 to 5 print `ok` on all 256 entries and
  each of their six mutants turns at least one row red. After step 5, every row
  of checks 1 to 7 prints `ok` and every mutant is red. ⚑ *2026-11-22, CP-87: after step 1, checks 1 to 3 and their five mutants; checks 4 and 5 and their two mutants after step 3 (§6).* ⚑ *2026-11-23, CP-106: after step 0, row a and row 7g, each with its mutant (§10).*
- **Named phase:** "the SHAKE256 sponge (E206)", `keccak-sponge.sh`, phase 39.
- **Mutant:** each row of the table, by `sed` in a scratch `lib/` copy; a `sed`
  that changes nothing refuses the run (`tools/test/crypto.sh:55-61`). Check 7's
  mutant waits on the revisit, since the one designed is unconvictable. ⚑ *2026-11-22, CP-87: it convicts on `E242` (R1d); §6 gives its two-module form.* ⚑ *2026-11-22, SPEC audit: by `edit` under `JB_LIB`, not `sed`, and the padding mutants §6 adds run beside these.*
- **Done when:** `tools/test/keccak-sponge.sh` exits 0 with every row `ok` and
  every listed mutant red, and `tools/test/run-tests.sh` shows phase 39 green.

## 5. Residue and links

- **Blocking:** the revisit of `docs/arcs/parts/crypto-primitives-K4.md`
  against §2's two refusals, this SPEC its trigger. ⚑ *2026-11-22, CP-87: that revisit ran (CP-80) and the design's re-audit passed. Nothing blocks the SPEC; every step waits as §6 names.*
- **Open for the author, carried:** key derivation at capacity 512
  (`docs/arcs/parts/crypto-primitives-K4.md:304`); whether refusal by absence
  meets requirement 2 (`records/crypto-primitives.md:146`, design `:318`). ⚑ *2026-11-22, CP-87: the second is RESOLVED by CP-20 and CP-21. Design question 17's route is open to the author's veto (`docs/arcs/parts/crypto-primitives-K4.md:469-473`).*
- **Deliberately unbuilt:** the MAC (`K19`, `records/author-calls.md:639`); the
  commitment's type (`K50`); the label's encoding (`K23`); output lengths
  (`K27`); the derived key's index (`K36`); the derivation tree (`K35`);
  password hashing (`K34`); constant time (`K54`); vectors as data (`K24`);
  allocation (`K20`); in-place update (`K52`); position class (`K33`); a published
  scheme that calls another FIPS 202 instance (`K7`, `K10`); the secrecy label
  (`docs/arcs/crypto-primitives-arc.md:1186-1189`).
- **Follow-on:** `E205` (the permutation, through its step 4). The `Bits n`
  family has no roster row; `records/author-calls.md:626` owes one. ⚑ *2026-11-22, CP-87: the family is `E245`. The follow-on list is §6's.*
- **Related:** [[arcs/parts/crypto-primitives-K4]], [[translations/keccak-sponge]],
  [[translations/keccak-p]], [[elements/specs/E205-keccak-p-1600-nr-five-SPEC]],
  [[arcs/crypto-primitives-arc]], [[records/author-calls]].

## 6. Revisit, 2026-11-22: against CP-80 and the design's re-audit

The trigger is `records/crypto-primitives.md` CP-80 (`:733-740`) with the
design's DESIGN re-audit, `docs/arcs/parts/crypto-primitives-K4.md` §7
(`:358-496`), PASS after 9 fixes, frontmatter `audited`. Verdict **AMEND**,
record CP-87. The shape stands: Shape A with Shape L, the state linear and its
constructors kept, under `records/author-calls.md:675` option L. Lines 1 to
246 keep their numbers; each correction above is a ⚑ mark on its own line.

**What moved under this SPEC.**

1. Refusal 1 is discharged. `E242` registers a data type with a quantity-1
   field as linear at load (`lib/module/loader.chiral:739-740`, phase 45
   rows probe 7, P8). Re-run at `b620cf4e`: R1a and R1b refused, R1c exit 4, R1d
   (every quantity-1 field at ω) exit 8.
2. Refusal 2 stands as the design's wait. An importer builds a state from
   the constructors and cases it open (R2a, exit 39); a module that never
   imports the sponge does the same by blob order (R2b, exit 5). Both re-ran
   from the design revisit's built binaries. It closes with `N53` (`E331`,
   audited, unbuilt, `records/author-calls.md:732` option (C)), `N54`
   (`open`, no design) and `N91` (`open`, no design,
   `docs/arcs/enforcement-arc.md:1698`).
3. Design question 3 is RESOLVED under `:675`; no one-shot interim ships.
4. Checks 1 to 3 and 6 need the unlabelled root, since `KATSHAKE256` holds
   SHAKE256 of the bare message and `start` always absorbs a label. Design
   question 17 takes `K19`'s route (`docs/arcs/parts/crypto-primitives-K19.md:248`):
   the root is the export of a module whose only importers are the sponge's
   module and the gate's fixture roots, refused to any other by `N91`. The
   route is open to the author's veto (`K4.md:469-473`). This SPEC is
   written to it.
5. The build order is `K4.md:348`'s: `E242` (built), `N53`/`E331`, `N54`,
   `N91`, `E251`, `E250`, `E245`, with `E205`, `E207`, `E212` and `E214`.
   Under the author's standing order no crypto step is implemented before the
   memopts track finishes.

**What the route forces on the module split.** `N54`'s wanted line lets only
the defining module build a value of a kept type or case one open
(`docs/arcs/enforcement-arc.md:608`). The root module builds the root, so it
defines the state records, and every def that cases a state sits beside them:
the root, absorb, finish, squeeze and end. Under `E331` a module sees only
what it defines and what its imports export, and `(import "<key>" carry)`
re-exports (`docs/elements/specs/E331-import-scope-SPEC.md:20-22`). The sponge
module imports the root module without `carry`, or the root reaches every
product caller. A product caller then cannot name the root module's types, so
the sponge module holds product state records of its own, each holding the
root module's record at quantity 1, constructors kept. It is `E244`'s split,
`crypto/keyak-core` beneath `crypto/keyak`
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:29-37`).
Each product call cases its record and rebuilds it, one cell of 16 B beyond
the core's (a tag word and one field word, the cell of
`lib/lowering/x64/mach.chiral:416-418`), unmeasured,
and `K20`'s zero stays deferred. A probe at `b620cf4e`: a nullary def of a
linear record, taken twice, compiles and exits 8, each reference a fresh value;
so the root is a nullary def, and only `N91`'s importer list keeps it from a
product caller. (Re-run at the SPEC audit on `dc4504ae`: exit 8.)

**What the route forces on `N91`'s list (SPEC audit).** A root carries no
module key: it gets no end marker, and the loader and `blob-owner` key every
root `<root>` (`docs/elements/specs/E331-import-scope-SPEC.md:60`,
`lib/evidence/blob-owner.chiral:52`). A list that names "the fixture roots"
by that key admits every root in the tree, every product program among them,
and a product root holding `sc-root` skips the label `start` exists to force.
So the core's list never admits `<root>`. It admits `crypto/keccak-sponge`
and the gate's fixture by an identity the loader holds and no product source
can claim: a root identity `N91`'s design gives, or, if it gives roots none,
a keyed fixture module under `tools/test/samples/e206/` that the fixture root
imports and the list names. Which of the two is `N91`'s form. Whether a module
key under `tools/test/samples/` can be claimed by a product source's own
search path is `N91`'s to answer as well. Neither `N91`'s row nor `N53`'s
states this property; it is owed to `N91`'s design as a consumer condition,
and step 1 waits on it. ⚑ *2026-11-22, CP-91: the keyed fixture module is itself a door, and the list's two forms are `N91`'s (a) and (b); §8 item 3 restates this paragraph.*

**The two modules.** Names below are grep-clean across `lib/`, `prog/`,
`docs/elements/specs/` and `docs/arcs/`.

- `lib/crypto/keccak-sponge-core.chiral`, `(module crypto/keccak-sponge-core
  (cat A) (alt upper))`, importing `prelude/prelude`, `crypto/keccak-p`,
  `crypto/keccak-state` and `crypto/keyguar`. Its importers are named by
  `N91`'s form: `crypto/keccak-sponge` and the gate's fixture under
  `tools/test/samples/e206/`, never `<root>` (above). ⚑ *CP-91: the second entry is a root identity under `N91`'s form (a) or the keyed fixture module under form (b), §8 item 3.* It holds the constants (rate 136, the suffix
  and first pad byte `0x1F`, the last pad bit `0x80`, `n24`); `ShakeAbsCore`
  and `ShakeSqzCore`, each one quantity-1 field of `E205`'s `KeccakSt`,
  constructors kept by `N54`'s form; `sc-root`, the absorbing state with all
  25 lanes zero and nothing absorbed; `sc-absorb`, `sc-finish`, `sc-squeeze`
  and `sc-end`, the bodies step 1 gives `absorb` to `end`; `ShakeOutCore`, the
  squeeze's result, the read bytes and one quantity-1 `ShakeSqzCore`, its
  constructor exported, since the sponge module cases it and building one
  needs a state only the core yields; and its guarantee line,
  `keccak-sponge-core-guar`, a def typed `(List KeyGuar)` holding `nil`,
  since no key enters. A guarantee line's name is unique blob-wide, so each is
  named for its module, `E214` step 4's form
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:102`, `:244`).
- `lib/crypto/keccak-sponge.chiral`, `(module crypto/keccak-sponge (cat A)
  (alt upper))`, importing `prelude/prelude`, `crypto/keccak-sponge-core`
  (no `carry`), `crypto/domain` and `crypto/keyguar`, and `crypto/keyix` at
  step 5. ⚑ *CP-91, superseded: the sponge imports no `crypto/keyix`; `keyix` imports it (`docs/arcs/parts/crypto-primitives-K35.md` §7 item 2).* It holds `ShakeAbs` and `ShakeSqz`, each one quantity-1 field of the
  core's record, constructors kept; `ShakeOut`, the read bytes and one
  quantity-1 `ShakeSqz`, its constructor exported for the reason above;
  `initialize`, `absorb`, `pad-tail`, `squeeze`, `end` ⚑ *read `start` and `finish` until 2026-11-22, CP-91; the name `end` waits on `records/author-calls.md:831`*, `digest` and `derive`, each
  forwarding to the core; and its guarantee line, `keccak-sponge-guar`, `nil`
  through step 4. ⚑ *CP-91: `nil` through step 5 (§8 item 1).* The product records and the forwarding entries land at
  step 3 with `initialize` ⚑ *read `start` until 2026-11-22, CP-91 (§8)*: before it no gate row reaches them. ⚑ *2026-11-23, CP-106: the file is created at step 0, importing `prelude/prelude` and `crypto/keyguar` alone, holding `Bytes32` (`b32` kept), `B32Of`, `bytes32-of`, `b32-bytes` and `keccak-sponge-guar` at `nil`; it gains `crypto/keccak-sponge-core` and `crypto/domain` at step 3, and the guarantee line leaves step 3's list (§10 item 1).*

**The steps, restated.** "Holds" is the step as written; "amended" changes
what it rests on or what it builds; "new" is material the step did not carry.

| step | rests on outside E206 | verdict |
|---|---|---|
| 1 | `E205` steps 2 to 5 (`KeccakSt`, `keccak-p` at `n24`, state at quantity 1, `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:200`); `E251`'s four defs, waiting on `E250` steps 2 and 3, `E252` and `E176`; `E245`'s `Bits 64`; `E242`, built; `N53`, `N54`, `N91`; `E214` step 1's `crypto/keyguar` | **amended.** The constants, the core records, `ShakeOutCore`, `sc-root` and the four core defs go to the core module; `finish` ⚑ *SPEC re-audit 2026-11-22: read `sc-finish`, the core's body; the bare word is neither the core's name nor the product's* writes `0x1F` and `0x80` by `ks-xor-byte`; the load and read are `ks-xor-in` and `ks-out`. **New:** the core's importer list, the core's guarantee line, the fixture under `tools/test/samples/e206/` that reaches the core through that list and runs checks 1 to 3 from `sc-root`, the front end, the judge and the phase line (the harness below). The step re-runs `E214`'s phase and moves C6's pinned rows for the new extent in the same commit. Gate rows: checks 1 to 3 with the padding mutants below. Also rests on `E248` steps 1 and 4 for the pin and `E208` (built) for the floor. No part builds before `N53`, `N54` and `N91` land (`:675`, question 17), `N91` with the list condition above. ⚑ *CP-91: and with `N91`'s design giving form (a) or (b) for the fixture (§8 item 3)* ⚑ *SPEC audit: the product records and forwarding entries moved to step 3* ⚑ *2026-11-23, CP-106: read `E214` step 1a for `crypto/keyguar`. Step 0 precedes this step (§10 item 1) and lands the product file, the fixture under `tools/test/samples/e206/`, the front end, the judge and the phase line, so this step adds the core, its list, the pin read through `E248` and checks 1 to 3 to a gate that exists. "Re-runs `E214`'s phase and moves C6's pinned rows" holds only where `E214` step 5 has landed first (§10 item 4).* |
| 2 | step 3; `E207`'s `DigestUse`, `enc-digest` and `digest-bits` (`docs/elements/specs/E207-domain-separator-SPEC.md:96-105`); `E212` step 1, the table that reads `g-commit` at 512 bits and `g-seam-name` at 192 (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:126-127`) | **amended.** `digest` takes a `DigestUse` and a message and returns `digest-bits` of it over 8 bytes, 64 B or 24 B. `K27`'s "length index" is the label read through `digest-bits`; `E212` adds no index (`E212` SPEC `:32-34`) |
| 3 | step 1; `E207` | **amended.** `initialize` takes a `DigestUse`, absorbs `enc-digest` into `sc-root` and wraps the result in a `ShakeAbs`, and is the one way a product caller reaches a state, by `N54` and `N91`. **Moved here by the SPEC audit:** the product records, `ShakeOut`, the forwarding `absorb`, `pad-tail`, `squeeze`, `end`, and the product's guarantee line. Gate rows: check 6's label rows, and checks 4 and 5, which run from a labelled `initialize` (`K4.md:293`). A product `squeeze` read past `L(u)` and check 5's 512-byte read rest on the stream question below ⚑ *2026-11-22, CP-91: read `start` and `finish` until this date; landing `end` waits on `records/author-calls.md:831` (§8 item 2)* ⚑ *2026-11-22: the stream question is settled by `docs/elements/specs/E207-domain-separator-SPEC.md:558` and its §7: no product stream label is owed, the product `squeeze` is bounded to `L(u)` (the second option at `:413-415`), and check 5's 512-byte read is a gate's read. Writing that bound into `squeeze` and moving check 5's route (from the core's root, or by revisit of `docs/arcs/parts/crypto-primitives-K4.md:297`) is owed by revisit of this SPEC; the text here is unchanged.* ⚑ *2026-11-23, CP-106: the product file exists from step 0; this step adds `crypto/keccak-sponge-core` and `crypto/domain` to its imports, and its guarantee line is already in place (§10 item 1).* |
| 4 | steps 1 and 3; `E242`; `N53`, `N54`, `N91`; `E207` | **amended.** The `:146` wait is gone (CP-21). Rows below |
| 5 | steps 1 to 3; `E207`'s `DeriveUse` and `derive-bits`, 256 bits for each arm, 32 B; `E212` step 1; `E214`'s key type; `E216` (`K35`) for the context's length; `KC17` and the custody probe | **amended.** `derive` takes a `DeriveUse`, starts from `sc-root` inside the product module, and absorbs `enc-derive`, key, context and length in one block. The 103 B bound is `E207`'s G5: the longest label is 5 B, leaving 98 B (`E207` SPEC `:56`, `:154`). At this step the sponge's guarantee line is restated to the arms its `derive` carries under `E214` step 5's census rules, which this SPEC does not settle. **Waits also on `E216`'s SPEC for the import direction (SPEC audit).** `E216` lands `derive-node` and `derive-key` in `crypto/keyix` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:178`), each one call of this module's `derive` (`docs/arcs/parts/crypto-primitives-K35.md:208`), and its check 6 refuses a `Key` at `derive` (`:306`), so `derive` takes a `Node`; this step imports `crypto/keyix` for that type, and `keyix` would import this module for the call. The two imports close a cycle. Which module holds the keyed signature is `E216`'s SPEC to settle, and this step is restated by revisit when it does. **The guarantee line at this step.** `nil` is right through step 4, since no key enters (`E214` `:102`, "the empty one where no key enters"). Once `derive` takes a key and returns one, the extent names a key and `nil` is wrong; `E214`'s census prints the arms and does not cross-check them against a key-naming def (`E214` SPEC `:277-280`), so C6 would pass a wrong `nil`. This step moves C6's pinned row for `crypto/keccak-sponge` from `empty` to the restated arms in the same commit, so a `nil` left in place is red ⚑ *2026-11-22, CP-91, superseded by `docs/arcs/parts/crypto-primitives-K35.md` §7 item 2 (`:364-402`), re-audited PASS (`docs/arcs/parts/crypto-primitives-K35.md:753`): `derive` takes a `DeriveUse`, the parent's bytes and the context and returns 32 B of `Bytes`; the module imports no `keyix`, its guarantee line stays `nil`, C6's pin does not move, and the wait on `E216`'s SPEC is dropped. Restated in §8 item 1.* ⚑ *2026-11-23, CP-106: `derive` is `(-> (w u DeriveUse) Bytes32 Bytes Bytes32)`. It reads the parent's 32 B out of its `Bytes32`, builds its result's `b32` over its own 32 B read, and holds no length check. The step rests also on step 0 (§10 item 2).* |

**The gate, restated.**

| # | route and rests on | verdict |
|---|---|---|
| 1 to 3 | the fixture root, a named importer of the core, from `sc-root`; the boundary means something only once `N53`, `N54`, `N91` land, which step 1 waits for | **amended**, route new. Mutants edit the core: the suffix `0x06`, a rate of 168 B, `n12`; a squeeze that permutes before its first read; the pad written by assignment. **Added by the SPEC audit**, one per boundary the sponge has: `pad-tail` adding no padding block when the tail is empty, red at 0 and 136 B (check 3) and on check 1; `absorb` skipping the permutation between two full blocks, red on check 1's entries past 136 B; `squeeze` reading past 136 B without permuting, red on check 1's 512-byte reads; the last pad bit `0x01` in place of `0x80`, and the suffix written from the top of the byte, `0xF8` in place of `0x1F` (`docs/translations/keccak-sponge.md:243`), each red on check 1 ⚑ *read `finish` until 2026-11-22, CP-91 (§8)* ⚑ *SPEC re-audit 2026-11-22: the rename slipped here. These mutants edit the core, and checks 1 to 3 run from `sc-root` at step 1, before the product `pad-tail` exists, so the empty-tail mutant edits `sc-finish`; an edit of the forwarding `pad-tail` would reach no row of checks 1 to 3* |
| 4, 5 | a labelled `initialize` through the product module | **amended**, land at step 3. Mutants edit the core: each piece padded on its own; the unread tail dropped ⚑ *read `start` until 2026-11-22, CP-91 (§8)* |
| 6 | the product's `digest` and `derive` against the core run from `sc-root` over `enc(u)` and the input, in the fixture | **amended**, route new. Mutant: `initialize`, or `derive`, leaving the label unabsorbed. **SPEC audit:** this is the row `K23` hands here (`docs/arcs/parts/crypto-primitives-K23.md:306-310`): `digest` at each `DigestUse` arm, `g-commit` and `g-seam-name`, over one input, equals `sc-root` over the label's bytes and the input read to `L(u)`, and at step 5 each `DeriveUse` arm alike. The label's bytes on the expected side are written as literals in the fixture, `E207` G1's bytes (`docs/elements/specs/E207-domain-separator-SPEC.md:56`, `:150`), never computed by `enc-digest`, so an encoder fault moving both sides is red here. Added mutant: `E207`'s `left-encode` writing its digits low first, red on check 6 at `g-commit` (`02 02 00` read as `02 00 02`); at `g-seam-name` (`01 01 C0`) its one digit leaves the bytes unmoved, so that arm's row reads green under it and is pinned so. Outside gates read this row's verdict by name and need no reach of their own into the core ⚑ *read `start` until 2026-11-22, CP-91 (§8)* ⚑ *2026-11-23, CP-106: rows a to d join this check, each with its mutant; the fixture builds its literal parents through `bytes32-of` and reads results through `b32-bytes` (§10 item 3).* |
| 7a | absorb after `pad-tail`, and one state squeezed twice, each on a product record bound with no quantity, P1's form; refused at load on `E242` | **holds.** Mutant: every quantity-1 field of the four state records and of the squeeze results made ω, R1d's form, under which both compile. With the product field alone at ω, `E242`'s P8 refuses the declaration and the row's diagnostic changes, red as well ⚑ *read `finish` until 2026-11-22, CP-91 (§8)* |
| 7b | a capacity, rate, suffix or round count supplied to an entry, product or core | **holds** (CP-21). Mutant: an entry taking one |
| 7c | `digest` handed a `DeriveUse` fails to elaborate, the row `E207` hands here (`E207` SPEC `:201-202`) | **new.** Mutant: `digest`'s label parameter typed `DeriveUse`, under which it compiles and its `DigestUse` twin is refused. The mutant is one `edit` over three sites, the parameter and its two reads made `enc-derive` and `derive-bits`, so the module still loads and the row, not a load failure, convicts it (SPEC audit) |
| 7d | an importer of the sponge builds a `ShakeAbs` from its constructor; one cases a `ShakeSqz` open; each repeated from a module later in the blob that imports neither module | **amended**, waits on `N54` and `N53`. Mutant: the product records' constructors exported, under which all four load ⚑ *2026-11-23, CP-106, **row 7g** beside it, waiting on `N54` and `N53`: an importer of the sponge builds `(b32 b)` and fails to load, and so does a module later in the blob importing neither. Mutant: `b32` exported, under which both load. Lands at step 0 (§10 item 3).* ⚑ *SPEC re-audit 2026-11-23: in 7d and 7g alike, a module that imports neither sponge module sees none of their names under `N53`, whatever they export, so its rows are `N53`'s refusals and hold under the export mutants. Under 7d's mutant the two importer rows load and the two non-importer rows stay refused; under 7g's, the importer row loads and the non-importer row stays refused. Each mutant is convicted by its importer rows; the non-importer rows carry no mutant in this SPEC (§11).* |
| 7e | a product module importing `crypto/keccak-sponge-core` is refused at load; one naming `sc-root` without importing it is refused | **new**, waits on `N91` and `N53`. Mutant: the core's importer list widened to every module, under which the first loads. Positive twins: the fixture root and `crypto/keccak-sponge` load. **SPEC audit:** a third negative row, a root outside the fixture importing the core, refused; its mutant, the list admitting `<root>`, under which that root loads ⚑ *2026-11-22, CP-91: waits also on `N91`'s design giving form (a) or (b); under (b) a fourth negative and its mutant join, under (a) the third covers the fixture (§8 item 3)* |
| C6 | `E214`'s census prints `empty` for both new extents through step 4 | **new**, `E214`'s row, moved by step 1 for the core and by step 3 for the product ⚑ *CP-91: `empty` for the product through step 5; step 5 moves no pin (§8 item 1)* ⚑ *SPEC re-audit 2026-11-22: C6 reads extents through `bo-read` (`lib/evidence/blob-owner.chiral`), and a module can write its own extent marker (`records/lenses/problems.md` PRB-235, OPEN), so this row's verdict for both extents waits on PRB-235's fix, held at `records/author-calls.md:830`, as `E244`'s rows 16a and 19 do (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:782-793`). No other row here reads `bo-read`: 7d and 7e are load refusals.* ⚑ *SPEC re-audit 2026-11-22, **row 7f, new**, lands at step 1 for the core and grows at step 3 for the product module: the three conditions K35 leans on (§8 item 1). (i) `crypto/keccak-sponge`'s import lines are exactly `prelude/prelude`, `crypto/keccak-sponge-core`, `crypto/domain`, `crypto/keyguar`, and the core's exactly `prelude/prelude`, `crypto/keccak-p`, `crypto/keccak-state`, `crypto/keyguar` (`:324-325`, `:341-342`); (ii) every module in the resolved closure of `crypto/keccak-sponge` carries a `(cat A)` coordinate, so E161's fence refuses a crossing any of them binds (`lib/module/loader.chiral:296-301`) and the closure reaches none, the fence alone being one-directional and per module (`lib/module/loader.chiral:266-273`); (iii) held state: a module that reaches no crossing has no cell that outlives a call, prelude's 38 externs all `->` (`lib/prelude/prelude.chiral:10`), and a nullary def is a fresh value at each reference (`:299-302`), so (ii) carries it, and a precomputed block or memo is a def of no input that cannot hold a caller's bytes. The front end lists the closure's keys and paths from the resolver and the judge reads each file, `prog/gate-route.chiral`'s row R7 form (`prog/gate-route.chiral:284-287`), never `bo-read`, so PRB-235 does not reach it. Mutants: `crypto/keyix` added to the sponge's imports, red on (i); the core's coordinate made `(cat B)` with an `=>` extern added, which loads under the fence and is red on (ii) alone (`tools/test/route.sh:106-107`'s M6 and M7). A later change that breaks any of the three reddens 7f before it reaches K35's argument.* ⚑ *2026-11-23, CP-106: row 7f (i)'s product pin is `prelude/prelude` and `crypto/keyguar` from step 0 and the four lines above from step 3. C6 reads `empty` for the product from step 0, since `Bytes32` has no `KeyIx` parameter and is neither key nor indexed type (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263-265`). Row 7f (ii) needs `crypto/keyguar` to carry `(cat A)`: it sits in the closure of both modules, and `E214` step 1 declares it `(module crypto/keyguar)` with no coordinate (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:147`), so (ii) reads red on the product at step 0 and on the core at step 1 until that line gains `(cat A) (alt upper)` (§10 item 5).* |

**The gate's harness (SPEC audit).** §2's harness rows predate `E208`'s
floor, which is built, and `records/author-calls.md:698`, which makes every
gate native. The form is `E205`'s and `E244`'s
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:134`,
`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:84-107`).
The front end `tools/test/keccak-sponge.sh` builds and never judges: the
fixture under `tools/test/samples/e206/`, each module mutant as that fixture
over a scratch `lib/` named by `JB_LIB` with one `edit`, resolved under
`CHIRALITY_NO_CACHE=1`, and the judge `prog/gate-keccak-sponge.chiral`, run
last with its inputs as `<key> <path>` lines on stdin. The judge is a raw
entry module importing `evidence/gate-judge`, `evidence/expect`,
`evidence/pin` and `evidence/pin-text`, and never `crypto/keccak-sponge-core`
or `crypto/keccak-sponge`. It reads `KATSHAKE256` through `pin-open` with the
digest copied from the `.meta` (`E248` step 4, `:211-217`), and its records
through `E248` step 1's `Len`/`Msg` parser, skipping a record whose `Len`
leaves a remainder mod 8 (`E248` SPEC `:57`). The expected side of checks 1
to 3 is the pin's alone, so a wrong sponge reddens them and nothing the
module computes can green them. **Output size** (PRB-118,
`records/lenses/problems.md:1658`): 256 entries of 512 bytes are 262 KB of
hex, past what a judge may capture, so the fixture writes its squeezes
through `gj-write-path` to a path the front end gives it, and the judge reads
the file by `gj-read-path`, `E205`'s form. Each mutant row pins its whole red
set as measured.

**The build order.** Step 2's `digest` runs over `initialize` ⚑ *read `start` until 2026-11-22, CP-91 (§8)*, so the steps build
1, 3, 2, 4, 5. Each names what it rests on in the table above. ⚑ *2026-11-23, CP-106: 0, 1, 3, 2, 4, 5 (§10 item 4).*

**A free-length read has no label (SPEC audit, owed).** `E207`'s `DigestUse` ⚑ *2026-11-22: the stream question is settled by `docs/elements/specs/E207-domain-separator-SPEC.md:558` and its §7: no product stream label is owed, the product `squeeze` is bounded to `L(u)` (the second option at `:413-415`), and check 5's 512-byte read is a gate's read. Writing that bound into `squeeze` and moving check 5's route (from the core's root, or by revisit of `docs/arcs/parts/crypto-primitives-K4.md:297`) is owed by revisit of this SPEC; the text here is unchanged.*
holds `g-commit` and `g-seam-name` alone, at 512 and 192 bits; it holds no
arm for a stream (`docs/elements/specs/E207-domain-separator-SPEC.md:96-98`),
where `DuplexUse` has `x-keystream` at 0, "a stream"
(`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:133`).
The design fixes each output length by its label (requirement 9's table,
`docs/arcs/parts/crypto-primitives-K4.md`, "the output length, fixed by the
label"), and its surface gives `squeeze` a count and §1 a stream of any
length. The product `squeeze` read past `L(u)` is therefore a read no label
names, and check 5's 512-byte read from a labelled `start` is one. Neither
ships until a revisit settles it: a `DigestUse` stream arm in `E207` on
`x-keystream`'s precedent, or the product `squeeze` bounded to `L(u)` with
the stream left to a later row. The product surface offers no unlabelled
read: `start` always absorbs a label, and the core is closed by `N91`.

**The status.** The `design-to-spec` run sets `blocked` where §2 finds the
code refusing the chosen shape and the design has not answered. The design has
answered: CP-80 and the re-audit state each refusal as a wait on a row with an
owner. `N54` and `N91` have no design, and the SPEC rests on what their rows
want, an importer names a kept type and only the defining module builds or
cases it; a module outside a named list that imports it is refused, and on
one property neither row states: the list names its importers by an identity
that is never `<root>` (above). Their open questions are the spelling, which
the steps write as "by `N54`'s form" and "by `N91`'s form", and `N54`'s
question 2, a kept def, which this SPEC asks nothing of. A design for either
that wants other semantics is a revisit trigger here. The SPEC audit is §7.

**Rests on no answer to `records/author-calls.md:825`.** Checks 1 and 6 hold
the module to SHAKE256's published bytes, `:673`'s rule, and no step claims a
collision bound. ⚑ *2026-11-23: `records/author-calls.md:825` is `ruled`, option (a). No step claims a collision bound still; where one is stated about this module, it reads as §10 item 6 gives it.*

**Residue found, outside this trigger.**

- **A name defined in two modules.** `start` and `end` are also `E244`'s
  entries in `crypto/keyak` (`E244` SPEC `:35-37`), and `E244` step 5 imports
  this module's `derive`, so one blob holds both; `finish` is also defined at
  `lib/surface/data.chiral:168`. Probe at the SPEC audit, `dc4504ae`: one
  module defining `start` under a root compiles and exits 4; two modules each
  defining `start`, or each `sp-end`, both imported by one root, fail at the
  label stage, "duplicate label (an object def collides with the linked
  runtime): start" (`lib/lowering/compile-emit.chiral:465`). `E331` scopes
  names at load and leaves the label stage's one-name rule standing. The
  clash is owed: which side renames is not this SPEC's alone, and this SPEC
  assumes neither side moves. Every step that lands a clashing name waits on
  that answer. ⚑ *Read "the loader refuses a second definition of one name
  (`lib/evidence/blob-owner.chiral:26-27`)" until the SPEC audit; the refusal
  is the emitter's.* ⚑ *2026-11-22, CP-91: answered for `start`, which the sponge renames `initialize` (CP-88), and for `finish`, renamed `pad-tail` (probe 5, §8 item 2); `end` waits on `records/author-calls.md:831`.*
- **An outside gate's reach to the root.** `E217`'s row 1b compares
  `seam-name-of` with the unlabelled sponge over `01 01 C0 || m`
  (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:217-225`,
  `docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:255`). This SPEC takes the one route that file names (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:114`):
  check 6 is `K23`'s row (the gate table above), run in this gate, so no
  outside fixture needs the root, and `N91`'s list for
  `crypto/keccak-sponge-core` admits `crypto/keccak-sponge` and this gate's
  fixture alone. `E217`'s row 1b reads check 6's verdict at `g-seam-name` by
  name, the form `docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:221-222` states. ⚑ *Until 2026-11-22, CP-91, this cited that file's lines 187-193, 223 and 192 and read "the second of the two routes"; its rewrite and audit moved them.* A list naming `E217`'s fixture as well is
  the other route, which this SPEC does not offer: every admitted importer
  is one more place the label can be skipped.
- The free-length read above, owed as a revisit of `E207` or of this SPEC. ⚑ *2026-11-22: the stream question is settled by `docs/elements/specs/E207-domain-separator-SPEC.md:558` and its §7: no product stream label is owed, the product `squeeze` is bounded to `L(u)` (the second option at `:413-415`), and check 5's 512-byte read is a gate's read. Writing that bound into `squeeze` and moving check 5's route (from the core's root, or by revisit of `docs/arcs/parts/crypto-primitives-K4.md:297`) is owed by revisit of this SPEC; the text here is unchanged.*
- §2's harness rows are superseded by the harness above.
  ⚑ *The residue line on `docs/translations/keccak-sponge.md:264` is closed:
  the translation reads `lib/crypto/chacha.chiral:19`.*

**Prior art.** The core-beneath-entries split is `K19`'s and `E244`'s in this
tree. A module exporting to named modules alone is Java's qualified export,
`exports p to m`, and Rust's `pub(in path)`; Haskell 2010's type exported
without constructors stands at `docs/arcs/enforcement-arc.md:608`. All three
are from memory and unpinned; no query ran. They are owed research for
`N54`'s and `N91`'s designs.

**Owed outside this file.** A consumer note on `N91`: the core's list admits
`crypto/keccak-sponge` and this gate's fixture by an identity that is never
`<root>`, and no other gate's fixture. ⚑ *CP-91: `N91` carries the door and its forms (a) and (b) (`docs/arcs/enforcement-arc.md:1698`).* A consumer note on `N54`: E206 asks for
kept constructors only. The name clash with `E244` and with
`lib/surface/data.chiral:168`. ⚑ *CP-91: settled but for `end`, `records/author-calls.md:831`.* The stream question, to `E207`'s owner or a
revisit here. `E216`'s SPEC: the import direction between `crypto/keyix` and
this module. ⚑ *CP-91, superseded: settled by `docs/arcs/parts/crypto-primitives-K35.md` §7 item 2, `keyix` imports the sponge.* `E217`: row 1b reads check 6's verdict. The orchestrator's
clerical items stand as listed in CP-87.

## 7. SPEC audit, 2026-11-22

`pipeline-audit` at SPEC level, bundle `pack.py E206 --audit spec`, read in
the working tree at `dc4504ae`. **Verdict: PASS after 15 fixes.** Lines 1 to
246 keep their numbers; each fix there is a ⚑ appended inside its line (`:73`,
`:76`, `:77`, `:122`, `:224`). §6 is edited in place; no file cites a §6 line.

**The charter.**

1. **Citation truth.** The design's lines resolve (`K4.md:91`, `:146-149`,
   `:184`, `:190`, `:206-214`, `:218`, `:243-251`, `:272-277`, `:288-299`,
   `:303-304`, `:318`, `:341-348`, `:358`, `:436`, `:469-473`), as do the
   rulings (`records/author-calls.md:549`, `:626`, `:628`, `:639`, `:668`,
   `:670`, `:673`, `:675`, `:698`, `:732`, `:825`), `N53`, `N54` and `N91` at
   `docs/arcs/enforcement-arc.md:607`, `:608`, `:1698`, `E331` `:20-22`,
   `E244` `:29-37`, `E207` `:56`, `:96-105`, `:154`, `:201-202`, `E212`
   `:32-34`, `:126-127`, `E205` `:200`, `E251` `:18`, `E208` `:995-1000`,
   `lib/module/loader.chiral:739-740`, `K19.md:248` and CP-80 at
   `records/crypto-primitives.md:733`. Drift: `lib/lowering/x64/mach.chiral:517`
   carries no cell size, the layout is `:416-418` (FIX 10); the name-clash
   refusal is the emitter's, `lib/lowering/compile-emit.chiral:465`, not the
   loader's (FIX 9); §6 cited an agent-tier file for the `blocked` rule (FIX
   11); the residue on `docs/translations/keccak-sponge.md:264` was already
   closed in the translation (FIX 12).
2. **Code-forces honesty.** Re-run at `dc4504ae`: R1a refused, "function
   parameter of a linear type at quantity omega"; R1b refused, "linear binder
   usage mismatch"; R1c exit 4; R1d, every quantity-1 field at ω, exit 8; the
   nullary root taken twice, exit 8. `E242` holds the state rows and check
   7a's mutant convicts. Two properties the SPEC leaned on did not hold as
   stated. A root has no module key, so a list naming "fixture roots" names
   `<root>` and admits every root (`E331` SPEC `:60`); the SPEC now states
   the list condition as owed to `N91` and adds 7e's row and mutant (FIX 1).
   Two modules defining one name fail at the label stage, and `finish` is
   also `lib/surface/data.chiral:168`'s (FIX 9). The padding constants agree
   with the pinned sources through the translation: rate 136 B for capacity
   512, suffix `1111` read least significant first as `0x1F`, the last pad
   bit `0x80` in byte 135, both in one byte as `0x9F` at 135 B
   (`docs/translations/keccak-sponge.md:120`, `:123`, `:243`, `:336-337`,
   `:376-381`).
3. **Plan sizing.** Step 1 landed the product records and forwarding entries
   with no gate row reaching them; they move to step 3 with `start` (FIX 5).
   Step 2 rests on step 3; the build order 1, 3, 2, 4, 5 is stated (FIX 6).
   The squeeze's result records were unnamed and the core's must export its
   constructor for the sponge module to case it (FIX 5). Guarantee-line names
   are unique blob-wide (FIX 8). Step 5 rests on an import cycle, `keyix`
   calling `derive` and `derive` taking `keyix`'s `Node`, now a named wait on
   `E216`'s SPEC (FIX 14). ⚑ *Superseded 2026-11-22 by CP-91: no cycle, `derive` is over `Bytes` (§8 item 1).* Every step touching `lib/` states the closure
   count; none is in the compiler's closure.
4. **Gate soundness.** The harness was `crypto.sh`'s shell form, which
   `:698` and `E208` retire; restated as `E208`'s native judge reading the
   pin through `E248`, with PRB-118's file route for 262 KB of hex, and step 1
   now waits on `E248` steps 1 and 4 (FIX 2, FIX 15). Each sponge boundary now
   has a row and a mutant: the empty message and the exactly-full block
   (check 3 at 0 and 136 B, mutant: no padding block on an empty tail), the
   multi-block absorb (check 1 past 136 B, mutant: no permutation between
   blocks), the squeeze past one block (check 1's 512-byte reads, mutant: no
   permutation between reads), and two bit-order mutants, `0x01` for `0x80`
   and `0xF8` for `0x1F` (FIX 3). Check 6 is `K23`'s row with literal label
   bytes, so an encoder fault is convicted (FIX 4). 7c's mutant made the
   module unloadable as written; it is now one edit over three sites (FIX 7).
   The free-length read past `L(u)` has no `E207` label, and check 5's
   512-byte read from a labelled `start` is one; both wait on an owed revisit
   (FIX 13).
5. **Residue.** Every `E#` named is minted: `E205`, `E207`, `E208`, `E212`,
   `E214`, `E216`, `E217`, `E219`, `E242`, `E244`, `E245`, `E248`, `E250`,
   `E251`, `E252`, `E331`, `E176`. `N54` and `N91` are rows, unminted, and
   named as such.

**Point by point against the brief.** The wrapper stops a product caller once
`N53`, `N54` and `N91` land, given `N91`'s list never admits `<root>`: the
product sees only the sponge module's names (`E331`, no `carry`), cannot
build or case `ShakeAbs` or `ShakeSqz` (`N54`), and cannot import the core
(`N91`). A forged `KeccakSt` through `crypto/keccak-p`'s exported
constructor wraps into nothing, since `ShakeAbsCore`'s constructor is kept.
`E214`'s `nil` line is right through step 4; at step 5 `derive` takes and
yields a key and the line must carry arms, which `E214`'s census does not
cross-check, so step 5 moves C6's pin itself. ⚑ *Superseded 2026-11-22 by CP-91: `derive` is over `Bytes`, the line stays `nil` and the pin does not move (§8 item 1).* `records/author-calls.md:825`
is not answered and no step rests on it. ⚑ *2026-11-23: ruled (a) since, and no step rests on it still (§10 item 6).* Design question 17 stays open to
the author's veto (`K4.md:469-473`); this SPEC is written to it.

**Prior art.** As §6 states: Java's qualified export and Rust's `pub(in
path)` for a named importer list, Haskell 2010's abstract export for kept
constructors, all from memory and unpinned, owed research for `N54`'s and
`N91`'s designs. No query ran in this audit.

**FLAGs (author tier).** None blocking. Question 17's veto stands open as the
design states.

**Owed outside this file.** §6 "Owed outside this file". Next step: none
until the memopts track finishes; then step 1, once `E205` steps 2 to 5,
`E245`, `E250`, `E251`, `E248` step 4, `N53`, `N54`, `N91` and `E214` step 1
have landed. ⚑ *2026-11-23, CP-106: the first step is step 0, once `E214` step 1a, `N53` and `N54` have landed; step 1's `E214` wait reads step 1a, and step 1 also waits on step 0 (§10 item 4).*

## 8. Revisit, 2026-11-22: against CP-88, CP-89, CP-90 and `N91`'s door

The trigger is four findings made after §7's audit, each read at its source.
CP-89 and CP-90 (`records/crypto-primitives.md:814-830`) carry the
derivation design's import direction, `docs/arcs/parts/crypto-primitives-K35.md`
§7 item 2 (`docs/arcs/parts/crypto-primitives-K35.md:364-402`), which its
DESIGN re-audit passed after 19 fixes
(`docs/arcs/parts/crypto-primitives-K35.md:699-781`). CP-88
(`records/crypto-primitives.md:805-812`) carries the duplex SPEC's ruling on
`start` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:806-833`),
re-audited PASS (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:1008-1015`),
and that re-audit's fixture door
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:928-949`,
`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:1057-1061`),
which `enforcement/N91` now carries (`docs/arcs/enforcement-arc.md:1698`).
The fourth is the `E217` SPEC's rewrite and audit, which moved lines §6
cites. Verdict **AMEND**, record CP-91. Shape A with Shape L and the two
modules stand. Lines 1 to 573 keep their numbers; each correction there is a
⚑ inside its line, and no citation into this file moves.

**1. `derive` is over bytes.** K35 §7 item 2 puts `Node`, `derive-node` and
`derive-key` in `crypto/keyix`, which imports `crypto/keccak-sponge`; the
sponge imports no `keyix`. Only `keyix` builds a child under `N54`, and a
byte view of a `Node` handed out of `keyix` would be a second reader where
`E214` step 5 counts one
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:264`,
`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:272-273`).
Step 5 is restated:

- `derive` takes a `DeriveUse` at ω, the parent's bytes and a context, both
  `Bytes`, and returns `derive-bits u / 8` bytes as `Bytes`, 32 B at every
  arm (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:128`). ⚑ *2026-11-23, CP-106: `derive` is `(-> (w u DeriveUse) Bytes32 Bytes Bytes32)`: the parent a `Bytes32`, the context `Bytes`, and the result a `Bytes32` built over `derive-bits u / 8` bytes, 32 B at every arm; "both `Bytes`" and "as `Bytes`" go (§10 item 2).*
  It starts from `sc-root` inside the product module and absorbs
  `enc-derive`, the parent's bytes, the context and the length in that order ⚑ *CP-106: the parent's bytes are its 32 B, read out of its `Bytes32` by a `case` on `b32` inside the defining module (§10 item 2).*
  in one block. The 103 B bound and its assertion stand as §6 states them. ⚑ *SPEC re-audit 2026-11-22, the input: the encoding is `K23`'s (§1's non-goals), and `K23` subsumes `K4`'s trailing length, "The label already carries the length, so `K4`'s trailing length field is subsumed and its 103 B bound reads as label and context together" (`docs/arcs/parts/crypto-primitives-K23.md:170-175`), as `K35`'s law writes `SHAKE256(enc(u) || k(p) || x)` (`docs/arcs/parts/crypto-primitives-K35.md:199-201`). Read: it absorbs `enc-derive`, the parent's 32 B and the context, in that order, in one block, and no trailing length; `derive-bits` fixes the read. This line, `:188` and `:360` carried `K4`'s length (`docs/arcs/parts/crypto-primitives-K4.md:145`) after `K23` subsumed it.* ⚑ *SPEC re-audit 2026-11-22, timing: the parent's bytes are secret and lengths are public. The label's, the parent's, the context's and the output's lengths decide every branch and index in `absorb`, `sc-finish`, `squeeze` and the bound's assertion; no branch or index in them reads a byte's value. The byte layer is `E251`'s, whose every branch reads positions alone (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:78`), and the permutation is `E205`'s named lanes, no index and no branch on data. **Claimed:** that source form. **Not claimed:** the emitted code. Nothing checks lowered or emitted code for timing today; `crypto-primitives/K54`, the constant-time primitive, is `designed` and `unminted` (`docs/arcs/crypto-primitives-arc.md:1205`), and the emitted derivation waits on it, a named limit until then, as `E244`'s compare is (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:765-772`).*
- It takes no key type and imports no `crypto/keyix`. It reads no `Secret`
  and calls no custody extern, so the custody probe of §2's row and step 5's
  first line leaves this SPEC; where `keyix` reads a root's bytes is
  `E214`'s and `KC17`'s. ⚑ *SPEC re-audit 2026-11-22, the parent's length: `K23`'s encoding is injective because the key is a fixed 32 B field before the context (`docs/arcs/parts/crypto-primitives-K23.md:170-175`: one context field sits last as it is, two or more take `encode_string` on all but the last). `K36`'s key type carried the 32 B; `Bytes` does not, and `Node`'s field is `Bytes` (`docs/arcs/parts/crypto-primitives-K35.md:361-362`), so a parent of 33 B and a context one byte shorter make the input of a 32 B parent and the longer context. How `derive` holds the 32 B (a refusal arm, a fixed-width parameter, or the parent framed under `K23`'s rule, each moving the surface `E216` calls) is owed to a revisit of `K35` §7 item 2 with this SPEC, and step 5 waits on it. When it lands, check 6 gains a row: a 31 B and a 33 B parent are refused, or framed so that they differ; mutant, the hold dropped, under which `derive` over a 33 B parent `p || c0` and context `c1…` equals `derive` over `p` and `c0 c1…`.* ⚑ *SPEC re-audit 2026-11-22, what holds the secret: nothing in this module's type keeps the parent's bytes secret. `derive` receives them as `Bytes`, so their secrecy inside `derive` rests on the caller, `keyix` choosing where a node's bytes go (`docs/arcs/parts/crypto-primitives-K35.md:398`), and on row 7f's three conditions keeping the sponge from storing or emitting them (`:374`).* ⚑ *2026-11-23, CP-106: the open form is answered by the typed parameter (`docs/arcs/parts/crypto-primitives-K35.md` §10 item 3, re-audited at §11 item 3). The parent is a `Bytes32`; a bare `Bytes` at that parameter fails to load (probe 2 of §10); every `Bytes32` is built by `bytes32-of` after its compare or by `derive` over its own 32 B read. No refusal arm sits in `derive` and nothing is framed. Step 5 no longer waits on the K35 revisit. The promised row is rows a to d and 7g (§10 item 3). `Bytes32` carries a width and no secrecy, so the note on what holds the secret stands with `Bytes32` read for `Bytes`.*
- `keccak-sponge-guar` stays `nil` through step 5: `Bytes` is no key and no
  indexed type (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263-267`),
  so the extent names no key and owes no exit pair. C6's pinned row for
  `crypto/keccak-sponge` stays `empty`, and step 5 moves no pin. ⚑ *SPEC re-audit 2026-11-22: confirmed under the census as written. It reads every `crypto/` extent; a def names a key only when a domain position holds `Key`, `Node` or an indexed type; `derive`'s domain is `DeriveUse`, `Bytes`, `Bytes`, so it names none, the extent declares no indexed output, and its one `(List KeyGuar)` def prints `empty` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:260-280`). C6's verdict waits on PRB-235 (`:374`).* ⚑ *2026-11-23, CP-106: the domain reads `DeriveUse`, `Bytes32`, `Bytes`. `Bytes32` is a `data` with no `KeyIx` parameter, so it is neither key nor indexed type (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263-265`); `keccak-sponge-guar` stays `nil` and C6 reads `empty`.*
- The wait on `E216`'s SPEC for the import direction is dropped. Step 5
  rests on steps 1 to 3; `E207`'s `DeriveUse`, `enc-derive` and
  `derive-bits`; `E212` step 1; and `E216`'s design for the context's
  length, which K35 §7 item 3 leaves at 98 B
  (`docs/arcs/parts/crypto-primitives-K35.md:404-418`).
- Check 6's derivation rows run in the fixture over literal parent bytes and
  contexts, against `sc-root` over the literal label bytes, the parent's
  bytes, the context and the length; the fixture imports no `keyix`. ⚑ *SPEC re-audit: no trailing length (the ⚑ at `:609`); the expected side is `sc-root` over the literal label bytes, the 32 B parent and the context.* ⚑ *2026-11-23, CP-106: the fixture builds its literal parents through `bytes32-of` and reads results through `b32-bytes`; row a (compare dropped) lands at step 0; rows b (squeeze 31 B and 33 B), c (parameter widened to `Bytes`) and d (a third def from `Bytes` to `Bytes32`) at step 5 (§10 item 3).* The
  mutant is §6's, `derive` leaving the label unabsorbed. If `E207` takes
  CP-90's `d-ratchet p`, "each `DeriveUse` arm" covers it.
- What the K35 re-audit leans on in this SPEC
  (`docs/arcs/parts/crypto-primitives-K35.md:398`,
  `docs/arcs/parts/crypto-primitives-K35.md:753`): no census line keeps the
  sponge from retaining the bytes it is handed. What does is the sponge
  module being `(cat A)`, so E161's fence refuses a crossing it binds; its
  imports fixed at `prelude/prelude`, `crypto/keccak-sponge-core`,
  `crypto/domain` and `crypto/keyguar`; and its defs returning values and
  holding no state. Step 5 carries the three as conditions: a step that adds
  an import, a crossing or held state to either sponge module is a revisit
  trigger for K35 §7. ⚑ *SPEC re-audit 2026-11-22: a trigger is a procedure and reddens nothing. Row 7f (`:374`) holds the three: the import lines of both modules pinned, every module of the closure `(cat A)`, and held state carried by the second; each with a mutant. The parent's bytes reach the core and, through it, `crypto/keccak-state` and `crypto/keccak-p`, so the conditions are the closure's and not the sponge module's alone.*

The old text stays, each line marked ⚑ superseded: `:72`, `:98`, `:184`,
`:189`, `:198`, `:343`, `:348`, `:360`, `:374`, `:479`, `:528`, `:558`. This
rests on K35 §7 as it stands today. Its DESIGN re-audit attacked this point,
whether `keyix` handing a parent's raw bytes to a function in another module
is a second reader under `E214`'s census, and passed it: the hand-off is
neither a reader nor an exit as the census is written
(`docs/arcs/parts/crypto-primitives-K35.md:753`). What could move it again is
a revisit of K35 §7 against that census, or `KC17`'s carrier gaining a label,
under which `E336`'s V3 reaches a body that stores the bytes
(`docs/arcs/parts/crypto-primitives-K35.md:398`).

**2. The names.** Probes at `9469e0a5`, each a root in this run's scratch
resolved over scratch modules then `lib:prog` and compiled by
`bin/chirality-bin`.

- **`start` becomes `initialize`.** CP-88 settles that the duplex keeps
  `start`, Keyak's StartEngine (KEYAKV2:173, KEYAKV2:675), and the sponge
  renames. The sponge's published steps are Padding, Initialization, the
  absorbing phase and the squeezing phase (KECCAKSUM:201, KECCAKSUM:206,
  KECCAKSUM:209, KECCAKSUM:214). The step `start` performs is
  Initialization, `S[x,y] = 0` (KECCAKSUM:207), the root state of
  KECCAKREF:222, with the label's encoding absorbed as the message's first
  bytes under `records/author-calls.md:673`. `initialize` is that word as a
  verb, whole under rule 5 of `records/author-calls.md:121`, and names no
  module under its rule 1. No def, extern or constructor carries it in
  `lib/`, `prog/`, `tools/test/`, `docs/elements/specs/` or `docs/arcs/`
  (grep). Probe 6, a module defining `initialize` beside `surface/data`
  under one root, exits 4. `init` is taken at
  `prog/demo/tomodachi.chiral:112`.
- **`finish` clashes, and becomes `pad-tail`.** Probe 5, a root importing
  `surface/data` and a module defining `finish`, fails at the label stage,
  "duplicate label (an object def collides with the linked runtime):
  finish"; probe 4, the same root with `surface/data` alone, exits 3; probe
  2, two scratch modules each defining `finish`, fails the same way, and
  probe 1, one of them alone, exits 4. Any blob holding the sponge and the
  compiler's surface fails, a loader or judge that hashes among them. The
  published word for the step is Padding (KECCAKSUM:201, `pad10*1` at
  KECCAKREF:144). Bare `pad` is spoken for: `E354`'s decoder answers `pad`
  (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:74`),
  and probe 7, a constructor `pad` in one module and a def `pad` in another
  under one root, fails at load, "pad checked against a non-data type".
  `pad-tail` adds the one word the step needs: it pads the absorbed tail,
  empty or partial, and permutes into the squeezing phase (SPONGEFUNCS:369).
  It is grep-clean in the same five places. It takes a state, exports no
  padding rule and takes no padding argument, so translation row 4 holds
  (`docs/translations/keccak-sponge.md:260`). The core's `sc-finish` clashes
  with nothing and keeps its name.
- **`end` keeps its spelling and waits.** `records/author-calls.md:831` is
  `unreviewed`, held for the author. Step 3 defines the product `end` and
  step 2's `digest` calls it, so both wait on `:831` ⚑ *read `records/author-calls.md:831`* for its name. The
  core's `sc-end` clashes with nothing. Step 5's `derive` runs over the
  core's defs from `sc-root` and calls no product `end`.

Applied in place at `:34`, `:73`, `:139`, `:142`, `:146`, `:155-156`,
`:161`, `:163-165`, `:176`, `:213`, `:346`, `:349`, `:358`, `:366-369`,
`:400`, `:449`, `:477`. Where §1, §2, §6 and §7 name the entries in prose,
at `:17`, `:69`, `:106`, `:272`, `:309`, `:412`, `:416`, `:436-443`, `:514`,
`:522` and `:543`, they name them as they stood when written: read
`initialize` for `start` and `pad-tail` for `finish`. ⚑ *SPEC re-audit: and `:287`, where "finish" names the core's body, read `sc-finish`.*

**3. The fixture is a door.** `E244`'s re-audit found that a fixture module
on a core's importer list exports every def it holds, its core calls among
them, so a module importing the fixture reaches the core through it and
passes both `N91`'s list and `N53`'s scope; and that a list on the fixture
module itself admits every `<root>`. §6 at `:304-318` named that keyed
fixture module as the fallback. Restated in `E244`'s form
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:905-949`):

- **The list.** `crypto/keccak-sponge-core` lists `crypto/keccak-sponge` and
  one gate identity, never `<root>`. Under `N91`'s form (a), roots get an
  identity: the list names the gate's fixture roots under
  `tools/test/samples/e206/` by it, and no fixture module exists. Under form
  (b), a key under `tools/test/samples/` is refused at load from any search
  path but a gate's: the list names one keyed fixture module under
  `tools/test/samples/e206/`, the fixture roots import it and reach the core
  only through its defs, and the front end resolves it with the samples
  directory on the search path.
- **A door until then.** Until `N91`'s design gives (a) or (b), a module
  importing the fixture module reaches `sc-root` and every core def, the
  unlabelled root among them, and nothing refuses it. The fixture's key
  resolves only on the gate's search path, which is how the front end
  resolves and refuses nothing. ⚑ *SPEC re-audit 2026-11-22, the distinguisher: "from any search path but a gate's" names nothing the loader holds. The provider resolves keys to bytes and the compiler is pure, `Str` to ELF, and never sees a file or a search path (`bin/chirality-resolve.sh:5-8`); the key is the root-relative path (`:24-32` there), so a module under `tools/test/samples/e206/` gets one key whichever run put `tools/test/samples` on the path, and a gate run hands the loader nothing a product run cannot. Form (b) is unbuildable as stated. Form (a) owes the same thing: a root identity written in source is claimable by any root that writes it. `N91`'s design owes the distinguisher, something outside the module text a product build cannot supply; the tree's nearest unbuilt candidate is the check kind, "Gate fixtures and samples are checks" (`docs/decisions/decision-program-kinds.md:42-43`). If the identity is told by an in-band marker, PRB-235 reaches it, and `records/author-calls.md:830` bears on it too.*
- **What waits.** Step 1, which lands the core, its list and the fixture,
  waits on `N91`'s design giving (a) or (b), beside the list condition at
  `:304-318`. Step 4's check 7e rows wait on the same.
- **Under (b).** Check 7e gains a fourth negative: a product root built
  outside a gate with the samples directory on its search path, importing
  the keyed fixture module, refused at load. A root on the bare product path
  fails to resolve the key, which refuses nothing, so it cannot stand for
  this row. Mutant: the refusal of a samples key dropped, under which that
  root loads. ⚑ *SPEC re-audit: the row runs inside this gate, so "built outside a gate" is whatever `N91`'s distinguisher says a product build is (the ⚑ at `:720`); the row has no form until that design gives one, and under (a) the third negative's "a root outside the fixture" waits on the same.*
- **Under (a).** The fixture module goes, the list names the fixture roots,
  and the third negative, a root outside the fixture importing the core,
  covers the case with its mutant as written.

Applied in place at `:318`, `:327`, `:356`, `:373`, `:475`.

**4. Cites re-pointed.** `:452-458` cited `E217` lines its rewrite and audit
moved. Row 1b's statement is now
`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:217-225` and its
gate row `docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:255`.
That file names one route, this SPEC's, and offers no other
(`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:114`); reading
check 6 by name is stated at
`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:221-222`.
Re-pointed in place. The name agrees: `E217` reads "`E206`'s check 6 at
`g-seam-name`" (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:219-222`,
`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:255`), and this
SPEC's check 6 is §4's row 6 and §6's row 6, whose `g-seam-name` arm is
`digest` against `sc-root` over the literal `01 01 C0` and the input (`:368`).

**Rests on no answer to `records/author-calls.md:825`.** No line here claims
a collision bound. ⚑ *2026-11-23: `records/author-calls.md:825` ruled (a); §10 item 6.*

**Prior art.** The derivation shape is ring's `hkdf::Prk` and libsodium's
`crypto_kdf_derive_from_key`, where the caller's own type holds the key
bytes and the expansion is a byte function, as K35 records; from memory,
unpinned. XKCP's hash interface spells its steps `Keccak_HashInitialize`,
`Keccak_HashUpdate`, `Keccak_HashFinal` and `Keccak_HashSqueeze`, from
memory, unpinned, no query run; the choice rests on the pinned KECCAKSUM:206.
The importer list is Java's qualified export and Rust's `pub(in path)`, as
§6 records, unpinned. All three owed as research rows.

**Owed outside this file.**

- `docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:81`,
  `docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:192`
  and `docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:328`
  state `derive` taking `keyix`'s `Node` and waiting on `E216`'s SPEC; after
  item 1 they read `derive` over `Bytes`, with no such wait.
- `docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:205` names
  this SPEC's `start`.
- `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:831-832`:
  step 5's wait on this SPEC's rename is discharged; it waits on `:831`
  alone. ⚑ *SPEC re-audit 2026-11-22: `:831` is `records/author-calls.md:831`. The first three items are already discharged in their files: `E215` `:81`, `:192` and `:328` carry CP-91 marks, `E217` `:205` reads `initialize`, and `E244` `:831-832` waits on `records/author-calls.md:831` alone.*
- `records/author-calls.md:831`, held for the author; steps 2 and 3 wait on
  it.
- `N91`'s design: the door's form (a) or (b), with `E206` a consumer,
  already carried at `docs/arcs/enforcement-arc.md:1698`.

**The status.** `draft`, until a bounded SPEC re-audit of this section and
the ⚑ lines it names: `:6`, `:34`, `:72-73`, `:98`, `:139-165`, `:176`,
`:184-198`, `:213`, `:318`, `:327`, `:343-349`, `:356-374`, `:400`, `:449`,
`:452-458`, `:475-479`, `:528`, `:558`.

## 9. SPEC re-audit, 2026-11-22 (bounded)

`pipeline-audit` at SPEC level, bounded to §8 and the lines `:780-782`
name, and any line they make false. Bundle `pack.py E206 --audit spec`,
read in the working tree at `3eb979a6`. **Verdict: PASS after 17 fixes.**
No author-tier FLAG blocks. Lines 1 to 782 keep their numbers; every fix
is a ⚑ inside its line, at `:139`, `:142`, `:213`, `:356`, `:366`, `:374`,
`:609`, `:613`, `:617`, `:625`, `:637`, `:688`, `:696`, `:720`, `:729`
and `:773`. No cited line moves.

**The charter.**

1. **Citation truth.** These resolve as §8 states them: K35 `:364-402`,
   `:398`, `:404-417`, `:699-781`, `:753`; CP-88 to CP-90 at
   `records/crypto-primitives.md:805-831`; `E244` `:807-833`, `:905-949`,
   `:1008-1015`, `:1057-1061`; `E214` `:263-267`, `:272-273`; `E212`
   `:128`; `E354` `:74` (`pad` is a decoder answer); the translation's row 4
   at `:260`; `records/author-calls.md:121` rules 1 and 5; `init` at
   `prog/demo/tomodachi.chiral:112`; KECCAKSUM:201, :206, :207, :209, :214,
   KECCAKREF:144, :222 and SPONGEFUNCS:369 in their pins. `E217`
   `:217-225` is row 1b, `:255` its gate row, `:114` names this SPEC's
   route and no other, `:221-222` reads check 6 by name, and the name agrees
   with §4's and §6's row 6 at `g-seam-name`. Two bare `:831` cites into
   `records/author-calls.md` gain their path (`:688`, `:773`). Every other
   bare cite in §8 is into this file. No probe is named `P` and a digit.
2. **Code-forces honesty.** Probe 5 re-run from copies in this run's
   scratch at `3eb979a6`: a root importing `surface/data` and a module
   defining `finish` fails at the label stage, "duplicate label (an object
   def collides with the linked runtime): finish"; probe 6 (`initialize`
   beside `surface/data`) exits 4; a new twin, `pad-tail` beside
   `surface/data`, exits 5. `initialize`, `pad-tail` and every other
   top-level name §6 and §8 give (`absorb`, `squeeze`, `digest`, `derive`,
   the `sc-` defs, the six records, both guarantee lines) are defined
   nowhere in `lib/`, `prog/` or `tools/test/`; `end` occurs there only as
   local `let` binders. Three claims did not hold as written:
   - **The derivation's input.** §8 kept `K4`'s trailing length, which
     `K23`, the encoding's owner, subsumes into the label
     (`docs/arcs/parts/crypto-primitives-K23.md:170-175`); `K35`'s law agrees.
     FIX at `:609` and `:625`.
   - **The parent's 32 B.** `K23`'s input is injective because the key is a
     fixed 32 B field; `Bytes` does not carry it. How `derive` holds it is a
     surface choice `E216` calls, owed to a revisit of K35 §7 item 2, and
     step 5 waits on it; the row and mutant are written for when it lands
     (`:613`). ⚑ *2026-11-23: discharged by CP-104 (`docs/arcs/parts/crypto-primitives-K35.md` §10, re-audited at its §11): the parent's type carries the 32 B, and this SPEC's form is §10.*
   - **Form (b).** The loader never sees a search path
     (`bin/chirality-resolve.sh:5-8`), so "refused from any search path but a
     gate's" has no input to read, and (a)'s root identity has the same gap.
     `N91`'s design owes the distinguisher (`:720`, `:729`).
3. **Plan sizing.** Since the SPEC audit, step 1 lands the core alone, so
   its bodies are `sc-finish` and `sc-end`, and step 1 does not wait on
   `records/author-calls.md:831` (`:139`, `:142`). Steps 2 and 3 name that
   wait (`:156`, `:163`, `:358`, `:688`); step 4's rows run on step 3's
   product records and wait through it; step 5 calls no product `end`.
   The build order 1, 3, 2, 4, 5 (`:400-401`) is unchanged.
4. **Gate soundness.**
   - **K35's three conditions had no row.** §8 made them a revisit trigger,
     which reddens nothing. Row 7f (`:374`) pins both modules' import lines
     and requires `(cat A)` on every module of the closure, with a mutant
     for each; held state is carried by the second (`:637`).
   - **A rename slipped onto a gate row.** The empty-tail padding mutant
     named the product `pad-tail`, which checks 1 to 3 never reach; it edits
     `sc-finish` (`:366`).
   - **C6 reads `bo-read`.** It inherits PRB-235 and waits on
     `records/author-calls.md:830` (`:374`). No other row reads extents: 7d
     and 7e are load refusals.
   - **Unchanged by §8:** rate 136, `0x1F`, `0x80`, `0x9F` at 135 B; the
     rows at 0, 134, 135 and 136 B; multi-block and the squeeze past a block;
     the `0x01` and `0xF8` bit-order mutants; the native judge over `E248`'s
     `pin-open`; check 6 as `K23`'s row with literal label bytes.
5. **Residue.** Every `E#` named is minted. `N53` is `E331`; `N54`, `N91`
   and `K54` are unminted rows, named as such.

**The brief, point by point.**

1. **`derive` key-free.** It holds as `E214`'s census is written: the
   census reads every `crypto/` extent, `derive`'s domain holds no key and
   no indexed type, and the extent prints `empty` (`:617`). The three
   conditions:
   - `(cat A)` with no crossing: held by row 7f (ii), over the whole
     closure, because the parent's bytes reach the core, `crypto/keccak-state`
     and `crypto/keccak-p`, and E161's fence is per module
     (`lib/module/loader.chiral:266-273`).
   - imports fixed: held by row 7f (i), for both modules.
   - no held state: carried by 7f (ii). Without a crossing a module has no
     cell that outlives a call. Prelude's externs are all `->`, and a
     nullary def is a fresh value at each reference.
   No step adds a crossing, an import beyond the pinned sets, or a cached
   value. The secrecy of the parent's bytes inside `derive` rests on the
   caller and on 7f, and on nothing in this module's type (`:613`).
2. **Timing.** Lengths are public and decide every branch and index. No
   branch reads a byte's value: `E251`'s branches read positions alone.
   Claimed: the source form. The emitted code waits on `K54` (`:609`).
3. **Names.** Consistent after the fixes at `:139`, `:142`, `:213`,
   `:356`, `:366` and `:696`. Every bare `start` or `finish` left is in a ⚑
   note, a quotation, the probe text, or a prose line §8 lists.
4. **The fixture door.** (b) as stated is unbuildable. Nothing the loader
   receives tells a gate run from a product run, and `N91`'s design owes the
   distinguisher (`:720`). Steps 1 and 4 already wait on `N91`'s design.
5. **Citations.** As charter item 1.
6. **Consistency.** As charter item 4, last bullet. The one slip was the
   mutant at `:366`.
7. **Waits.** As stated in the SPEC, plus three:
   - C6 on PRB-235 (`records/author-calls.md:830`);
   - step 5 on the parent's 32 B hold; ⚑ *discharged 2026-11-23, CP-106 (§10).*
   - step 1 off `records/author-calls.md:831`.
   No step rests on `records/author-calls.md:825`.

**Prior art.** The fixed-width-field-then-framed-tail encoding is SP
800-185's `encode_string` (AUSP800185:479, pinned through `K23`). Constant
time by form is `K54`'s first mechanism as the arc states it. The
qualified-export precedents stay as §6 records them: from memory,
unpinned, and owed. No query ran in this audit.

**FLAGs (author tier).** None blocking. Question 17's veto and
`records/author-calls.md:831` stay with the author, unanswered here.

**Owed outside this file.**
- **`E216`'s SPEC** (in flight): its T2 pinned bytes and its drift note
  (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:86`,
  `:196-197`) read the sponge's input with a trailing length. They follow
  `:609`.
- **A revisit of K35 §7 item 2 with this SPEC:** how `derive` holds the
  parent's 32 B. ⚑ *Run as `docs/arcs/parts/crypto-primitives-K35.md` §10 and §11 (CP-104); this SPEC's side is CP-106, §10.*
- **`N91`'s design:** the distinguisher between a gate run and a product
  run, under (a) and under (b).

## 10. Revisit, 2026-11-23: the parent's width, against K35 §10 and §11 (CP-106)

The trigger is `docs/arcs/parts/crypto-primitives-K35.md` §10
(`docs/arcs/parts/crypto-primitives-K35.md:783-947`, CP-104) and its bounded
DESIGN re-audit §11 (`docs/arcs/parts/crypto-primitives-K35.md:949-1115`,
PASS after eight fixes), whose list of lines owed
(`docs/arcs/parts/crypto-primitives-K35.md:1060-1073`) supersedes §10 item
8's. They decide that the parent a derivation takes carries its 32 B in its
type, a record in this SPEC's product module. Taken in the same run, since it
reaches the same lines: `records/author-calls.md:825`, now `ruled` (a).
Verdict **AMEND**, record CP-106. Shape A with Shape L, the two modules and
the key-free `derive` stand; the product module gains one record, one sum, two
defs and a first commit, and `derive`'s signature changes. Lines 1 to 908
keep their numbers; each correction there is a ⚑ inside its line, at
`docs/elements/specs/E206-keccak-sponge-SPEC.md:6`, `:7`, `:34`, `:129`, `:134`, `:212`, `:213`, `:220`, `:349`,
`:356`, `:358`, `:360`, `:368`, `:372`, `:374`, `:401`, `:432`, `:559`,
`:573`, `:606`, `:608`, `:613`, `:617`, `:625`, `:751`, `:827`, `:887` and
`:906`.

**The probes.** Run by `bin/chirality run` at `6f995fd9`, 512 MB cap, from
copies in the session scratchpad's `e206-rev/`; probes 1, 2 and 5 are
`docs/arcs/parts/crypto-primitives-K35.md` §11's from `k35-reaudit/`, and
probes 6 to 8 are new.

| probe | form | result |
|---|---|---|
| 1 | `Bytes32`, `bytes32-of`, `b32-bytes`, `derive (-> (w d DU) Bytes32 Bytes Bytes32)` slicing 32 B; a 32 B and a 33 B input | exits 165: 32 from the derived result, 133 from the refused 33 B |
| 2 | probe 1's `derive` handed a bare 33 B `Bytes` as the parent | `load: type mismatch` |
| 5 | probe 1 with `derive` slicing 31 B | exits 164 |
| 6 | the parse alone over 31, 32 and 33 B, one bit per expected answer (`b32-len 31`, a 32 B `b32-ok`, `b32-len 33`) | exits 7, all three |
| 7 | probe 6 with the compare dropped, every input `b32-ok` | exits 2: only the 32 B answer holds |
| 8 | probe 1 with `derive` slicing 33 B | exits 166 |

Probes 5 and 8 convict row b's two mutants and probe 7 row a's. The step 0
declarations load and lower over `prelude/prelude` alone (probes 1 and 6), so
step 0 needs no permutation and no sponge.

**1. Step 0: `Bytes32` and its parse.** The sponge file's first commit.

- **Target:** new `lib/crypto/keccak-sponge.chiral`, `(module
  crypto/keccak-sponge (cat A) (alt upper))`, importing `prelude/prelude`
  and `crypto/keyguar` only; new `tools/test/keccak-sponge.sh`; new fixture
  under `tools/test/samples/e206/`, a root importing `crypto/keccak-sponge`;
  new judge `prog/gate-keccak-sponge.chiral`; one `run_phase 39` line in
  `tools/test/run-tests.sh`. The harness is §6's
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:376-398`), moved here
  from step 1; the pin read through `E248` stays step 1's. ⚑ *SPEC re-audit 2026-11-23: at step 0 the judge imports `evidence/gate-judge` and `evidence/expect` alone. `evidence/pin` is `E248` step 4, which lands after step 0 in the hash path's order (§11), so `evidence/pin` and `evidence/pin-text` join the judge's imports at step 1.*
- **Change:**
  ```
  (data Bytes32 () (b32 (bb Bytes)))                        ; b32 kept, N54's form
  (data B32Of () (b32-ok (v Bytes32)) (b32-len (got I64)))
  (def bytes32-of (-> Bytes B32Of) …)                       ; blen = 32 gives b32-ok, else b32-len got
  (def b32-bytes (-> Bytes32 Bytes) …)                      ; the reader
  ```
  and `keccak-sponge-guar`, a def typed `(List KeyGuar)` holding `nil`.
  Exported: `Bytes32` as a type, `B32Of` with both constructors, `bytes32-of`
  and `b32-bytes`. Kept: `b32`. The compare reads a public length. No other
  def builds `b32` until step 5's `derive`.
- **Gate rows:** row a and row 7g (item 3). C6's row for the product reads
  `empty` from this commit, entered by whichever of this step and `E214`
  step 5 lands second
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:626-627`).
  Row 7f (i)'s product pin is `prelude/prelude` and `crypto/keyguar`. ⚑ *SPEC re-audit 2026-11-23: row 7f's (i) and (ii) run on the product from this step, and neither of its written mutants can run here: `crypto/keyix` lands at `E214` step 1b, after step 0, so importing it fails to resolve and reddens the build and no row; and the core does not exist. Through step 2 the (i) mutant adds `crypto/domain` (`E207`, built before step 0, `(cat A)`) to the product's imports, red on (i) alone; from step 3, where `crypto/domain` enters the pin, it adds `crypto/keyix` as written. At step 0 the (ii) mutant makes the product's own coordinate `(cat B)` with an `=>` extern added, red on (ii) alone; from step 1 it edits the core as written. The two mutants keep their count.*
- **Rests on:** `E214` step 1a (`crypto/keyguar`, for `KeyGuar`); `N54` for
  `b32` kept; `N53` (`E331`) for the keep to reach later extents; `E208`,
  built, for the floor. The permutation, the state map and `N91` stay out
  of its waits, since the core does not exist yet.
- **Size:** S, about 12 module lines and 60 gate lines, unmeasured.
- **Why the order holds the keep from the first line.** This commit rests on
  `N54` and `N53`, so no commit holds a `Bytes32` with `b32` exported; `derive`
  (step 5 through step 1), `Key` (`E214` step 1b), `Node` (`E216` step 1) and
  `with-root` (`E214` step 2) each rest on `N54` already
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:356`,
  `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:174-175`,
  `docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:167`).

**2. `derive`, restated.** `(def derive (-> (w u DeriveUse) Bytes32 Bytes
Bytes32) …)`. It cases its parent on `b32` inside the defining module, starts
from `sc-root`, absorbs `enc-derive u`, the parent's 32 B and the context in
that order in one block, squeezes `derive-bits u / 8` bytes and wraps them in
`b32`. That read is 256 bits at every `DeriveUse` arm
(`docs/elements/specs/E207-domain-separator-SPEC.md:102-104`, C5;
`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:128`),
so the result is 32 B by row b and the arm table. The length check §8 left
owed (`docs/elements/specs/E206-keccak-sponge-SPEC.md:613`) stays unwritten,
soundly: every `Bytes32` comes from `bytes32-of` after its compare or from
`derive`, and by item 1 no commit holds `derive` with `b32` unkept, so a check
on the parent has no reachable fixture at any commit and no mutant dropping it
could be convicted (`docs/arcs/parts/crypto-primitives-K35.md:886`, §11 item
3). A new `DeriveUse` arm reading other than 256 bits breaks the result type
and is a revisit trigger here and for `E207`'s C5. Step 5 rests on steps 0 to
3, `E207`, `E212` step 1 and `E216`'s design for the context's length. The
guarantee line stays `nil` and C6 stays `empty`
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:617`).

**3. The rows.** Check 6 gains rows a to d, and check 7 gains row 7g.

| row | what it runs | lands at step | mutant | measured |
|---|---|---|---|---|
| a, the parse | `bytes32-of` over 32 B gives `b32-ok`, read back by `b32-bytes` at 32 B; over 31 B and 33 B gives `b32-len` naming 31 and 33 | 0 | the compare dropped, every input `b32-ok` | probe 6 against probe 7 |
| b, the result | `derive`'s result, read by `b32-bytes`, is 32 B at every `DeriveUse` arm and over each fixture parent and context | 5 | `derive` squeezing 31 B; `derive` squeezing 33 B | probes 5 and 8 against probe 1 |
| c, the parameter | a fixture handing a bare `Bytes` to `derive`'s parent fails to load | 5 | the parameter widened to `Bytes`, under which the fixture loads | probe 2 ⚑ *SPEC re-audit 2026-11-23: the mutant is one `edit` over two sites, the parameter typed `Bytes` and the `case` on `b32` dropped so the body reads the bytes bare, under which a 33 B parent loads and the result is 32 B, exit 32 (probe 10 of §11). The parameter alone edited fails the module itself, "load: case scrutinee has a non-data type" (probe 9 of §11), which fails every row and leaves this one reading refused. The row pins its diagnostic, "load: type mismatch", at the fixture's call.* |
| d, the builders | a signature walk over the sponge's extent finds exactly two defs whose result holds `Bytes32`, `bytes32-of` through `B32Of` and `derive` | 5 | a third def from `Bytes` to `Bytes32` | none run |
| 7g, the keep | an importer of the sponge builds `(b32 b)` and fails to load; so does a module later in the blob importing neither | 0 | `b32` exported, under which both load | none run; waits on `N54` and `N53` ⚑ *SPEC re-audit 2026-11-23: under the mutant the importer's build loads and the non-importer's does not. A module that imports neither sees no `b32` under `N53` whatever the module exports, so that half is `N53`'s refusal, holds under the mutant, and has no mutant in this SPEC; the importer half alone convicts `b32` exported. The mutant is spelled in `N54`'s form, which has no design, and the row is green only on `N54`: step 0 rests on `N54`, so neither lands before it (§11).* |

Row d reads the extent as `E214`'s census does, by signature, so a body
building `b32` inside another def is outside it, as bodies are outside the
census (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:315-317`);
row 7g convicts the keep that row d leaves to the loader. Read through
`bo-read`, row d inherits C6's wait on PRB-235
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:374`,
`records/author-calls.md:830`). Rows b to d and check 6's derivation rows
build their literal parents through `bytes32-of` and read results through
`b32-bytes`.

**Counts after this amendment.** Six steps, 0 to 5, built in the order 0, 1,
3, 2, 4, 5. Twenty-nine mutants: ten on checks 1 to 3
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:366`), two on checks 4 and 5
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:367`), three on check 6 (the label unabsorbed by
`initialize` and by `derive`, and `left-encode` low first, `docs/elements/specs/E206-keccak-sponge-SPEC.md:368`), eight on 7a to 7f, and the six above. Under `N91`'s form (b), 7e's
fourth negative adds one, thirty
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:724-729`).

**4. The hash path's order, against this SPEC's waits.** §11 states it at
`docs/arcs/parts/crypto-primitives-K35.md:991-993`: `E207`; `N53`, `N54`;
`E214` 1a; `E206` 0; `E214` 1b; `E216` 1; `E214` 2; `E205` 2 to 5, `E245`,
`E250`, `E251`, `N91`; `E206` 1, 2, 3, 4, 5; `E216` 2; `E214` 3 on.

| E206 step | what it rests on here | placed by §11 |
|---|---|---|
| 0 | `E214` 1a, `N53`, `N54`, `E208` built | yes |
| 1 | step 0; `E205` 2 to 5; `E245`; `E250` 2 and 3; `E251` with `E252` and `E176` under it; `E242` built; `N53`, `N54`, `N91` with its design giving form (a) or (b) and the gate-run distinguisher (`docs/elements/specs/E206-keccak-sponge-SPEC.md:720`); `E214` 1a; `E248` steps 1 and 4 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:356`) | all but `E248` steps 1 and 4 ⚑ *SPEC re-audit 2026-11-23: K35 §11 also lacks what `E205` step 2 rests on, its step 1N (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:164`), with `E247` steps 1 to 3 and `E248` steps 2 to 4 beneath it (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:162`); `E248` step 4 waits on its step 3 and step 3 on step 2 (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:128`, `:147`, `:211`). The order with every wait is this SPEC's §11.* |
| 3 | step 1; `E207`; the product `end`'s name, `records/author-calls.md:831`, `unreviewed` | the author call is absent |
| 2 | step 3; `E207`; `E212` step 1 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:357`); `records/author-calls.md:831` | placed before step 3; `E212` step 1 absent |
| 4 | steps 1 and 3; `E242`; `N53`, `N54`, `N91`; `E207` | yes |
| 5 | steps 0 to 3; `E207`; `E212` step 1; `E216`'s design | `E212` step 1 absent |

**Buildable as written: no, at two points.** ⚑ *SPEC re-audit 2026-11-23: at more points than two, and the repaired order below does not build either. It places `E248` 1 and 4 after `E205` 2 to 5, where `E205` step 2 waits on its step 1N and 1N on `E248` step 4; it lists `E248` 1 and 4 where step 4 waits on steps 2 and 3; and it leaves out `E205` 1N, `E247` 1 to 3, `E176` step 1 ahead of `E252` step 2 and `E250` step 3, `E243` ahead of `E214` 1a through `E214` step 0, and `E331`'s own base. The full order, every wait named, is §11's.* `E206` 1, 2, 3, 4, 5 puts step
2 before step 3, and step 2's `digest` runs over step 3's `initialize`
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:357`, `docs/elements/specs/E206-keccak-sponge-SPEC.md:400-401`). And three waits are missing from the sequence: `E248` steps 1 and 4
before step 1, `E212` step 1 before steps 2 and 5, and a ruling on
`records/author-calls.md:831` before steps 3 and 2. With those placed it
builds: `E207`; `N53`, `N54`; `E214` 1a; `E206` 0; `E214` 1b; `E216` 1;
`E214` 2; `E205` 2 to 5, `E245`, `E250`, `E251` (`E252`, `E176`), `N91`,
`E248` 1 and 4, `E212` 1; `E206` 1, 3, 2, 4, 5, with 3 and 2 after `:831`
rules; `E216` 2; `E214` 3 on. The step-0 placement itself holds: step 0
needs `keyguar` and nothing of `keyix`, and `E214` 1b and `E216` 1 need
`Bytes32` and nothing of Keccak.

One consequence for C6. In this order `E214`'s census (its step 5) lands
after every `E206` step, so C6's rows for both sponge extents enter at `E214`
step 5, the commit that lands second
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:626-627`);
the "re-runs `E214`'s phase and moves C6's pinned rows" of
`docs/elements/specs/E206-keccak-sponge-SPEC.md:356` acts only where the
census landed first.

**5. Row 7f (ii) and `keyguar`'s coordinate.** Row 7f (ii) requires `(cat
A)` on every module in either sponge module's resolved closure
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:374`). `prelude/prelude`
carries it (`lib/prelude/prelude.chiral:15`), as do `crypto/domain`
(`docs/elements/specs/E207-domain-separator-SPEC.md:91`), `crypto/keccak-p`
(`lib/crypto/keccak-p.chiral:14`) and `crypto/keccak-state`
(`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:18`).
`crypto/keyguar` is declared `(module crypto/keyguar)`
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:147`) and
sits in both closures, the core's since CP-87 and the product's from step 0.
So 7f (ii) reads red on its first run unless that module line gains `(cat A)
(alt upper)`. `keyguar` holds one data sum and one nullary def and binds no
crossing, so the coordinate costs it nothing; it is owed in `E214`'s SPEC.

**6. Collisions, against `records/author-calls.md:825` (a).** No line of this
SPEC states a bare "collision resistant" or "impossible" (grep for
`collision`, `collide`, `impossib` and `resistan`: the hits are the label
stage's "collides" at `docs/elements/specs/E206-keccak-sponge-SPEC.md:442`, `:670` and `:812`, and the "no step
claims a collision bound" lines at `docs/elements/specs/E206-keccak-sponge-SPEC.md:432` and `:751`). The SPEC
claims no bound, and checks 1 and 6 hold the module to SHAKE256's published
bytes. Under the ruling, with FD-253's corrections
(`records/findings.md:7002`), three claims of different kinds hold for what
this module computes:

- **A fact.** Keccak-p[1600, 24] maps no two states to one; `E249` gives its
  inverses (`docs/elements/catalog.md:680`). ⚑ *SPEC re-audit 2026-11-23: the fact is the published permutation's, each step invertible; `E249` is `audited` and unbuilt (`docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md:6`), so it is the tree's check of the fact once built and holds nothing today.*
- **A bound under one assumption.** SHAKE256 at `d` output bits has a
  collision strength of min(d/2, 256) bits (FIPS202:32), on the assumption
  that the permutation behaves as a random one, the model the checked proof
  works in (SHA3JASMIN:1356-1358). At this SPEC's three lengths: `g-commit`'s
  64 B, about 2^256 tries; `derive`'s 32 B, about 2^128; `g-seam-name`'s
  24 B, about 2^96 (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:126-128`).
  The ruling's "about 2^256" is the 64 B case. ⚑ *SPEC re-audit 2026-11-23: each of the three figures holds only under that assumption, and none is proven for the fixed permutation (SHA3JASMIN:1356-1358). The checked proof covers the sponge and SHA3-x; for SHAKE its authors "do not give the details" (SHA3JASMIN:1181), so SHAKE256's figure rests on the sponge theorem and FIPS 202's table and on no checked corollary, FD-253's first correction (`records/findings.md:7002`).*
- **Impossibility by construction.** It belongs to a store that compares on
  arrival and to a census over a closed set. This module is neither, and
  claims none.

The 33 B parent of `K23` §7 item 8 is a different thing: `p || c0` with
context `c1…` and `p` with `c0 c1…` are one input, so their outputs are equal
with certainty. That is a fact about the encoding, and `Bytes32` removes the
pair from what a caller can write; it is no hash collision and states no
bound.

**Prior art.** `docs/arcs/parts/crypto-primitives-K35.md` §10's pins carry
the width: Cryptol's `[n]` (HXCRYPTOL:31, :336-337) and Jasmin's sized arrays
(JASMINCCS:1336-1339) put a value's length in its type, and this tree's form
for a frozen byte string is `E246`'s kept constructor behind a total parse.
The collision statement leans on FIPS202:32 and on SHA3JASMIN:1356-1358
through FD-253. The build order is this tree's own question. No query ran.

**Owed outside this file**, beyond §11's list
(`docs/arcs/parts/crypto-primitives-K35.md:1060-1105`), which stands:

- `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:147`:
  `(module crypto/keyguar (cat A) (alt upper))`, for row 7f (ii) (item 5).
- `docs/arcs/parts/crypto-primitives-K35.md:991-993` and `:904`: `E206`'s
  steps run 1, 3, 2, 4, 5; `E248` steps 1 and 4 and `E212` step 1 join the
  sequence before `E206` 1 and before `E206` 2 and 5; `records/author-calls.md:831`
  is ruled before `E206` 3 and 2 (item 4). ⚑ *SPEC re-audit 2026-11-23: the order those lines owe is §11's in full, `E205` 1N, `E247` 1 to 3 and `E248` 2 to 4 ahead of `E205` 2, and `E243` ahead of `E214` 1a; this item's order is short of it.*
- `docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:192`:
  `derive` takes a `Bytes32` parent and returns a `Bytes32`.
- `docs/arcs/parts/crypto-primitives-K63.md:524-526` and `:733`: `derive` is
  over a `Bytes32` parent and returns a `Bytes32`; the first cites
  `docs/elements/specs/E206-keccak-sponge-SPEC.md:604-606`, which now carries
  the ⚑.

**The status.** `draft`, until a bounded SPEC re-audit of this section and
the ⚑ lines it names.

## 11. SPEC re-audit, 2026-11-23 (bounded)

`pipeline-audit` at SPEC level, bounded to §10 and the ⚑ lines its opening
names, and any line of 1 to 908 that §10 contradicts. Bundle
`pack.py E206 --audit spec`, read in the working tree at `f0d54484`.
**Verdict: PASS after 10 fixes.** No author-tier FLAG blocks. Lines 1 to
1134 keep their numbers; every fix is a ⚑ inside its line, at
`docs/elements/specs/E206-keccak-sponge-SPEC.md:372`, `:956`, `:972`,
`:1011`, `:1013`, `:1041`, `:1047`, `:1092`, `:1099` and `:1125`. The hash
path's order is new material and sits here.

**The probes.** Run by `bin/chirality run` at `f0d54484`, 512 MB cap, from
this run's scratch folder `e206-reaudit/`.

| probe | form | result |
|---|---|---|
| 6 | §10's probe 6 re-run: the parse over 31, 32 and 33 B | exits 7, all three answers held |
| 9 | row c's mutant as §10 wrote it: `derive`'s parameter typed `Bytes`, its body still casing `b32` | the module fails, "load: case scrutinee has a non-data type" |
| 10 | row c's mutant over two sites: the parameter `Bytes` and the `case` dropped; a 33 B parent handed in | loads, exits 32 |

**The charter.**

1. **Citation truth.** These resolve as §10 states them: K35 `:783-947`,
   `:886`, `:949-1115`, `:991-993`, `:1060-1105`; `E214` `:147`, `:174-175`,
   `:263-265`, `:315-317`, `:626-627`; `E216` `:167`; `E207` `:91`,
   `:102-104`; `E212` `:126-128`; `E251` `:18`; `lib/prelude/prelude.chiral:15`;
   `lib/crypto/keccak-p.chiral:14`; `docs/elements/catalog.md:680` (`E249`);
   `records/author-calls.md:825`, `:830`, `:831`; `records/findings.md:7002`;
   FIPS202:32 (Table 4, "SHAKE256 d min(d/2, 256)"); SHA3JASMIN:1181 and
   :1356-1358 in their pins; the K23 §7 item 8 pair at
   `docs/arcs/parts/crypto-primitives-K23.md:411-415`. The grep for
   `collision`, `collide`, `impossib` and `resistan` returns the five lines
   §10 item 6 names and §10's own. One line cited true carried a claim it
   does not support: `E249` "gives" the inverses, and it is unbuilt (FIX at
   `:1092`).
2. **Code-forces honesty.** Probe 6 re-run: exit 7. Row c's mutant as
   written fails the module at load (probe 9), so the row reads refused under
   it and convicts nothing; over two sites it loads (probe 10). FIX at
   `:1011`. Row 7g's second half is `N53`'s refusal: `E331` scopes each
   extent to what it defines and imports (`docs/elements/catalog.md:762`), so
   a module importing neither module never sees `b32`, exported or kept. FIX
   at `:1013`, and the same for 7d at `:372`.
3. **Plan sizing.** Step 0 is one commit with no permutation: the
   declarations load and lower over `prelude/prelude` (§10 probes 1 and 6).
   Two step-0 facts were unstated: the judge cannot import `evidence/pin`,
   `E248` step 4, which lands after step 0 (FIX at `:956`); and row 7f runs on
   the product from step 0 while neither written mutant can (FIX at `:972`).
   The hash path's order in §10 item 4 does not build (FIX at `:1041`,
   `:1047`, `:1125`); the full order follows.
4. **Gate soundness.** As items 2 and 3. Every row lands with a mutant that
   runs at its step and turns it red, save the non-importer halves of 7d and
   7g, which are `N53`'s and carry none here, and C6, which is `E214`'s.
5. **Residue.** Every `E#` named is minted: `E176`, `E205`, `E207`, `E208`,
   `E212`, `E214`, `E216`, `E242`, `E243`, `E245`, `E247`, `E248`, `E249`,
   `E250`, `E251`, `E252`, `E315`, `E328`, `E331`. `N54` and `N91` are rows,
   `open`, unminted, with no design (`docs/arcs/enforcement-arc.md:608`,
   `docs/arcs/enforcement-arc.md:1698`).

**The hash path's order.** One serial order in which every row comes after
everything it rests on. Rows with no wait between them may build in any
order or at once; what binds is the right-hand column. Built already, and
waited on by nothing below: `E208` (the floor), `E242` (the linear record),
`E248` step 1 (`7c3b9a76`), `E205` step 1 (`82f6ce0`). Over all of it, the
author's standing order holds the crypto lane until the memopts track
finishes (§6 item 5).

| # | step | rests on, from its own SPEC |
|---|---|---|
| 1 | `E207` 1, 2 | no element (`docs/elements/specs/E207-domain-separator-SPEC.md:119`); step 2 on step 1 (`:136`) |
| 2 | `E245` 1, 2, 2a, 2b, 2c, 2d, 3, 3a, 3b, 4 | each on the one before (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:214`). Step 5 waits on `surface-syntax/SY6`, and nothing below reads it |
| 3 | `E176` 1 | the promotion lock alone; `E250` step 3 and `E252` step 2 wait on this step only (`docs/elements/specs/E176-str-sub-bounds-SPEC.md:204-205`) |
| 4 | `E252` 1, 2 | step 1 on nothing outside its file (`docs/elements/specs/E252-range-guard-range-guard-lim-SPEC.md:137`); step 2 on step 1 and `E176` 1 (`:142`) |
| 5 | `E315`'s remaining steps and `E328` | `E331`'s base, both read `built` before it starts (`docs/elements/specs/E331-import-scope-SPEC.md:144-146`) |
| 6 | `E331` 1a, 1b, 2, 3 (`N53`) | row 5 |
| 7 | `N54`, designed and built | `N53` (`docs/arcs/enforcement-arc.md:608`, its blocking condition) |
| 8 | `E243` | `E214` step 0's precondition, phase 46 committed and green (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:131-141`) |
| 9 | `E214` 1a, `crypto/keyguar` | `E207` built, `N54`, `N53` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:174-175`), and its step 0, so row 8 | ⚑ *2026-11-23, from `E214`'s re-audit (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1241-1475`): `E214` 1a rests on `prelude/prelude` alone and can land first of everything on this path.*
| 10 | `E206` 0 | rows 9, 6, 7; `E208` |
| 11 | `E214` 1b, `E216` 1, `E214` 2 | off this element's path, and no `E206` step rests on them: `E214` 1b on row 10 (`docs/arcs/parts/crypto-primitives-K35.md:1076`), `E216` 1 on `E214` 1b (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:167`), `E214` 2 on `E216` 1 and what its own SPEC names (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:188-191`) | ⚑ *2026-11-23, same source: `E214` 1b's waits are 1a, this SPEC's step 0, `E207`, `N53`, `N54` and `E243`.*
| 12 | `E247` 1, 2, 3 | `E245` 4 (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:115-119`), each on the one before |
| 13 | `E248` 2, 3, 4 | step 2 on `E245` 2 and 4 and `E247` 2 and 3; step 3 on step 2, `E245` 3 and `E247` 3; step 4 on step 3 (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:128`, `:147`, `:211`) |
| 14 | `E212` 1 | `E207` built (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:102`) |
| 15 | `E250` 1, 2, 3 | step 1 on `E245` 1 to 4 and `E247` 1 to 3; step 2 on step 1 and `E248` 4; step 3 on step 2 and `E176` 1 (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md:150-170`) |
| 16 | `E205` 1N, 2, 3, 4, 5 | 1N on `E248` 4, and through it `E245` and `E247` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:161-162`); 2 on 1N, `E245` 3 and 4, `E247` 2 (`:164`, `:178`); 3, 4, 5 each on the one before (`:180`, `:191`, `:207`) |
| 17 | `E251` 1, 2 | step 1 on `E205` 2, `E245` 1 to 4, `E247` 1 to 3, `E250` 1 and 2, `E248` 2 and 4, `E252` built and `E176` 1 under it (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:62`); step 2 on step 1 and `E250` 3 (`:75`) |
| 18 | `N91`, designed and built | `N53`, `N54` (`docs/arcs/enforcement-arc.md:1698`); its design gives form (a) or (b) and the distinguisher between a gate run and a product run (`docs/elements/specs/E206-keccak-sponge-SPEC.md:720`) |
| 19 | `records/author-calls.md:831` ruled | the author |
| 20 | `E206` 1 | rows 10, 16, 2, 15, 17 (with rows 4 and 3 under it), 12, 13, 6, 7, 18, 9; `E242` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:356`, `:1041`) |
| 21 | `E206` 3 | row 20; `E207`; row 19 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:358`, `:688`) |
| 22 | `E206` 2 | row 21; `E207`; row 14; row 19 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:357`) |
| 23 | `E206` 4 | rows 20 and 21; `E242`; rows 6, 7, 18; `E207` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:359`) |
| 24 | `E206` 5 | rows 10, 20, 21, 22; `E207`; row 14; `E216`'s design for the context's length (`docs/elements/specs/E206-keccak-sponge-SPEC.md:1000-1001`) |
| 25 | `E216` 2, then `E214` 3 on | row 24 (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:138-139`) |

In one line: `E207` 1, 2; `E245` 1 to 4 with 2a to 2d, 3a, 3b; `E176` 1;
`E252` 1, 2; `E315`'s rest, `E328`, `E331` (`N53`); `N54`; `E243`; `E214`
1a; `E206` 0; (`E214` 1b, `E216` 1, `E214` 2); `E247` 1, 2, 3; `E248` 2, 3,
4; `E212` 1; `E250` 1, 2, 3; `E205` 1N, 2, 3, 4, 5; `E251` 1, 2; `N91`;
`:831` ruled; `E206` 1, 3, 2, 4, 5; `E216` 2; `E214` 3 on.

Against K35's order (`docs/arcs/parts/crypto-primitives-K35.md:991-993`)
this adds `E205` 1N, `E247` 1 to 3, `E248` 2 to 4 ahead of `E205` 2,
`E176` 1 and `E252` under `E251`, `E243` ahead of `E214` 1a, `E331`'s
base, `E212` 1, and `:831`, and runs `E206`'s steps 1, 3, 2, 4, 5. The arms
CP-107 adds to `DeriveUse` read 256 bits
(`docs/arcs/parts/crypto-primitives-K30.md`, `d-epoch-mode m` and
`d-child m`), so `derive`'s `Bytes32` result and §10 item 2 stand.

**A hash built ahead of enforcement.** No step moves; each already rests
on its rows. Read as facts about a build that ignored them:

| step | before `N53` | before `N54` | before `N91` |
|---|---|---|---|
| 0 | a module later in the blob that imports neither builds `(b32 b)` | any importer builds `(b32 b)` over any length, so a `Bytes32` need not hold 32 B; 7g's importer row is red | rests on none |
| 1 | a later module names `sc-root` and the core records without importing the core (R2b's form, exit 5) | a module importing the core builds a `ShakeAbsCore` around any `KeccakSt` and cases a squeezing state open, reading its lanes (R2a's form, exit 39) | any module imports the core and squeezes from `sc-root`, so its output opens with no `E207` label, or with another use's label written as bytes; the fixture door of §8 item 3 stays open |
| 3, 2 | as step 1, for the product records | a product caller builds or cases a `ShakeAbs` or `ShakeSqz`, so a state comes from somewhere other than `initialize` | as step 1 |
| 4 | 7d's and 7g's non-importer rows and 7e's second row are red | 7d's and 7g's importer rows are red | 7e's rows are red, and under form (b) its fourth has no form |
| 5 | as step 0, and the forged value reaches `derive` | a 31 B or 33 B `Bytes32` reaches `derive`, and `derive` over a 33 B parent `p \|\| c0` with context `c1…` equals `derive` over `p` with `c0 c1…`, K23's injectivity lost (`docs/arcs/parts/crypto-primitives-K23.md:411-415`) | as step 1: an unlabelled squeeze over any bytes, a parent's among them |

What holds with none of the three: each def computes SHAKE256's published
bytes (checks 1 to 6 against the pin and literal label bytes), every output
has its label's length, a state is never squeezed twice or absorbed after
`pad-tail` (7a, on `E242`, built), and the source form branches on lengths
alone (`docs/elements/specs/E206-keccak-sponge-SPEC.md:609`). What fails is
every claim that the outputs above are the only ones a program in the blob
can form: the label, the 32 B width and the single entry point all rest on
the three rows.

**Step 0 alone.** Rows and mutants at this step, none needing a
permutation:

- **Row a**, the parse: 31 B and 33 B give `b32-len` naming the length, 32 B
  gives `b32-ok` read back at 32 B. Mutant, the compare dropped: only the 32 B
  answer holds, exit 2 against 7 (§10 probes 6 and 7; probe 6 re-run).
- **Row 7g**, the keep: refused only by `N54`, and step 0 rests on `N54`, so
  the row never runs before it. Its mutant is spelled in `N54`'s form, which
  has no design; before `N54` there is nothing to edit, and an `edit` that
  changes nothing refuses the run. The non-importer half is `N53`'s (FIX at
  `:1013`).
- **Row 7f** (i) and (ii) on the product, with the step-0 mutants of the FIX
  at `:972`. (ii) reads red on its first run until `crypto/keyguar` carries
  `(cat A)`: `E214` declares it `(module crypto/keyguar)`
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:147`),
  it is in the product's closure from step 0, and `E161`'s fence is per
  module (`lib/module/loader.chiral:266-273`), so 7f (ii) as stated at
  `docs/elements/specs/E206-keccak-sponge-SPEC.md:374` is red on the missing
  coordinate. Confirmed owed in `E214`'s SPEC.
- **C6** is `E214`'s row and enters at `E214` step 5, after every `E206`
  step in the order.

**What waits on `:831`.** The spelling of one def, the product module's
closing entry, and the text that names it: its def line, `digest`'s one call,
and the fixture lines of checks 4, 5 and 7a that close a product state
through it. Its body (a forward to `sc-end`), its type, its rows, its
mutants and every step's content are fixed under all three options. Under
(b) steps 3 and 2 land as written. Under (a) or (c) the entry takes the name
the ruling gives in those places alone. The clash fires only in a blob that
holds `crypto/keyak`'s `end` beside this module's (the probe at
`docs/elements/specs/E206-keccak-sponge-SPEC.md:439-443`), and `E244` step 5
waits on the same call. The order keeps steps 3 and 2 after the ruling,
since landing under a name the ruling may undo is a stand-in; the wait is a
name and nothing else. Steps 0 and 1 do not wait on it; steps 4 and 5 wait
through step 3 and name no product `end` of their own beyond 7a's fixture
lines.

**The collision lines** (§10 item 6) hold against
`records/author-calls.md:825` as ruled and FD-253: a fact for the
permutation; a bound under the random-permutation assumption, 2^256 at 64 B,
2^128 at `derive`'s 32 B and 2^96 at 24 B, min(d/2, 256) of FIPS202:32 at d
of 512, 256 and 192; impossibility left to stores that compare on arrival
and to census gates over closed sets. The assumption now reads beside each
figure, with SHA3JASMIN:1181's limit for SHAKE (FIX at `:1099`).

**Mutants.** Twenty-nine, thirty under `N91`'s form (b), each with its red
row: ten on checks 1 to 3 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:207-209`,
`:366`); two on checks 4 and 5 (`:367`); three on check 6, the label left
unabsorbed by `initialize` (red on the digest rows from step 3) and by
`derive` (red on the derivation rows at step 5), two edits at two defs, and
`left-encode` low first (`:368`); eight on 7a to 7f, one each on 7a to 7d,
two on 7e, two on 7f (`:369-374`); six on rows a to d and 7g. 7a's "product
field alone at ω" is read as a second red outcome of its one mutant and is
not counted. Row b's 31 B and 33 B squeezes are two edits, each red on row b
(§10 probes 5 and 8 against probe 1). None is equivalent: each changes what
a named row reads, row c's after the FIX at `:1011`.

**Prior art.** None new. The build order is this tree's own question; the
width-in-type precedents are §10's, pinned through K35 §10; the
qualified-export precedents stay as §6 records them, unpinned. No query ran.

**FLAGs (author tier).** None blocking. `records/author-calls.md:831` and
design question 17's veto stay with the author.

**Owed outside this file.**

- `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:147`:
  `(module crypto/keyguar (cat A) (alt upper))`, or row 7f (ii) is red on
  its first run at step 0. With it, the 1a and 1b split K35 already lists
  (`docs/arcs/parts/crypto-primitives-K35.md:1076`).
- `docs/arcs/parts/crypto-primitives-K35.md:904` and `:991-993`: the order
  of this section, replacing the line §10 owed at
  `docs/elements/specs/E206-keccak-sponge-SPEC.md:1122-1125`.
- `records/crypto-primitives.md`: a row recording this re-audit beside
  CP-106.
- `N54`'s design: row 7g's mutant is spelled in its form.

**The status.** `audited`.
