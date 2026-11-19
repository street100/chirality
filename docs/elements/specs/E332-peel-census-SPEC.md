---
element: E332
slug: peel-census
title: "**The peel census: what the live type translation excludes, measured and gated**"
design: arcs/parts/enforcement-N14.md
status: audited
updated: 2026-11-18
---

# E332 SPEC: **The peel census: what the live type translation excludes, measured and gated**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N14.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written against HEAD `59b48619`, promoted binary `bin/chirality-bin` `fcaa7e2e…`
(2,118,008 B). Every measurement below was taken 2026-11-18 on that tree with a
scratch probe of step 1's shape (front-load, closconv, bridge-sig, the extern and
data walks, back-program), built by the promoted binary and run under
`tools/contain/contain.sh -m 1536` with `ulimit -s unlimited`. The probe is not
committed; step 1 is its committed form.

## 1. Deliverable

- **After this runs:** a committed root, `prog/peel-census.prog`, runs the front
  half over any program and prints every declaration the live type translation
  refuses, by position (codomain, kept domain, body, extern signature, data
  field) and by failing leaf, reading E243's `sk-peel` records where the peel
  writes them, beside `back-program`'s skip channels classified through
  `skwhy-tag`; and Phase 130, a native judge on E208's floor, runs it over every
  compile root in the tree and blocks on any refused declaration or skip the
  residue file `tools/test/census/peel-residue.chiral` does not list with its
  reason and owning row, on a stale entry, and on an entry with no reason or no
  owner ([[decisions/decision-census-gates]]).
- **Chosen shape:** Shape D of the design, the costed choice stated and
  instrumented (`docs/arcs/parts/enforcement-N14.md` §5, "Chosen: Shape D").
  `term->ntalty` (`lib/lowering/compile-front.chiral:87-118`) is the translation
  measured; `ttype` (`lib/lowering/upper/lower.chiral:35`) stays where it is,
  with no caller, and its fifteen names leave inside E184's build cycle
  ([[decisions/decision-def-partition]] §5).
- **Non-goals:** no file under `lib/` changes, so no compiler generation is
  owed. The census closes nothing: the `Pty` and `Secret` regions stay refused
  until their owners land (§5). It does not re-pin or replace
  `tools/test/opt-census.sh` (PRB-226, §5). It does not run compile-all's second
  round, E270's entry judgment or E315's compile-all refusal (§2). It does not
  split `le-skip` from erase refusals inside `sk-extern` (E184's, §5).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the gate's form, `records/author-calls.md:546` (ruled 2026-10-03) | `tools/test/peel-census.sh` at 300 to 450 lines, the residue check and the view in the script (design §6, Size) | every new gate is chirality; a script is a front end that lists inputs and builds the judge, and judges nothing (`:546`, `:547`; `tools/test/judge.sh:1-26`) | **constrains**: the judgment moves into `prog/gate-peel-census.chiral`, built by `judge_build` (`tools/test/judge.sh:51-58`, three arguments: root, entry, output path); the script shrinks to a front end of about 140 lines |
| the judge's closure, `records/author-calls.md:545` | not named | "its import closure holds no module that defines what it judges"; every tracked judge imports `prelude/*`, `ports/*`, `runtime/proc`, `evidence/*` and its residue key (`prog/gate-registration.chiral:66-75`) | **constrains**: the census and the judge are two roots. The census imports `lowering/compile-front` and `lowering/compile-back` and is built with `$CC` as a program under test (the `elf` helper's role in E243's front end); the judge imports no `lowering/` module and runs the census's ELF as a child |
| a child fed a blob, `lib/evidence/gate-judge.chiral:137-140` | not named | a `gj-run` child inherits the judge's stdin, already read to EOF | **constrains**: each census run is `gj-run-argv` over `/bin/sh -c 'exec "$0" <"$1"' <census-elf> <blob>`, the redirect form `prog/gate-arm-own-type.chiral:22` and `prog/gate-dep-seat.chiral:21` use |
| the entry, `lib/lowering/compile-front.chiral:517-534` | "runs the front half over any program" (catalog) | `front-load` (`:517-527`) is the load and the two check-time gates; `front-round` (`:528-529`) is `(bridge-sig (closconv-sig-x sig ex) name)`; `compile-front` composes them at `ex = nil` | **constrains**: the census calls `front-load`, then `closconv-sig-x sig nil` and `bridge-sig` on the result itself, because the extern and data walks need the `CCOut`'s Sig (`lib/lowering/upper/closconv-driver.chiral:148`), which `front-round` does not return. That is round one; `ca-round` re-enters only on `elf-err` (`lib/lowering/compile-all.chiral:58-61`) |
| defs, `peel-globals` `:361-369`, record at `:368`; `peel-why` `:345-357` | read E243's `sk-peel` records | every dropped def files `(sk-peel nm (peel-why …))`; `peel-why` answers `codomain: <leaf>`, `parameter <k>: <leaf>`, `body` or `body: <term>` | agrees. The census parses that prefix into its position token and keeps the rest as the leaf |
| the entry refused, `bridge-sig` `:482-491` | not named | on `has-def` false `bridge-sig` answers `fr-err` with the records folded into the message (`:488-489`), and no `NDef` list | **constrains**: on `fr-err` the census calls `peel-globals` with `bridge-sig`'s own arguments (`:487`) to print the records, and runs no back half for that root. Measured once: `tools/test/samples/e243/q9_kepttype.prog` (two records, `compile-main` body and `keep` parameter 1) |
| externs, `prim->n` `:464-471` | the extern position counted | `prims->n` (`:472-476`) drops a refused extern with no record | **constrains**: the census walks `sig-prims` itself and explains each refusal with compile-front's own `why-doms` (`:302-309`) and `why-ty` (`:285-290`) |
| data fields, `datas->n-k` `:390-397`, `field-tys->n` `:374-381` | the data-field position counted (design M3's note) | drops a data type with any refused field, no record | **constrains**: the census walks `sig-datas` (`lib/surface/data.chiral:32-34`) and names the first refused `<ctor>.<field>` with `why-ty`. Its count is checked against `bridge-sig`'s own `datas` length (row F2), so a walk that drifts from `datas->n-k` reddens |
| the back half, `back-program` `lib/lowering/compile-back.chiral:341-351`, `BR` `:133` | skip channels classified through `skwhy-tag` | the skip list is seeded with `dsk` (`:351`), which carries closconv's `sk-defunc` and the peel's `sk-peel` records (`compile-front.chiral:491`); `back-program` adds `sk-extern` (`le-skip` and `filter-erasable` both) and `sk-callee` (`prune-pass`); `br-err` has one producer today, E265's seam check (`:346-347`) | **constrains**: peel sites come from `dsk`'s `peel` records, skip sites from `dsk`'s `defunc` records plus the back half's `extern` and `callee` records, so no record counts twice. `le-skip` and erase refusals are indistinguishable by tag (`lib/lowering/skip-diag.chiral:28-29`), so the census reports `extern` as one channel |
| `skwhy-tag`, `skwhy-detail`, `skip-diag.chiral:15-41` | the classifier | four `SkReason` arms, four tags | agrees |
| the site's identity, `decision-census-gates` "names its `file:line`" | one residue line per refused declaration | a name is declared once per program (E328); generated names (`$clo`, `$applyn<k>`, `$p…`) have no source line; one `lib/` declaration is refused in every root that imports it (the five `ports/pty` sites in 123 roots) | **constrains**: a site is keyed by its declaring module and name, read by `evidence/blob-owner` (`lib/evidence/blob-owner.chiral:142-146`, `:224-238`) in the census process; the line is printed in the view and kept out of the key, as `tools/test/census/gate-reach.chiral` keys on paths. A name the root defines (`bo-root-key`, `:52`) or nothing defines takes the root's path as its owner. Measured: `bo-owners` over the compiler's blob in 0.26 s at 30 MB peak |
| the gate's population | M2's `prog/` and `prog/samples/` (63 roots) | `send-revealed` refuses only through `tools/test/samples/` (E243's census, design M2's note); 13 roots resolve only with their own directory and its `mods/` as roots (`tools/test/samples/e257/`, `e314/e314_reg.prog`, `e39/c09`, `c15`, `c22`) | **constrains**: the population is every `.prog` under `prog/` and `tools/test/samples/`, recursively, that defines `compile-main`, resolved over `lib:prog:tools/test:tools/test/census:<dir>:<dir>/mods` |
| the view's readings, `records/census-readings.md` | not named | E208's G9 compares each node against the last `CR-reach` row and only a witness writes the file (`:16-21`) | **constrains**: the judge reads the last `CR-peel-<n>` row; `peel-census.sh --record` appends the next one in a new `## Peel (E332)` section at the file's end |
| the reach census, `prog/gate-registration.chiral:33-50` | not named | G7 and G8: a judge is named by a `judge_build` call on a non-comment line of a run-set script; G9: every top-level `prog/*.prog` is named by a non-comment line of a run-set script | **constrains**: `peel-census.sh` names `prog/peel-census.prog` and `prog/gate-peel-census.chiral` on non-comment lines, the second only in its `judge_build` call. The census root carries no `evidence/gate-judge` import (G7's M11) |
| the phase number, `tools/test/run-tests.sh:357-363` (the ruling) and its `run_phase` lines (`:152-434`) | the first number free at build time (ruled 2026-09-06) | `run_phase` lines dispatch 3 to 122; SPECs claim up to 129: E331 128, and E334 129 (`docs/elements/specs/E334-calling-convention-on-functions-type-SPEC.md:427`, committed `bdee2ead`, before this SPEC; E336's SPEC reads Phase 129 as E334's); 21-23 are Lane B's (G6); 8-12 are owed to unported old-tree phases. 130 appears in no SPEC, design, `records/` file or `run-tests.sh` | **constrains**: Phase 130. Step 0 re-greps; a SPEC written since that claims 130 moves this to the next free number |

- **Constraints carried into §3:** two roots and a front end; the census composes
  `front-round`'s two calls; the `fr-err` fallback through `peel-globals`; the
  extern and data walks with F2's arithmetic beside them; sites keyed by owner
  module and name through `blob-owner`; the recursive population and its resolve
  roots; `CR-peel` readings; Phase 130.
- **Two scope consequences, stated.** The catalog row makes the census print the
  skip channels beside the region, and [[decisions/decision-census-gates]]
  rejected printing a reading that no residue accounts for ("pin the gated
  invariant and print the other readings" was the option refused). So the residue
  covers both families. And the population carries fixtures whose refusal is
  their own subject (E243's `e243/`, E256's `e256_*`), so the residue carries
  them with that reason. At `59b48619` that is **172 sites, about 120 of them
  owned by a fixture root or fixture module**, against the design's sizing of
  "one line per refused declaration" over a region it measured as three externs.
- **Refusals:** none. Every target admits Shape D.

### Measured at `59b48619`

**Population.** 473 roots; all resolve. 127 stop at load and carry no site.
346 reach the peel: 345 lower their entry, one (`e243/q9_kepttype.prog`) does
not.

**The region** (the translation's refusals). Over the 345: 88,697 globals =
88,671 lowered + 26 `sk-peel` records, exact on every root. Over the 346:
21,235 extern signatures, 20,746 lowered, 489 refused; 16,820 data
declarations, 16,510 lowered, 310 refused. Deduplicated by owner and name, **30
sites** (28 printed by the probe plus q9's two), by leaf:

| leaf | sites | owners |
|---|---|---|
| `Pty` | 8 | `ports/pty`: `adopt-pty` (codomain), `pty-close`, `pty-read` (domain 1), `PtyAcqR` (`pty-ok-c.p`), `PtyReadR` (`pty-bytes.p`), each in 123 roots; `capability/session`: `PtyVec` (`pv-cons.hd`), `pv-push`, `read-once` (domain 1) |
| `Secret` | 4 | `capability/secret`: `secret-seal` (codomain), `secret-reveal`, `secret-wipe`, `send-revealed` (domain 1), 9 roots each |
| `Secret` through a fixture | 6 | `samples/e315/e170-secret-out` `pe-secret-out`; E243 fixtures `useB` (four roots, `Box: Secret`), `useD` (`D: Secret`) |
| `(type 0)` and `SecT` | 7 | E243 fixtures `SecT` codomain (three roots), `useB` (`Box: SecT`, `Buf: SecT`, three roots), q9's `keep` |
| `Region` | 2 | `e39-c22` `c22` (`Box: Region`); `$clo` field `$p0_0_1.cap0`, made by closconv in `e258_v_variable_block.prog` |
| body `I64` | 3 | `usep` in `e256_erased_arg.prog` and in `samples/e315/e256-erased-unused`; q9's `compile-main` |

**The skip channels.** 304 `extern` records, 151 `callee`, 43 `defunc`, **142
sites**: `extern` 74 (22 owned under `lib/` or `prog/`, among them `foldl`,
`foldr`, `map-list`, `filter`, `find`, `any-list`, `ms-merge`, `dd-skip`,
`row-lub`, `set-has` "higher-order application", `x64` and `listing` "lambda
stays upper", `mach-galo` and `mach-gbnw` "body is not a lambda chain",
`alloc-growing` "reference stays upper: mach-galo", `supervise-step` `time-mono`,
`fire-earliest` `notify`, `puffer-close` `port-close`), `callee` 65 (8 under
`lib/`), `defunc` 3 (`mach-galo`, `mach-gbnw`, fixture `pick`). `br-err`: none.

**`prog/compiler.prog`.** 1,975 globals, all lowered; 87 externs, 84 lowered
(the three `Pty`); 227 data, 225 lowered (`PtyAcqR`, `PtyReadR`); four `extern`
skips and two `defunc`. `bin/chirality run prog/optimizer-census.prog` over the
same blob reads `tfns=2045 ok=1984 err=61 defs=1975 skipped=4`: its `defs`
and `skipped` agree with the census's lowered count and its four `extern`
records. The agreement is noted and not gated (§5, PRB-226).

**Cost.** The whole population, blob resolution included, 2 min 19 s wall,
peak 401 MB; `prog/compiler.prog` alone 2.5 s, 365 MB. The three lib mutants
of §4, each a census ELF over a scratch `lib/` plus two roots, 13 s together,
peak 385 MB. A census ELF builds in 1.6 s.

### Prior art

FD-16 surveyed seven production compilers and found every type translation
total on its input or aborting the whole compilation, the drop-one-definition
position unoccupied, the one production partiality a HotSpot C2 bailout that
keeps the refused method running. This tree occupies that position, and the
census is what states it with a number. FD-20 makes a total type translation the
precondition of writing a typed preservation claim; the census names the region
the translation is total over. FD-200 records translation validation re-checking
each run per pass, which is the gate's form one level down: a re-derivation on
every run instead of a figure carried forward. FD-21 found every surveyed system
giving a created definition its own identity; the census keys a generated name
(`$clo`, `$applyn<k>`) to the root whose passes made it, for the same reason.

The residue file's form is settled by [[decisions/decision-census-gates]] and no
`FD` row pins how published tools carry a committed suppression baseline. Queries
run over `records/findings.md`: `phpstan`, `rubocop`, `eslint`, `suppression`,
`baseline file`, `allowlist`, all empty. **Owed research, not blocking the
SPEC:** how linters and type checkers keep a baseline of accepted findings and
treat an entry that no longer matches (PHPStan's baseline with its unmatched-
ignore report, ESLint's bulk suppressions, RuboCop's generated todo file). The
decision is settled, so the row would compare and not decide.

## 3. Change plan (ordered, commit-sized)

### Step 0: base, order, re-reads (no edit)

- Build on the tree as it stands when this step runs, in a worktree of HEAD if
  other lanes hold uncommitted hunks. Record HEAD and the binary's hash.
- Re-read every `file:line` in §2 on that base. Re-grep `run_phase` lines and
  every SPEC for `run_phase 130` / `Phase 130`.
- Take the compiler blob's hash, `chirality_blob_file "lib:prog"
  prog/compiler.prog | sha256sum`, with a non-empty check. Step 3 compares it.
- Re-count CM1, CM2 and CM4's needles (§4) in the base's
  `lowering/compile-front.chiral`: each must occur once. A needle that no
  longer occurs once is re-taken from the base's line, with its replacement,
  before step 2 writes the front end; E315 b and E328 both rewrite
  `peel-globals`, CM4's target.
- Order-conditional lines, each read on the base:
  - **E271, built** (`b3f9e7ea`, promoted binary `e6a7a6cb`, after this
    SPEC's measurement): `check-refine` refuses an uninhabitable written
    refinement at load, a change to `lib/typing/kernel.chiral` and
    `lib/typing/diag.chiral` only. Roots move from the peel to `load`; no line
    §2 cites moves. The census's counts are re-taken at step 2, not edited.
  - **After E270:** the entry judgment lands in `compile-all.chiral:65-69` and in
    `compile-front`'s body (`compile-front.chiral:530-534`). The census calls
    `front-load` and never `compile-front`, so the judgment does not reach it;
    re-read `front-load` and `front-round`, which shift by line only.
  - **After E266:** emit only. Nothing the census or the judge reads moves.
  - **After E176:** an out-of-range `str-sub` traps. Every `str-sub` and
    `bslice` in the two new roots is guarded in range (E314's discipline).
  - **After E315 b to d:** `filter-erasable` (`compile-back.chiral:188-197`)
    records every erase failure, erase's reason verbatim
    (`docs/elements/specs/E315-def-refused-unlowerable-SPEC.md` §3 b), so new
    `extern` skip sites appear where today a drop is silent; compile-all gains
    the root-def refusal, which the census does not run. The residue is written
    after, from step 2's run. Step b also gives `peel-globals` a list of names
    already walked, passed `nil` by `bridge-sig`, and an entry whose name is in
    it yields no NDef and no record. So the census's `peel-globals` fallback
    (step 1, item 5) copies `bridge-sig`'s call as the base spells it, and
    `globals` counts the entries the peel walks, the first of each name, so F2
    stays an identity. `CCOut` and `FR` keep their arity (E315 SPEC §2).
  - **After E328:** a declare never defined refuses at load, so roots move to
    `load`. A global's entry body becomes a `GBody`, so `peel-globals`'
    parameter type and its destructuring change, and a `gb-declared` entry
    files `sk-peel` "declared and never defined" (E328 SPEC §2,
    `peel-globals` row). The census never destructures an entry; its fallback
    call and CM4's needle are re-read on the base.
  - **After E283:** `back-program` and `back-program-x` answer `br-err` for a
    def body read past its frame (`docs/elements/specs/E283-closed-frame-SPEC.md`
    §1), a second producer beside E265's. The census prints it as a `back-err`
    site and runs no skip walk for that root. E283 expects none over its corpus;
    one found is a site with owner `lowering-and-emit/LE37`. `back-program`'s
    lines move.
  - **After E331:** `blob-owner` gains `bo-carried`, additively
    (`docs/elements/specs/E331-import-scope-SPEC.md`, "`evidence/blob-owner`
    taught, additively"); re-read `bo-read`, `bo-owners` and `bo-owner`. The
    loader refuses an unimported name, so roots may move to `load`, and the two
    new roots import the owner of every name they use (for the census,
    `lowering/upper/closconv-driver` for `closconv-sig-x` and `CCOut` and
    `lowering/skip-diag` among them; read each with `bo-owner` over the census's
    own blob). The judge names the ports it uses in place of the `ports/ports`
    façade, as E331 repairs `evidence/gate-judge` (E331 SPEC §2, the two-owner
    sites).
  - **E243's gate** (Phase 46, `tools/test/samples/e243/`, uncommitted in another
    lane at `59b48619`) is not an ordering dependency. Its 19 fixtures are in the
    measured population when on disk; their sites enter the residue only if the
    fixtures are on disk when step 2 writes it.
- **Size:** none.

### Step 1: the census root

- **Target:** `prog/peel-census.prog`, new, outside `prog/compiler.prog`'s
  closure. Imports `prelude/prelude`, `prelude/string`, `lowering/compile-front`,
  `lowering/compile-back`, `evidence/blob-owner`, `ports/stdio`, `ports/fd`.
  Every top-level name prefixed `pce-`.
- **Change:** a header in the arc's form (what it measures, that it asserts
  nothing and always exits 0, the output grammar, the rule that the judge
  compares), then:
  1. read the blob off fd 0 (`prog/optimizer-census.prog:58-63`'s loop);
  2. `bo-read` the same text and `bo-owners` once; an owner prints as the key,
     `<root>` (`bo-root-key`), or `<made>` when `bo-owner` answers `""`;
  3. `front-load`: on `fl-err m` print `root load` and `load <m>` and stop;
  4. `cc = closconv-sig-x sig nil`; from `cc`'s Sig take `km = kmap-of
     (sig-datas sig)`; walk `sig-prims` with `prim->n`, explaining each refusal
     with `why-doms` over `ty-kept-doms` then `why-ty` over `ty-cod`; walk
     `sig-datas` with `ctors->n`, explaining each refusal by the first field
     `term->ntalty` refuses, through `why-ty`;
  5. `bridge-sig cc "compile-main"`. On `fr-ok defs datas prims ports dsk`: peel
     sites from `dsk`'s `peel` records, `defunc` skip sites from `dsk`'s
     `defunc` records, then `back-program defs datas prims dsk`; on `br-ok`, the
     `extern` and `callee` records of its skip list; on `br-err m`, one
     `back-err` line. On `fr-err`: `peel-globals` with `bridge-sig`'s arguments
     (`compile-front.chiral:487`, as the base spells the call: step 0, E315 b
     and E328) for the records, `root entry-refused`, no back half;
  6. print, in this order:

  ```
  root lowered | entry-refused | load
  load <msg>                                            (load only)
  count globals=<n> lowered=<n> peel=<n> externs=<n> externs-lowered=<n> externs-refused=<n> datas=<n> datas-lowered=<n> datas-refused=<n>
  site peel <owner> <name> <position> | <leaf>
  site skip <owner> <name> <tag> | <detail>
  site back-err <owner> | <msg>
  skips extern=<n> callee=<n> defunc=<n>
  ```

  `globals` is the entries the peel walks (every entry before E315 b, the first
  of each name after it: step 0); `lowered` is `bridge-sig`'s `defs` length (q9:
  `peel-globals`' list); `peel` is
  the record count; `externs-lowered` and `datas-lowered` are `bridge-sig`'s
  `prims` and `datas` lengths (absent on `entry-refused`: printed `-`), and the
  `-refused` figures are the walks' own counts. `<position>` is `codomain`,
  `domain-<k>`, `body`, `extern-codomain`, `extern-domain-<k>` or
  `field-<ctor>.<field>`; `<leaf>` is the text `peel-why` or `why-ty` gives after
  the position, verbatim.
- **Check, by hand, one contained run each:** over `prog/compiler.prog` the
  `count` line reads `globals=1975 lowered=1975 peel=0 externs=87
  externs-lowered=84 externs-refused=3 datas=227 datas-lowered=225
  datas-refused=2` and five `site peel ports/pty` lines, at `59b48619`'s figures
  or the base's; over `tools/test/samples/e170_port_twin.prog`, peel sites
  `capability/secret send-revealed domain-1` and `samples/e315/e170-secret-out
  pe-secret-out domain-1`. `git diff lib/` empty; the compiler blob's hash equal
  to step 0's.
- **Size:** M, 260 to 320 lines (the probe is 140 without header, owner
  mapping, position parsing or the fallback; `prog/optimizer-census.prog` is 225).

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

Neither new root is in `prog/compiler.prog`'s closure, so no compiler source
changes and no generation is owed ([[working-discipline]], "Everything that is
not the compiler has no ceremony"). The check is the compiler blob's hash,
byte-identical to step 0's after steps 1 and 2, and an empty `git diff lib/`.

### Step 2: the judge, the front end, the residue, Phase 130

- **Targets:** `prog/gate-peel-census.chiral` (new, entry
  `gate-peel-census-main`), `tools/test/peel-census.sh` (new),
  `tools/test/census/peel-residue.chiral` (new, key `peel-residue`),
  `tools/test/run-tests.sh` (one `run_phase` line).
- **The front end** (header in the form of `tools/test/registration.sh:1-30`:
  suite phase 130, what it lists, no `timeout`, every deadline the judge's):
  1. build the census ELF from `prog/peel-census.prog` with `$CC` over `lib/`;
  2. list the population (§2) and resolve each root once into a scratch blob;
     a root that does not resolve is handed in with an empty blob path;
  3. the mutants of §4: for CM1, CM2, CM4 a census ELF built over a scratch
     `lib/` with one edit to `lowering/compile-front.chiral`; for CM3 one built
     from a scratch copy of `prog/peel-census.prog` with one edit; M0 a census
     ELF over an unedited scratch `lib/`. Each edit is refused unless its needle
     occurs once and the file changed (E243's front end, `edit`); a refused edit
     hands the base source as the mutant's, which the judge reads red;
  4. `judge_build "$REPO/prog/gate-peel-census.chiral" gate-peel-census-main "$S/judge"`
     (`tools/test/arm-own-type.sh:114`'s form), then the judge, last, with lines
     on stdin. The front end always hands `mode full`, so Phase 130 runs all
     twelve rows of §4, the mutants among them:

  ```
  census <elf>                     the census ELF over lib/
  root <path> <blob>               one per root, <blob> empty if it did not resolve
  repo <path>   readings <path>    records/census-readings.md
  mode full                        run the mutant rows
  mut <label> <elf> <base-src> <mut-src>
  record yes / date <d> / commit <c>    only under --record
  ```

- **The judge** (header listing every row and mutant, needles assembled so its
  own text trips nothing, `prog/gate-registration.chiral:62-64`'s rule). Imports
  `prelude/*`, `ports/ports` (the ports it names once E331 lands: step 0),
  `runtime/proc`, `evidence/expect`, `evidence/gate-judge`, `peel-residue`; no
  `lowering/` module. It:
  1. runs the census once per root through `gj-run-argv` over the `/bin/sh`
     redirect (§2), deadline 120 s per root;
  2. forms each site: `peel <owner> <name> <position> <leaf>`, `skip <owner>
     <name> <tag> <detail>`, `back-err <owner> <msg>`, with `<root>` and
     `<made>` replaced by the root's path; deduplicates; keeps per site the roots
     that found it;
  3. accounts the site list with `gj-residue` (`lib/evidence/gate-judge.chiral:349-351`)
     against `peel-residue-entries`;
  4. prints the summary line `census roots=<n> load=<n> peel-reached=<n>
     entry-refused=<n> globals=<n> lowered=<n> peel=<n> externs=<n>/<n>
     datas=<n>/<n> sites peel=<n> skip=<n> back-err=<n>`, a leaf table (leaf,
     sites, roots), and the view: on a failure the tree family, owner module,
     site, holding only the blocking items, each with why it blocks and the fix
     (the entry line to add, ready to paste, or the entry to delete, and the
     declaring `file:line`, found by reading the owner's file for the line that
     opens `(def <name>`, `(extern <name>` or `(data <name>`); on a pass the full
     tree, each node with its root count and its change since the last `CR-peel`
     row;
  5. under `record yes`, appends `CR-peel-<n+1>` to `records/census-readings.md`
     and sets the previous row `RETIRED` with a pointer forward (G9's protocol,
     `prog/gate-registration.chiral:1042-1254`); `measured:` carries the summary
     figures then every site as `<site>=<roots>`;
  6. runs the rows of §4 and ends with `gj-tally`.
- **The residue,** written from the first green census run on the build base,
  one `gj-entry` per site (`tools/test/census/gate-reach.chiral:33-40`'s form),
  every owner a roster row read and cited in the header. A def that E315's
  limit rows already home (`docs/elements/specs/E315-def-refused-unlowerable-SPEC.md`
  §3 step e) takes that row's owner, so the two residues name one owner:
  `send-revealed` `custody-executes/CU2`; `supervise-step`'s `time-mono`
  `clock/TI2`; `fire-earliest`'s `notify` and `puffer-close`'s `port-close`
  `tool-authority/TA15`; the `prog/demo/` crossings `sys-face/SF4`, `SF3` and
  `native-window/W5`; `passman-min`'s `secret-seal` `custody-executes/CU5`.
  Its limit 2 (`pv-push`, `read-once`) has no owner yet, so those take the
  class below. Otherwise the owner by class, each verified against the arc at
  write time:

  | class | owner |
  |---|---|
  | `Pty` leaf, `pty-close` | `terminal/TM1` |
  | `Pty` leaf, `adopt-pty`, `pty-read`, `pv-push`, `read-once` | `terminal/TM2` (the inventory of the eleven tty and pty crossings) |
  | `Pty` leaf, a data field (`PtyAcqR`, `PtyReadR`, `PtyVec`) | `lowering-and-emit/LE48` |
  | `Secret` leaf under `lib/` (`capability/secret`) | `custody-executes/CU2` (`docs/arcs/custody-executes-arc.md:164`: `Secret` gets a carrier, so `term->ntalty` stops answering `(none)` and `prim->n` stops dropping the three externs) |
  | a fixture's refusal that is its own subject | the row of the element whose gate runs the fixture: E243 `lowering-and-emit/LE34`, E256 `enforcement/N63`, E258 `memory-discipline/M9`, E39 `enforcement/N25`, E315 `baseline-alignment/AL12`; the `_wip` fixtures a row of [[arcs/orchestration-engine-arc]] or of the lowering lane, to which `docs/arcs/checker-core-arc.md:384-386` gives them |
  | `extern` skip, a term-level reason (`higher-order application`, `lambda stays upper`, `body is not a lambda chain`, `reference stays upper`, `call target not lowered`, `partial application`, `prim stays upper`, `case on unknown data`, `con: unknown data`) under `lib/` or `prog/` | `enforcement/N1` (E184's def-fate sum states each def's fate) |
  | `extern` skip, an extern op E315's limit rows do not home | the `sys-face`, `terminal`, `clock` or `tool-authority` row that gives that crossing its lowering, read in the arc |
  | `callee` skip | the owner of the callee's own site |
  | `defunc` skip | `enforcement/N4` (E187) |

  A class no row above covers is a site the implementer homes by the arc
  rosters before the residue lands ([[records/author-calls]]'s clerical rule:
  opening a row is not a ruling).
- **`run-tests.sh`:** `run_phase 130 "the peel census, every refusal accounted (E332)" peel-census.sh`, with a one-line comment naming the 2026-09-06 ruling.
- **Size:** L. Judge 500 to 600 lines (`prog/gate-dep-seat.chiral` 604,
  `prog/gate-test-floor.chiral` 858, the readings protocol from
  `gate-registration`); front end 130 to 160; residue about 200 (172 entries at
  `59b48619` plus header).
- **Check:** `bash tools/test/peel-census.sh` alone, contained at the default
  3072 MB cap, reads every row ok; then the suite once, by the one agent on the
  gate.

### Step 3: the reading, the statement, the records

- **Targets:** `records/census-readings.md` (by `bash tools/test/peel-census.sh
  --record`, never by hand: the new `## Peel (E332)` section with `CR-peel-1`
  at the end of the file); `records/enforcement-arc.md` (one EN row appended at
  the end, carrying the design's M1 to M7 and this SPEC's population reading);
  `docs/arcs/enforcement-arc.md` requirement 2 (`:53`), one paragraph naming the
  region (30 sites in five leaves), its owners, the five skip producers, and
  the correction of the `N14` roster title's `ttype` and
  `compile-back.chiral:268-270` citation onto `term->ntalty` and the `le-skip`
  arm (`compile-back.chiral:273-274` at `59b48619`; design §5 Q9); the roster row to `built` with the date and the reading;
  `docs/definitions/status-ledger.md`, the new instrument on its rung.
- **Change:** prose and one witness-written row. The ledger sentence at
  `status-ledger.md:233` is named for a `doc-audit` and left (design Q9).
- **Check:** `ledger-lint` once, by the orchestrator; the compiler blob's hash
  equal to step 0's.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no instrument re-derives the region; Phase 130 absent. At
  `59b48619` the scratch probe reads 473 roots, 30 region sites, 142 skip sites,
  zero `br-err`, F2 exact on all 345 entry-lowering roots.
- **Expected:** `peel-census: 12 passed, 0 failed`, the summary line at the
  base's figures, and the full tree with no blocking item.
- **Named phase:** Phase 130, `tools/test/peel-census.sh`.
- **Rows:**

  | row | checks | red when |
  |---|---|---|
  | F1 | every root resolved and every census run exited 0 with a `root` line and, past `load`, a `count` line | a root did not resolve, a run timed out, was signalled or printed no header |
  | F2 | per root: `globals = lowered + peel`; `externs = externs-lowered + externs-refused`; `datas = datas-lowered + datas-refused` (`entry-refused`: the first only) | a def leaves the peel with no record, or a walk drifts from `prims->n` or `datas->n-k` |
  | G1 | `gj-residue` over every site | an unlisted site, a stale entry, an entry with no reason or no owner |
  | M0 | a census ELF over an unedited scratch `lib/`, over the mutant subset | its sites differ from the base run's on those roots |
  | CM1 | `porttype-word?` loses `Fd`: needle `(str-eq n "Fd")`, replacement `(str-eq n "Fd-mutant")` | no site with leaf `Fd has no runtime carrier` is added, or a base site is removed. Trial: five added on each subset root (`adopt-fd`, `fd-close`, `sock-send-fd`, `PoolR`, `SendFdR`) |
  | CM2 | `porttype-word?` gains `Pty`: needle `(case (str-eq n "Sock")  (true true)`, replacement `(case (str-eq n (case (str-eq n "Pty") (true "Pty") (false "Sock")))  (true true)` | the removed set is not exactly the subset's `Pty`-leaf sites. Trial: the five `ports/pty` sites removed on both roots, none added; an added skip site, the refusal moving to emit (design §4 Shape F), is printed |
  | CM3 | the census's data walk answers no refusal: in the scratch census source, the `pce-` function that walks `sig-datas` returns its accumulator unchanged on `none` | the subset's data-field sites are not all removed, or F2 stays green on `prog/compiler.prog` |
  | CM4 | `peel-globals` files no record: needle `(none      (pair nds (cons (mk-skrec nm (sk-peel nm (peel-why km em sp nm ty body))) rs)))`, replacement `(none      (pair nds rs))` | `e170_port_twin.prog`'s two def sites are not removed, or F2 stays green there. Trial: both removed, compiler.prog unchanged |
  | RM1 | the residue less its first entry, in memory | not exactly one `gj-unlisted` |
  | RM2 | the residue plus a phantom entry whose site no run finds | not exactly one `gj-stale` |
  | RM3 | the first entry's reason emptied | not exactly one `gj-unreasoned` |
  | RM4 | the first entry's owner emptied | not exactly one `gj-unowned` |

  The mutant subset is `prog/compiler.prog` and
  `tools/test/samples/e170_port_twin.prog`. Each lib mutant's source is asserted
  to differ from the base's. CM1, CM2 and CM4's needles were each measured to
  occur once at `59b48619` (`lib/lowering/compile-front.chiral:46`, `:44`,
  `:368`). Every mutant is pinned on what it must change and prints the rest.
- **Mutants:** CM1 shows an unlisted site reddens the gate, CM2 and CM3 a stale
  one, from the compiler side and from the census side; CM4 shows the census
  reads the shipping record and that F2 catches a silent drop; RM1 to RM4 run
  each of the decision's four blocking findings.
- **Done when:** `bash tools/test/peel-census.sh` prints `peel-census: 12
  passed, 0 failed` with every mutant convicted on its named change, the suite
  is green with Phase 130 among its phases, `git diff lib/` is empty and the
  compiler blob's hash equals step 0's.

## 5. Residue and links

- **Deliberately unbuilt:**
  - **PRB-226, `tools/test/opt-census.sh`: left.** It counts post-emission
    acceptances of `ck-fn` over emitted TFns, a different event (design §5 Q7,
    `enforcement/N12`'s subject), and PRB-226's owner is `enforcement/N12` (`E344`; `N7` until 2026-11-18). E332
    neither dispatches nor re-pins it, and `tools/test/census/gate-reach.chiral`'s
    entry for it stands. This element ships the form its re-pin should follow:
    a native judge, a residue file and witness-written readings. The census's
    `lowered` and `extern` count meet `opt-census`'s `defs` and `skipped` on
    `prog/compiler.prog` (1,975 and 4 at `59b48619`); nothing pins that meeting.
  - **The `Pty` region:** E107's owed binding; `terminal/TM1`, `terminal/TM2`,
    `sys-face/SF11`, and `lowering-and-emit/LE48` for the data drop (design §5
    Q5). Closing the porttype list ahead of the crossings moves the refusal to
    emit, which CM2 shows.
  - **The `Secret` region:** `custody-executes/CU2`
    (`docs/arcs/custody-executes-arc.md:164`), the owner E315's limit 1 also
    names; `lowering-and-emit/LE48` §2.2 records `Secret` as the second
    porttype on neither list.
  - **`le-skip` against erase inside `sk-extern`:** `enforcement/N1` (E184's
    def-fate sum, its finding that every term-level `le-skip` is wrapped as
    `sk-extern`, `docs/elements/specs/E184-def-fate-sum-SPEC.md:88`, live at
    `compile-back.chiral:273-274`).
  - **compile-all's second round, E270's entry judgment, E315's root-def
    refusal:** compile-all's, outside the census; the arm-admission data of
    round two is `enforcement/N63`'s (E256, Phase 57).
  - **E184's "63-root census that produces 187"**
    (`docs/elements/specs/E184-def-fate-sum-SPEC.md:573-576`): this census
    re-derives the def-level skip counts on every run over 473 roots. The 187 of
    the 2026-09-09 population is not reproduced, since the population differs.
  - **Roots that stop at load:** they reach no translation and carry no site.
    The summary counts them and the pass view compares the count with the last
    `CR-peel` row; a root moving to `load` removes only the sites it alone
    found, which G1 reads as stale. Each reject fixture's load refusal is the
    subject of the phase that runs it.
  - **The bounds census:** the two new roots' `str-sub` and `bslice` calls are
    sites of the next `tools/bounds-census/census.py` re-take
    (`records/bounds-census.md`, E314); each is written behind a guard the tool's
    path rules class C2.
  - **Owed research:** suppression baselines in published tools (§2, Prior art).
- **Follow-on:** `enforcement/N12` (the TFn census after emission),
  `enforcement/N13` (T1, which would route the region instead of dropping it),
  `enforcement/N7` (the `opt-census` re-pin), E184 (the def-fate sum and the
  fifteen dead names), E107 and E123's unlanded half (the carrier).
- **Related:** [[arcs/parts/enforcement-N14]] · [[decisions/decision-census-gates]] ·
  [[decisions/decision-def-partition]] · [[decisions/decision-preserve-check]] ·
  [[banks/erasure]] shards F, G, H · [[records/findings]] FD-15, FD-16, FD-20,
  FD-21, FD-200 · [[records/census-readings]] · [[records/enforcement-arc]] EN-25,
  EN-27, EN-28 · `records/lenses/problems.md` PRB-226 · E16, E107, E123, E184,
  E187, E208, E219, E243, E256, E265, E283, E303, E314, E315, E331.
