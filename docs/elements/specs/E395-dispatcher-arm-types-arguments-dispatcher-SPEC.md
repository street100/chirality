---
element: E395
slug: dispatcher-arm-types-arguments-dispatcher
title: **A dispatcher arm types the arguments its dispatcher supplies**
design: arcs/parts/lowering-and-emit-LE83.md
status: audited
updated: 2026-11-22
---

# E395 SPEC: **A dispatcher arm types the arguments its dispatcher supplies**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE83.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `af58f7fd`, 2026-11-22. `git log f311bb68..HEAD -- lib/ prog/compiler.prog
prog/gate-closure-dispatch.chiral tools/test/closure-dispatch.sh tools/test/samples/` is
empty, so every `lib/` and gate line the design cites stands, and so do the design's and the
DESIGN audit's measurements (`records/probes/session-5ac3cc62-le83.tar.xz`,
`session-5ac3cc62-le83-audit.tar.xz`). `run-tests.sh` is read as `git show HEAD:`. The working
tree holds other lanes' uncommitted files; none is cited. Audited at `e8ef5ae8`: the same
`git log` from `af58f7fd` is empty. The audit's runs, the same scratch trees rebuilt with
the same scripts (`e395` reproduced sha256 prefix `40c4fcc084d1f5e6`), are archived as
`records/probes/session-5ac3cc62-e395-audit.tar.xz`.

This element builds on `E384`'s promoted tree (`docs/elements/specs/E384-every-arrow-typed-head-applies-SPEC.md`,
audited), so every cite below gives the line at `HEAD` and the line after `E384`'s step 2.
The `E384` column was read off a scratch tree built by that SPEC audit's own script
(`apply.py` in `records/probes/session-5ac3cc62-e384-audit.tar.xz`) over `HEAD`'s `lib/`.
MEASURED below names a run of this SPEC, each job through `tools/contain/contain.sh`, one at
a time, under the session scratchpad's `e395-spec/`. Its scripts, sources and logs are
archived there as `session-5ac3cc62-e395-spec.tar.xz`, which goes to `records/probes/` under
that name.

## 1. Deliverable

- **After this runs:** `u-tl` types every binder of a dispatcher arm at the site's own
  domain, supplied as well as stored, so an arrow a closure received through `$applyn` and
  applies in its own body is rewritten to `$applyn<n>`, as the same application in its def
  is. Phase 57's R16 (`e256_dispatch_args`, d4) runs to exit 45, and all six C6b roots of
  the 2026-11-22 inventory lower in one round with no skip record.
- **Chosen shape:** Shape A, the site's domain at every position
  (`lowering-and-emit-LE83.md:313-322`, decisions 1 to 4 at `:370-373`). Not re-argued.
- **What lands, by file:**
  - `lib/lowering/upper/closconv.chiral`: `u-tl` loses its stored-count parameter and
    answers the domain at every position; its one call in `u-arm`; three comments. The
    exact-arm exclusion at `n > 1`, which this change leaves no input to reach, goes:
    `u-in?` reads no exclusion, and `ex` leaves `u-in?`, `u-arms` and `u-apply-body`;
    the exclusion comment says why.
  - `lib/lowering/upper/closconv-driver.chiral`: `ex` leaves `u-globs` and its call in
    `synth-fams`.
  - `tools/test/samples/e395_apply_two.prog`, `e395_data_arg.prog`, `e395_own_site.prog`
    (new).
  - `tools/test/samples/e256_unreached_arm.prog`, `e256_lam_names_refused.prog`,
    `e256_through_disp.prog`, `e256_shared.prog`: `use41` calls `sh`; headers.
    `e256_dispatch_args.prog` and `e256_exact_out.prog`: headers.
  - `prog/gate-closure-dispatch.chiral`, `tools/test/closure-dispatch.sh`: R16 re-pinned,
    R15, R22, R25, R26 re-pointed, R27 and M13 retired, rows R36 to R39, mutant M20, M10's
    needle without `ex`, every pin re-measured once over `E384` and this element.
  - `tools/test/run-tests.sh:413`: Phase 57's title names `E395`.
  - `records/lowering-and-emit.md`: one row appended. `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md`:
    four ⚑ notes.
- **Non-goals:**
  - An application inside an arm above `M`: `E384`'s (`LE79` decision 2).
  - A domain `ty-of` cannot read as an arrow, a type variable or a global name: `E327`
    (`lowering-and-emit/LE62`).
  - An arrow capture of a supplied argument inside an arm: refused by `captys-ok` as an
    `E256` non-goal; `E387` lifts a literal that captures an arrow.
  - Shape C's one-copy-per-body code size (design decision 5).
  - The exclusion records themselves, `ex-site` at `n = 1` and the rounds: `LE88`'s.

## 2. What the code forces

| target (`HEAD` line, after `E384`) | the design assumed | the file admits | verdict |
|---|---|---|---|
| `u-tl` (`closconv.chiral:1381-1387`, `:1384-1390`) | `u-tl` answers `(cnth doms q)` at every position; `t` dropped or kept (design §6 size) | the body is one `cons` over a stored test (`:1386`); `t` is read there alone; `u-tl` has one caller, `u-arm` (`:1439`, `:1442`), and `grep` finds no other in `lib/`, `prog/` or `tools/` | **constrains**: `t` is dropped, the declaration becomes `(-> I64 I64 (List Core) (List (Maybe Core)))`, and the call reads `(u-tl 0 m (dspec-doms ds))`. A parameter no line reads states nothing. The design's patch kept `t`; the dropped form was built and measured here (below) |
| the supplied-position mutant (design §6, "u-tl's supplied positions back to none") | one edit restores today's context | with `t` gone the body cannot tell stored from supplied. `cnth` answers `none` past a list's end (`:1367-1368`, `:1370-1371`) and `ctx-onto` appends two contexts (`:1019-1020`, `:1023-1024`), both in scope at `u-arm` | **constrains**: M20 edits the call alone, `(u-tl 0 m (dspec-doms ds))` to `(ctx-onto (u-tl 0 (- m t) nil) (u-tl 0 t (dspec-doms ds)))`: `r = m - t` unknowns, innermost first, then the `t` stored domains, today's list exactly. MEASURED: over step 1's `u-tl` change alone, every fixture's ELF under M20 is byte-identical to the `E384` compiler's. Over step 1 as planned, the exclusion deleted, M20 restores today's context and not the exclusion, so it matches `E384` except where `E384` took an exact arm out: `e256_exact_out` and the audit's `p1_church`, `p1b_church3`, `p2_family` refuse at `#(applyn:n)`, `higher-order application` (audit archive, `run5`). No Phase 57 row reads those, so M20's red set is unmoved |
| the comments naming the stored limit (`:1058-1062`, `:1062-1066`; `:1355-1356`, `:1358-1359`; `:1381-1383`, `:1384-1386`) | `u-tl`'s comment rewritten (design §6) | `arm-body`'s comment says closure dispatch passes "a stored argument's domain" and that "the per-family path passes nil", a path with no caller left (`arm-body` has one caller, `:1439`); `site-dspecs`' says a stored argument is typed "in the arm's rewrite context" | **constrains**: all three rewritten in step 1, in about their own line counts |
| `rw-app-disp`'s variable branch (`:1250-1263`, `:1253-1266`) | a typed `c-var` head with at least `n` domains goes to `$applyn<n>` | `E384` makes its scrutinee `app-head-x` and its type `head-ty` (E384 SPEC §3 step 2), which answers `ty-of` of the stripped head and falls back to the annotation; `ty-of`'s `c-var` arm reads the context entry `u-tl` fills | **agrees**: measured on the `E384` tree with this change, every C6b fixture dispatches |
| `is-arrow` (`:336-337`, unmoved) | a domain reads as an arrow only as a `c-pi` term | as stated | **agrees**: a type-variable domain stays unrewritten, as today |
| the exact-arm exclusion (comment `:1443-1446`, `ex-find` `:1447-1449`, `u-in?` `:1450-1453`, `u-arms` `:1454-1457`, `u-apply-body` `:1461-1462`; after `E384` `:1446-1449`, `:1450-1452`, `:1453-1456`, `:1457-1460`, `:1464-1465`; `u-globs` and its call, `closconv-driver.chiral:245-248`, `:257`, after `E384` `:259`) | R27 retires unless a cause takes an exact arm out while the site's `$applyn1` arms lower (decision 4) | `arm-body`'s arguments after this change carry neither `t` nor `n`, so every arm of a site that runs the body, the exact arm and the `$applyn1` arm at `t = m - 1` alike, rewrites the same term; they differ by `remap` and by binder lowering types, a dispatcher word against a stored field's type. MEASURED: M13 (`ex-find` matching any `n`) over the `u-tl` change compiles all 46 fixtures to the unmutated bytes; the audit's `p_str2` (a `Str` domain read off the dispatcher word in the exact arm) and `p_data2` (a `Maybe` scrutinized and passed on) separate nothing either. The branch is reached only by breaking another invariant: under M10, which drops the `t > 0` arms, it turns R28's refusal into a wrong value, 11 | **constrains**: the branch is dead, not short of a fixture, and step 1 deletes it: `u-in?` reads no exclusion and `ex` leaves the four signatures that carried it only for `u-in?`, as `t` leaves `u-tl`. MEASURED (audit, `del2`): C1 == C2 (sha256 prefix `849d5bcd19236fdf`), its output on the step 1 compiler blob identical to step 1's, and all 52 fixtures and probes identical to step 1 without the deletion. R27 retires and M13 with it, since the judge fails a mutant whose red set is empty (`gate-closure-dispatch.chiral:416`) |
| R16 (`gate-closure-dispatch.chiral:188-189`) | flips to exit 45 | kind 1, the cause segment; `gcd-pass?` reads kind 0 by `str-eq` (`:223-226`) | **agrees**: kind 0, `exit 45` |
| R15, R22, R25, R26 (`:186`, `:196`, `:202`, `:204`) and their fixtures | `use41` calls `sh`, R24's callee (decision 4) | the audit's `r15b`, `r22b`, `r25b`, `r26b` import `samples/e315/e256-callee-sh`; Phase 57's fixture contract says the fixtures import "only prelude/prelude, prelude/list and ports/stdio" (`closure-dispatch.sh:12-15`), already untrue of R24's `e256_callee_fails.prog:4`, and `E384` widens it to modules under `prelude/` | **constrains**: the sentence names `prog/samples/e315/`, which no mutant edits. MEASURED: on the `E384` tree with this change the four exit 3, 3, 4, 45, byte-identical to `HEAD`'s binary, and `E384`'s skip probe reads `use41 \| callee \| sh` in each |
| `sh` as the standing cause (`prog/samples/e315/e256-callee-sh.chiral:10`) | stands while `E323` and `E390` are unbuilt (decision 4) | both are `design` in `docs/elements/ledger.md:576`, `:643`. `E323`'s SPEC eta-expands `sh` and moves R17, R24 and R28 to `prog/samples/e323/` callees whose `sh` fails on a let-headed call, `higher-order application` (E323 SPEC `:113-114`, `:118-125`, `:390-408`). On the `E384` binary `use41` stays out by its own C6b record whatever `sh` does (the SPEC's `r15b` probe: `use41 \| callee \| #(applyn:1)`), and R15's exit is 3 either way, since compile-main never reaches `use41` | **constrains**: step 0 records whether either is built. If one is, whether `use41` still stays out is read on step 1's build, by `E384`'s skip probe, and the four rows re-point at a callee whose cause stands there, or retire under `LE88` if none does |
| Phase 57 after `E384` (E384 SPEC §3 step 3) | `E395` takes the next ids (E384 SPEC §2, the ids row) | `E384` adds R30 to R35, M16 to M19, the skip probe `prog/e384-skips.prog` as `skp <label>` lines, kind 3 rows read whole, `gcd-skp-obs` | **constrains**: rows R36 to R39 and mutant M20. R39 is a kind 3 row on `E384`'s probe, which the front end resolves over each mutant's `lib/`, so M20 reaches it |
| `E344`'s mutant subset (E344 SPEC `:456-457`, audited, unbuilt) | not named by the design | the subset holds `tools/test/samples/e256_exact_out.prog` as its round-two root. MEASURED: `E384`'s skip probe over it reads `#(applyn:3)`, `ap3f`, `compile-main` on the `E384` tree and `end` alone with this change, so it compiles in round one | **constrains**: the fixture stays in the tree with its header narrowed, since `E344` reads it; `E344`'s SPEC owes a revisit with this element as trigger (§5). The re-pointed `e256_unreached_arm` compiles in round two (the audit's `census-repoint.log`) |
| siblings on the same lines | `E384` first; `E390`, `E387` independent (design §5) | `E387`'s ledger check amends R22's text to the named chain (`lowering-and-emit-LE82.md:560`); `E371` re-pins M10 at its build and reads "R15 to R29 unchanged" (E371 SPEC `:73`); `E323` re-pins M6, M7, M9, M10, M12, M14; `E375` touches `CState`, which `u-tl` never reads | **constrains**: each lands one at a time and re-measures every pin on its base; R22's text here is what `E387` amends |
| the build rule (`docs/definitions/working-discipline.md:19-47`) | C1 == C2 (design, without `E384`) | MEASURED below over `E384`'s tree | **agrees**: expected C1 == C2; C2 == C3 also reports a correct build; the stop is `C4` |

- **Constraints carried into §3:**
  - `u-tl` without `t`; its call; three comments.
  - The exact-arm exclusion deleted, `ex` out of `u-in?`, `u-arms`, `u-apply-body`,
    `u-globs`: a second `lib/` file the design's size (one file) did not name. M10's
    needle follows.
  - M20 at the call, through `ctx-onto`; M13 and R27 retire.
  - The four re-pointed fixtures import `samples/e315/e256-callee-sh`; the contract
    sentence names it.
  - Step 0 branches on `E323` or `E390` built, read on step 1's build.
  - R36 to R39, M20; R39 on `E384`'s skip probe. R37's fixture shares Maybe's constructor
    names, so its arm's case types only from the context (§2, Measured here).
  - `e256_exact_out.prog` stays; `E344` owes a revisit.
- **Refusals:** none. `status: draft`.

### Lines `E384` moves

| file | cited here | at `HEAD` | after `E384` | basis |
|---|---|---|---|---|
| `closconv.chiral` | `is-arrow` | 336 | 336 | above every `E384` edit |
| | `ctx-onto`, `arm-ctx-tl` | 1019-1022 | 1023-1026 | `+1` at `st-add-ho`'s declaration, `+3` for `app-head-x` and `head-ty` |
| | `arm-body`'s comment and def | 1055-1080 | 1059-1084 | the same |
| | `rw-app-disp` | 1250-1263 | 1253-1266 | `+4`, then `-1` for `u-akey`'s declaration moved out of `:1218` |
| | `site-dspecs` and its comment | 1353-1362 | 1356-1365 | `+3` |
| | `cnth` | 1367-1368 | 1370-1371 | `+3` |
| | `u-tl` and its comment | 1381-1387 | 1384-1390 | `+3` |
| | `u-arm`'s call | 1439 | 1442 | `+3` |
| | the exclusion comment, `ex-find`, `u-in?`, `u-arms` | 1443-1457 | 1446-1460 | `+3` |
| | `u-apply-body` | 1461-1462 | 1464-1465 | `+3` |
| `closconv-driver.chiral` | `u-globs` | 245-248 | 245-248 | above every `E384` edit |
| | `synth-fams`' call of `u-globs` | 257 | 259 | `+2` for `u-maxho` |
| `gate-closure-dispatch.chiral` | header row list, M0 | 30-48 | rewritten by `E384` | E384 SPEC §3 step 3, "The header (`:30-50`)" |
| | rows R15 to R29 | 186-212 | unmoved text, R30 to R35 after R29 | E384 adds rows, edits R18 only |
| | `gcd-pinned`, `gcd-what`, `gcd-mut-names`, M0's label | 363-450 | every pin re-measured, M16 to M19 added | E384 SPEC §3 step 3 |
| `closure-dispatch.sh` | header contract, mutant count | 12-15, 23 | "modules under prelude/", "the nineteen mutants" | E384 SPEC §3 step 3 |
| | fixture loop | 97-102 | `e384_*` and `e364` added | the same |
| | M10, M13 | 148, 151 | 148, 151, M16 to M19 after M15 | the same |

The `E384` column for `lib/` is the scratch build's; for the gate it is `E384`'s text as
specified, since that file is not yet written. Step 0 re-reads every anchor by its text on
the promoted tree. `E390`, `E387` and `E375`, if any lands first, move them again.

### Measured here

MEASURED. Three scratch trees from `HEAD`'s `lib/`: `E384` (the E384 audit's `apply.py`),
`E395` (`E384` plus step 1 as §3 writes it, comments included), and three mutants over
`E395`: M20 (above), M13 (`gate-closure-dispatch` M13's edit) and MB (every binder typed
`(c-tcon lbl-clo nil)`, Shape B without its new branch). Each compiler was built from
`prog/compiler.prog` by `bin/chirality-bin` in 2 to 3 s, 626 MB peak, each 2,183,551 B.

- **The build rule.** `cc-e395` over its own blob reproduced itself byte for byte:
  C1 == C2, sha256 prefix `40c4fcc084d1f5e6`.
- **The compiler's own code.** `cc-e384` and `cc-e395` compile `E384`'s compiler blob to
  identical bytes, so the compiler's own dispatchers do not move, as the design measured
  without `E384` (design §2, `disp-dump`).
- **Fixtures**, 46 sources compiled by each compiler and run where they emitted, 65 MB
  peak:

| fixture | row | `HEAD` binary | `E384` | `E384` + this | M20 | MB |
|---|---|---|---|---|---|---|
| `e256_dispatch_args` | R16 | refused | refused, `reference stays upper: use41` | **exit 45** | refused | refused |
| `e395_apply_two` | R36 | refused, `reference stays upper: use2` | the same | **exit 38** | refused | refused |
| `e395_data_arg` as drafted (a `Maybe I64`) | | exit 42 | exit 42 | exit 42, same bytes | exit 42 | exit 42 |
| `e395_data_arg` as audited (the audit's `p_r37c`, a `Pick` sharing Maybe's names) | R37 | refused, `reference stays upper: hp` | the same | **exit 42** | refused | refused |
| `e395_own_site` (the audit's `p4_self1`) | R38 | refused, `ap1` | the same | **exit 13** | refused | refused |
| `e256_foldl` | R14 | exit 13 | exit 13 | exit 13, other bytes (compose's exact arm in the sum) | `E384`'s bytes | refused |
| `e256_exact_out` | R27 | exit 25 | exit 25 | exit 25, other bytes | `E384`'s bytes | refused |
| `r15b`, `r22b`, `r25b`, `r26b` | R15, R22, R25, R26 re-pointed | 3, 3, 4, 45 | the same bytes | the same bytes | the same bytes | the same bytes |
| `e256_unreached_arm`, `e256_lam_names_refused`, `e256_through_disp`, `e256_shared` as at `HEAD` | | 3, 3, 4, 45 | the same bytes | the same exits, other bytes | `E384`'s bytes | `E384`'s bytes |
| `p1_church`, `p1b_church3`, `p2_family`, `p3_lit` (the audit's) | | 4, 16, 19, refused | the same | 4, 16, 19, **42** | `E384`'s | three refused |

  The other 21 Phase 57 fixtures, `e364` and the five `e384_*` fixtures compile to the same
  bytes under `E384` and under `E384` with this change. M20 matches `E384` on all 46; M13
  matches the unmutated `E395` compiler on all 46. These columns are the `u-tl` change
  alone; the audit's `del2` adds step 1's deletion and matches the `E384` + this column on
  all of them (§2, the exclusion row).
- **The skip probe** (`E384`'s, resolved over each tree's `lib/`, built by
  `bin/chirality-bin`, 296 MB peak), one round, no exclusions: over the six C6b roots as
  they stand at `HEAD` it reads `end` alone on the `E395` tree. On the `E384` tree and
  under M20 it reads, for `e256_foldl`, `#(applyn:3) | extern | higher-order application`,
  and for the other five a `#(applyn:1) | extern | higher-order application` record with
  six to eight callee cascades under it. Over `r15b` and `r22b` on the `E395` tree it
  reads `sh | extern | body is not a lambda chain`, then `#(applyn:1) | callee | sh` and
  `use41 | callee | sh`.

The drafted R37 was byte-identical in every column, and so was a probe whose arm
scrutinizes a type declaring Maybe's constructor names in reversed order (`tie_rev`, exit
42 under every compiler), so no mutant reddened it. The reason is `arm-dn`
(`closconv.chiral:1541-1546`): with the scrutinee untyped it falls back to the one loaded
type declaring every arm's constructor, which for a `Maybe` is `Maybe`, so the context
entry is never read; and a `Maybe I64`'s field is no arrow, so a wrong type would move
nothing either. The audit re-aimed R37 where the entry is read: `Pick` declares `some (f
(-> I64 I64))` and `none`, so two loaded types survive, `arm-dn` picks by the scrutinee's
type alone, and only a typed scrutinee types `f`, whose application then routes through
`$applyn1`. Measured (audit, `run2`): refused on `HEAD`'s binary, on `E384` and under M20,
`hp: its arm does not lower: higher-order application`; exit 42 on `E395`. MB refuses it
too, which is the design's case against Shape B (Shape B, Forbids, `:285-288`) measured.
The same fixture with a constructor no other type declares (`p_box`) exits 42 under every
compiler, so the shared names are what make the row turn on the context. A program
loading `Pick` cannot also build a `Maybe` (`tie_mb`: `some checked against a different
data type` at load), so the row holds `Pick` alone.

### Prior art

- **Reynolds**, FD-18 (`records/findings.md:182`): every application of a FUNVAL member is
  replaced by `apply`, the applications in `apply`'s own branches included
  (REYNOLDS:638-639). The arm body is one of those branches.
- **OCaml**, FD-149 (`records/findings.md:4984`): `caml_applyN` calls the callee's body
  compiled under its own parameter types (OCAMLCMMH:1724-1731). The arm here rewrites under
  the site's telescope, the same types.
- No outside claim is new here. The design's queries over `records/findings.md` (`dispatcher
  argument`, `supplied argument`, `apply is recursive`) found no row on how an inlined arm
  types its parameters, and none is owed.

## 3. Change plan (ordered, commit-sized)

Steps 1 and 2 land in one commit: step 1's binary turns R16 red until step 2 re-pins it.
A ledger 1 payment, if step 0 finds the ledger, rides that commit (step 3). Every run goes
through `tools/contain/contain.sh`, `ulimit -s unlimited`, one heavy job at a time. A
compiler build here is 2 to 3 s at 626 MB, so a mutant build is not a heavy step.

### Step 0: preflight
- **Target:** the tree, read only.
- **Change:**
  - Confirm `E384` built and promoted (`docs/elements/ledger.md` row `E384`, its Phase 57
    rows R30 to R35 and M16 to M19 in `prog/gate-closure-dispatch.chiral`).
  - `git log <E384's landing commit>..HEAD -- lib/lowering/upper/ prog/gate-closure-dispatch.chiral tools/test/closure-dispatch.sh tools/test/samples/e256_*.prog`:
    empty, or re-read each anchor in §2 by its text.
  - Record which of `E323`, `E390`, `E387`, `E375`, `E371`, `E344` and `E367`'s ledger 1
    are built.
  - **If `E323` or `E390` is built:** the reading waits for step 1's build, since on the
    promoted binary `use41` stays out by its own C6b record whatever `sh` does, and R15's
    exit is 3 either way. Run `E384`'s skip probe, resolved over step 1's `lib/`, over
    `r15b` (§3 step 2's text). `use41` stays out exactly when it reads
    `sh | extern | …` and `use41 | callee | sh`. If it does not, `sh` lowers on this base
    and the four rows take, in place of `samples/e315/e256-callee-sh`, `E323`'s surviving
    let-headed `sh` (E323 SPEC `:124`, `g2`): imported from
    `prog/samples/e323/e323-callee-let.chiral` where `E323` is built, or, where only `E390`
    is, from a new `prog/samples/e395/e395-callee-let.chiral` holding the same `sh`, so
    `E323`'s own file is not pre-empted. The probe is re-run with that callee and the row
    kept only where it reads `use41 | callee | sh`; the contract sentence names the module
    used. If none stays out, the four rows retire with a stated reason, the admission
    machinery's last subjects going to `LE88`.
  - Confirm `(u-tl 0 m t` and `(u-in? ex g n)` each occur once in `closconv.chiral`,
    `(u-globs sv ex gs ka 1 mx` once in `closconv-driver.chiral`, and that `"R36"` to
    `"R39"` and `M20` occur nowhere in the gate or its front end.
  - Run Phase 57 on the promoted binary and save its output as the baseline.
- **Size:** S, nothing written.

### Step 1: the compiler change
- **Target:** `lib/lowering/upper/closconv.chiral`.
- **Change**, as measured (`scripts/apply395.py` in the archive):
  - `u-tl`'s comment and body (`:1384-1390` after `E384`) become:

```
; step 3(g), E395: arm-body's binders after the captures, innermost first.
; Position i holds the site's argument q = m-1-i at the site's domain, stored
; or supplied alike: the body is the site's, checked under these domains, so a
; supplied arrow applied in it routes through a dispatcher as in its own def.
; The binder stays the erased word; only rw reads the type.
(declare u-tl (-> I64 I64 (List Core) (List (Maybe Core))))
(def u-tl (lam (i m doms) (case (<i i m) (false nil)
  (true (cons (cnth doms (- (- m 1) i)) (u-tl (+ i 1) m doms))))))
```

  - `u-arm`'s call (`:1442`): `(u-tl 0 m t (dspec-doms ds))` becomes
    `(u-tl 0 m (dspec-doms ds))`.
  - `arm-body`'s comment (`:1063-1066`): its last three sentences become "Closure dispatch
    passes every argument's domain at the site, stored or supplied (`u-tl`, E395), so an
    arrow applied in the body routes through a dispatcher." The stale per-family sentence
    goes.
  - `site-dspecs`' comment (`:1358-1359`): "A stored argument's field is typed here, and
    every argument in the arm's rewrite context (`u-tl`)."
  - The exact-arm exclusion goes, as measured (`scripts/del2.py` in the audit archive):
    - the exclusion comment's last three lines (`:1447-1449`) become "arity, why).  An
      entry at n = 1 takes its site out of the sum (`ex-site`).  An / exact arm at n > 1
      runs the body its site's `(lbl-applyn 1)` arm at t = m-1 / runs, under the same
      context (`u-tl`, E395), so no entry takes it out alone.";
    - `u-in?` (`:1453-1456`) becomes `(def u-in? (-> GCtor I64 Bool) (lam (gc n) (case (=i n 1) (true true) (false (case gc ((gctor s m i j t) (and (=i t 0) (=i m n))))))))`
      on three lines;
    - `u-arms` (`:1457-1460`) and `u-apply-body` (`:1464-1465`) drop `ex` from their
      declarations, binders and calls;
    - `closconv-driver.chiral`: `u-globs` (`:245-248`) drops `ex` likewise, and
      `synth-fams`' call (`:259`) reads `(u-globs sv gs ka 1 mx (syna nil nil))`.
    - `ex-find` stays: `ex-site` (`closconv-driver.chiral:189`) asks it at `n = 1`.
- **Size:** S. `closconv.chiral`: 26 lines replaced by 26 (13 by 14 for `u-tl`, 13 by 12
  for the exclusion); `closconv-driver.chiral`: 5 by 5. Measured diffs over `E384`'s tree
  in the two archives.
- **Build rule:** compiler source. `build-new`, test, promote, nothing replacing itself in
  place; generations from the same blob until two consecutive are byte-identical, a
  non-empty check before every `cmp`, a stop at `C4` ([[working-discipline]]). Expected
  C1 == C2 (§2, measured over `E384`'s tree); C2 == C3 also reports a correct build. One
  lib-touching build in flight; a build on an older base re-runs on `HEAD` before it lands.

### Step 2: Phase 57 re-pinned
- **Target:** `prog/gate-closure-dispatch.chiral`, `tools/test/closure-dispatch.sh`,
  `tools/test/run-tests.sh:413`, the fixtures named in §1.
- **Change:**
  - **Fixtures.**
    - New, as measured (in the archive's `src/`):
      - `e395_apply_two.prog`: `prelude/prelude`; `sub2 (-> I64 I64 I64)`,
        `(lam (x y) (- x y))`; `appa`, d4's; `use2 (-> (-> I64 I64 I64) I64)`,
        `(lam (g) (g 40 2))`; `via2 (-> (-> (-> I64 I64 I64) I64) I64)`,
        `(lam (h) (appa (-> I64 I64 I64) h sub2))`; `compile-main` `(via2 use2)`.
      - `e395_data_arg.prog`, the audit's `p_r37c` with a Phase 57 header:
        `prelude/prelude`; `(data Pick () (some (f (-> I64 I64))) (none))`; `inc`;
        `hp (-> Pick I64)`, `(lam (p) (case p ((none) 0) ((some f) (f 41))))`; `appa`;
        `compile-main` `(+ (appa Pick hp (some inc)) (appa Pick hp none))`.
      - `e395_own_site.prog`: the audit's `p4_self1.prog` with a Phase 57 header.
    - Re-pointed, as the audit wrote them (`r15b`, `r22b`, `r25b`, `r26b` in
      `session-5ac3cc62-le83-audit.tar.xz`): `e256_unreached_arm.prog`,
      `e256_lam_names_refused.prog`, `e256_through_disp.prog` and `e256_shared.prog` each
      add `(import "samples/e315/e256-callee-sh")`, drop `use1` where present, and read
      `use41` as `(lam (g) (+ (g 41) (sh 0 0)))`. Each header says `use41`'s arm stays out
      because it calls `sh`, whose body is not a lambda chain (`E323`, `E390`).
    - Headers only: `e256_dispatch_args.prog:1` reads R16 at exit 45 (`E395`);
      `e256_exact_out.prog:1` reads that no Phase 57 row holds it since `E395` retired
      R27, that compose's exact arm lowers and the root compiles in round one at exit 25,
      and that `E344`'s subset names it.
    - Each new header names its row, as `e256_dispatch_args.prog:1-2` does.
  - **Front end.** The fixture loop (`closure-dispatch.sh:97-102`) drops `e256_exact_out`
    and gains `e395_apply_two e395_data_arg e395_own_site`. The contract sentence
    (`:12-15`) adds `prog/samples/e315/e256-callee-sh`, which no mutant edits. The M13
    line (`:151`) goes. M10's needle and replacement (`:148`) read `(lam (gc n)` for
    `(lam (ex gc n)`, since step 1 drops `ex`. Measured (audit, `build3`): M10 so spelled
    over the deletion compiles 48 of 49 fixtures to the bytes M10 gives over the `u-tl`
    change alone; `e256_chain_blame`, which M10 ran to 11, now refuses with the skip chain
    and no cause segment, so R28 stays red under M10. After M19, one mutant through `m`:
    - **M20**, `$CLOS`: `(arm-body sig s m c ka (u-tl 0 m (dspec-doms ds)))` to
      `(arm-body sig s m c ka (ctx-onto (u-tl 0 (- m t) nil) (u-tl 0 t (dspec-doms ds))))`.
    The header's mutant count (`:23`) follows: M1 to M12 and M14 to M20, nineteen.
  - **Rows.** R16 re-pinned, R15, R22, R25, R26 re-titled, R27 deleted, four new, each
    with its law:
    - **R15** `e256_unreached_arm`, kind 0, `exit 3`: "h3: a closure whose arm does not
      lower refuses only what uses it, 3", law "compile-main is other 1; use41's arm calls
      sh and belongs to a def it never reaches";
    - **R16** `e256_dispatch_args`, kind 0, `exit 45`: "d4: an arm applying the arrow its
      dispatcher supplied runs to 45", law "via use41 is use41 inc: inc 41 through
      #(applyn:1) from use41's own arm, 42, plus other 1, 3";
    - **R22** `e256_lam_names_refused`, kind 0, `exit 3`: the literal's arm names `use41`,
      whose arm calls `sh`;
    - **R25** `e256_through_disp`, kind 0, `exit 4`: unchanged law, `use41`'s arm out
      through `sh`;
    - **R26** `e256_shared`, kind 0, `exit 45`: f1's sum beside `use41`'s arm out through
      `sh`;
    - **R36** `e395_apply_two`, kind 0, `exit 38`: "an arm applies a supplied arrow at two,
      38", law "use2's arm applies g to 40 and 2 through #(applyn:2)'s exact arm for sub2:
      40 - 2; a swapped operand gives 218";
    - **R37** `e395_data_arg`, kind 0, `exit 42`: "an arm scrutinizes a supplied Pick and
      applies the arrow it holds, 42", law "hp (some inc) + hp none = inc 41 + 0; Pick
      shares Maybe's constructor names, so arm-dn types hp's case, and f in it, only from
      the scrutinee's domain in the arm's context";
    - **R38** `e395_own_site`, kind 0, `exit 13`: "ap1's arm applies a closure of its own
      site through a supplied argument, two and three deep, 13", law "run1 applies
      ap1 inc to ap1 5, 6; lvl2 applies ap1 (ap1 6) to ap1 inc, 7";
    - **R39** `e256_foldl`, kind 3, `==E384== end\n`: "compose's exact arm at three lowers:
      the round's skip list is empty", law "#(applyn:3)'s arm applies f and g, both
      supplied, through #(applyn:1); on the base it was the C6b record
      `#(applyn:3) | higher-order application`".
  - The header (`:30-50` as `E384` leaves it) lists R16 with the value rows, R39 with
    `E384`'s kind 3 rows, R36 to R38, and drops R27 and M13; `gcd-what` gains M20, "u-tl
    types a supplied argument unknown, today's context restored at the call", and loses
    M13; `gcd-mut-names` and M0's label follow.
  - Every pin, M1 to M12 and M14 to M20, is re-measured on step 1's promoted binary and
    pinned whole, its differences from §4's prediction written above `gcd-pinned` as the
    2026-11-06 notes are (`:348-362`).
  - `run-tests.sh:413`'s title becomes "closure dispatch, one sum (E256, E384, E395)", or
    appends `E395` to whatever `E384` wrote.
- **Size:** M, about 45 lines in the judge, 9 in the front end, 30 across the fixtures.

### Step 3: the record, the ledgers and E256's notes
- **Target:** `records/lowering-and-emit.md`; `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md`.
  A ledger 1 payment, if one is owed, rides the step 1 and 2 commit.
- **Change:**
  - Run `E384`'s skip probe over the six C6b roots at their pre-step-2 text
    (`git show <base>:tools/test/samples/<name>.prog`) and over the four re-pointed
    fixtures; compile `E384`'s compiler blob with the old and the new promoted binaries
    and `cmp` them, non-empty first. Append one row at the end of
    `records/lowering-and-emit.md`: six of six direct records and their cascades cleared,
    h3c's `unused` cleared, the four re-pointed outputs, the compiler's own output
    unchanged, R16 and R36 to R39, the pins as measured, and the exact-arm exclusion
    deleted with the reason no entry separates the two arms.
  - `E256` SPEC: a ⚑ on the non-goal (`:90-91`), on the `arm-rw-ctx` row's "Dispatcher
    arguments stay unknown, so d4 stays refused" (`:127`), and on the residue item
    (`:647-649`), each naming `E395` and R16's new value; and a ⚑ on step 3(f)'s entry
    at `n > 1` (`:244-248`), naming the deletion and R27's retirement.
- **The ledgers.** At `af58f7fd` ledger 1 does not exist: `E367` is `blocked` (its SPEC's
  frontmatter) and `design` (`docs/elements/ledger.md:620`). Then nothing is paid and the
  row records the counts. If step 0 finds it, the step 1 and 2 commit removes every entry
  this element clears, since its stale rule fails any entry whose skip no longer occurs
  (`E367` SPEC `:464-468`): d4's `#(applyn:1)` record and its six cascades, `e256_foldl`'s
  `#(applyn:3)`, and the other four roots' records as they read before the re-point. On the
  four re-pointed roots `use41` keeps an entry with its new cause, `sh`'s, and `sh` itself
  enters each root's list: a re-point, which a shrink-only list may refuse. If the ledger
  refuses it, the step stops and the session settles how a gate fixture's deliberate skip
  is keyed, which is `LE70`'s re-run design. Ledger 2 moves nowhere: no skip site is added
  or deleted, and the `:336` entry keeps its owner until `LE79`, `LE83` and `E327` are all
  built (`lowering-and-emit-LE79.md:409-416`).
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

- **Baseline:** Phase 57 on `E384`'s promoted binary: R1 to R26, R28 to R35 green, R16 on
  the cause `use41: its arm does not lower: higher-order application`, R27 at exit 25 with
  compose's exact arm out, M0 to M19 at `E384`'s pins. §2's tables: d4, `e395_apply_two`,
  `e395_data_arg` and `e395_own_site` refused; `E384`'s skip probe reads the C6b record on
  all six roots.
- **Expected:** R16 `exit 45`; R36 `exit 38`, R37 `exit 42`, R38 `exit 13`, R39
  `==E384== end`; R15, R22, R25, R26 at 3, 3, 4, 45 on their re-pointed fixtures; every
  other row as before; M0 lists M1 to M12 and M14 to M20; each mutant's whole red set equals
  its re-measured pin. The 21 unmoved Phase 57 fixtures, `e364` and the `e384_*` fixtures
  compile to the bytes `E384` gave them (measured, §2).
- **Named phase:** Phase 57, `run_phase 57 "closure dispatch, one sum (E256)"`
  (`git show HEAD:tools/test/run-tests.sh:413`). No new phase.
- **Mutants, each run:**

| mutant | edit | predicted red (pinned as measured) |
|---|---|---|
| M20 | today's context at `u-arm`'s call: supplied positions unknown | R16, R36, R37, R38, R39 |

  M20's prediction is this SPEC's reading: every kind 0 Phase 57 fixture under M20 compiled
  to `E384`'s bytes (over the deletion too, §2 row 2), `e395_data_arg` refuses under M20
  (audit, `run2`), and `E384`'s skip probe over M20's `lib/` reads `e256_foldl`'s C6b
  record. Every new row is killed by M20: R16, R36, R37 and R38 refuse, R39 reads the
  record. The four re-pointed rows are expected to keep the falsifiers they have today,
  since `use41`'s arm still stays out through the rounds and the probe: M6 and M12 on
  R15, R22, R25, R26, M11 on R25.

  The other pins move, re-measured: M6 and M7 lose R16 (d4 now emits in round one), every
  pin naming R27 loses it (M2, M3, M4, M9, M10), and R36 to R39 may join pins that
  change a dispatcher's arm or default (M1 on R36's exact `sub2` arm, M10 on R38's partial
  applications). M10 keeps R28 by another observation, a refusal with no cause segment for
  the exit 11 the note above `gcd-pinned` records (`:357-360`), and that note is rewritten.
  A pin that moves otherwise is a finding written above `gcd-pinned`.
- **Retired:** R27, whose subject no cause separates (§2 row 6), and M13, whose edit
  changes no fixture's bytes once the exact arm and the `$applyn1` arm rewrite one term
  (MEASURED, 46 fixtures and the audit's two separation probes). The branch R27 held is
  deleted in step 1, so nothing is left ungated.
- **Done when:** Phase 57 on the promoted binary prints every row green with R16 at
  `exit 45` and R36 to R39 at their values, M0 to M20 less M13 green on re-measured pins,
  the compiler reached two consecutive byte-identical generations by `C4`, and the record
  row is appended.

## 5. Residue and links

- **Deliberately unbuilt:**
  1. An application inside an arm above `M`: `E384`.
  2. `ex-find`'s arity key (`(=i k n)`, `:1452` after `E384`). Its one caller left,
     `ex-site`, asks at `n = 1`, and an entry at `n > 1` now stands only beside its
     site's `n = 1` entry, so M13's edit there changes no output. The key is what the
     probe's `(ctor, n)` record means, and it goes with those records and `ex-site` under
     `lowering-and-emit/LE88`.
  3. R15, R22, R25, R26 still hold admission on a cause `E323` and `E390` clear; whichever
     builds later re-points or retires them (step 0's branch), and `LE88` retires the last.
  4. A domain `ty-of` cannot read: `E327` (`lowering-and-emit/LE62`).
  5. An arrow capture of a supplied argument: `E387` (`lowering-and-emit/LE82`).
- **Follow-on:**
  - `E344`'s SPEC (audited, unbuilt) holds `e256_exact_out` as its round-two root (E344
    SPEC `:456-457`); after this element that root compiles in round one. A `revisit` of
    `E344`'s SPEC is owed with `E395` as trigger; the re-pointed `e256_unreached_arm` is
    a round-two root.
  - `E387` amends R22's text to the named chain on the fixture as re-pointed here; `E371`
    re-pins M10 and its premise "R15 to R29 unchanged" (E371 SPEC `:73`) reads R16 and R27
    as moved; `E323` re-pins its six red sets on whichever base it meets. Both meet M10's
    needle without `ex` and `u-in?`, `u-arms`, `u-apply-body`, `u-globs` one parameter
    shorter.
- **For the orchestrating session:**
  - The roster row moves `minted` to `specced` (`pack.py --no-index` left it).
  - The archive `session-5ac3cc62-e395-spec.tar.xz` goes to `records/probes/`.
  - `E367` §6's owner text names `e256_dispatch_args` under `:336` with no lowering row
    (`E367` SPEC `:484-489`); this element is now that owner.
  - `E395`'s ledger row reads the re-pointed rows, the three new rows, M20 and the census;
    it does not name R39, M13's retirement, the dropped `t`, the deleted exclusion or
    `closconv-driver.chiral`, which this SPEC adds. Its data row reads "(value unchanged)";
    R37 as audited is refused on the base and 42 after, the row M20 kills.
  - The audit archive `session-5ac3cc62-e395-audit.tar.xz` is in `records/probes/`.
- **Related:** [[arcs/parts/lowering-and-emit-LE83]], [[arcs/parts/lowering-and-emit-LE79]],
  [[arcs/parts/lowering-and-emit-LE81]], [[arcs/parts/lowering-and-emit-LE82]],
  [[arcs/parts/enforcement-N63]], [[elements/specs/E384-every-arrow-typed-head-applies-SPEC]],
  [[elements/specs/E256-closure-dispatch-one-closure-sum-SPEC]],
  [[elements/specs/E367-lowerings-refusal-profile-SPEC]], [[banks/erasure]].
