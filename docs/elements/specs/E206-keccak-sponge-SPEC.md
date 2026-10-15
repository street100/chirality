---
element: E206
slug: keccak-sponge
title: "**The sponge over Keccak-p[1600, 24]: SHAKE256 alone, every use a label inside the message**"
design: arcs/parts/crypto-primitives-K4.md
status: blocked
updated: 2026-10-03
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
property it rests on, so the revisit can hold or amend it step by step.

## 1. Deliverable

- **After this runs:** `lib/crypto/keccak-sponge.chiral` holds SHAKE256 over
  Keccak-p[1600, 24] as the one unkeyed instance, Keccak[512] with the suffix
  `1111` and a rate of 136 B, its capacity, suffix and round count constants of
  the module; an absorbing and a squeezing state that each hold `E205`'s state
  once; the entries `start`, `absorb`, `finish`, `squeeze`, `end`, `digest` and
  `derive`; and `tools/test/keccak-sponge.sh` runs the design's seven checks
  with every mutant they name.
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
  against the design as it stands.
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
| the state's linearity | "any quantity-1 field makes its record linear, `lib/surface/data.chiral:327-328`", rung ENFORCED (`docs/arcs/parts/crypto-primitives-K4.md:91`); Shape L forbids one state squeezed twice (`:190`) | the kernel reads a data type as linear when its name is in the `ldatas` registry (`lib/typing/kernel.chiral:325-330`). The one load path that adds a name to it is `porttype` (`lib/surface/parse.chiral:707`); `linear-ty` at `lib/surface/data.chiral:362` is the walk the comment at `:327-331` describes, and no load path calls it. Probe P1: `(data Sq () (sq (1 s St)))`, a caller declared `(=> Sq I64)` squeezes its `q` twice, compiles, runs, and returns 8, the two squeezes reading the same value 4 | **refuses**: a quantity-1 field does not make its record linear, and repeated output from one state compiles |
| check 7's mutant | the state's field made quantity ω, "under which the double-squeeze row compiles" (`:299`) | P2: with the caller's binder written `(1 q Sq)`, the double squeeze is refused, "linear binder usage mismatch" (`lib/typing/diag.chiral:366`), with the field at quantity 1 and equally at ω. P1 compiles with the field at quantity 1. The row's outcome follows the caller's binder annotation, and the field's quantity moves it in neither direction | **refuses**: the mutant is unconvictable, so the row as designed passes by looking at nothing |
| `start`, "no caller starts from a state of its choosing or skips the label" (`:245`) | the state reachable only through `start` | a module exports every def and every data declaration it holds, by kind (`lib/module/loader.chiral:198-206`), with no form that hides one. The state records' constructors are importable, so a caller builds an absorbing state from any lanes and skips the label; a `case` on a squeezing state reads its lanes, the absorbed key's state among them. The translation records the carrier as unbuilt: "an opaque pure state type is unbuilt" (`docs/translations/keccak-sponge.md:261`) | **refuses**: the guarantee at `:245` has no carrier in the live tree |
| a linear field binder | entries thread the state (`:184`) | P3: a field bound at quantity 1 may be cased inline, put in a quantity-1 constructor field, or passed as a direct argument to a quantity-1 parameter; inside the argument of a quantity-ω function, `+` included, or under an unannotated `let`, its use scales to ω and is refused, "field binder usage mismatch" (`lib/typing/diag.chiral:368`, raised at `lib/typing/kernel.chiral:1197`). An unconsumed one is refused the same way | constrains: every entry declares its state parameter `(1 q …)`, and every call yielding a state is a `case` scrutinee |
| `E205`'s permutation call | the module passes `n24` (`:274`) | `E205`'s count is `(w k Nr)` over `(data Nr () (n12) (n24))` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:198-200`), its state `St` with no index (`:167`). No line of `:191-205` states the state parameter's quantity. P3: the field binder handed to a quantity-ω parameter is refused; rebuilding the record from its unrestricted fields, `(case s ((st a b) (fw (st a b))))`, compiles and runs | constrains: unless `E205` step 4 declares its state parameter at quantity 1, each permutation call unpacks and rebuilds the 25 lanes; cost unmeasured | ⚑ *2026-10-15, CP-68: the condition is met; E205 step 4 declares `keccak-p`'s state at quantity 1 (E205 SPEC `:200`), so no permutation call rebuilds the 25 lanes.*
| the derived key from custody | "a key read through custody" (`:251`) | `Secret` is a porttype read by the extern `secret-reveal`, an `=>` arrow (`lib/capability/secret.chiral:21`, `:41`). A `(cat A)` module is fenced when it binds a crossing (`lib/module/loader.chiral:296-301`); a call to an imported extern from a `(cat A)` module is unprobed | constrains: step 5 measures it first; `derive` waits on `K36` either way |
| the module file and its category | `(module crypto/keccak-sponge (cat A) (alt upper))` on `lib/crypto/chacha.chiral:15` | no `lib/crypto/keccak-sponge.chiral`; `E205`'s `lib/crypto/keccak-p.chiral` is being built at its step 1 | agrees |
| the byte layer | bits least significant first, FIPS202:35, and the lane load of `docs/translations/keccak-p.md` §6 (translation row 15 at `docs/translations/keccak-sponge.md:271`) | `Bytes` with `bcat`, `bslice`, `bget`, `blen` and `pack-u32` (`tools/test/crypto.sh` fixture); the lane is `Bits 64`, unbuilt (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:57`) | constrains: the load and the read wait on the `Bits n` family's row |
| the build rule | no file in the compiler's closure imports `crypto/` | `E205`'s SPEC measured the closure count at 0 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:64`) | agrees: no generations owed; each step re-runs that count |
| the gate harness | a gate beside `tools/test/crypto.sh` | fixture prints, bash asserts (`tools/test/crypto.sh:13-16`); a module mutant is a `sed` over a scratch `lib/` copy, refused when it changes nothing (`:55-61`); `build_raw` at `:226-234`. Phase 37 is the last registered (`tools/test/run-tests.sh:389`) and `E205` claims 38 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:141`); `registration.sh` grades the dispatch table against `tools/test/` (`tools/test/run-tests.sh:402-405`) | agrees: the gate registers phase 39 with its first step |
| the vectors | `KATSHAKE256` entries at `docs/translations/keccak-sponge.md:366-381` | `.planning/sources/KATSHAKE256.txt` and its `.meta` are present | agrees |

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
- **Refusals:** two, and they make this SPEC `blocked`.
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
`tools/test/crypto.sh:55-61`.

**Waits common to every step.** The revisit of the design (§2's two refusals);
`E205` through its step 4, the permutation, which waits on its step 3, on the
`Bits n` family's row and on `records/author-calls.md:668`
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:164-205`); the `Bits n`
family itself, ruled at `records/author-calls.md:626` with no roster row and no
code. `E205` step 1 is being built now and unblocks none of these.

### Step 1: the module, the states, and the unlabelled sponge. Rests on refusals 1 and 2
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

### Step 2: `digest`. Waits on step 1 and on `K27`
- **Target:** `lib/crypto/keccak-sponge.chiral`, def `digest`; the gate.
- **Change:** `digest` takes a fixed-length label and a message and returns the
  label's length of output, one shot over `start`, `absorb`, `finish`, `squeeze`
  and `end`.
- **Gate rows:** check 6's first half on `digest`, against check 1's answer for
  the encoded input.
- **Size:** S, about 20 module lines and 40 gate lines.
- **Waits on:** `K27`'s length index (`docs/arcs/crypto-primitives-arc.md:228`),
  and step 3 for `start`.

### Step 3: `start` and the label. Waits on step 1 and on `K23`
- **Target:** `lib/crypto/keccak-sponge.chiral`, def `start`; the gate.
- **Change:** `start` takes `K23`'s label and returns an absorbing state at the
  root with the label's encoding absorbed. It is the one way a caller reaches a
  state, by whatever carrier the revisit settles for refusal 2.
- **Gate rows:** check 6's label rows: two labels over one input differ; the
  output equals SHAKE256 of the label's encoding and the message, against step
  1's unlabelled sponge.
- **Size:** S, about 15 module lines and 40 gate lines.
- **Waits on:** `K23`'s label type and encoding (`docs/arcs/crypto-primitives-arc.md:224`).

### Step 4: check 7's negative compile rows. Waits on steps 1 and 3, and on the revisit owed at `records/crypto-primitives.md:146`
- **Target:** `tools/test/keccak-sponge.sh` only.
- **Change:** scratch programs that must fail to elaborate: absorb after finish;
  one state squeezed twice; a capacity, a suffix or a round count supplied to an
  entry. Each row reads the diagnostic, and a positive twin of each compiles.
- **Size:** M, about 100 gate lines.
- **Waits on:** refusal 1's revisit for the double-squeeze row and its mutant;
  the `:146` revisit for the capacity, suffix and round count rows, whose "no"
  reopens them.

### Step 5: `derive`. Waits on steps 2 and 3, on `K36`, and on the custody probe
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
| 7 | negative compile rows: absorb after finish; one state squeezed twice; a capacity, suffix or round count supplied (`docs/translations/keccak-sponge.md:364`) | 4 | as designed, the field made quantity ω, which §2 shows convicts nothing. The revisit names the replacement |

- **Baseline:** no `lib/crypto/keccak-sponge.chiral`, no
  `tools/test/keccak-sponge.sh`, no phase 39. Phase 31 runs `crypto.sh`
  (`tools/test/run-tests.sh:367`) and is untouched.
- **Expected:** after step 1, checks 1 to 5 print `ok` on all 256 entries and
  each of their six mutants turns at least one row red. After step 5, every row
  of checks 1 to 7 prints `ok` and every mutant is red.
- **Named phase:** "the SHAKE256 sponge (E206)", `keccak-sponge.sh`, phase 39.
- **Mutant:** each row of the table, by `sed` in a scratch `lib/` copy; a `sed`
  that changes nothing refuses the run (`tools/test/crypto.sh:55-61`). Check 7's
  mutant waits on the revisit, since the one designed is unconvictable.
- **Done when:** `tools/test/keccak-sponge.sh` exits 0 with every row `ok` and
  every listed mutant red, and `tools/test/run-tests.sh` shows phase 39 green.

## 5. Residue and links

- **Blocking:** the revisit of `docs/arcs/parts/crypto-primitives-K4.md`
  against §2's two refusals, this SPEC its trigger.
- **Open for the author, carried:** key derivation at capacity 512
  (`docs/arcs/parts/crypto-primitives-K4.md:304`); whether refusal by absence
  meets requirement 2 (`records/crypto-primitives.md:146`, design `:318`).
- **Deliberately unbuilt:** the MAC (`K19`, `records/author-calls.md:639`); the
  commitment's type (`K50`); the label's encoding (`K23`); output lengths
  (`K27`); the derived key's index (`K36`); the derivation tree (`K35`);
  password hashing (`K34`); constant time (`K54`); vectors as data (`K24`);
  allocation (`K20`); in-place update (`K52`); position class (`K33`); a published
  scheme that calls another FIPS 202 instance (`K7`, `K10`); the secrecy label
  (`docs/arcs/crypto-primitives-arc.md:1186-1189`).
- **Follow-on:** `E205` (the permutation, through its step 4). The `Bits n`
  family has no roster row; `records/author-calls.md:626` owes one.
- **Related:** [[arcs/parts/crypto-primitives-K4]], [[translations/keccak-sponge]],
  [[translations/keccak-p]], [[elements/specs/E205-keccak-p-1600-nr-five-SPEC]],
  [[arcs/crypto-primitives-arc]], [[records/author-calls]].
