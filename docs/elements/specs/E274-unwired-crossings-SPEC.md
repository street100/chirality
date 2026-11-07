---
element: E274
slug: unwired-crossings
title: **Extern honesty keyed on the crossing rows**
design: arcs/parts/enforcement-N71.md
status: audited
updated: 2026-11-07
---

# E274 SPEC: **Extern honesty keyed on the crossing rows**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N71.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a declaration with no crossing seat is refused at load when its name
  is a row of `E262`'s leaf at `kf-cross` or at the new `kf-unwired`, decided from the row's
  family with no elaboration, so `(extern time-mono (-> I64 I64))` with no `Clock` in scope
  is refused with `extern declared pure names a crossing (use => not ->): time-mono`. The
  twelve port crossings no wrapper lowers are rows at their ports' texts and their twelve
  result and capability types are pins, so `E262`'s comparison also fixes their full types.
  `E262`'s judge refuses a `lib/ports/*.port` extern with no row, a `kf-unwired` name that a
  lowering file spells, and a crossing row whose text is pure. `crossing-wraps`, erase,
  `sys-linkage`, H8 and `E261`'s entries see no new name, and every root emits the bytes it
  emitted before.
- **Chosen shape:** Shape A, the crossing rows of `E262`'s leaf, wired and unwired (design
  §4, §5 "Chosen"). The definition of a crossing that keys honesty (§5 row 1), the leaf as
  carrier (row 2), the order after `E262` (row 3), `adopt-fd` left at `kf-lib` (row 5), the
  one reworded `Judg` arm (row 7) and the family as the crossing bit (row 8) are the design's.
- **Non-goals:** lowering the twelve, GAP-36's (`records/lenses/gaps.md:495-508`), and with
  it any `crossing-wraps` row (design §5 row 9). `secret-seal`, `secret-reveal`,
  `secret-wipe` and `notify`, declared outside `lib/ports/` (`lib/capability/secret.chiral:36`,
  `:41`, `:45`; `lib/runtime/supervisor.chiral:78`), `tool-authority/TA15`'s (§5 row 6). The
  22 region and seal externs, which reach no syscall and whose types `E262`'s rows fix
  (design §3). Which crossings a profile admits, `E261`'s. Porting Phase 37 to a native
  judge, `enforcement/N39`'s.

## 2. What the code forces

Read 2026-11-07 in the working tree. `lib/module/loader.chiral`,
`lib/lowering/tal/crossing-wraps.chiral`, `lib/typing/diag.chiral`,
`lib/lowering/tal/erase.chiral`, `lib/lowering/compile-back.chiral` and
`tools/test/extern-honesty.sh` carry no working-tree edit in the session's starting status.
`E262` is audited and unbuilt (`docs/elements/ledger.md:515`), so its leaf, judge and front
end do not exist yet (`lib/lowering/tal/known-externs.chiral`,
`prog/gate-known-extern.chiral`, `tools/test/known-extern.sh`); targets inside them are read
off `E262`'s SPEC, and every line below is re-read at the build's own HEAD, since `E262`'s two
promotions move the loader, erase and diag.

Probes, 2026-11-07, `bin/chirality-bin` sha256 prefix `17a6769dc042`, sources written afresh
under the session scratchpad `e274p/`:

| probe | result |
|---|---|
| W7: the prelude, `(porttype Clock)` and `TimeR` at `lib/ports/clock.port:17`, `:21-23`, `(extern time-mono (=> (1 c Clock) TimeR))` uncalled | `check` OK; `run` exit 0 |
| W4: `(extern pty-read (-> I64 I64 I64))` called from a `->` def `compile-main` reaches | `check` exit 1, `compile-main <- f: extern does not lower: pty-read` |
| W5: `(extern time-mono (=> I64 I64))` uncalled | `check` OK |

The compiler's own blob (`chirality_blob_file "lib:prog" prog/compiler.prog`, 1,030,618
bytes) declares each of the thirteen once: its closure imports the ports.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the family, `E262`'s `KFam` (`E262-one-table-every-compiler-known-SPEC.md:60`) | one more constructor (design §4 A) | `(kf-op)`, `(kf-lib (target Str))`, `(kf-cross (wrap Str))`, `(kf-pass)`, string fields only, since the leaf imports `prelude/prelude` alone | agrees: `(kf-unwired)`, nullary. A wrapper name is what makes a `kf-cross` row a lowering key, and a `kf-unwired` row has none to carry |
| the cases over `KFam` | an arm in every one: `E262`'s projections, `erase-prim`, `lowerable-prim?` (design §4 A costs) | `E262` writes `kx-cross-pairs`, `kx-lib-pairs`, `kx-pass?` in the leaf, `erase-prim`'s one lookup (`E262` SPEC `:64`) and `lowerable-prim?` as "a row at `kf-op` or `kf-lib`" (`:65`). Whether each carries a `_` arm is `E262`'s build | constrains: each `case` over `KFam` written without `_` gains a `kf-unwired` arm answering as that case answers `kf-pass`: no pair in either projection, false from `kx-pass?` and `lowerable-prim?`, and `erase-prim`'s refusal at today's `erase.chiral:186` text. A case with `_` is left alone. The build finds them by grepping `(kf-pass` over `lib/`, since `E262`'s loader and `handle-extern` are unbuilt and may case on the family too |
| the honesty lookup, `lib/module/loader.chiral:466-474` | `cw-lookup crossing-wraps name` replaced by one leaf query (§4 A) | the lookup at `:472-474` answers `Maybe Str`, and the wrapper `w` it binds is never read; `E262` gives both passing arms `load-extern-fixed` and a `(Maybe Fixed)` (`E262` SPEC `:71`, `:195-201`) and keeps `:474`'s text | agrees. A reader `kx-crossing? (-> Str Bool)` goes into the leaf beside `kx-pass?`: true when `kx-row-of` answers a row at `kf-cross` or `kf-unwired`, either constructor. `:472-474` becomes a `case` on it, `true` the refusal arm, `false` the passing arm `E262` wrote |
| the loader's import, `loader.chiral:15` | not named | `crossing-wraps` is imported for `load-extern-honest` alone (its comment says so); the loader names `crossing-wraps` and `cw-lookup` at `:472` only | constrains: `:15` becomes `(import "lowering/tal/known-externs")`. `compile-emit.chiral:227` and `erase.chiral:235`, the other two `cw-lookup` sites, import the table themselves (`erase.chiral:23`; `compile-emit` through `sys-linkage`, `compile-emit.chiral:17`). The comment at `:461-465` names the `crossing-wraps` key and is rewritten to the leaf's two families; a comment edit counts under the build rule |
| no elaboration on the refusal path | the family read off the row decides (§5 row 8) | `E262` elaborates a row's text in `handle-extern` and passes an unreadable one as `fx-unread`, judged behind honesty (`E262` SPEC `:67`); honesty runs before `load-extern-fixed` reads the `Fixed` (`:71`) | agrees: `kx-crossing?` reads the name and the family, so W1, `time-mono` with no `Clock`, is refused with honesty's text and never reaches the `fx-unread` refusal |
| the refusal text, `lib/typing/diag.chiral:112`, `:477` | one arm, reworded (§5 row 7) | `(jg-extern-pure-crossing)` at `:112`, its message at `:477`; no other `case` renders it; Phase 24 pins `Reason` arms and the `Judg` count (`E262` SPEC `:76`), never this message | agrees: the string at `:477` alone changes, to `"extern declared pure names a crossing (use => not ->): "`. No arm is added, so `arity.sh` is unedited |
| the pins of that text | `WANT_L` and `E262`'s H rows move (§5 row 7) | `tools/test/extern-honesty.sh:31` is the only pin under `tools/`, `prog/` or `lib/` (grep for `routes to a crossing`); `E262`'s H1 to H5 read `E204`'s text (`E262` SPEC `:280-282`) | agrees. Both move in the promotion's commit. The two `E204` SPEC lines quoting the old text (`E204-extern-honesty-pure-declared-extern-SPEC.md:94`, `:218`) are a built element's record and stay |
| Phase 37's M1, `extern-honesty.sh:214-221` | re-aimed, its red set grown by the new rows (design §6 ledger row) | M1's needle is `:474`'s refusal text, `mutant_build` asserts the needle occurs once (count `1`), and Phase 37 is a shell gate | constrains: the needle moves to the new refusal arm, `(true  (ld-err (r-judged (subj-extern name) (jg-extern-pure-crossing))))`, character for character as step 1 writes it, two spaces after `true` as at `:470`, since `mut_count` matches the literal (`tools/test/mutant.sh:108-113`); its replacement `E262`'s passing call; its red set stays L1 to L4, since the new rows go to Phase 62 (next row), whose MK9 reddens them |
| the gate's phase, `records/author-calls.md:546` | five L rows and one mutant in Phase 37, the totality in Phase 62 (design §5 row 10, §6 size) | Phase 37 is a shell gate that judges in shell (`extern-honesty.sh:66-75`, `:197-212`). `:546` rules every gate chirality and strikes the clause that let a new gate land in shell: "No new gate is written in shell", and shell gates port under `enforcement/N39`. `E262`'s Phase 62 is native, on `prog/gate-known-extern.chiral`, and already holds Phase 37's L1 to L4 as H rows read ahead of the table, the T rows over the leaf's text, and mutants predicted in the judge (`E262` SPEC `:223-229`, `:280-306`). `E269`'s SPEC placed its rows the same way for Phase 6 (`E269-default-arm-SPEC.md:59`) | constrains: every new row and mutant is Phase 62's. No Phase 72. Phase 37 changes at `WANT_L` and M1's needle, re-pins of rows it already has |
| the port totality, T6 | read off source text (§4 A) | `E262`'s judge reads files a `text` line hands it, and its front end builds and judges nothing (`E262` SPEC `:223-229`); 52 distinct names under `lib/ports/*.port`; after `E262`, 39 at `kf-cross`, `adopt-fd` at `kf-lib`, twelve with no row | constrains: the front end hands one `text` line per `lib/ports/*.port` by glob, so a new port file is read with no gate edit, and the judge collects each `(extern <name>` head. After this build 52 of 52 have a row |
| "no `kf-unwired` row is a lowering key", T7 | read off source text (§4 A) | after `E262` every spelling-keyed route reads the leaf (`crossing-wraps` and `prim2lib-table` its projections, `op-parse` and `prim-table` checked by T3 and T4); no string literal of any of the twelve occurs in a `.chiral` file under `lib/` (grep, 2026-11-07); `adopt-fd`'s is at `erase.chiral:120`; 33 `.chiral` files under `lib/lowering/` | constrains: T7 reads every `.chiral` under `lib/lowering/` but the leaf, by glob, and refuses a `kf-unwired` name occurring there as the literal `"<name>"`. A wrapper wired by a spelling match outside the leaf, its row left at `kf-unwired`, reddens it |
| "every crossing row's text crosses", T8 | read off source text (§4 A) | the judge's closure holds no `typing/kernel` (`records/author-calls.md:545`), so `ty-crosses` (`lib/typing/kernel.chiral:324-328`) is out of reach; `ty-crosses` follows the codomain alone | constrains: T8 reads each `kf-cross` and `kf-unwired` row's text with the reader `E262`'s T rows use and walks the spine: an arrow form headed `=>` crosses, one headed `->` recurses into its last element, anything else is pure. A `=>` inside a domain does not count, as under `ty-crosses` |
| the pins, `E262`'s T5 (`E262` SPEC `:288-289`) | twelve, each its port's text (§4 A) | the twelve rows' texts name `Clock`, `Timer`, `Env` (`clock.port:17-19`), `Pty` (`pty.port:14`), `TimeR`, `SleepR`, `EnvR` (`clock.port:21-30`), `PtyReadR` (`pty.port:25-28`), `Poll2R`, `AccR`, `LisR`, `SendFdR` (`sock.port:27-30`, `:41-43`, `:50-52`); their fields name `I64`, `Str`, `Bytes` and `Sock`, `LSock`, `Fd`, already `E262`'s pins | agrees. Four atom pins, eight data pins, the closure adding none |
| the bootstrap, `E262` SPEC `:120-128` | not named | the compiler's closure declares all twelve (blob above), so `C1` checks `C2`'s source against the new rows and pins | constrains: a row or pin text that disagrees with its port refuses `C2`'s build at load, loud; and the twelve join the names that retype only by a new name across two promotions. 75 closure rows become 87 |
| the PRB-136 punch fixtures, `tools/test/samples/punch/`, `prog/gate-test-floor.chiral:228-238` | not named | no file under `punch/` declares any of the thirteen (grep for `(extern <name>`). Five import `ports/fd` and `ports/sock` or `ports/ports` and call `adopt-fd` (`runs_profile_wrapper_alias_close.prog:6`, `runs_profile_wrapper_alias_intersect.prog:7`, `reject_unbound_linear_drop_at_omega.prog:5`, `reject_partial_app_bound_omega.prog:5`, `reject_unbound_linear_used_twice.prog:5`), so they load the twelve at their ports' texts, which the rows equal, and `adopt-fd` keeps its `kf-lib` row; `gtf-known-accept` holds nine rows, under PRB-101, PRB-134, PRB-17, PRB-133 and PRB-130, none PRB-136's. PRB-136's probe sits in a session scratchpad (`records/lenses/problems.md:1913`) | agrees: nothing moves out of `punch/`, no `e274_reject_*` file is made, no `gtf-ka` row changes, Phase 12 is untouched. The probe's tracked form is W1 |
| byte effect | none (design §6, `C1 == C2`) | no root under `lib/`, `prog/` or `tools/test/` declares any of the twelve outside `lib/ports/` (grep); the projections lose no row, `link-lib` and H8 read `crossing-wraps` | agrees: every root's ELF matches the base; a mover is a defect of the step |

- **Constraints carried into §3:** `(kf-unwired)` nullary; an arm in each `KFam` case `E262`
  wrote without `_`; `kx-crossing?` in the leaf; the loader's import moved to the leaf and
  its comment rewritten; one message string; `WANT_L`, `E262`'s H rows and M1's needle moved
  with it, M1's red set unchanged; every new row and mutant in Phase 62, none in Phase 37;
  T6 and T7 fed by glob from the front end; T8 by a spine walk on text; the bootstrap
  check of the twelve's texts at `C2`; no punch fixture moves.
- **Refusals:** none of the shape. One design sentence the tree contradicts: §5 row 10 and
  §6 place the honesty rows and a mutant in Phase 37, which `records/author-calls.md:546`
  places in a native phase. The gate's phase is the SPEC's to place, as `E269`'s SPEC holds
  (`E269-default-arm-SPEC.md:80-81`), and `E262`'s Phase 62 is that phase, so no new phase is
  claimed.

### Prior art

FD-151 (`records/findings.md:5026-5043`) carries the design's survey: Rust types an
intrinsic codegen does not lower (RUSTCGINTR:875, :878) and refuses a declaration whose
safety differs from its list (RUSTHIRINTR:203, :207). The fork this SPEC adds is how the
list is held to the ports it summarises: T6 reads the ports, where FD-151 (2) finds Rust's
safety list kept in step by hand, and GHC's `genprimopcode` generates both sides from one
file (`GHCPRIMOPS:48-71`) so no comparison is needed. T6 is a comparison because the ports
stay where `decision-program-kinds.md:129-132` puts them. Queried over
`records/findings.md`: `unwired`, `no codegen`, `kept in step`, one hit, FD-151 (6), "NOT
SETTLED" on rustc's refusal site for an intrinsic with no codegen arm. Nothing here leans on
it. No research is owed.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-50`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, a stop at `C4`. A comment-only edit counts. Step 1 changes no
> emitter, so it converges at `C1 == C2`; a later agreement is reported with sizes and the
> first differing byte.

### Step 0: the preconditions and the baseline
- **Check:** `E262` is built, its row `built` in `docs/elements/ledger.md` and Phase 62
  green. `E261` is built or not started: its build edits `lib/typing/diag.chiral`, one
  writer per file (design §6 order); mid-build, stop and report with nothing written.
  `git diff --stat HEAD -- lib prog tools/test` names no file this step edits:
  `lib/lowering/tal/known-externs.chiral`, `lib/module/loader.chiral`,
  `lib/typing/diag.chiral`, `lib/lowering/tal/erase.chiral`,
  `lib/lowering/compile-back.chiral`, `prog/gate-known-extern.chiral`,
  `tools/test/known-extern.sh`, `tools/test/extern-honesty.sh`. Save the `gate-check`
  baseline. Re-read §2's targets at that HEAD, the `KFam` cases and the honesty arms first.
- **Size:** 0 lines.

### Step 1: the family, the rows, the query, the text and the gate, one promotion
- **Why one commit:** the new text reddens Phase 37's L1 to L4 and Phase 62's H1 to H5 the
  moment it promotes, so their re-pins ride with it; T6 is red until the twelve rows exist;
  and a query with no gate row is a judgment nothing reads.
- **Target:** `lib/lowering/tal/known-externs.chiral`: `(kf-unwired)` in `KFam`; twelve
  `kx-typed` rows at it, each text its port's declaration character for character
  (`clock.port:32-34`, `:39-40`; `sock.port:64-65`, `:68`, `:71`; `pty.port:36-38`), placed
  after the `kf-cross` rows so `crossing-wraps`' order is untouched; twelve pins, each its
  port's declaration (§2); `kx-crossing?`; the `kf-unwired` arms (§2). About 60 lines.
- **Target:** `lib/module/loader.chiral`: `:15` to the leaf; `:461-465` rewritten;
  `:472-474` to `(case (kx-crossing? name) (false <E262's passing call>) (true  (ld-err
  (r-judged (subj-extern name) (jg-extern-pure-crossing)))))`, the `true` arm M1's needle (§2). About 8 lines changed.
- **Target:** `lib/lowering/tal/erase.chiral`, `lib/lowering/compile-back.chiral`: a
  `kf-unwired` arm where `E262`'s case has no `_`. 0 to 4 lines.
- **Target:** `lib/typing/diag.chiral:477`: the message string. 1 line.
- **Target, Phase 62:** seven roots under `tools/test/samples/e274/`, each a root `E262`'s
  front end compiles with the build's `$CC`, rows W1 to W7 (§4), about 35 lines;
  `prog/gate-known-extern.chiral`: the W rows, T6 to T8, H1 to H5 re-pinned to the new text,
  MK6's predicted set grown by W1 to W4, MK9 to MK13 with their predicted sets, about 70
  lines; `tools/test/known-extern.sh`: the `text` lines for T6 and T7 by glob, MK9's and
  MK10's compiler builds over a scratch `lib/` and MK11 to MK13's edited texts, about 20
  lines. The judge's closure gains no module (`records/author-calls.md:545`).
- **Target, Phase 37:** `tools/test/extern-honesty.sh:31`, `WANT_L` to the new text;
  `:216-217`, M1's needle and replacement per §2, its red set at `:218-221` unchanged.
  3 lines.
- **Byte census:** every root under `lib/` and `prog/` holding `^(def compile-main`,
  compiled under the promoted binary before and the candidate after: each ELF agrees
  (§2). The record goes in the scratchpad, its counts in the commit message.
- **Check:** Phase 62 green with MK1 to MK13 at their predicted sets; Phase 37 green with M1
  at L1 to L4; Phases 7, 24, 58 and 60 green beside the baseline.
- **Size:** M. About 75 lines of compiler source over 3 to 5 files, about 125 of gate and
  roots, 3 in Phase 37. Promotion. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md`'s `E274` row to `built`, its check rewritten from
  Phase 37 rows to Phase 62's W, T6 to T8 and MK9 to MK13 as built;
  `docs/definitions/status-ledger.md`, `E274`'s rung; the roster row `enforcement/N71` to
  `built`; `records/lenses/problems.md` PRB-136's `state:` line edited in place, naming the
  commit, with no line added.
- **Size:** S, docs only. Commit 2.

**Totals:** two commits, one promotion. Against design §6's 140 lines over 6 files: the
honesty rows move from Phase 37 to Phase 62 (§2), two mutants are added for T7 and T8,
which the design listed with none, and one for the family's other half (MK10).

## 4. Conformance gate

- **Baseline:** at `E262` built, Phase 62 green with no W row and T1 to T5. W1 to W3 and W5
  compile and W7 runs to exit 0 (probes W5 and W7 above; W1 is PRB-136's probe, design §2);
  W4 is refused at lowering, `extern does not lower: pty-read` (probe); W6 is refused with
  `r-fixed-type`, `adopt-fd`'s `kf-lib` row being `E262`'s. Phase 37 green on `E204`'s text.
- **Expected:** Phase 62 green, every row `ok`, every mutant's red set as predicted. Phase 37
  green on the new text. Every other phase as the baseline.
- **Named phase:** 62, `tools/test/known-extern.sh`, judged by `prog/gate-known-extern.chiral`.

| row | root or text | verdict |
|---|---|---|
| W1 | the prelude, `(extern time-mono (-> I64 I64))`, no `Clock` in scope, uncalled | refused, `extern declared pure names a crossing (use => not ->): time-mono` |
| W2 | the prelude, `(extern sleep-ms (-> I64 I64))` | refused, the same text for `sleep-ms` |
| W3 | the prelude, `(extern sock-listen (-> Str I64))` | refused, the same text for `sock-listen` |
| W4 | the prelude, `(extern pty-read (-> I64 I64 I64))` called from a `->` def `compile-main` reaches | refused at load, the same text for `pty-read`, ahead of lowering's |
| W5 | the prelude, `(extern time-mono (=> I64 I64))` | refused, `r-fixed-type` for `time-mono`: the row's text, unread with no `Clock`, refused behind honesty |
| W6 | `(extern adopt-fd (-> I64 I64))` alone, no prelude, as `E262`'s H5 root | refused, `r-fixed-type` for `adopt-fd`, never honesty's: a `kf-lib` row is no crossing |
| W7 | control: the prelude, `(porttype Clock)` and `TimeR` at their pins, `(extern time-mono (=> (1 c Clock) TimeR))` uncalled | compiles; runs to exit 0 |
| H1 to H5 | `E262`'s, unchanged roots | as `E262` states, at the new text |
| T6 | every `lib/ports/*.port` extern head | each name is a row |
| T7 | every `.chiral` under `lib/lowering/` but the leaf | no `kf-unwired` name occurs as a string literal |
| T8 | each `kf-cross` and `kf-unwired` row's text | its spine crosses |

**The `=>` `time-mono` control's root (design audit R2):** W7 declares `Clock` and `TimeR`
at their pinned texts beside its own declaration and imports no port. It is W1's twin at
W1's declaration site, differing in the spine alone, and it is the only form that sends a
program's own declaration of an unwired name through honesty's passing arm and both pin
cases, atom and data. Importing `ports/clock` would test the port's declaration, which
every compile of the compiler already loads against the rows (§2, the bootstrap).

**The mutants.** MK9 and MK10 are compilers built from `prog/compiler.prog` over a scratch
`lib/` with one literal patch to `kx-crossing?`, as `E262`'s MK1 to MK6 are built; MK11 to
MK13 hand the judge one edited text, as `E262`'s MK7 and MK8 do. The judge asserts each
patched source differs from the base and pins each FULL red set; a first recorded set that
differs from its prediction is reported with each row's cause before it is pinned.

| mutant | what it breaks | patch | predicted red set |
|---|---|---|---|
| MK6, `E262`'s | the table ahead of honesty | as `E262` states | `E262`'s H rows, H5 among them, and W1 to W4, each reading `r-fixed-type` |
| MK9 | the unwired half | `kx-crossing?` answers true for `kf-cross` alone | W1 to W4, each reading `r-fixed-type` |
| MK10 | the family | `kx-crossing?` answers true for any row | W6, reading honesty's text for `adopt-fd`; every row whose root imports `prelude/prelude`, W1 to W5 and W7 and `E262`'s H1 to H4 among them, each reading honesty's text for `+`, the prelude's first pure `kf-op` row (`lib/prelude/prelude.chiral:59`, 35 `->` externs to `:130`); and every `E262` row whose root declares a `kf-op`, `kf-lib` or `kf-pass` name with a pure spine. H5, U and the T rows hold. ⚑ *This cell read W6 and the pure-spine rows alone, with the prelude's rows unnamed, until the SPEC audit of 2026-11-07.* |
| MK11 | a port extern with no row | the leaf's text with the `time-mono` row deleted | T6 |
| MK12 | a spelling route outside the leaf | `lib/lowering/upper/lower.chiral`'s text given one line holding `"sleep-ms"` | T7 |
| MK13 | a pure crossing row | the leaf's text with `time-mono`'s `=>` written `->` | T8 |
| M1, Phase 37's | the refusal arm | re-aimed per §2 | L1 to L4, as today |

- **Done when:** Phase 62 is green with W1 to W7, T6 to T8 and H1 to H5 at the new text, MK6
  and MK9 to MK13 each at its pinned red set; Phase 37 green with M1 at L1 to L4; the suite
  matches step 0's baseline elsewhere; step 1's byte census agrees on every root; and the
  compiler rebuilt from the same blob agrees at `C1 == C2`.

## 5. Residue and links

- **Deliberately unbuilt:** lowering the twelve, GAP-36's; a row moves from `kf-unwired`
  to `kf-cross <wrap>` in the commit that lands its wrapper, and T7 reddens a wiring that
  skips the move. `secret-seal`, `secret-reveal`, `secret-wipe`, `notify`,
  `tool-authority/TA15`'s, which meet T6 once placed in a port. Phase 37's own port to a
  native judge, `enforcement/N39`'s; its L rows stay beside Phase 62's H rows until then.
- **Owed to `E262`'s design:** `docs/arcs/parts/enforcement-N70.md:300`, "a row is a key",
  is false once this builds: a `kf-unwired` row is typed and keyless. The sentence takes a
  `revisit` with `E274`'s build as trigger, the session's to schedule (design §5 row 4,
  audit R1). This SPEC does not perform it.
- **Owed to the design:** §5 row 10 and §6 place the honesty rows in Phase 37;
  `records/author-calls.md:546` moves them to Phase 62 (§2). A `revisit` of
  `enforcement-N71.md` §5 row 10 and the `E274` ledger row's check, with this SPEC as
  trigger, brings both to Phase 62; step 2 rewrites the ledger row's check as built.
- **Open, leaned on by nothing:** FD-151 (6), rustc's refusal site for an intrinsic with no
  codegen arm (audit R3). [[banks/attack-position]] Shard 7, the crossing, reads unswept and
  names `enforcement/N70` (`docs/banks/attack-position.md:119-123`).
- **Follow-on:** GAP-36's three owners (`records/lenses/gaps.md:506`);
  `tool-authority/TA15`; `enforcement/N39`.
- **Related:** [[arcs/parts/enforcement-N71]], [[arcs/parts/enforcement-N70]],
  [[arcs/enforcement-arc]], `records/lenses/problems.md` PRB-136, `records/lenses/gaps.md`
  GAP-36, [[records/author-calls]] `:545`, `:546`, [[records/findings]] FD-151, `E204`,
  `E261`, `E262`, `E269`, [[working-discipline]].
