---
node: status-ledger
layer: navigation
related: [module-map, open-edges, floor-agreement, index, memory-model, permission-model, totality]
status: draft
updated: 2026-11-08
---

# Status ledger

> **⚑ Milestone — self-hosting fixpoint (2026-08-05).** The native compiler
> compiles its own source to a **byte-identical** copy of itself. The CPython
> interpreter is **evicted from the compile path** — a chirality program is compiled
> end-to-end by native chirality, no interpreter and no Python logic in the compile.
> Re-verified after the migration: `C1 == C2`, byte-identical, `bin/chirality-bin`
> at 1,098,104 bytes and committed; and the old tree's compiler and this one emit
> byte-identical code for the same source across 147 moved files (`docs/definitions/status-ledger.md`,
> *Verified, not asserted*). The selfhost.py harness that produced the original
> `FIXPOINT: B1 == B2` line is gone with the rest of the Python; the recompile
> recipe now lives in `bin/chirality`'s own missing-compiler message.
>
> ⚑ **External judgment is CUT** — author decision, `docs/decisions/decision-scope.md` decision 5: the
> Rocq port, CompCert, and the Python oracle are all gone. `bin/chirality` has no
> `test-rocq` and no `test-python`, and `tools/test/run-tests.sh` lists Phase 10,
> the external-compiler C leg, as **DROPPED**. E166's `Mach`→C leg is **dropped
> too, 2026-09-01** (`d8bcec5`, `d0c5dd5`), with its four fixtures. It shared
> `compile-front` and `compile-back` whole and differed only at emit, so it was a
> second **target** under one formulation. The criterion below is *different
> formulations*, and a second target satisfies none of it. What replaces external
> judgment is **three semantically distinct judgment
> cores that must agree** — different formulations, not three encodings of one
> rule set — and that is unbuilt. The gating floor is `tools/test/run-tests.sh`:
> 7 of the old tree's 12 phases ported, plus Phases 13-20 and 24 minted here, with
> the 5 unported phases
> printed by name and reason on every run. ⚑ **Phase 22 is written and
> unregistered.** `tools/test/tal-check.sh` gates the tal floor checker and carries
> no `run_phase` line, because 21 is owed to `tools/test/crypto.sh` and registering
> 22 ahead of it would open a numbered gap. It is run directly, so the suite total
> below excludes it. ⚑ *Measured 2026-10-01: `crypto.sh` registered as Phase 31,
> so that reason is spent. `tools/test/run-tests.sh` lines 356-360 now keeps
> `tal-check.sh` out on EN-25, which EN-26 fixed, and the gate reads `21 ok, 0
> FAIL`. Registering it is enforcement/N8's.* `chirality check` is the native
> compiler, not Python (`tools/test/check-cli.sh`), so CPython is off the check
> path too. See [[trust-boundary]] for the TCB delta and
> `.planning/FIXPOINT-CHECKLIST.md` for what remains.

> **⚑ Diagnostics & formatting arc — BUILT 2026-09-01.** Six elements landed on
> `master`, each through the full example → audit → SPEC → audit → implement
> pipeline. **Suite at this arc's close, 2026-09-01: 303 assertions, 0 failed,
> 11 phases, 88 roots, `gate PASSED`.** The live figure is in the enforcement-arc
> banner below.
> **`bin/chirality-bin` was 1,147,256 bytes at this arc's close** (1,098,104 at
> migration, then
> 1,130,872) and reproduced itself byte-identically — `N1 == N2`, fixpoint at
> generation one, verified after every promotion. ⚑ **E182 fixpointed at
> generation TWO** (2026-09-02): a source change that alters emitted code makes
> the old binary's output differ from that output's own, and the answer is to
> promote the fixpoint rather than generation one. `records/findings.md` FD-08.
>
> | element | what it is | gate |
> |---|---|---|
> | **E157** | diagnostics as typed values — `ld-err`/`ck-err` carry a closed `Reason` with evidence, not a `str-cat`'d sentence | Phase 13, 30 |
> | **E158** | `Doc` — printf's template split from its flatten; `doc->str`, `doc->rendering` | Phases 14 + 17, 45 |
> | **E174** | `Rendering` gains `r-row` + a per-node width function; also repaired `apc.chiral`'s codec, which was **already red** | Phase 15, 41 |
> | **E175** | the ANSI close restores the **ambient face** instead of resetting to default | Phase 16, 38 |
> | **E181** | `lib/surface/pretty.chiral` — the term printer repointed at the real 16-constructor `Term`, returning `Doc`; **moved from `lib/typing/`** | Phase 18, 61 |
> | **E182** | `r-arity` carries the counts both live arity comparisons already held and dropped; `Judg` 38 → 36 | Phase 24, 13 |
>
> **Two facts other work depends on.** (1) The module key typing/pretty **no
> longer exists**, and it is left unlinked here because there is no file to point
> at. The key is **`lib/surface/pretty.chiral`** (`MAP.md`: a printer checks
> nothing, so it is `lib/surface/parse.chiral`'s inverse). (2) The compiler changed size twice in this arc; any
> measurement taken against an earlier binary was taken against a different one.
>
> **Unbuilt residue, all with rows** in `docs/elements/catalog.md`: E176 `str-sub` is unclamped and
> **segfaults** · E177 display-width table · E178 `r-table` per-column widths ·
> E179 the face registry becomes authoritative · E180 face-aware incremental
> redraw · E183 `.protocol`. **E182 built 2026-09-02** and moved to the table
> above.
> Lane B holds E146 · E163 · E183. Division and enforcement: **`docs/decisions/decision-lane-split.md`**.
>
> **⚑ Where element detail lives, and why this section exists.** The element
> catalog, the ledger and every SPEC are tracked, under `docs/elements/`.
> `.planning/` is tracked too, since 2026-09-01 ([[decision-ai-tier]]); the
> `.gitignore` header states the rule and keeps out only the machine state Claude
> Code writes for itself. **The invisibility that made this section necessary is
> closed.** What remains is the reason a build-state summary belongs in one place:
> an arc recorded only in a private tier did not happen, as far as a second reader
> is concerned. **It cost a real collision** — two sessions independently minted
> `E173`, and nothing detected it until a merge put both INDEX rows side by side.

> **⚑ Enforcement arc, 2026-09-03.** The tal floor checker and the lowering both
> moved. `ck-prog` still has no call site on the shipping path.
>
> | commit | what landed |
> |---|---|
> | `ddfbc27` | the checker's two defects repaired. `tal-ty=?`'s `tt-data` arm now calls `targs=?`, where an empty type-argument list on either side matches and two present lists still take the strict `tys=?` path; `ck-term`'s case arm gained `ck-scrut-dn`, which recovers a `tt-word` scrutinee's data name from the first arm's constructor. Gated by **Phase 22, `tools/test/tal-check.sh`**: 16 hand-built TFns, 9 of them REJECT rows, 3 live mutants |
> | `40e8726` | `build-binders` now defines the erased-binder placeholder it allocates, via an `i-const` collected in a new `BB` result and prepended by `compile-fn`. Before this the shipping compiler passed an **undefined register** to `emit-code` and `emit-args-res`, correct for one reason only, that those callees read the argument at no point. Blob 806,827 → 807,767 B, fixpoint at generation two, `G2` promoted |
> | `5b4fb71` | eleven colliding top-level names in `lib/lowering/tal/check.chiral` prefixed `tck-`, so the module is **importable beside the compiler**. E154's fifth instance, on `lib/typing/diag.chiral`'s `dg-` precedent; `re-check` in `lib/lowering/upper/optimize.chiral` moved with it |
> | `969a1ee`, `44db61d`, `b0b2366` | the arc's requirement 3 closed, and its records |
>
> **Suite: `339 passed, 0 failed`, 87 roots built, `gate PASSED`, and
> `bin/chirality-bin` is 1,188,216 bytes** reproducing itself byte for byte
> (measured 2026-09-03). ⚑ Phase 22 is outside that total: it carries no
> `run_phase` line and is run directly.
>
> ⚑ **The suite at `2faa028`, measured 2026-09-30 in a 50-commit clone: 518
> passed, 3 failed, 96 roots built, `gate FAILED`.** The headline prints `486
> passed, 0 failed`, because `tools/test/run-tests.sh` lines 133-138 parses one tally
> grammar and five phases print another; enforcement/N11 owns the repair. The
> three failures are check R6 in Phases 25, 27 and 28, each comparing against a
> pre-change binary from history the clone lacks. Supplied with one, each phase
> reads `11 ok, 0 FAIL` and runs the five mutants it otherwise skips.
>
> **The suite at `e81a295`, measured 2026-10-13 in a worktree with full history:
> 707 passed, 0 failed, 96 roots built, `gate PASSED`, 8m46s.** The headline
> prints `657 passed, 0 failed`. The 50 it leaves out are the five phases whose
> `ok, FAIL` grammar `run_phase` at `tools/test/run-tests.sh:133-137` does not
> parse: `apply-word.sh` 11, `capture-fields.sh` 9, `defunc-blame.sh` 11,
> `apply-spine.sh` 11 and `crypto.sh` 8, each `0 FAIL`. The run prints 707 `ok`
> lines. With history present, R6 in Phases 25, 27 and 28 reads `ok`. The same
> day `bin/chirality-bin`, 1,544,568 bytes, equals `C1` and `C2` built from
> `e81a295`'s blob, so no compiler change sits unpromoted.
>
> ⚑ **Requirement 2 stays open.** Nothing on the shipping path calls `ck-prog`,
> and four `$apply` dispatchers still reject across the ground-versus-data
> boundary, where the repair shape is an author call. Row by row in
> [[records/enforcement-arc]], EN-08 through EN-16.


The design notes are written in the present tense of the finished system. The
scaffold implements a fraction of it. This note is the map between the two, so a
reader never has to carry *is this real?* as load on every claim — the same
regularity the language asks of code, asked of its own documentation. [[module-map]]
places every module on the two axes; this places every module on the axis the
notes leave implicit: **how real it is.** The finer-grained honest status already
lives in `docs/implementation/README.md`, `docs/implementation/AUDIT.md`, and the *Scaffold status*
sections of [[memory-model]]; this consolidates it, and the design notes carry a
status banner pointing here.

## The four rungs

**Redefined 2026-08-31.** They used to measure which *substrate* ran a thing:
IMPLEMENTED meant "works on the Python/host substrate", and the TCB was named as
CPython plus the Linux syscall surface. That question is settled — CPython is off
the compile path and off the check path, and the self-hosting fixpoint holds — so
a rung defined by it measures nothing.

What the rungs measure now is **reach**: whether the built thing is actually
arrived at by a shipping path, and whether anything fails when you break it.
That is the distinction preserve-check and W^X were both filed on the wrong side
of.

- **DESIGNED** — the note describes it; no code realizes it.
- **SEEDED** — code exists and **nothing reaches it**. A partial, a stub, or a
  complete implementation that no shipping path calls. Built is not adopted.
- **IMPLEMENTED** — reached by a shipping path and it works, but **no gate fails
  if you break it**. It is load-bearing and unprotected.
- **ENFORCED** — structurally guaranteed and **gated**: a check in the kernel,
  the loader or the suite fails when the property stops holding. Breaking it
  turns something red.

⚑ **2026-10-03: ENFORCED splits in two**, on the author's ruling at
`records/author-calls.md` line 549: *"Gates without mutants are the first basic
layer of verification of a program being a provable program, but none are a
trust sign. Required focus but so is actual mutants"*. "Breaking it turns
something red" is the gate's own claim until a mutant breaks it and the gate
goes red.

- **GATED, UNPROVEN**: a gate exists and runs, and no run mutant is shown to
  redden it. The basic layer, reported as such.
- **ENFORCED**: the gate's derived mutants ran and were killed.
  [[arcs/enforcement-arc]] row `N49` derives the set and is unbuilt. Until it
  runs, a row reads ENFORCED when a named mutant of the rule its claim rests on
  runs in a phase `tools/test/run-tests.sh` dispatches and the gate goes red
  under it. A part of the claim no mutant reaches is named in the row.

Every gate owes a run mutant. Cost decides only the tier that runs it.

The rungs are orthogonal to correctness, and the ladder is about exposure rather
than quality. A SEEDED thing may be perfect and simply uncalled; an ENFORCED one
may be crude and merely defended.

**The TCB is `bin/chirality-bin` and the Linux syscall surface** ([[trust-boundary]]).
The compiler is the maximal-authority process and it compiles itself, which is
the trusting-trust circularity `docs/definitions/bootstrap.md` and
[[certificate-discipline]] own. CPython is no longer in it.

⚑ **What ENFORCED still does not mean.** A gate defends against a mistake, not
against an adversary who controls the source. The three semantically distinct
judgment cores that would make agreement adversarial are **unbuilt** (HANDOFF
decision 5), so every rung on this page is enforcement against error.

## Built — ENFORCED

| Claim | Evidence |
|---|---|
| Quantities 0/1/ω resource counting | `lib/typing/qtt.chiral` — `Qty` as `q0`/`q1`/`qw`, the semiring `qadd`/`qmul`/`qjoin`, the audit `qfits`, and the usage vectors `uzero`/`uadd`/`uscale`/`ujoin`; consumed by `lib/typing/kernel.chiral`. `tools/test/check-cli.sh` rejects used-twice and dropped linear binders, both with `linear binder usage mismatch`. ⚑ *The field-binder audit at `lib/typing/kernel.chiral` line 1197 has fixtures no phase runs, and nothing asserts the `qadd`/`qmul` tables (checker-core/CK9), measured 2026-10-01* ⚑ *2026-10-03, stays ENFORCED under the ruling at `records/author-calls.md` line 549: `qfits-q1-accepts-all` and `qfits-refuses-all` run in Phase 3 (`tools/test/check-cli.sh` lines 149 and 159), and `qjoin-q1-no-saturate`, `qjoin-q0-no-saturate` and `qfits-q0-accepts-all` in Phase 6 (`tools/test/linear-mint.sh` lines 467-480). `qadd` and `qmul` carry no mutant.* |
| Linear types → **port aliasing control** | `lib/typing/kernel.chiral` `is-linear` (a property of the type, read off the `latoms`/`ldatas` registries the loader populates; for data this is true since E242, 2026-10-10: `grp-register` adds every `data` type with a quantity-1 field to `ldatas` before its group's fields are judged, gated by Phase 45) + the binder rule at Pi/lam/let/field/apply; the loader-side twin is in `lib/module/loader.chiral`. Gated by `tools/test/check-cli.sh` and `tools/test/linear-mint.sh` (Phase 6: the let binder, the Pi binder, the extern arrow). ⚑ *The field leg is IMPLEMENTED: its rules at `lib/typing/kernel.chiral` line 1041 and `lib/module/loader.chiral` line 542 are exercised only by the two `e106` rejects, which Phase 7 skips by name (`tools/test/run-tests.sh` line 179), measured 2026-10-01* ⚑ *2026-10-03, stays ENFORCED for the let and Pi binders under the ruling at `records/author-calls.md` line 549: `strip-binder-off` and `close-binder-off` run in Phase 6 (`tools/test/linear-mint.sh` lines 489 and 498). The extern-arrow leg is gated and unproven, since no mutant touches its rule (`tools/test/linear-mint.sh` lines 418-420).* |
| A total matcher over `Str`, returning spans (E173 slice 1) | `lib/text/matcher.chiral`, 602 lines: Antimirov partial derivatives, with `pd` the residual, `norm` the line the live-set bound lives in, and `find-all` one pass whose threads carry their own start offset. Reached by `prog/prose-lint.prog`, its first consumer. Gated by Phase 19, `tools/test/matcher.sh`: 20 assertions and 14 mutants as measured 2026-09-30 (18 and 12 when this row was written), none inert, each mutant pinning the full verdict line. G9 runs the eight native checks against the awk tool over 80 files through `prose-lint --summary`, where the totals agree exactly (em-dash 906, antithesis 392, copula-negation 159, parallel-no 8). Suite measured 2026-09-01: 321 assertions, 0 failed, `gate PASSED`. ⚑ **Slice 1 only.** Captures are slice 2 of E173 and unbuilt. ⚑ **Eight checks against awk's ten.** `self-reference` and `first-person` have no implementation here and the native tool prints them as NOT-CHECKED rows. ⚑ **G10 observes termination and does not prove it.** A `pd` whose `p-star` arm recurses into `(p-star q)` compiles OK, because the classifier refuses only where a profile carries `(total)` and `prog/prose-lint.prog` carries none (the Totality row below; the older reading, that `lib/typing/totality.chiral` was imported by nothing, was retired when termination was wired 2026-09-02), so G10 runs the mutant under an 8 MB stack and a 20 s ceiling and observes the divergence, with the base tree reaching its sentinel under the same limits as the control. BA-39 in [[records/baseline-alignment]] carries the history. ⚑ The wall clock is unmeasured in this tree and `docs/benchmarks/` has no file for it. |
| A linear-time span composite over `Bytes` (E200) | `bover` at `lib/prelude/prelude.chiral`, source-over of one premultiplied ARGB8888 colour over a destination span through a per-pixel coverage mask, in ONE `ti-bnew` and one pass. The mask and the colour are two distinct one-constructor types, `Cover` and `Pix`, so no call site can swap them. `nb-bover-t` and `nb-bover-go-t` are hand-authored TAL at the tail of `lib/lowering/tal/bytes.chiral`, appended last in `native-lib` on the E145 address rule at `:643-644`, and reached through one `prim2lib-table` row in `lib/lowering/tal/erase.chiral`. ⚑ **The first hand-authored TAL to destructure a boxed cell**: 58 of 58 `ti-tcase` forms in `bytes.chiral`, `sys.chiral` and `sys-linkage.chiral` carried `boxed = false` before it. Gated by Phase 33, `tools/test/span-over.sh`: six rows and five mutants, four of which rebuild a compiler generation from a scratch `lib/`, each moving exactly the set of probe rows its table entry pins. No golden is pinned; the gate carries the destination, mask and colour bytes as its own literals and recomputes every output byte. Measured 2026-09-18 on the arena's own cursor (`heap-allocated`, `lib/ports/process.port` line 36): sixteen 1920-pixel spans cost **278,144 bytes** through `bover` against **118,824,960** through `bcat` per pixel, a 427x ratio against a 67,108,864-byte arena. ⚑ **It composites one span and joins none.** Any caller assembling spans with `bcat` re-enters that quadratic, which memory-discipline row M4 (`E84`) owns, and nothing reclaims the per-span allocation, which memory-discipline row M2 (`E82`) owns. ⚑ **An over-extent is unobservable through the output by construction**, measured by the gate's own ungraded row: the routine composites `[0, 4n)` and copies `[4n, ld)` through, so a loop bound one too large lands either inside the copied remainder or past the output cell. The gate convicts the direction the output can see. |
| The pure/process membrane at the call (E171) and extern honesty (E204) | A `->` body applying a `=>` callee is refused in the kernel's apply judgment, `jg-pure-crossing` at `lib/typing/kernel.chiral` line 900. An extern declared `->` over a crossing is refused at load, `jg-extern-pure-crossing` at `lib/module/loader.chiral` line 471, and at emit by `pure-lib-offender` at `lib/lowering/compile-emit.chiral` line 350. Gated by Phase 36, `tools/test/membrane.sh` (four mutants), and Phase 37, `tools/test/extern-honesty.sh` (two mutants and three poisons). ⚑ **One bit.** The effect row beyond it is enforcement/N25 (E39), and the three rules in `lib/typing/effects.chiral` still have no caller (the Effects row under SEEDED). Moved here 2026-10-01 |
| Closure-conversion honesty (E185, E186, E187, E188, E256) | E185 states the `$apply` dispatchers' domains as the erased word (`lib/lowering/upper/closconv-driver.chiral` line 127). E186 rules the capture constructors' field types concrete, with no `lib/` change. E187 carries the `sk-defunc` blame channel (`st-pois-defunc`, `lib/lowering/upper/closconv.chiral` line 692). E188 replaces `arm-body`'s literal 0 with a call spine (`closconv.chiral` line 1129). Gated by Phases 25 to 28 (`tools/test/run-tests.sh` lines 361-364). ⚑ **Phases 25, 27 and 28 hold only on a checkout with history.** Their check R6 compares against a pre-change binary taken from git, and in the 50-commit cloud clone measured 2026-09-30 each reads `nobase`, fails, and skips its five mutants. Added 2026-10-01; the four elements had no row ⚑ **2026-11-06, E256 built (steps 1 to 5, `e6aceb3d` to the step-5 commit).** Closures are one program-wide `$clo` sum with a dispatcher per application arity (`$applyn1..M`, exact arms and a one-at-a-time default), partial application, and admission read from the lowering; the per-family path is gone. The dispatchers state their parameters and return as the erased word through E185's channel (`lib/lowering/upper/closconv-driver.chiral:247`), and E187's channel carries per-site causes naming the whole blame chain. E188's guard retires with the families and its call spine stays (`arm-body`, `closconv.chiral:1057`). Gated by Phase 57 (`tools/test/run-tests.sh:404`), a native judge of 29 rows and 15 mutants; 53 of 107 roots moved at the promotion, 0 new refusals |
| The gate judge floor and the registration witness, native (E208) | A judge is a raw entry module (ruled at `records/author-calls.md` line 698) on `lib/evidence/gate-judge.chiral`, built by `tools/test/judge.sh`'s `judge_build` with `bin/chirality-bin` alone. Phase 41, `tools/test/gate-judge.sh`, judges the floor natively: 28 rows, mutants M-F, M-P, M-T, M-S, M-H, M-E, M-D and M-D2 each killed. The registration witness `prog/gate-registration.chiral`, run because `run-tests.sh` runs, holds G1 to G9, C1 and C2: M1 to M16 run in memory and MC1, MC2 in scratch trees, each killed on its pinned line (`registration: 25 passed`). G9 is the reach census under [[decisions/decision-census-gates]], its residue `tools/test/census/gate-reach.chiral` (35 entries), its readings `records/census-readings.md`. ⚑ **One part no mutant reaches:** G8 passes a line that reads a judge-naming variable and is no `judge_build` call; `registration.sh`'s `J=` read by `judge_blob` is a live instance ([[records/enforcement-arc]] EN-59). Built 2026-10-08 |

| Shamir over GF(256), split and join (E220) | `lib/crypto/prim.chiral` holds GF(256) under 283 as a masked multiply with no branch on data. It reads bit 8 of the polynomial, and the inverse is `a^254`. `lib/crypto/shamir.chiral` holds `sh-split` (Horner, coefficients as an argument) and `sh-join` (Lagrange at zero, weights once per join). Each returns a closed sum, and x = 0, a duplicate x, a short set, t < 2, n > 255, t > n, a wrong coefficient length and unequal share lengths are each a refusal value. Gated by Phase 42, `tools/test/shamir.sh`, judged natively by `prog/gate-shamir.chiral`, 38 rows. F1 checks the product against TSSDRAFT's EXP and LOG tables, read in place, on all 65,536 pairs. L1 to L5 check the field laws, with associativity and distributivity over 2^24 triples by lookup. S1 checks k = 2 secrecy for every x. V0 to V2 check TSSDRAFT §9, read in place. R1 checks the round trips and R2 the eight refusals. Six mutants are each killed on a pinned red set: M-11D, M-101 and M3 (the polynomial at 285, 257 and 27), M-X0, M-K1 and M-DUP. ⚑ **Parts no mutant reaches:** the pins' digest is unchecked until K24 (`records/author-calls.md` line 700); T1 checks line and byte counts only. Constant time is a property of the source form, and no row measures it (`K54`). Under M3 every byte-valued output stays correct, so only the unclipped `mul` and `inv` sections convict it. Built 2026-10-08 |
| Shares refreshed and re-issued over Shamir (E221) | `lib/crypto/shamir-refresh.chiral` wraps E220's `Share` as `RShare` under a run-time split index. `sr-join` checks that one index is present and equals the ceremony's current one, then runs E220's join. `sr-refresh` takes its set at quantity 1, refuses a new index that does not climb (`rf-noclimb`), rejoins, and splits the same secret under fresh coefficients at the new index. `sr-reissue` evaluates the current split at a holder's declared x by Lagrange at that point. x = 0, an undeclared x, a mixed set, a stale set, and E220's join and split refusals are each a value. Gated by Phase 43, `tools/test/shamir-refresh.sh`, judged natively by `prog/gate-shamir-refresh.chiral`, 22 rows. References come by lookup in a product table parsed from TSSDRAFT's EXP and LOG, read in place, and the judge runs no field multiply. RT2 and RI cover 65,536 rows at k = 2, and RT3 covers k = 3. MX finds the raw stale mix equal to s on exactly the 256 rows where the coefficients coincide, and the real mix refused. IX, eleven RF refusal rows and RR (no reuse) follow. C1 and C2 compile a quantity-1 caller once (admitted) and twice (refused). Nine mutants are each killed on a pinned red set: M-OLDIX, M-CLIMB, M-WX, M-X0, M-MIX, M-STALE, M-KEEP, M-LIN and M-REUSE. ⚑ **Parts no mutant reaches:** a caller binding the set at ω refreshes twice and compiles (PRB-113), so there the index comparison is the whole guard. The TSSDRAFT pin's digest waits on K24 (`records/author-calls.md` line 700). Constant time is unmeasured (`K54`). Built 2026-10-08 |
| The user-naming refusal: no crypto module names a type from above custody (E219) | `lib/evidence/blob-owner.chiral` splits a resolved blob at its `end-module` markers, with the root's tail keyed `<root>`. It maps every def, extern, porttype, data type and constructor to the extent that defines it, read over the whole blob, and a `declare` owns nothing. It reads each form's references with the binders of `lam`, `let`, `case` arms, arrow triples and do-binds skipped. `lib/evidence/user-refusal.chiral` refuses a symbol in a crypto extent, or in a port on `ur-ports`, when its owner is outside the keys under prelude and crypto and the custody primitive `lib/capability/secret.chiral`. It also refuses a declared name, field included, with a segment on the word list (user, principal, identity, permission, holder, acl), split at `-`, `_` and the case boundary. Gated by Phase 44, `tools/test/user-refusal.sh`, judged natively by `prog/gate-user-refusal.chiral`, 27 rows. T0 reads 147 live roots, one skip-listed with a reason and an owner. L1 finds 0 refusals over them, and 10 of the blobs carry a crypto extent. L2 checks each `lib/crypto/` root reads its own key. F0 checks all twelve fixture roots load. G1 to G7 cover the signature, field, body, blob-order (PRB-112), hoist, declare and port routes. W1 and W2 are the word rows, and A1 to A3 the accept rows. Ten mutants, MU1 to MU10, are each killed on a pinned red set. ⚑ **Parts no mutant reaches:** a holder type a crypto module declares under a neutral name (LIM-28). A program outside the run set is not read, since the census reads roots and not every compile. The allowed set waits on E215's port key and on the key of key-custody row KC17. Built 2026-10-08 |
| The test floor gated by its own phase (E168, Phase 12) | `tools/test/test-floor.sh` over the judge `prog/gate-test-floor.chiral`, registered at `tools/test/run-tests.sh` line 148 on 2026-11-07. Fifteen run fixtures with the expected exit read from each header (two carried KNOWN_RED with owners, `records/lowering-and-emit.md` LE-06 and LE-07), the eleven `*_reject_*` fixtures refused with the header diagnostic, nine punch rejects KNOWN_ACCEPT by PRB id that go red the day one is refused, and four run mutants MX MR MN MK, each built, run and killed. Measured in the live tree 2026-11-07: `test-floor: 39 passed, 0 failed`, exit 0. Row `lowering-and-emit/LE22`. |
| A data type with a quantity-1 field is linear (E242) | `lib/module/loader.chiral` `grp-register`, called in `load-data-group` after `grp-add` and before `grp-check`, adds each member with a field at quantity 1 in any constructor to `ldatas` through `sig-add-linear-data`. `is-linear` reads that registry, so a binder of such a type at ω or 0 is refused by the binder rule that refuses a bare porttype, and a non-1 field of it is refused by the field rule (`jg-linear-field-decl`). The rule's second disjunct, a field of linear type, is that field rule. E8's unreached walk in `lib/surface/data.chiral` is retired, and `be-peek` (E145) crosses (`=>`) under E159. Gated by Phase 45, `tools/test/linear-record.sh`, judged natively by `prog/gate-linear-record.chiral`, 21 rows. P0 to P17 are ten refusals: a bare `Cap`, `(data Box () (box (1 c Cap)))` cased twice at ω (PRB-113's probe), a parameterised record, a recursive tail at ω, a sponge state, a nested field, the boxed mint (`CK18`), a group in both orders, and a q1 field in a second constructor. A1 to A3 and A4c are admits, and A4r and A5r run the e145 and e137 ELFs to 42. Four loader mutants, each a compiler built over a scratch `lib/`, are run over every fixture and each killed on a pinned red set: M1 (nothing registers), M2 (fields judged before registration), M3 (first constructor only) and M4 (any quantity). ⚑ **Parts no mutant reaches:** a module that names a linear record's constructor can still forge one (GAP-28, roster row N54 on the enforcement arc). Linearity is by name, not per instantiation. The guarantee is type-level only. Built 2026-10-10 |
| `i64->str` spells every `I64`, `INT_MIN` inside its cell (E273, Phase 71) | `nb-digits`, `nb-fill` and `nb-i64s` at `lib/lowering/tal/bytes.chiral` lines 257 to 327 take the magnitude as the unsigned word and divide by `mulhu` and `shr` (Granlund and Montgomery, Theorem 4.2), the count and the fill walking one quotient sequence to zero. `tools/test/i64-str.sh` over the judge `prog/gate-i64-str.chiral`, registered at `tools/test/run-tests.sh` line 416 on 2026-11-08: 12 rows over three fixtures built by the compiler under test and a subject of hand-written TAL linking the `native-lib` of the `lib/` it was built over, every golden built from digit strings. Three run mutants of the routine (the multiplier minus one, the shift 4 for 3, the routines before E273) each redden their predicted set, so the rung is ENFORCED for this routine. The register's class at `docs/definitions/bug-classes.md` line 54 stays open for the other internal-index writes |
| The read-only open declared in the floor, and observed opening read-only (E240, Phase 95) | `lib/ports/file.port` declares `(extern open-ro (=> Bytes I64))` beside `open-rw` and `open-create`, routed at `lib/lowering/tal/crossing-wraps.chiral` to `nb-sys-open-ro` (`lib/lowering/tal/sys.chiral`, `openat` with `AT_FDCWD` and flags `O_RDONLY`); the six modules that declared `openat` import `lib/ports/file.port` (steps 1 to 3, 2026-10-05, `89133aa`, `7c7686e`). Phase 95, built 2026-11-08: `tools/test/open-ro.sh` builds the probe `tools/test/samples/e240/open-ro-probe.prog` with the compiler under test and the native judge `prog/gate-open-ro.chiral` runs it. Rows: `open-ro` on `/proc/self/exe` returns a descriptor, `open-rw` on it is refused `ETXTBSY` (-26), the descriptor reads `7f 45 4c 46`, and a second `open-ro` declaration beside `lib/ports/file.port` is refused `load: extern redeclared: open-ro`. Run mutants: M1, the flag constant inside `nb-sys-open-ro-t` made `O_RDWR` in a compiler built over a scratch `lib/`, reddens rows 1 and 3; M2, the declaration deleted from a scratch `lib/ports/file.port`, reddens rows 1 to 4. The flag word's comment, `O_CLOEXEC` and a linear `Fd` result are unbuilt, rows TA3, TA4 and TA13 of [[arcs/tool-authority-arc]] |
## Built: GATED, UNPROVEN (a gate runs, no run mutant reddens it)

| Claim | Evidence |
|---|---|
| QTT core: term rep + checker (the trusted judgment) | `lib/surface/syntax.chiral` is the live full-ADT `Term` the kernel owns (`lib/surface/terms.chiral` is E13's closed-core differential artifact, not the one in the path); `lib/typing/kernel.chiral` is the judgment — `infer` / `check` / `conv` / `quote` / `subtype`. Reached by every compile: `lib/lowering/compile-front.chiral` → `lib/surface/parse.chiral` → `lib/module/loader.chiral` → the kernel. Gated by `tools/test/check-cli.sh` (Phase 3), which pins that it accepts well-typed source and refuses ill-typed source by name. ⚑ tests/test_kernel.py is CUT (Python oracle). ⚑ **Gated for four refusals, measured 2026-10-01.** Phase 3 pins two `r-usage` rows, `r-mismatch` and a relayed `unknown name`. Of the 38 `Judg` arms, 5 have a refusal fixture in a dispatched phase and 2 have a mutant of the rule; the other 33 refuse with no gate behind them, which is the IMPLEMENTED rung ([[bug-classes]], *What the checker can actually refuse today*) ⚑ **Moved here 2026-10-03** from ENFORCED on the ruling at `records/author-calls.md` line 549. The mutants that reach this row's refusals are `qfits-q1-accepts-all` and `qfits-refuses-all` on `r-usage` (`tools/test/check-cli.sh` lines 149 and 159) and the membrane's on two `Judg` arms (`tools/test/membrane.sh` lines 232-259, `tools/test/extern-honesty.sh` line 215). The other 36 arms carry no mutant, and the judgment as a whole is gated and unproven |
| The syscall chokepoint (E76) and the profile's port set at emit (H8) | `sysface` confinement mark and no surface path to `sys`; the number is an arbitrary immediate, so this is no numeric allowlist. `ck-tiprog` in `lib/lowering/tal/sys-check.chiral` checks the image against the swappable permitted set in `lib/lowering/tal/target-linux.manifest`, called at `lib/lowering/compile-emit.chiral` line 353; `manifest-offender` refuses a crossing outside the program's profile at `:356`. Gated by Phase 5, `tools/test/syscall-manifest.sh`, which poisons the registry inside the compiler's own blob and shows the compiler built from it refuses to emit, and by Phase 4, `tools/test/profile-target.sh`. ⚑ **Moved here 2026-10-01** from SEEDED (Syscall gating) and IMPLEMENTED (Frozen-port-set conformance), where both rows named the phases that gate them. ⚑ The verdict is text (`elf-err`), and no mutant targets `ck-tiprog` or `manifest-offender`: the poisons alter registry data. ⚑ The subcommand `chirality verify` does not exist; the manifest is judged by `chirality check`, and the requirement-against-provided subtyping half is unbuilt ([[target-tomodachi]]) ⚑ **Moved here 2026-10-03** from ENFORCED on the ruling at `records/author-calls.md` line 549: `tools/test/syscall-manifest.sh` declares no mutant, and the poisons alter registry data the rule reads |

## Built — IMPLEMENTED (reached by a shipping path, no gate defends it)

| Claim | Evidence |
|---|---|
| Dependent types (Pi, value-indexed `(Pool n)`) | `lib/typing/kernel.chiral` (`v-pi` + the `t-pi` former from `lib/surface/syntax.chiral`); `lib/ports/pool.port` declares the indexed `porttype Pool` and the size-indexed `PoolR`/`PoolReadR`, imported through `lib/ports/ports.chiral` ⚑ *2026-11-08, `E276` built at `51641795`:* a type inferred under a binder takes one escape check at an inferred `let` and at a case arm, `ensure-escapes` (`lib/typing/kernel.chiral:1487-1501`), called by `infer-let3` (`:1120`) and `case-branches` (`:1534`). A value naming the `let`'s binder is refused, a refinement fact, a Pi codomain or domain and a data index alike; a level the inner context lacks is refused as `jg-esc-dangling` (`lib/typing/diag.chiral:450`), so it is never re-aimed below 0 or at the type's own binder. Phase 73 (`tools/test/let-escape.sh`) defends the check, 29/0 with five mutants each red |
| Subtyping | `lib/typing/kernel.chiral` `subtype` — conversion + universe cumulativity + the `v-refine` rules, with `subtype-into` for the refine-into-refine case (mechanism present; not applied to grant narrowing) |
| Refinement types | I64 conjunction of atoms over a **constant or a bare in-scope variable** (`v < n`), with **path-sensitivity** for both (a comparison-guarded branch learns the bound it proves — `_narrow`/`sig.narrow_hooks`); a symbolic bound collapses to a constant on instantiation (Pi re-evaluation), keeping subtyping sound; constant part sound+complete, symbolic part sound (syntactic entailment, no arithmetic between variables); only arithmetic-expression bounds (`v<n+1`) remain out. `lib/typing/refine.chiral` — `Constraint`, `entails`, `is-empty`, and the `narrow` atom-selection hook; `lib/surface/syntax.chiral` carries the `t-refine` former and `RfAtom`, whose operand is a `Term`, so shift/uses traverse it; `lib/typing/kernel.chiral` holds the `v-refine` value, `subtype`/`subtype-into`, and the case-guard path-sensitivity hook (`narrow-branch`/`narrow-side`/`ctx-narrow`). ⚑ test_refine.py, with TestPathSensitivity and TestSymbolicRefinement, is CUT (Python oracle). ⚑ *Corrected 2026-10-01: this row said no phase exercises the refinement fragment. Phase 30 refuses `jg-refine-unproved` on two literals (`tools/test/recording.sh` line 278). The other four refinement arms, the narrowing and the symbolic bounds have no fixture, and a bound at the `I64` maximum admits 0 (PRB-17). Moved here from SEEDED: the kernel reaches it on every compile.* Note also that kernel.chiral's own narrow-seam comment still says the chirality kernel `Value` has no `v-refine` form; it has one ⚑ *2026-11-08, `E275` built at `45e285fd`:* four bitwise transfer functions run on `check-against`'s refused branch (`lib/typing/kernel.chiral:1648-1680`), each giving its result the range `[0, h]` with `h >= 0` (`lib/typing/refine.chiral:169-203`): `band` needs one operand non-negative and takes the smaller ceiling among its non-negative operands, `bor` and `bxor` need both operands non-negative and smear the larger ceiling, `shr` at a literal count 1 to 63 shifts the operand's ceiling, or -1 when the operand may be negative. No inferred type changes. Phase 72 (`tools/test/refine-bits.sh`) defends them, 23/0. `+ - * / %` still move no range (GAP-23).* |
| Strict positivity of datatypes | `lib/surface/data.chiral` lines 181-515 — the E7 walk (`walk`/`walk-args`/`ctors-ok?`) over each data declaration's strongly connected component (a Tarjan scan, `scc-*`), with the per-component variance table `compute-sp` a greatest fixed point (`sp-*`), called live from `lib/module/loader.chiral` at lines 702 and 752. Verified 2026-08-31: a datatype with a negative recursive occurrence is refused, `not strictly positive` ⚑ **Demoted from ENFORCED 2026-10-01.** Nothing in `tools/` or `prog/` produced `jg-not-positive`, so no gate failed if the walk broke; a nullary mutual cycle was admitted (PRB-16). ⚑ **2026-11-08, `E7` built at `df2fb833`:** the mutual case and the `the` case are refused, and Phase 81 (`tools/test/positivity.sh`, `prog/gate-positivity.chiral`) is the gate that produces `jg-not-positive`, 35/0 with mutants MK1 to MK9 each red; Phase 12 refuses the PRB-134 fixtures at `tools/test/samples/e7_reject_positivity_the_annotation.prog` and `e7_reject_positivity_the_in_param.prog`. The claim now reads ENFORCED (`docs/definitions/bug-classes.md`, its row 83); the row's move to §Built — ENFORCED is owed, kept here so no line below moves. checker-core/CK14 (E7) and `CK16` (E79) |
| Lowering: pure fragment → tal | `lib/lowering/upper/lower.chiral` — the E16 eligibility partition (`ttype`, `eligible?`/`skip-reason`, the lowered/skipped split) plus `compile-fn`, imported by `lib/lowering/compile-back.chiral` and so live in every compile. ⚑ The 48/48 figure was a Python-era count: UNVERIFIED here, nothing in the tree measures it |
| Native backend: chirality emitter → x86-64 | `lib/lowering/x64/emit.chiral` + `lib/lowering/x64/mach.chiral` (the one conforming `Mach`; all opcode and register knowledge lives there) over the ISA-agnostic `lib/lowering/mach/emit-core.chiral`, with `lib/lowering/x64/elf.chiral` writing the static ELF — no LLVM/Cranelift, and live in every compile via `lib/lowering/compile-emit.chiral`. ⚑ tests/test_native.py is CUT (Python oracle), and the benchmark run below predates the migration and has not been re-run. Measured `docs/benchmarks/RESULTS-2026-08-01.md` (7 runs) — bare emitter within 1.0–1.5× gcc -O0; with the first opt pass (inline byte ops, const fold, immediates, pow2 sar/and, TCO) ahead of -O0 outright; with the trait-native tier (guard elision, total-call folding, CSE, lookup tables — `docs/benchmarks/TRAIT-OPTS.md`) 1.4–8.4× behind -O2 (compute-bound 1.37×), whole-series native speedup 2.9–10.2× at equal load (ratios only) |
| specialize / pregen primitive | `lib/lowering/upper/optimize.chiral` `specialize`/`specialize-raw` (partial evaluation over the typed tal IR; meaning-preserving, makes no cost claim, returns a plain `TFn`). ⚑ `lib/lowering/compile-back.chiral` has imported the module since 2026-09-05 and calls `fold` alone, so `specialize` is built and unadopted. It returned a `Checked` until 2026-09-08, when PRB-70's ruling took `lib/lowering/tal/check.chiral` out of the compiler closure |
| Inbound bridge verification | **CUT (Python oracle).** bridge.py had no chirality successor and there is no bridge module under `lib/`. `lib/lowering/tal/sys-linkage.chiral` still describes re-seating `bridge.verify` on each wrapper's return, so the inbound membrane it names has no implementation in this tree |
| Surface syntax | `lib/surface/sexp.chiral` (the reader), `lib/surface/surface.chiral` (the elaborator, `Surf` → `Core`) and `lib/surface/parse.chiral` (the top-level form dispatch and the composition manifest) — all three in the compile path via `lib/lowering/compile-front.chiral` (s-expr surface; the real surface is stage 4) |
| Sys-face syscall crossings + self-hosted arena (E21) | `lib/lowering/tal/sys.chiral`: write / read / lseek / memfd_create / ftruncate / mmap / munmap, and — since E28, contrary to this row's old parenthetical — `nb-sys-mprotect-t` and `nb-sys-close-t` too, alongside the socket, pty, poll, fork/exec and clock crossings; routed by `lib/lowering/tal/crossing-wraps.chiral` and `lib/lowering/tal/sys-linkage.chiral`. chirality sizes+maps its own anonymous file, byte-roundtrips, unmaps. ⚑ "differentially tested" meant the CPython differential, which is CUT |
| Orchestration substrate (json, http+SSE, backend iface, fsm, prapanca coordinator) | `lib/protocol/json.chiral`, `lib/protocol/http.chiral`, `prog/prapanca/backend.chiral`, `prog/prapanca/fsm.chiral`, `prog/prapanca/coordinator.chiral`; the roots under `prog/prapanca/` are swept compile-only by `tools/test/run-tests.sh` Phase 7. E51 linkage to the self-hosted sys-face is still open. ⚑ The `test_http` / `test_manas` / `test_backend*` suites are CUT (Python oracle), and so is the CPython transport they ran over. The lowering is mapped: `http-request` and `chat-open` in `lib/protocol/http.chiral` are chirality defs over the socket caps since E130 and E131, `backend-open` stays an extern in `prog/prapanca/backend.chiral` and erases to `nb-id` in `lib/lowering/tal/erase.chiral` under the E144 string carrier, and every other extern under `lib/protocol/` and `prog/prapanca/` erases or crosses. A run happened: five roots under `prog/samples/` were compiled with `bin/chirality-bin` and executed on 2026-09-02, each returning its header's success code, covering a non-streaming call, a streaming call against the live endpoint, and a hermetic refusal against a closed port. What is absent is a gate. Phase 7 of `tools/test/run-tests.sh` compiles every root in the tree and runs none, and Phase 2's test runner walks a bundled six-sample manifest in `prog/test-runner.prog` that carries nothing from the model path. Re-measured 2026-09-02 as `BA-42` in [[records/baseline-alignment]]; [[arcs/transport-arc]] holds it |

## Built — SEEDED (code exists, nothing reaches it)

| Claim | What exists / what does not | Evidence |
|---|---|---|
| Effects | ⚑ **2026-11-07: E39 built, the effect row's first build** (`9f382575` to `5fb30345`). The Pi's seat holds a row: a top field over capabilities and crossings, region entries whose binders take the `Region` kind, and row variables of kind `Row`; `(row …)` is a term head everywhere and a bare `=>` covers every region in scope where it is written (`records/author-calls.md:745`, `:747`). Order, join, `subtype` and the membrane read the row; crossing entries and removal are `enforcement/N62`'s. Gated by Phase 58, 63 rows and nine mutants, with `enforcement/N61`'s corpus recorded at `tools/test/samples/e39/corpus.tsv`. ⚑ **2026-09-30: E171 built.** The kernel refuses a `->` body applying a `=>` callee on the one-bit seat, phase 36; the text below is the state before it. ⚑ *2026-10-01: the one bit moved to ENFORCED, with E204, as the membrane row there. What stays here is the rest: the three rules below still have no caller, and the effect row is enforcement/N25.* One coarse pure/process bit at 3 judgment points, and **nothing calls those 3 points (re-measured 2026-08-31)**. They are native now, in `lib/typing/effects.chiral`, so the older reading *"in the Python oracle only"* is retired: they are in this tree and unreached. `bin/chirality-bin` compiles and RUNS a `->` def that calls an `=>` one, the crossing really happens, so the bit is carried natively and refused nowhere ([[banks/effect-and-alarm]] §5d; the gate is E171). The two-facet effect algebra (possession + exercise, edge 16) is settled on paper — [[decision-effect-facets]] — and unbuilt | `lib/typing/effects.chiral` — the E12 membrane, generalized to set-containment: `on-apply-ok`, `erased-allow`, `on-binder-ok`, plus `row-sub`/`row-join`. ⚑ Those three refusing rules have **no caller anywhere in the tree**: the module's only importers, `lib/typing/row-infer.chiral` and `lib/lowering/upper/eff-lower.chiral`, take `row-join`/`row-sub`/`mem-str` and nothing else. effects.py, the row's old answer to *where the seams live*, is CUT, so the bit is now carried and refused nowhere at all. ⚑ **E171, re-scoped 2026-08-31 against the oracle's deletion.** Its catalog row (E171 in `docs/elements/catalog.md`) was minted to port the oracle's three seams into the compiler that compiles everything. Those seams are already here and already generalized to set-containment, so what E171 owes is not the rules but the **caller**: reach `on-apply-ok`/`erased-allow`/`on-binder-ok` from `lib/typing/kernel.chiral`'s apply and binder judgments, so a `->` body cannot reach a crossing transitively. The direction is unchanged by the deletion, being fixed by P2 (no category opts out of the type) and P3 (the port-check is the type-check); blast radius, granularity against E160/E161's module-level port-set claim, and infer-vs-annotate stay open to E171's own pre-run, exactly as its row already says. ⚑ That row and the matching E171 row in `docs/elements/ledger.md` still cite scaffold/chirality/effects.py:23,38,46 and scaffold/lib/effects.chiral, deliberately un-backticked here because the hoist deleted both. The live homes are `lib/typing/effects.chiral` and `lib/typing/kernel.chiral`, whose own comments at lines 14-15, 898 and 1001 still say the seams are owed.|
| Totality | two of the three pillars built and refusing: strict positivity and case coverage ([[totality]]). The third, termination, is **wired 2026-09-02** and was SEEDED before that: `lib/typing/totality-check.chiral` translates the kernel's sixteen-constructor `Term` into the E11 classifier's six-constructor `TotTerm` (de Bruijn index to level, the curried spine unwound, `t-let`/`t-pi` kept as binders the walk can count) and `lib/lowering/compile-front.chiral` runs the gate between the load and the peel. What the classifier proves: **structural** (a case-bound field shrinks) *and* **numeric measure** (a parameter stepped toward a bound a guard proves: a constant with wraparound excluded, or a *variable* `n` with `±1` step and `n` unchanged) recursion, so `row-bytes`, every constant-guarded counting loop, and variable-bounded loops prove. It *classifies*; the enforce-by-default flip stays gated on E47 (E50 satisfied), so unprovable recursion (non-unit-symbolic/lexicographic/mutual) still type-checks unless a profile carries `(total)`. The pillar is reached by a shipping path, and Phase 4 fails when it breaks under `(total)` (corrected 2026-10-01); this row stays under SEEDED for the facets that have not moved. | Two pillars are live and refuse: positivity via `lib/surface/data.chiral` + `lib/module/loader.chiral` (`not strictly positive`) and case coverage via `lib/typing/kernel.chiral` + `lib/typing/diag.chiral` (`non-exhaustive case`). Termination is **classified and refused wherever a profile carries `(total)`**, measured 2026-09-02: `(profile p (ports halt) (target totalizer) (total))` over `(def spin (-> I64 I64) (lam (i) (spin (+ i 1))))` fails `chirality check` with `profile (total): def spin not proven total: no argument position decreases in every recursive call ...`, and the same source with the clause dropped checks OK. Scope is the whole composite, which [[totality]]'s profile-gate section settles. ⚑ **The def count below predates 2026-09-03 and was taken against a different compiler source.** `40e8726` changed `lib/lowering/upper/lower.chiral`, which is inside `prog/compiler.prog`'s closure, and nothing here re-ran the classifier over it. Over `prog/compiler.prog`'s own 1,469 defs the classifier proved all but 40 **as measured 2026-09-02**: index-walking `Str`/`Bytes` loops in `lib/prelude/string.chiral` and `lib/surface/sexp.chiral`, merge sort's two-list measure in `lib/prelude/list.chiral`, `conv` in `lib/typing/kernel.chiral`, and the machine-code emitters under `lib/lowering/`. So a `(total)` profile over any closure containing `lib/prelude/string.chiral` is refused today, and the first holdout it names is `su-pad-go`. `prog/demo/verify-total.chiral` is the demo (its own header still invokes the retired `python3 -m chirality verify`); `tools/test/profile-target.sh` gates the clause's *parse* and no phase gates its proof. ⚑ *Corrected 2026-10-01: Phase 4 refuses an unproven definition under `(total)` (`tools/test/profile-target.sh` line 108), and `total-clause-dead` (`:259`) is its mutant, so termination under the clause is ENFORCED. The verdict is text, `tot-holdout`, with no `Judg` arm.* test_kernel.py's TestTermination and TestTotalityProfile are CUT (Python oracle)|
| tal floor: independent checker + trusted-drop interpreter | ⚑ **Moved from IMPLEMENTED 2026-10-01.** Its own evidence says neither half is on the compile path, which is this rung. The checker is gated on its own fixtures by `tools/test/tal-check.sh`, `21 ok, 0 FAIL`, which no phase dispatches. The interpreter's `eval-prim` returns 0 for `=i`, `<i` and `<=i` (`lib/lowering/tal/eval.chiral` lines 86-95). enforcement/N8 and `N13` | `lib/lowering/tal/check.chiral` (the checker, a threaded register-file Gamma, verdict as a value) + `lib/lowering/tal/eval.chiral` (the fuel-bounded reference interpreter), over the one shared IR `lib/lowering/tal/ssa.chiral`. ⚑ Neither is on the compile path: nothing imports `lib/lowering/tal/eval.chiral`, and `lib/lowering/tal/check.chiral` is imported by `prog/optimizer-census.prog` and `tools/test/tal-check.sh`, with `lib/lowering/upper/optimize.chiral` in the closure and calling it no longer, and by `lib/lowering/upper/eff-lower.chiral` (reached only from `lib/module/sig-driver.chiral`, whose Phase 8 is not ported). tests/test_tal.py is CUT (Python oracle). **Two things changed 2026-09-03.** The checker's two defects are repaired (`ddfbc27`: `targs=?` in `tal-ty=?`'s `tt-data` arm, and `ck-scrut-dn` in `ck-term`'s case arm) and **gated by Phase 22, `tools/test/tal-check.sh`**, 16 hand-built TFns with 9 REJECT rows and 3 live mutants, run directly because it carries no `run_phase` line. And the module is **importable beside the compiler** (`5b4fb71`: eleven colliding top-level names prefixed `tck-`), which removes the reason the EN-08 probe had to fold a copy of it. `records/enforcement-arc.md` EN-08 through EN-16 |
| Memory discipline as a profile choice | ⚑ **Moved from IMPLEMENTED 2026-10-01.** The `(memory linear)` / `(memory region)` clause is parsed, judged and gated by Phase 4, and the disciplines it names reach nothing: `lib/memory/mem-linear.chiral` and `lib/memory/mem-region.chiral` have no importer. memory-discipline/M6 | `lib/memory/mem-linear.chiral`, `lib/memory/mem-region.chiral`; the `(memory linear)` / `(memory region)` profile clause is parsed and judged in `lib/surface/parse.chiral` and gated by `tools/test/profile-target.sh` (Phase 4), which pins both the accepts and the refusal of an unknown discipline. ⚑ tests/test_memory.py is CUT (Python oracle) |
| Floor agreement of the arithmetic prims | ⚑ **Demoted from ENFORCED 2026-10-01.** The reference machine is reached by nothing, and the collapse fails for comparisons: `eval-prim` returns 0 for `=i`, `<i` and `<=i` (`lib/lowering/tal/eval.chiral` lines 86-95) where `fold-cmp` (`lib/lowering/upper/optimize.chiral` line 68) folds them. enforcement/N13, `N24`; the `eval-prim` repair is unrostered ([[bug-classes]], executors disagree on a value) | `lib/lowering/upper/optimize.chiral` `fold-prim`/`fold-cmp` and `lib/lowering/tal/eval.chiral` `eval-prim` both compute on chirality's own I64 `+ - * / %`, so the constant folder and the reference machine cannot disagree by construction; see [[floor-agreement]]. ⚑ The collapse is now at the *primitive*, not at an import — the two are separate dispatch chains over one set of prims, and test_optimize.py / test_native.py, which pinned the agreement, are CUT (Python oracle) |
| Keccak-p[1600, nr], step 1 of 5 (E205) | ⚑ **Added 2026-10-03.** The two public-constant generators are built: `rho-off`, ρ's offset of a lane from its generating formula, and `rc-bit`, one output bit of ι's LFSR, each a total function over a refined finite domain and returning `I64`. The only importer is the gate's fixture, which is this rung. Gated by Phase 38, `tools/test/keccak-p.sh`: the 25 offsets and the 24 constants against the pin `KECCAKIV1600`, with three mutants run and killed. The state, the five steps, the round and the permutation are steps 2 to 5 of `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md` and unbuilt. They wait on the `Bits n` family, which no arc rosters (`records/author-calls.md` line 626), and on the rotate's owner (line 668) | `lib/crypto/keccak-p.chiral`, outside the compiler's closure (the gate's row C1 counts no `crypto/` module in it). Phase 38 reads both tables from the pin after checking the pin's sha256 against its `.meta`, so neither the module nor the gate transcribes a table. Its mutants: the origin's offset made 32 reddens the offset row alone, the origin's offset made 1 reddens the offset row and the distinctness row, and the LFSR read at `t + 1` reddens the constants row alone. Who evaluates the two functions, a compiler pass or the module, is `records/author-calls.md` line 629 and unruled. Until it is ruled the module evaluates them at run time |
| Broker | spawn / teardown / link-at-load only; grant / revoke / audit not built | Spawn and teardown: `lib/runtime/proc.chiral` (E33 `proc-spawn`, one return with a linear `Reap` obligation) and `lib/runtime/supervisor.chiral` (E42 supervised loop). Link-at-load: `load-extern`/`load-extern-linear` in `lib/module/loader.chiral`, with the crossing→wrapper table in `lib/lowering/tal/crossing-wraps.chiral`. grant / revoke / audit: no code |
| Staging | `spawn` + link-at-load, ad hoc; the binding-time *modality* is designed | The same two sites as Broker: `lib/runtime/proc.chiral` and `load-extern` in `lib/module/loader.chiral`. Nothing represents binding time in a type |
| Secret custody (first slice of [[modules-custody]]) | **type-level** discipline only: opaque linear `Secret`, single greppable guarded exit. It **type-checks and does not lower**, so it never reaches the stage where a referent would be missing. Measured 2026-09-23: `bin/chirality compile` over a root whose entry reaches a `Secret`-typed extern refuses at `compile-main: extern does not lower: secret-seal`, and two independent gates produce that refusal. The carrier gate classifies no porttype named `Secret`, so `term->ntalty` answers `(none)` and `prim->n` drops all three externs, at lines 37-45 and 326-333 of `lib/lowering/compile-front.chiral`. The routing gate is the crossing table, whose 44 rows at lines 14-57 of `lib/lowering/tal/crossing-wraps.chiral` hold no entry for `secret-seal`, `secret-reveal` or `secret-wipe`. [[arcs/custody-executes-arc]] carries the work as `CU1` through `CU7`. Host-copy hygiene partial (`secret-reveal` returns immutable `bytes` it cannot zero); memory custody absent. Redundancy / datum-policy not built | `lib/capability/secret.chiral` — `porttype Secret` with `secret-seal` / `secret-reveal` / `secret-wipe` and the `send-revealed` legal path; `prog/demo/passman-min.chiral` type-checks under `chirality check` (verified 2026-08-31). ⚑ The impl_ports.py referent is CUT and none of the three externs appears in `lib/lowering/tal/crossing-wraps.chiral`, so the discipline is checkable but nothing executes it. test_secret.py is CUT; `tools/test/samples/e170_reject_secret_leak.prog` is a fixture with no runner — Phase 12 is not ported|
| **preserve-check** *(demoted from ENFORCED 2026-08-31: built, unadopted)* (lowering *and* optimizer re-check at the floor) | The floor judgment exists, is repaired as of 2026-09-03, and is gated on its own fixtures. ⚑ **The check is still unwired**: the shipping compile reaches `ck-prog` nowhere. That is the enforcement arc's requirement 2 and it stays open | `lib/lowering/tal/check.chiral` is the independent floor judgment (`ck-fn`/`ck-prog`) and `lib/lowering/upper/optimize.chiral` `re-check` is the one caller — its `chk-ok` cannot be formed without it. `lib/lowering/upper/lower.chiral` does not import `lib/lowering/tal/check.chiral` and calls no `ck-fn`; nothing in `lib/` or `prog/` imports `lib/lowering/upper/optimize.chiral` at all. test_optimize.py is CUT (Python oracle). ⚑ **Two changes on 2026-09-03 move the module and wire nothing.** `ddfbc27` repaired the checker's two defects, gated by `tools/test/tal-check.sh` (Phase 22, unregistered, run directly), and `5b4fb71` made the module importable beside the compiler. Wiring stays blocked on four `$apply` dispatchers whose tal types disagree across the ground-versus-data boundary, which is an author call: `records/enforcement-arc.md` EN-15, with EN-14 recording the probe's `1,477 of 1,481` and flagging that no compile produces that figure. ⚑ *2026-10-01: three of those claims moved. `lib/lowering/compile-back.chiral` line 16 imports `optimize` and calls `fold` alone, and its `re-check` was cut 2026-09-08 when PRB-70 ruled the checker stays outside the closure. The dispatcher blocker is gone (E185, built). The route left is a separate checker process on every compile, the draft [[decisions/decision-floor-check-per-compile]], carried by enforcement/N8.* |

## DESIGNED — docs only, no code

Region types · capability types · the graded/cost kernel beyond 0/1/ω (decision
settled, unbuilt) · reflect-typed and the reflective floor (edge 5) · **port
revocation** · **permission attenuation / grants / delegate** (only *Move*, i.e.
linearity, is built) · redundancy / datum-policy of [[modules-custody]] (its
type-level custody-split slice is now SEEDED — secret custody, above) ·
information-flow / taint / constant-time (the "blocking
trio" of [[modules-security]]) · adhikara (the capability protocol the broker
chapter rests on) · the bridges evidence-half (attestation, isolation-enforce,
freshness-verify, audit-reconcile, reflect-raw) · cheri-floor · bootstrap-floor ·
`runtime` *as specified* (critical sections, register-root custody, scheduler —
what `lib/runtime/` actually holds is `poll.chiral`, `proc.chiral` and
`supervisor.chiral`: a coarse-`=>` supervised loop, a process face, a poll face.
The rung-2 halves have no rung-1 referent and `supervisor.chiral` says so) ·
arithmetic-expression
refinement bounds (`v<n+1` — bare-variable bounds are SEEDED above; the pool offset is compile-time checked via `mem-put-checked`).
| W^X loader *(demoted from IMPLEMENTED 2026-08-31: the built path emits RWX)* | ⚑ **NOT HELD in the built path.** `lib/lowering/x64/elf.chiral` emits **one RWX** `PT_LOAD` — its own comment says "RWX (PF_R + PF_W + PF_X = 7), not RX" because the bump-pointer cells live in the image, and names the split as "the named W^X follow-on"; `readelf -l` on the committed `bin/chirality-bin` reports a single RWE segment (verified 2026-08-31). The map-RW → write → `mprotect` R+X host JIT loader this row described was native.py, CUT (Python oracle). `lib/lowering/tal/sys.chiral` `nb-sys-mprotect-t` exists but the arena uses it for PROT_NONE → RW commit, not for W→X separation |

## Sharpest designed-vs-real gaps

1. **The security surface is nearly vapor in code.** [[modules-security]] reads
   present-tense with no line in the scaffold; [[modules-custody]] now has its
   *first* line — secret custody (SEEDED, type-level only) — but its
   redundancy/datum-policy bulk is still vapor. constant-time is even named "the
   first customer of preserve-check" — yet preserve-check is built and
   constant-time is not wired to it.
2. **[[permission-model]] claims the work is done.** "Everything that does the
   work already exists" is false against the scaffold: of the four grant
   operations only *Move* exists; capability ports, grants, and the sidehand do
   not.
3. **Cost is settled-on-paper, unbuilt.** `lib/typing/qtt.chiral` still carries
   only 0/1/ω; the typed-cost thesis has no grade structure yet.
4. **Totality classifies and gates only under an opt-in clause.** Positivity and
   coverage refuse live. Termination was **wired 2026-09-02**:
   `lib/typing/totality-check.chiral` imports the E11 classifier
   (`lib/typing/totality.chiral`) and `lib/lowering/compile-front.chiral` runs
   the gate, so a `(total)` profile over an unguarded self-call is refused. The
   gap that remains is the default: without that clause the classifier's verdict
   changes nothing and the enforce-by-default flip stays gated on E47. ⚑ *This
   said no phase fails when the classifier breaks; Phase 4 does, under the
   clause, corrected 2026-10-01.* The
   2026-08-31 reading, that the classifier was imported by nothing, is retired.
5. **The `runtime` note describes a different artifact than the built
   `lib/runtime/`.**

## Stale claims fixed / flagged

- [[decision-backend]] "there is no backend yet" — **fixed**: a native x86-64
  emitter now exists, and as of 2026-08-01 is measured across four runs —
  bare, within 1.0–1.5× of gcc -O0; after the first optimization pass
  (inline byte ops, const folding, immediates, Euclidean pow2 sar/and,
  tail-call elimination) ahead of -O0 outright; the trait-native tier
  (guard elision, totality-licensed comptime, CSE, dense-tag tables)
  closed to 1.4–8.4× behind -O2 (compute-bound 1.37× after magic-multiply
  division), whole-series native speedup 2.9–10.2× at equal load
  (cross-side ratios only) — `docs/benchmarks/RESULTS-2026-08-01.md`.
- [[decision-backend]] / [[modules-lowering]] named **LLVM or Cranelift** as the
  codegen library while the scaffold hand-emits x86-64 from chirality with neither —
  **reconciled 2026-07-22** (decision-backend's dated reconciliation; DECISION-DOCKET
  D2): the built Mach path supersedes; no codegen library in the trusted path.

## Maintenance

This ledger is the status source of truth; the design notes carry a one-line
status banner pointing here rather than restating status inline. Update a rung
here when it changes, and keep the sharpest-gaps list honest — a claim that
climbs from DESIGNED to SEEDED is progress worth recording, and a claim that
silently stays DESIGNED while its note reads as shipped is the exact failure this
ledger exists to prevent.
