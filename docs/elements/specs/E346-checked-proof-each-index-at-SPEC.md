---
element: E346
slug: checked-proof-each-index-at
title: **A checked proof of each index at chirality lower**
design: arcs/parts/lowering-and-emit-LE64.md
status: audited
updated: 2026-11-22
---

# E346 SPEC: **A checked proof of each index at chirality lower**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE64.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `1058da75`, 2026-11-18. The working tree holds other sessions' edits under
`lib/lowering/tal/` (`sys.chiral`, `crossing-wraps.chiral`, `target-linux.manifest`) and in
`tools/test/run-tests.sh`; every `lib/` line below was read from the working tree and is
re-taken at each step's base. Paths stand under `lib/lowering/tal/`; `E330` moves them to
`lib/lowering/lower/` and renames `TalTy` to `LowerTy`, `TalSig` to `LowerSig` and
`tal-ty=?` to `lower-ty=?` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:44-48`,
`:421`), so this file's `tal-sub?` is `lower-sub?` once `E330` lands. Design lines are the
design file's own, at `310317fd`, after its revisit LE-19 (`records/lowering-and-emit.md`).
The §2 rows for F11, F12 and the weakening were read at HEAD `fca4c3f8`, where no `lib/`
file differs from `1058da75`. Re-read by the SPEC audit at `f9719f04`: `git status --short
lib/` is empty, the other sessions' edits named above landed with `E338` (`bd99aa28`), and
`git diff 1058da75 f9719f04 -- lib/` touches only `sys.chiral` (six functions added, no byte
access among them), `crossing-wraps.chiral`, `target-linux.manifest` and
`lib/ports/sock.port`, none at a line this file cites. Q15, F4, F11, their gate rows and the order lines were re-read at HEAD `0cd6e301` against `E410`'s audited SPEC and `E411`'s (revisit LE-50, `records/lowering-and-emit.md`), so the SPEC stands at `draft` for a bounded re-audit of those parts; every changed line keeps its number. The re-audit (§7, 2026-11-22) passed them with seven FIXes, each made on its own line.

## 1. Deliverable

- **After this runs:** `i-bget`, `i-bput`, `i-sget` and `i-sput`, and their erased forms,
  carry `Bx := (bx-open) | (bx-proved)`; `TalTy` carries `tt-rng` over `refine.chiral`'s
  `Constraint` and `tt-len`, related by `tal-sub?`; `ck-fn`'s one forward walk derives
  facts F1 to F12, F11 adding `+`, `-` and `*` by a non-negative constant under an
  overflow test and F12 ranging a loaded byte and an `sw16` slot, installs `(s-le, r)`
  beside each `(s-lt, r)` and `(s-ge, r)` beside each `(s-gt, r)`, and accepts a
  `bx-proved` access only under A1 to A3, so a counted loop whose entry declares its
  invariant proves its access; judge E1 refuses
  any proved mark in an image function `ck-fn` did not admit; `LE56`'s rule B3 admits a
  block holding byte accesses at `(cat A)` under question 4's conditions; the hand
  library's provable accesses are marked and a census pins the counts. Phase 143 holds
  every row and runs every mutant. No emitted byte moves until `enforcement/N19` makes the
  two marks emit differently.
- **Chosen shape:** Shape A with Shape L2 (design `:362-370`, questions 1 and 5 at `:374`,
  `:378`): refined register types derived in the walk and declared at boundaries, and a
  separate tie table from a register to a cell's length word. The forms, facts, access
  rule, admission and E1 are the design's §5a (`:392-478`); this file sequences them.
- **Non-goals:** the trap and its evaluator half (`enforcement/N19`); the fail routine
  (`E176`); a bound against a sum of two registers, a linear sum of atoms (design question
  6, `:379`, `E41`; §5); carrying an
  upper refinement onto a lowered access (`lowering-and-emit/LE68`); `ck-fn` on lowered
  output (`enforcement/N8`); the `tt-word` wildcard's repair (`enforcement/N15`); the
  forms `i-sys`, `i-bptr`, `i-rget`, `i-rput`, `tt-raw` and the block surface (`LE56`).
- **Every other cell-touching kind takes no mark** (design question 3, `:376`), so
  `records/author-calls.md:776`'s "cover everything" leaves none undisposed: `i-bnew` and
  `i-blen` write and read the length word at offset 0 and are tie sources (F3, F2); `i-con`,
  erased to `n-cona`, and a `tt-case`'s binds reach fields at offsets the constructor fixes;
  a literal cell (`ti-lit`) is read through the four forms and written by none; a typed
  `i-prim "bget"` is an open width-1 read, `"blen"` a tie source and `"str-len"` a length
  read over a `tt-str` handle A1 refuses; every other `prim2lib-table` row erases to a call
  into the `(cat B)` library (§2, the `erase.chiral:272-279` row).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the hand library: `bytes.chiral`, `sys.chiral`, `sys-linkage.chiral` | each library access `ck-fn` proves is marked (`:473-478`) | all 162 functions at `f9719f04` (156 when `LE56` counted them; `E338` added six to `sys.chiral`, none holding a byte access) are erased `TIFn` with no register type (`ir.chiral:54-55`); `ck-fn` reads typed `TFn` only (`check.chiral:346-349`), so no library access can be proved until `LE56` rewrites the library onto typed blocks (`docs/arcs/parts/lowering-and-emit-LE56.md` §5a, "The library rewritten") | constrains: the marks and the census wait on `LE56` (step 6); before it the 120 hand accesses take `(bx-open)` in step 1 and E1 refuses any proved mark among them |
| `ssa.chiral:33-34`, `:36-37`; `lib/typing/erased-nf.chiral:37-38`, `:40-41`; `ir.chiral:30-31`, `:33-34` | `Bx` a field on the eight forms, on `SlotW`'s precedent | `ssa.chiral` and `ir.chiral` cannot import each other (flat namespace, `erased-nf.chiral:10-17`); `SlotW` lives in a leaf both import (`lib/lowering/mach/slot-width.chiral:7`, imported at `ssa.chiral:15`, `ir.chiral:14`, `erased-nf.chiral:26`); no `Bx`, `bx-open` or `bx-proved` exists under `lib/` or `prog/` | constrains: `Bx` goes in a new leaf `lib/lowering/mach/index-mark.chiral`, imported by the three; the field is appended last on each of the twelve forms, four in each of the three files, the erased `n-` forms carrying it from `erase` to `reify` |
| every site building or matching the twelve forms | the ledger row's list (`ssa`, `ir`, `erased-nf`, `reify`, `erase`, the x64 arms) | the kernel refuses a non-exhaustive case and an arity mismatch, so each site fails to compile until edited. Typed: `check.chiral:262-274`; `eval.chiral:189`, `:196`, `:212`, `:221`; `erase.chiral:322-326`, `:448-452`; `upper/lower.chiral:237-240`, `:251-253`; `upper/optimize.chiral:107-111`, `:157-161`, `:180`, `:215-219`. Erased: `erase.chiral:274`; `reify.chiral:34-35`, `:37-38`; `ir.chiral:71-72`, `:74-75`; `mach/emit-core.chiral:57-63`, `:124-136`, `:177-183`; 70 lines of `bytes.chiral`, 48 of `sys.chiral`, `sys-linkage.chiral:47`, `:61`. Fixtures: `prog/zero-subject.chiral:17`, `:26`, `:51`, `:58`, `:86`, `:88`, `:90`, `:92` (Phase 56); `prog/e259-region-buffer.prog:71-74` (Phase 61); `tools/test/samples/e273/nb-i64s-today.chiral:30`, `:53`, `:65` (Phase 71); `tools/test/samples/e314/e314_eval.prog:16` (Phase 116) | constrains: `optimize.chiral`, `emit-core.chiral`, the fixtures and `ir.chiral`'s `ti-callee` are outside the ledger row's list; each gains the field in step 1 |
| `erase.chiral:272-279` | question 3 (`:376`): a typed `i-prim "bget"` erases to an open `n-bget` that B3 counts as an open `i-bget`, and a typed `i-prim "blen"` is a tie source under F2 (`:424`) | a typed `i-prim` whose op is `"bget"` erases to an inline `n-bget` ahead of the `prim2lib-table` row `("bget" "nb-bget")` (`:181`), a width-1 read the access rule never sees; `"blen"` and `"str-len"` erase to `n-blen` (`:276-279`), a length read; every other row is a call | agrees: the `n-bget` written there is `bx-open` (step 1) and step 5's B3 counts an `i-prim "bget"` as an open `i-bget` (row B4); F2 ties a `"blen"` prim over a `tt-bytes` or carrier source (row P11b), and `"str-len"`, over a `tt-str` source A1 never admits, ties nothing |
| `mach/emit-core.chiral:177-183`; `x64/mach.chiral:710-724` | "the encoder reads it" (`:399-401`) | the `Mach` fields `bgt`, `bpt`, `sgt`, `spt` take no mark; until `N19` both marks emit today's access | constrains: `emit-core`'s arms bind the field and drop it; the `Mach` record and `x-bgt`/`x-bpt` stay unchanged; threading `Bx` into the `Mach` is `N19`'s, so `E319`'s appended `jmp` field meets no collision here |
| `ssa.chiral:22-23`; `typing/refine.chiral:8`, `:13-18` | `ssa.chiral` imports `typing/refine` (`:404-405`) | `refine.chiral` imports the prelude alone and is already in the compiler closure through `lib/surface/syntax.chiral:9`; none of its 45 names is defined in any of the 31 modules and programs that import the typed SSA, the checker, the evaluator, erasure, the lowering or the compile drivers (grep, 2026-11-18). `E411`'s step 2 adds 21 names (`Rng`, `rng`, `rlo`, `rhi`, `ar-min` to `ar-tight`), none defined under `lib/` or `prog/` at `0cd6e301`, and retires `bt-lit`, `bt-nn` (`:175-185`) and `bt-ceil-c` (`:203`), its census of their callers the kernel's walk and Phase 72 alone (`E411 SPEC` §2), with F4 unbuilt; its walk reads an operand's ceiling by `ar-cl` of `ar-of-c` and an answer by `ar-bt` (`bt-op` in the `kernel.chiral` of `records/probes/session-5ac3cc62-e411-spec.tar.xz`); `ar-cl` of `ar-of-c` answers as `bt-nn` but at an empty interval, which it reads as the word, and `ar-c` of `ar-bt (some h)` is `bt-ceil-c h` | agrees, and constrains: this element adds only `tck-` names; F4 reads each operand by `ar-cl` of its `ar-of-c` and installs `ar-c` of `ar-bt` of the answer, a `none` answer installing no fact, and F11 reads `E411`'s tests (the `:174` row below), so commit 2a builds on `E411`'s step 2. ⚑ *2026-11-22: read F4 over `bt-nn` and `bt-ceil-c` as built (LE-50)* |
| `check.chiral:68-77` `tal-ty=?` | `tal-ty=?` unchanged; `tal-sub?` beside it (`:405-412`) | `tal-ty=?` cases on its left side over all five constructors with no `_` arm, so `tt-rng` and `tt-len` refuse the module until it gains two arms; its `tt-word` left arm answers true for any right side | constrains: the two new arms answer false against everything; `tal-sub?` decides every pair holding a refined type before it delegates, so the `tt-word` arm never meets one (design `:407-408`); a refined type nested inside a `tt-data` argument would reach `targs=?` (`:90-95`) and that arm, so the signature check refuses it (row S4) |
| `check.chiral:149-156` `ck-args`; `:169-185` `ck-app`, `ck-src`, `ck-void`; `:310-314` `t-ret` | `ck-args` reads `tal-sub?` against the register's facts at a call, a return and a jump (`:410-412`) | `ck-args` takes the register file alone and is read by every prim, call, constructor, byte arm and return; `ck-app` compares the signature's results to the annotation by `tys=?` (`:175`), which under `tal-ty=?` refuses a `tt-rng` result at every annotation | constrains: `ck-args` takes the walk state and reads `tal-sub?` seat by seat: at a `tt-rng` or `tt-len` seat it reads the register's facts and ties, and at every other seat its file type, so a register with a fact passes every `tt-i64` seat and a constant F1 gave `[k, k]` still meets a `tt-word` seat as today. Reading the fact at every seat would send each constant through `tal-sub?`'s refusal of a refined type at `tt-word` (design `:407-408`) at every generic field and parameter, moving `ck-fn`'s verdicts over lowered code (Phase 61's `prog/e259-region-buffer.prog:135`, `prog/optimizer-census.prog:78`); row P11c and its mutant convict that; `ck-app` meets each signature result to its annotation by `tal-sub?` and records the signature's `Constraint` as the destination's fact (F7) |
| `check.chiral:191` `const-fits?`; `erase.chiral:298-303` | no arm named | `const-fits?` carries `_ false`; `erase-instr`'s `i-const` case is exhaustive over `TalTy` | constrains: `const-fits?` keeps refusing a constant at `tt-rng` or `tt-len`; `erase-instr` gains two arms erasing such a constant to `n-const`, unreachable from checked code |
| the other `TalTy` cases: `check.chiral:139-145`, `:197`, `:228`; `upper/lower.chiral:185`, `:219`, `:364`, `:407` (default arms at `:365`, `:414`); `upper/optimize.chiral:58`; `erase.chiral:220-231`, `:336` | not listed | each carries a `_` arm, and no lowered function holds a refined type (design question 10) | agrees |
| `check.chiral:268` `i-blen`; `:237-242` `ck-bytes-handle?`; `:225-234` the slot carriers; `:218-224` `ck-carrier-in?` | F2 (`:424`) widens `i-blen`'s source from `tt-bytes` to the five constructor-less carriers by `ck-carrier-in?`, a `tt-word` source passing as today and making no tie; a slot access is proved against a tied length's constant floor (question 8, `:381`) | `i-blen` checks its source by `ck-src` at `tt-bytes` alone, so `i-blen` of a `Buf`, `Hbuf`, `Bbuf`, `Arr` or `Harr` register is refused today; a slot handle must be a carrier by name (`:225-228`); every carrier keeps its length in bytes at offset 0 (`x64/mach.chiral:750` `x-bln`; `bytes.chiral:900-906` for `Buf`), which A3's `L` reads | agrees: step 2 widens the source check, and the design's slot accept row (`:530-531`) is X5; rows P11, P11b, R19, R19b and their mutants |
| `check.chiral:328-340` `ck-branches`, `:336` | F8 (`:430`) fires at each register a `tt-case` branch binds | a branch binds its fields into `dsts` by `bind-dsts` (`:293-296`), redefining those registers with no instruction | agrees: F8 runs at each branch bind; row R9 and its mutant |
| `check.chiral:315-327`; `ssa.chiral:41-42` | F5 reads the branch named `true` or `false` (`:427`) | a comparison is an `i-prim` typed by the program's `nprims` (`lib/lowering/compile-back.chiral:146-147`) at `(tt-data "Bool" nil)`; `ck-scrut-dn` resolves the data name | constrains: F5 fires only on a scrutinee resolved to `Bool` whose record `(op, a, b)` the walk holds; a branch whose constructor is `true` takes the comparison's facts, `false` the negation, a default block none |
| `check.chiral:281-291`, `:346-349`; `prog/optimizer-census.prog:78` | the walk carries facts, ties and comparison records | the walk answers `TckR`, a register file alone; the census reads `(tck-ok env)` | constrains: the walk threads a new internal state, `tck-`-prefixed (PRB-44, `check.chiral:20-35`); `ck-fn` and `ck-prog` keep `TckR`; a second entry `tck-fn-acc` answers the per-access summary step 5's B3 and step 6's census read, built in step 5, since its verdict field is A1 to A3's (step 3) and nothing before step 5 reads it. If `E319` lands first it has already made this state for the register file and `L` (`docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md` §2, the `check.chiral:47` row); step 2 extends that record |
| F4's operand order | not stated | `i-prim d op a b` may name `d` among its sources | constrains: each rule computes from the operands' current facts, then runs F8 on `d`, then installs; a kill first loses a precise fact, and row P10 convicts that order |
| A3's product, `(hi + 1) * w <= L` | `hi` at most 2^59 or refused (question 8) | `I64` arithmetic wraps; at `w = 8` a ceiling of 2^61 wraps the product to 8 | agrees: the cap is the guard, computed before the product; row X6 runs the wrapping case |
| `erase.chiral:136-140` `op-parse`; `x64/mach.chiral:366-372` | F11 (`:433`) reads `+`, `-` and `*`, each emitted wrapping | a typed `i-prim` names its op by string (`ssa.chiral:29`); `op-parse` maps exactly `"+"`, `"-"` and `"*"` to `op-add`, `op-sub` and `op-mul`, emitted as `x-add`, `x-sub` and `x-imul`, each modulo 2^64 | agrees: F11 keys on the same three strings and gives `d` a fact only where its test proves the machine result unwrapped; F4's operand order holds for it, so `i := i + 1` reads `i`'s facts before F8 drops them; rows P12 to P16, P20, P21, R21 to R26, R28 to R32 |
| the overflow test's limits: `typing/refine.chiral:174`; `typing/totality.chiral:63-64`; `x64/mach.chiral:166-172` | each end tested before it is computed, a product's "by division" (`:433`) | `bt-top` is 2^63 - 1 and enters `check.chiral`'s closure with `typing/refine`; the one name holding -2^63, `I64-MIN`, is `totality.chiral`'s, which no `tal/` module imports; chirality's `/` and `%` are Euclidean (`0 <= r < |b|`), so for a divisor `k > 0` the quotient is the floor | constrains: F11 reads the limit and the three tests from `E411`'s `typing/refine`, already in `check.chiral`'s closure (`E411 SPEC` §2, the `E346` row, and §5): `ar-min`, `(- (- 0 bt-top) 1)`, `I64-MIN`'s spelling; `ar-add-ok` and `ar-sub-ok`, exactly the sum and difference tests below; and `ar-mul-ok`, `|a| <= bt-top / |b|`, a zero factor passing before any quotient and `ar-min` as a factor refused. `ar-mul-ok` refuses a product equal to -2^63, which the floor-quotient test below admitted, so F11 loses its fact at such a product and at `ar-min` times 1; neither carries the floor `lo >= 0` that A2 and A3 read, and a lost fact refuses and never proves. Probed 2026-11-22 on shredtower through `tools/contain/remote.sh -c 0cd6e301` (promoted `5682ca7b0891c5de`, exit 0, peak 19 MB): `E411`'s six functions, copied from its SPEC archive, answer the operands of rows P12 to P16, P20, P21, R21, R24, R26, R28 to R32 and X10 as §4 reads them, each mutant §4 names on them answers as its row needs, and both losses hold (`records/probes/session-5ac3cc62-e346-rv.tar.xz`). ⚑ *2026-11-22: F11 spelled `tck-i64-min` and its own tests, as follows; `E411` holds them once in `refine.chiral` (LE-50).* What F11 spelled: a sum `x + y` tests `x > bt-top - y` for `y > 0` and `x < tck-i64-min - y` for `y < 0`; a difference `x - y` tests `x < tck-i64-min + y` for `y > 0` and `x > bt-top + y` for `y < 0`; a product by `k > 0` tests the ceiling's end by `x > bt-top / k`, exact under a floor quotient, and the floor's end by `x < q + 1` where `q` is `tck-i64-min / k` and `(% tck-i64-min k)` is non-zero, `x < q` where it is zero: the floor quotient alone admits `x = q` with `q * k` below -2^63 whenever `k` does not divide 2^63. Since `k >= 0` keeps the interval's order, those two tests cover both ends. A product by `k = 0` is `[0, 0]` and divides by nothing, since a zero divisor traps (`x64/mach.chiral:188`, `ud2`). Probed 2026-11-19 on `bin/chirality-bin` at `cf7c20b9`, each divisor a run-time value: `-2^63 / 3` is -3074457345618258603 with `%` 1, `-2^63 / 4` is -2305843009213693952 with `%` 0, `bt-top / 4` is 2305843009213693951, `(-2^63 / 3) * 3` wraps to `bt-top`, a constant divisor folds to the same floor, the literal `-3074457345618258603` reads as that quotient and `i64->str` prints -2^63 exactly (E273); `bt-top / 0` dies on SIGILL. Rows R30 at `k = 3` and P21 at `k = 0`, each with its mutant |
| `typing/refine.chiral:85-88`, `:102` `sym-subset` | the weakening (`:436-441`) | `entails` meets the target's symbolic facts by syntactic membership in the source's (`fact-eq` compares the tag and the key), so a held `(s-lt, n)` never meets a declared `(s-le, n)` | agrees: installing `(s-le, r)` beside each `(s-lt, r)` and `(s-ge, r)` beside each `(s-gt, r)` at F5, F6, F9 and F11 meets it with `refine.chiral` unchanged; rows P17, P17b, R2 and the step-4 entry row |
| `x64/mach.chiral:638`, `:710-716`, `:735-736`; `eval.chiral:189-194`, `:211-219` | F12 (`:434`): a loaded byte is `[0, 255]`, an `sw16` slot `[0, 65535]` | `x-bgt` loads by `x-movzx-byte`; `x-sgt` loads an `sw16` slot by `x-sload-half`, a `movzx` of one half-word (bytes 72 15 183), and an `sw64` slot by `x-sload-word`, a full `mov`; the evaluator's `i-bget` reads `(bget bytes ix)` and its `i-sget` `le-read` over `slot-bytes w`; `i-sget`'s `ty` field (`ssa.chiral:36`) is the destination's file type, which `ck-src` installs (`check.chiral:269-271`) | agrees: F12 installs its fact beside the file type, and holds of an open access, which loads the same way; `sw64` takes none; rows P18, P18b, P19, R27, R27b |
| `lib/lowering/compile-emit.chiral:438-457`, `:479-480` | E1 at emit, over functions not admitted through B5 (`:470-471`) | `emit-elf-m` is the one shipping emit; `emit-elf` forwards to it; the judges sit in sequence ending at `arity-offender` (`:454`, from `lib/lowering/tal/ret-arity.chiral:120`) | constrains: E1 is `bx-offender`, a new module `lib/lowering/tal/bx-judge.chiral` called after `arity-offender`; before `LE56` no block is admitted, so E1 refuses every proved mark in the image; step 5 hands it B5's admitted labels |
| `check.chiral` in the compiler closure | mutants run | PRB-70: `ck-fn` is off the shipping path (`compile-back.chiral:239-249`), so `tools/test/mutant.sh`'s rebuild of `prog/compiler.prog` scores a checker mutant INERT (`tools/test/tal-check.sh:98-104`) | constrains: every mutant of `check.chiral`, `refine.chiral` reads, the evaluator and `bx-judge.chiral` runs on a scratch `lib/` copy compiled under the gate program (`tal-check.sh`'s idiom); E1's row reaches `bx-offender` through `emit-elf-m` in the gate program, so its mutant also runs on the scratch tree |
| `tools/test/samples/e39/corpus.tsv` (Phase 58) | "every corpus ELF compares equal to step 0's" (`:571-573`) | a root's blob hash moves when its blob holds a moved module, and its ELF moves where it links lowering modules as data (`prog/prose-lint.prog` imports `lowering/compile-all`, `E319 SPEC` §2) | constrains: step 0 measures which rows' blobs hold a file each step touches; each step re-pins exactly those rows in its own commit, and no other row moves |

- **Constraints carried into §3:** the library's marks after `LE56`; the leaf
  `index-mark.chiral`; the walker and fixture census of step 1; `erase.chiral:274`'s
  `bx-open` and B3's count of `i-prim "bget"`; `emit-core`'s arms dropping the field;
  `tal-ty=?`'s two arms; `ck-args` and `ck-app` on `tal-sub?`; `erase-instr`'s two arms;
  `i-blen`'s widened source and the `"blen"` prim's tie; F8 at branch binds; F5 on `Bool`;
  `ck-args` reading a fact only at a refined seat; `tck-fn-acc` in step 5;
  the walk state shared with `E319`; compute before kill; F4 and F11 on `E411`'s rules
  in `typing/refine`, F11's `k = 0` passing `ar-mul-ok` before any quotient; the weakening; F12 beside the file type; E1 in
  `bx-judge.chiral`; scratch-tree mutants; Phase 58 re-pins per step.
- **Refusals:** none. Every target admits Shape A and L2.
- **Prior art for the build's forks.** [[records/findings]] FD-214 (committed at
  `06290682`) pins the precedents and the design leans on them; three bear on choices this
  file makes. *The kill at redefinition* is eBPF's: a written register's link id is
  cleared so its bounds do not flow into its former partners, `LXBPFVERC:14284 "incorrectly
  propagated into other registers by sync_linked_regs()"`. *The cap before arithmetic* is
  eBPF's `LXBPFVERH:16 "#define BPF_MAX_VAR_OFF"` at `1 << 29`, which
  `LXBPFVERH:14 "ensures that umax_value + (int)off + (int)size cannot overflow a u64."`;
  A3's 2^59 is the same device at the width a byte length needs. *The floor* is eBPF's
  refusal of a negative minimum, `LXBPFVERC:5268 "min value is negative, either use unsigned index or do a if (index >=0) check."` (FD-214 §4), which A2 and
  A3 demand as `lo >= 0`. *A declared state at every boundary* is DTAL's,
  `DTAL:108 "Every label in the code is associated with a dependent"` type (FD-214 §2),
  which F6, F7, F9 and F10 read. *The overflow test* is eBPF's:
  `LXBPFVERC:13509 "if (check_add_overflow(*dst_smin, src_reg->smin_value, dst_smin) ||"`,
  the range set full on failure (`:13511-13512`), and the subtraction's twin at
  `:13554-13558`. eBPF's product refuses any negative operand,
  `LXBPFVERC:13610 "if (smin_val < 0 || dst_reg->smin_value < 0) {"`; F11 admits a
  negative operand times a constant `k >= 0`, which keeps the interval's order, and
  refuses a negative constant. eBPF tests by the compiler's overflow builtin; chirality
  has none, so the test is comparisons against the limits and one Euclidean quotient, `E411`'s `ar-add-ok`, `ar-sub-ok` and `ar-mul-ok` (§2). *One arithmetic rule read by every pass that needs it* is Go's: the prove pass that removes bounds checks (FD-234) answers each arithmetic op by one `limit` method,
  `GOPROVE:1756 "return ft.newLimit(v, a.add(b, uint(v.Type.Size())*8))"`, with `.sub` and `.mul` at `:1760` and `:1770`, and builds negation from that same `add` (`:1766`) rather than restating it; FD-255 pins it beside eBPF for `E411`'s widening, which F11 now reads. Queries run this stage: `records/findings.md` for "bound
  check elim", "array bound", "range analysis", "value range" and "abstract
  interpretation", which found FD-214 and the Spectre row at `:3224`; the pins
  `LXBPFVERC` and `LXBPFVERH` for the kill and the cap, and `LXBPFVERC` for
  `scalar_min_max_add`, `_sub` and `_mul` (`:13501-13633`). The design's two unpinned
  sources, DML and `kernel/bpf/verifier.c`, are now pinned under FD-214 (`DMLPLDI98`,
  `LXBPFVERC`). Owed research is §5's.

## 3. Change plan (ordered, commit-sized)

Every step that touches `lib/` or `prog/` owes the build rule
(`docs/definitions/working-discipline.md`): build-new, test, promote, generations from one
blob until two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. No
step moves emission (both marks emit today's access until `N19`), so each converges at
`C1 == C2`; a step that does not is stopped and reported. One lib-touching build in flight
at a time; a step built on an older base is re-run on HEAD before it lands. Every compile
runs under `tools/contain/contain.sh`. The trusted growth the design counts, about 665
lines (`:583-595`), less about 25 of F11's limit and tests that `E411` holds in `refine.chiral`, lands as step 2's 440, step 3's 130, step 4's 30 and step 5's B3 arm
of 40, `check.chiral` growing from 370 lines to about 930. ⚑ *2026-11-22: read 665, step 2's 465 and about 955, F11's tests in `check.chiral` (LE-50).*

### Step 0: preconditions (no commit)

- **Dependencies, each with its lane:**
  - **`E330`** (lowering-and-emit, SPEC `audited`, unbuilt): lands first (design question
    12, `:385`). Every path and stem in §2 and §3 is re-read under `lib/lowering/lower/` and `Lower` once it has.
  - **`E411`** (checker-core, SPEC `audited`, unbuilt): **commits 2a and 2b wait on its step 2.** F4 reads `ar-cl`, `ar-of-c`, `ar-bt` and `ar-c`, F11 `ar-of-c`, `ar-add`, `ar-sub`, `ar-mul`, `rng`, `ar-c`, `ar-word` and `ar-min`, all from `typing/refine`, where `E411`'s step 2 puts them and retires the `bt-nn` and `bt-ceil-c` F4 read (§2).
    Step 1 reads no `refine.chiral` name and lands in either order with it; `E411` waits on nothing here (`E411 SPEC` §3, Order).
  - **`LE56`**, minted as `E410` (lowering-and-emit, SPEC `audited` 2026-11-22, unbuilt): **step 5 waits on `E410`'s step 5, and step 6 on step 5** (`E410 SPEC` §3, the order paragraph). `E410`'s steps 2b and 4 wait on this element's steps 1 and 2, since B4 and B11 read the walk's facts, and its J result arm (its step 3) and step 4a, which declares `nb-unpack32`'s closed `tt-rng [0, 4294967295]` result, wait on Q15 as narrowed in step 5's text (LE-50) and on `LE56`'s J revisit, never on step 5's build, which follows `E410`'s step 5; J's result arm reads `tal-sub?` (commit 2a) and lands with whichever of `E410`'s steps 3 and 2b comes second (`E410 SPEC` §3, step 3); step 3 here is read by none of its steps. ⚑ *2026-11-22: read "`LE56` (designed, its DESIGN audit blocked on `records/author-calls.md:788`, unminted): steps 5 and 6 wait on its element" (LE-50).*
    Step 5's B3 arm narrows a rule `LE56` builds, its Q15 refusal sits in `LE56`'s connector J,
    and E1's admitted set is B5's; step 6 marks a library `LE56` makes typed. **Steps 1 to
    4 land on today's tree without it,** design question 12 (`:385`): step 1 adds
    `(bx-open)` to the 120 erased hand accesses and proves nothing; steps 2 to 4 check
    hand-built `TFn` fixtures in the gate program, which `ck-fn` reads today; E1 refuses
    every proved mark in an image no block has entered. Question 12's reason, five hand
    functions passing an integer as a cell (`LE56.md:100-109`), binds a proof over the hand
    library and an admission, which steps 5 and 6 hold.
  - **`enforcement/N19`** (enforcement, the other lane, open, unminted): either order
    (`:385`). It threads `Bx` into the `Mach`'s four byte fields and makes `bx-open` trap
    through `nb-bounds-fail`; its build commit adds `i-bget` and `i-bput` to step 5's
    trapped-form list, flipping row B1's verdict in the same commit. Owed note (4) of the
    design (`:614-619`) widens it to the slot forms.
  - **`E319`** (lowering-and-emit, SPEC `audited`, unbuilt): either order. If it has
    landed when step 2 runs, step 2 extends its walk state and step 4 folds into step 2;
    otherwise step 4 runs after it lands.
  - **`lowering-and-emit/LE68`** (lowering-and-emit, open, blocked on `LE64` minted and
    `enforcement/N8` built): follows this element; until it the lowering writes every
    access `bx-open` (step 1).
- **Order against the other specced elements.** `E334` (SPEC `audited`) adds a third field
  to `TalSig`; whichever of it and step 2 lands second edits the other's `talsig`
  patterns. `E301` (SPEC `audited`) adds `tt-sec` to `TalTy`; `tal-sub?` sends a pair
  under `tt-sec` to `tal-ty=?`, so a refined type under a secret label meets nothing and a
  secret index stays open (design §5b's limit). `enforcement/N17` (open) adds a result
  type to `i-bget`; whichever of it and step 1 lands second edits the same patterns.
- **Order inside the element.** After `E330`: step 1; step 2's commits 2a and 2b, after
  `E411`'s step 2 as well; step 3; all on today's tree; step 4 after `E319`, or folded into
  step 2 where `E319` landed first; step 5 after `E410`'s step 5, and step 6 after step 5. F11, the weakening and F12 are commit 2b's,
  so step 3's loop and loaded-byte rows land with the access rule and wait on nothing
  outside this element.
- **Phase 58.** Measure which `corpus.tsv` rows' blobs hold a file of each step.
- **Every cited line re-taken** at each step's base, by name.

### Step 1: the mark on the forms, every access open

- **Target:** new leaf `lib/lowering/mach/index-mark.chiral`, `(data Bx () (bx-open)
  (bx-proved))`, imported by `ssa.chiral`, `ir.chiral` and `lib/typing/erased-nf.chiral`;
  the twelve forms, four each in `ssa.chiral`, `erased-nf.chiral` and `ir.chiral`, gain a
  last field `(bx Bx)`; every site of §2's census row carries the field through. Producers
  write `(bx-open)`: `upper/lower.chiral:237-240`, `:251-253`;
  `erase.chiral:274`; the 120 hand accesses; the fixtures. Carriers pass it unchanged:
  `erase.chiral:322-326`, `reify.chiral:34-38`, `optimize.chiral:215-219`. Readers bind
  and drop it: `check.chiral:262-274` (the rule lands in step 3), `eval.chiral`'s four
  arms, `optimize.chiral:107-111`, `:157-161`, `:180`, `erase.chiral:448-452`,
  `ir.chiral:71-75`, `emit-core.chiral:57-63`, `:124-136`, `:177-183`.
- **Size:** about 190 edited lines, 120 of them the library's, mechanical. No byte of any
  program moves; Phase 58 re-pins the measured rows; Phases 56, 61, 71 and 116 green on
  their edited fixtures.

### Step 2: the types, the relation and the fact walk

Two commits, 2a then 2b, each under the build rule.

- **Target, commit 2a:** `ssa.chiral`: `(import "typing/refine")`; `TalTy` gains `(tt-rng (c
  Constraint))` and `(tt-len (cell I64))`. `check.chiral`, every new name `tck-`-prefixed:
  - `tal-ty=?` gains two arms answering false; `tal-sub?` per design `:405-412`: `tt-rng
    c1` meets `tt-rng c2` iff `(entails c1 c2)`; `tt-rng` and `tt-len` each meet `tt-i64`;
    `tt-i64` meets neither; `tt-word` meets neither in either direction; `(tt-lin a)`
    meets `(tt-lin b)` iff `a` meets `b` where `E319` has landed; every other pair
    `tal-ty=?`'s.
  - The signature check `tck-sig-wf`, at `ck-fn` for the function's own signature and at
    `ck-app` for a callee's: `tt-len k` only at a parameter, `k` a position in range other
    than its own whose type is `tt-bytes` or a carrier; no `tt-len` result; a `tt-rng`
    result holds no symbolic fact (F7, `:429`); no refined type inside a `tt-data`
    argument (§2).
  - The walk state: register file, facts `(List (Pair I64 Constraint))`, ties `r ~ len(p)`
    and comparison records, threaded by `ck-instrs`, `ck-block`, `ck-term` and
    `ck-branches`. F1 (`:423`) at a `tt-i64` constant; F2 (`:424`) at `i-blen` and at a
    typed `i-prim "blen"`, `i-blen`'s source widened to `tt-bytes` or a carrier by
    `ck-carrier-in?`, a `tt-word` source making no tie; F3 (`:425`); F4 (`:426`) calling
    `bt-band`, `bt-bor` (for `bor` and `bxor`) and `bt-shr` as built, each operand read by `ar-cl` of its `ar-of-c` and the answer installed as `ar-c` of `ar-bt`, `E411`'s reading in its own walk, a `none` answer installing no fact (§2; ⚑ *2026-11-22: read `bt-nn` and `bt-ceil-c`, which `E411` retires, LE-50*),
    the shift amount only from a `[s, s]` fact; F5 (`:427`) on `Bool` scrutinees;
    F6 (`:428`) in `seed-params`; F7 (`:429`) in `ck-app` with positions substituted by
    the caller's registers and each `tt-len k` argument checked against the tie table; F8
    (`:430`) at every definition and every branch bind, killing facts, symbolic facts
    naming the register, ties naming it and comparison records naming it, after the
    defining rule has read its operands; F10 (`:432`) at `t-ret`.
  - `ck-args` and `ck-app` on the state and `tal-sub?` (§2), a register's facts and ties
    read at a `tt-rng` or `tt-len` seat and its file type at every other. `erase.chiral`'s
    `i-const` gains the two arms.
- **Target, commit 2b:** `check.chiral`'s arithmetic and loaded ranges, each name
  `tck-`-prefixed:
  - F11 (`:433`) at a typed `i-prim d op a b`, `op` one of `"+"`, `"-"`, `"*"`, over `E411`'s rules in `typing/refine` (§2). Each
    operand read as an `Rng` by `ar-of-c` of its `Constraint` after the ceiling is tightened to `bt-top - 1` under `(s-lt, r)` and the floor to `ar-min + 1` under `(s-gt, r)`, holes unread: a missing floor reads as `ar-min`, a
    missing ceiling as `bt-top`, an empty interval as `ar-word`. `+` takes `ar-add` of the two, `-` takes `ar-sub`, and `*` takes `ar-mul` of the other operand and `(rng k k)` only where one operand's fact is
    `[k, k]` with `k >= 0`, so `k = 0` passes `ar-mul-ok` before any quotient and answers `[0, 0]`. `E411` tests each end against the word before it computes it and answers `ar-word` exactly when a test fails:
    an `ar-word` answer leaves `d` with no fact at all, no interval and no symbolic fact, and any other answer is `d`'s interval by `ar-c`. An answer that is the word with no test failed, an operand already the whole word shifted by 0, loses only a fact it could have kept.
    F11's own are the reading, the reach (`*` only by a constant `k >= 0`), the word answer's reading and the shift; the overflow tests and the interval arithmetic are `E411`'s, one rule read by the kernel's walk and by F11.
    ⚑ *2026-11-22: read F11's own interval arithmetic and tests against `tck-i64-min` and `bt-top`, the product's floor end by `x < q + 1` under a non-zero remainder; `E411`'s SPEC holds them as `ar-add`, `ar-sub` and `ar-mul` (§2, §5), and a product equal to -2^63 now loses its fact (LE-50).*
    The symbolic shift, on an answer other than `ar-word`, per the design's table for `+` by `[k, k]` (`s = k`) and `-`
    by `[k, k]`, `k > ar-min` (`s = -k`); `*` moves none; every fact naming `d`
    dropped. Computed from the operands before F8's kill on `d`, installed after (§2).
  - The weakening (`:436-441`): every install by F5, F6 and F11 puts `(s-le, r)` beside
    each `(s-lt, r)` and `(s-ge, r)` beside each `(s-gt, r)`; F9's install is step 4's.
  - F12 (`:434`) at `i-bget`, at a typed `i-prim "bget"` and at `i-sget` with `sw16`:
    `d` takes `[0, 255]`, or `[0, 65535]` at `sw16`, beside the file type `ck-src`
    installs; `i-sget` at `sw64` takes none.
  - No rule walks a body twice. A loop's back-edge is the self-call F7 meets once against
    the declared entry (X8, X9), or the jump F9 meets once (step 4); F11 reads its
    operands at one instruction and writes `d` alone. The walk stays the one forward pass
    `records/author-calls.md:775` keeps, with no fixpoint and no widening (design
    questions 1 and 6, `:374`, `:379`).
- **Gate:** commit 2a registers Phase 143, with `tools/test/index-proof.sh` behind
  `prog/gate-index-proof.chiral` and §4's step-2 rows P1 to P11c, R1 to R20, R19b,
  R20b and R20c, with their mutants; commit 2b adds rows P12 to P21 and R21 to R32 with theirs.
- **Size:** commit 2a about 345 lines into the trusted checker (types, relation and
  signature 110, the walk 230 of the design's 260, F9's 30 landing in step 4, F2's
  widened source and the `"blen"` tie 5); commit 2b about 95 (F11 and the weakening 85, F12 10; read 120 and 110 before `E411` held F11's tests, LE-50).
   Fixtures and judge about 300 for 2a and 140 for 2b. `check.chiral` sits
  outside the compiler closure (PRB-70), so the compiler's emission does not move and
  each commit converges at `C1 == C2`, 2a on the `ssa.chiral` and `erase.chiral` edits.

### Step 3: the access rule and judge E1

- **Target:** `check.chiral`'s four byte arms: a `bx-proved` access passes A1 (`:457`), A2
  (`:458`) or A3 (`:459`, the cap before the product), each refusal naming the function,
  the instruction, the half that failed and the facts held. New module
  `lib/lowering/tal/bx-judge.chiral`, `bx-offender (List TIFn) (List Str) (Maybe Str)`
  over the image's four erased forms, the second argument the admitted labels (nil here);
  `emit-elf-m` calls it after `arity-offender` (`compile-emit.chiral:454`), refusing with
  `"E346 index proof REFUSED emit: "` and the function.
- **Gate:** §4's step-3 rows: access rows, agreement rows, E1. The loop, constant-product
  and loaded-byte rows (X8 to X11, Y7) rest on commit 2b's F11, weakening and F12.
- **Size:** about 130 lines (access rule 90, E1 40); fixtures about 210. E1 joins the
  compiler and refuses nothing any shipping compile produces, so emission does not move.

### Step 4: F9 at a continuation's entry (after `E319`)

- **Target:** `check.chiral`'s `t-jump` arm, as `E319` builds it: each source meets its
  `Cont` parameter's type by `tal-sub?` with every parameter register a fact names
  substituted by its source, each read meets its declared type unsubstituted, and the
  body starts from those facts alone (`:431`), each installed with the weakening
  (`:436-441`). Folded into step 2 where `E319` landed first.
- **Size:** about 30 lines, F9's share of the design's walk; rows and mutants in §4.

### Step 5: B3's proved arm, Q15 at J, E1's admitted set (after `LE56`)

- **Target:** `LE56`'s admission module, wherever its SPEC places B3:
  - `tck-fn-acc` in `check.chiral`, the per-access summary (form, mark, verdict under A1
    to A3, write target, slot floor), read by B3 here and by step 6's census; moved from
    commit 2a, where no row would run it and no access rule would yet give its verdict.
  - B3 narrowed (design `:461-468`): a block in a `(cat A)` module may hold a byte access
    where `tck-fn-acc` reports each `bx-proved` access accepted, or an open access whose
    form is in `tck-trapped`, a list empty here that `N19`'s commit fills; every
    `i-bput` and `i-sput` target is a register defined by `i-bnew` in the block and not
    redefined since (killed by F8), or a `Buf`, `Hbuf` or `Bbuf` register its face admits;
    every `i-sput` index entails `lo >= 0`; an `i-prim "bget"` counts as an open `i-bget`
    (§2). `i-sys`, `i-bptr`, `i-rget`, `i-rput` keep the refusal.
  - Q15 (`:388`) in J, built by `E410`'s step 3 and run here: step 5 writes no second refusal, since `E410`'s J refuses each case below first and a copy here would leave B5's and B9's mutants with nothing to redden (§7). A block J binds to an upper name declares no `tt-rng` or `tt-len` at a parameter, and no `tt-len` or symbolic `tt-rng` (a `Constraint` holding a symbolic fact) at a result, refused naming the upper name, the block and the position. A closed `tt-rng` result stands: F10 proved it at the block's `t-ret` and B5 admits only a checked block, so the fact holds for every caller, a lowered caller meeting it at its upper `I64` by `tal-sub?` and forgetting it, a block caller installing it by F7 unsubstituted; Q15's reason is a parameter's, where a lowered caller holds a `tt-i64` that meets no refined seat (`docs/arcs/parts/lowering-and-emit-LE77.md` §2, "Why `E346` refuses a `tt-len` result"). J meets a result position by `tal-sub?` and a parameter position by `tal-ty=?` (`LE56`'s J, as its revisit against `E410`'s audit amends it). The result half is the signature check's (`tck-sig-wf`, step 2a) until `E363`'s F10e admits a symbolic result (`LE68.md:448`), and Q15 keeps refusing that at J. `E410`'s `nb-unpack32`, at `tt-rng [0, 4294967295]`, is the first closed result (`E410 SPEC` §2, R3).
    ⚑ *2026-11-22: read "no `tt-rng` or `tt-len` at a parameter or result"; `E410`'s SPEC audit (R3, FIXes 1 and 2) needs a closed result on a J-bound block (LE-50).*
  - E1's second argument: the labels B5 admitted.
- **Size:** about 70 lines, with `tck-fn-acc`'s lines moved out of commit 2a's walk count, Q15's few lines `E410`'s;
  rows in `(cat A)` modules through `LE56`'s surface.

### Step 6: the library's marks and the census (after `LE56`)

- **Target:** each access in `LE56`'s typed library blocks that `tck-fn-acc` reports
  provable is written `(bx-proved)`; `prog/index-census.chiral` prints per block the
  proved and open counts by form; the gate pins them in
  `tools/test/samples/e346/census.tsv`. The library stays `(cat B)`
  (`LE56.md:439-441`), so the marks shed `N19`'s trap there once it builds.
- **Size:** about 40 edited library lines and a 90-line census. Re-count at the step's base
  the 28 constant accesses the design counts (`:473-478`), since `LE56`'s rewrite may
  renumber twelve functions under `:788`'s answer.

## 4. Conformance gate

- **Baseline:** Phase 143 absent; the suite green on its pins; `tools/test/tal-check.sh`
  and `tools/test/opt-census.sh`, run directly, as they read at step 0.
- **Expected:** Phase 143, "a byte access's index proved in range at chirality lower
  (E346)", green with every row of the steps landed and every mutant convicted on its named
  row; Phases 56, 61, 71, 72 and 116 green, and Phase 65 where `run-tests.sh` registers it
  (its `prog/e263-n-ary-return.prog` reads `ck-fn` on hand-typed functions, as Phase 61's
  subject and the census read it on lowered ones, so step 2's walk moves none of their
  verdicts); Phase 58 moved only on re-pinned rows; the two direct scripts unchanged.
- **Named phase:** Phase 143, free at `1058da75`: `run-tests.sh` registers through 122, and
  the highest number any tracked SPEC, design or queue claims is 141 (`E344`), with 123 to
  141 all claimed somewhere; `E218`'s scaffold claims none. Re-grepped by the SPEC audit at
  `f9719f04` over `docs/`, `records/`, `tools/`, `prog/`, `lib/` and `.planning/`:
  `run_phase` lines reach 135 (`E338`), SPECs claim 142 (`E218`), 144 (`E347`), 145
  (`E345`) and 146 (`E348`), and `Phase 143` occurs only here and in `E347`'s census
  naming it this element's. `tools/test/index-proof.sh`
  behind `prog/gate-index-proof.chiral`, every judgment native
  (`records/author-calls.md:545-546`), every row a run mutant (`:549`).
- **Fixtures.** Hand-built `TFn` and `CEnv` values; `ck-fn` prints a verdict per
  function, compared in the judge. Mutants run on a scratch `lib/` (§2), each refused when
  the substitution left the file byte-identical (`cmp -s`).
- **Step 2 rows** (facts observed at boundaries; P12 to P21 and R21 to R32 land with commit
  2b, the rest with 2a):
  - Accept. P1 a constant returned at `tt-rng [0, 255]` (F1, F10); P2 `(band x 255)` of an
    unrefined parameter at `[0, 255]` (F4); P3 `(shr x 4)`, `x` at `[0, 4095]`, at
    `[0, 255]` (F4); P4 `x` returned inside `0 <=i x` then `x <i 256` (F5); P5 `x`
    returned in the false branch of `x <i 0` at `lo 0` (F5 negation); P6 a parameter at
    `[0, 9]` returned at `[0, 9]` (F6); P7 a callee's `tt-rng [0, 255]` result returned by
    the caller at `[0, 255]` (F7 result); P8 a cell and its `i-blen` register passed to
    `(p tt-bytes, n tt-len 0)`, and P8b the same with the `i-bnew` length (F2, F3, F7);
    P9 an index narrowed `i <i n` passed to a parameter at `lo 0, (s-lt, 1)` with `n` at
    position 1 (F7 substitution); P10 `(shr r5 3)` written into `r5`, `r5` at
    `[0, 1023]`, returned at `[0, 127]` (compute before kill); P11 `i-blen` of a `Buf`
    passed to `(b Buf, n tt-len 0)` (widened source); P11b a typed `i-prim "blen"` of a
    `tt-bytes` cell, passed with the cell to `(p tt-bytes, n tt-len 0)` (F2, the prim);
    P11c a constant passed to a callee's `tt-word` parameter and as a `tt-word` constructor
    field (`ck-args` reads F1's fact at a refined seat alone).
  - Accept, commit 2b. P12 `i + 1`, `i` at `[0, 9]`, returned at `[1, 10]` (F11 `+`); P13
    `i - 1`, `i` at `[1, 10]`, returned at `[0, 9]` (F11 `-`); P14 `(band x 15) * 16`
    returned at `[0, 240]` (F11 `*`); P15 `i + 1`, `i` at floor 0 and `(s-lt, n)` with no
    ceiling, passed to a parameter at floor 1 and `(s-le, 1)` with `n` at position 1
    (F11's ceiling under `(s-lt, r)`, its shift at `s = 1`); P16 `i - 1`, `i` at `(s-le, n)`
    and floor 1 from `0 <i i`, passed at floor 0 and `(s-lt, 1)` (F11's shift at
    `s = -1`), and P16b the same `j` passed at `(s-le, 1)` (the weakening at F11); P17
    an index proved `(s-lt, n)` by F5 passed at `(s-le, 1)` (the weakening at F5), and
    P17b a parameter declared `(s-lt, 1)` passed on to a callee at `(s-le, 1)` (the
    weakening at F6); P18 an `i-bget` result returned at `[0, 255]`, P18b a typed
    `i-prim "bget"` result the same, and P19 an `i-sget` at `sw16` returned at
    `[0, 65535]` (F12); P20 `i - 1`, `i` at ceiling 0 with no floor and `(s-gt, r)`,
    returned at ceiling -1 (F11's floor under `(s-gt, r)`); P21 `x * 0`, `x` an unrefined
    parameter, returned at `[0, 0]` (F11's `*` at `k = 0`, no quotient).
  - Refuse. R1 a declared `[0, 255]` result returning an unrefined parameter (F10); R2 a
    bound from `i <=i n` passed at `(s-lt, 1)` (F5); R3 `x` from the false branch of
    `x <i 256` returned at `[0, 255]` (F5); R4 the fact read in a default block (F5); R5 a
    constant redefined by `+` of an unrefined parameter, which F11's test leaves with no
    fact, and returned at `[0, 9]` (F8 fact); R6 the length register redefined before the
    call (F8 tie, length side); R7 the cell register redefined by a
    smaller `i-bnew` before the call (F8 tie, cell side); R8 the comparison's operand
    redefined between the `i-prim` and its `tt-case` (F8 record); R9 a constant register
    rebound as a branch field, then returned at `[0, 9]` (F8 at a bind); R10 `n` re-tied to
    a larger cell after `i <i n`, the larger cell passed with `i` (F8 symbolic); R11 a
    `tt-len 0` argument tied to another cell (F7); R12 an unrefined register at a
    `tt-rng` parameter (`tal-sub?`); R13 `[0, 300]` at `[0, 255]` (`entails`); R14 a
    `tt-word` register at a `tt-rng` parameter (`tal-sub?`); R15 a `tt-len` result; R16 a
    `tt-rng` result with a symbolic fact; R17 `tt-len 5` in a three-parameter signature,
    and `tt-len 1` naming a `tt-i64` parameter; R18 `(tt-data "List" (tt-rng ...))` at a
    parameter (S4); R19 `i-blen` of a `tt-i64` register; R19b `i-blen` of a `tt-word`
    register `w`, `w` and the length passed to `(p tt-bytes, n tt-len 0)` (F2 ties no
    `tt-word` source); R20 `(shr x b)` with `b` at `[1, 63]`, returned at `[0, 511]` (F4
    shift amount); R20b `(bxor x 15)`, `x` at `[0, 255]`, returned at `[0, 15]` (F4's
    `bxor` on `bt-bor`'s ceiling, 255, since `16 bxor 15` is 31); R20c `(bor x 1)`, `x` at `[-5, 3]`, returned at `[0, 7]` (F4 reads an operand with a negative floor as no ceiling, by `ar-cl`, since `-5 bor 1` is -5).
  - Refuse, commit 2b. R21 `a - b`, both at `[0, 10]`, returned at `[0, 10]` (F11 `-`'s
    ends crossed); R22 `x * y`, both at `[0, 10]` and neither constant, returned at
    `[0, 100]` (F11 `*` by a constant only); R23 `x * k`, `k` the constant -2, `x` at
    `[0, 9]`, returned at `[-18, 0]` (F11 `k >= 0`); R24 `i + 1`, `i` at floor 0 with no
    ceiling and no `(s-lt, r)`, returned at floor 1 (F11's `+` test); R25 `i + 2`, `i` at
    `[0, 100]` and `(s-lt, n)`, passed at `(s-le, 1)` with `n` at position 1 (F11's shift);
    R26 `n := i + 0`, `i` at floor 0 and `(s-lt, n)`, then `n` passed as both arguments of
    a callee declaring `(x lo 0 (s-lt, 1), y tt-i64)` (F11's self-name drop); R27 an
    `i-sget` at `sw64` returned at `[0, 65535]` (F12 at `sw64`), and R27b one at `sw16`
    returned at `[0, 255]` (F12's `sw16` range); R28 `i - 1`, `i` at ceiling 0 with no
    floor, returned at ceiling -1 (F11's `-` test); R29 `x * 4`, `x` at
    `[0, 2^62]`, returned at `[0, 2^62]` (F11's product ceiling test); R30 `x * 3`, `x` at
    `[-3074457345618258603, 0]`, the floor quotient of -2^63 by 3, returned at floor 0
    (F11's product floor end: the corner wraps to `bt-top`, `ar-mul-ok` refuses it, and an untested corner product sorts the wrap into `[0, bt-top]`); R31 `j := i - 1`, `i` declared
    `(s-gt, 1)` with `m` at position 1, `j` and `m` passed to a callee declaring
    `(x (s-gt, 1), y tt-i64)` (F11's shift at `s = -1` makes `(s-gt, r)` `(s-ge, r)`); R32 `j := i + 1`, `i` declared `(s-gt, 1)` with no ceiling and `m` at position 1, `j` and `m` passed to the same callee (F11's `ar-word` answer moves no symbolic fact: the sum may wrap to -2^63).
  - Mutants, each convicted on its bracket: F1 dropped [P1]; F2's tie dropped [P8]; F3's
    tie dropped [P8b]; F4's `band` rule dropped [P2]; F4's `shr` rule dropped [P3]; F4
    reading `bxor` by `bt-band` [R20b]; F4's shift amount read from `b`'s ceiling [R20]; `ar-cl`'s floor test dropped, `E411`'s MT1 needle, on the scratch tree [R20c]; F5's `<i` and `<=i` facts swapped [R2, P9]; the false branch given the
    true facts [R3]; the default given the true facts [R4]; F6 unseeded [P6, P8]; F7's tie
    check dropped [R11]; F7's substitution dropped [P9]; F7's result facts dropped [P7];
    F8's fact kill dropped [R5]; its length-side tie kill dropped [R6]; its cell-side tie
    kill dropped [R7]; its record kill dropped [R8]; F8 skipped at branch binds [R9]; its
    symbolic kill dropped [R10]; kill before compute [P10]; F10 dropped, a `tt-rng` result
    read as `tt-i64` [R1; at step 5, B11]; F10 reading `tal-ty=?` [P1, P2]; `entails` skipped [R13];
    `tt-word` meeting `tt-rng` [R14]; `tt-i64` meeting `tt-rng` [R12]; each signature
    clause dropped [R15, R16, R17, R18; the `tt-len` result clause at step 5, B10]; `i-blen` admitting any source [R19]; `i-blen`'s
    carrier widening dropped [P11]; the `"blen"` prim making no tie [P11b]; F2 tying a
    `tt-word` source [R19b]; `ck-args` reading a register's fact at every seat [P11c].
  - Mutants, commit 2b: F11's `+` rule dropped [P12]; its `-` rule dropped [P13]; its `-`
    reading `ar-sub` with the ends uncrossed, `(rng (- a1 a2) (- b1 b2))` [R21]; its `*` rule dropped [P14]; its `*`
    calling `ar-mul` on two non-constant operands [R22]; its `*`
    admitting `k < 0` [R23]; `ar-add`'s test answered true, `E411`'s M1 needle [R24]; `ar-sub`'s test answered true [R28];
    `ar-mul`'s test answered true, `E411`'s M3 needle [R29, R30];
    `ar-mul-ok`'s zero test dropped [P21: the corner `ar-min` by 0 refused, or the checker dies at
    `ud2` on `bt-top / 0`]; F11 moving symbolic facts on an `ar-word` answer [R32]; its shift keeping `(s-gt, r)` at `s = -1` [R31]; its ceiling read as 2^63 - 1 under `(s-lt, r)` [P15]; its floor read as -2^63
    under `(s-gt, r)` [P20]; its shift admitting `s = 2` for `(s-lt, r)` [R25]; its `-`
    shift dropped [P16]; its self-name drop removed [R26]; the weakening not installed at
    F5 [P17], at F6 [P17b] and at F11 [P16b]; the weakening also installing `(s-lt, r)`
    beside `(s-le, r)` [R2]; F12 dropped [P18, P19]; F12 skipped at the typed `bget` prim
    [P18b]; F12 giving `sw16` `[0, 255]` [R27b]; F12 giving `sw64` a ceiling [R27].
- **Step 3 rows** (the access rule; each accept row returns 42):
  - Accept. X1 a constant index into a cell made at a constant length; X2 an index narrowed
    by `<i` against `i-blen` of its cell; X3 `(band i 255)` into a cell whose length is
    guarded `256 <i n` once; X4 a parameter at `tt-len 0` passed `i-blen` of its cell by
    the caller, and an index below it; X5 a width-8 slot read at a constant index of a
    `Buf` whose `i-blen` has a constant floor; X7 a `bx-proved` `i-bput` into a `Bbuf`
    parameter at `tt-len`; X8 a counted loop as a self-recursive function, entry
    `(p tt-bytes, n tt-len 0, i lo 0)`, the body guarding `i <i n`, a proved `i-bget p i`,
    and the call passing `p`, `n` and `i + 1` (F11, F7, A2); X9 a loop counting down,
    entry `(p tt-bytes, n tt-len 0, i (s-le, 1))`, the body guarding `0 <i i`, `j := i -
    1`, a proved `i-bget p j`, and the call passing `j` (F11's shift, the weakening); X10
    `(band x 15) * 16 + 15` into a cell made at length 256 (F4, F11); X11 a loaded byte
    indexing a cell made at length 256 (F12).
  - Refuse. Y1 a proved access with no fact (A2); Y2 the floor missing (A2); Y3 the bound
    from `<=i` (A2); Y4 an index below `len(q)` used on cell `p` (A2's tie); Y5 a `tt-word`
    handle (A1); X6a a width-2 slot read with `(hi + 1) * 2` one past the floor (A3); X6
    a width-8 slot read, index at `[0, 2^61]`, tied floor 16 (A3's cap, the product
    wrapping to 8); Y6 a hand-built `NFn` holding an `n-bget` at `bx-proved` handed to
    `emit-elf-m` (E1); Y7 X8's loop with `i`'s entry a bare `tt-i64` (A2, no invariant
    declared).
  - Agreement. Each accept row run by `tal-eval` and, after `erase-fn` and `reify`, as an
    ELF by `prog/zero-subject.chiral`'s pattern; both exit 42.
  - Mutants: A2's floor dropped [Y2]; A2 accepting a tie to any cell [Y4]; A1 admitting
    `tt-word` [Y5]; A3 reading `hi * w <= L` [X6a]; A3's cap dropped [X6]; E1 dropped
    [Y6]; the evaluator's `i-bget` reading index plus one [agreement on X1]. Step 2's
    mutants of F11's `+` rule and ceiling reading also redden X8, of its `-` shift and the
    weakening at F11 X9, of its `*` rule X10, and F12 dropped X11; each is recorded on both
    rows.
- **Step 4 rows** (after `E319`): accept a jump passing a proved register to a `tt-rng`
  parameter; accept a parameter fact naming another parameter, substituted; refuse an
  unrefined source at a `tt-rng` parameter; refuse a read whose fact was killed before the
  jump; accept and refuse `(tt-lin (tt-rng ...))` pairs by `entails`; accept X8's loop as
  an `E319` continuation, the jump passing `i + 1` to the entry's declared floor (F9 with
  F11); accept an entry declaring `(s-lt, n)` whose body passes the register to a callee
  at `(s-le, 1)` (the weakening at F9). Mutants: sources compared by `tal-ty=?`;
  substitution dropped; reads substituted; `tt-lin` pairs related without `entails`; F9's
  install with no weakening [the last row].
- **Step 5 rows** (after `LE56`; each block in a `(cat A)` module, run, exits 42): the
  step-3 accept rows as blocks. Refuse: B1 an open `i-bget`, and an open `i-sget`, while
  `tck-trapped` is empty; B2 a write into a `tt-bytes` parameter; B3 a width-2 slot write
  at index `-2` with a hole at `-1` and no floor; B4 an `i-prim "bget"`; B5 a block bound
  by a `prim2lib-table` row with a `tt-rng` parameter (Q15); B6 a proved access in a block
  B5 did not admit (E1); accept B7 the same block admitted; accept B8 a block bound by a `prim2lib-table` row declaring a closed `tt-rng [0, 255]` result, F10 proving it from `band` with 255, run, exit 42 (Q15's closed result); refuse B9, where `E363`'s F10e has landed, a block bound by a `prim2lib-table` row declaring a `tt-rng` result holding `(s-le, 0)` (Q15's result half); refuse B10 the same row's block declaring a `tt-len 0` result, pinned on `tck-sig-wf`'s diagnostic at admission (Q15's `tt-len` result); refuse B11 B8's block returning its unrefined parameter at the declared `tt-rng [0, 255]`, pinned on F10's refusal at admission, so a closed result is proved by the block and never taken from its declaration. Mutants: the write-target
  clause dropped [B2]; the slot floor narrowed to a test for `-1` [B3]; `tck-trapped`
  holding `i-bget` [B1]; `i-prim "bget"` uncounted [B4]; J meeting parameter positions by `tal-sub?`, `E410`'s MQ [B5]; J's result arm meeting by `tal-ty=?`, `E410`'s MJR [B8]; J's result arm admitting a symbolic `tt-rng` [B9]; E1's admitted
  set holding every label [B6].
- **Step 6 rows:** the census printed and compared with `census.tsv`, the constant accesses
  among the proved. Mutants: the census counting a proved access as open [census]; one
  library access the walk cannot prove written `bx-proved` on the scratch tree, refused by
  B5 at admission [census].
- **Images:** no emitted byte of any program moves at any step; every build converges at
  `C1 == C2`; Phase 58 moves only on re-pinned rows.
- **Done when:** Phase 143 is green with each landed step's rows, every mutant above
  convicted on its row, and the steps' pins unchanged elsewhere. Rows 102 and mutants 83 (§7: R20c, B10, B11 and MT1's needle). ⚑ *2026-11-22: read 96 rows and 80 mutants, R30 returned at ceiling 0, and F11's own `-` formula, `+`, `-` and product tests and `k = 0` quotient as mutants; F11 reads `E411`'s rules, so those mutants edit `refine.chiral` on the scratch tree, the two product tests are one, R30 meets the floor its mutant reddens, and R32, B8 and B9 join with three mutants (LE-50).*

## 5. Residue and links

- **What F11 leaves open.** A bound against a sum of two registers (`i + j <i n`), a fact
  carried backward through a sum, a scaled slot bound against a variable length and a
  transitive chain of symbolic facts stay open (design Shape A's forbids, `:298-301`); the
  first is a linear sum, `E41`'s at both levels (question 6, `:379`). A loop whose entry
  declares a bare `tt-i64` keeps its accesses open, since nothing infers an invariant
  (`:449-450`, `DMLPLDI98:11`), row Y7. A sum, difference or product that may wrap carries
  no fact, eBPF's choice (`LXBPFVERC:13511-13512`), read from `E411`'s `ar-word` answer; DTAL's other reading, a trap after
  the add (`DTAL:452`), would be a run-time check of `N19`'s kind and is not taken. A `shl` by a constant, which `E411`'s `ar-shl` answers, stays outside F11's reach (design question 6) and takes no fact.
  ⚑ *2026-11-19: read "no addition rule, so a counted loop stays open", with this file
  designing no rule and `i-bget`'s `[0, 255]` read by no fact; the design's revisit LE-19
  added F11, the weakening and F12, which commit 2b builds and rows X8 to X11
  exercise.*
- **A loaded word takes no range:** `i-sget` at `sw64` loads a full word (`x-sload-word`,
  `x64/mach.chiral:735`), so F12 gives it none and a word read used as an index stays
  open (row R27).
- **Deliberately unbuilt, with homes:** the trap, its evaluator half and `Bx` in the
  `Mach` (`enforcement/N19`, owed note (4) for the slot forms and the length word);
  `nb-bounds-fail` (`E176`); a linear sum (`E41`); the upper carrier and the length atom
  (`enforcement/N18`, `N22`); the guard form (`N76`, `LE49`); `ck-fn` on lowered output
  (`enforcement/N8`); upper refinements onto lowered accesses (`LE68`); the wildcard
  (`enforcement/N15`); speculation past a branch a fact rests on
  (`records/author-calls.md:656`, design question 14), where FD-214 §6 records eBPF still
  masking under Spectre v1.
- **Owed research:** PREVAIL, the join-based eBPF verifier, unread (FD-214, NOT FOUND).
- **Follow-on:** `LE56` (its element owes B3, B5, J and the typed library before steps 5
  and 6); `E319` (step 4); `LE68`.
- **Owed outside this file:** `docs/elements/ledger.md:599` names F1 to F12 since LE-19;
  `docs/elements/catalog.md:777` lists the facts' sources (constants, `i-blen`, `i-bnew`,
  `E275`'s rules, the comparison) without F11's arithmetic, F12's loaded ranges, the
  weakening or F2's widened source (LE-19), the session's edit; and its "a block bound to an upper name declares none" reads, since LE-50, none at a parameter and no `tt-len` or symbolic `tt-rng` at a result.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE56`, `LE59`, `LE64`, `LE68`; `E330`,
  `E319`, `E334`, `E301`, `E336`, `E259`, `E275`, `E279`, `E9`, `E41`, `E176`;
  [[arcs/enforcement-arc]] `N8`, `N15`, `N17`, `N18`, `N19`, `N22`, `N76`;
  [[records/findings]] FD-63, FD-137, FD-175, FD-202, FD-214.

**FLAGs.** None open. ⚑ *2026-11-19: read FLAG (1), design question 12 ordering the whole
element after `LE56`, and FLAG (2), F2 over an `i-blen` that refuses every carrier; the
design's revisit LE-19 amended question 12 (`:385`) to land steps 1 to 4 on today's tree
and F2 (`:424`) to the five carriers, so both close.*

Next step: implement (the LE-50 parts re-audited, §7); step 1 once `E330` has landed, 2a, 2b and 3 once `E411`'s step 2 has too; step 4 after `E319`; step 5 after `E410`'s step 5,
and step 6 after it. ⚑ *2026-11-19: read "`pipeline-audit` at SPEC level"; §6 ran it.*

⚑ *2026-11-18, the session: `E218`'s SPEC claimed Phase 142 at `3238c470`, before this SPEC landed, so this gate takes Phase 143, free across `docs/`, `records/`, `tools/`, `prog/` and `.planning/` at `605c9b47` (the first-free rule, `records/author-calls.md:73`).*

## 6. SPEC audit, 2026-11-19

Run by `pipeline-audit` at SPEC level against the bundle of
`tools/pack/pack.py E346 --audit spec`, at HEAD `f9719f04`. Verdict: **PASS**, no blocking
FLAG; the fifteen FIXes below made in place. Nothing was built; three probes ran on the
current binary.

**What held.**

- **F11's overflow tests against the compiler.** `/` lowers to `x-div-guarded`, Euclidean
  with `0 <= r < |b|` (`x64/mach.chiral:166-172`), and `%` to its twin; the optimizer folds
  both by the same operators (`upper/optimize.chiral:65-66`). Probed on `bin/chirality-bin`
  with run-time divisors: `-2^63 / 3` floors to -3074457345618258603 with remainder 1, so
  the uncorrected `x < MIN / k` admits R30's `x = q`, whose product wraps to `bt-top`, and
  §2's `x < q + 1` refuses it; `-2^63 / 4` is exact with remainder 0, where `x < q` is the
  test; `bt-top / k` floors, so the ceiling test is exact. The sum and difference tests
  subtract a value of the opposite sign from a limit and never wrap. `tck-i64-min` spelled
  as `(- (- 0 bt-top) 1)` avoids the literal 2^63 that `is-i64-lit` refuses (`E273` SPEC
  `:294`), and `i64->str` prints it exactly, so a refusal naming the facts held reads
  right at -2^63. Each mutant of F11's tests convicts: a wrapped end yields an empty or
  wrong interval, and `entails` answers true for an empty source (`refine.chiral:93-98`),
  so the dropped test accepts R24, R28, R29 and R30.
- **The one forward walk.** The back-edge is a self-call met once by F7 or a jump met once
  by F9; F11 reads operands at one instruction; `ck-term` walks each branch once
  (`check.chiral:315-340`). No step adds a second pass, and step 2b now says so against
  `records/author-calls.md:775`.
- **Intermediate trees.** Step 1 edits every site of the census, re-taken at `f9719f04` by
  grep (bytes 70, sys 48, sys-linkage 2, the compiler's walkers and four fixtures, nothing
  more), so the kernel's exhaustiveness check passes; no `TalTy` case outside
  `tal-ty=?` and `erase-instr`'s `i-const` lacks a `_` arm once `lower.chiral:364` and
  `:407` are counted; commit 2a's rows use no F11 rule (R5's `+` gets no fact before 2b as
  after it); step 3's loop rows rest on 2b, which precedes it; step 4 waits on `E319`. Each
  step's tree builds on today's hand code with no `LE56`, once `tck-fn-acc`, which needs
  step 3's verdict and is read only by steps 5 and 6, moves to step 5.
- **Trusted growth.** 345 + 120 + 130 + 30 + 40 = 665, the design's `:583-595`, and
  `check.chiral` 370 + 465 + 90 + 30 = 955 (E1's 40 in `bx-judge.chiral`, B3's 40 in
  `LE56`'s module). Every rule has a mutant: F1 to F12, the weakening, `tal-sub?`, the
  signature check, A1 to A3, E1, B3's clauses and Q15; F4's `shr` and `bxor` arms and
  F11's `k = 0` and strict-floor shift gain theirs here.
- **Phase 143** is free (§4). `index-proof`, `bx-judge`, `index-mark`, `index-census`
  and every `tck-` name the SPEC introduces have no site outside this element's design,
  record and SPEC.
- **`records/author-calls.md:776`'s scope.** Every instruction kind that names a cell is
  disposed: the four forms proved or open, the LE56 forms refused, the length-word forms
  and the three typed prims named, constructor cells and literals fixed-offset, the other
  prims calls into the `(cat B)` library (§1).
- **Citations.** Every design line cited resolves after LE-19's and LE-20's repoints
  (`:298-301`, `:362-370`, `:374`, `:376`, `:378`, `:379`, `:381`, `:385`, `:388`,
  `:392-478`, `:404-412`, `:423` to `:434`, `:436-441`, `:449-450`, `:457-459`,
  `:461-468`, `:470-471`, `:473-478`, `:530-531`, `:571-573`, `:583-595`, `:614-619`)
  but one, fixed below; every `lib/` line opened (`check.chiral`, `ssa.chiral`,
  `ir.chiral`, `erased-nf.chiral`, `erase.chiral`, `reify.chiral`, `eval.chiral`,
  `optimize.chiral`, `lower.chiral`, `emit-core.chiral`, `x64/mach.chiral`,
  `refine.chiral`, `totality.chiral`, `compile-emit.chiral`, `compile-back.chiral`,
  `ret-arity.chiral`) reads as claimed, and the pinned eBPF, DTAL and DML quotes match
  their pins.

**FIXes.**

1. Header: the other sessions' `lib/` edits it names landed with `E338`; the re-read at
   `f9719f04` is stated.
2. §1: every other cell-touching kind disposed, after design question 3, against `:776`.
3. §2: 162 hand functions at `f9719f04`, 156 being `LE56`'s count before `E338`.
4. §2 and step 1: the mark lands on twelve forms, the erased `n-` forms with the eight.
5. §2: "the encoder reads it" is the design's `:399-401`, read `:400-401`.
6. §2: `lower.chiral:364` and `:407` added to the `TalTy` cases, each with a `_` arm.
7. §2, step 2a: `ck-args` reads a fact only at a `tt-rng` or `tt-len` seat. Read at
   every seat, F1's fact on each constant met `tal-sub?`'s refusal at `tt-word`, moving
   `ck-fn`'s verdict at every generic field and parameter of lowered code, which Phase 61
   and the census read. Row P11c and its mutant.
8. §2, steps 2a and 5: `tck-fn-acc` moved to step 5, its first reader.
9. §2, step 2b: `*` by `k = 0` takes `[0, 0]` with no quotient, since `bt-top / 0` traps
   (probed: SIGILL); the probe recorded. Row P21 and its mutant.
10. §4: F4's `shr` arm and `bxor`-on-`bt-bor` reading had no mutant; row R20b and two
    mutants.
11. §4: F11's shift table had no row for the strict floor at `s = -1`; row R31 and its
    mutant.
12. Step 2b: the walk stays one pass, cited to `:775` and questions 1 and 6.
13. §4: Phase 65, a `ck-fn` reader, among the phases that stay green.
14. §4: Phase 143's freedom re-grepped at `f9719f04`.
15. §5: `ledger.md:599` already names F1 to F12; only `catalog.md:777` is owed.

Rows go from 92 to 96 and mutants from 75 to 80. The step-2 ranges in step 2's gate line
and §4 read P1 to P11c, R1 to R20, R19b and R20b for commit 2a, P12 to P21 and R21 to
R31 for 2b.

**Prior art.** The fork this audit added, a product by zero, eBPF never meets:
`scalar_min_max_mul` caps both operands at `U32_MAX` before it multiplies,
`LXBPFVERC:13618 "if (umax_val > U32_MAX || dst_reg->umax_value > U32_MAX) {"`, and so
divides nothing. F11 divides only to test an end, so `k = 0`, whose product is 0 at every
operand, skips the test. No other fork is new here; FD-214 holds the rest (§2).

**FLAGs.** None.

⚑ *2026-11-19, from `lowering-and-emit/LE71`'s design (R4): `E345`'s cast order has no arm for `tt-rng`, `tt-ix` or `tt-ghost`, so an `i-cast` whose target holds one at the top level would make a range, capacity or ghost fact unchecked. Whichever of `E345` and this element (or `E363`) lands second refuses that cast, as `LE71`'s C-el does for an element fact.*

## 7. SPEC re-audit, 2026-11-22 (bounded, after revisit LE-50)

Run by `pipeline-audit` at SPEC level on the bundle of `tools/pack/pack.py E346 --audit spec`,
at HEAD `9f5c4152`, over the parts LE-50 changed (`records/lowering-and-emit.md`, LE-50): Q15
and its rows, F4 and F11 against `E411`'s functions as its audited SPEC defines them, and the
order. Verdict: **PASS**, seven FIXes, no FLAG.

**What held.**

- **F4 and F11 against `E411`.** `E411`'s step 2 appends its archive's `refine.chiral:192-254`
  (`E411 SPEC` §3, step 2), and its audit changed none of those lines (§7 there). `ar-cl` of
  `ar-of-c` answers as `bt-nn` (`lib/typing/refine.chiral:177-185`) everywhere but an empty
  interval, which it reads as the word, and `ar-c` of `ar-bt (some h)` is `bt-ceil-c h`
  (`:203`), so F4 moves no verdict but there; the kernel's walk reads the same way (`bt-op`,
  the archive's `kernel.chiral:1927-1943`). `ar-of-c` reads a missing floor as `ar-min`, a
  missing ceiling as `bt-top`, an empty interval as `ar-word` and no hole, as F11's reading
  says; `ar-add`, `ar-sub` and `ar-mul` answer `ar-word` exactly when a test fails;
  `ar-mul-ok` passes a zero factor before any quotient, so P21 holds at `ar-min` times 0.
  The 21 names collide with nothing under `lib/` or `prog/`.
- **The probe.** A model of F4, F11 and step 5's boundary, written as this SPEC states them,
  over `E411`'s text verbatim and `refine.chiral`'s `entails` at HEAD for every seat, run on
  shredtower through `tools/contain/remote.sh -n e346ra -c HEAD` (`24dbd211`, promoted
  `5682ca7b0891c5de`, rc 0, peak 231 MB under 3072): 30 rows (P2, P3, R20, R20b, R20c, P12 to
  P16b, P20, P21, R21 to R26, R28 to R32, X10, B5, B8 to B11) read as §4 wants them, and each
  of 28 mutants, one needle replaced exactly once, moves every row of its bracket. Dropping
  `ar-mul-ok`'s zero test kills the program on `bt-top / 0` (exit 132, `ud2`), the red P21's
  bracket names. `E411`'s M1, M3 and MT1 needles ran on its own text. Archive, sources and
  log, no ELF: `records/probes/session-5ac3cc62-e346-reaudit.tar.xz`.
- **Q15.** A closed result is proved and never assumed: F10 meets it at the block's `t-ret`
  and admission refuses the block otherwise (row B11, mutant "F10 dropped"); a lowered caller
  forgets the fact at its `I64` and a block caller installs it by F7. A refined parameter is
  refused by J's `tal-ty=?`, a `tt-len` result by `tck-sig-wf` (B10), a symbolic result by
  `tck-sig-wf` until `E363`'s F10e and by J's result arm after it (B9).
- **Under the standing direction** (`docs/arcs/lowering-and-emit-arc.md`, last section). No
  changed row proves a value by a mask or a dropped fact: F4's `none` answer and F11's
  `ar-word` answer install nothing, so a lost fact refuses; `ar-mul-ok`'s refusal of a product
  equal to -2^63 drops a fact no index (`lo >= 0`) reads. B8's `band` with 255 is F4's rule
  over a fixture, as `E410`'s J7; `nb-unpack32`'s real result is proved by F12, F11 and F10
  (`E410 SPEC` ML9).
- **The order.** `E411` step 2, then commits 2a and 2b (after `E330`; step 1 in either order
  with `E411`); `E410`'s steps 2b and 4 after this element's steps 1 and 2, as `E410 SPEC`
  §3 (the order paragraph) reads; `E410`'s J result arm and step 4a after the two revisits;
  `E410`'s step 5, then step 5 here, then step 6.

**FIXes.**

1. Step 5: Q15 is `E410`'s J (step 3: results by `tal-sub?` with the `tt-len` and symbolic
   arms, parameters by `tal-ty=?`), which refuses every Q15 case before step 5 runs; a second
   refusal here would leave "Q15 dropped" [B5] and "Q15's result half dropped" [B9] with
   nothing to redden. Step 5 writes none; its mutants become J's (`E410`'s MQ, MJR, and the
   symbolic arm), and its size names Q15's lines as `E410`'s.
2. Step 5 rows: B10 (a `tt-len` result) and B11 (a closed result the body does not prove), the
   scope's two missing refusals, each on an existing mutant (the signature clause, F10).
3. Step 0: `E410`'s J result arm and step 4a read as waiting on step 5's build, which follows
   `E410`'s step 5, a cycle; they wait on Q15's text and `LE56`'s J revisit.
4. Step 0: F11's names gain `rng` and `ar-c`, which it calls.
5. §4: commit 2b's range reads R21 to R32, as step 2's gate line does.
6. §4: row R20c and the mutant `E411`'s MT1 needle on it. F4 now reads its operands through
   `ar-cl`, and no row reddened if a negative floor were read as a ceiling.
7. §4, Done when: 102 rows and 83 mutants.

**Prior art.** No fork is new. One rule read by every pass is Go's (`GOPROVE:1756`, FD-234,
FD-255) and the full range on overflow eBPF's (FD-214 §3), both cited in §2.

**FLAGs.** None.

**Owed outside this file** (the session's): `E411 SPEC` §3, its Order line "Neither waits on
`E411` and `E411` waits on neither", now reads against step 0 here; `LE56`'s J revisit
(`E410 SPEC` step 0); `docs/elements/catalog.md:777`, as §5 says.
