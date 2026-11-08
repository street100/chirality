---
node: records-emitted-speed-arc
layer: navigation
related: [records/README, status-ledger, arcs/emitted-speed-arc, goals/emitted-speed, benchmarks/OPT-CANDIDATES-2026-09, implementation/optimizer-inventory, index]
status: current
updated: 2026-09-08
---

# Emitted speed arc

Every row is a claim this repo makes about what its compiled code costs, beside
what was actually observed.

Row format, states and the rules for adding, changing and retiring a row are in
[[records/README]]. Prefix is `ES`.

The arc's roster lives in [[arcs/emitted-speed-arc]], opened 2026-09-08 on
[[goals/emitted-speed]]. Its reserved element block is **none**, so its rows
carry arc-local ids `X1` to `X9` per
`docs/decisions/decision-work-ids.md`.

## What the optimization survey claimed, and what holds

### ES-01 the certificate family's license moved out of the compiler

- state:    FIXED
- claim:    `docs/benchmarks/OPT-CANDIDATES-2026-09.md` §F-vi read that `re-check` at `lib/lowering/upper/optimize.chiral:250` adopts every residual through `chk-ok`, and gave that as the structural fact licensing the certificate family `F28` to `F30`. A concurrent session's commits `b613a8f` and `38ecdba` carried out PRB-70's ruling of 2026-09-08 while that survey stood.
- measured: The cited fact is stale and the classification holds. `Checked` and `chk-ok` now live at `prog/optimizer-census.prog:75-76`; `opt-tfns` at `lib/lowering/compile-back.chiral:247-250` applies `(fold t)` unjudged; `lib/lowering/upper/optimize.chiral` retains the names only in comments at `:18` and `:21`, verified by grep returning those two lines and no code. The ruling took `lowering/tal/check` out of the compiler closure and `tools/test/tal-check.sh` G18 moved from `20 ok, 1 FAIL` to `21 ok, 0 FAIL`. **The A classification of `F28` to `F30` is unaffected**, because `docs/definitions/category-bridge.md` makes provability the test and where a check runs is a trusted-base question. Those two axes were collapsed once in this file's first reading and separated by the author on the same day. `docs/benchmarks/OPT-CANDIDATES-2026-09.md` §F-vi amended in place with the correction and the reason. Measured for the ruling and recorded in `prog/optimizer-census.prog`: forcing the guard to answer `chk-ok` emits a byte-identical blob, so it bought no shipped byte.
- evidence: `prog/optimizer-census.prog:75-76`, `lib/lowering/compile-back.chiral:247-250`, `lib/lowering/upper/optimize.chiral:18`, `:21`, commits `b613a8f`, `38ecdba`, `5a5aa64`
- checked:  2026-09-08
- element:  `crypto-primitives/K1` does not own this. No roster row owns it; it is survey residue

### ES-02 the inventory's line citations were repointed by the session that broke them

- state:    FIXED
- claim:    `docs/implementation/optimizer-inventory.md` and `docs/benchmarks/OPT-CANDIDATES-2026-09.md` cite `lib/lowering/upper/optimize.chiral` and `compile-back.chiral` at lines the same day's compiler commits shifted, and `ledger-lint` does not check `.md` line spans, so nothing would have caught it.
- measured: Repaired at `5a5aa64` by the concurrent session rather than by this one. `optimize.chiral:129` to `:140`, `:181` to `:192`, `:238` to `:249`, `:252` to `:263`, `:254` to `:265`, and `compile-back.chiral:240` to `:247`, across rows `A5`, `A8`, `A33`, `A58`, `B20` and the inventory's pass table. That commit also rewrote the inventory's preserve-check row from "ported and live, in the type" to "ported, and OUT of the compiler since 2026-09-08", keeping both readings. The residue this session found and fixed was §F-vi's prose, which carried the same stale fact as a rationale rather than as a citation and was missed by a line-number sweep. **A repoint pass corrects citations and does not read the prose that leans on them.**
- evidence: `git show 5a5aa64 -- docs/implementation/optimizer-inventory.md docs/benchmarks/OPT-CANDIDATES-2026-09.md`
- checked:  2026-09-08
- element:  none

### ES-03 E189 named one high half where the machine offers two

- state:    FIXED
- claim:    `E189`, minted 2026-09-05 at `e04168f`, read its subject as "the one member of the sum E96/E108 left unbound" and titled it "`op-mulhi` gets a surface extern: the high half of a 64-by-64 product" (`docs/elements/catalog.md:505`, `docs/elements/ledger.md:327`). It said nothing about the emission's sign. `.planning/AI-LANE-NUMERICS.md:66`, the source it was minted from, states the gap as "bind a surface name to the existing op; no new op required".
- measured: **RESCOPE.** The emission is signed, so the row's boundary moved and its deliverable survives whole. `op-mulhi` emits `x-imul-rcx-1op`, `48 F7 E9`, which is `F7 /5`, the one-operand signed `imul`, and the comment two lines above it has said so since it was written. No unsigned `F7 /4` path exists under `lib/lowering/x64/`: the three `F7`-opcode instructions there are `/7` idiv, `/3` neg and `/5` imul, and the ModRM byte `E1` that `F7 /4` needs over `rcx` appears once in the whole tree, inside `and rcx, -8`. So the row named one high half where the machine offers two, and it stops one ModRM byte short of the second. The three verdicts it is not: **not HOLDS**, because binding what exists leaves `C17`'s demand unreachable behind a name that reads as though it were served; **not AMEND**, because the delta is a new `Op` constructor, a new byte constant, a second extern and a second clobber key, which is the size of a deliverable; **not SUPERSEDE**, because Shape B keeps `op-mulhi`'s constructor, its bytes and its emission and adds `mulhu` beside them, so nothing the row promised is retired and the row is still what gets built. Shape A, unsigned only, would have made it SUPERSEDE, and the verdict therefore turns on the shape `emitted-speed/X7` settled. **Not REOPEN**: E189's four other claims each re-verified true on 2026-09-08, so nothing outside the trigger's reach is wrong. Both rows re-scoped in place, each carrying a `⚑` with the wording it replaces.
- evidence: `lib/lowering/x64/mach.chiral:313`, `:321`, `:377`, `:627`, `:195`, `:267`; `lib/prelude/prelude.chiral:36-39`, `:44-51`, `:59-72`; `lib/lowering/tal/erase.chiral:100`; `lib/crypto/poly1305.chiral:11-14`; `docs/benchmarks/OPT-CANDIDATES-2026-09.md:333`; `docs/examples/E108-shift-ops.md:74-79`; `docs/goals/emitted-speed.md:115`; `.planning/AI-LANE-NUMERICS.md:66`; `docs/arcs/parts/emitted-speed-X7.md` §2 and §5 decision 5; `docs/elements/catalog.md:505`; `docs/elements/ledger.md:327`; commits `e04168f`, `8a865cf`
- checked:  2026-09-08
- element:  `E189`, re-scoped in place, designed by `emitted-speed/X7`. The roster row at `docs/arcs/emitted-speed-arc.md:277` still carries `unminted` in its element cell and `designed` as its status; setting that cell to `E189` is the one write this verdict implies that sat outside this run's surface

### ES-04 the arc routed requirement 1 through three rows that move none of its figures, and counted its sites by size

- state:    FIXED
- claim:    `docs/arcs/emitted-speed-arc.md` read, as of `HEAD` `d7c31fc3`: that `X11`, inlining a function called once, reaches requirement 1's observable without `X2`, citing `sB`'s 0 B as that shape (`:188-198`); that `tools/bench/crypto-kernel.sh sites` finds "no 40-byte `Q4` allocation site" where "it counted one" (`:258-259`); that `X1` and `X14` serve requirement 1 (`:326`, `:339`, `:343-346`); and, for rows `X13` and `X14` added the same day, an `operations` group whose owns-cell holds neither a tail call's width nor a crossing's two-word result (`:161-162`, `:338-339`).
- measured: **AMEND, the arc moved.** Trigger: the designs of `X1`, `X2` and `X3` and their audits. `qround` has eight call sites (`lib/crypto/chacha.chiral:87-94`) and `dround` one inside `rounds`'s self tail call (`:100-104`), so a called-once inliner leaves all 80 `Q4` and all 10 `St` cells a block, and `sB` is argument flattening, `X3`'s `FLAT` (`docs/arcs/parts/emitted-speed-X3.md:447-456`). The site instrument reads a cell's size: seven 40 B sites on `de80e2bae70342274f25b6ec`, six from the `prelude`/`stdio`/`process` closure (`emitted-speed-X3.md:79-87`). `X1`'s design rescoped it to the one-field type and moves none of requirement 1's figures (`emitted-speed-X1.md:288-297`, `:314-320`), and `PoolReadR` is off the ChaCha path. Written: the edge marked `⚑` and voided (`:169`, `:188-198`, `:485-486`); requirement 1's second half restated against the closure without `crypto/chacha` (`:258-259`); requirement 8 added at `:321`, a one-field type's `(List W)` at the `(List I64)` figure and through `$apply` at 0 B, and a `Pool` read without its 24 B result cell; `X1` and `X14` moved to requirement 8, `X11` to 2 and 7, coverage rewritten (`:326`, `:336`, `:339`, `:343-346`); `X13` regrouped to `boundary` and that group's owns-cell widened to a tail call's width (`:161`, `:338`); `X14` read onto the `operations`-into-`boundary` edge as a revisit of `X2` question 8 (`:187`); origin count and resume-state counts at 14 rows and 8 requirements (`:361`, `:386`, `:420`). Every edit sits inside its existing line, so no line of the arc moved. Prior art: `FD-51` §2 finds the called-once rule fires on a binding used once, which `qround` is not, and `FD-153` finds GHC and MLton reach a looped product by worker/wrapper and flattening, the route `X3` takes. No probe re-run; every figure is from the audited designs, and the call-site counts were re-read from source at `d7c31fc3`.
- evidence: `docs/arcs/emitted-speed-arc.md:161`, `:169`, `:187-198`, `:258-259`, `:321`, `:326`, `:336`, `:338-339`, `:343-346`, `:361`, `:386`, `:420`, `:485-486`; `docs/arcs/parts/emitted-speed-X1.md:121-134`, `:288-297`, `:314-320`; `docs/arcs/parts/emitted-speed-X3.md:79-87`, `:409-418`, `:447-463`; `docs/arcs/parts/emitted-speed-X2.md:391`, `:395-401`; `lib/crypto/chacha.chiral:74-104`; `tools/bench/crypto-kernel.sh:143-156`; `docs/benchmarks/crypto-kernel-allocation.md:116-124`; `docs/benchmarks/neuron-loop-allocation.md:61-63`; `records/findings.md` `FD-51`, `FD-153`
- checked:  2026-11-07
- element:  none; the arc's own text. `X1`, `X11` and `X14` keep their states

### ES-05 requirement 4 and `X6` asked for an allocator split the shipping path cannot show

- state:    FIXED
- claim:    `docs/arcs/emitted-speed-arc.md` requirement 4 asked for "the counter separating `x-alo` traffic from `x-galo` traffic" (`:274-280`), and the `X6` roster title read "`x-alo` traffic separated from `x-galo` traffic in the counter" (`:332`).
- measured: **RESCOPE, the arc moved.** Trigger: the audited design `docs/arcs/parts/emitted-speed-X6.md` (minted `E282`, SPEC audited), §2 P2 and §7 question 2. `lib/lowering/x64/emit.chiral:9-15` binds `alloc-growing` at every entry, `alloc-fixed` is the one binder of `x-alo` and has no importer, and P2 counts 0 trapping sites in `sA`'s subject and in `bin/chirality-bin` `17a6769dc042e467f5fc6345` against 57 and 11,982 `x-galo` sites. The row as worded is answered only by a zero column. The split that carries information is cells (`x-galo`) against byte cells (`x-gbnw`), which `sA` reads as 4,832 B and 944 B, summing to the counter's 5,776 (P3). Not AMEND: the measured quantity changes, so the row's boundary moved. Not REOPEN: the design already measures the rescoped split and its SPEC (`docs/elements/specs/E282-cell-trace-SPEC.md:241-245`) names this revisit, so no stage re-runs. One row still covers it, so no new row opens. Requirement 4 now names `E282`'s baseline before `E264`, `E265` or `E266` promotes and a re-run after them, `E266`'s included because its SPEC measures wall time and stack peak only (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:193-200`) and carries no trace run. Both edits sit inside their existing lines with a `⚑` quoting the replaced wording; the arc's line count holds at 581. The coverage defence at `:371`, "the counter reads one number for both allocators", stays true under the rescoped pair and was left. Prior art: none; the design's §4 records no `FD` row on dynamic instrumentation, and this verdict leans on no outside figure. No probe re-run; every figure is from the audited design.
- evidence: `docs/arcs/emitted-speed-arc.md:274-280`, `:332`; `docs/arcs/parts/emitted-speed-X6.md` §2 P2, P3, §3 item 1, §5 questions 2, 4, 5, §7 check 4; `docs/elements/specs/E282-cell-trace-SPEC.md:241-245`; `docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:193-200`, `:323-324`; `lib/lowering/x64/emit.chiral:9-15`; `lib/memory/alloc.chiral:5-6`
- checked:  2026-11-08
- element:  `E282` (`emitted-speed/X6`), state `specced` unchanged

### ES-06 X5's design named `fold` alone as the shipping pass set

- state:    FIXED
- claim:    `docs/arcs/parts/emitted-speed-X5.md` (minted `E281`) read the shipping pass set as `fold` alone, citing `lib/lowering/compile-back.chiral:251-254`, at §2 (`:76`), Shape A (`:159-161`), Q9 (`:229`) and §7's FIX (`:326-328`); its ledger packet checked "the mode's two checksums equal at every length" (`:248`).
- measured: **AMEND, the design moved.** Trigger: `docs/elements/specs/E281-gcc-control-SPEC.md` §2 (`:62`, `:65`) and §5 (`:217-224`), audited. `opt-tfns` maps `fold` over every TFn (`compile-back.chiral:251-254`), and the shipping `emit` that `compile-emit.chiral:394` calls passes `x64-peep` to `emit-with-peep` (`lib/lowering/x64/emit.chiral:11-12`); `E280`'s SPEC states the same set as `shipping-passes`, `(p-fold p-peep)` (`docs/elements/specs/E280-pass-set-grade-SPEC.md:35`). The shape stands: the host block still prints the set, and only the named set and its citation were wrong. The packet's check moved with it, since the chirality side at 1,000,000 blocks would allocate 5.78 GB at P2's 5,776 B per block, so `E281` runs both sides at four lengths and C alone at 1,000,000 under sink constancy. Each of the five sites edited inside its own line with a `⚑` quoting the replaced wording; the design holds at 355 lines. `docs/elements/ledger.md:534` carries the old "every length" wording and is not edited here. Prior art: none; a grep of `records/findings.md` headings for peephole and pass-set terms returns no `FD` row, and the verdict leans on no outside source.
- evidence: `docs/arcs/parts/emitted-speed-X5.md:76`, `:160-161`, `:229`, `:248`, `:328`; `docs/elements/specs/E281-gcc-control-SPEC.md:62`, `:65`, `:217-224`; `docs/elements/specs/E280-pass-set-grade-SPEC.md:35`; `lib/lowering/compile-back.chiral:251-254`; `lib/lowering/x64/emit.chiral:11-12`; `lib/lowering/compile-emit.chiral:394`; `docs/elements/ledger.md:534`
- checked:  2026-11-08
- element:  `E281` (`emitted-speed/X5`), state unchanged

### ES-07 the shipping compiler's ChaCha20 block against `gcc -O2`, measured

- state:    FIXED
- claim:    Requirement 3 of `docs/arcs/emitted-speed-arc.md` (`:267-273`) asks for one doc under `docs/benchmarks/` naming `bin/chirality-bin` by sha256, with a host block, a date and the backend, quoting a band against a named outside control. The design's probe P8 put the gap at 72x by minima and 46x to 81x by medians under rising load (`docs/arcs/parts/emitted-speed-X5.md:98`).
- measured: **The tree moved: `E281` built the figure.** `tools/test/contain.sh -- tools/bench/crypto-kernel.sh gcc`, 2026-11-08, on `bin/chirality-bin` `c529ea961d037a5e12ddfcaef9cadfc7d8680850aa4ab5c418bea78406f631ad`, 2,044,280 B, in a clean worktree of `c7540c46`, `gcc` 12.2.0, pass set `fold x64-peep (read at HEAD)`, 12 vCPU `Intel(R) Xeon(R) Processor`, load 1.27 rising to 1.83. Both sides agree at 1, 5,000, 25,000 and 200,000 blocks and equal 3840405776 at one block (`RFC8439:577`). By the per-block slope over two lengths per side, three interleaved passes of eleven rounds: `gcc -O2` 145.0 ns per block, band 145.0 to 237.5; chirality 10,100.0 ns, band 10,100.0 to 15,050.0; **ratio 69.7x by pooled minima, band 60.2x to 73.9x** over the six per-pass ratios. The four mutants MC, MN, MV and MP each read their predicted output and exit code. Context: 9 packed `xmm` lines in the `-O2` listing where P9 counted 99 over the probe's own C source (`emitted-speed-X5.md:99`), 0 at `-fno-tree-vectorize`, whose 1,000,000-block minimum is 0.193 s against 0.157 s vectorized. P8's 72x by minima falls inside the band and its 46x and 81x by medians outside it. No bar is set; the ratio is `records/author-calls.md:54` and `:633`.
- evidence: `docs/benchmarks/chacha20-gcc-control.md`; `tools/bench/crypto-kernel.sh:200-373`; `docs/elements/specs/E281-gcc-control-SPEC.md` §3, §4; `docs/arcs/parts/emitted-speed-X5.md:91-99`; `lib/crypto/chacha.chiral:150-155`; `RFC8439:577`
- checked:  2026-11-08
- element:  `E281` (`emitted-speed/X5`), built
