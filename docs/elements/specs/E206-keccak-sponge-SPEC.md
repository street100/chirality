---
element: E206
slug: keccak-sponge
title: "**The sponge over Keccak-p[1600, 24]: SHAKE256 alone, every use a label inside the message**"
design: arcs/parts/crypto-primitives-K4.md
status: audited
updated: 2026-11-22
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
  with every mutant they name. ⚑ *2026-11-22, CP-87: two modules. `crypto/keccak-sponge-core` holds the state records, the root and the unlabelled sponge, its importers named as the sponge module and the gate's fixture roots (design question 17); `crypto/keccak-sponge` holds the entries over it in records of its own. Each states a guarantee line for `E214`'s census (§6).*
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
| the derived key from custody | "a key read through custody" (`:251`) | `Secret` is a porttype read by the extern `secret-reveal`, an `=>` arrow (`lib/capability/secret.chiral:21`, `:41`). A `(cat A)` module is fenced when it binds a crossing (`lib/module/loader.chiral:296-301`); a call to an imported extern from a `(cat A)` module is unprobed | constrains: step 5 measures it first; `derive` waits on `K36` either way |
| the module file and its category | `(module crypto/keccak-sponge (cat A) (alt upper))` on `lib/crypto/chacha.chiral:15` | no `lib/crypto/keccak-sponge.chiral`; `E205`'s `lib/crypto/keccak-p.chiral` is being built at its step 1 | agrees ⚑ *2026-11-22, CP-87: the module line is `lib/crypto/chacha.chiral:19`. Neither `lib/crypto/keccak-sponge.chiral` nor `lib/crypto/keccak-sponge-core.chiral` exists, and no name §6 adds is declared under `lib/`, `prog/`, `docs/elements/specs/` or `docs/arcs/`.* ⚑ *2026-11-22, SPEC audit (§7): the new names hold; the entry `finish` is defined at `lib/surface/data.chiral:168`, and `start` and `end` are `E244`'s, so a blob holding both fails at the label stage (§6, residue).* |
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
  custody call before it is written; the byte layer waits on `Bits n`.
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
code. `E205` step 1 is being built now and unblocks none of these. ⚑ *2026-11-22, CP-87: the design's revisit ran. The common waits are §6's: the order holding the crypto lane until memopts finishes; `E205` steps 2 to 5; `E245`; `E250`; `E251` (with `E252` and `E176` under it); `enforcement/N53` (`E331`), `N54` and `N91`; `E214` step 1 for the guarantee lines. `E242` is built.*

### Step 1: the module, the states, and the unlabelled sponge. Rests on refusals 1 and 2 ⚑ *2026-11-22, CP-87: rests on `E242` (built) and waits on `N53`, `N54`, `N91`; two modules, gate rows checks 1 to 3; restated in §6*
- **Target:** new `lib/crypto/keccak-sponge.chiral`, `(module crypto/keccak-sponge (cat A) (alt upper))`;
  new `tools/test/keccak-sponge.sh`; one `run_phase 39` line in
  `tools/test/run-tests.sh`.
- **Change:** the constants: rate 136, the suffix and first pad byte `0x1F`,
  the last pad bit `0x80`, the count `n24`, each a def with no parameter. The
  absorbing and squeezing states as the revisit settles them. `absorb` XORs
  each full 136 B block into the outer 17 lanes and calls `E205`'s permutation
  at `n24`, keeping a partial tail. `finish` XORs `0x1F` at the tail's end and
  `0x80` into byte 135, XOR both, so the 135-byte case yields `0x9F` (FIPS202:37),
  and permutes. `squeeze` reads the outer lanes before any further permutation
  (FIPS202:28) and permutes only when a read passes the block. `end` consumes the
  last state and overwrites it. The byte-to-lane load and read follow FIPS202:35-36
  on `Bits 64`. Every state parameter `(1 q …)`; every state-yielding call a
  `case` scrutinee (§2). The fixture reaches the root state through the form
  the revisit gives it; `start` is step 3's.
- **Gate rows:** checks 1 to 5 of §4.
- **Size:** L, about 150 module lines and 200 gate lines, unmeasured, on the
  design's estimate at `docs/arcs/parts/crypto-primitives-K4.md:341-346`.
- **Waits on:** the common waits.

### Step 2: `digest`. Waits on step 1 and on `K27` ⚑ *2026-11-22, CP-87: `K27`'s length is `E207`'s `digest-bits`, checked by `E212` step 1; restated in §6*
- **Target:** `lib/crypto/keccak-sponge.chiral`, def `digest`; the gate.
- **Change:** `digest` takes a fixed-length label and a message and returns the
  label's length of output, one shot over `start`, `absorb`, `finish`, `squeeze`
  and `end`.
- **Gate rows:** check 6's first half on `digest`, against check 1's answer for
  the encoded input.
- **Size:** S, about 20 module lines and 40 gate lines.
- **Waits on:** `K27`'s length index (`docs/arcs/crypto-primitives-arc.md:228`),
  and step 3 for `start`.

### Step 3: `start` and the label. Waits on step 1 and on `K23` ⚑ *2026-11-22, CP-87: `K23` is `E207`, `start` takes a `DigestUse`; checks 4 and 5 land here; restated in §6*
- **Target:** `lib/crypto/keccak-sponge.chiral`, def `start`; the gate.
- **Change:** `start` takes `K23`'s label and returns an absorbing state at the
  root with the label's encoding absorbed. It is the one way a caller reaches a
  state, by whatever carrier the revisit settles for refusal 2.
- **Gate rows:** check 6's label rows: two labels over one input differ; the
  output equals SHAKE256 of the label's encoding and the message, against step
  1's unlabelled sponge.
- **Size:** S, about 15 module lines and 40 gate lines.
- **Waits on:** `K23`'s label type and encoding (`docs/arcs/crypto-primitives-arc.md:224`).

### Step 4: check 7's negative compile rows. Waits on steps 1 and 3, and on the revisit owed at `records/crypto-primitives.md:146` ⚑ *2026-11-22, CP-87: the `:146` wait is gone (CP-21); the state rows rest on `E242`, the boundary rows on `N53`, `N54`, `N91`; `E207`'s `DeriveUse` row joins; restated in §6*
- **Target:** `tools/test/keccak-sponge.sh` only.
- **Change:** scratch programs that must fail to elaborate: absorb after finish;
  one state squeezed twice; a capacity, a suffix or a round count supplied to an
  entry. Each row reads the diagnostic, and a positive twin of each compiles.
- **Size:** M, about 100 gate lines.
- **Waits on:** refusal 1's revisit for the double-squeeze row and its mutant;
  the `:146` revisit for the capacity, suffix and round count rows, whose "no"
  reopens them.

### Step 5: `derive`. Waits on steps 2 and 3, on `K36`, and on the custody probe ⚑ *2026-11-22, CP-87: `K36` is `E214`; `derive` starts from the core's root; restated in §6*
- **Target:** `lib/crypto/keccak-sponge.chiral`, def `derive`; the gate.
- **Change:** first, a probe: a `(cat A)` module calling `secret-reveal`
  (§2). Then `derive` takes a fixed-length derivation label, a key through
  custody and a context, absorbs label, key, context and length in that order
  in one block, and returns `K36`'s key type of the label's length. The one-block
  form holds while label, context and length total 103 B or less
  (`docs/arcs/parts/crypto-primitives-K4.md:146-149`); those lengths are `K23`'s
  and `K35`'s, and the step asserts the bound on the encoded input.
- **Gate rows:** check 6's derivation rows: reproduces byte for byte, equals
  SHAKE256 of its encoded input, two labels differ; one permutation call per
  derivation at the bound.
- **Size:** M, about 30 module lines and 60 gate lines.
- **Waits on:** `K36`'s key-and-context index (`docs/arcs/crypto-primitives-arc.md:237`);
  `K23` and `K35` for the input lengths; the custody probe's result.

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
| 6 | a digest and a derivation reproduce byte for byte and equal SHAKE256 of their encoded input; two labels over one input differ (`docs/arcs/crypto-primitives-arc.md:137-138`) | 2, 3, 5 | the label left unabsorbed |
| 7 | negative compile rows: absorb after finish; one state squeezed twice; a capacity, suffix or round count supplied (`docs/translations/keccak-sponge.md:364`) | 4 | as designed, the field made quantity ω, which §2 shows convicts nothing. The revisit names the replacement ⚑ *2026-11-22, CP-87: the field mutant convicts on `E242`; checks 1 to 3 and 6 reach the unlabelled root through the core's importer list, checks 4 and 5 land at step 3 from a labelled `start`, and check 7's rows and mutants are §6's* |

- **Baseline:** no `lib/crypto/keccak-sponge.chiral`, no
  `tools/test/keccak-sponge.sh`, no phase 39. Phase 31 runs `crypto.sh`
  (`tools/test/run-tests.sh:367`) and is untouched.
- **Expected:** after step 1, checks 1 to 5 print `ok` on all 256 entries and
  each of their six mutants turns at least one row red. After step 5, every row
  of checks 1 to 7 prints `ok` and every mutant is red. ⚑ *2026-11-22, CP-87: after step 1, checks 1 to 3 and their five mutants; checks 4 and 5 and their two mutants after step 3 (§6).*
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
and step 1 waits on it.

**The two modules.** Names below are grep-clean across `lib/`, `prog/`,
`docs/elements/specs/` and `docs/arcs/`.

- `lib/crypto/keccak-sponge-core.chiral`, `(module crypto/keccak-sponge-core
  (cat A) (alt upper))`, importing `prelude/prelude`, `crypto/keccak-p`,
  `crypto/keccak-state` and `crypto/keyguar`. Its importers are named by
  `N91`'s form: `crypto/keccak-sponge` and the gate's fixture under
  `tools/test/samples/e206/`, never `<root>` (above). It holds the constants (rate 136, the suffix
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
  step 5. It holds `ShakeAbs` and `ShakeSqz`, each one quantity-1 field of the
  core's record, constructors kept; `ShakeOut`, the read bytes and one
  quantity-1 `ShakeSqz`, its constructor exported for the reason above;
  `start`, `absorb`, `finish`, `squeeze`, `end`, `digest` and `derive`, each
  forwarding to the core; and its guarantee line, `keccak-sponge-guar`, `nil`
  through step 4. The product records and the forwarding entries land at
  step 3 with `start`: before it no gate row reaches them.

**The steps, restated.** "Holds" is the step as written; "amended" changes
what it rests on or what it builds; "new" is material the step did not carry.

| step | rests on outside E206 | verdict |
|---|---|---|
| 1 | `E205` steps 2 to 5 (`KeccakSt`, `keccak-p` at `n24`, state at quantity 1, `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:200`); `E251`'s four defs, waiting on `E250` steps 2 and 3, `E252` and `E176`; `E245`'s `Bits 64`; `E242`, built; `N53`, `N54`, `N91`; `E214` step 1's `crypto/keyguar` | **amended.** The constants, the core records, `ShakeOutCore`, `sc-root` and the four core defs go to the core module; `finish` writes `0x1F` and `0x80` by `ks-xor-byte`; the load and read are `ks-xor-in` and `ks-out`. **New:** the core's importer list, the core's guarantee line, the fixture under `tools/test/samples/e206/` that reaches the core through that list and runs checks 1 to 3 from `sc-root`, the front end, the judge and the phase line (the harness below). The step re-runs `E214`'s phase and moves C6's pinned rows for the new extent in the same commit. Gate rows: checks 1 to 3 with the padding mutants below. Also rests on `E248` steps 1 and 4 for the pin and `E208` (built) for the floor. No part builds before `N53`, `N54` and `N91` land (`:675`, question 17), `N91` with the list condition above. ⚑ *SPEC audit: the product records and forwarding entries moved to step 3* |
| 2 | step 3; `E207`'s `DigestUse`, `enc-digest` and `digest-bits` (`docs/elements/specs/E207-domain-separator-SPEC.md:96-105`); `E212` step 1, the table that reads `g-commit` at 512 bits and `g-seam-name` at 192 (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:126-127`) | **amended.** `digest` takes a `DigestUse` and a message and returns `digest-bits` of it over 8 bytes, 64 B or 24 B. `K27`'s "length index" is the label read through `digest-bits`; `E212` adds no index (`E212` SPEC `:32-34`) |
| 3 | step 1; `E207` | **amended.** `start` takes a `DigestUse`, absorbs `enc-digest` into `sc-root` and wraps the result in a `ShakeAbs`, and is the one way a product caller reaches a state, by `N54` and `N91`. **Moved here by the SPEC audit:** the product records, `ShakeOut`, the forwarding `absorb`, `finish`, `squeeze`, `end`, and the product's guarantee line. Gate rows: check 6's label rows, and checks 4 and 5, which run from a labelled `start` (`K4.md:293`). A product `squeeze` read past `L(u)` and check 5's 512-byte read rest on the stream question below |
| 4 | steps 1 and 3; `E242`; `N53`, `N54`, `N91`; `E207` | **amended.** The `:146` wait is gone (CP-21). Rows below |
| 5 | steps 1 to 3; `E207`'s `DeriveUse` and `derive-bits`, 256 bits for each arm, 32 B; `E212` step 1; `E214`'s key type; `E216` (`K35`) for the context's length; `KC17` and the custody probe | **amended.** `derive` takes a `DeriveUse`, starts from `sc-root` inside the product module, and absorbs `enc-derive`, key, context and length in one block. The 103 B bound is `E207`'s G5: the longest label is 5 B, leaving 98 B (`E207` SPEC `:56`, `:154`). At this step the sponge's guarantee line is restated to the arms its `derive` carries under `E214` step 5's census rules, which this SPEC does not settle. **Waits also on `E216`'s SPEC for the import direction (SPEC audit).** `E216` lands `derive-node` and `derive-key` in `crypto/keyix` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:178`), each one call of this module's `derive` (`docs/arcs/parts/crypto-primitives-K35.md:208`), and its check 6 refuses a `Key` at `derive` (`:306`), so `derive` takes a `Node`; this step imports `crypto/keyix` for that type, and `keyix` would import this module for the call. The two imports close a cycle. Which module holds the keyed signature is `E216`'s SPEC to settle, and this step is restated by revisit when it does. **The guarantee line at this step.** `nil` is right through step 4, since no key enters (`E214` `:102`, "the empty one where no key enters"). Once `derive` takes a key and returns one, the extent names a key and `nil` is wrong; `E214`'s census prints the arms and does not cross-check them against a key-naming def (`E214` SPEC `:277-280`), so C6 would pass a wrong `nil`. This step moves C6's pinned row for `crypto/keccak-sponge` from `empty` to the restated arms in the same commit, so a `nil` left in place is red |

**The gate, restated.**

| # | route and rests on | verdict |
|---|---|---|
| 1 to 3 | the fixture root, a named importer of the core, from `sc-root`; the boundary means something only once `N53`, `N54`, `N91` land, which step 1 waits for | **amended**, route new. Mutants edit the core: the suffix `0x06`, a rate of 168 B, `n12`; a squeeze that permutes before its first read; the pad written by assignment. **Added by the SPEC audit**, one per boundary the sponge has: `finish` adding no padding block when the tail is empty, red at 0 and 136 B (check 3) and on check 1; `absorb` skipping the permutation between two full blocks, red on check 1's entries past 136 B; `squeeze` reading past 136 B without permuting, red on check 1's 512-byte reads; the last pad bit `0x01` in place of `0x80`, and the suffix written from the top of the byte, `0xF8` in place of `0x1F` (`docs/translations/keccak-sponge.md:243`), each red on check 1 |
| 4, 5 | a labelled `start` through the product module | **amended**, land at step 3. Mutants edit the core: each piece padded on its own; the unread tail dropped |
| 6 | the product's `digest` and `derive` against the core run from `sc-root` over `enc(u)` and the input, in the fixture | **amended**, route new. Mutant: `start`, or `derive`, leaving the label unabsorbed. **SPEC audit:** this is the row `K23` hands here (`docs/arcs/parts/crypto-primitives-K23.md:306-310`): `digest` at each `DigestUse` arm, `g-commit` and `g-seam-name`, over one input, equals `sc-root` over the label's bytes and the input read to `L(u)`, and at step 5 each `DeriveUse` arm alike. The label's bytes on the expected side are written as literals in the fixture, `E207` G1's bytes (`docs/elements/specs/E207-domain-separator-SPEC.md:56`, `:150`), never computed by `enc-digest`, so an encoder fault moving both sides is red here. Added mutant: `E207`'s `left-encode` writing its digits low first, red on check 6 at `g-commit` (`02 02 00` read as `02 00 02`); at `g-seam-name` (`01 01 C0`) its one digit leaves the bytes unmoved, so that arm's row reads green under it and is pinned so. Outside gates read this row's verdict by name and need no reach of their own into the core |
| 7a | absorb after `finish`, and one state squeezed twice, each on a product record bound with no quantity, P1's form; refused at load on `E242` | **holds.** Mutant: every quantity-1 field of the four state records and of the squeeze results made ω, R1d's form, under which both compile. With the product field alone at ω, `E242`'s P8 refuses the declaration and the row's diagnostic changes, red as well |
| 7b | a capacity, rate, suffix or round count supplied to an entry, product or core | **holds** (CP-21). Mutant: an entry taking one |
| 7c | `digest` handed a `DeriveUse` fails to elaborate, the row `E207` hands here (`E207` SPEC `:201-202`) | **new.** Mutant: `digest`'s label parameter typed `DeriveUse`, under which it compiles and its `DigestUse` twin is refused. The mutant is one `edit` over three sites, the parameter and its two reads made `enc-derive` and `derive-bits`, so the module still loads and the row, not a load failure, convicts it (SPEC audit) |
| 7d | an importer of the sponge builds a `ShakeAbs` from its constructor; one cases a `ShakeSqz` open; each repeated from a module later in the blob that imports neither module | **amended**, waits on `N54` and `N53`. Mutant: the product records' constructors exported, under which all four load |
| 7e | a product module importing `crypto/keccak-sponge-core` is refused at load; one naming `sc-root` without importing it is refused | **new**, waits on `N91` and `N53`. Mutant: the core's importer list widened to every module, under which the first loads. Positive twins: the fixture root and `crypto/keccak-sponge` load. **SPEC audit:** a third negative row, a root outside the fixture importing the core, refused; its mutant, the list admitting `<root>`, under which that root loads |
| C6 | `E214`'s census prints `empty` for both new extents through step 4 | **new**, `E214`'s row, moved by step 1 for the core and by step 3 for the product |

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

**The build order.** Step 2's `digest` runs over `start`, so the steps build
1, 3, 2, 4, 5. Each names what it rests on in the table above.

**A free-length read has no label (SPEC audit, owed).** `E207`'s `DigestUse`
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
collision bound.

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
  is the emitter's.*
- **An outside gate's reach to the root.** `E217`'s row 1b compares
  `seam-name-of` with the unlabelled sponge over `01 01 C0 || m`
  (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:187-193`,
  `:223`). This SPEC takes the second of the two routes that file names:
  check 6 is `K23`'s row (the gate table above), run in this gate, so no
  outside fixture needs the root, and `N91`'s list for
  `crypto/keccak-sponge-core` admits `crypto/keccak-sponge` and this gate's
  fixture alone. `E217`'s row 1b reads check 6's verdict at `g-seam-name` by
  name, the form its `:192` allows. A list naming `E217`'s fixture as well is
  the other route, which this SPEC does not offer: every admitted importer
  is one more place the label can be skipped.
- The free-length read above, owed as a revisit of `E207` or of this SPEC.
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
`<root>`, and no other gate's fixture. A consumer note on `N54`: E206 asks for
kept constructors only. The name clash with `E244` and with
`lib/surface/data.chiral:168`. The stream question, to `E207`'s owner or a
revisit here. `E216`'s SPEC: the import direction between `crypto/keyix` and
this module. `E217`: row 1b reads check 6's verdict. The orchestrator's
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
   `E216`'s SPEC (FIX 14). Every step touching `lib/` states the closure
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
cross-check, so step 5 moves C6's pin itself. `records/author-calls.md:825`
is not answered and no step rests on it. Design question 17 stays open to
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
have landed.
