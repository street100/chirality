---
element: E252
slug: range-guard-range-guard-lim
title: "**The range guard: (range-guard lim pos len) returns len when 0 ≤ pos, 0 ≤ len and pos + len ≤ lim, and otherwise ends through the bounds …"
design: arcs/parts/crypto-primitives-K74.md
status: audited
updated: 2026-10-15
---

# E252 SPEC: **The range guard: (range-guard lim pos len) returns len when 0 ≤ pos, 0 ≤ len and pos + len ≤ lim, and otherwise ends through the bounds …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K74.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `(range-guard lim pos len)`, a prelude extern typed
  `(-> I64 I64 I64 I64)`, returns `len` when `pos ≥ 0`, `len ≥ 0`, `pos ≤ lim`
  and `len ≤ lim − pos`, and otherwise ends through `E176`'s fail routine at
  the label for (range-guard, pos), (range-guard, len) or (range-guard, end).
  It is lowered inline on x64 as four signed compares, each failing one a
  6-byte rel32 `jcc`, 67 bytes a site, with no call and no allocation. It
  runs whether its result is read or not on the shipping path, and phase 53
  shows each bound, each compare's mutant and a wired `dead` dropping an unread
  one.
- **Chosen shape:** Shape B, the design's call
  (`docs/arcs/parts/crypto-primitives-K74.md:191-212`): `n-rguard`,
  `ti-rguard`, a `Mach` field `rgd` and `x64`'s `x-rgd`, in `E250` step 3's
  form (decision 2, `:217`). Spelling and home are decision 1 (`:216`), the
  four compares decision 5 (`:220`), the three bounds and the shared `end`
  label decision 4 (`:219`). Shape B2 is the recorded fallback (`:217`) and is
  not built.
- **Non-goals:** the fail routine, its status, its line and its naming form
  (`E176`'s SPEC); `E251`'s defs that call the guard (`E251`); a refinement
  that sheds a proven guard (`enforcement/N18` to `N22`); the operands'
  secrecy (`crypto-primitives/K68`, `KL1`, decision 6); `dead`'s repair and
  whether it may drop an unread guard (`E17`, PRB-122); the reference
  interpreter's arm (`E218`); Shape A's `native-lib` routine and Shape B2.

## 2. What the code forces

Read 2026-10-15 at `e8ff9a84` against the live files and the audited `E250`
SPEC (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md`), on which an
`E250` revisit against PRB-122 is live. No probe was built; the design's five
probes are its §2 and §7.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the extern (`lib/prelude/prelude.chiral:96-98`) | one line after `bslice` (decision 1) | `bslice` at `:98`, `bcat` at `:99`; the name matches nothing under `lib`, `prog` or `tools` (`grep -rlw`, 2026-10-15) | agrees |
| the extern's signature at lowering | none named | a prelude extern whose kept domains and codomain lower is carried as an `NPrim` (`lib/lowering/compile-front.chiral:444-459`) into the program's prim table beside `prim-table` (`lib/lowering/compile-back.chiral:136-141`, `:330`); `expr-app` finds it there (`lib/lowering/upper/lower.chiral:276-278`) and the TAL check types the `i-prim` by it (`lib/lowering/tal/check.chiral:206`) | agrees: no `prim-table` row. With the extern alone, a def applying it lowers to `i-prim "range-guard"`, `erase-prim` answers `prim not in native subset` (`lib/lowering/tal/erase.chiral:173`), and `filter-erasable` records a named skip of class `extern` naming `range-guard` (`compile-back.chiral:181-190`, `lib/lowering/skip-diag.chiral:15`). That is a state step 1 can ship (§3). ⚑ *Audit 2026-10-15, probed on the tracked binary: an entry reaching such a def fails at compile, exit 1, `no emitted label for entry compile-main \| skip chain for compile-main: compile-main <- rg-case: extern does not lower: range-guard`; a def no entry reaches is dropped, and the ELF is byte-identical to the program without it or the extern, the rule for every unlowered extern (`lib/lowering/compile-all.chiral:42-44`)* |
| `erase-prim` (`erase.chiral:158-174`) | an arm after `op-parse`'s `(none)` and before the `"bget"` test (`K74.md:141-145`) | `two-srcs` and `one-src` exist (`:150-156`); no three-operand helper | constrains: one helper, `three-srcs`, beside them, and any other operand count refused by name, `"range-guard needs 3 operands"`, as `bget`'s arm refuses (`:166`) |
| `lowerable-prim?` (`compile-back.chiral:275-284`) | one arm | `"bget"`, `"blen"`, `"str-len"` by string after `op-parse` and `prim2lib` (`:281-283`) | agrees: a `"range-guard"` test at `:281`, in step 2 alone |
| `NInstr` and `TInstr` (`lib/typing/erased-nf.chiral:26-36`, `lib/lowering/tal/ir.chiral:19-34`) | `n-rguard` and `ti-rguard` | `n-blen` closes `NInstr` at `:36`; `ti-blen` sits at `:29` ahead of the sys face | agrees: `(n-rguard (dst I64) (lim I64) (pos I64) (len I64))` after `n-blen`, `ti-rguard`, the same fields, after `ti-blen`. The constructors are matched in `reify` and `emit-core` alone (`grep` for `ti-blen` and `n-blen`: `bytes.chiral` and `sys.chiral` construct, and match nothing) |
| `reify-instr` (`lib/lowering/tal/reify.chiral:24-35`) | one arm | one arm per constructor | agrees |
| `emit-core`'s three matches (`lib/lowering/mach/emit-core.chiral:46`, `:111`, `:146`) | three arms | `ti-blen`'s arms at `:57`, `:122`, `:166`; the clobber table is read by the emit key (`:484`) | agrees: `cenv-del c dst`, `res-kill-vreg res dst`, and `(emit-i ((mach-rgd m) dst lim pos len) "rgd")` |
| the `Mach` record (`lib/lowering/mach/mach.chiral:26-62`, accessors `:64-137`) | one field, a binder on each accessor | 37 fields, the last `gbnw` (`:62`); each accessor one line matching every field by position; instances `x64` (`lib/lowering/x64/mach.chiral:1680-1766`) and `listing` (`lib/lowering/listing/mach.chiral:51-136`) | constrains: `(rgd (-> I64 I64 I64 I64 (List Asm)))` appended after the last field present when step 2 lands, `gbnw` today or `E250`'s `bwr` and `bld` if they land first; the binder count is then 38, 39 or 40 per accessor, a count and no decision (`K74.md:330-331`). One entry in each instance |
| the encoders (`x64/mach.chiral:87-108`, `:257`, `:635`) | Shape B's site (`K74.md:146-150`) | `x-load-rax`, `x-load-rcx`, `x-load-rdx`, `x-test-rcx` and `x-store-rax` exist. No encoder holds `test rax, rax`, `cmp rax, rdx`, `sub rdx, rax`, `cmp rcx, rdx` or a store of `rcx` | constrains: five one-line encoders, below. `cmp rcx, rdx` is also `E250` step 3's (`E250` SPEC:114), so whichever lands first writes it and the other reads it. "`len` to `dst`" is `x-store-rcx`, `mov [rbp+d], rcx`, since `len` is in `rcx` |
| the jump | a rel32 `jcc` to a label (`K74.md:146-149`) | `enc-jcc` writes `0F cc rel32` (`:1215-1216`), `x-fjc` wraps it as `(a-rel 6 (e-jcc cc) label)` (`:1221-1225`) | agrees: each failing compare is `(a-rel 6 (e-jcc cc) label)`, `cc` 140 for `jl`, 143 for `jg` |
| the clobber table (`x64-clobbers`, `:1443-1462`) | a "clobbers entry" (`K74.md:299`) | the default key answers `clb-rcx`, `{3}`; `x-rgd` writes `rax`, `rcx` and `rdx`; `clb-rdx-rcx` is `{2, 3}` (`:1415`), joined by `"bpt"` at `:1456`. A wrong key miscompiles only under `emit-param`, which `tools/test/mul-widen.sh:87-101` grades by `x64-clobbers`' own answer | constrains: `"rgd"` joins the `clb-rdx-rcx` disjunction at `:1456`, and the gate gains a row reading it (G8, F1). The routine never returns, so no key names a register written on the failing path |
| the mutant needles | one edit to `x-rgd` per mutant (`K74.md:246-248`) | the two `jl` and the two `jg` encode alike. ⚑ *Audit 2026-10-15: `edit` is line-scoped, `grep -cF` counting lines and `awk` replacing the first occurrence within one (`tools/test/gate-judge.sh:46-51`), so no needle spans a line* | constrains: the chain is a def of its own, `rgd-chk lim pos len`, on three lines: `pos`'s load, `test` and `jl`; `len`'s load, `test` and `jl`; `lim`'s load, then the third compare and its `jg`, then `sub`, the fourth compare and its `jg`, one line, so `M-SUM` is one edit. `x-rgd` is one line, `rgd-chk`'s list then `x-store-rcx dst`. Each needle runs from its compare's encoder name through its jump's label, so it matches once in the file even where `x-test-rcx` and `x-cmp-rcx-rdx` also sit in `E250`'s guard (§4) |
| `M-DROPRG` (`K74.md:269-270`) | the `erase-prim` arm emitting `len`'s move alone | `erase-prim` answers one `NInstr` (`erase.chiral:158`) and `NInstr` holds no move | constrains: the mutant edits `x-rgd`'s one line, `rgd-chk`'s call replaced by `len`'s load alone, so `x-load-rcx len` and `x-store-rcx dst` remain. The red set is the design's (F3) |
| the optimizer (`compile-back.chiral:222-230`, `:243-247`; `lib/lowering/upper/optimize.chiral:166-174`, `:263`) | `fold` alone on the shipping path; `optimize` is `dead (fold fn)` | `opt-tfns` applies `fold` alone; `compile-back.chiral:16` imports the optimizer module, so `optimize` is in scope for `M-DCE` | agrees |
| the gate's operands | `(lim pos len)` written into a def (`K74.md:229-231`) | `fold` folds a two-source prim with two constant sources (`optimize.chiral:76`, `:82-93`) and passes a three-source one through | constrains: the fixture applies the guard to a def's parameters, `rg-case lim pos len`, and the entry calls it with the row's literals, so no row reads `fold`'s present reach over constants |
| `E204`'s closed library (`lib/lowering/compile-emit.chiral:309-316`, `:338-342`, `:350-351`) | below `TInstr`, unread (`K74.md:205-212`) | `pure-lib-offender` walks `native-lib`'s `TIFn`s and `prim2lib-table`'s targets alone | agrees: the jumps sit in the object program's code |
| the compiler's closure | no compiler def applies the guard | true of every def under `lib/` (`grep`, above) | agrees: step 1 expects `C1 == C2`, step 2 as §3 states |

**The fail routine's naming form.** `E176` is `design` with no SPEC
(`docs/elements/ledger.md:318`). The site is the same 6-byte `jcc` under
`E250`'s forms (i) and (ii) (`E250` SPEC:72-92). Under (i) the three labels are
`E176`'s entries for this element's pairs. Under (ii) they are three cold
stubs in `x-fin` (`x64/mach.chiral:543`), `mov edi, imm32` naming the pair and
`jmp rel32` to the routine, 10 bytes each. Form (iii), a per-site `call` and
table, changes the site's emission and is a `revisit` trigger for step 2 before
it builds. The label helper, which takes the operation's printed name and the
bound and answers the label, is one mechanism with `E250` step 3's
(`K74.md:222`). It lives in `lib/lowering/x64/mach.chiral`, where `E250` step 3
lists the names (`E250` SPEC:263-267), and whichever of the two builds first
writes it in `E176`'s form.

**The bytes.** `jl` and `jg` rel32 are pinned (FD-140, `records/findings.md:4529`;
X86SDMV2:29419, :29413, signed at :29512). `sub` and `cmp` are FD-129's
(`:4285`, by FD-140 §4). The `test` page (`85 /r`) is unpinned (FD-140 §4).
The ModRM bytes are this SPEC's arithmetic, `K71` decision 14's precedent as
`E250` carries it (`E250` SPEC:106-110), and a gate row convicts each.
⚑ *Audit 2026-10-15: every opcode and ModRM byte below reads off the pinned
SDM transcription, which FD-140 §4's "not pinned" means no `FD` row reads:
X86SDMV2:67366 "REX.W + 85 /r          TEST r/m64, r64", with OF and CF
cleared at :67403 "The OF and CF flags are set to 0."; X86SDMV2:14085
"REX.W + 39 /r              CMP r/m64,r64"; X86SDMV2:65748
"REX.W + 29 /r              SUB r/m64, r64"; X86SDMV2:34472
"REX.W + 89 /r              MOV r/m64, r64". Table 2-2 gives `C0` and `D0`
in the `EAX` row (:2071), `D1` in the `ECX` row (:2072), `C2` in the `EDX`
row (:2073) and `8D` in the `[EBP]+disp32` row under reg `ECX` (:2068). The
mutant jumps: JGE :29416, JLE :29422, JA :29386 (FD-140 §2), and JB
X86SDMV2:29398 "0F 82 cd                      JB rel32". All confirmed.*

| piece | bytes |
|---|---|
| `pos ≥ 0` | `mov rax, [rbp+pos]` `48 8B 85 d32` (`x-load-rax`); `test rax, rax` `48 85 C0` (new `x-test-rax`); `jl (range-guard, pos)` `0F 8C rel32` |
| `len ≥ 0` | `mov rcx, [rbp+len]` `48 8B 8D d32` (`x-load-rcx`); `test rcx, rcx` `48 85 C9` (`x-test-rcx`); `jl (range-guard, len)` `0F 8C rel32` |
| `pos ≤ lim` | `mov rdx, [rbp+lim]` `48 8B 95 d32` (`x-load-rdx`); `cmp rax, rdx` `48 39 D0` (new `x-cmp-rax-rdx`, ModRM `11 010 000`); `jg (range-guard, end)` `0F 8F rel32` |
| `len ≤ lim − pos` | `sub rdx, rax` `48 29 C2` (new `x-sub-rdx-rax`, ModRM `11 000 010`); `cmp rcx, rdx` `48 39 D1` (new `x-cmp-rcx-rdx`, ModRM `11 010 001`); `jg (range-guard, end)` `0F 8F rel32` |
| the result | `mov [rbp+dst], rcx` `48 89 8D d32` (new `x-store-rcx`, ModRM `10 001 101`) |

Sixty-seven bytes a site. `x-cmp-rcx`'s `48 39 C8` (`:149`) and `x-sub`'s
`48 29 C8` (`:145`) are the same rows at other registers. After `pos ≥ 0` and
`pos ≤ lim` pass, `lim − pos` lies in `[0, lim]` and does not wrap
(`K74.md:396-405`).

**Prior art.** FD-137 (`records/findings.md:4473`): Go and Rust check inline
and call a cold out-of-line routine on failure, the placement this site takes.
FD-40 §2 (`:638`): Go's slice range is one ordered chain, GOSPEC:4077, which
implies the `pos ≤ lim` link. FD-140 for the jump bytes. Queried 2026-10-15:
`grep -n -i 'willreturn\|early bounds\|_ = b\[7\]' records/findings.md`
matches nothing, so the design's owed row on whether a published compiler keeps
an unread bounds check stands owed (`K74.md:276-280`); no step rests on it.

- **Constraints carried into §3:** the extern in a step of its own ahead of
  the routine; `three-srcs`; five encoders, `x-cmp-rcx-rdx` shared with `E250`
  step 3; `x-store-rcx` for the result; the field after whatever is last; the
  `"rgd"` clobber key and its row; the chain in `rgd-chk` on three lines,
  the last two compares on one; `M-DROPRG` at `x-rgd`'s one line; operands through a def's parameters; the label helper shared with
  `E250` step 3.
- **Refusals:** none. The live code admits Shape B.

## 3. Change plan (ordered, commit-sized)

Both steps edit the compiler's closure and owe the build rule
(`docs/definitions/working-discipline.md:15-72`): build-new from the blob, the
suite, promote, a non-empty check before every `cmp`, `(ulimit -s unlimited; …)`
on every build, a stop at `C4`. Each step's rows and mutants land in its
commit.

**Waits and order.** Step 1, then step 2.

- **Step 1** waits on nothing outside this file. `E208`'s floor is built
  (`docs/elements/ledger.md:479`), so the gate stands on it now. It is the one
  step that builds before `E176`'s routine. It is not a stand-in: no def
  applying the guard lowers until step 2, and the refusal is named, `E250`
  step 1's state for its names (`E250` SPEC:214-215).
- **Step 2** waits on step 1, on `E176`'s fail routine as a commit of its own
  with its gate rows, and on `E176`'s SPEC fixing the naming form: (i) or (ii)
  builds as written, (iii) is a `revisit` of this step (§2). It does not wait
  on `E176`'s SPEC settling `E204` (§2). The label helper and `x-cmp-rcx-rdx`
  are written by whichever of this step and `E250` step 3 lands first. No guard
  lowers before the routine: a guard ending by `ud2`, or none, is the stand-in
  `docs/decisions/decision-state-map-range-guard.md` §4 refuses.
- If `E176`'s routine lands before step 1 builds, the two steps may land as
  one commit, and G0a is never registered.

### Step 1: the extern, refused at lowering by name, and phase 53
- **Target:** `lib/prelude/prelude.chiral`, after `bslice` (`:98`). The gate:
  `tools/test/range-guard.sh`, `prog/gate-range-guard.chiral`, the fixtures
  `tools/test/samples/e252_range_guard_fixture.chiral` and
  `tools/test/samples/e252_range_guard_refuse.chiral`, and the line
  `run_phase 53 "the range guard (E252)"   range-guard.sh` after the highest
  phase line present when it lands (`tools/test/run-tests.sh:402` holds
  phase 50's today; 51 and 52 are `E250`'s and `E251`'s).
- **Change:** `(extern range-guard (-> I64 I64 I64 I64))`. Nothing else in
  `lib/`.
- **Gate rows:** G0a, G0b. **Mutants:** M-EXT, M-ESIG.
- **Build:** the cycle, `C1 == C2`: no compiler def applies the name and no
  emission changes.
- **Size:** S, one `lib/` line; the gate's first 180 lines.

### Step 2: the lowering, with its labels. Waits on `E176`'s routine commit
- **Target:**
  - `lib/typing/erased-nf.chiral` `NInstr`: `(n-rguard (dst I64) (lim I64) (pos I64) (len I64))`.
  - `lib/lowering/tal/ir.chiral` `TInstr`: `ti-rguard`, the same fields.
  - `lib/lowering/tal/reify.chiral` `reify-instr`: one arm.
  - `lib/lowering/tal/erase.chiral`: `three-srcs` beside `two-srcs`; in
    `erase-prim`, an arm after `op-parse`'s `(none)` and before the `"bget"`
    test.
  - `lib/lowering/compile-back.chiral` `lowerable-prim?`: a `"range-guard"`
    test at `:281`.
  - `lib/lowering/mach/emit-core.chiral`: `cenv-step`, `res-def-kill`,
    `emit-instr`.
  - `lib/lowering/mach/mach.chiral`: the field `(rgd (-> I64 I64 I64 I64 (List Asm)))`
    appended after the last field, a binder on each accessor, `mach-rgd`.
  - `lib/lowering/x64/mach.chiral`: `x-test-rax`, `x-cmp-rax-rdx`,
    `x-sub-rdx-rax`, `x-cmp-rcx-rdx` (unless `E250` step 3 wrote it),
    `x-store-rcx`, `x-rgd`, the label helper (unless `E250` step 3 wrote it)
    and the three (range-guard, bound) labels in `E176`'s form, `"rgd"` in
    `x64-clobbers`' `clb-rdx-rcx` disjunction (`:1456`), the `x64` entry;
    under form (ii), three stubs in `x-fin`.
  - `lib/lowering/listing/mach.chiral`: the entry, printing
    `<dst> = range-guard <lim> <pos> <len>`.
- **Change:** `erase-prim` reads `"range-guard"` over three operands as
  `(n-rguard dst lim pos len)` and refuses any other count by name.
  `ti-rguard` defines `dst` and kills its fact. `x-rgd` is §2's byte table, in
  order, laid out as §2's needle row fixes: `rgd-chk` on three lines, the
  `end` label shared by the last two jumps, and `x-rgd` one line. `"rgd"`
  joins the class comment above `clb-none` (`x64/mach.chiral:1388-1390`) at
  `{2,3}`.
- **Gate rows:** G1 to G8; G0a retires (its fixture now returns, read by G1),
  G0b stays. **Mutants:** M-POS, M-LEN, M-PLIM, M-END, M-GE, M-GE3, M-LE0,
  M-UNS, M-UNS3, M-SUM, M-LBL, M-RET, M-DROPRG, M-DCE, M-CLB; M-EXT and M-ESIG
  re-pinned.
- **Build:** the cycle. `C1 == C2` unless the step changes what every image
  carries, form (ii)'s stubs in `x-fin` or form (i)'s entries if this step adds
  them to every image; then `C1` differs from the tracked binary's output and
  the first agreement is `C2 == C3`.
- **Size:** M, about 95 `lib/` lines, 38 to 40 of them the accessors, 5 the
  encoders, 25 in `x64` with the labels, 30 more under form (ii)'s stubs; the
  gate's next 250.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

The gate is native on `E208`'s floor in `E250`'s shape (`E250` SPEC:289-303,
under `E245` SPEC:388-406): a raw entry module `prog/gate-range-guard.chiral`,
entry `gate-range-guard-main`, importing `evidence/gate-judge` and
`evidence/expect`, no `extern` and no `porttype`, every child through `gj-run`
under a written `Deadline`, rows `gj-row` or `ex-has`, ending in `gj-tally`.
The front end `tools/test/range-guard.sh` builds and never judges, and hands
the judge `<key> <path>` lines on stdin. Each compiler mutant is
`prog/compiler.prog` resolved over a scratch `lib/` with one edit, named by
`JB_LIB` under `CHIRALITY_NO_CACHE=1` (`tools/test/judge.sh:27-37`), and every
fixture is rebuilt by it, its blob resolved over the same `JB_LIB`
(`judge_blob`, `:35-39`). ⚑ *Audit 2026-10-15: M-EXT and M-ESIG edit the
prelude, which no compiler def applies, so their compiler is byte-identical
to the base and they reach a row only through the fixture's blob; resolved
over the tracked `lib/`, both survive.* A needle matching other than once, or an edit that
changes nothing, is refused. Each mutant runs over every row and pins its whole
red set, and an empty red set reads red as a survivor
(`prog/gate-shamir.chiral:649`).

**Instruments.** A child gets no argument, so each run row is a scratch copy
of `e252_range_guard_fixture.chiral` with its `(lim pos len)` written as the
literals of the entry's call `(rg-case lim pos len)`, where
`rg-case (-> I64 I64 I64 I64)` is `(lam (lim pos len) (range-guard lim pos len))`.
G7's copies call `rg-used`, `(let (r (range-guard lim pos len)) (- (+ pos r) pos))`,
or `rg-unread`, `(let (r (range-guard lim pos len)) 7)`, returning that value.
An in-range child prints the returned value in decimal and exits 0. A failing
child ends through the routine, and the row reads the status and the stderr
line `E176`'s SPEC fixes for the class
(`docs/decisions/decision-bounds-trap-form.md:106-111`), naming `range-guard`
and the bound; the judge's expected text is written from that SPEC, which is
part of step 2's wait. A refusal row compiles its blob with `$CC` as a child
and reads the needle with `ex-has` (`prog/gate-linear-record.chiral:105`). G8's
fixture `tools/test/samples/e252_range_guard_clobber.chiral` imports
`lowering/x64/mach` and is resolved over the same `JB_LIB`.

**Rows.**

| # | row | step |
|---|---|---|
| G0a | the fixture at (200, 192, 8) is refused at compile, exit 1, the line holding `rg-case: extern does not lower: range-guard`, the skip class `extern` (§2). ⚑ *Audit 2026-10-15: measured on the tracked binary with the extern declared in the probe, the full line in §2* | 1 only |
| G0b | `e252_range_guard_refuse.chiral`, `(range-guard 200 0 b)` with `b : Bytes`, is refused at load, `type mismatch` | 1, 2 |
| G1 | in range, each prints `len`: (200, 192, 8) → 8, `pos + len = lim`; (200, 0, 0) → 0; (200, 200, 0) → 0; (200, 0, 200) → 200; (0, 0, 0) → 0 | 2 |
| G2 | (200, −1, 8) ends naming `pos` | 2 |
| G3 | (200, 0, −1) ends naming `len` | 2 |
| G4 | (200, 193, 8), `pos + len = lim + 1`, ends naming `end` | 2 |
| G5 | (−2, 2^63 − 1, 0) ends naming `end`, the `pos ≤ lim` compare's row | 2 |
| G6 | (200, 0, 2^63 − 1) and (200, 2^63 − 1, 1) end naming `end` | 2 |
| G7 | `rg-used` at (200, 192, 8) prints 8 and at (200, 193, 8) ends naming `end`; `rg-unread` at (200, 193, 8) ends naming `end`, and does not exit 7 | 2 |
| G8 | `(x64-clobbers "rgd")` answers `{2, 3}`, read from the module under test, `tools/test/mul-widen.sh`'s rung 3 | 2 |

**Mutants**, each a one-edit compiler. The red set is the rows' reading,
recounted from the design's (`K74.md:246-274`, `:428-437`) with G0b and G8
added; each is measured on the step that lands it and pinned there, and a set
that differs is a finding reported with both.

| # | the edit | red at |
|---|---|---|
| M-EXT | the extern line removed | step 1: G0a and G0b, an unknown name at load. Step 2: G0b and G1 to G7 |
| M-ESIG | the extern typed `(-> I64 I64 Bytes I64)` | step 1: G0a, refused at load, and G0b, which loads. Step 2: G0b and G1 to G7 |
| M-POS | the `pos` compare and jump removed | G2 alone, which prints 8 |
| M-LEN | the `len` compare and jump removed | G3 alone, which prints −1 |
| M-PLIM | the `pos ≤ lim` compare and jump removed | G5 alone, which prints 0 |
| M-END | the `len ≤ lim − pos` compare and jump removed | G4, G6's first row, and G7's two rows at (200, 193, 8), which print 8 and exit 7 |
| M-GE | the last `jg` as `jge`, `0F 8D` | every G1 row with `len = lim − pos`, all but (200, 0, 0), and G7's in-range row |
| M-GE3 | the `pos ≤ lim` `jg` as `jge` | G1's (200, 200, 0) and (0, 0, 0) |
| M-LE0 | `pos`'s `jl` as `jle`, `0F 8E` | G1's three `pos` 0 rows, G3, and G6's first row, which name `pos` |
| M-UNS | `pos`'s `jl` as `jb`, `0F 82` | G2 alone; `test` clears the carry, so M-POS's set by another edit |
| M-UNS3 | the `pos ≤ lim` `jg` as `ja`, `0F 87` | G5 alone. The fourth compare's `ja` is equivalent and not run (`K74.md:261-263`) |
| M-SUM | the third and fourth compares replaced by `add rax, rcx` (`x-add`, `48 01 C8`, `x64/mach.chiral:143`), `cmp rax, rdx`, `jg end`, one edit on `rgd-chk`'s third line | G6's second row alone, whose sum wraps to −2^63 and prints 1 |
| M-LBL | `pos`'s jump to `len`'s label | G2 alone, on the line |
| M-RET | the result stored from `rax`, `pos` | G1's (200, 192, 8), (200, 200, 0) and (200, 0, 200), and G7's in-range row |
| M-DROPRG | `x-rgd` reduced to `x-load-rcx len` and `x-store-rcx dst`, `rgd-chk`'s call replaced | G2 to G6, and G7's two failing rows |
| M-DCE | `opt-tfns` applying `optimize`, `dead` after `fold`, in place of `fold` (`compile-back.chiral:243-247`) | G7's `rg-unread` row, which exits 7. Any further red is `dead`'s own defect (EN-24, `docs/elements/ledger.md:135`) and is recorded beside the set |
| M-CLB | `"rgd"` left at the default key | G8 alone |

**Needles**, fixed at audit 2026-10-15 so each is one line-scoped `edit`
(§2). M-EXT and M-ESIG: the extern's line in `lib/prelude/prelude.chiral`,
the whole line removed, or its `(-> I64 I64 I64 I64))` given `Bytes` third.
M-POS, M-LE0, M-UNS, M-LBL: `rgd-chk`'s first line, from `x-test-rax`
through the `pos` label; the edit removes the span, or sets `cc` 142 (`jle`)
or 130 (`jb`), or names the `len` label. M-LEN: the second line, from
`x-test-rcx` through the `len` label, removed. M-PLIM, M-GE3, M-UNS3: the
third line, from `x-cmp-rax-rdx` through the first `end` label, removed or
`cc` 141 (`jge`) or 135 (`ja`). M-END and M-GE: the same line, from
`x-sub-rdx-rax`, or from `x-cmp-rcx-rdx`, through the second `end` label,
removed or `cc` 141. M-SUM: the same line, from `x-cmp-rax-rdx` through the
second `end` label, replaced by `x-add`, `x-cmp-rax-rdx` and one `jg` to
`end`. M-DROPRG and M-RET: `x-rgd`'s line, `rgd-chk`'s call replaced by
`len`'s load alone, or `x-store-rcx` by `x-store-rax`. M-DCE: `(fold t)` at
`compile-back.chiral:247`, which matches once, made `(optimize t)`. M-CLB:
`(str-eq k "rgd")` in `x64-clobbers`, made a key no emit builds. Each needle
holds its compare's encoder name and its label, so it matches once in the
file beside `E250`'s guard and the division guard's `x-test-rcx`.

- **Baseline:** no `tools/test/range-guard.sh` and no `range-guard` under
  `lib/`, `prog/` or `tools/`. `run_phase` lines read 42 to 46 and 50
  (`tools/test/run-tests.sh:397-402`), 46 uncommitted; 47 to 49, 51 and 52 are
  claimed by `E245`, `E244`, `E247`, `E250` and `E251` and unregistered. 53
  matches nothing in `tools/`, `docs/`, `records/` or `.planning/` (`grep -rn
  'phase 53'`, 2026-10-15).
- **Expected:** after step 1, G0a and G0b `ok`, M-EXT and M-ESIG red at their
  step-1 sets. After step 2, G0b and G1 to G8 `ok` and every mutant red at its
  set.
- **Named phase:** 53, `run_phase 53 "the range guard (E252)"   range-guard.sh`.
- **Done when:** `tools/test/range-guard.sh` drives
  `prog/gate-range-guard.chiral`'s `gj-tally` to exit 0 with every row `ok`
  and every mutant red at its pinned set, the suite shows phase 53 green with
  the phases before it as they were, and each step's fixpoint held as §3
  states.

## 5. Residue and links

- **Deliberately unbuilt:** the fail routine, status, line and naming form,
  `E176`; the callers, `E251`; the refinement that sheds a proven guard,
  `enforcement/N18` to `N22`; the operands' label, `crypto-primitives/K68` and
  `KL1`; `dead`'s repair, `E17`, under PRB-122
  (`records/lenses/problems.md:1714`); the reference interpreter's arm,
  `E218`; Shape B2, the fallback, unless a `Mach` revisit makes fields cheap.
- **Owed outside this file, none written by this run:**
  - `E176`'s SPEC, which does not exist: the three (range-guard, bound) pairs
    beside `E250`'s sixteen, as entries under form (i) or stubs under (ii);
    the routine entered by a jump from inside a frame and never returning; its
    label in every image that holds a guard; the routine as its own commit.
  - `E250` SPEC, a link once either builds: the label helper and
    `x-cmp-rcx-rdx` are shared, and F4's 37 binders read 38 to 40 when `rgd`
    lands first. If this element builds first, a `revisit` trigger for its
    step 3 (`K74.md:326-331`); nothing owed before. The live revisit against
    PRB-122 on that file is untouched.
  - The design's §6 list stands as written (`K74.md:310-347`): the note
    `docs/decisions/decision-state-map-range-guard.md` (three compares read
    four, the drop holds of `dead` alone), `K73.md:186`, `:198`, the roster
    row at `docs/arcs/crypto-primitives-arc.md:1446`, `K67` decision 8 against
    PRB-122, `E218`'s op table.
  - Research: the design's owed row (`K74.md:276-280`), LLVMLANGREF:2524-2530
    `willreturn` beside Go's `_ = b[7]`; and an `FD` row reading the `test`,
    `cmp`, `sub` and store cells this SPEC's bytes take from X86SDMV2 (§2),
    which FD-140 §4 leaves unread. No step rests on either.
- **FLAGs, for the audit.**
  - **F1.** *G8 and M-CLB are not in the design's gate. `x-rgd` writes `rdx`,
    so its key joins `clb-rdx-rcx`, and a key left at the default is a
    miscompile only `emit-param` shows; `E250`'s G9 is the precedent.*
  - **F2.** *G0a, G0b, M-EXT and M-ESIG are step 1's, added so the extern
    lands with a mutant that runs. G0a retires at step 2.*
  - **F3.** *M-DROPRG moves from the `erase-prim` arm to `x-rgd`, since
    `erase-prim` answers one `NInstr` and none is a move. Its red set is the
    design's.*
  - **F4.** *Five encoders and `three-srcs` the design did not list; about 95
    `lib/` lines against its 85.*
- **Follow-on:** `E251`, the consumer; `E176`'s SPEC; `E250` step 3, for the
  shared helper.
- **Related:** [[arcs/crypto-primitives-arc]],
  [[arcs/parts/crypto-primitives-K74]], [[arcs/parts/crypto-primitives-K73]],
  [[elements/specs/E250-byte-order-at-every-load-SPEC]],
  [[elements/specs/E251-keccak-state-map-keccak-f-SPEC]],
  [[decisions/decision-state-map-range-guard]],
  [[decisions/decision-bounds-trap-form]], [[definitions/working-discipline]],
  [[records/findings]].

Every `E#` named here is minted: E17, E176, E204, E208, E218, E245, E244,
E247, E250, E251. Every roster row named exists: `crypto-primitives/K67`,
`K68`, `K73`, `K74`, `KL1`, `enforcement/N18` to `N22`.

**Next step.** `pipeline-audit` at SPEC level on this file. Step 1 builds once
audited; step 2 waits on `E176`'s SPEC and its routine commit.

## 6. SPEC audit, 2026-10-15

`pipeline-audit` at SPEC level. Bundle:
`python3 tools/pack/pack.py E252 --audit spec`, at `79b512a5`, the tracked
`bin/chirality-bin` unchanged (sha256 `40100795d95c5d91…`). Eight probes ran
on it through `bin/chirality` under `CHIRALITY_NO_CACHE=1`, files outside the
tree. **Verdict: PASS, both steps.** No FLAG blocks. Every fix is in place,
marked ⚑ where it changed a claim.

**Step 1 as a shippable state, probed.** With the extern declared:

| # | program | measured |
|---|---|---|
| Q1 | the entry calls `rg-case`, which applies the guard | exit 1, `no emitted label for entry compile-main \| skip chain for compile-main: compile-main <- rg-case: extern does not lower: range-guard` |
| Q2 | `rg-case` defined, the entry returns 7 and never reaches it | exit 7; the ELF is byte-identical to Q0's |
| Q3 | the entry calls `rg-unread` | exit 1, the same chain naming `rg-unread` |
| Q4 | the extern declared and applied by nothing | the ELF is byte-identical to Q0's |
| Q5 | `(range-guard 200 0 b)` with `b : Bytes` | exit 1, `load: type mismatch` |
| Q6 | Q1 with the extern removed | exit 1, `load: unknown name range-guard` |
| Q7 | Q1 with the extern typed `(-> I64 I64 Bytes I64)` | exit 1, `load: type mismatch` |

Q0 is the control, an entry returning 7. So a def applying the guard is
refused where an entry reaches it, by name, with status 1, through
`compile-all`'s skip chain (`lib/lowering/compile-all.chiral:42-44`). A def
nothing reaches is dropped and leaves no byte in the image, the rule for every
unlowered extern, with no run-time observable to hide. The refusal is one the
gate observes, and G0a now pins its line and status. The extern is not a
stand-in: step 2 replaces nothing it lands and adds the lowering beside it.
`E250` step 1's state is the same kind, names typed at load and lowering
refused by name until a later step (`E250` SPEC:214-215). One difference is
reported, not flagged: `E250` step 1 carries its own typing rules, and this
step carries one line under the generic extern rule. It unblocks no consumer,
since `E251` waits on this element built (`E251` SPEC:59, :62). §3 already
lets the two steps land as one commit when `E176`'s routine is in.

**Check 1, citation truth.** Opened on their claims: `prelude.chiral:96-99`;
`compile-front.chiral:444-459`; `compile-back.chiral:136-141`, `:181-190`,
`:222-230`, `:243-247`, `:275-284`, `:330`; `lower.chiral:276-278`;
`check.chiral:206`; `erase.chiral:150-156`, `:158-174`, `:166`, `:173`;
`skip-diag.chiral:15`; `erased-nf.chiral:26-36`; `ir.chiral:19-34`;
`reify.chiral:24-35`; `emit-core.chiral:46`, `:57`, `:111`, `:122`, `:146`,
`:166`, `:484`; `mach/mach.chiral:26-62`, `:64-137`, 37 fields;
`x64/mach.chiral:87-108`, `:143`, `:145`, `:149`, `:257`, `:543`, `:635`,
`:1201-1225`, `:1415`, `:1443-1462`, `:1456`, `:1680-1766`;
`listing/mach.chiral:51-136`; `optimize.chiral:76`, `:82-93`, `:166-174`,
`:263`; `compile-emit.chiral:309-316`, `:338-342`, `:350-351`;
`mul-widen.sh:87-101`; `judge.sh:27-39`; `gate-judge.sh:46-51`;
`gate-shamir.chiral:649`; `gate-linear-record.chiral:105`; ledger `:135`,
`:318`, `:479`; `findings.md:638`, `:4285`, `:4473`, `:4529`;
`problems.md:1714`; `decision-bounds-trap-form.md:106-111`; the `E250` SPEC
lines; the `K74` lines. Three fixes: `compile-back.chiral:15` read `:16`, the
optimizer's import; the design's mutant recount is `K74.md:428-437`, the file
ending at 442; and §2 cited `.planning/DISPATCH-QUEUE.md:917`, the agent tier,
in a human-tier SPEC, removed beside the ledger cite it repeated.

**The bytes.** Each of the five new encodings reads off the pinned SDM
transcription, now cited in §2: `48 85 C0` (`85 /r`, ModRM `C0`), `48 39 D0`
(`39 /r`, `D0`, `cmp rax, rdx`), `48 29 C2` (`29 /r`, `C2`, `sub rdx, rax`),
`48 39 D1` (`D1`, `cmp rcx, rdx`, `E250`'s byte), `48 89 8D d32` (`89 /r`,
mod 10 reg `rcx` r/m `rbp`). The existing four agree with their defs:
`x-load-rax` `48 8B 85`, `x-load-rcx` `48 8B 8D`, `x-load-rdx` `48 8B 95`,
`x-test-rcx` `48 85 C9`; `enc-jcc` writes `0F cc rel32`, 140 `jl` and 143
`jg`. The site is 7 + 3 + 6, 7 + 3 + 6, 7 + 3 + 6, 3 + 3 + 6 and 7: 67
bytes, so §1's "about" is dropped. FD-140 §4's unpinned `test` page is the
pinned transcription unread by any row: owed as one `FD` row (§5), and no
byte waits on it.

**The four compares.** `x-rgd`'s order is `K74`'s proof (`K74.md:396-405`):
`pos ≥ 0` jumps `jl` to `pos`, `len ≥ 0` `jl` to `len`, `pos ≤ lim` `jg` to
`end` with `pos` in `rax` and `lim` in `rdx`, then `rdx := lim − pos`, which
lies in `[0, lim]`, and `len ≤ lim − pos` `jg` to `end`. `test` clears OF and
CF (X86SDMV2:67403), so `jl` after it reads the sign and `jb` never jumps,
M-UNS's ground.

**The clobber key.** `x-rgd` writes `rax`, `rcx` and `rdx`; `"rgd"` in the
disjunction at `:1456` answers `clb-rdx-rcx`, `{2, 3}`, as `"bpt"` does. G8
reads it from a fixture importing `lowering/x64/mach`, `mul-widen.sh`'s rung
3. F1 holds: the key is forced by the encoding, and `E250`'s G9 is the
precedent. Step 2 also gains the class comment's line.

**The `Mach` field.** After the last field present when step 2 lands:
`gbnw` today (`:62`), so 38 binders; 39 or 40 after `E250`'s `bwr` and
`bld`. `E250` steps 2 and 3 state both landing orders since CP-69 (⚑ 2026-10-15: this read they say "after `gbnw`" and "37 accessors"); §5's
owed link covers the order.

**Gate soundness, two defects fixed.**
- M-EXT and M-ESIG edit the prelude, which no compiler def applies, so their
  compiler is byte-identical to the base (Q4's ELF is Q0's). They reach a row
  only through the fixture's blob, which §4 had resolved over the tracked
  `lib/` for every fixture but G8's. As written both survived at both steps.
  §4 now resolves every fixture's blob over the mutant's `JB_LIB`
  (`judge_blob`, `judge.sh:35-39`). Q6 and Q7 measure the step-1 reds.
- `gate-judge.sh`'s `edit` is line-scoped, so no needle spans a line. "Each
  compare and its jump on a line of its own" made M-SUM, the third and fourth
  compares replaced together, two edits, and M-DROPRG, the whole chain gone,
  a span of four lines. §2 and §3 now fix the layout: the chain in
  `rgd-chk` on three lines, the last two compares sharing one, and `x-rgd` one
  line. §4 gains the needle per mutant, each holding its compare's encoder
  name and label, so each matches once in a file where `x-test-rcx` already
  sits in the division guard (`:257` and its use) and `x-cmp-rcx-rdx` will
  sit in `E250`'s guard. M-SUM uses `x-add`, `48 01 C8` (`:143`), `add rax,
  rcx`, so it needs no encoder. F3 holds.

**Red sets, recounted against G0 to G8.** Each set is exact: M-POS and M-UNS
G2; M-LEN G3 (prints −1); M-PLIM and M-UNS3 G5 (prints 0); M-END G4, G6's
first row and G7's two rows at (200, 193, 8); M-GE every G1 row but (200, 0, 0)
and G7's in-range row; M-GE3 G1's (200, 200, 0) and (0, 0, 0); M-LE0 G1's
three `pos` 0 rows, G3 and G6's first row; M-SUM G6's second row (the sum
wraps to −2^63); M-LBL G2; M-RET G1's (200, 192, 8), (200, 200, 0),
(200, 0, 200) and G7's in-range row; M-DROPRG G2 to G6 and G7's two failing
rows; M-DCE G7's unread row; M-CLB G8. G0b and G8 are untouched by every
`x-rgd` mutant, and G6's second row ends at the third compare under every
mutant but M-SUM. M-EXT and M-ESIG at step 2: G0b (unknown name, or a blob
that loads) and G1 to G7, and G8 stays green, since `lowering/x64/mach`
applies no guard. Every row has a killer.

**M-DCE.** `(fold t)` matches once, at `compile-back.chiral:247`, and
`optimize` is `dead (fold fn)` (`optimize.chiral:263`), in scope by the import
at `:16`. The mutant compiler is built by the tracked binary, so it is sound
itself and applies `dead` to the fixtures alone.

**Sizing and phase.** Step 1 is one line and its gate. Step 2 is one commit,
about 95 `lib/` lines over nine files, `E250` step 3's scale. Both owe the
build rule, stated. Phase 53 matches nothing; `run_phase` lines read 42 to 46
and 50 (`run-tests.sh:397-402`).

**Residue.** Every `E#` named is minted; every roster row exists. F1 to F4
are settled by the code and the design, none an author's call.

**Prior art.** FD-137 and FD-40, as §2 states, and FD-140 for the jumps. The
owed rows stand: the drop question (`K74.md:276-280`) and an `FD` row reading
the SDM cells §2 now cites.
