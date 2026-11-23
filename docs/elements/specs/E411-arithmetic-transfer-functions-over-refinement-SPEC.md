---
element: E411
slug: arithmetic-transfer-functions-over-refinement
title: **Arithmetic transfer functions over the refinement domain**
design: arcs/parts/checker-core-CK71.md
status: audited
updated: 2026-11-22
---

# E411 SPEC: **Arithmetic transfer functions over the refinement domain**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK71.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Measured 2026-11-22 against `HEAD` `de025681` (`lib/typing/kernel.chiral` last changed at
`b3f9e7ea`, `lib/typing/refine.chiral` at `45e285fd`, both as the design and its audit read
them), on shredtower through `tools/contain/remote.sh -c HEAD`, promoted `bin/chirality-bin`
sha256 `5682ca7b0891c5de` (E383's). The final form of both compiler files, the 93 sources of
Phase 201 as §4 lays them out, the run scripts and every log, no ELF:
`records/probes/session-5ac3cc62-e411-spec.tar.xz` (its `README` maps each log). The candidate
built from them is `c772b85b8f621ccc`, C1 == C2 (`remote.out`).

## 1. Deliverable

- **After this runs:** on `check-against`'s refused branch the transfer walk answers a signed
  interval `[lo, hi]`, `lo <= hi`; `+`, `-`, `*` and `shl` by a literal 1 to 62 move a value
  through it with every bound tested against the 64-bit word and the whole word answered when a
  test fails; `band`, `bor`, `bxor` and `shr` keep E275's rules read through the interval's
  ceiling; a leaf's symbolic facts are read once through the bounding binder's constant bounds.
  LE94's three residue sites (L1 `pt-pair`'s byte, L2 `sh-split-go`'s `x`, L3 `sr-at-all`'s
  `lo`) prove, as copies, under Phase 201.
- **Chosen shape:** Shape B with widening, signed corners and the one-step reading (design §5,
  questions 1 to 8; §5.1 the soundness argument). The code is the prototype's
  (`refine-add.chiral`, `kernel-walk.chiral` in `records/probes/session-5ac3cc62-ck71.tar.xz`)
  with E275's `bt-lit`, `bt-nn` and `bt-ceil-c` retired (question 9).
- **Non-goals:** `/` and `%` (design question 7, GAP-23's residue); a relational fact such as
  `c < n` giving `c + 1 <= n` (`E41`, design question 5); a range carried through `let` or
  inferred at an application (Shape C, `E286`, `E307`); an application written inside a
  refinement atom (`enforcement/N22`); the rewrite of `lib/evidence/pin-text.chiral`,
  `lib/crypto/shamir.chiral` and `lib/crypto/shamir-refresh.chiral` onto the proved forms,
  which is `E412`'s.

## 2. What the code forces

The design chose its shape against structural outlines and a prototype. The prototype kept the
three helpers it meant to retire; this run built the retiring form and ran every probe, every
mutant and Phase 72 against it.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/typing/refine.chiral:7` | the header's non-goal line amended (§6 Size) | one line, cited by line in `E271`'s SPEC as E275's SPEC records | agrees: edited in place, no line added |
| `refine.chiral:174` `bt-top` | the word's ceiling, read by the new rules | cited at `:174` by `E346`'s SPEC (`:86`), `docs/arcs/parts/crypto-primitives-K77.md:266` and `records/lowering-and-emit.md:191` | agrees: stays at `:174`; `ar-min` is `(- (- 0 bt-top) 1)`, `E346`'s spelling for `-2^63` |
| `refine.chiral:175-185` `bt-lit`, `bt-nn`; `:203` `bt-ceil-c` | retired, their only callers the walk and Phase 72's needles (design §7) | `git grep` at `HEAD`: the walk (`kernel.chiral:1899`, `:1910`, `:1922`), `tools/test/refine-bits.sh:88`, `:91`, `:94`, `:95`, and the judge's text (`prog/gate-refine-bits.chiral:36-42`, `:217-223`) | constrains: the 12 lines go; `bt-has` to `bt-shr` move from `:186-202` to `:175-191`, which `docs/arcs/parts/checker-core-CK48.md:340` cites as `:191-202` (§5) |
| `refine.chiral:186-202` E275's kept rules | `band`, `bor`, `bxor`, `shr` unchanged | MT2, MT3 and MT5's needles (`refine-bits.sh:89`, `:90`, `:92`) still match once in the retiring form, and `ar-shl`'s window `(<=i s 62)` does not collide with MT2's `(<=i s 63)` | agrees: their red sets in Phase 72 unchanged (R3; R2 R4; R8), measured |
| `kernel.chiral:580-583` | three declares retyped, two added (design §6 Size, FIX 5) | `bt-rng`, `bt-leaf`, `bt-op` at `(Maybe I64)`; `bt-entails?` returns `Bool` and keeps its type; `ar-res-go` recurses, so it needs a declare before use | agrees |
| `kernel.chiral:1892-1922` the walk | replaced by the prototype's | the four defs replace in place; the comment at `:1892-1895` describes E275's walk alone and the prototype left it so | constrains: the comment is rewritten (7 lines for 4); the region grows from 31 to 53 lines and, with the two declares, every line below `:1922` moves by 24. Six citations point below it (`E271`'s and `E253`'s SPECs, `enforcement-N76.md`, `lowering-and-emit-LE94.md`, `records/crypto-primitives.md`); `E346` and `E363` cite none |
| `kernel.chiral:670`, `:673`, `:1944` (declared `:526`) | the leaf reads `base-cns` of the bounding binder by its level | `apply-ops` keys a fact by `n - 1 - j` (`:1971`); `ar-res-go` inverts it, `ix = len - 1 - lvl`, and skips an `ix` outside the context; `base-cns` of a bare `I64` is `c-top` (`:1946`), which `ar-of-c` reads as the word | agrees: M6 (the level read as an index) is that inversion run |
| `kernel.chiral:1878-1890` `check-against` | the hook unchanged | `bt-entails?` is called at `:1890` only, after `refine-entails?` and the literal test refuse | agrees: the walk runs only where today's kernel refuses, so a root checked OK today stays OK (census, §3 step 2) |
| `lib/typing/refine.chiral` and `kernel.chiral` names | 21 names added to `refine.chiral` (`Rng`, `rng`, `rlo`, `rhi`, `ar-min` to `ar-tight`), two to the kernel | `git grep` over `lib/` and `prog/`: none defined elsewhere; `ar-` prefixes `E151`'s and `E316`'s planned `ar-cmp-bytes`, `ar-find`, `ar-call` in their SPECs, distinct names | agrees |
| `tools/test/refine-bits.sh:88-95` | the re-aimed mutants stay in Phase 72 beside its rows (question 9; ledger row "with Phase 72's rows unchanged") | the re-aimed MT1, MT4 and MT7 run red in Phase 72 on exactly their pinned sets, R1, R7, and R6 R8. **The re-aimed MT6 survives Phase 72**, every row green: R5's operand, `cp` narrowed to `>= 65536` with no ceiling, reads `[65536, 255]` under the mutant, which `ar-of-c`'s emptiness test answers as the word before the missing ceiling can admit anything | constrains: MT6 leaves Phase 72 and its re-aim runs in Phase 201, red on 13 rows (§4). No Phase 72 row changes, and its six remaining pins are byte-identical |
| `prog/gate-refine-bits.chiral:32-42`, `:203-223`, `:257`, `:273` | only the needles move (design §7, FIX 4) | the judge's header (`:34` names MT6 and MT7 as the SPEC audit's two), `gbt-pinned`, `gbt-what` and `gbt-mut-names` name `bt-lit`, `bt-nn`, `bt-ceil-c` and seven mutants; M0 asserts the seven names | constrains: the judge is edited in the retiring commit: MT6 removed, the three `gbt-what` texts naming retired helpers reworded, M0's name list six long. The judge is outside the compiler closure (its header, `:44-45`) |
| `tools/test/refine-bits.sh:38` `MOD` | one module per mutant | Phase 72's front end edits `typing/refine` alone; M6 edits `typing/kernel` | constrains: Phase 201's front end takes the module per mutant |
| the 93 sources' entry | each probe a source as measured | none of the prototype's or the audit's probes defines `compile-main`; `bin/chirality check` appends one (`bin/chirality:180-181`), and Phase 72's judge assumes each source holds its own (`gate-refine-bits.chiral:10-12`) | constrains: Phase 201's front end appends `bin/chirality:181`'s line to a blob that has none, so each sample stays the probe that was measured |
| `h2`, `h3`, `h3n`, `c1` and LE94's `u8`, `prim` copies | the LE94 sites admitted at `pack-u8` | each declares `(extern pack-u8 ...)`; the loader refuses any second extern of a name (`lib/module/loader.chiral:448`, `extern redeclared`, `lib/typing/diag.chiral:371`), and `E412` puts `pack-u8` in the prelude (`docs/elements/ledger.md:665`) | constrains: the samples spell the seat `seat-u8`, the same type. Kept as `pack-u8`, eight rows of Phase 201 (`h2`, `h3`, `h3n`, `lc1`, L2, L3, and both negatives) would turn red at `E412`'s build |
| the L2 and L3 copies | four modules importing LE94's `prim` and `u8` | module names `ck71s/...` and `le94rv/...` resolved under `prog/` in the probes | constrains: re-homed as `e411/...` under `tools/test/samples/e411/mods/`, resolved `mods:lib` first, `tools/test/dep-seat.sh:65`'s form |
| the fixtures' own externs | each probe as measured | `sink`, `sink1`, `sink2`, `sink4`, `seat-u8` and `mk-box` are declared only in these fixtures and implemented by no routine; a def of an admit row calling one (`a8`-`a11`, `c03`, `c04`, `c06`, `c07`, `c10`, `h2`, `h3`, `lc1` and the L2 and L3 modules through `u8`) reaches lowering when its fixture is checked as its own root, and `LE84`'s rule 2 fixes such an extern in its fixture (`docs/arcs/parts/lowering-and-emit-LE84.md:38-39`). `c04`'s `mk-box` conjures a `Box n` whose field is `< n`, a value proved by an extern; `u8`'s `le96-to-byte` conjures a byte from any `I64`, is called by no row, and stands for `LE96`, closed by this element | constrains: the sink family is defined in each fixture as an identity at its type; `seat-u8` is defined once, in `mods/e411/u8.chiral`, and `h2`, `h3`, `h3n` import it; `c04` and its refused twin `y13` take the box as a parameter; `le96-to-byte` is deleted. `ltn` stays in `y08` and `y15` alone, refused at load before lowering (`LE84.md:157`, e276's precedent). Re-measured by the SPEC audit (§7): every cell as before but M6 on `c04`, now red |
| `y08`, `y15` | refused | refused by `E276`'s escape check before the walk: `load: let body type mentions the let's binder`, `load: case branch type mentions branch binders` | constrains: the judge pins each refused row's diagnostic, 63 rows on `load: cannot prove refinement` and these two on their own |
| `E346`'s F11 (`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md:86`, `:232-240`) | outside the design | `check.chiral` will import `typing/refine` and spells `tck-i64-min` and its own sum, difference and product tests | constrains the order only: with `E411` built first, F11's sum and difference tests and `tck-i64-min` restate `ar-add-ok`, `ar-sub-ok` and `ar-min`, already in its closure; its product by `k >= 0` may stay its own (§5). A revisit of `E346`'s SPEC settles it (§5) |

- **Constraints carried into §3:** the retiring commit edits four files, the two compiler files,
  `refine-bits.sh` and `gate-refine-bits.chiral`, and drops MT6 from Phase 72; the samples
  spell the seat `seat-u8`, defined once in `mods/e411/u8.chiral`; no admit row calls an extern
  that no routine implements; Phase 201's front end appends the entry line and takes a module
  per mutant; the judge pins each refused row's diagnostic.
- **Refusals:** none. Every target admits Shape B.

### Prior art

FD-255 (`records/findings.md:7032`) pins the overflow discipline and its limits: Go's prove pass
keeps a sum's bounds only when both fit (`GOPROVE:251`, `:253`) and widens to `noLimit`
(`GOPROVE:356`); the eBPF verifier widens a signed sum when either end overflows
(`BPFVERC612:13509-13510`) and gives up on a negative or wide multiplicand (`:13610`, `:13618`).
The corner product is a superset of both, and M3, M4 and M5 are what a dropped test, an
unordered pair and a half-tested box admit. FD-152 row 38 (CVE-2021-3490) is the inverted
interval M4 and MT1 produce; the `ar-of-c` emptiness test and `ar-cl`'s floor test are what
stop it. Queries over `records/findings.md` at `HEAD`: `wrapped interval` 1 and `Navas` 1,
both FD-255's own "unpinned" line; `interval domain` 2, neither a source; `re-aim` 0. Still
owed to a `research` run, as the design left them: Cousot and Cousot 1977 and a wrapped-interval
paper pinned, and whether Liquid Haskell models `Int` wrap.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-72`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check before
> every `cmp`, `(ulimit -s unlimited; ...)` on every build, a stop at `C4`. Step 2 touches no
> emission; this run measured C1 == C2 at `c772b85b8f621ccc`. A `C2 == C3` agreement is correct
> and is reported with sizes and the first differing char. Promote only on a green gate.

**Where the build happens.** Never on this VM and never in the shared working tree. Step 0 makes
a detached worktree `W` of `HEAD` in the session scratchpad
(`git -C /workspace/chirality worktree add --detach "$W" HEAD`); every edit lands in `W`, and
every build, gate and suite run goes to shredtower from `W` through
`tools/contain/remote.sh -w` (its header: the working tree travels as a commit object, no
branch, index or stash moves), with `-o` bringing back `bin/chirality-bin` and the logs. The
land copies exactly a step's paths into the shared tree and commits them by pathspec.
`git worktree remove "$W"` follows the last commit.

### Step 0: preconditions, the worktree, the baseline (no commit)
- `git -C /workspace/chirality status --short --` over `lib/typing/kernel.chiral`,
  `lib/typing/refine.chiral`, `bin/chirality-bin`, `tools/test/refine-bits.sh`,
  `prog/gate-refine-bits.chiral`, `tools/test/run-tests.sh` and `tools/test/samples/e411`
  prints nothing. At `de025681` the shared tree holds other lanes' untracked files
  (`tools/test/peel-index.sh`, `prog/gate-peel-index.chiral`); the pathspecs keep them out.
- No `bin/chirality-bin` LOCK open in `.planning/DISPATCH-QUEUE.md` from another element; this
  build takes it (one lib-touching build in flight).
- Phase 201 still free: no `run_phase 201` in `run-tests.sh` and none claimed under
  `docs/elements/specs/`. Phases 190 to 199 are held; 200 is left. If 201 is taken, use the
  next number that collides with nothing and say so.
- If `kernel.chiral` or `refine.chiral` moved since `b3f9e7ea` and `45e285fd`, re-take
  `:580-583`, `:1892-1922`, `:174-203` and re-count each needle of §4 in the retiring form: once
  each. If `E346` or `E363` landed first, re-run the name check of §2 against their modules.
- Make `W`; save the `gate-check` baseline at `$BASE`, the commit `W` was made at.
- **Size:** 0 lines.

### Step 1: Phase 201's sources
- **Target:** `tools/test/samples/e411/`, new: 89 roots and `mods/e411/` with six modules,
  copied from `payload/samples/e411/` of `records/probes/session-5ac3cc62-e411-audit.tar.xz`
  (this SPEC archive's sources with the fixture fixes below, as the audit measured them), each
  opening with a one-line `; E411 <row>: <meaning>` header and otherwise the probe as measured:
  - from `records/probes/session-5ac3cc62-ck71.tar.xz` `tree/prog/ck71/`: `a1`-`a11`, `h2`,
    `h3`, `h3n`, `l1`, `l1n-digit`, `l1n-mul`, `r1`-`r12`; `tree/prog/le94rv/c1.chiral` as
    `lc1.chiral`; `tree/prog/le94rv/u8.chiral`, `prim.chiral` and `tree/prog/ck71s/`'s four as
    `mods/e411/`;
  - from `records/probes/session-5ac3cc62-ck71-audit.tar.xz` `probe/`: `x01`-`x17`,
    `s01`-`s08`, `b01`-`b08`, `y01`-`y15`, `c01`-`c10`;
  - `i1.chiral`, new: sixteen identities the rules lean on, run natively (wrap of `add`, `sub`,
    `imul`; `shl` at a literal 62 and 63, over a negative operand, at a run-time count 64 and 65
    masked to six bits; `-1 * MIN`, `0 - MIN`; the overflow tests' own `MAX - 5`, `MIN - (-1)`,
    `MAX / 3`); exit 0, measured.
  - Every `pack-u8` respelled `seat-u8`, every `le94rv/` and `ck71s/` module path `e411/`.
  - No fixture-only extern on an admit row (§2, `LE84`'s rule 2): `sink`, `sink1`, `sink2`
    and `sink4` each `(def <name> (-> <its refinement> I64) (lam (x) x))`; `seat-u8`
    `(def seat-u8 (-> (refine I64 (>= 0) (< 256)) Bytes) (lam (b) (bslice (pack-u32 b) 0 1)))`
    in `mods/e411/u8.chiral` alone, imported by `h2`, `h3` and `h3n`; `c04` and `y13` take
    `(w n ...)` and `(Box n)` as parameters in place of `mk-box`; `le96-to-byte` and its comment
    deleted from `u8`. `ltn` stays in `y08` and `y15`, refused at load.
- **Check:** each root resolved over `tools/test/samples/e411/mods:lib`, the entry line appended
  where none is held (step 2's front end), and compiled by the base binary; the base reading is
  this run's (`remote.out`, column `old`): every refusal row refused, every admit row
  refused as `load: cannot prove refinement` except `c02` (`band` over a negative floor, E275's
  rule, admitted today) and `i1`, which runs to 0.
- **Land:** commit 1, the directory alone, by pathspec. No compiler source, no build rule.
- **Size:** 95 files, 1,236 lines before the headers, all copies but `i1` (38 lines).

### Step 2: the rules, the walk, the retirement, Phase 72's re-aim, Phase 201
- **Targets and change:**
  - `lib/typing/refine.chiral`: `:7` edited in place to
    `; Non-goal: the full-predicate REFACTOR (solver, inter-variable arith) -> E41. E275's bitwise rules, then E411's interval rules, end the file.`;
    `:175-185` (`bt-lit`, `bt-nn`) and `:203` (`bt-ceil-c`) deleted; the archive's
    `payload/patch/lib/typing/refine.chiral` `:192-254` appended (the prototype's 63 lines, its
    banner reading `E411: arithmetic transfer rules` and `checker-core/CK71.`). The result is
    the archive's file, 254 lines.
  - `lib/typing/kernel.chiral`: `:580-582` retyped to `Rng`, two declares added after `:583`
    (`ar-res-go`, `ar-resolve`); `:1892-1922` replaced by the archive's
    `payload/patch/lib/typing/kernel.chiral:1894-1946` (the comment naming E275 and E411, then
    `bt-rng`, `ar-res-go`, `ar-resolve`, `bt-leaf`, `bt-op`, `bt-entails?`). The result is the
    archive's file, 2,023 lines.
  - `tools/test/refine-bits.sh`: `:88` MT1 re-aimed at `ar-cl`'s floor test, `:91` MT4 at
    `ar-of-c`'s emptiness test, `:95` MT7 at `ar-c`'s ceiling (needles in §4); `:94` MT6 deleted;
    the header's `:14` count "seven mutants MT1-MT7" to six.
  - `prog/gate-refine-bits.chiral`: header `:32-42` six mutants, MT6's line gone, `:34`'s "MT6
    and MT7 are the SPEC audit's two probes" read as MT7 alone, MT1, MT4, MT7 read as their
    successors; `gbt-pinned` (`:206-212`) loses MT6, the other six byte-identical;
    `gbt-what` (`:217-223`) loses MT6 and rewords MT1 ("`ar-cl` reads a negative floor as a
    ceiling"), MT4 ("`ar-of-c` reads an empty leaf as an inverted interval") and MT7 ("`ar-c`
    hands entails `[lo, hi - 1]`"); `gbt-mut-names` (`:257`) and M0's text (`:273`) six.
  - `tools/test/refine-arith.sh`, new, Phase 201's front end (§4), on `refine-bits.sh`'s form:
    blobs each root over `"$HERE/samples/e411/mods:$REPO/lib"`, appends
    `(def compile-main (=> I64 I64) (lam (chirality-check-arg) 0))` to a blob holding no
    `(def compile-main`, builds nine mutant compilers with `mutant LABEL MODULE NEEDLE REPL`, and
    hands the judge `cc`, `tmp`, `fx <row> <blob>`, `mode full` and `mut` lines.
  - `prog/gate-refine-arith.chiral`, new, Phase 201's judge, on `gate-refine-bits.chiral`'s
    form: a raw entry module, `gate-refine-arith-main`, its import closure without
    `typing/kernel` or `typing/refine`; a row table of 93 fixture rows (row, want, meaning, and
    for a refusal its diagnostic), M0, and nine mutant rows each pinned on its whole red set.
  - `tools/test/run-tests.sh`: one line after `:446`,
    `run_phase 201 "arithmetic transfer functions over the refinement domain (E411)" refine-arith.sh`.
- **Build:** in `W`, on shredtower: C1 from the base binary, C2 from C1, `[ -s ]` before each
  `cmp`; expected C1 == C2 (`c772b85b8f621ccc` at `de025681` if nothing under the closure moved).
  Then Phase 72 and Phase 201 under `CHIRALITY_COMPILE=C1` with the patched `lib/` in place,
  then the suite.
- **The census.** Every tracked `*.chiral` and `*.prog` under `lib/`, `prog/` and
  `tools/test/samples/`, less symlinks, through `bin/chirality check` under the base binary;
  each one refused with `load: cannot prove refinement` re-checked under C1. Since the walk runs
  only where `:1890` refuses, only those can move. Predicted movers: none outside
  `tools/test/samples/e411/`. Measured in this run at `f362a789` (`remote2.out`): 1,025 candidates, 670 checked OK
  and 23 refused as `load: cannot prove refinement` under the base binary (E259's twelve
  `tools/test/samples/e259/` refusals, E275's R1 to R8, `e170_reject_recv_zero.prog`,
  `e270/c1_body_refine.prog`, `prog/demo/_ref.chiral`), all 23 still refused under C1: no
  mover. Phases 61, 68, 69, 73, 74 and 77, each pinning refinement verdicts, read 88/0, 24/0,
  11/0, 29/0, 41/0 and 23/0 under C1 with the patched `lib/` in place. Any mover stops the build
  and is reported with its diagnostic. The census at eight parallel checks peaked at 3,496 MB:
  `remote.sh -m 6144`.
- **Promote** C1 (or the agreeing generation) on Phase 72 and Phase 201 green and the suite at
  the baseline; RELEASE line in the queue.
- **Land:** commit 2 by pathspec of exactly `lib/typing/refine.chiral`,
  `lib/typing/kernel.chiral`, `bin/chirality-bin`, `tools/test/refine-bits.sh`,
  `prog/gate-refine-bits.chiral`, `tools/test/refine-arith.sh`,
  `prog/gate-refine-arith.chiral`, `tools/test/run-tests.sh`. The retirement and the re-aim
  share this commit (design question 9: with the helpers gone and the needles unchanged, Phase 72
  goes red).
- **Size:** compiler source 64 lines added and 13 deleted in `refine.chiral`, 39 added and 15
  deleted in `kernel.chiral` (the diff against `HEAD`, measured), against design §6's 63, 15 and about 50.
  Phase 72 about 25 lines changed. Phase 201 about 130 lines of front end and about 420 of
  judge (Phase 72's 100 and 278 scaled by its 93 rows and nine mutants). Commit 2.

### Step 3: the tree reads the change
- **Target:** `docs/elements/ledger.md:664`, `E411` to `built`, Phase 201 named, the check
  rewritten to §4's rows and red sets (M1's and M3's grew with the audit's probes, M6's with
  `c04` taking its box as a parameter, MT6's re-aim in Phase 201); the roster row `checker-core/CK71` (`docs/arcs/checker-core-arc.md:689`) to
  `built`; `docs/definitions/status-ledger.md`, the refinement row, naming the four arithmetic
  rules beside the bitwise four; GAP-23's owner cell (`records/lenses/gaps.md:324`) edited in
  place, `+ - * shl` built by `E411`, `/` and `%` open with no owner; a row appended at the end
  of `records/checker-core.md` with the generations' sizes, the census, and every red set.
- **Land:** commit 3 by pathspec of exactly those files.
- **Size:** S, docs only.

**Totals:** four steps, three commits, one promotion.

**Order.** `E411` builds first of the four named here.
- `E412` (`pack-u8`) waits on it: its ledger row's blocking condition is `E411` built
  (`docs/elements/ledger.md:665`), since its rewrite of L1 to L3 in `pin-text`, `shamir` and
  `shamir-refresh` proves only under these rules. Phase 201's `seat-u8` does not collide with the
  prelude extern `E412` adds; `E412` writes its own rows against the real primitive.
- `E346` and `E363` are specced and audited, unbuilt, and edit neither compiler file here.
  `E346`'s `check.chiral` imports `typing/refine` and restates the word limit and the
  overflow tests (F11); built after `E411`, it reads them from `typing/refine`, which a revisit
  of its SPEC settles (§5). `E363` reads `fold-atoms` (`kernel.chiral:1783`), above the walk, and
  cites no line the walk moves and does not wait on `E411`. ⚑ *2026-11-22: `E346` now waits on `E411`: its F11 and F4 call `E411`'s `ar-` functions (record LE-50), so `E411` step 2 lands before `E346` commits 2a and 2b.*
- One lib-touching build in flight at a time: whichever of the three lands after another is
  re-run on the new `HEAD` before it promotes.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 72 23/0 at `HEAD`
  (its 15 rows, M0, seven mutants). Phase 201 absent. On the base binary 26 of Phase 201's 28
  admit rows refuse (`c02` and `i1` admit), all 65 refusal rows refuse (this run, `old`).
- **Expected:** Phase 72 22/0, its 15 rows unchanged, M0 over six names, MT1 [R1], MT2 [R3],
  MT3 [R2 R4], MT4 [R7], MT5 [R8], MT7 [R6 R8]. Phase 201 103/0: 93 fixture rows, M0, nine
  mutants each red on its pinned set. Every other phase as the baseline.
- **Named phase:** 201,
  `run_phase 201 "arithmetic transfer functions over the refinement domain (E411)" refine-arith.sh`.
- **Form:** every verdict is a row of `prog/gate-refine-arith.chiral`, built by `judge_build`
  with the promoted binary and run as the front end's last command (`records/author-calls.md:545`,
  `:546`). The judge compiles each blob with each compiler as a child,
  `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <out>`, through `gj-run`, as
  Phase 72's does: an admit row wants exit 0 and an ELF that is non-empty and opens with
  `\177ELF`; a 0-byte compiler fails every admit row on the ELF and every refusal row on its
  diagnostic, so CK72's hole stays closed here; a refusal row wants a nonzero exit and its pinned diagnostic as the last
  stderr line; `i1`'s ELF runs and exits 0. A mutant compiler that did not build, or a refused
  edit, hands the base source in as its mutant source and the judge reads it red, as Phase 72.
- **Rows** (each a source of `tools/test/samples/e411/`, the probe of the named archive):

  | rows | want | what each holds |
  |---|---|---|
  | `a1`-`a11` | admit | GAP-23's sum and product (a1, a2), the mixed `band` sum (a3), signed `*` and `-` (a4, a5), `shl` at the top (a6), a byte plus one (a7), `x - 1` under `x >= 1` (a8), the three symbolic readings (a9-a11) |
  | `h2`, `h3`, `l1` | admit | LE94's h2 `(+ (* h 16) l)` and h3 `(bor (shl h 4) l)` at `seat-u8`; L1, `pt-pair`'s byte over two typed digits |
  | `lc1`, `L2`, `L3` | admit | LE94's c1; L2, `sh-split-go`'s `x` at the byte with `x0` in `[1, 256)`; L3, `sr-at-all`'s `lo` in `[0, 256]` with `n` at the byte (roots `mods/e411/shamir.chiral`, `shamir-refresh.chiral`) |
  | `c01`-`c10` | admit | the audit's controls: signed corners, `band` over a negative floor, the symbolic forms at a byte bound |
  | `i1` | runs to 0 | §5.1's instruction semantics |
  | `r1`-`r12` | refuse | each operation at the word's edge: `x + 1` from `[0, MAX]`, `x - 1` and `0 - x` at `MIN`, products past the word, `shl` at 63 and past 2^62, the mixed and signed controls one past, the symbolic readings one past |
  | `h3n`, `l1n-digit`, `l1n-mul`, `L2n`, `L3n` | refuse | L1 with `(shl h 5)`, `(- d 86)`, `(* h 17)`; L2 with `x0` floored at 0; L3 with `n` up to 256 |
  | `x01`-`x17` | refuse | `+`, `-`, `*` at both ends of the word, each corner overflowing alone, squares at 3,037,000,500, `MIN * -1` |
  | `s01`-`s08` | refuse | `shl` at 62 over `[0, 2]` and `[-3, 0]`, at 63, 64, 65, -1, a run-time count, at 1 below `-2^62` |
  | `b01`-`b08` | refuse | each bitwise rule over a negative floor, alone and over `-`, `shl`, `*` |
  | `y01`-`y15` | refuse | the one-step reading: an unbounded binder, shadowing `let` and lambda, case fields, a lower-only narrowing, the wrong direction, `=i` false, `x < x`, `<=i` at 256; `y08` and `y15` pinned on `E276`'s two escape diagnostics |

- **Mutants**, each one edit, the needle matched exactly once, each red set measured whole in
  this run (`remote.out`, the matrix) and again over the fixed fixtures by the audit (§7):

  | label | module | needle, replacement | what it breaks | red set |
  |---|---|---|---|---|
  | M1 | refine | `(case (and (ar-add-ok a1 a2) (ar-add-ok b1 b2))`, `(case true` | `+` computes a wrapped bound | r1 x01 x02 |
  | M2 | refine | `(true (c-atom c (s-le) (- h 1)))`, `(true (c-atom c (s-le) (- h 2)))` | `< n` read one too tight | r10 |
  | M3 | refine | `(case (and (and (ar-mul-ok a1 a2) (ar-mul-ok a1 b2)) (and (ar-mul-ok b1 a2) (ar-mul-ok b1 b2)))`, `(case true` | `*` computes a wrapped corner | r3 x08 x09 x10 |
  | M4 | refine | `(rng (ar-mn (ar-mn p q) (ar-mn r s)) (ar-mx (ar-mx p q) (ar-mx r s)))`, `(rng p s)` | an unordered pair, an inverted interval (FD-152 row 38) | r8 |
  | M5 | refine | M3's needle, `(case (and (ar-mul-ok a1 a2) (ar-mul-ok b1 b2))` | two corners tested of four | x09 x10 |
  | M6 | kernel | `(let (ix (- (- (ctx-len c) 1) lvl))`, `(let (ix lvl)` | the bounding binder's level read as an index | a9 a10 c03 c04 c07 L2 L3 y07 |
  | MT1 | refine | `(case (<i l 0) (true none) (false (some h)))`, `(some h)` | `ar-cl` hands a ceiling from a negative floor (E275's MT1 re-aimed) | b01 b02 b03 b04 b05 b06 b07 b08 |
  | MT6 | refine | `(h (case hi (none bt-top) ((some x) x)))`, `(h (case hi (none 255) ((some x) x)))` | a missing ceiling read as 255 (E275's MT6 re-aimed; it moved from Phase 72) | r1 y01 y02 y03 y04 y05 y06 y07 y09 y10 y11 y13 y14 |
  | MT7 | refine | `(constraint (some l) (some h) nil nil)`, `(constraint (some l) (some (- h 1)) nil nil)` | `ar-c` hands entails a ceiling one short (E275's MT7 re-aimed) | b08 l1n-digit r10 r7 r9 L3n y12 |

  In Phase 72, re-aimed: MT1 at `ar-cl`'s floor test, red [R1]; MT4 at `ar-of-c`'s emptiness
  test, needle `(case (<i h l) (true ar-word) (false (rng l h)))`, replacement `(rng l h)`, red
  [R7] (Phase 201 does not see it: no row there narrows a leaf empty, so it stays in Phase 72);
  MT7 as above, red [R6 R8]. MT2, MT3 and MT5 keep their needles and red sets. Each of E275's
  four re-aimed mutants is run and seen red: MT1 and MT7 in both phases, MT4 in Phase 72, MT6
  in Phase 201. The audit's four (M4, M5, M6, and MT1's re-aim) and the prototype's three (M1 to
  M3) are Phase 201's.
- **Cost:** ten compilers (the base and nine mutants) over 93 rows, 930 compiles, plus nine
  compiler builds of about 2 s each on shredtower.
- **Done when:** Phase 72 reads 22/0 and Phase 201 103/0 under the promoted binary, every
  mutant red on exactly its pinned set, the census shows no mover outside
  `tools/test/samples/e411/`, and C1 == C2 (or C2 == C3) is recorded.

## 5. Residue and links

- **Deliberately unbuilt:** `/` and `%`, GAP-23's residue with no owner
  (`records/lenses/gaps.md:324`); the relational half of M4's K-b, `E41`; a range through
  `let`, `E286` and `E307`; an application inside an atom, `enforcement/N22`.
- **For the session to place** (this run edits no arc, catalog or ledger):
  - a revisit of `E346`'s SPEC with this SPEC as trigger: F11's sum and difference tests and
    `tck-i64-min` restate `ar-add-ok`, `ar-sub-ok` and `ar-min`, which `check.chiral`'s
    `typing/refine` import already holds once `E411` lands; its product by `k >= 0` may stay its
    own (the floor-quotient correction at `:86` is exact where `ar-mul-ok` widens a product
    equal to `MIN`), or become `ar-mul` over `[k, k]`; its §2 count of `refine.chiral`'s names
    (`:74`) gains 21 and loses 3;
  - `docs/arcs/parts/checker-core-CK71.md` §5 question 9 and §7 name MT6's re-aim in Phase 72;
    it runs in Phase 201 (§2), a dated note on the design;
  - stale line citations after step 2: `docs/arcs/parts/checker-core-CK48.md:340`
    (`refine.chiral:191-202` becomes `:180-191`), and the six citations of `kernel.chiral` below
    `:1922` (§2), each moving by 24;
  - the owed `research` run (§2 *Prior art*);
  - Phase 201's module copies carry `E412`'s and `E84`'s forms, outside this element and
    counted in neither's sites: `mods/e411/prim.chiral`'s `pm-at` masks a `bget` read
    (`(band (bget bs i) 255)`, LE94's W class, `docs/arcs/parts/lowering-and-emit-LE94.md:719-721`),
    which drops when `E84` step 1 narrows `bget`; `pm-empty`'s `(bslice (pack-u32 0) 0 0)` and
    `u8`'s `seat-u8` body are slices `E412` replaces (`(str->bytes "")`, `pack-u8`). xtime's
    `(band (shl a 1) 255)` is the operation itself (`LE94.md:455`, §5c row 5). Owed: `E84`'s and `E412`'s
    SPECs each name these copies among their sites, so no mask over a `bget` read and no slice
    stays in Phase 201 after them.
- **Follow-on:** `E412` (`pack-u8`), whose rewrite of L1 to L3 this element unblocks.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK71`, `E275`, `E276`, `E41`, `E346`,
  `E363`, `E412`, `checker-core/CK72`, `lowering-and-emit/LE94`, `records/lenses/gaps.md`
  GAP-23, FD-255.

## 7. SPEC audit, 2026-11-22

`pipeline-audit` at SPEC level, at `fd19161f`; `lib/typing/kernel.chiral` still at `b3f9e7ea`,
`refine.chiral` at `45e285fd`, `refine-bits.sh` and `gate-refine-bits.chiral` unmoved since
`79d4a83c`. **Verdict: PASS**, seven FIXes, no FLAG.

**What holds.** Every `file:line` of §2 says what §2 says, apart from FIX 1. The design audit's
48 adversarial probes are all §4 refusal rows (x01-x17, s01-s08, b01-b08, y01-y15) and its ten
controls admit rows (c01-c10); the matrix has 93 rows, 28 admitted and 65 refused under C1, 63
of them on `load: cannot prove refinement` and `y08`, `y15` on `E276`'s two escape diagnostics.
MT6's re-aim survives Phase 72 (`remote.out`: 22/1, R5's `[65536, 255]` read as the word by
`ar-of-c`) and kills thirteen rows of Phase 201 (r1 y01-y07 y09-y11 y13 y14); Phase 72 keeps six
mutants with byte-identical pins. The retiring commit edits the judge's header, `gbt-pinned`,
`gbt-what`, `gbt-mut-names` and M0, all named in step 2. No `pack-u8` is left in the samples,
so `E412`'s prelude extern meets no redeclaration. Phase 201's front end takes the module per
mutant, as M6 edits `typing/kernel`. Every mutant was built and run on shredtower through
`tools/contain/remote.sh`, never on this VM, each needle counted once in the patched file (`run.sh`'s
`mut`), each compiler distinct from C1, and every red set in §4 is the matrix's. Phase 201 is
free (no `run_phase 201`, no other SPEC naming it). The order holds: `E412`'s ledger row waits
on `E411` built (`docs/elements/ledger.md:665`), and §5 names the revisit `E346`'s SPEC owes for
F11's `ar-add-ok`, `ar-sub-ok` and `ar-min`. Prior art: FD-255 pins Go's and eBPF's overflow
widening; Cousot and Cousot, a wrapped-interval paper and Liquid Haskell's `Int` wrap stay owed
to a `research` run, as §2 says.

**Under the standing direction** (`docs/arcs/lowering-and-emit-arc.md`, last section). L1 to L3
prove with no mask and no conversion; a symbolic fact dropped at an arithmetic node only widens,
so it refuses and never proves. Three things in the fixtures did not meet it, and FIXes 4 and 5
answer them: admit rows called externs no routine implements, `c04` took a byte bound from an
extern conjuring a `Box n`, and `u8` declared `le96-to-byte`, a byte conjured from any `I64`.
The module copies' `bget` mask and slices are `E84`'s and `E412`'s forms, placed in §5.

**Re-measured** on shredtower through `tools/contain/remote.sh -c HEAD` at `bdc6505b` (kernel
and refine unmoved), promoted `5682ca7b0891c5de`, over the fixed fixtures: C1 == C2 at
`c772b85b8f621ccc`, every mutant compiler's hash as the SPEC's run, and all 1,395 cells of the
matrix identical but one: M6 now refuses `c04`, whose `n` is a parameter at a level that differs
from its index. Peak 711 MB. Archive, sources and logs, no ELF:
`records/probes/session-5ac3cc62-e411-audit.tar.xz`.

**FIXes.**
1. §2 and step 2 named the judge's why-text table `gbt-why`; it is `gbt-what` (`:215`), and
   `:34`'s line naming MT6 and MT7 as the SPEC audit's two is reworded in step 2.
2. §2's `E346` row listed `ar-mul-ok` among the names F11 restates; §5 keeps the product its own
   case, and the row now reads as §5.
3. §4's M2 replacement and M3's and M5's needle were prose; each is the literal string `run.sh`
   applied.
4. `LE84`'s rule 2: the sink family and `seat-u8` defined in the fixtures, `seat-u8` once in
   `u8`; `c04` and `y13` take the box as a parameter (§2, step 1).
5. `le96-to-byte` deleted from `u8`: no row calls it and `LE96` is closed.
6. M6's red set gains `c04` (§4, step 3); step 1's sources come from this audit's archive.
7. Step 1's size: 1,236 lines, `i1` 38.

**Next:** implement, from step 0.
