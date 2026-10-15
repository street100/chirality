---
element: E250
slug: byte-order-at-every-load
title: "**Byte order at every load and store of Bits n: load-le, load-be, store-le and store-be at each admitted width, the order in the …"
design: arcs/parts/crypto-primitives-K67.md
status: audited
updated: 2026-10-15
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
  (`docs/arcs/parts/crypto-primitives-K67.md:179-185`): four operations in
  `E245`'s kernel table at each admitted width, lowered by this element at the
  erase seam into an instruction of its own (decisions 1 to 3 and 7,
  `:189-191`, `:195`). The guard is two signed compares and an out-of-line
  jump to the class's fail routine (decisions 5 and 6, `:193-194`), under
  `docs/decisions/decision-bounds-trap-form.md` §4. A word alone, and no state
  map (decision 9, `:197`).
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
| the kernel table, `bits-op-class` and `bits-resolved` (`E245` step 3, `:305-314`; C3 and C4, `:156-157`) | four names generated per width beside C3's (`K67.md:123-128`) | C3 generates `"<op> <w>"` per admitted width and C4 types each; at 64 alone the list holds 18 names (`:156`). Step 3a's extern refusal and step 3b's declaration refusal read `bits-op-class` by name (`:725`, `:982`) | agrees: two classes, `load` and `store`, four source names, `"load-le <w>"`, `"load-be <w>"`, `"store-le <w>"`, `"store-be <w>"` per width. At 64 alone the list reads 22. R16 and R17 to R21 reach the four names with no edit |
| a load's literal width (`K67.md:126-128`, decision 3) | elaborated away as a conversion's target is (C5, `:158`) | step 4 types `(zext t x)` from a literal `t` and drops it (`:353-358`); no clause names what refuses a non-literal `t`, and `E245`'s refusal table holds no row for it (`:169-187`). `unann-lit` reads a literal (`lib/typing/kernel.chiral:1440`). ⚑ *2026-10-15, E245 SPEC §12: `bits-lit-width` reads a bare `(t-lit-i w)` only, since `unann-lit` accepts a literal under an annotation the stored spine never checks; an annotated width such as `(load-le (the I64 64) bs off)` is refused `jg-bits-width-arg`, which E245's mutant MA convicts* | constrains: one helper, `bits-lit-width`, reads the width argument of a load and the target of a conversion, and refuses a non-literal with one reason, `jg-bits-width-arg`. The conversion's refusal is a hole in `E245`'s own refusal set, whose owner column names `E245` for every conversion row (R11), so the helper, the reason, the row and the `tools/test/arity.sh:548-549`, `:571-572` move to 46 and 47 are `E245` step 4's, by a revisit owed before that step builds (§5); this element's load reuses them (F1, settled at audit) |
| `base-senv` (`lib/surface/parse.chiral:452`) | the four names join `E245`'s twenty-one (`K67.md:231-233`) | `(senv atoms ctors datas globals prims)`, prims the fifth field (`lib/surface/surface.chiral:75-84`) | agrees: four names in the prims list |
| `Bytes` as a type value | the load's type `(-> Bytes I64 (Bits w))` | `Bytes` is an atom of `base-senv` and evaluates to `(v-primty "Bytes")` (`lib/typing/kernel.chiral:29`) | agrees |
| `prim-table` and `bits-sigs` (`lib/lowering/compile-back.chiral:62-64`; `E247` step 2, `:160-161`) | signatures appended inside `prim-table` beside `bits-sigs`, B10 green (`K67.md:236-238`) | B10 compares `bits-resolved`'s names with `bits-sigs`'s (`E247 SPEC:266-267`, `:285`) | constrains: the eight signatures go inside `bits-sigs`'s own list, generated from `bits-mem-all`, so B10's fixture reads one list and stays green at 45 names, 22 at 64. A list beside it would leave B10 red the moment step 1's names land. So the kernel names and the signatures land in one commit |
| `op-parse` and `bits-parse` (`lib/lowering/tal/erase.chiral:90-107`; `E247` step 2, `:172-175`) | the load is no `Op` (decision 7) | `bits-parse` answers `(none)` for any word outside `bits-op-all` (`E247 SPEC:173-175`), so `"load-le 64"` falls through it | agrees: a new parse, `bits-mem-parse`, inverting `bits-mem-name` by search over `bits-mem-all`, `E247`'s form for `bits-op-word` (`:75`). One spelling below the kernel |
| `lowerable-prim?` (`lib/lowering/compile-back.chiral:276-284`) | the names enter it (`K67.md:233-235`) | it names `"bget"`, `"blen"` and `"str-len"` by string after `op-parse` and `prim2lib` (`:281-283`) | agrees: a `bits-mem-parse` arm at `:281`, before the `"bget"` test |
| the lowered instruction's sites (`K67.md:134-136`, decision 7: ten files) | a new constructor in `i-bget`'s, `ti-bget`'s and `n-bget`'s sums and their arms in `ssa`, `reify`, `eval`, `check`, `optimize` and `emit-core` | `bget` reaches the TAL as `i-prim "bget"` (`lib/lowering/upper/lower.chiral:220`) and becomes `n-bget` only at `erase-prim` (`erase.chiral:163-166`); the TAL check types an `i-prim` by its signature (`lib/lowering/tal/check.chiral:206`), the optimizer folds only the five arithmetic names (`lib/lowering/upper/optimize.chiral:61-66`), and `dead`'s `droppable?` drops an unused `i-prim` (`:170`), but the shipping path runs `fold` alone and excludes `dead` (`lib/lowering/compile-back.chiral:243-247`, `:222-230`), so an unread `bget` at 2^40 still exits 139 and an unread `bslice` still exits 1 (`crypto-primitives-K74.md:68-69`, P1, P2) | constrains, to fewer sites: the four names ride `i-prim` above erase as `bget` does, so `ssa`, `check`, `eval` and `optimize` gain no arm, and an unread load is kept and runs its guard, decision 8: no pass on the shipping path drops it, and `E17`'s repair of `dead` keeps it (PRB-122). G7's unread rows and M-DCE hold it. ⚑ *2026-10-15, PRB-122: this cell read "and decision 8's drop holds by the `i-prim` arm"; the drop holds of `dead` alone, which the shipping path excludes, and an out-of-range load's ending is its observable.* The instruction of its own sits in `NInstr` (`lib/typing/erased-nf.chiral:26-36`) and `TInstr` (`lib/lowering/tal/ir.chiral:19-34`), with arms in `reify` (`lib/lowering/tal/reify.chiral:25-35`) and `emit-core`'s three exhaustive matches, `cenv-step`, `res-def-kill` and `emit-instr` (`lib/lowering/mach/emit-core.chiral:46-60`, `:111-125`, `:146-172`). No `prog/` or `tools/` file matches either sum exhaustively (`grep` for their constructors, 2026-10-14) |
| the `Mach` record (`lib/lowering/mach/mach.chiral:26-62`) | `x64` encoders (`K67.md:246-248`) | `emit-core` reaches a target only through `Mach`'s fields; the record has 37, each accessor matching all of them by position (`:64-137`), and two instances build it, `x64` (`lib/lowering/x64/mach.chiral:1680`) and the listing (`lib/lowering/listing/mach.chiral:51`) | constrains, at a cost the design did not price: each new field adds a binder to all 37 accessors and an entry to both instances (F4). Two fields, `bwr` (step 2) and `bld` (step 3) |
| the store's fresh cell (decision 6, `K67.md:194`) | `bswap`, then `89 /r` into a fresh cell, after `x-bnw` (`:247`) | a cell is allocated only through `Alloc`'s `alo-bytes` from a length slot (`lib/memory/alloc.chiral`; `emit-core.chiral:163`), fixed or growing by discipline; `erase-instr-onto` already expands one `i-prim` into several erased nodes (`erase.chiral:218-232`) | constrains: the store erases to three nodes onto the tail, `(n-const dst w/8)`, `(n-bnew dst dst)` and `(n-bwr dst src w e)`. The length rides in `dst`'s own slot, which `x-bnw` and `x-gbnw` read before they write `dst` (`lib/lowering/x64/mach.chiral:657-689`, `:691-701`), so the allocator keeps its discipline and no register is added (F2) |
| the jump to the fail routine | a conditional jump out of line (decision 5) | `e-jcc` is a rel32 `0F cc` to a label (`lib/lowering/mach/asm-reloc.chiral:23`, `:114`), 6 bytes, and the label namespace is flat, as the arena's slow path reaches `nb-arena-grow` (`mach.chiral:543-559`) | agrees: each bound is one `(a-rel 6 (e-jcc cc) <label>)` |
| the guard's registers and the clobber table (`mach.chiral:1405-1465`) | nothing | the default key answers `clb-rcx`; `"bpt"` already writes `rdx` and sits in `clb-rdx-rcx` (`:1456-1458`). The live `emit` runs no argument residency (`lib/lowering/x64/emit.chiral:11-12`), so a wrong key is a miscompile only under `emit-param` (`:14-15`), which `tools/test/mul-widen.sh:89-97` grades by reading `x64-clobbers`' own answer | constrains: the guard holds the length less `w/8` in `rdx`, so the load's key `"bld"` joins `clb-rdx-rcx`; the store's `"bwr"` writes `rax` and `rcx` and takes the default. Under naming form (ii) the stub's `mov edi` runs only on the path that never returns, so no key names `rdi`. G9 reads both answers, the `mul-widen.sh` form |
| R1 at 32 (`E247` C1 and R1; `K71.md:347`) | the 32-bit `mov` and `bswap` write a 32-bit register (decision 10) | FD-129 (`records/findings.md:4285`): a 32-bit write zero-extends, X86SDMV1:4338 | agrees: both 32-bit forms drop REX.W, and G6 holds it |
| the compiler's closure | no compiler def applies the four names (`K67.md:249-250`) | `bits-resolved` and the guard are compiled by the closure and applied by none of its defs | agrees: steps 1 and 2 expect `C1 == C2`; step 3 does too under naming form (i), and `C2 == C3` under form (ii), whose stubs change every image's trailing material (F3) |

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

**`E204`'s closed library.** `E204` refuses emit when a `native-lib`
routine holds a `ti-sys` or calls a routine outside `native-lib`
(`lib/lowering/compile-emit.chiral:292-297`, `:310-315`, `:350-351`). It
walks `native-lib`'s `TInstr` alone, and this element's guard is an
`a-rel` jump inside the object program's code, below `TInstr`, so no
`plib-*` arm reads it. The class's routine writes a line and exits, so it
holds a `ti-sys` and sits outside `native-lib`, which `link-lib` admits
whole into every image (`:349`). The conflict is `nb-bslice`'s call, which
`E176`'s SPEC settles for the class
(`docs/decisions/decision-bounds-trap-form.md:182`); this element's site
and its wait do not move.

**The bytes.** `mov`'s cells are pinned (X86MOV:71-72, :78-79, :36-37,
:43-44). The ModRM, SIB and `jcc` bytes below are this SPEC's arithmetic,
`K71` decision 14's precedent (`E247 SPEC:88-92`), and `bswap`'s are read
unpinned (`K67.md:388-391`). The gate's rows convict a wrong byte. M-SX's ⚑ *2026-10-15: pinned, FD-140 (`records/findings.md:4529`; X86SDMV2:11682-11683, X86BSWAP:15, :22, :61-68; X86SDMV2:29413, :29419; ModRM/SIB X86SDMV2:2055, :2059, :2081, :2106) and FD-141 (`:4553`; RUSTU64:1240, :1251, :1262); every byte confirmed.*
`movsxd` cell is pinned, X86MOVSXD:65 "REX.W + 63 /r".

| piece | 64 | 32 |
|---|---|---|
| guard, before the read | `mov rax, [rbp+ptr]`; `mov rcx, [rbp+off]` (`x-load-rax`, `x-load-rcx`); `mov rdx, [rax]` `48 8B 10` (new `x-ld-rdx-cell`); `sub rdx, 8` `48 83 EA 08` (new `x-sub-rdx-imm8 k`); `test rcx, rcx` `48 85 C9` (`x-test-rcx`, `mach.chiral:257`); `jl lower` `0F 8C rel32`; `cmp rcx, rdx` `48 39 D1` (`x-cmp-rcx-rdx`, written by this step or `E252` step 2, whichever lands first); `jg upper` `0F 8F rel32` | the same, `sub rdx, 4` `48 83 EA 04` |
| the read | `mov rax, [rax+rcx+8]` `48 8B 44 08 08` (new `x-ld64-idx`) | `mov eax, [rax+rcx+8]` `8B 44 08 08` (new `x-ld32-idx`) |
| big-endian load | then `bswap rax` `48 0F C8` (`x-bswap-q 0`) | then `bswap eax` `0F C8` (`x-bswap-d 0`) |
| the store's write | `mov rax, [rbp+ptr]`; `mov rcx, [rbp+src]`; for big-endian `bswap rcx` `48 0F C9` (`x-bswap-q 1`); `mov [rax+8], rcx` `48 89 48 08` (new `x-st64-cell`) | `bswap ecx` `0F C9` (`x-bswap-d 1`); `mov [rax+8], ecx` `89 48 08` (new `x-st32-cell`). Each encoder is one line; `x-bswap-q r` and `x-bswap-d r` write `C8+r`, one def per width shared by load and store. ⚑ *2026-10-15, `E252` SPEC §6: this table named no encoder, and step 2 and 3 named four `bswap` encoders by register; a mutant needle names its encoder, and M-BE64 edits one def that both halves read* |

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
No step rests on either; G5's laws convict a wrong 64-bit `bswap`. ⚑ *2026-10-15: pinned, FD-140 (`records/findings.md:4529`; X86SDMV2:11682-11683, X86BSWAP:15, :22, :61-68; X86SDMV2:29413, :29419; ModRM/SIB X86SDMV2:2055, :2059, :2081, :2106) and FD-141 (`:4553`; RUSTU64:1240, :1251, :1262); every byte confirmed.*

- **Constraints carried into §3:** the kernel names and the signatures in one
  commit; the literal-width helper and its reason read from `E245` step 4 (F1); the operations ride
  `i-prim` to erase; two `Mach` fields across 37 accessors (38 if `E252`'s `rgd` lands first) and two instances; every mutant one edit on one line, matching once (§3, §4);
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
  read here. Its step 4 is read as revised by the `E245` revisit §5 owes, which
  lands `bits-lit-width` and `jg-bits-width-arg` with the conversion; should
  that revisit leave the refusal unnamed, this step is a `revisit` trigger
  before it builds.
- **Step 2** waits on step 1 and on `E248` step 4 (`pin-open`,
  `docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211`), which
  brings its step 2's word parsers. A store reads no byte outside its own
  fresh cell and needs no guard (decision 5), so it builds ahead of the routine.
- **Step 3** waits on step 2 and on `E176`'s fail routine as a commit of its
  own, complete with its gate rows, ahead of the trap commit at `nb-bslice`
  that `diagnostics/L6`'s audit gates (`K67.md:301-303`;
  `docs/decisions/decision-bounds-trap-form.md` §4). It waits too on `E176`'s
  SPEC fixing the naming form: (i) or (ii) builds as written, and (iii) is a
  `revisit` of this step (§2). No load lowers before the guard: an unguarded
  load, or one ending by `ud2` in the meantime, is the stand-in the note
  refuses (§4, *"Proper or not at all"*).

### Step 1: the names, their types and their signatures
- **Target:** `lib/typing/kernel.chiral`: `bits-op-class`, `bits-resolved`
  and `bits-op-ty` (`E245` step 3), the `Bits` rule's load and store arms
  beside its conversion clause (`E245` step 4, whose `bits-lit-width` they
  call). `lib/surface/parse.chiral:452`. `lib/prelude/prelude.chiral`,
  beside `E247`'s `BitsW`: new `BitsEnd` `(end-le) (end-be)`, `BitsMem`
  `(bm-load (e BitsEnd) (w BitsW)) (bm-store (e BitsEnd) (w BitsW))`,
  `bits-mem-name`, `bits-mem-all` over `bits-w-all`, `bits-mem-parse`.
  `lib/lowering/compile-back.chiral`, `bits-sigs` (`E247` step 2, inside
  `prim-table`, `:62-64`). ⚑ *Audit 2026-10-14: the target read the
  conversion clause, new `bits-lit-width`, `lib/typing/diag.chiral` and
  `tools/test/arity.sh:548-549`, `:571-572`; F1 moved them to `E245` step 4.*
- **Change:**
  - `bits-op-class` gains `load-le` and `load-be` under class `load`,
    `store-le` and `store-be` under class `store`, the four on one line of their own, so M-GEN is one edit and MD1's line is untouched. `bits-resolved` generates
    `"load-le <w>"`, `"load-be <w>"`, `"store-le <w>"` and `"store-be <w>"`
    for each `w` in `bits-widths`, typed `(-> Bytes I64 (Bits w))` and
    `(-> (Bits w) Bytes)` at quantity ω and seat pure.
  - **The rule, a load.** The first operand passes `E245`'s `bits-lit-width`:
    a literal `w` failing `bits-admitted?` is refused `jg-bits-width`, and a
    non-literal `jg-bits-width-arg`, the reason the conversion's target takes.
    The second is checked against `(v-primty "Bytes")` and the third
    against `I64`, both at the application's seat. The answer is `(v-bits w)`,
    and `el` is `(t-app (t-app (t-prim "load-le <w>") bs) off)`, the literal
    dropped (C5). A resolved load head reads `w` from its name and checks two
    operands, so an elaborated body checks again to itself.
  - **The rule, a store.** The width is the first operand's `v-bits w`, read
    by one `infer`; any other type is refused `type mismatch`, R14's form. The
    answer is `(v-primty "Bytes")` and `el` is
    `(t-app (t-prim "store-le <w>") x)`.
  - A bare or short name takes `infer-prim`'s `jg-bits-unapplied` (R10).
  - No `Judg` arm is added, so `tools/test/arity.sh` reads what `E245` step 4
    leaves (§5). ⚑ *Audit 2026-10-14: this step added `jg-bits-width-arg`
    itself, routed the conversion's target through it and moved the
    `arity.sh` pins to 46 and 47 (F1).*
  - The four names join `base-senv`'s prims.
  - `bits-mem-name` writes `"<load|store>-<le|be> <w>"`, and `bits-mem-parse`
    inverts it by search over `bits-mem-all`. `bits-sigs` appends one
    `TalSig` per `bits-mem-all` value: a load `(tt-bytes) (tt-i64)` to
    `(tt-bits w)`, a store `(tt-bits w)` to `(tt-bytes)`, in the order
    `bits-resolved` generates the same names, so B10 holds whether its fixture
    compares the two name lists as lists or as sets. The load's signature and the store's are one line each, holding `bm-load` or `bm-store` and its types, so M-LSIG and M-SSIG are one edit each.
  - `lowerable-prim?` is not touched here, so a def applying a name is
    skipped at lowering by name until steps 2 and 3, the state R15 read.
- **Gate:** phase 51 lands: `tools/test/bits-order.sh`,
  `prog/gate-bits-order.chiral`, the fixtures under `tools/test/samples/e250/`,
  and the line
  `run_phase 51 "byte order at every load and store of Bits n (E250)"   bits-order.sh`
  after phase 50's (`tools/test/run-tests.sh:402`). **Rows:** G8. **Mutants:**
  M-GEN, M-LIT. Phase 49's B10 reads 45 names on both sides, and phase 47
  reads as before; each mutant needle of phases 47 and 49 that sits in
  `bits-op-class`, `bits-resolved` or `bits-sigs` (MD1, M-SIG) still matches
  once, or that phase refuses it.
- **Build:** the cycle, `C1 == C2`.
- **Size:** M, about 35 kernel lines, 1 in `parse.chiral`, 25 in the
  prelude, 10 in `compile-back.chiral`; the gate's first 200.

### Step 2: the stores lowered
- **Target:** `lib/typing/erased-nf.chiral` `NInstr`: `(n-bwr (ptr I64) (src I64) (w BitsW) (e BitsEnd))`.
  `lib/lowering/tal/ir.chiral` `TInstr`: `ti-bwr`, the same fields.
  `lib/lowering/tal/reify.chiral`: one arm. `lib/lowering/tal/erase.chiral`
  `erase-instr-onto` (`:218-232`). `lib/lowering/compile-back.chiral`
  `lowerable-prim?` (`:281`). `lib/lowering/mach/emit-core.chiral`
  `cenv-step`, `res-def-kill`, `emit-instr`. `lib/lowering/mach/mach.chiral`:
  the field `(bwr (-> I64 I64 BitsW BitsEnd (List Asm)))` appended after
  the last field present when this step lands, `gbnw` (`mach.chiral:62`) with 37 accessors gaining a binder to read 38, or `rgd` if `E252` step 2 lands first, 38 reading 39; `mach-bwr`. ⚑ *2026-10-15, `E252` SPEC §6: this read "after `gbnw`, a binder on each of the 37 accessors", true only if this step lands first*
  `lib/lowering/x64/mach.chiral`: `x-bswap-q`, `x-bswap-d`, `x-st64-cell`, `x-st32-cell` (§2's table), `bwr-wr`, `x-bwr`, the
  `x64` entry. `lib/lowering/listing/mach.chiral`: the entry.
- **Change:** `erase-instr-onto` reads an `i-prim` whose name
  `bits-mem-parse` answers `bm-store` and lays `(n-const dst k)`,
  `(n-bnew dst dst)`, `(n-bwr dst src w e)` onto the tail, `k` being 8 or 4,
  ahead of the crossing table's test; `src` is `one-src`'s, and any other
  operand count is refused by name, as `bget`'s arm refuses its own
  (`erase.chiral:163-166`). `dst` defined twice in the erased form has the
  Unit crossing's precedent (`:223`), and `cenv-step` and `res-def-kill` kill
  `dst`'s stale fact at `ti-bnew`. `lowerable-prim?` answers true for a
  `bm-store`. `emit-instr` maps `ti-bwr` to `(mach-bwr m)` under key `"bwr"`;
  `cenv-step` keeps `c`, `res-def-kill` keeps `res`, as `ti-bput` does (it
  defines no register). `x-bwr` is §2's store row: `x-load-rax ptr`, `x-load-rcx src`, then `(bwr-wr w e)`, the write by width and order, one line per width holding both orders, 64 reading `end-le` to `x-st64-cell` and `end-be` to `(bcat (x-bswap-q 1) x-st64-cell)`, 32 the same over `x-bswap-d` and `x-st32-cell`. The store's arm in `erase-instr-onto` lays its three nodes on one line, the `n-const` count written there as `w/8`. Each step-2 mutant is then one edit on one line (§4). The listing prints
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
  appended after `bwr`, or after `rgd` if `E252` step 2 lands between this element's steps 2 and 3, a binder on each accessor, 38 reading 39, or 39 reading 40 with `rgd`; `mach-bld`; `x64`: `x-ld-rdx-cell`, `x-sub-rdx-imm8`, `x-cmp-rcx-rdx` (unless `E252` step 2 wrote it), `x-ld64-idx`, `x-ld32-idx` (§2's table), `bld-bnd`, `bld-chk`, `bld-rd`, `x-bld`,
  the label helper, which takes an operation's printed name and a bound and answers the label in `E176`'s form, shared with `E252` step 2 (unless it wrote it), and the label names per §2's naming form ⚑ *re-audit 2026-10-15: `E252` SPEC §2 and step 2 share the helper with this step, and this step did not name it*, `"bld"` in
  `x64-clobbers`' `clb-rdx-rcx` disjunction (`mach.chiral:1455-1458`); under
  form (ii), the sixteen stubs in `x-fin`; the listing entry.
- **Change:** `erase-prim` reads a `bm-load` from `bits-mem-parse` over two
  operands as `(n-bld dst p i w e)` and refuses any other count by name, as
  `bget`'s arm does. `x-bld` is §2's guard, read and big-endian rows, then
  `x-store-rax dst`, under key `"bld"`. `ti-bld` defines `dst`. The layout fixes each mutant to one line: `bld-bnd c cc l tl`, one line, is a compare's bytes, `(a-rel 6 (e-jcc cc) l)`, then `tl`; `bld-chk ptr off k lo hi tl` is two lines, the first `x-load-rax ptr`, `x-load-rcx off`, `x-ld-rdx-cell` and `(x-sub-rdx-imm8 k)` in one `a-bytes`, the second `(bld-bnd x-test-rcx 140 lo (bld-bnd x-cmp-rcx-rdx 143 hi tl))`; `bld-rd w e` is one line per width holding both orders, 64 reading `end-le` to `x-ld64-idx` and `end-be` to `(bcat x-ld64-idx (x-bswap-q 0))`, 32 the same over `x-ld32-idx` and `(x-bswap-d 0)`; `x-bld` is one line, `bld-chk` over `w/8` and the pair's two labels with tail `(one-b (bcat (bld-rd w e) (x-store-rax dst)))`. `E252`'s `rgd-chk` is the precedent (`E252` SPEC §2, §6). ⚑ *2026-10-15, `E252` SPEC §6: the guard had no fixed layout, so M-NOGUARD, M-NONEG, M-BOUND and M-UD2 spanned lines (`tools/test/gate-judge.sh:46-51`)*
- **Gate rows:** G1, G3's and G4's load halves, G5's round trips and load
  law, G6, G7, G9, G10. **Mutants:** M-REV, M-BE32, M-REV32, M-BE64,
  M-BSW32AT64, M-BSW64AT32, M-SX, M-W32LD, M-NOGUARD, M-OBO, M-NONEG, M-BOUND,
  M-UD2, M-JA, M-LOSTRICT, M-HISTRICT, M-CLB, M-LSIG, M-DCE ⚑ *(2026-10-15, PRB-122: M-DCE added)*.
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
fixture imports `lowering/x64/mach` and is resolved over the same `JB_LIB`, and so is every fixture's blob (`judge_blob`, `tools/test/judge.sh:35-39`), `E252`'s form. ⚑ *2026-10-15, `E252` SPEC §6: this named `JB_LIB` for G9's blob alone. Every other mutant here edits a def the compiler applies to the fixtures, and M-CLB is read through G9's blob, already resolved so; no red set moves. M-EXT and M-ESIG, prelude lines no compiler def applies, were `E252`'s case.* Each mutant is one `edit`, line-scoped (`tools/test/gate-judge.sh:46-51`), its needle in the table below.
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
| G7 | each of the eight loads, over a 16-byte buffer at offset `16 − w/8 + 1` and at −1, and over a buffer of `w/8 − 1` bytes at 0: the process ends with the class's status and one stderr line naming the load, `load-le 64` and the rest, and the upper bound at the first and third, the lower at −1. At `16 − w/8` it returns the word. Each fixture uses its word; the front end writes the case into the scratch copy. Unread, decision 8: each load at `16 − w/8 + 1` once more, inside a def that binds the word, never reads it and returns 7, ends as the used row does, status and line, and does not exit 7, `K74`'s G7 form (`crypto-primitives-K74.md:244`) ⚑ *2026-10-15, PRB-122: added; G7 had no unread row, since decision 8 read the load as droppable* | 3 |
| G8 | refused at load: `(load 64 bs 0)` and `(load-ne 64 bs 0)`, "unknown name"; `(load-le 16 bs 0)`, `jg-bits-width`; `(load-le n bs 0)` with `n` a parameter, `jg-bits-width-arg` (the conversion's `(zext n x)` is `E245`'s row, §5); `(load-le 64 i 0)` at `i : I64` and `(store-le i)`, `type mismatch`; `load-le` bare and `(load-le 64 bs)`, `jg-bits-unapplied`; `(extern load-le (-> Bytes I64 I64))`, `jg-extern-bits-op`; `(def store-be (-> I64 I64) (lam (x) x))`, `jg-decl-bits-op`. Accepted, exit 0: one uncalled def per name at each width | 1 |
| G9 | `(x64-clobbers "bld")` answers `{2, 3}` and `(x64-clobbers "bwr")` `{3}`, read from the module under test, `tools/test/mul-widen.sh`'s rung 3 | 3 |
| G10 | `prog/optimizer-census.prog`, built over the same `lib/` as the compiler under test so a mutant's signature reaches it (`E247 SPEC:259-260`), over each run fixture's blob: every `err` line of the one class `tools/test/opt-census.sh:60-62` pins, `E247`'s B9 form | 2, 3 |

**Mutants**, each a one-edit compiler. The red set is the rows' reading;
each is measured on the step that lands it and pinned there, and a set that
differs is a finding reported with both. Each edit names its file, its needle and its replacement; every needle sits on one line of the §3 layout and matches once in its file, and the replacement is the needle's span with the change the cell names. Each compare's needle in the guard holds its encoder name, its `cc` and its label binder, `lo` or `hi`, which `bld-chk` alone binds (`E252`'s labels are its `pos`, `len` and `end`), and M-OBO's holds `x-sub-rdx-imm8`, so none matches the division guard's `x-test-rcx` (`x64/mach.chiral:257`, `:287`) or `E252`'s `rgd-chk`, and every replacement leaves the form balanced. ⚑ *2026-10-15, `E252` SPEC §6: the edits named no needle, and M-GEN, M-NOGUARD, M-NONEG, M-BOUND, M-UD2, M-BE64 and M-BSW32AT64 each spanned two lines or two defs; no red set moved* ⚑ *re-audit 2026-10-15: read "each in the guard holding its encoder name, its `cc` and its label", which M-OBO's needle does not; the replacement rule and the binders are stated*

| # | the edit | red at |
|---|---|---|
| M-GEN | the four names left out of `bits-op-class`: `lib/typing/kernel.chiral`, the table's memory line (step 1), the span from `load-le` through `store-be`'s class, each name given a prefix no program writes. `bits-resolved` is left as it is, since a resolved name has no source spelling (`E245` C5) and no G8 row reaches one; `E245`'s MD1 has this form ⚑ *2026-10-15: read "left out of `bits-op-class` and `bits-resolved`", two edits* | every G8 row naming one of the four: the extern and def rows load, and the rest, the acceptance row among them, fail at load on `infer-prim`'s *"unknown prim"* (`lib/typing/kernel.chiral:858`, `lib/typing/diag.chiral:415`), `base-senv` still holding the names; the two orderless rows stay green; once later steps land, every run row |
| M-LIT | `E245`'s `bits-lit-width` reads a non-literal as 64: `lib/typing/kernel.chiral`, the helper's line answering `jg-bits-width-arg`, the reason's one site in the kernel, its answer made the width 64 | G8's non-literal load row; the conversion's row is `E245`'s, pinned in phase 47 under its own mutant |
| M-SREV | `store-le 64` with `bswap rcx`: `x64/mach.chiral`, `bwr-wr`'s 64 line, from `end-le` through `x-st64-cell`, the encoder made `(bcat (x-bswap-q 1) x-st64-cell)` | G2 at lane 0; G5's 64 LE round trip; the 64 store law |
| M-SBE32 | `store-be 32` without `bswap ecx`: `bwr-wr`'s 32 line, the span `(bcat (x-bswap-d 1) x-st32-cell)`, made `x-st32-cell` ⚑ *re-audit 2026-10-15: read "from `end-be` through `x-st32-cell`, `(x-bswap-d 1)` dropped", which ends inside the `bcat` and leaves `(bcat x-st32-cell)`, one argument to a binary extern (`lib/prelude/prelude.chiral:99`), a mutant that does not type* | G3's store at W[0]; G5's 32 BE round trip; the 32 store law |
| M-SBE64 | `store-be 64`'s `bswap` emits nothing: `bwr-wr`'s 64 line, the span `(bcat (x-bswap-q 1) x-st64-cell)`, made `x-st64-cell` ⚑ *re-audit 2026-10-15: M-SBE32's defect* | G5's 64 store law; from step 3, G5's 64 BE round trips |
| M-SBSW32AT64 | `store-be 64`'s `bswap` without REX.W: the same needle, `x-bswap-q` made `x-bswap-d` | G5's 64 store law; from step 3, G5's 64 BE round trips, the upper half zeroed |
| M-SLEN | the store's length 8 at every width: `lib/lowering/tal/erase.chiral`, the store arm's line, from `(n-const dst` through its `w/8` count, the count made 8; `:190-191`'s `(n-const dst val)` do not match it | G3's and G4's store halves, on length; G5's 32 store law, the two 8-byte cells unequal reversed; from step 3, G5's 32-bit store over load |
| M-SSIG | the store's signature takes `(tt-i64)`: `lib/lowering/compile-back.chiral`, the store signature's line, from `bm-store` through its argument `(tt-bits w)`, made `(tt-i64)` | G10 |
| M-REV | `load-le 64` with `bswap rax`: `x64/mach.chiral`, `bld-rd`'s 64 line, from `end-le` through `x-ld64-idx`, the encoder made `(bcat x-ld64-idx (x-bswap-q 0))` | G1 at lane 0, `E7DDE140798F25F1` read for `F1258F7940E1DDE7`; G5's 64 LE round trip and load law |
| M-BE32 | `load-be 32` without `bswap eax`: `bld-rd`'s 32 line, the span `(bcat x-ld32-idx (x-bswap-d 0))`, made `x-ld32-idx` ⚑ *re-audit 2026-10-15: read "from `end-be` through `(x-bswap-d 0)`, the swap dropped", M-SBE32's defect* | G3 at W[0], `0x80636261` read for `0x61626380`; G5 |
| M-REV32 | `load-le 32` with `bswap eax`: `bld-rd`'s 32 line, from `end-le` through `x-ld32-idx`, the encoder made `(bcat x-ld32-idx (x-bswap-d 0))` | G4 at the first word; G5; G6's LE row |
| M-BE64 | the 64-bit `bswap` emits nothing at both halves: `x-bswap-q`'s line, from its name through its bytes, the bytes made the empty `(bslice (b4 0) 0 0)`; the load and the store read the one def (§2) | G5's two 64 laws; the round trip stays green |
| M-BSW32AT64 | the 64-bit `bswap` without REX.W at both halves: the same needle, the bytes made `x-bswap-d`'s, `0F C8+r` | G5's two 64 laws, and its 64 BE round trips, the upper half lost |
| M-BSW64AT32 | `load-be 32`'s `bswap` with REX.W: M-BE32's needle, `x-bswap-d` made `x-bswap-q` | G3 at W[0]; G5's 32 BE rows; G6's BE row, the word in the upper half and `zext 32 64` emitting nothing (`E247 SPEC:219`) |
| M-SX | the 32-bit read as `movsxd`, `48 63 44 08 08`: `x-ld32-idx`'s line, from its name through its bytes, the bytes made those five | G6's LE row, −2147483648 |
| M-W32LD | the 32-bit read with REX.W: the same needle, the bytes made `48 8B 44 08 08`, at both orders; `load-be 32` stays right, since `bswap eax` zero-extends (FD-129) | G4 at the first word, its upper half `07060504` |
| M-NOGUARD | both compares and jumps removed: `bld-chk`'s second line, the span `(bld-bnd x-test-rcx 140 lo (bld-bnd x-cmp-rcx-rdx 143 hi tl))`, made `tl`; the loads and the `sub` stay | G7, all three failing rows complete, and the unread rows exit 7 ⚑ *2026-10-15, PRB-122: the unread rows added to this set and to M-OBO's, M-BOUND's and M-UD2's* |
| M-OBO | `sub rdx, w/8 − 1`: `bld-chk`'s first line, `(x-sub-rdx-imm8 k)` made `(x-sub-rdx-imm8 (- k 1))` | G7 at `16 − w/8 + 1`, read and unread, and over `w/8 − 1` bytes, at each load ⚑ *re-audit 2026-10-15: read "at `16 − w/8 + 1` and over `w/8 − 1` bytes, at each load, read and unread"; the short buffer has no unread row* |
| M-NONEG | the lower compare and its jump removed: M-NOGUARD's span, made `(bld-bnd x-cmp-rcx-rdx 143 hi tl)` | G7 at −1 |
| M-BOUND | the two labels swapped: from `x-test-rcx 140 lo` through `x-cmp-rcx-rdx 143 hi`, `lo` and `hi` exchanged | G7 at all three and the unread rows, on the line |
| M-UD2 | each jump replaced by `jge +2; ud2` and `jle +2; ud2`: M-NOGUARD's span, made the two compares each followed in its `a-bytes` by `7D 02 0F 0B` and `7E 02 0F 0B` (`x-trap-if-zero`'s form, `x64/mach.chiral:259`), then `tl` | G7 at all three and the unread rows, SIGILL and no line |
| M-JA | the upper jump as `ja`, `0F 87`: `x-cmp-rcx-rdx 143 hi` made `x-cmp-rcx-rdx 135 hi` | G7 over `w/8 − 1` bytes, at each load, which completes. At −1 the lower compare runs first and fails, so that row stays green |
| M-LOSTRICT | the lower jump as `jle`, `0F 8E`: `x-test-rcx 140 lo` made `x-test-rcx 142 lo` | G1, G3, G4 and G6 at offset 0, and G5 at offset 0; G7 over `w/8 − 1` bytes, whose line names the lower bound. G7's returning row, at a positive offset, stays green |
| M-HISTRICT | the upper jump as `jge`, `0F 8D`: `x-cmp-rcx-rdx 143 hi` made `x-cmp-rcx-rdx 141 hi` | G1 at 192, G3 at 60, G4 at 28; G6, its 4-byte buffer read at offset 0, the bound; G5 at those offsets; G7's returning row |
| M-CLB | `"bld"` left at the default key: `(str-eq k "bld")` in `x64-clobbers`' disjunction made a key no emit builds | G9 |
| M-LSIG | the load's signature returns `(tt-i64)`: `compile-back.chiral`, the load signature's line, from `bm-load` through its result `(tt-bits w)`, made `(tt-i64)` | G10 |
| M-DCE | `opt-tfns` applying `optimize`, `dead` after `fold`, in place of `fold` (`compile-back.chiral:243-247`, `optimize.chiral:263`), `K74`'s mutant: `(fold t)`, once, at `:247`, made `(optimize t)`, in scope by the import at `:16` | G7's unread rows, each exiting 7. Any further red is `dead`'s own defect (EN-24), recorded beside the set ⚑ *2026-10-15, PRB-122: added* |
- **Baseline:** no `tools/test/bits-order.sh`. `run_phase` lines stop at 45
  and 50 committed, with 46 uncommitted (`tools/test/run-tests.sh:400-402`);
  47 to 49 are claimed by `E245`, `E244` and `E247` and unregistered. `E249`
  registers no phase (`docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md:278-281`),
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
  owed to a bank run; the rule that keeps an unread load in a repaired `dead`, `E17`'s (EN-24, PRB-122's owner line), with G7's unread rows and M-DCE its gate here ⚑ *2026-10-15, PRB-122: added*.
- **Owed outside this file, none written by this run:**
  - `E245` SPEC, a `revisit` before its step 4 builds, trigger F1: step 4
    (`E245 SPEC:353-358`) takes *"an integer literal target `t`"* and names
    no refusal for a non-literal one, and the refusal set (`:169-187`) has no
    row for it, while R6 names one for the type former alone. The revisit's
    subject is that one hole: a helper `bits-lit-width` reading the target, a
    reason `jg-bits-width-arg`, printed "a Bits width argument is an integer
    literal", a row (`(zext n x)`, `n` a parameter) with its mutant, and the
    step 4 pins at `tools/test/arity.sh:548-549` and `:571-572` reading 46 and
    47 (`E245 SPEC:365` and `:1156-1159` read 46 and 47 since CP-61; ⚑ this read "now read 45 and 46"). Nothing else in
    `E245` moves.
  - `E245` SPEC §5: a link. After step 4 this element's step 1 adds four
    names per width to `bits-op-class`, `bits-resolved`, C4 and `base-senv`,
    and C3's count at 64 (`:156`) reads 22.
  - `E247` SPEC §5: a link. `bits-sigs` gains the eight memory signatures,
    in `bits-resolved`'s order, so B10 reads 45 names, 22 at 64, and no
    `E247` row or mutant moves; `x64-clobbers` gains `"bld"`; the residue
    line at `:346-347` and `K71.md:473`, the 32-bit load, is discharged by G6.
  - `E176`'s SPEC, which does not exist: the routine entered by a jump from
    inside a frame and never returning; its label in every image that holds a
    load; the naming form, with (iii) a `revisit` trigger for step 3; under
    (i), the sixteen entries for this element's pairs; the routine as a commit
    of its own ahead of the trap commit (`K67.md:303`); the routine placed
    where `E204`'s closed library admits it, outside `native-lib` (§2).
  - `E248` SPEC: a `revisit` after step 3 builds, its load and store moved
    onto `load-be 32` and `store-be 32` (`K67.md:320-331`).
  - `crypto-primitives/K57`, `K56` (⚑ 2026-10-15, CP-74: this read `K58`; Poly1305's word reads are K56's): ChaCha20's and Poly1305's word reads and
    writes become `load-le 32` and `store-le 32` when they move onto `Bits 32`.
  - `E206` SPEC step 1 and `E244` SPEC §2: the lane load from this element
    and the state map from `K73` (`K67.md:305-314`).
  - Research, one `FD` row: the `X86BSWAP` pin by `tools/xlat/xlat.sh`,
    beside Vol. 2's ModRM and SIB table for `[rax+rcx+8]` and the `Jcc` page
    for `8C` and `8F`, joined to decision 11's Rust `from_le_bytes`. ⚑ *2026-10-15: pinned, FD-140 (`records/findings.md:4529`; X86SDMV2:11682-11683, X86BSWAP:15, :22, :61-68; X86SDMV2:29413, :29419; ModRM/SIB X86SDMV2:2055, :2059, :2081, :2106) and FD-141 (`:4553`; RUSTU64:1240, :1251, :1262); every byte confirmed.*
  - Phase 51: if `E249` later claims a number, it takes 52; were it to take
    51, this element's line moves to 52, a clerical edit.
- **FLAGs, for the audit.**
  - **F1.** *`bits-lit-width` serves the load and `E245`'s conversion, so
    this element names a reason for a non-literal conversion target, which
    `E245` left unnamed (`E245 SPEC:353-358`, `:169-187`). One event, one
    reason, by regularity; it adds no `E245` row and moves none. The audit
    tests whether that reach into `E245`'s rule is this element's.*
    ⚑ *Settled at audit, 2026-10-14: it is `E245`'s. The conversion's
    refusal is a row of `E245`'s set, whose owner column names `E245` for
    every conversion row, and an `E245` built with the case unnamed would ship
    a refusal this element relabels later. The helper, the reason, the row and
    the pins move to `E245` step 4 by the revisit above; step 1 reuses them.*
  - **F2.** *The store's length rides in its own `dst` slot, read by `x-bnw`
    and `x-gbnw` before they write `dst` (`mach.chiral:657-701`). A change to
    either allocator that wrote `dst` first would allocate a cell sized by a
    pointer. G2's and G3's length checks convict it.*
  - **F3.** *Under naming form (ii) the stubs sit in `x-fin`, so every image
    changes and step 3's first agreement is `C2 == C3`.*
  - **F4.** *The design sized about 210 `lib/` lines over fourteen files
    (`K67.md:227`). The live sites read about 270 (275 before F1's
    settlement moved the helper and the arm to `E245`): four of its files need no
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

**Next step.** The `E245` `revisit` §5 names, before `E245` step 4 builds.
Steps 1 and 2 build once their waits clear; step 3 waits on `E176`'s SPEC and
its routine commit. ⚑ *Audit 2026-10-14: this read "`pipeline-audit` at SPEC
level on this file".*

## 6. Audit

`pipeline-audit`, SPEC level, 2026-10-14 at `13e3ff75`, over
`python3 tools/pack/pack.py E250 --audit spec`.

**Verdict, per step.** Step 1: PASS, its wait now naming the `E245` revisit
F1 settles. Step 2: PASS. Step 3: PASS, waiting on `E176` as written. No
author-tier FLAG stands.

**Check 1, citation truth.** Every `K67.md` citation read 12 lines past its
target (the call, decisions 1 to 9, Shape A, the census, the size, the
wait, the owed list), twenty-one in all; each now opens on its claim. `E249`'s
no-phase sentence is `:278-281`, which the baseline cited as `:243-246`.
Opened on their claims: `E245 SPEC:36-40`, `:156-158`, `:169-187`,
`:214-215`, `:305-314`, `:353-358`, `:365`, `:388-406`, `:725`, `:982`,
`:1156-1159`; `E247 SPEC:75`, `:88-92`, `:160-161`, `:172-175`, `:219`,
`:254-260`, `:266-267`, `:285`, `:346-347`; `E248 SPEC:211-221`;
`lib/typing/kernel.chiral:29`, `:858`, `:1440`; `diag.chiral:111`, `:415`;
`tools/test/diag.sh:286-288`; `tools/test/arity.sh:548-549` and `:571-572`,
38 and 39 live; `parse.chiral:452`; `surface.chiral:75-84`;
`compile-back.chiral:62-64`, `:276-284`; `erase.chiral:90-107`, `:158-175`,
`:218-232`; `lower.chiral:220`; `check.chiral:206`; `optimize.chiral:61-66`,
`:170`; `erased-nf.chiral:26-36`; `ir.chiral:19-34`; `reify.chiral:24-35`;
`emit-core.chiral:46-60`, `:111-125`, `:146-172`; `lib/lowering/mach/mach.chiral:26-62`
with 37 fields and `:64-137` with 37 accessors; `lib/lowering/x64/mach.chiral:87-107`,
`:257`, `:543-559`, `:619`, `:631-639`, `:657-701`, `:1415`, `:1443-1462`,
`:1680`; `lib/lowering/listing/mach.chiral:51`, the only other instance (`grep` for `(mach`);
`asm-reloc.chiral:23`, `:114`; `emit.chiral:11-15`; `mul-widen.sh:87-101`;
`compile-emit.chiral:292-297`, `:310-315`, `:349-351`;
`records/findings.md:3045`, `:4285`, `:4431`, `:4473`, `:4489`; X86MOV:36-37,
:43-44, :71-72, :78-79; `docs/elements/ledger.md:318`; `run-tests.sh:400-402`
live; `prog/gate-shamir.chiral:649`; `e248_text_probe.chiral:8-16`;
`opt-census.sh:60-62`.

**The bytes.** Each worked against the encoders: `48 8B 10` (ModRM
`00 010 000`), `48 83 EA 08` (`83 /5`, ModRM `11 101 010`; `x-add-rcx-15` and
`x-and-rcx-align` are its `/0` and `/4` siblings), `48 85 C9` (`x-test-rcx`),
`48 39 D1` (`cmp rcx, rdx`; `x-cmp-rcx`'s `48 39 C8` is `cmp rax, rcx`),
`48 8B 44 08 08` (ModRM `01 000 100`, SIB `00 001 000`, disp8, the addressing
of `x-movzx-byte`), `8B 44 08 08`, `48 0F C8`, `0F C8`, `48 0F C9`, `0F C9`,
`48 89 48 08` (ModRM `01 001 000`), `89 48 08`, and the jumps `0F 8C` and
`0F 8F`, which `e-jcc` writes as `0F cc rel32`; the mutants' `0F 87`, `0F 8E`,
`0F 8D` and `48 63` likewise. Every byte of the hot path has a row that
convicts it: the length read and its subtraction by G7 and by the positive
rows at the last word; each condition code by M-JA, M-LOSTRICT, M-HISTRICT
and M-NONEG; the SIB by G1, G3 and G4; `bswap` at each width by G5's laws;
the store's ModRM by G2. That is `K71` decision 14's precedent as `E247`
carries it, and it suffices for the encodings. The 64-bit `bswap`'s
semantics, which no pin states, rest on G5's laws alone, and the `X86BSWAP`
pin stays owed. Signedness: `test` clears OF, so `jl` reads SF; `jg` after ⚑ *2026-10-15: pinned, FD-140 (`records/findings.md:4529`; X86SDMV2:11682-11683, X86BSWAP:15, :22, :61-68; X86SDMV2:29413, :29419; ModRM/SIB X86SDMV2:2055, :2059, :2081, :2106) and FD-141 (`:4553`; RUSTU64:1240, :1251, :1262); every byte confirmed.*
`cmp` is the signed order across overflow, so an offset near 2^63 against a
negative bound still fails the upper bound.

**The guard.** `clb-rdx-rcx` is `{2, 3}`, `rdx` and `rcx` in argument-register
order (`mach.chiral:1415`); `"bpt"` holds it today. `"bld"` joins it and
`"bwr"` falls to the default `{3}`; neither key is in `clb-clean?`. G9 is
`mul-widen.sh`'s rung 3, a pure function of the key read from the module
under test. The routine never returns, so the form (ii) stub's write of `rdi`
needs no key; §2 now says so.

**F2, verified.** `x-bnw` loads `len` into `rcx` twice, both before
`x-store-rax dst`; `x-gbnw`'s retry jumps back above the `dst` store. The two
`Alloc` disciplines are those two (`lib/memory/alloc-fixed.chiral:20`,
`alloc-growing.chiral:21`). `dst` written twice in the erased form has the
Unit crossing's precedent, and `cenv-step` and `res-def-kill` kill its fact.

**F3** holds as stated. **F4, the binder cost, measured.** Each accessor is
one line matching 37 binders, so a field edits 37 lines and adds one accessor
and an entry in each of two instances; the size lines count that. One field
over `BitsMem` would halve the edit, but step 2's `x64` arm would then be
total over loads before the guard exists, the stand-in
`docs/decisions/decision-bounds-trap-form.md` §4 refuses. Two fields follow
the step split, and no cheaper honest form exists.

**The amendments to `E245` and `E247`.**

- `E245`: step 1 extends `bits-op-class`, `bits-resolved`, `bits-op-ty`, the
  `Bits` rule and `base-senv` after step 4 builds, as decision 1 plans. R1 to
  R21, A0 to A6 and every phase 47 mutant set read as before. C3's 18 names at
  64 become 22, a prose count, owed a §5 link. One place changed an `E245`
  contract: F1, the conversion's non-literal target, whose refusal `E245`'s
  set lacks. Settled to `E245` by its owner column, fixed here, and owed a
  `revisit` of `E245` before its step 4 builds (§5, exact). The `arity.sh`
  pins are a counter each `Judg` arm moves, which `E245`'s own steps move five
  times; this element now moves none.
- `E247`: `bits-sigs` gains eight signatures, in `bits-resolved`'s order (now
  stated), in the commit that adds the names, so B10 compares two lists that
  grow together. `E247` pins no count. M-SIG's and M-W32's sets read as
  before. `bits-parse` answers `(none)` for a memory name (`E247 SPEC:172-175`),
  so `op-parse` and `lowerable-prim?` keep their `E247` arms. `x64-clobbers`
  gains a key. No revisit; a §5 link.
- Phases 47 and 49 refuse a mutant needle matching other than once, so an
  edit to `bits-op-class`, `bits-resolved` or `bits-sigs` can strand MD1 or
  M-SIG. Step 1's gate now names it.

**`E204`.** Its closed library walks `native-lib`'s `TInstr` alone; the guard
is an `a-rel` jump in the object program, and `link-lib` enters every image
whole (`compile-emit.chiral:349`). It does not block step 3, as
`docs/decisions/decision-bounds-trap-form.md:182` reads. The routine's
placement outside `native-lib` is added to `E176`'s owed list.

**Phase 51.** Free in `run-tests.sh`, `docs/`, `records/` and `.planning/`
(`grep` for `phase 5[0-9]`); `E249` claims none. The line goes after phase
50's, live `:402` (`:401` committed, with another stage's uncommitted 46
above it). `run-tests.sh` was not edited.

**Check 4, the mutants.** Each red set re-derived under signed compares.
Fixed: M-GEN's set is every G8 row naming one of the four, failing
*"unknown prim"* or loading, where it read "unknown name"; M-JA leaves G7 at
−1 green, since the lower compare runs first; M-LOSTRICT leaves G7's
returning row green, at a positive offset, and reddens G6 at 0 and G7's short
buffer on its line; M-HISTRICT reddens G6, whose 4-byte buffer is read at the
bound; M-SBE64, M-SBSW32AT64 and M-BSW32AT64 redden G5's 64-bit big-endian
round trips; M-BSW64AT32 reddens G5's 32-bit big-endian rows; M-SLEN reddens
G5's 32-bit store law. M-LIT now edits `E245`'s helper. Also fixed: the
store's operand count refused by name (step 2); G10's census built over the
mutant's `lib/`, without which M-SSIG and M-LSIG reach nothing; M-SX's cell
pinned at X86MOVSXD:65.

**Check 3, plan sizing.** Three commits, each under the build rule, with
step 3 the largest at about 110 `lib/` lines and 300 gate lines.
**Check 5, residue.** Every `E#` named is minted: E176, E204, E206, E218,
E244, E245, E247, E248, E249; `crypto-primitives/K57`, `K58`, `K68`, `K73`
and `KL1` are roster rows.

**Prior art.** FD-135 and FD-76 for the order, FD-137 for the out-of-line
routine, FD-129 for R1. Queried at audit: `grep -n -i bswap
records/findings.md`, one line, FD-137 §6; `.planning/sources/` holds no
`X86BSWAP`, `Jcc` or ModRM page, and holds `X86MOVSXD`, now cited. Owed
research, unchanged: the `X86BSWAP` pin and its FD row with the `Jcc` page
and Vol. 2's ModRM and SIB table, and decision 11's Rust `from_le_bytes`. ⚑ *2026-10-15: pinned, FD-140 (`records/findings.md:4529`; X86SDMV2:11682-11683, X86BSWAP:15, :22, :61-68; X86SDMV2:29413, :29419; ModRM/SIB X86SDMV2:2055, :2059, :2081, :2106) and FD-141 (`:4553`; RUSTU64:1240, :1251, :1262); every byte confirmed.*

**Next.** The `E245` revisit, then `--mark audited` by the dispatching session.

## 7. Re-audit, PRB-122

`pipeline-audit`, SPEC level, 2026-10-15 at `fb941122`, bounded to the
CP-63 revision: §2's lowered-sites row (`:64`), step 3's mutant list
(`:275`), G7's unread rows (`:330`), the red sets at `:357-361` and
`:367`, the residue line at `:390`, and `K67` decision 8
(`crypto-primitives-K67.md:196`) and G7 (`:285`).

**Verdict.** PASS. `audited` stands. No author-tier FLAG.

**Citations.** Opened on their claims: `compile-back.chiral:222-230`, the
comment excluding `dead`, and `:243-247`, `opt-tfns` applying `fold`, the
needle `(fold t)` matching once at `:247`; `optimize.chiral:61-66`,
`:166-174`, `:170` (`droppable?`'s `i-prim` arm), `:263` (`optimize` is
`dead (fold fn)`); `crypto-primitives-K74.md:68-69` (P1, P2), `:218`
(decision 3), `:244` (G7), `:271` (M-DCE); `records/lenses/problems.md:1714`
(PRB-122, owner `E17` / EN-24); `docs/decisions/decision-bounds-trap-form.md:95`;
`records/author-calls.md:98`. The pins: LLVMLANGREF:2526, `willreturn`'s
*"either exhibit undefined behavior or comes back"*; LLVMLANGREF:3802-3804,
the pointer-aliasing sentence `K67` quotes; GOSPEC:3924-3925, the run-time
panic for an out-of-range index of a slice; GOSPEC:6244, *"_ = x // evaluate
x but ignore it"*. Fixed in `K67.md:196`: the bare `:98` read as
`problems.md`, the last file the row names; it is `records/author-calls.md:98`,
whose ruling D carries *"a site sheds its check only where the language proves
the index in range"*.

**M-NOGUARD on the unread rows.** A cell is its 8-byte length then its data,
and the read is `[rax+rcx+8]` (§2). The unread offset `16 − w/8 + 1` reads one
byte past the data, and −1 reads the length's top byte. Probed on the tracked
`bin/chirality-bin` under `CHIRALITY_NO_CACHE=1`, `bget` being the bare
`movzx` today (`records/author-calls.md:98`), over a 16-byte `bslice` cell:
index 16 read returns 0, index −1 returns 0, index 15 returns 102, index 16
unread exits 7, and a 7-byte cell read unread at 7 exits 7; a `str->bytes`
cell at 16 unread exits 7. The probe files are outside the tree. So the
unguarded word completes and the unread rows exit 7 as `:357` reads.

**M-DCE, traced.** Above erase a load is `i-prim dst "load-le 64" (bs off)`
(§2, `:64`). `uses-block` collects the sources of every instruction and the
return register; the load's `dst` is in neither, so `droppable?`'s `i-prim`
arm drops it, and `dead-fix` iterates until the length holds. The def then
returns its constant and exits 7: red, as `:367` reads. A used row's `dst` is
read, so its load and guard stay. By reading `dead` also drops every unread
`i-prim` whatever its effect, every unread `i-const`, `i-blen` and `i-bget`,
and every nullary `i-con`, and keeps `i-call`, `i-bnew` and `i-bput`.
`gj-write-path` reads `write-fd`'s count and closes by a def, so the record
path survives by reading. EN-24's nine reds are unattributed, so which other
rows a fixture's library code turns red is a measurement; the SPEC records
them beside the set as `dead`'s defect, and the conviction is the unread rows
exiting 7.

**The proven-in-range clause.** The SPEC states no drop for a proven load.
`K67` decision 8 named the case without an owner in its disposition; it now
reads that the proof is `enforcement/N18` to `N22`'s and the drop `E17`'s
repaired `dead`, and that this element builds neither.

**Red sets.** Re-derived against the unread rows: M-OBO's upper bound passes
`16 − w/8 + 1`, read or unread; M-BOUND names the lower bound on the unread
line; M-UD2 ends it on SIGILL; M-NONEG, M-JA, M-LOSTRICT and M-HISTRICT leave
it green, each correctly absent. Fixed: M-OBO's cell attached "read and
unread" to the short buffer, which has no unread row.

**Owed outside the write surface.** `crypto-primitives-K74.md:218` still reads
*"`K67` decision 8 lets the optimizer drop an unused load"*, stale since
CP-63; `K74`'s own `:342` records the agreement. Research, unchanged: no `FD`
row reads LLVMLANGREF:2524-2530, :3802-3804 or GOSPEC:3924-3925, :6244 for
this question (`grep -n -i willreturn records/findings.md`, no line), and
`encoding/binary`'s `_ = b[7]` is unpinned.

**Next.** No stage owed by this re-audit. `E250` waits as §3 states.

## 8. Re-audit, CP-69

`pipeline-audit`, SPEC level, 2026-10-15 at `7711e204`, bounded to the
CP-69 revision (`records/crypto-primitives.md:625`): §2 `:114-117`; §3 `:186`,
`:213`, `:237`, `:250`, `:264`, `:271`; §4 `:301`, `:337` and the needle cells
of `:341-367`. Red sets were not re-derived.

**Verdict.** PASS. `audited` stands. No author-tier FLAG.

**The needles, counted.** The stated layout was written out in scratch and
appended to copies of the live `lib/lowering/x64/mach.chiral`,
`compile-back.chiral`, `tal/erase.chiral` and `typing/kernel.chiral`: §3's
`x-bswap-q`, `x-bswap-d`, `x-st64-cell`, `x-st32-cell`, `bwr-wr`, `x-bwr`
(step 2); `x-ld-rdx-cell`, `x-sub-rdx-imm8`, `x-cmp-rcx-rdx`, `x-ld64-idx`,
`x-ld32-idx`, a label helper, `bld-bnd`, `bld-chk`, `bld-rd`, `x-bld` and the
`"bld"` key (step 3); the two memory signatures, the store arm, the memory
line of `bits-op-class` and `E245`'s `bits-lit-width` (§11). Three x64 files
were counted: after step 2, after step 3, and after step 3 with `E252`'s
encoders and `rgd-chk` on its three lines, once with its own `a-rel` jumps and
once over `bld-bnd`. Each needle was counted by `grep -cF` and applied by
`tools/test/gate-judge.sh:46-51`'s `awk`, and the parentheses of the file
compared before and after. Every needle matches once in every file that holds
its step, the division guard's `x-test-rcx` (`:257`, `:287`) included, and
every replacement leaves the file balanced. `E252`'s `rgd-chk` binds its own labels, never `lo`
or `hi`, so no `E252` line holds `x-test-rcx 140 lo` or
`x-cmp-rcx-rdx 143 hi`. M-DCE's `(fold t)` matches once in the live
`compile-back.chiral` (`:247`).

**Fixed.** M-SBE32, M-SBE64 and M-BE32 named a span ending inside the `bcat`
that holds the swap, then dropped the swap, which leaves `(bcat x)`, one
argument to `bcat : (-> Bytes Bytes Bytes)` (`lib/prelude/prelude.chiral:99`).
The mutant compiler would not type, and no row would read it. Each needle is
now the `bcat` form whole, replaced by the bare encoder. M-SBSW32AT64 and
M-BSW64AT32 read those needles and keep the swap, so their replacements type.
Step 3's target now names the label helper, shared with `E252` step 2 and
written by whichever lands first, as `E252` states (§2, step 2) and this file
did not. `:337` said each guard needle holds a `cc` and a label, and M-OBO's
holds neither. It now states the replacement rule, the binders `lo` and `hi`,
and M-OBO's encoder name.

**The condition codes.** `bld-chk`'s second line passes 140 and 143 to
`e-jcc`, the second opcode byte as `x-fjc`'s `fjc-cc` passes it
(`x64/mach.chiral:1201-1225`). 140 is `8C`, X86SDMV2:29419 "0F 8C cd
JL rel32", and 143 is `8F`, X86SDMV2:29413 "0F 8F cd JG rel32", FD-140 §2.
The mutants decode as their cells say: M-LOSTRICT's 142 is `8E`, JLE at
X86SDMV2:29422; M-JA's 135 is `87`, JA at :29386; M-HISTRICT's 141 is `8D`, JGE
at :29416. M-UD2's `7D 02` and `7E 02` are `jge` and `jle` rel8 ahead of
`0F 0B`, in `x-trap-if-zero`'s form (`:259`).

**The accessor counts.** `Mach` holds 37 fields, the last `gbnw`
(`lib/lowering/mach/mach.chiral:62`), and 37 one-line accessors of 37
binders. With `E250` first, step 2's `bwr` makes 38 and step 3's `bld` 39. With
`E252` step 2 first, 39 and 40. With `E252` step 2 between steps 2 and 3, `bwr`
makes 38 and `bld` after `rgd` 40. `:237` and `:264` say each, and `E252`'s
38, 39 or 40 (`E252` SPEC §2) agrees.

**The encoders and the shared names.** §2's bytes agree with FD-140's table
and with `E252`'s `48 39 D1` for `x-cmp-rcx-rdx`. `x-cmp-rcx-rdx` and the label
helper are the two shared names. Every other helper (`x-bswap-q`, `x-bswap-d`,
`bld-bnd`, `bld-chk`, `bld-rd`, `bwr-wr`) is this element's, and `E252` names
none of them.

**Citations.** Opened on their claims: `gate-judge.sh:46-51`;
`judge.sh:35-39`, `judge_blob` reading `JB_LIB`; `x64/mach.chiral:87`, `:107`,
`:257`, `:259`, `:287`, `:1415`, `:1455-1458`; `mach.chiral:62`;
`erase.chiral:163-166`, `:190-191`, `:218-232`; `compile-back.chiral:16`,
`:243-247`; `optimize.chiral:263`; `kernel.chiral:858`; `diag.chiral:415`;
`prelude.chiral:99`; X86SDMV2:29386, :29413, :29416, :29419, :29422; and the
`E252` SPEC lines this file names.

**Owed outside the write surface.** `E252` SPEC `:460-462` still reads
"`E250` steps 2 and 3 say 'after `gbnw`' and '37 accessors'", which this
file's `:237` and `:264` no longer say.

**Next.** No stage owed by this re-audit. `E250` waits as §3 states.
