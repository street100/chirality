---
element: E250
slug: byte-order-at-every-load
title: "**Byte order at every load and store of Bits n: load-le, load-be, store-le and store-be at each admitted width, the order in the …"
design: arcs/parts/crypto-primitives-K67.md
status: draft
updated: 2026-10-14
---

# E250 SPEC: **Byte order at every load and store of Bits n: load-le, load-be, store-le and store-be at each admitted width, the order in the …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K67.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program reads a `Bits 64` or `Bits 32` word out of
  `Bytes` only by `(load-le w bs off)` or `(load-be w bs off)`, `w` a literal,
  and writes one only by `(store-le x)` or `(store-be x)`, a fresh cell of
  `w/8` bytes. Each is typed at its width and stored under a resolved name
  beside `E245`'s (`"load-le 64"`, `"store-be 32"`). A load whose word leaves
  its buffer, at a negative offset or past the cell's end, ends through the
  bounds class's one fail routine, `E176`'s. On x64 the little-endian load is
  one `mov`, the big-endian load that `mov` and a `bswap`, and the 32-bit forms
  keep `E247`'s zero-extended word. An orderless name, a host-order name, a
  non-literal width and an extern or declaration taking one of the four names
  are each refused at load by a named reason. Phase 51 shows all of it against
  the published vectors.
- **Chosen shape:** Shape A, the design's call
  (`docs/arcs/parts/crypto-primitives-K67.md:191-197`): four operations in
  `E245`'s kernel table at each admitted width, lowered by this element at the
  erase seam into an instruction of its own (decisions 1 to 3 and 7,
  `:201-203`, `:207`). The guard is two signed compares and an out-of-line
  jump to the class's fail routine (decisions 5 and 6, `:205-206`), under
  `docs/decisions/decision-bounds-trap-form.md` §4. A word alone, and no state
  map (decision 9, `:209`).
- **Non-goals:** the fail routine, its status, its line's format and how a
  site names its operation and bound (`E176`'s SPEC, the note §5); the Keccak
  state map (`crypto-primitives/K73`); the reference interpreter's arms
  (`E218`, decision 13); the loaded word's secrecy label and the public length
  (`K68`, `KL1`, decision 12); moving `E248`, ChaCha20 and Poly1305 onto the
  operations (their own revisits, §5); `movbe` (decision 6); a many-word store.

## 2. What the code forces

Read 2026-10-14 at `d43a2255` against the live files and the two audited SPECs
this element amends after they build: `E245`
(`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md`, steps in
`:214-215`'s order) and `E247`
(`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md`). No probe
was built. Neither SPEC is built, so a row that names one of their symbols
reads the SPEC line that defines it.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the kernel table, `bits-op-class` and `bits-resolved` (`E245` step 3, `:305-314`; C3 and C4, `:156-157`) | four names generated per width beside C3's (`K67.md:135-140`) | C3 generates `"<op> <w>"` per admitted width and C4 types each; at 64 alone the list holds 18 names (`:156`). Step 3a's extern refusal and step 3b's declaration refusal read `bits-op-class` by name (`:725`, `:982`) | agrees: two classes, `load` and `store`, four source names, `"load-le <w>"`, `"load-be <w>"`, `"store-le <w>"`, `"store-be <w>"` per width. At 64 alone the list reads 22. R16 and R17 to R21 reach the four names with no edit |
| a load's literal width (`K67.md:138-140`, decision 3) | elaborated away as a conversion's target is (C5, `:158`) | step 4 types `(zext t x)` from a literal `t` and drops it (`:353-358`); no clause names what refuses a non-literal `t`, and `E245`'s refusal table holds no row for it (`:169-187`). `unann-lit` reads a literal (`lib/typing/kernel.chiral:1440`) | constrains: one helper, `bits-lit-width`, reads the width argument of a load and the target of a conversion, and refuses a non-literal with one new reason, `jg-bits-width-arg` (F1). `tools/test/arity.sh:548-549` and `:571-572`, at 45 and 46 after `E245` step 4 (`E245 SPEC:1156-1159`), move to 46 and 47 |
| `base-senv` (`lib/surface/parse.chiral:452`) | the four names join `E245`'s twenty-one (`K67.md:243-245`) | `(senv atoms ctors datas globals prims)`, prims the fifth field (`lib/surface/surface.chiral:75-84`) | agrees: four names in the prims list |
| `Bytes` as a type value | the load's type `(-> Bytes I64 (Bits w))` | `Bytes` is an atom of `base-senv` and evaluates to `(v-primty "Bytes")` (`lib/typing/kernel.chiral:29`) | agrees |
| `prim-table` and `bits-sigs` (`lib/lowering/compile-back.chiral:62-64`; `E247` step 2, `:160-161`) | signatures appended inside `prim-table` beside `bits-sigs`, B10 green (`K67.md:248-250`) | B10 compares `bits-resolved`'s names with `bits-sigs`'s (`E247 SPEC:266-267`, `:285`) | constrains: the eight signatures go inside `bits-sigs`'s own list, generated from `bits-mem-all`, so B10's fixture reads one list and stays green at 45 names, 22 at 64. A list beside it would leave B10 red the moment step 1's names land. So the kernel names and the signatures land in one commit |
| `op-parse` and `bits-parse` (`lib/lowering/tal/erase.chiral:90-107`; `E247` step 2, `:172-175`) | the load is no `Op` (decision 7) | `bits-parse` answers `(none)` for any word outside `bits-op-all` (`E247 SPEC:173-175`), so `"load-le 64"` falls through it | agrees: a new parse, `bits-mem-parse`, inverting `bits-mem-name` by search over `bits-mem-all`, `E247`'s form for `bits-op-word` (`:75`). One spelling below the kernel |
| `lowerable-prim?` (`lib/lowering/compile-back.chiral:276-284`) | the names enter it (`K67.md:245-246`) | it names `"bget"`, `"blen"` and `"str-len"` by string after `op-parse` and `prim2lib` (`:281-283`) | agrees: a `bits-mem-parse` arm at `:281`, before the `"bget"` test |
| the lowered instruction's sites (`K67.md:146-148`, decision 7: ten files) | a new constructor in `i-bget`'s, `ti-bget`'s and `n-bget`'s sums and their arms in `ssa`, `reify`, `eval`, `check`, `optimize` and `emit-core` | `bget` reaches the TAL as `i-prim "bget"` (`lib/lowering/upper/lower.chiral:220`) and becomes `n-bget` only at `erase-prim` (`erase.chiral:163-166`); the TAL check types an `i-prim` by its signature (`lib/lowering/tal/check.chiral:206`), the optimizer folds only the five arithmetic names (`lib/lowering/upper/optimize.chiral:61-66`) and drops an unused `i-prim` (`:170`) | constrains, to fewer sites: the four names ride `i-prim` above erase as `bget` does, so `ssa`, `check`, `eval` and `optimize` gain no arm, and decision 8's drop holds by the `i-prim` arm. The instruction of its own sits in `NInstr` (`lib/typing/erased-nf.chiral:26-36`) and `TInstr` (`lib/lowering/tal/ir.chiral:19-34`), with arms in `reify` (`lib/lowering/tal/reify.chiral:25-35`) and `emit-core`'s three exhaustive matches, `cenv-step`, `res-def-kill` and `emit-instr` (`lib/lowering/mach/emit-core.chiral:46-60`, `:111-125`, `:146-172`). No `prog/` or `tools/` file matches either sum exhaustively (`grep` for their constructors, 2026-10-14) |
| the `Mach` record (`lib/lowering/mach/mach.chiral:26-62`) | `x64` encoders (`K67.md:258-260`) | `emit-core` reaches a target only through `Mach`'s fields; the record has 37, each accessor matching all of them by position (`:64-137`), and two instances build it, `x64` (`lib/lowering/x64/mach.chiral:1680`) and the listing (`lib/lowering/listing/mach.chiral:51`) | constrains, at a cost the design did not price: each new field adds a binder to all 37 accessors and an entry to both instances (F4). Two fields, `bwr` (step 2) and `bld` (step 3) |
| the store's fresh cell (decision 6, `K67.md:206`) | `bswap`, then `89 /r` into a fresh cell, after `x-bnw` (`:259`) | a cell is allocated only through `Alloc`'s `alo-bytes` from a length slot (`lib/memory/alloc.chiral`; `emit-core.chiral:163`), fixed or growing by discipline; `erase-instr-onto` already expands one `i-prim` into several erased nodes (`erase.chiral:218-232`) | constrains: the store erases to three nodes onto the tail, `(n-const dst w/8)`, `(n-bnew dst dst)` and `(n-bwr dst src w e)`. The length rides in `dst`'s own slot, which `x-bnw` and `x-gbnw` read before they write `dst` (`lib/lowering/x64/mach.chiral:657-689`, `:691-701`), so the allocator keeps its discipline and no register is added (F2) |
| the jump to the fail routine | a conditional jump out of line (decision 5) | `e-jcc` is a rel32 `0F cc` to a label (`lib/lowering/mach/asm-reloc.chiral:23`, `:114`), 6 bytes, and the label namespace is flat, as the arena's slow path reaches `nb-arena-grow` (`mach.chiral:543-559`) | agrees: each bound is one `(a-rel 6 (e-jcc cc) <label>)` |
| the guard's registers and the clobber table (`mach.chiral:1405-1465`) | nothing | the default key answers `clb-rcx`; `"bpt"` already writes `rdx` and sits in `clb-rdx-rcx` (`:1456-1458`). The live `emit` runs no argument residency (`lib/lowering/x64/emit.chiral:11-12`), so a wrong key is a miscompile only under `emit-param` (`:14-15`), which `tools/test/mul-widen.sh:89-97` grades by reading `x64-clobbers`' own answer | constrains: the guard holds the length less `w/8` in `rdx`, so the load's key `"bld"` joins `clb-rdx-rcx`; the store's `"bwr"` writes `rax` and `rcx` and takes the default. G9 reads both answers, the `mul-widen.sh` form |
| R1 at 32 (`E247` C1 and R1; `K71.md:347`) | the 32-bit `mov` and `bswap` write a 32-bit register (decision 10) | FD-129 (`records/findings.md:4285`): a 32-bit write zero-extends, X86SDMV1:4338 | agrees: both 32-bit forms drop REX.W, and G6 holds it |
| the compiler's closure | no compiler def applies the four names (`K67.md:261-262`) | `bits-resolved` and the guard are compiled by the closure and applied by none of its defs | agrees: steps 1 and 2 expect `C1 == C2`; step 3 does too under naming form (i), and `C2 == C3` under form (ii), whose stubs change every image's trailing material (F3) |

**The fail routine's naming form.** `E176` has no SPEC (`docs/elements/ledger.md:318`,
`design`), and the note leaves its naming among three forms (§5). The site this
SPEC emits is the same under the first two: a `jl` and a `jg`, each a rel32
jump to a label for the pair of operation and bound, 6 bytes a bound.

- **(i) an entry per pair.** The label is `E176`'s entry for the pair, 16
  entries for this element's eight operations and two bounds. Whoever builds
  them, `E176` from a list or this element's step 3 in `E176`'s form, the
  site does not change.
- **(ii) an argument set at the site.** The label is a cold stub, one per pair
  per program, in `x-fin` (`mach.chiral:543`): `mov edi, imm32` naming the
  pair, then `jmp rel32` to the routine, 10 bytes each, beside the arena's
  stub. The site keeps its 6 bytes and the argument's setup moves off the hot
  path, so the note's 12-byte count (§2) is the in-line form and this is not it.
- **(iii) Go's per-site table.** The site needs a `call` so the return address
  names it, and the image a table it lacks. Step 3's emission changes, so that
  SPEC choice is a `revisit` trigger for step 3 before it builds.

Under every form the routine is entered by a jump from inside a function's
frame and never returns. That is owed to `E176`'s SPEC, with the label
present in every image that holds a load (§5).

**The bytes.** `mov`'s cells are pinned (X86MOV:71-72, :78-79, :36-37,
:43-44). The ModRM, SIB and `jcc` bytes below are this SPEC's arithmetic,
`K71` decision 14's precedent (`E247 SPEC:88-92`), and `bswap`'s are read
unpinned (`K67.md:400-403`). The gate's rows convict a wrong byte.

| piece | 64 | 32 |
|---|---|---|
| guard, before the read | `mov rax, [rbp+ptr]`; `mov rcx, [rbp+off]` (`x-load-rax`, `x-load-rcx`); `mov rdx, [rax]` `48 8B 10`; `sub rdx, 8` `48 83 EA 08`; `test rcx, rcx` `48 85 C9` (`x-test-rcx`, `mach.chiral:257`); `jl lower` `0F 8C rel32`; `cmp rcx, rdx` `48 39 D1`; `jg upper` `0F 8F rel32` | the same, `sub rdx, 4` `48 83 EA 04` |
| the read | `mov rax, [rax+rcx+8]` `48 8B 44 08 08` | `mov eax, [rax+rcx+8]` `8B 44 08 08` |
| big-endian load | then `bswap rax` `48 0F C8` | then `bswap eax` `0F C8` |
| the store's write | `mov rax, [rbp+ptr]`; `mov rcx, [rbp+src]`; for big-endian `bswap rcx` `48 0F C9`; `mov [rax+8], rcx` `48 89 48 08` | `bswap ecx` `0F C9`; `mov [rax+8], ecx` `89 48 08` |

Both compares are signed (decision 6): over a buffer shorter than the word,
`rdx` is negative and `jg` takes every offset; an unsigned `ja` would read it
as a large bound. Lower first, so an offset failing both names the lower bound.

**Prior art.** FD-135 (`records/findings.md:4431`) pins HACL\*'s per-algorithm
`uints_from_bytes_le` and `_be` (HACLHASHDEFS:293-294) and Jasmin's one
little-endian order (JASMINEXPR:143); FD-76 (`:3045`) Go's host-order read
(HXGOSHA3:45, :56), the bug class; FD-137 (`:4473`) the out-of-line routine
behind a bounds check at Go and Rust and the inline trap at libc++ and Swift;
FD-129 the 32-bit zero extension. Queried, 2026-10-14: `grep -n -i bswap
records/findings.md` finds one line, FD-137 §6 (`:4489`), which places
`bswap`'s page outside that row; no `X86BSWAP` pin exists under
`.planning/sources/`. Owed research, unchanged from the design: the
`X86BSWAP` pin and its FD row, and decision 11's Rust `from_le_bytes` reading.
No step rests on either; G5's laws convict a wrong 64-bit `bswap`.

- **Constraints carried into §3:** the kernel names and the signatures in one
  commit; one literal-width helper with one new reason; the operations ride
  `i-prim` to erase; two `Mach` fields across 37 accessors and two instances;
  the store's length in its own `dst` slot; the load's clobber key; the guard's
  bytes independent of naming forms (i) and (ii).
- **Refusals:** none. The live code admits Shape A.

## 3. Change plan (ordered, commit-sized)

Every step edits a file in the compiler's closure, so each owes the build rule
(`docs/definitions/working-discipline.md:15-72`): build-new from the blob, the
suite, promote, a non-empty check before every `cmp`, `(ulimit -s unlimited; …)`
on every build, a stop at `C4`. Each step's rows and mutants land in its
commit.

**Waits and order.** Steps 1, 2, 3, in that order.

- **Step 1** waits on `E245` steps 1 to 4, in `:214-215`'s order (3a and 3b
  read the table this step extends), and on `E247` steps 1 to 3, since
  `bits-sigs`, `BitsW` with `bw32`, B10 and `bits-widths` at 32 are all
  read here.
- **Step 2** waits on step 1 and on `E248` step 4 (`pin-open`,
  `docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211`), which
  brings its step 2's word parsers. A store reads no byte outside its own
  fresh cell and needs no guard (decision 5), so it builds ahead of the routine.
- **Step 3** waits on step 2 and on `E176`'s fail routine as a commit of its
  own, complete with its gate rows, ahead of the trap commit at `nb-bslice`
  that `diagnostics/L6`'s audit gates (`K67.md:313-315`;
  `docs/decisions/decision-bounds-trap-form.md` §4). It waits too on `E176`'s
  SPEC fixing the naming form: (i) or (ii) builds as written, and (iii) is a
  `revisit` of this step (§2). No load lowers before the guard: an unguarded
  load, or one ending by `ud2` in the meantime, is the stand-in the note
  refuses (§4, *"Proper or not at all"*).

### Step 1: the names, their types and their signatures
- **Target:** `lib/typing/kernel.chiral`: `bits-op-class`, `bits-resolved`
  and `bits-op-ty` (`E245` step 3), the `Bits` rule's conversion clause
  (`E245` step 4), new `bits-lit-width`. `lib/typing/diag.chiral`, `Judg` and
  `dg-judg-msg`. `lib/surface/parse.chiral:452`. `lib/prelude/prelude.chiral`,
  beside `E247`'s `BitsW`: new `BitsEnd` `(end-le) (end-be)`, `BitsMem`
  `(bm-load (e BitsEnd) (w BitsW)) (bm-store (e BitsEnd) (w BitsW))`,
  `bits-mem-name`, `bits-mem-all` over `bits-w-all`, `bits-mem-parse`.
  `lib/lowering/compile-back.chiral`, `bits-sigs` (`E247` step 2, inside
  `prim-table`, `:62-64`). `tools/test/arity.sh:548-549`, `:571-572`.
- **Change:**
  - `bits-op-class` gains `load-le` and `load-be` under class `load`,
    `store-le` and `store-be` under class `store`. `bits-resolved` generates
    `"load-le <w>"`, `"load-be <w>"`, `"store-le <w>"` and `"store-be <w>"`
    for each `w` in `bits-widths`, typed `(-> Bytes I64 (Bits w))` and
    `(-> (Bits w) Bytes)` at quantity ω and seat pure.
  - **The rule, a load.** The first operand passes `bits-lit-width`: a
    literal `w` failing `bits-admitted?` is refused `jg-bits-width`, and a
    non-literal `jg-bits-width-arg`, "a Bits width argument is an integer
    literal". The second is checked against `(v-primty "Bytes")` and the third
    against `I64`, both at the application's seat. The answer is `(v-bits w)`,
    and `el` is `(t-app (t-app (t-prim "load-le <w>") bs) off)`, the literal
    dropped (C5). A resolved load head reads `w` from its name and checks two
    operands, so an elaborated body checks again to itself.
  - **The rule, a store.** The width is the first operand's `v-bits w`, read
    by one `infer`; any other type is refused `type mismatch`, R14's form. The
    answer is `(v-primty "Bytes")` and `el` is
    `(t-app (t-prim "store-le <w>") x)`.
  - A bare or short name takes `infer-prim`'s `jg-bits-unapplied` (R10).
    The conversion's literal target passes through the same `bits-lit-width`,
    so `(zext n x)` with `n` bound is refused `jg-bits-width-arg` (F1).
  - `jg-bits-width-arg` joins the `Bits` arms' line after
    `(jg-pure-crossing)` (`lib/typing/diag.chiral:111`); `arity.sh:548-549`
    moves 45 to 46 and `:571-572` 46 to 47, both lines of each; no container
    gains a `(why Reason)` (`tools/test/diag.sh:286-288`).
  - The four names join `base-senv`'s prims.
  - `bits-mem-name` writes `"<load|store>-<le|be> <w>"`, and `bits-mem-parse`
    inverts it by search over `bits-mem-all`. `bits-sigs` appends one
    `TalSig` per `bits-mem-all` value: a load `(tt-bytes) (tt-i64)` to
    `(tt-bits w)`, a store `(tt-bits w)` to `(tt-bytes)`.
  - `lowerable-prim?` is not touched here, so a def applying a name is
    skipped at lowering by name until steps 2 and 3, the state R15 read.
- **Gate:** phase 51 lands: `tools/test/bits-order.sh`,
  `prog/gate-bits-order.chiral`, the fixtures under `tools/test/samples/e250/`,
  and the line
  `run_phase 51 "byte order at every load and store of Bits n (E250)"   bits-order.sh`
  after phase 50's (`tools/test/run-tests.sh:402`). **Rows:** G8. **Mutants:**
  M-GEN, M-LIT. Phase 49's B10 reads 45 names on both sides, and phase 47
  reads as before.
- **Build:** the cycle, `C1 == C2`.
- **Size:** M, about 40 kernel lines, 2 in `diag.chiral`, 1 in `parse.chiral`,
  25 in the prelude, 10 in `compile-back.chiral`; the gate's first 200.

### Step 2: the stores lowered
- **Target:** `lib/typing/erased-nf.chiral` `NInstr`: `(n-bwr (ptr I64) (src I64) (w BitsW) (e BitsEnd))`.
  `lib/lowering/tal/ir.chiral` `TInstr`: `ti-bwr`, the same fields.
  `lib/lowering/tal/reify.chiral`: one arm. `lib/lowering/tal/erase.chiral`
  `erase-instr-onto` (`:218-232`). `lib/lowering/compile-back.chiral`
  `lowerable-prim?` (`:281`). `lib/lowering/mach/emit-core.chiral`
  `cenv-step`, `res-def-kill`, `emit-instr`. `lib/lowering/mach/mach.chiral`:
  the field `(bwr (-> I64 I64 BitsW BitsEnd (List Asm)))` appended after
  `gbnw`, a binder on each of the 37 accessors, `mach-bwr`.
  `lib/lowering/x64/mach.chiral`: `x-bswap-rcx`, `x-bswap-ecx`, `x-bwr`, the
  `x64` entry. `lib/lowering/listing/mach.chiral`: the entry.
- **Change:** `erase-instr-onto` reads an `i-prim` whose name
  `bits-mem-parse` answers `bm-store` and lays `(n-const dst k)`,
  `(n-bnew dst dst)`, `(n-bwr dst src w e)` onto the tail, `k` being 8 or 4,
  ahead of the crossing table's test. `lowerable-prim?` answers true for a
  `bm-store`. `emit-instr` maps `ti-bwr` to `(mach-bwr m)` under key `"bwr"`;
  `cenv-step` keeps `c`, `res-def-kill` keeps `res`, as `ti-bput` does (it
  defines no register). `x-bwr` is §2's store row. The listing prints
  `ptr[0..w/8) := store-<e> src`.
- **Gate rows:** G2, G3's and G4's store halves, G5's store laws, G10 over
  the step's fixtures. **Mutants:** M-SREV, M-SBE32, M-SBE64, M-SBSW32AT64,
  M-SLEN, M-SSIG.
- **Build:** the cycle, `C1 == C2`.
- **Size:** M, about 85 `lib/` lines, 40 of them the accessors; the gate's
  next 200.

### Step 3: the loads lowered, with the guard. Waits on `E176`'s routine commit
- **Target:** `NInstr`: `(n-bld (dst I64) (ptr I64) (off I64) (w BitsW) (e BitsEnd))`;
  `TInstr` `ti-bld`; `reify`; `erase-prim` (`erase.chiral:158-175`), an arm
  after `op-parse`'s `(none)`, before the `"bget"` test; `lowerable-prim?`;
  `emit-core`'s three matches; `Mach` field `(bld (-> I64 I64 I64 BitsW BitsEnd (List Asm)))`,
  a second binder on each accessor, `mach-bld`; `x64`: `x-bld`, `x-bswap-rax`,
  `x-bswap-eax`, the guard, the label names per §2's naming form, `"bld"` in
  `x64-clobbers`' `clb-rdx-rcx` disjunction (`mach.chiral:1455-1458`); under
  form (ii), the sixteen stubs in `x-fin`; the listing entry.
- **Change:** `erase-prim` reads a `bm-load` from `bits-mem-parse` over two
  operands as `(n-bld dst p i w e)` and refuses any other count by name, as
  `bget`'s arm does. `x-bld` is §2's guard, read and big-endian rows, then
  `x-store-rax dst`, under key `"bld"`. `ti-bld` defines `dst`.
- **Gate rows:** G1, G3's and G4's load halves, G5's round trips and load
  law, G6, G7, G9, G10. **Mutants:** M-REV, M-BE32, M-REV32, M-BE64,
  M-BSW32AT64, M-BSW64AT32, M-SX, M-W32LD, M-NOGUARD, M-OBO, M-NONEG, M-BOUND,
  M-UD2, M-JA, M-LOSTRICT, M-HISTRICT, M-CLB, M-LSIG.
- **Build:** the cycle. `C1 == C2` under form (i); under form (ii) `x-fin`
  changes every image, so `C1` differs from the tracked binary's output and
  the first agreement is `C2 == C3`.
- **Size:** L, about 110 `lib/` lines, 40 the accessors and 30 `x-fin`'s stubs
  under form (ii); the gate's next 300.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

The gate is native on E208's floor, in `prog/gate-shamir.chiral`'s shape and
the form `E245` states (`E245 SPEC:388-406`): a raw entry module
`prog/gate-bits-order.chiral`, entry `gate-bits-order-main`, importing
`evidence/gate-judge`, `evidence/expect`, `evidence/pin` and
`evidence/pin-text`, no `extern` and no `porttype`, every child through
`gj-run` under a written `Deadline`, rows `gj-row` or `ex-has`, ending in
`gj-tally`. The front end `tools/test/bits-order.sh` builds and never judges
(`tools/test/gate-judge.sh`), and hands the judge `<key> <path>` lines on
stdin. Each compiler mutant is `prog/compiler.prog` resolved over a scratch
`lib/` with one edit, named by `JB_LIB` under `CHIRALITY_NO_CACHE=1`
(`bin/chirality-resolve.sh:81`), and every fixture is rebuilt by it; a needle
matching other than once, or an edit changing nothing, is refused. G9's
fixture imports `lowering/x64/mach` and is resolved over the same `JB_LIB`.
Each mutant runs over every row and pins its whole red set, and an empty red
set reads red as a survivor (`prog/gate-shamir.chiral:649`).

**Instruments.** A run fixture follows E248's probe
(`tools/test/samples/e248_text_probe.chiral:8-16`): a child gets no argument,
so the front end writes the pin directory and a record path into a scratch
copy's `Str` defs. The fixture reads its input pin lines through
`gj-read-path` and parses them with `evidence/pin-text`, `pin-hex` and
`pin-state` for bytes and E248 step 2's word parser for words. It writes its
records through `gj-write-path` (PRB-118, `records/lenses/problems.md:1658`),
stdout carrying the write's result. A word is recorded as `bits->i64` in
decimal at 64 and as `(bits->i64 (zext 64 x))` at 32; a cell as its length
and its bytes in lowercase hex. The judge opens each pin with `pin-open` and
the digest copied from its `.meta` (`E248 SPEC:211-221`), parses the expected
side itself and compares under `pin-prov`. A law row exits 0, or the index of
its first failing case, `E247`'s instrument (`E247 SPEC:254-257`). The
status and the line a failing load ends with are read from `E176`'s SPEC.

**Rows.**

| # | row | step |
|---|---|---|
| G1 | KECCAKIV1600:865's 200 bytes under `load-le 64` at offsets 0 to 192 by 8 equal the 25 lanes at `:868-872`, lane 0 `F1258F7940E1DDE7` | 3 |
| G2 | the 25 lanes of `:868-872` at `Bits 64`, each under `store-le 64`, each cell of length 8, concatenated equal `:865` | 2 |
| G3 | the 64-byte block of `"abc"` padded under FIPS 180-4 (a `0x80` byte, zeros, the 64-bit length 24), built by the fixture and by the judge under `pv-meaning`: `load-be 32` at 0 to 60 by 4 equals SHA256EX:19-34, W[0] `61626380`; and those sixteen words under `store-be 32` equal the block | 2 (store), 3 (load) |
| G4 | the bytes 0 to 31 of RFC8439:528-529 under `load-le 32` at 0 to 28 by 4 equal the eight words of RFC8439:542-543; and those words under `store-le 32` equal the bytes | 2 (store), 3 (load) |
| G5 | at each width and order, over G1's, G3's and G4's buffers at every offset those rows read: `store(load(b, i))` equals `bslice b i (i + w/8)` and `load(store x, 0)` equals `x` (step 3). At 64 big-endian, over the 25 lanes: `load-be 64` of a lane's eight bytes reversed equals `load-le 64` of them (step 3), and `store-be 64 x` equals `store-le 64 x` reversed (step 2), `store-be 32 x` likewise at 32 | 2, 3 |
| G6 | `(bits->i64 (zext 64 (load-le 32 b 0)))` over `00 00 00 80` is 2147483648, and `load-be 32` over `80 00 00 00` the same | 3 |
| G7 | each of the eight loads, over a 16-byte buffer at offset `16 − w/8 + 1` and at −1, and over a buffer of `w/8 − 1` bytes at 0: the process ends with the class's status and one stderr line naming the load, `load-le 64` and the rest, and the upper bound at the first and third, the lower at −1. At `16 − w/8` it returns the word. Each fixture uses its word; the front end writes the case into the scratch copy | 3 |
| G8 | refused at load: `(load 64 bs 0)` and `(load-ne 64 bs 0)`, "unknown name"; `(load-le 16 bs 0)`, `jg-bits-width`; `(load-le n bs 0)` and `(zext n x)` with `n` a parameter, `jg-bits-width-arg`; `(load-le 64 i 0)` at `i : I64` and `(store-le i)`, `type mismatch`; `load-le` bare and `(load-le 64 bs)`, `jg-bits-unapplied`; `(extern load-le (-> Bytes I64 I64))`, `jg-extern-bits-op`; `(def store-be (-> I64 I64) (lam (x) x))`, `jg-decl-bits-op`. Accepted, exit 0: one uncalled def per name at each width | 1 |
| G9 | `(x64-clobbers "bld")` answers `{2, 3}` and `(x64-clobbers "bwr")` `{3}`, read from the module under test, `tools/test/mul-widen.sh`'s rung 3 | 3 |
| G10 | `prog/optimizer-census.prog` over each run fixture's blob: every `err` line of the one class `tools/test/opt-census.sh:60-62` pins, `E247`'s B9 form | 2, 3 |

**Mutants**, each a one-edit compiler. The red set is the rows' reading;
each is measured on the step that lands it and pinned there, and a set that
differs is a finding reported with both.

| # | the edit | red at |
|---|---|---|
| M-GEN | the four names left out of `bits-op-class` and `bits-resolved` | G8's extern and def rows load; G8's acceptance row "unknown name"; once later steps land, every run row |
| M-LIT | `bits-lit-width` reads a non-literal as 64 | G8's two non-literal rows |
| M-SREV | `store-le 64` with `bswap rcx` | G2 at lane 0; G5's 64 LE round trip; the 64 store law |
| M-SBE32 | `store-be 32` without `bswap ecx` | G3's store at W[0]; G5's 32 BE round trip; the 32 store law |
| M-SBE64 | `store-be 64`'s `bswap` emits nothing | G5's 64 store law |
| M-SBSW32AT64 | `store-be 64`'s `bswap` without REX.W | G5's 64 store law |
| M-SLEN | the store's length 8 at every width | G3's and G4's store halves, on length |
| M-SSIG | the store's signature takes `(tt-i64)` | G10 |
| M-REV | `load-le 64` with `bswap rax` | G1 at lane 0, `E7DDE140798F25F1` read for `F1258F7940E1DDE7`; G5's 64 LE round trip and load law |
| M-BE32 | `load-be 32` without `bswap eax` | G3 at W[0], `0x80636261` read for `0x61626380`; G5 |
| M-REV32 | `load-le 32` with `bswap eax` | G4 at the first word; G5; G6's LE row |
| M-BE64 | the 64-bit `bswap` emits nothing at both halves | G5's two 64 laws; the round trip stays green |
| M-BSW32AT64 | the 64-bit `bswap` without REX.W at both halves | G5's two 64 laws |
| M-BSW64AT32 | `load-be 32`'s `bswap` with REX.W | G3 at W[0]; G6's BE row |
| M-SX | the 32-bit read as `movsxd`, `48 63 44 08 08` | G6's LE row, −2147483648 |
| M-W32LD | the 32-bit read with REX.W | G4 at the first word, its upper half `07060504` |
| M-NOGUARD | both compares and jumps removed | G7, all three failing rows complete |
| M-OBO | `sub rdx, w/8 − 1` | G7 at `16 − w/8 + 1` and over `w/8 − 1` bytes, at each load |
| M-NONEG | the lower compare and its jump removed | G7 at −1 |
| M-BOUND | the two labels swapped | G7 at all three, on the line |
| M-UD2 | each jump replaced by `jge +2; ud2` and `jle +2; ud2` | G7 at all three, SIGILL and no line |
| M-JA | the upper jump as `ja`, `0F 87` | G7 over `w/8 − 1` bytes, which completes, and at −1, whose line names the upper bound |
| M-LOSTRICT | the lower jump as `jle`, `0F 8E` | G1, G3, G4 at offset 0; G7's returning row |
| M-HISTRICT | the upper jump as `jge`, `0F 8D` | G1 at 192, G3 at 60, G4 at 28; G7's returning row |
| M-CLB | `"bld"` left at the default key | G9 |
| M-LSIG | the load's signature returns `(tt-i64)` | G10 |

- **Baseline:** no `tools/test/bits-order.sh`. `run_phase` lines stop at 45
  and 50 committed, with 46 uncommitted (`tools/test/run-tests.sh:400-402`);
  47 to 49 are claimed by `E245`, `E244` and `E247` and unregistered. `E249`
  registers no phase (`docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md:243-246`),
  so 51 is the first number free in `run-tests.sh`, `.planning/`, `docs/` and
  `records/`.
- **Expected:** after step 1, G8 `ok` with M-GEN and M-LIT red; after step 2,
  G2, the store halves, the store laws and G10 `ok`, each step-2 mutant red;
  after step 3, every row `ok` and every mutant red.
- **Named phase:** 51, "byte order at every load and store of Bits n (E250)",
  `bits-order.sh`.
- **Done when:** `prog/gate-bits-order.chiral`'s `gj-tally` exits 0 through
  `tools/test/bits-order.sh` with every row `ok` and every mutant red, the
  suite shows phase 51 green with phases 47, 49 and 50 as before, and each
  step's fixpoint held as §3 states.

## 5. Residue and links

- **Deliberately unbuilt:** the fail routine, status, line and naming form,
  `E176`; the state map, `crypto-primitives/K73`; the reference interpreter's
  arms, `E218`; the label and the public length, `K68` and `KL1`; `bget`'s
  own trap, `diagnostics/L7`; a bank for words and byte order (`K71.md:475`),
  owed to a bank run.
- **Owed outside this file, none written by this run:**
  - `E245` SPEC §5: a link. After step 4 this element's step 1 adds four
    names per width to `bits-op-class`, `bits-resolved`, C4 and `base-senv`;
    C3's count at 64 reads 22; a conversion's non-literal target is refused
    `jg-bits-width-arg` through `bits-lit-width` (F1); `arity.sh`'s pins
    read 46 and 47.
  - `E247` SPEC §5: a link. `bits-sigs` gains the eight memory signatures,
    so B10 reads 45 names, 22 at 64; `x64-clobbers` gains `"bld"`; the residue
    line at `:346-347` and `K71.md:473`, the 32-bit load, is discharged by G6.
  - `E176`'s SPEC, which does not exist: the routine entered by a jump from
    inside a frame and never returning; its label in every image that holds a
    load; the naming form, with (iii) a `revisit` trigger for step 3; under
    (i), the sixteen entries for this element's pairs; the routine as a commit
    of its own ahead of the trap commit (`K67.md:315`).
  - `E248` SPEC: a `revisit` after step 3 builds, its load and store moved
    onto `load-be 32` and `store-be 32` (`K67.md:332-343`).
  - `crypto-primitives/K57`, `K58`: ChaCha20's and Poly1305's word reads and
    writes become `load-le 32` and `store-le 32` when they move onto `Bits 32`.
  - `E206` SPEC step 1 and `E244` SPEC §2: the lane load from this element
    and the state map from `K73` (`K67.md:317-326`).
  - Research, one `FD` row: the `X86BSWAP` pin by `tools/xlat/xlat.sh`,
    beside Vol. 2's ModRM and SIB table for `[rax+rcx+8]` and the `Jcc` page
    for `8C` and `8F`, joined to decision 11's Rust `from_le_bytes`.
  - Phase 51: if `E249` later claims a number, it takes 52; were it to take
    51, this element's line moves to 52, a clerical edit.
- **FLAGs, for the audit.**
  - **F1.** *`bits-lit-width` serves the load and `E245`'s conversion, so
    this element names a reason for a non-literal conversion target, which
    `E245` left unnamed (`E245 SPEC:353-358`, `:169-187`). One event, one
    reason, by regularity; it adds no `E245` row and moves none. The audit
    tests whether that reach into `E245`'s rule is this element's.*
  - **F2.** *The store's length rides in its own `dst` slot, read by `x-bnw`
    and `x-gbnw` before they write `dst` (`mach.chiral:657-701`). A change to
    either allocator that wrote `dst` first would allocate a cell sized by a
    pointer. G2's and G3's length checks convict it.*
  - **F3.** *Under naming form (ii) the stubs sit in `x-fin`, so every image
    changes and step 3's first agreement is `C2 == C3`.*
  - **F4.** *The design sized about 210 `lib/` lines over fourteen files
    (`K67.md:239`). The live sites read about 275: four of its files need no
    arm (§2), and `Mach`'s 37 positional accessors and the listing instance,
    which it did not count, take two binders each.*
- **Follow-on:** `E248`'s revisit; `K57`, `K58`; `K73`; `E206`, `E244`.
- **Related:** [[arcs/crypto-primitives-arc]],
  [[arcs/parts/crypto-primitives-K67]],
  [[elements/specs/E245-spelled-width-family-bits-n-SPEC]],
  [[elements/specs/E247-bits-n-familys-lowering-width-SPEC]],
  [[elements/specs/E248-pin-reader-sha-256-that-SPEC]],
  [[decisions/decision-bounds-trap-form]], [[definitions/working-discipline]],
  [[records/findings]].

**Next step.** `pipeline-audit` at SPEC level on this file. Steps 1 and 2 can
build once their waits clear; step 3 waits on `E176`'s SPEC and its routine
commit.
