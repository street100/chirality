---
element: E247
slug: bits-n-familys-lowering-width
title: "**The Bits n family's lowering: the width carried from the kernel to the instruction, at 64 and 32, and width 32's entry in E245's admitted …"
design: arcs/parts/crypto-primitives-K71.md
status: audited
updated: 2026-10-14
---

# E247 SPEC: **The Bits n family's lowering: the width carried from the kernel to the instruction, at 64 and 32, and width 32's entry in E245's admitted …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K71.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** every application `E245` stores under a resolved name,
  `"rotl 64"` or `"trunc 64 32"`, lowers to the x86-64 sequence its width
  selects at `Bits 64` and `Bits 32`, typed at that width by the TAL check over
  a generated signature table; width 32 is in `E245`'s admitted set; no `I64`
  operation emits a different byte; and phase 49 runs every operation at both
  widths against the same computation on `I64`, with each of its mutants red
  there.
- **Chosen shape:** Shape B with R1 and O1, the design's call
  (`docs/arcs/parts/crypto-primitives-K71.md:323-334`): the width in the
  resolved name and in the lowered type, `nt-bits` and `tt-bits`; a `Bits 32`
  word held zero-extended in a 64-bit slot (`:290-296`); one constructor
  `(op-bits (o BitsOp) (w BitsW))` over two closed sums, a conversion's
  `BitsOp` carrying its target, `(bo-zext (t BitsW))`, so `"zext 32 64"` reads
  as `(op-bits (bo-zext (bw64)) (bw32))` (`:309`). The per-operation bytes are
  decision 6's table (`:371-387`), the count fixups decisions 7 and 9
  (`:350`, `:352`), the unary path decision 10 (`:353`).
- **Non-goals:** the kernel's typing, the count rule and the resolved names
  themselves (`E245`); byte order at a load or store (`crypto-primitives/K67`);
  the secrecy label (`K68`); compile-time evaluation of a closed count
  (`enforcement/N32`, decision 8 at `:351`); the reference interpreter's arms
  (`E218`, decision 16 at `:359`); an `I64` rotate extern (`emitted-speed/X8`,
  decision 18 at `:361`); a unary prim form (`B6`, decision 10). Residue is
  in §5.

## 2. What the code forces

Measured 2026-10-14 at `e4189684` against the live files. No probe was built:
every fact below is read off a definition, and the costs the reading raises are
measured by the build steps that incur them (§3).

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `Op` (`lib/prelude/prelude.chiral:36-39`) | `op-bits` added as one constructor and its arms (`K71.md:309-312`) | every constructor of `Op` is nullary today, so `Op` is an enum: erase reads a type as an enum iff every constructor is nullary (`is-enum`, `lib/lowering/tal/erase.chiral:75`) and builds an enum constructor as an immediate tag and any other as a boxed cell (`:198-202`). `op-bits` carries two fields, so `Op` becomes a boxed sum: every `Op` value the compiler builds allocates a cell and every `case` on one loads its tag | constrains, at a cost the design did not price (F1), priced at audit below the run-to-run spread (§6). The fixpoint holds: the old and the new code generator both read the new `Op` declaration, so both box it alike, and `C1 == C2` stands as decision 20 expects (`K71.md:363`); the audit's probe built it. `C1` differs from the tracked binary at every `Op` site. Step 2 measures the whole step's cost |
| `op-parse` (`lib/lowering/tal/erase.chiral:90-107`) | the resolved-name parse as the chain's final arm, where `(none)` stands (`K71.md:345`) | a `str-eq` chain over sixteen names ending in `(none)`; `lowerable-prim?` calls it (`lib/lowering/compile-back.chiral:276-284`) | agrees: `bits-parse` replaces the final `(none)`, so erase and `lowerable-prim?` read one parse |
| `erase-prim` (`erase.chiral:158-162`) | a unary op built as a binary node with its operand repeated (`K71.md:353`) | it refuses a native op without two operands; `one-src` already exists (`:155`) | agrees: a unary `op-bits` reads `one-src` and builds `en-prim dst o a a` |
| `TalTy` (`lib/lowering/tal/ssa.chiral:21-22`), `NTalTy` (`lib/lowering/lowspec.chiral:30-33`) | one constructor each (`K71.md:259-262`) | both modules import `prelude/prelude` (`ssa.chiral:14`, `lowspec.chiral:25`), so a field of type `BitsW` is in scope | agrees: `(nt-bits (w BitsW))`, `(tt-bits (w BitsW))`. The field is `BitsW`, so an unadmitted width has no lowered type, which is O1's reason read one level down (`K71.md:309-312`) |
| `term->ntalty` (`lib/lowering/compile-front.chiral:88-100`) | a `Bits` arm reading `E245`'s term constructor, about 3 lines (`K71.md:418`) | the match ends in a default `(none)`; `E245`'s C1 gives `(t-bits (w I64))` (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:154`) | agrees: `((t-bits w) (case (bits-w-of w) ((some bw) (some (nt-bits bw))) (none (none))))`. A width with no `BitsW` constructor leaves its def unlowered, a state the agreement row B10 makes unreachable |
| `ttype` (`lib/lowering/upper/lower.chiral:37-50`) | the `ttype` arm, and the mutant *"`ttype` lowering every width to `tt-bits 64`"* (`K71.md:420`, `:454`) | `ttype` reads `UT` (`:26-27`), which no file outside `lower.chiral` constructs (`grep -rn '(u-prim' lib`), and its one caller chain is `types-lower?` (`:79`, `:91`). The live lowered type is made by `ntalty->talty` (`lib/lowering/compile-back.chiral:26-30`) from compile-front's `NTalTy` | constrains: the arm goes in `ntalty->talty`, an exhaustive match that the build refuses without it, and the mutant moves with it (M-NTW). `ttype` gains no arm. The design's size line names the wrong site (FLAG F3) |
| `tal-ty=?` (`lib/lowering/tal/check.chiral:68-77`) | one arm, about 3 lines (`K71.md:421`) | exhaustive over its first argument, a default `false` on its second | agrees: `((tt-bits w1) (case b ((tt-bits w2) (bits-w=? w1 w2)) ((tt-word) true) (_ false)))`. A `tt-bits` second argument against `tt-i64` falls to the existing defaults and reads `false` |
| `const-fits?` (`check.chiral:180`) | nothing; the design names `tal-ty=?` alone in `check.chiral` | ends in `(_ false)`, so an `i-const` at `tt-bits` is refused by `ck-fn` (`:203`). Decision 12 lowers a view of a literal to exactly that constant (`K71.md:355`) | constrains: an arm `((tt-bits w) (bits-fits? w v))`, any value at 64 and `[0, 2^32)` at 32 (decision 4's literal clause, `K71.md:347`) |
| `lib/lowering/tal/check.chiral` and the closure | nothing | the module is outside `prog/compiler.prog`'s closure: the compiler blob holds no `tal-ty=?` and no `const-fits?` (audit, `grep -c` over the resolved blob), and `ck-fn` runs only in `prog/optimizer-census.prog` and the gate's fixtures (`tools/test/opt-census.sh:37`, `:67-68`) | constrains: the `tal-ty=?` and `const-fits?` arms change no compiler byte, so a mutant there (MT1) builds a compiler equal to its base. Every fixture that imports a compiler module, the TAL fixtures, the agreement fixture and the census, is resolved over the mutant's `JB_LIB` (§4) |
| `NTalTy`'s matches in `prog/` | nothing | `e185-nt->s` (`prog/e185-apply-word.prog:36-42`) and `e186-nt->s` (`prog/e186-capture-fields.prog:70-75`) match `NTalTy` with no default, and load refuses a non-exhaustive `case` (audit: *"load: non-exhaustive case"* on a three-constructor probe matched over two) | constrains: each gains `((nt-bits w) "nt-bits")` in step 1, or phases `apply-word.sh` and `capture-fields.sh` stop at load. No other match over `NTalTy`, `TalTy` or `Op` outside `lib/` is exhaustive. ⚑ 2026-11-08: `E284`'s probe `tools/test/samples/e284/op-probe.prog` prints a type by a `case` over all five `NTalTy` arms with no wildcard (`docs/elements/specs/E284-op-roundtrip-SPEC.md:52`, `:158`), so where `E284` has landed it is a third exhaustive match outside `lib/`, and without a `((nt-bits w) "bits")` arm from step 1 its build fails and phase 79 reads R0 red at the base |
| `erase-instr`'s `i-const` (`erase.chiral:189-194`) | nothing | an exhaustive match over the constant's `TalTy` | constrains: `((tt-bits w) (xi-ok (n-const dst val)))`, so the emitter's constant env sees the constant and the `bini` forms take it (decision 12) |
| the signature table (`compile-back.chiral:61-64`, `:327-331`) | generated beside `prim-table`, into the list `lower-defs` receives (`K71.md:346`) | `back-program` appends `prim-table` to the extern table. `prog/optimizer-census.prog:211` rebuilds the same `CEnv` from `prim-table` by name | constrains: the generated table is appended inside `prim-table`'s own definition, so `back-program` and the census read one list with no edit under `prog/`. A table held beside it would leave the census, which is the `ck-fn` row's instrument, typing every `Bits` prim as unknown |
| the extern refusal at `Bits 32` (`compile-back.chiral:140-141`) | refused *"where its signature is lowered"* (`K71.md:347`) | `nprims->table` returns a list and has no error channel; `back-program` answers `BR`, whose `br-err` is one (`:126`) | constrains: `back-program` answers `(br-err "extern names Bits 32: <name>")` before lowering any def, from a scan of the `NPrim` list; `compile-all` passes a `br-err` out as its error (`lib/lowering/compile-all.chiral:24`). The scan reads every `NTalTy` of a parameter and the result, recursing through `nt-data`'s type arguments, so `(List (Bits 32))` is refused as `(Bits 32)` is. An unused extern is dropped by the peel before it reaches `NPrim` (`E245` C9's reading, `E245 SPEC:162`), so row X1's fixture calls its extern |
| `op-bytes`, `bini-body` (`lib/lowering/x64/mach.chiral:355-391`, `:967-1033`) | one arm each dispatching to `bits-bytes` and `bits-bini` (`K71.md:310-312`) | both exhaustive over `Op`; the compares emit the negated `setcc` through `x-setcc` (`:153`), `=i` at code 149, `<i` at 157 and `<=i` at 159 (`:371-375`); `x-cmp-imm` is `cmp rax, imm32` (`:151`) | agrees. The `setcc` codes decision 6 left to this SPEC (`K71.md:389-391`): `ltu` emits `setae`, code 147 (`0F 93`); `leu` `seta`, 151 (`0F 97`); `lts` and `les` at 32 reuse 157 and 159 after the 32-bit `cmp`. No `setcc` page is pinned (`K71.md:357`); the audit read the two cells off felixcloutier.com's SETcc page, unpinned, and B1 and B6 convict a wrong code by observation, since an unnegated code inverts every compare and a signed one fails B6 at the top bit (M-LTU) |
| `x64-clobbers` (`mach.chiral:1443-1465`) | `sar`'s clamp keyed to `rdx` beside `mulhu` (`K71.md:350`) | keys are strings, `"bin:" + op-name`; `clb-rdx-rcx` is `:1415` | agrees: `"bin:sar 64"` and `"bin:sar 32"` join the `clb-rdx-rcx` disjunction; every other resolved key falls to `clb-rcx` |
| `lower`'s prim lookup (`lib/lowering/upper/lower.chiral:275-279`) | the view of a literal lowers to an `i-const` at the target type (`K71.md:355`) | `expr-app` takes a `lc-prim` head through `sig-assoc` | agrees: an arm before the lookup, a head `"i64->bits 64"` over one literal operand emitting `i-const` at `(tt-bits (bw64))` |

**The pair: `E245`'s carrier contract, met point by point.** `E245`'s rows are
at `docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:154-165`, and
its §6 audit lists what it owes this SPEC (`:477-481`, `:577-580`).

| row | `E245` line | where `E247` meets it |
|---|---|---|
| C1 the type | `:154` | `term->ntalty`'s `(t-bits w)` arm, step 1 |
| C2 the admitted set | `:155` | step 3 edits `bits-widths` to `(cons 32 (cons 64 nil))` in `lib/typing/kernel.chiral`, inside this element's build cycle; `BitsW`'s constructors agree with the list, convicted by row B10 and mutant M-W32 |
| C3 the resolved names | `:156` | `bits-op-word : (-> BitsOp Str)`, exhaustive over `BitsOp`, spells each operation once, so a constructor added without a spelling does not load; `bits-parse` reads `"<op> <w>"` and, for a conversion, `"<op> <s> <t>"`, source first (F4 at `E245 SPEC:517-519`, settled at `:571-575`; `K71.md:309`), and inverts `bits-op-word` by search: over `bits-op-all`, the list of the nullary `BitsOp` values, and for a conversion over its three constructors applied to the parsed target. A conversion's `BitsOp` carries its target, so a `(Pair Str BitsOp)` table has no one value to hold for it, which is why the spelling is a function and not a table. The source names are spelled again in `E245`'s generator, `bits-resolved`, under the kernel; row B10 compares the generated TAL names with that list, which convicts the two spellings drifting apart. Under `docs/decisions/decision-bits-op-names.md` (`records/author-calls.md:737`, dissolved to (c)) the `Bits` names stay decision 6's and the six colliding `I64` externs take the `i` suffix, so no resolved name and no bare name share a spelling |
| C4 their types | `:157` | the generated table, `bits-sigs`, types each name at its width: `(tt-bits w)` operands and result for the bitwise and wrapping operations, `(tt-bits w) (tt-i64)` for a shift or rotate, `Bool`'s `tt-data` for a compare, one argument for `bnot`, the views and the conversions. Row B10 holds that every C3 name has one |
| C5 the stored form | `:158` | `term->ncore` already makes the head `nc-prim "<name>"`; nothing here reads a `t-prim` differently |
| C6 unchanged names | `:159` | every `op-parse` arm for a bare name stays; `I64`'s bytes are witnessed by the fixpoint (§4) |
| C7 the count | `:160` | decisions 7 and 9 in `bits-bytes` and `bits-bini`, rows B3 and B4 |
| C8 the views at 64 | `:161` | row V32 at `Bits 32`, `bits->i64` applied to a `Bits 32` word refused `jg-bits-conv` at load, with mutant M-VIEW |
| C9 an extern naming `Bits` | `:162` | the `br-err` refusal at 32 (step 3), row X1 and mutant M-XREF; at 64 an extern lowers as any extern does |
| C10 a view of a literal | `:163` | `expr-app`'s literal arm, row B8 |
| C11 the run rows | `:164` | K66's run rows at 64 (`docs/arcs/parts/crypto-primitives-K66.md:286-292`) are row B11; the three K66 mutants red only at 32 are M-DIG at 64 and 32, M-CONV at row MX, and M-ZEXT as the counterpart of the unreachable sign-extending view; R15 retired (step 2); ME convicted at every run row |
| C12 the fixpoint premise | `:165` | step 2 and step 3 expect `C1 == C2` on it |
| R15 | `:185` | retired by step 2. The row in `prog/gate-bits.chiral` is `E245`'s, so step 2's change plan names that file: R15 then reads the program's result, and ME stays red there (CP-53, `records/crypto-primitives.md:490`) |
| X1 | `:187` | step 3, `back-program` |

**Prior art.** FD-129 (`records/findings.md:4285`) pins R1, its four limits
and every 32-bit opcode cell decision 6 uses; `X86ROL` pins the rotate digits
and the count reduction (`K71.md:98-115`). Vol. 2's ModRM table is unpinned,
so the ModRM bytes stay this design's arithmetic and the gate's rows convict a
wrong one (decision 14, `K71.md:357`). `LLVMLANGREF` (FD-19) carries the
extern refusal's reason (`K71.md:556-558`). The boxing in F1 has no pin: over
`records/findings.md`, `nullary` matches 1 line and `boxed` 4, none on a sum's
representation. How a compiler represents the nullary constructors of a sum
that also has a field-carrying one is owed research only if step 2's cost
check trips.

- **Constraints carried into §3:** `Op` boxed, measured at step 2; the lowered
  type made in `ntalty->talty`; `const-fits?` and `erase-instr` arms; the
  generated table inside `prim-table`; the extern refusal at `back-program`;
  the `setcc` codes 147 and 151; X1's fixture calls its extern.
- **Refusals:** none. The live code admits Shape B, R1 and O1.

## 3. Change plan (ordered, commit-sized)

Every step edits a file in the compiler's closure (step 1's `check.chiral` arms excepted, §2), so each owes the build rule
(`docs/definitions/working-discipline.md:15-72`): build-new from the blob, the
suite, promote, a non-empty check before every `cmp`, `(ulimit -s unlimited; …)`
on every build, a stop at `C4`. Each step expects `C1 == C2` (`:35-41`): the
compiler's blob holds no `Bits` site, so no compiler site reaches a new arm,
and a differing `C2` is a finding reported with the sizes and the first
differing byte. Each step's rows and mutants land in its commit.

**Waits.** `E245`'s build precedes this element's (`K71.md:348`). `E245`'s
step 3 is BLOCKED on `records/author-calls.md:737`, the shared names, and its
step 4 follows step 3 (`E245 SPEC:531-535`). Step 1 below reads no resolved
name and needs `E245`'s step 2 alone (C1); the build order puts it after
`E245`'s step 4 with the rest. Steps 2 and 3 read resolved names. `:737` is
dissolved to (c) by `docs/decisions/decision-bits-op-names.md`, 2026-10-14,
the author keeping a veto: the `Bits` operations keep decision 6's names, so
`bits-op-word`, the resolved names and the clobber keys stand as written, and
the six `I64` externs `band`, `bor`, `bxor`, `shl`, `shr`, `sar` become
`bandi`, `bori`, `bxori`, `shli`, `shri`, `sari`, so each run fixture's `I64`
reference computation spells those six with the suffix. Steps 2 and 3 follow
`E245`'s steps 2a to 2c, which carry the rename (`op-parse` moves at 2a and 2c), then its amended step 3 and its step 4; they no
longer wait on a call. Were the veto to choose (a), only the fixtures' `I64`
spellings would revert; were it to choose (b), the six `Bits` names would
change and with them `bits-op-word`, every fixture's spelling and the clobber
keys. Every other line of steps 2 and 3 reads under any of the three.

### Step 1: the width below the kernel
- **Target:** `lib/prelude/prelude.chiral`: new `BitsW` with one constructor
  `(bw64)`, `bits-w-num`, `bits-w-all`, `bits-w-of`, `bits-w=?`, `bits-fits?`.
  `lib/lowering/lowspec.chiral:30-33` `nt-bits`; `lib/lowering/tal/ssa.chiral:21-22`
  `tt-bits`; `lib/lowering/compile-front.chiral` `term->ntalty` (`:88-100`);
  `lib/lowering/compile-back.chiral` `ntalty->talty` (`:26-30`);
  `lib/lowering/tal/check.chiral` `tal-ty=?` (`:68-77`) and `const-fits?`
  (`:180`); `lib/lowering/tal/erase.chiral` `erase-instr`'s `i-const`
  (`:189-194`). Cross-element: `prog/e185-apply-word.prog`'s `e185-nt->s` and
  `prog/e186-capture-fields.prog`'s `e186-nt->s`, one `nt-bits` arm each (§2),
  so phases `apply-word.sh` and `capture-fields.sh` still load. ⚑ 2026-11-08: where `E284` has landed, the same arm in `tools/test/samples/e284/op-probe.prog`'s type printer (§2).
- **Change:** §2's arms, each as written there. `BitsW` holds 64 alone here, so
  step 3 adds a width the way the design says one is added, one constructor
  and its arms (`K71.md:323-327`).
- **Gate:** phase 49 lands: `tools/test/bits-lower.sh`,
  `prog/gate-bits-lower.chiral`, fixtures under `tools/test/samples/e247/`,
  and the line `run_phase 49 "the Bits n family lowered at 64 and 32 (E247)"   bits-lower.sh`,
  which this run does not write (FLAG F2). **Rows:** T0, T1. **Mutant:** MT1.
- **Build:** the cycle, `C1 == C2`. `Op` is untouched here.
- **Size:** S, about 30 `lib/` lines and the gate's first 150.

### Step 2: the `Op` constructor, the names and the arms at 64. Follows `E245`'s step 4
- **Target:** `lib/prelude/prelude.chiral`: `BitsOp` with the sixteen
  operations and the two views (`bo-bxor` to `bo-rotr`, `bo-b2i`, `bo-i2b`),
  `bits-op-word`, `bits-op-all : (List BitsOp)`, `bits-unary?`, `bits-name`,
  `(op-bits (o BitsOp) (w BitsW))` appended to `Op`, `op-name`'s arm
  (`:44-51`) through `bits-name`. `lib/lowering/tal/erase.chiral`: `bits-parse`
  as `op-parse`'s final arm, and `erase-prim`'s unary case. 
  `lib/lowering/compile-back.chiral`: `bits-sigs` generated from `bits-w-all`
  and `bits-op-all`, appended inside `prim-table` (`:62-64`).
  `lib/lowering/upper/lower.chiral` `expr-app` (`:275-279`): the literal view.
  `lib/lowering/x64/mach.chiral`: the 64-bit encoders `x-rol-cl`, `x-ror-cl`,
  `x-rol-imm`, `x-ror-imm`, `x-not-imm`, `x-fix-shift` (`cmp rcx, imm8`,
  `sbb rcx, rcx`, `and rax, rcx`), `x-sar-clamp` (`mov edx, imm32`,
  `cmp rcx, imm8`, `cmovae ecx, edx`); `bits-bytes` and `bits-bini` over
  `(o, w)` per decision 6's 64 column (`K71.md:373-385`); one arm in `op-bytes`
  (`:355-391`) and one in `bini-body` (`:967-1033`); `"bin:sar 64"` in
  `x64-clobbers` (`:1443-1465`). Cross-element: `prog/gate-bits.chiral`,
  `E245`'s R15 row, and its fixture under `tools/test/samples/e245/` if the
  row's fixture must return the value it reads. ⚑ 2026-11-08: where `E284` has landed, its phase 79 (`docs/elements/specs/E284-op-roundtrip-SPEC.md:240-280`): `tools/test/samples/e284/op-probe.prog`, `prog/gate-op-agree.chiral`, `tools/test/op-agree.sh`.
- **Change:** `bits-parse` splits at the first space, reads the operation
  by searching `bits-op-all` for the value `bits-op-word` spells as that word
  and the width through `bits-w-of`, and answers `(none)` for anything else,
  so every bare name keeps today's path. `bits-name` writes
  `"<bits-op-word o> <w>"`, so both read the one function and a spelling lives
  in one place below the kernel. A unary `op-bits` in `erase-prim` reads `one-src` and builds
  `(en-prim dst o a a)`; a binary one keeps `two-srcs`. `bits-bini`'s unary
  arms emit `bits-bytes` and ignore the immediate (decision 10). A known count
  outside `[0, w)` gives decision 9's result: a rotate's imm8 is the count's
  least non-negative residue mod `w`, `shl` and `shr` emit `31 C0`, `sar` its
  imm8 at `w − 1` (`K71.md:352`). The compares' bytes are §2's codes. R15's row
  stops reading `extern does not lower: bits->i64 64` and reads the program's
  exit value, and its mutant ME stays red there, since under ME the stored body
  holds the bare source names and lowering skips them. ⚑ 2026-11-08: `op-bits` is `Op`'s first fielded constructor. `E284`'s R4 fails closed on it, and R1 counts 17 constructors against 16 accepted externs, since no extern spells a name with a space (`docs/arcs/parts/emitted-speed-X9.md:298`, `:377`, `:390-394`; `E284 SPEC:56`, `:253`, `:256`). Where `E284` has landed, this step owes the extension design question 6 hands the second to land: the probe prints one `bits` line for each name `bits-name` gives over `bits-op-all` and `bits-w-all`, with `op-parse`'s answer and `bits-name` of it; the judge holds each name round-tripping, R4 admits `op-bits` alone at 2 fields, and R1 counts the nullary constructors. This step's edits to `Op`'s sum, `op-name`, `op-parse`'s last line, `op-bytes` and `bini-body` move the needles MU3, MU4 and MU8 match (`E284 SPEC:65`, `:272-273`, `:277`); each is re-pinned to match once, and MU8 takes a fielded constructor other than `op-bits`. Where this element lands first, `E284`'s step 0 stops and its SPEC carries that half (`E284 SPEC:130-132`).
- **Gate rows:** B1 to B11 at 64, R15 in phase 47. **Mutants:** M-DIG,
  M-W64, M-FIX, M-CMP32, M-SAR0, M-UNI, M-LTU, M-SIG, ME. ⚑ 2026-11-08: phase 79 green under the extension, where `E284` has landed.
- **Build:** the cycle, `C1 == C2`. Then the step's cost: the tracked
  `bin/chirality-bin` and `C1` each compile the new blob fifteen times,
  interleaved in one session, wall clock with `VmHWM` polled at one fixed
  interval of 10 ms, the form `E245`'s step 1 uses (`E245 SPEC:252-261`) at a
  larger count: the audit's five-run pairs spread 862 to 940 ms, and its
  fifteen-run pairs held the medians within 1% while single runs reached
  1,319 ms (§6). The step stops as a finding when `C1`'s median exceeds the
  tracked binary's by more than 10% in time or in `VmHWM`; the 10% is a
  tripwire with no settled bar under it, and crossing it reports the medians
  and decides nothing. The boxing alone measured under 1% (§6), so the
  tripwire guards the whole step, `bits-parse`'s split on every non-native
  prim name included.
- **Size:** L, about 230 `lib/` lines: prelude about 45, erase about 40,
  compile-back about 30, lower about 10, mach about 105; the gate's next 300.

### Step 3: width 32, its admitted-set entry and the conversions. Follows step 2
- **Target:** `lib/typing/kernel.chiral`, `E245`'s `bits-widths`, the one-line
  edit to `(cons 32 (cons 64 nil))` (C2). `lib/prelude/prelude.chiral`:
  `(bw32)` and its arm in each `BitsW` function; `bo-zext`, `bo-sext`,
  `bo-trunc`, each `(t BitsW)`, their arms in `bits-op-word`, and
  `bits-name`'s conversion arm writing `"<op> <w> <t>"`.
  `lib/lowering/tal/erase.chiral` `bits-parse`: a conversion's two widths,
  the three constructors tried at the parsed target.
  `lib/lowering/compile-back.chiral`: `bits-sigs` over admitted pairs, and the
  `br-err` scan in `back-program` (`:327-331`).
  `lib/lowering/x64/mach.chiral`: the 32-bit encoders and the conversions,
  decision 6's 32 column (`K71.md:373-387`); `"bin:sar 32"` in
  `x64-clobbers`.
- **Change:** each 32-bit arm drops REX.W from its 64-bit form, as FD-129
  pins by opcode cell; the bitwise ops, `eq`, `ltu` and `leu` reuse the 64-bit
  arms (R1); the shift fixup's `cmp` stays the 64-bit `cmp rcx, 32`
  (decision 7, `K71.md:350`); `zext 32 64` emits nothing, `sext 32 64` emits
  `48 63 C0`, `trunc 64 32` emits `89 C0`. The extern scan refuses an `NPrim`
  whose parameter or result types name `(nt-bits (bw32))` at any depth,
  through `nt-data`'s type arguments, named.
- **Gate rows:** B1 to B10 at 32, Z1 to Z3, V32, X1, MX, T3. ⚑ 2026-11-08: where `E284` has landed, phase 79's `bits` lines take width 32 through `bits-w-all` and each conversion at its admitted pairs, outside `bits-op-all`, every name round-tripping (step 2).
  **Mutants:** M-ADD32, M-LTS32, M-PARSE, M-BNOT32, M-NTW, M-VIEW, M-W32,
  M-TRUNC90, M-ZEXT, M-CONV, M-XREF, MT1 at T3, M-UNI at Z3.
- **Build:** the cycle, `C1 == C2`. `E245`'s phase 47 uses no width 32
  (`E245 SPEC:406-407`), so the C2 edit moves none of its rows.
- **Size:** M, about 110 `lib/` lines: mach about 80, prelude about 15,
  compile-back about 12, erase about 5, kernel 1; the gate's next 250.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

The gate is native, in the form `E205`'s SPEC opens with
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:135`) and `E245`'s §4
states in full (`E245 SPEC:388-406`): a raw entry module
`prog/gate-bits-lower.chiral`, entry `gate-bits-lower-main`, importing
`evidence/gate-judge` and `evidence/expect` and no module it judges, every
child run through `gj-run` under a written `Deadline`, rows `gj-row` or
`ex-has`, ending in `gj-tally`. The front end `tools/test/bits-lower.sh`
builds and never judges. Each compiler mutant is `prog/compiler.prog`
resolved over a scratch `lib/` copy with one edit, named by `JB_LIB` and
resolved under `CHIRALITY_NO_CACHE=1`; an edit whose needle does not match
once is refused. Every fixture that imports a compiler module, the TAL
fixtures, the agreement fixture and the census, is resolved over that same
`JB_LIB`, since `check.chiral` is outside the compiler's closure (§2) and MT1,
M-W32 and M-SIG reach those rows through the fixture's own copy of the module. Each mutant runs over every row and pins its whole red set,
and an empty red set reads red as a survivor (`prog/gate-shamir.chiral:649`).

**Instruments.** A run fixture computes each `Bits` result beside the same
computation on `I64`, masked to the width with the count cases written out,
and exits 0 when every sample agrees and the index of the first disagreement
otherwise. A register count comes from a closed call, `(cw 64)` with
`(def cw (-> I64 I64) (lam (z) z))`, so it is a closed pure count and no
literal. The `ck-fn` row runs `prog/optimizer-census.prog`, built over the
same `lib/` as the compiler under test, on each run fixture's blob, and is
`ok` when every `err` line is of the one class `tools/test/opt-census.sh`
pins, a call to the function's own `$0` block (`:60-62`), and red at any
other, so the type mismatch M-NTW produces is read. A TAL fixture builds a `TFn` by hand,
imports `lowering/tal/check`, and exits with `ck-fn`'s verdict. The agreement
fixture imports `typing/kernel` and `lowering/compile-back` and compares
`bits-widths` with `bits-w-all` read through `bits-w-num`, and `bits-resolved`'s
names with `bits-sigs`'s.

**Rows.**

| # | row | step |
|---|---|---|
| T0 | the census over a fixture whose only `Bits` def is `(def id64 (-> (Bits 64) (Bits 64)) (lam (x) x))`, reached from `compile-main`: every `TFn` `chk-ok` | 1 |
| T1 | hand TAL: a `tt-i64` register passed to a function whose parameter is `(tt-bits (bw64))`, refused by `ck-fn` | 1 |
| T3 | hand TAL: a `tt-i64` register handed to `"rotl 32"`, refused | 3 |
| B1 | every operation against its `I64` computation over fixed samples, at each width | 2, 3 |
| B2 | `rotl` and `rotr` at every literal offset, 0 to 63 and 0 to 31 | 2, 3 |
| B3 | each shift and rotate at a register count of `w`, `w + 1`, −1 and 2^63 | 2, 3 |
| B4 | each shift and rotate at the folded counts `(+ 32 32)` and `(- 0 1)`, and at 32 `(+ 16 16)` | 2, 3 |
| B5 | `rotl x 1` against `rotr x 1` on a word with one bit set, which convicts the digit | 2, 3 |
| B6 | `ltu` and `leu` against `lts` and `les` where the top bit separates them, bit 63 and bit 31 | 2, 3 |
| B7 | `bnot` of a constant word, the `bini` form of a unary arm | 2, 3 |
| B8 | the view round trip at a parameter, and `i64->bits` of a literal feeding a `bini` form | 2 |
| B9 | the census over every run fixture | 2, 3 |
| B10 | agreement: `bits-widths` against `BitsW`, and `bits-resolved`'s names against `bits-sigs`'s | 2, 3 |
| B11 | K66's run rows at 64 (`docs/arcs/parts/crypto-primitives-K66.md:286-292`) | 2 |
| R15 | in phase 47: `E245`'s R15 fixture reads its program's result | 2 |
| Z1 | every 32-bit operation's result through `zext 32 64` and `bits->i64` has its upper half zero, on words with bit 31 set and on an `add` that carries out of bit 31 | 3 |
| Z2 | `sext` and `trunc` at a negative low word | 3 |
| Z3 | `trunc 64 32` of a constant word whose upper half is set | 3 |
| V32 | `bits->i64` applied to a `Bits 32` word, refused `jg-bits-conv` at load (C8) | 3 |
| X1 | an extern whose type names `Bits 32`, called, refused at lowering by its named reason; a second whose parameter is `(List (Bits 32))`, the same | 3 |
| MX | `bxor` of a `Bits 32` and a `Bits 64`, refused `type mismatch` at load | 3 |

**Mutants**, each a one-edit compiler, with the row each is aimed at. Every
whole red set is measured on the step that lands it and pinned there; a set
that differs from this column is a finding reported with both.

| # | the edit | red at |
|---|---|---|
| MT1 | `tal-ty=?` equates `tt-bits` with `tt-i64` | T1, T3 |
| M-DIG | the rotate digits swapped | B5, B2 |
| M-W64 | REX.W dropped from the 64-bit rotate | B1, and B2 at every nonzero offset on a word with a bit set above 31 |
| M-FIX | the shift fixup dropped | B3 at count `w` |
| M-CMP32 | the fixup's `cmp` at the 32-bit operand size | B3 at 2^63, which −1 does not convict |
| M-SAR0 | `sar`'s clamp at 0 in place of `w − 1` | B3, `sar` at count `w` |
| M-UNI | a unary `bits-bini` arm that drops its bytes | B7, Z3 |
| M-LTU | `ltu` emitted signed | B6 at the top bit |
| M-SIG | `bits-sigs` drops `"rotl 64"` | B10, and B1 to B5 at 64, whose defs lowering skips |
| ME | `E245`'s: `load-def` stores `bodyt` in place of the elaborated body (`E245 SPEC:437`) | every run row. Its phase 47 set stays R15, which then reads the program's value (step 2) |
| M-ADD32 | the 32-bit `add` emitted at 64 | Z1 on the carry |
| M-LTS32 | `lts` at 32 compiled as the 64-bit compare | B6 at bit 31 |
| M-PARSE | `bits-parse` reads every width as 64 | B2 and B5 at 32 |
| M-BNOT32 | `bnot` at 32 with REX.W | Z1 |
| M-NTW | `ntalty->talty` lowers every width to `(tt-bits (bw64))` | B9 |
| M-VIEW | the views admitted at any width, `E245`'s C8 clause | V32 |
| M-W32 | `bits-w-all` without `bw32` | B10 |
| M-TRUNC90 | `trunc` emitted as byte `90`, which leaves the upper half | Z2 |
| M-ZEXT | `zext 32 64` emitted as `movsxd` | Z1 at bit 31 |
| M-CONV | conv ignoring the width, K66's mutant | MX |
| M-XREF | the extern scan dropped | X1 |

K66's mutant that reads `i64->bits` as sign extension below 64 has no row: C8
keeps the view at 64, so it is unreachable, and M-ZEXT is its counterpart.

**`I64` bytes.** No row compiles an `I64` fixture against a pinned byte
string, because the fixpoint is the witness: `C2` is the compiler's own blob,
which holds `I64` operations at most sites, emitted by the new code generator,
and `C1 == C2` says it emits each of them as the old one did.

- **Baseline:** no `tools/test/bits-lower.sh`; `run_phase` lines stop at 46
  (`tools/test/run-tests.sh:400-401`); phase 47 is `E245`'s and unbuilt.
- **Expected:** after step 1, T0 and T1 `ok`, MT1 red at T1; after step 2,
  every 64-bit row `ok`, R15 reading its value in phase 47, each step-2 mutant
  red at its set; after step 3, every row `ok` and every mutant red.
- **Named phase:** 49, "the Bits n family lowered at 64 and 32 (E247)",
  `bits-lower.sh`.
- **Done when:** `prog/gate-bits-lower.chiral`'s `gj-tally` exits 0 through
  `tools/test/bits-lower.sh` with every row `ok` and every mutant red, phase 47
  stays green with R15 retired, the suite shows phase 49 green with every other
  phase as before, and each step's fixpoint held at `C1 == C2`.

## 5. Residue and links

- **Deliberately unbuilt:** the reference interpreter's arms for the resolved
  names, `E218` through its owed revisit (`K71.md:472`); `K67`'s load of a
  32-bit word in the zero-extended form (`K71.md:473`; ⚑ 2026-10-14, discharged by E250's G6, `docs/elements/specs/E250-byte-order-at-every-load-SPEC.md`, which adds eight memory signatures to `bits-sigs` in the names' commit, B10 reading 45 names, 22 at 64, and the `"bld"` clobber key in `clb-rdx-rcx`; nothing here moves); `emitted-speed/X8`'s
  `I64` surface, its revisit against `records/author-calls.md:668`
  (`K71.md:474`); a bank for words (`K71.md:475`); a unary prim form, `B6`
  (`K71.md:476`); compile-time evaluation of a closed count,
  `enforcement/N32`; transformations that break the straight-line arms,
  `crypto-primitives/KL1` (c).
- **Owed outside this file:**
  - `K71`'s size line (`K71.md:420`) and its `ttype` mutant (`:454`) name
    `ttype`; the live site is `ntalty->talty` (FLAG F3). A `revisit` of `K71`,
    or a fix by the next stage that reads it.
  - `K71` decision 20 (`:363`) reads `C1` against the tracked binary as
    differing by the family's code alone; it also differs at every `Op` site
    (F1).
  - The ModRM table pin, research, if a gate row ever stands in for one
    across a changed encoder. The `setcc` page beside it, for codes 147 and
    151, read at audit and unpinned.
  - `E245`'s SPEC: C9 (`E245 SPEC:162`) and the X1 row (`:187`) place the
    refusal at `nprims->table`; it lands in `back-program` as a `br-err` (§2).
    Its amendment under `docs/decisions/decision-bits-op-names.md` may move
    the lines this file cites (`:154-165`, `:185`, `:187`, `:437`), which the
    next stage re-reads.
  - `docs/decisions/decision-bits-op-names.md:17`, `:33-34`, `:99`, `:134` count the
    `Bits` operations as fifteen (corrected 2026-10-14 to sixteen operations, twenty-one names); `K66` decision 6 lists sixteen
    (`docs/arcs/parts/crypto-primitives-K66.md:239`), as `E245`'s C3 and step
    2 here do.
- **Follow-on:** `E205` steps 2 to 5; `E248`, K24's SHA-256 at `Bits 32`;
  `crypto-primitives/K56` and `K57`'s revisit moving ChaCha20's rotate onto
  `Bits 32`.
- **Related:** [[arcs/crypto-primitives-arc]],
  [[arcs/parts/crypto-primitives-K71]], [[arcs/parts/crypto-primitives-K66]],
  [[elements/specs/E245-spelled-width-family-bits-n-SPEC]],
  [[definitions/working-discipline]], [[records/findings]],
  [[records/author-calls]].

**FLAGs.**

- **F1.** *`op-bits` makes `Op` a boxed sum. Erase reads a type as an enum
  only when every constructor is nullary (`lib/lowering/tal/erase.chiral:75`),
  so every `Op` value the compiler builds becomes an allocated cell and every
  `case` on one a load (`:198-202`). The design priced none of it. The fixpoint
  holds at `C1 == C2`; step 2 measures the self-compile against a 10%
  tripwire.* ⚑ *Priced at audit, 2026-10-14: under 1% in time and in
  `VmHWM`, 16,384 bytes of binary (§6). Not blocking.*
- **F2.** *Phase 49. `E245` holds 47 (`E245 SPEC:450-451`) and `E244` 48
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:241`);
  nothing in `tools/test/run-tests.sh`, `.planning/`, `docs/` or `records/`
  claims 49. Neither 47 nor 48 is registered yet, so the three lines land in
  build order and the numbers stay as claimed.* ⚑ *Audit: `E248`'s SPEC
  claims 50 and none claims 49. A clerical note for the implementing run, not
  an author's call.*
- **F3.** *The design's `ttype` arm and mutant name a function no live path
  reaches; the lowered type is made in `ntalty->talty`
  (`lib/lowering/compile-back.chiral:26-30`), and this SPEC moves both there.*
  ⚑ *Audit: the move is the live code's, so it blocks nothing; `K71`'s edit
  is owed (above).*

**Next step.** The build, step 1 first, after `E245`'s step 4, which follows
`E245`'s step 3 as amended under `docs/decisions/decision-bits-op-names.md`.

## 6. Audit

`pipeline-audit`, SPEC level, 2026-10-14 at `3c18d705`.

**Verdict, per step.** Step 1: PASS. Step 2: PASS. Step 3: PASS. No
author-tier FLAG stands: F1 is priced, F2 is clerical, F3 is the live code's.
`records/author-calls.md:737`, which steps 2 and 3 waited on, is dissolved to
(c) by `docs/decisions/decision-bits-op-names.md`; under (c) the `Bits` names
stand and only the run fixtures' `I64` spellings move. `--mark audited` was
withheld by the dispatching session.

**F1, measured.** A scratch `lib/` with one field-carrying constructor,
`(op-probe (pa I64) (pb I64))`, appended to `Op`, and its arm in `op-name`,
`op-bytes` and `bini-body`; resolved with `CHIRALITY_NO_CACHE=1`. The tracked
binary rebuilt from today's blob equals `bin/chirality-bin`; over the probe
blob it gave `C1`, and `C1 == C2`, 1,560,952 bytes against 1,544,568, so
boxing `Op` leaves the fixpoint at `C1 == C2` as decision 20 expects. Both
binaries compiled the probe blob interleaved:

| runs | tracked, median | boxed `C1`, median | `VmHWM`, tracked | `VmHWM`, boxed |
|---|---|---|---|---|
| 5, 50 ms poll | 914 ms | 929 ms | 422,128 kB | 428,476 kB |
| 15, 10 ms poll | 903 ms | 897 ms | 436,824 kB | 438,524 kB |

Single runs reached 1,319 ms, so five-run medians move by up to 3.5% between
sessions; the fifteen-run pair puts the boxing at −0.7% in time and +0.4% in
`VmHWM`, both inside that spread. The 10% tripwire stays, at fifteen runs,
as a guard on the whole step. Shapes that keep `Op` an enum were weighed:
one nullary constructor per resolved name puts about 37 constructors in `Op`,
each with an arm in `op-name`, `op-bytes` and `bini-body`, which is the
per-width repetition decision 3 refuses (`K71.md:346`) and which O1 exists to
avoid (`:309-312`); a separate node beside `en-prim` carrying `(BitsOp,
BitsW)` keeps `Op` nullary at the price of a new constructor in `NInstr`,
`TInstr`, `reify`, `emit-core` and four `Mach` fields. Against a cost below
the spread, neither earns its place, and the design's shape stands.

**FIXes.**
- §2: the `check.chiral` closure row; the `NTalTy` matches in `prog/`, with
  `e185-nt->s` and `e186-nt->s` added to step 1, since load refuses a
  non-exhaustive `case`; the extern scan recursing through `nt-data` and
  `compile-all`'s pass-through of `br-err`; the `setcc` cells named and their
  missing pin stated.
- C3: a conversion's `BitsOp` carries its target, so `bits-op-names : (List
  (Pair Str BitsOp))` could hold no one value for it. The spelling is now
  `bits-op-word`, exhaustive over `BitsOp`, which `bits-parse` inverts by
  search over `bits-op-all`; the duplicate under the kernel, `bits-resolved`,
  is named, with B10 as its guard; `:737`'s outcome recorded.
- §3: the waits rewritten for `:737` dissolved; step 2's cost run at fifteen
  pairs with a 10 ms poll, with the reason.
- §4: every fixture importing a compiler module resolved over the mutant's
  `JB_LIB`, without which MT1 builds a compiler equal to its base and is
  red nowhere; the census row's reading made explicit, so M-NTW's mismatch
  is read; X1 gains a nested `(List (Bits 32))` extern; M-W64's set (a
  32-bit rotate zeroes the upper half at every nonzero offset), M-SIG's
  dropped name and set, and ME's set split from phase 47's R15.
- §5: owed edits to `E245`'s SPEC and to the `bits-op-names` decision.

**Checked and holding.** Every `file:line` in §2 against the live file. Each
exhaustive match over `Op`, `TalTy` and `NTalTy` in `lib/` and `prog/`:
`Op` is matched exhaustively by `op-name`, `op-bytes` and `bini-body` alone,
`op-cmp?` and `fjc-cc` defaulting (`lib/lowering/x64/mach.chiral:1207-1211`),
and `x-binr` and `x-binir` reach `op-bytes` and `bini-body`
(`:1532-1545`); `TalTy` by `tal-ty=?` and `erase-instr`'s `i-const` alone,
every other match defaulting; `NTalTy` by `ntalty->talty` in `lib/` and the
two `prog/` printers above. `const-fits?` is needed for the census and the
fixtures only, `erase-instr`'s arm for the build; the table inside
`prim-table` is what the census reads (`prog/optimizer-census.prog:211`).
C1 to C12 each meet their `E245` line, C9's site excepted (§5). Phase 49 is
claimed by this file alone, and its 21 mutants each name a row. Step 1 reads
no resolved name.
