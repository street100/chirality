---
element: E365
slug: check-census
title: **Every run-time safety check through the guard**
design: arcs/parts/enforcement-N77.md
status: audited
updated: 2026-11-19
---

# E365 SPEC: **Every run-time safety check through the guard**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N77.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `a504811f`, 2026-11-19. `lib/` differs from the design's `4663d769`
in twelve files under `lib/lowering/` (`git diff --stat 4663d769 HEAD -- lib`);
every site line the design cites reads the same at HEAD, so no cite is
re-pinned for drift. The measurements are one scratch reader, uncommitted, in
the session scratchpad (`e365/probe.py`): it parses every `git ls-files lib
prog` source ending `.chiral`, `.port` or `.prog` into s-expressions, finds
each `ti-fn` form, and applies rules T and S as the design states them
(`enforcement-N77.md:89-126`), each to a fixpoint. It is a Python reading
for the SPEC's figures only; step 0 re-takes every figure with the native
walk. Nothing under `lib/`, `prog/` or `tools/` was edited.

This run first found rule T's closure absorbing `nb-cmd-child` and rule S
leaving a wrapper of `exit` uncounted. The revisit of the design, EN-102
(`records/enforcement-arc.md`), settled both by principle: an ending holds no
decision of its own, and every rule is closed to a fixpoint
(`enforcement-N77.md:336-345`). The figures below are this run's probe under
the amended rules: E 3, T 23, S 11, so 37. What still blocks the build is
build order alone: `E210`'s Phase 161 step, `E361`'s landing, `N76` built,
and for step 5 `E176`'s routine and `diagnostics/L9`'s classes.

⚑ *Audit 2026-11-19 at `c4bb4112`: `git diff --stat a504811f HEAD -- lib
prog` is empty. A second scratch reader, written apart from the first
(`e365/audit_probe.py`), reproduces E 3, T 23, S 11, 37, the closures
{`nb-arena-fail`, `nb-sys-exit-group`, `wrap-halt`} and {`halt`, `exit`,
`host-stop`}, the traps {`x-trap`, `x-trap-if-zero`}, and the every-path
reading's fourth member `nb-cmd-child`. Fixes are marked ⚑ where they stand.*

## 1. Deliverable

- **After this runs:** Phase 161 finds every hand-written check in emitted
  code and `lib/`, an ending reached from code that is not one, at three
  levels (rule E, x64 and mach references to a trap, a `ud2` constant or an
  `a-rel` to an ending's label; rule T, TAL calls into the exit closure;
  rule S, `lib/` calls into the source ending closure),
  reads `N76`'s verdict file per root, and blocks unless every such site and
  every kept guard has one entry in `tools/test/census/hand-checks.chiral`
  with a reason and an owner, or is gone; a stale or unowned entry, a guard
  site with no verdict row, a missing verdict file, and a deleted guard each
  redden it. Then the 23 TAL and 6 `lib/` sites move onto `tg-guard` and
  `(guard ...)`, each once `diagnostics/L9` declares its class, their entries
  deleted: 12 TAL sites with a constant status and the 6 `lib/` sites on a
  class with one status; the 11 TAL sites whose status is computed at run
  time only on a class whose routine exits with its argument, residue owned
  by `diagnostics/L9` until then (§2, the moves' statuses). ⚑ *Audit: this
  read "the 23 TAL and 6 `lib/` sites move" and stopped, against §2 and step
  5.*
- **Chosen shape:** Shape A, a fold in `E210`'s walk sharing Phase 161
  (`enforcement-N77.md:235-254`, called at `:287-294`). Not re-argued.
- **What lands, by file:**
  - `lib/evidence/gate-census.chiral` (`E210`'s, prefix `gc-`): `gc-checks`,
    the three rules and their fixpoints, the guard-marker walk, and the
    verdict reader `gc-verdicts`.
  - `prog/gate-census.chiral` (`E210`'s judge): the `vfile` input line, rows
    and mutants (§4), the view lines.
  - `tools/test/refusal-census.sh` (`E210`'s front end): one verdict file per
    root, the mutant needles.
  - `tools/test/census/hand-checks.chiral` (new): the root list, the owner
    map, one entry per site and per kept guard.
  - `tools/test/census/hand-checks-fx.chiral` (new) and
    `tools/test/samples/e365/` (new): the fixture lib and verdict files.
  - Step 5: `lib/lowering/tal/sys.chiral`, `lib/memory/mem-region.chiral`,
    `lib/lowering/mach/asm-reloc.chiral`, `lib/lowering/mach/emit-core.chiral`.
- **Non-goals:**
  - The 701 primitive call sites (`E314`, `diagnostics/L7`, `enforcement/N18`;
    design question 4).
  - The clamp at `lib/lowering/tal/bytes.chiral:147-151` (`E198`'s cases `t`,
    `u`, owner `E176`; question 5).
  - `prog/`'s 34 `halt` and 9 `exit` calls; the view prints the count as a
    measured line (question 3).
  - The x64 sites' move (`lowering-and-emit/LE49`), `L9`'s classes and
    statuses, `N76`'s form and writer.
  - A source-level refusal of `halt` (Shape D, kept as a later hardening,
    `:292-294`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| rule E (`enforcement-N77.md:76-87`) | two trap constants, `x-trap` (`lib/lowering/x64/mach.chiral:468`) and `x-trap-if-zero` (`:266`); 3 sites, `:294`, `:500`, `:685` | the same at HEAD: `x-guarded` (`:288`) holds `:294`; `x-alo` (`:490`) holds `:500`; `x-bnw` (`:671`) holds `:685` | **agrees**: 3 sites |
| rule T's closure (`:89-95`) | "every path of which ends in the exit syscall (`ti-sys _ 231`) or a call to an ending, closed to a fixpoint ... So the closure is those three" (`nb-arena-fail`, `nb-sys-exit-group`, `wrap-halt`) | the fixpoint as stated reaches **four**: `nb-cmd-child` (`lib/lowering/tal/sys.chiral:2736`) is the forked child's routine, and every path of it ends in `nb-sys-exit-group` before its sentinel `ti-ret` (`:2843-2845`, `:2855-2857`), as `wrap-halt-t` does (`lib/lowering/tal/sys-linkage.chiral:77-78`). Its five calls (`:2752`, `:2803`, `:2815`, `:2843`, `:2855`) then sit inside an ending and are no sites, and `nb-run-bounded`'s call to it on the fork's child arm (`:3081`) becomes one. Rule T read **19 sites**, not 23. An ending holding no `ti-tcase` (a straight-line ending) reproduces the design's three and its 23 | **agrees**, after EN-102: an ending holds no `ti-tcase` (`enforcement-N77.md:89-95`, ⚑ `:338`), so `nb-cmd-child`'s five calls are sites and `:3081` none. 23 sites |
| rule S (`:112-126`) | "a call of `halt` or `exit` in a parsed `lib/` source", 7 sites, `host-stop.chiral:86` excluded as `E257`'s own ending | `host-stop` (`lib/evidence/host-stop.chiral:83-86`) is a `lib/` def every path of which ends in `exit`; its five `lib/` callers (`lib/evidence/gate-judge.chiral:173`, `:184`, `:203`; `lib/evidence/test-floor.chiral:157`, `:162`) are endings reached from code that is not one, question 2's definition, which rule S's text does not reach. Closed to a fixpoint as E and T are (`:239-240`), rule S reads **11 sites** and `:86` sits inside an ending. Unclosed, a new `(def die ...)` wrapping `halt` hides every caller behind one site | **agrees**, after EN-102: a source ending is a `lib/` def holding no `case` whose body ends in a source ending's call, closed (`enforcement-N77.md:112-113`, ⚑ `:340`). 11 sites, the five callers `excluded`, owner `E257` |
| rule T's call forms | `ti-call` | `TInstr` has a second named call, `ti-calln` (`lib/lowering/tal/ir.chiral:27`); `ti-callee` returns the name of both (`:60-68`) | **agrees**, after EN-102 (`enforcement-N77.md:95`): rule T reads a callee through both forms |
| rule T's population | hand-written `TIFn`s | 173 `ti-fn` forms under `lib/` and `prog/` carry a literal name, 164 of them under `lib/` (`grep -o '(ti-fn "'` over `git ls-files lib prog`, 173). 17 more name a variable: 15 are `case` patterns that read a `TIFn` (`lib/lowering/compile-emit.chiral:187`, `:268`, `:326`, `:404`, `:441`; `lib/lowering/mach/emit-core.chiral:546`; `lib/lowering/mach/tail-area.chiral:86`, `:99`, `:110`; `lib/lowering/tal/ret-arity.chiral:45`, `:106`; `lib/lowering/tal/sys-check.chiral:71`; `prog/e259-region-buffer.prog:108`; `prog/tail-area-census.prog:120`, `:125`), and 2 build one from a variable (`lib/lowering/tal/reify.chiral:61`, the lowering's; `lib/lowering/tal/sys-linkage.chiral:106`, `cw-entry-fn`, whose callee is the variable `w`). Neither kind is a hand-written check. ⚑ *Audit: this read 174 literal and 19 variable forms, "five in `prog/`", all "routines the lowering builds", and omitted `sys-linkage.chiral:106`* | **constrains**: the closure is computed over literal `ti-fn` forms under `lib/`; a site is any `ti-call` or `ti-calln` with a literal callee in the closure, in any `lib/` def, outside a closure routine's own form, so a hand-written call spliced into a builder is still found |
| `E176`, in flight (`a864caf3`: steps 1 and 2 at `E364`'s release) | three endings | `E176` step 1 adds `nb-bounds-fail-t` to `sys-linkage.chiral` (`docs/elements/specs/E176-str-sub-bounds-SPEC.md:259-290`), which calls `nb-sys-write` and `nb-sys-exit-group` and holds no `ti-tcase`; step 3 (waits on `diagnostics/L6`) adds three hand-written trap arms to `nb-bslice-t` (`:335-342`) | **constrains**: the fixpoint takes `nb-bounds-fail` under either reading of item 1, and step 3's arms are three more rule T sites, entered by step 3's owner rule (`enforcement/N77` once `L9` declares `bounds`, status 70 being a constant, else `diagnostics/L9`) and moved at step 5 with the 23. If `E176` builds its arms through `tg-guard`, they are kept guards instead (design question 5). Pins are re-taken at step 0 |
| rule E and `E176`'s inline stub | an x64 check is a reference to a `ud2` constant | `E176` fixes the inline stub `E250` and `E252` will emit as `mov edi, <code>` then a `jmp` to the label `nb-bounds-fail` (`E176-str-sub-bounds-SPEC.md:128-135`), an x64 ending reach holding no `ud2`. No x64 file names an ending's label at HEAD (`grep -rn 'nb-arena-fail\|nb-sys-exit-group\|nb-bounds-fail\|wrap-halt' lib/lowering/x64/` is empty) | **agrees**, after EN-102: a trap also holds an `a-rel` naming a rule T ending, read in `lowering/x64/` and `lowering/mach/`, holding no `case`; an inline reach in a deciding def is a site; aliases close (`enforcement-N77.md:76-79`, ⚑ `:342`). Rule E reads rule T's closure, so T runs first. 3 sites at HEAD; the stubs are sites when `E250` and `E252` build |
| the guard markers (`:241`, ⚑ `:334`) | the walk finds `(guard `, `alarm`, `recover`, `tg-guard` applications | `alarm` is already a constructor: `(data Alarm () (alarm (deadline I64) (rid I64)))`, `lib/runtime/supervisor.chiral:39`, built at `:87` and matched at `:50`, `:72`; five more applications on four lines of `prog/samples/e42_supervisor_control.prog` (`:26` twice, `:47`, `:55`) and `prog/samples/e42_supervisor_accept.prog` (`:40`) (⚑ *audit: read "three more uses"*). `(guard `, `recover` and `tg-guard` occur nowhere | **constrains**: a marker is counted only where its symbol resolves, through the referring module's import closure (`E361`'s `gc-resolve`, `E361-refusal-sums-SPEC.md:161-162`), to `N76`'s marker, never to a local constructor. The name collision itself is `N76`'s build to settle, noted at the end of `docs/arcs/parts/enforcement-N76.md` |
| the verdict file (`enforcement-N76.md:319-324`, `:409-424`) | four fields, def, ordinal, class, verdict; "the file format and the reader are the SPEC's and `N77`'s" | `N76` is unminted (`docs/arcs/enforcement-arc.md:1676`), so no writer, flag or path exists | **constrains**: the reader is written to the four-field grammar of `N76`'s table; the writer's flag and path are read from `N76`'s SPEC at step 0. A verdict row keys on (def, ordinal) within one root's closure. A def name is not unique there by construction: the loader refuses a redeclared `data` name (`lib/module/loader.chiral:751`, `:773`, `E361-refusal-sums-SPEC.md:76`), extern (`:644`) and atom (`:674`), and `load-def` (`:392-405`) installs a def with no such check; 10 def names are defined in two `lib/` modules at HEAD (`eval-term` in `lowering/tal/eval` and `typing/kernel`, `parse`, `arm-body`, ...). So a row whose def name two modules of that root's closure define is a finding, fail closed, and if `N76`'s writer carries the module the key gains it (step 0). ⚑ *Audit: this read "a def name is unique (`:751`, `:773` refuse a redeclared name)"; those lines refuse a `data` name* |
| the verdict roots | "one per root whose closure holds a guard" (`:242`) | `prog/compiler.prog` imports `lowering/compile-all` alone, and no `evidence/` module is in its closure (`E210-gate-census-SPEC.md:113`) | **constrains**: `hand-checks.chiral` lists the roots, `prog/compiler.prog` first; a guard site in a module no listed root's closure holds is a finding (fail closed). The roots' check cost is a step 0 measurement |
| the residue (`lib/evidence/gate-judge.chiral:296-349`) | entry, reason and owner are `gj-residue`'s | `GjEntry (site why owner)` at `:296`; `gj-residue` reports an unlisted site, a stale entry, an empty `why` or `owner` | **agrees**: one key list, sites and kept guards, through `gj-residue`; the account (`moved`, `residue`, `excluded`) shows only in the view, as `E361`'s `rs-e` and `rs-x` do (`E361-refusal-sums-SPEC.md:78`) |
| the keys | `file:line` in each entry (`docs/decisions/decision-census-gates.md:32-34`) | `E210` keys by module, def and ordinal, at most 64 bytes in `[A-Za-z0-9._-]` (`E210-gate-census-SPEC.md:112`), and prints `file:line` in the view (`:501`) | **constrains**: a site key is `chk.<e\|t\|s>.<module>.<def>.<n>`, a kept guard's `grd.<module>.<def>.<n>`; the longest at HEAD, `chk.s.lowering.mach.emit-core.emit-jtb-bodies.1`, is 47 bytes. A key out of alphabet or over 64 bytes blocks unprinted. ⚑ *Audit: the longest read `chk.t.lowering.tal.sys.nb-spawn-in-pty-t.8`, 42; `E210`'s bound read "under 64"* |
| the moves' statuses (question 8, `:305`) | "a child-setup exit reads 127 to its parent", kept through `L9`'s status per class | 5 of 13 child exits read 127 (`nb-cmd-child`, `:2751-2752` and the four beside it). The 8 in `nb-spawn-in-pty` exit with the failing call's own return: `setsid` (`:879`), `open` (`:884`), `TIOCSCTTY` (`:889`), three `dup2` (`:895`, `:901`, `:907`), `exec` (`:911`, `:912`). `nb-pool-create`'s `:1438`, `:1445`, `:1456` exit with the crossing's return; `:1429`, `:1490`, `:1497`, `:1512` with `-22`; `:140` with 1, `:152` with 2. `L9`'s row reads one status per class (`docs/arcs/diagnostics-arc.md:310`) | **constrains**: 11 sites carry a status computed at run time, which one status per class cannot keep. Each stays residue owned by `diagnostics/L9` until `L9` declares a class whose routine exits with its argument. The design's question 8 carries the fact after EN-102 (`enforcement-N77.md:305`, ⚑ `:344`), and `L9`'s roster row carries the note (`docs/arcs/diagnostics-arc.md:310`) |
| the emitter's no-default tails (`enforcement/N82` question 7, `docs/arcs/parts/enforcement-N82.md:239`; ⚑ *audit: read `:229`, moved by `N82`'s audit at `8b2dd7f1`*; `N82` minted `E371` at `c18d7d3c`, unspecced, so "step 2" is the design's) | not in the design | `emit-code`'s two tails (`lib/lowering/mach/emit-core.chiral:482`, `:529`) return the scrutinee word, `(ti-ret src)`; no rule finds them, as none reaches an ending | **agrees**, after EN-103 (`enforcement-N77.md:346`): no site at HEAD. When `N82` step 2 ends them through the `invariant` alarm, each is one entry at its definition site, by whichever rule its spelling meets (T, a literal `ti-call`; E, an `a-rel`; a kept guard, `tg-guard`), reason "dead on every case the lowering covers after `N82` step 1; the floor under hand-written `TIFn`s and representation faults", owner `enforcement/N8`. `N82` step 2's commit adds the two entries |
| `:911`, `:912` | predicate tests (`enforcement-N76.md:535-542`, decision 10 item 9) | each is an unconditional exit after `nb-sys-exec-elf` returns, which it does only on failure; no compare precedes it | **constrains**: the move writes `tg-guard` over a compare of `exec`'s return against 0, a test today's code omits; the success arm is the existing sentinel `ti-ret`. Four of `nb-cmd-child`'s five have the same shape, an exit after `execve` (`:2793`) or `nb-sys-exec-elf` returns, the errno written to the parent first: `:2803`, `:2815`, `:2843`, `:2855`; `:2752` follows a compare. Those four move at step 5 with status 127; `:911`, `:912` carry the failing call's return and gain the compare only when they move. ⚑ *Audit: cited "decision 9" (`N76`'s decision 9 is owed research) and named only `:2843`, `:2855`* |
| the four pattern halts | kept pattern guards (`enforcement-N76.md:501-519`) | `fused-of` (`lib/lowering/mach/emit-core.chiral:406-420`) answers `Bool` and has one caller (`:473`), which re-matches what it tested and halts on the miss (`:497`, `:498`) | **constrains**, and `N76` leaves the choice here (`enforcement-N76.md:513-516`): `fused-of` returns its matched fields, `(Maybe FusedM)`, and `:497`, `:498` are deleted by construction, counted as moves. `asm-reloc.chiral:88` and `emit-core.chiral:388` become pattern guards |
| memory (⚑ `:334`) | about 10 more walks past `E361`'s 2048 MB line | not measured: `gc-checks` does not exist. `E361` measured 123 MB per discovery and 11 in one process (`E361-refusal-sums-SPEC.md:84`) | **constrains**: step 0 measures Phase 161's contained peak; the source mutants run on `E210`'s `mjudge` child route (`E210-gate-census-SPEC.md:324`) from the start |
| the phase | Phase 161, no second phase (`:287-289`, the catalog row) | `run-tests.sh` at HEAD holds no `run_phase 161`; `E210` step 2 adds it (`E210-gate-census-SPEC.md:413`), and `E361` and `E367` share it | **agrees**: Phase 161 |
| audited builds that rewrite rule T's forms (⚑ *added at audit*) | `ti-tcase` the one decision form, sites in `lib/lowering/tal/` | `E300` (SPEC audited) writes every constructor `native-lib`, `link-lib` and `buf-lib` dispatch on as `(ti-ncase src dn branches dflt)` and refuses a literal `ti-tcase` in a hand library (`E300-hand-written-tal-routine-names-SPEC.md:18-23`), over `sys.chiral`'s 151 (`:45`). `E330` (SPEC audited) moves `lib/lowering/tal/` to `lib/lowering/lower/` (`E330-chirality-lower-defined-built-SPEC.md:377-389`). `E319` (SPEC audited) adds jump terminators (`E319-checked-continuation-primitive-lower-level-SPEC.md:41-43`) | **constrains**: an ending holds no decision in any form TCode has when step 1 builds, `ti-tcase` today and `ti-ncase` from `E300`; read as "no `ti-tcase`", `E300`'s landing puts `nb-cmd-child` back in the closure, the defect EN-102 closed. Under `E330` the `chk.t` keys read `lowering.lower.sys`. Step 0 records each landed, and steps 3 and 5 name a site by its key, its line re-read there |

- **Constraints carried into §3:**
  - Every ending holds no decision of its own, and rules E, T and S each
    close to a fixpoint (EN-102); rule E reads ending `a-rel`s in
    `lowering/x64/` and `lowering/mach/` and closes over aliases only.
  - `ti-calln` read beside `ti-call`; the closure over literal `ti-fn`s in
    `lib/`, sites over every `lib/` def.
  - `E176`'s `nb-bounds-fail` in the closure; step 3's three arms as sites if
    landed.
  - Markers resolved through the import closure; `supervisor`'s `alarm` no
    marker.
  - The verdict reader on `N76`'s four fields; the writer's flag from `N76`'s
    SPEC; a root list, fail closed; a row whose def name two modules of the
    root's closure define, a finding.
  - Keys `chk.` and `grd.`, 64 bytes, alphabet checked.
  - Any decision form disqualifies an ending (`ti-tcase`, `E300`'s
    `ti-ncase`); `E300`, `E330`, `E319` recorded at step 0; sites named by
    key.
  - 11 run-time statuses residue under `L9`; `:2803`, `:2815`, `:2843`,
    `:2855` gain a compare at their move, `:911`, `:912` at theirs;
    `fused-of` returns its fields.
  - `N82`'s two tails: one entry each when its step 2 lands, owner
    `enforcement/N8`.
  - The peak measured, source mutants on `mjudge`.
- **Refusals:** none standing. This run raised two against the design's
  question 2 (rule T's ending, rule S's closure) and two facts (rule E's
  reach, question 8's statuses); EN-102 settled all four in the design
  (`enforcement-N77.md:336-345`) and EN-103 the emitter's tails (`:346`).

### Prior art

- **One routine, counted.** FD-137: Go and Rust target one out-of-line
  runtime routine at a bounds failure (`records/findings.md:4473`); FD-214:
  TALx86 checks inside `asub` and `aupd` (`:6262`); FD-63: every surveyed
  source counts a halting check as enforcement (`:1995`), and SPARK's guide
  credits the run-time check with the outcome and the proof with removing it
  (`:2015`). The census counts what halts and what is kept.
- **A record of kept checks.** FD-22 §8: LLVM's optimization remarks are an
  opt-in event stream, and "a definition no pass reported is
  indistinguishable from one no pass touched" (`records/findings.md:256`).
  That is why a guard site with no verdict row reads `kept` and a root with
  no file reddens, rather than either reading as discharged. FD-40 §4 pins
  `gnatprove`'s output page for its AoRTE category name only (`:642`).
- **Owed, unpinned.** Go's `-d=ssa/check_bce` listing, `cargo-geiger`'s
  census, and whether `gnatprove`'s unproved-check summary gates a build.
  `grep -n -i 'check_bce\|cargo-geiger\|gnatprove'` over
  `records/findings.md` finds only FD-40's and FD-63's SPARK pins. One
  `research` question (also owed by `E198`,
  `docs/elements/specs/E198-bounds-census-SPEC.md:346`); it informs the
  view's form and no conclusion here rests on it.

## 3. Change plan (ordered, commit-sized)

**The closure check at every step before step 5**, as `E210`'s
(`E210-gate-census-SPEC.md:168-176`): resolve `prog/compiler.prog`'s blob
before and after, check it non-empty, `cmp`. Steps 0 to 4 touch no compiler
source. Every judge is built by `judge_build` with the promoted binary. One
lib-touching build in flight at a time.

### Step 0: re-checks, no commit
- **Target:** the tree, after `E210` step 4, `E361`'s landing and `N76`
  built.
- **Change:** none. Record in the step's report:
  - Whether `N82` (`E371`) step 2 has landed: if so, its two tail entries
    are in `hand-checks.chiral` and the rule its spelling meets finds them.
  - Whether `E300`, `E330`, `E319` have landed: TCode's constructors as
    built, every decision form among them, and the module path of
    `sys.chiral`, carried into steps 1 to 5 (§2, the row added at audit).
  - `records/author-calls.md:809` and `:810` as ruled or open: step 4's M10
    and R6 are built under (b) only.
  - Phase 161's row count and its free ids (`X`, `L`, `MF`, `MS`, `MV`);
    `E367`'s `MS10` to `MS12` are taken whether or not it has landed; the names
    `gc-resolve`, `GcSrc`, `gc-owe`, `gc-vis`, `dsrc`, `mjudge`, `gj-mut` as
    built. A moved name is carried into steps 1 to 4.
  - `N76` as built: the source form's head, the marker names, `tg-guard`'s
    signature, the verdict writer's flag and path, the four fields' spelling,
    and whether a row carries its module.
  - `L9`'s declared classes and their statuses; `E176`'s steps landed.
  - `(def gc-checks`, `(def gc-verdicts` and `hc-` occur nowhere in `lib`,
    `prog` or `tools`.
  - The figures of §2 re-taken natively: closures, site counts per rule,
    marker sites, `prog/` counts.
  - Phase 161's contained peak, and one root's check time with the verdict
    flag.
- **Size:** S.

### Step 1: the library
- **Target:** `lib/evidence/gate-census.chiral`.
- **Change:**
  - **Rule E.** The trap set: every def under `lowering/x64/` or
    `lowering/mach/` holding no `case` whose body holds the adjacent pair
    `(b1 15) (b1 11)` or an `a-rel` naming a rule T ending, closed over
    parameterless `Bytes` defs built of members and literal bytes. A site is
    a reference to a member from a def outside the set, or the pair or an
    ending `a-rel` written inline in a def holding a `case`. Computed after
    rule T, whose closure it reads.
  - **Rule T.** Every literal `(ti-fn "<name>" n m CODE)` under `lib/`; the
    ending test over every `TCode` constructor as built (`t-seq`, `ti-ret`,
    `ti-retn`, `ti-tcase` at HEAD, and what step 0 records), seeded by
    `ti-sys _ 231` and `ti-sys _ 60`, to a fixpoint: an ending holds no
    decision form (`ti-tcase`, and `E300`'s `ti-ncase` once built), and its
    straight line reaches the exit syscall or a call to an ending, whatever
    follows it (a sentinel `ti-const` and `ti-ret` included). A site is a
    `ti-call` or `ti-calln` naming a closure member, in a `lib/` def, outside
    a member's own form.
  - **Rule S.** Seeded by `halt` and `exit` as resolved names, closed over
    `lib/` defs holding no `case` whose body ends in an application of a
    member. A site is an application of a member in expression position
    in a `lib/` def outside the closure; `data`, `declare`, `extern`, `import`
    and `porttype` forms are skipped, so `gate-judge.chiral:131`'s field is
    no call.
  - **Markers.** `N76`'s source form and markers and `tg-guard`, each resolved
    through the import closure; ordinal per def in source order, keyed
    `grd.<module>.<def>.<n>`.
  - **`gc-verdicts (-> Str GcVerdR)`**, one file's text: rows of four fields,
    def, ordinal, class, verdict; a line with a control byte, a field count
    other than four, a second row per (def, ordinal), a verdict outside
    `kept`, `discharged`, `handled`, a row over 256 bytes, or a last line
    without its terminator is a finding and the file counts no row.
  - **The join.** A marker site with no row reads `kept`; a row with no
    marker site is a finding (stale); a row whose def name two modules of
    its root's closure define is a finding; a marker in a module no root
    covers is a finding.
  - **Output `GcChkR`:** the sites (`chk.` keys, level, `file:line`,
    callee), the kept guards (`grd.` keys), handled guards by class, the
    three derived sets for the view, findings. The `chk.` and `kept` keys join
    `gc-owe`.
- **Gate:** none; it builds inside step 2's judge.
- **Size:** M to L, about 230 native lines (the design's 150 and 60, with the
  marker resolution and the join).

### Step 2: the fixture half
- **Target:** `prog/gate-census.chiral`; `tools/test/refusal-census.sh`;
  `tools/test/census/hand-checks-fx.chiral` (new);
  `tools/test/samples/e365/` (new).
- **Change:**
  - **Fixture lib**, under `samples/e365/lib/`. Each closure is two deep,
    its outer member written above its inner one, so one sweep in source
    order misses the outer (⚑ *audit: one deep, which one pass closes*): an
    x64 module with a `ud2` constant, an alias built from it and an alias of
    that alias above both, a reference to the outer alias from a deciding
    def, a stub holding an `a-rel` to the fixture ending and a reference to
    the stub; a TAL module with a raw-exit routine, a straight-line ending
    calling it and, above both, a second ending calling the first whose exit
    call is followed by a sentinel `ti-const` before its `ti-ret`, a routine
    every path of which ends after a decision (the `nb-cmd-child` shape: its
    calls are sites, a call to it is none; a second in `ti-ncase` if step 0
    finds `E300` built), a `ti-calln` site and a call spliced into a builder
    def; a source module with a wrapper of a wrapper of `halt` above it, two
    callers of the outer, a `halt` in a string and a constructor field named
    `exit`; a module whose local constructor is named `alarm`; two modules
    defining one def name in one root's closure; guard markers per `N76`'s
    form, one with no row in the well-formed file.
  - **Fixture verdict files**: one well-formed, holding a row of each
    verdict; one per grammar class of §4's table (a control byte, three
    fields, five fields, a duplicate key, an unknown verdict, an unterminated
    last line, an over-long row); one with a row for a deleted marker; one
    with a row naming the def two modules define.
  - **The fixture list**: roots, an owner map, an entry per expected site but
    one (unlisted), a stale entry, one with no owner, one with no reason.
  - **Input:** `vfile <root> <path>` per root, `dfx` per fixture source.
  - **X18**, fixture mode: the three derived sets, the site keys and the
    kept keys are exactly the pinned lists; findings exactly one unlisted,
    one stale, one unowned, one unreasoned, one stale verdict row, one
    ambiguous def row, and one per malformed file; the string `halt`, the
    field and the local `alarm` are absent; the row-less marker is among the
    kept keys, and the `discharged` and `handled` rows' guards are not.
  - **Library mutants**, each an edit of `evidence/gate-census.chiral` in a
    scratch `lib/` built with `JB_LIB`, red set pinned at X18:
    - MF28 each closure stopped after one sweep in source order: the outer
      wrapper's callers, the outer alias's reference and the outer ending's
      callers missed, and the inner members' references found as sites.
    - MF29 `ti-calln` not read.
    - MF30 a marker counted by bare name: the local `alarm` found.
    - MF31 a marker with no row read as `discharged`.
    - MF32 the reader takes a fifth field.
    - MF33 the reader keeps the first of two rows per key.
    - MF34 the reader accepts a control byte.
    - MF35 the ending test admits a routine holding a decision when every
      arm ends in an ending (the rule before EN-102): the `nb-cmd-child`-shaped
      routine joins the closure, its calls missed and the call to it found.
    - MF36 rule E's `a-rel` clause off: the stub's reference missed.
- **Gate:** Phase 161 at its step 0 count plus 10: X18 green, MF28 to MF36
  each killed on its pin. Registration passes. The closure blob is unchanged.
- **Size:** M. About 45 judge lines, 15 shell lines, about 160 lines of
  fixtures and verdict files, 40 of fixture list.

### Step 3: the live half and the residue
- **Target:** `tools/test/census/hand-checks.chiral` (new);
  `prog/gate-census.chiral`; `tools/test/refusal-census.sh`;
  `docs/definitions/status-ledger.md`.
- **Change:**
  - **The front end** runs the candidate compiler with `N76`'s verdict flag
    over each root `hand-checks.chiral` lists, into the judge's `tmp`, and
    hands `vfile`. The file is the compiler's, never a program's stdout.
  - **`hand-checks.chiral`**, on `tools/test/census/gate-reach.chiral:1-30`'s
    model:
    - `hc-roots`: `prog/compiler.prog`, then a root per guard-holding module
      outside its closure;
    - `hc-owners`, module prefix to row, longest whole-segment match, as
      `E361`'s `gc-owner` (`E361-refusal-sums-SPEC.md:188-193`);
    - one entry per site at HEAD, 37 by the amended rules: the 3 rule E
      sites `residue`, owner `lowering-and-emit/LE49`; each of the 23 rule
      T sites `residue`, owner `enforcement/N77` where its class is declared
      and its status a constant, else `diagnostics/L9`; the 11 rule S sites:
      `mem-region.chiral:44` (`capacity`), `asm-reloc.chiral:96`, `:88` and
      `emit-core.chiral:388` (`invariant`) by the same rule, owner
      `enforcement/N77` where `L9` declares the class, else
      `diagnostics/L9`; `emit-core.chiral:497`, `:498` owner
      `enforcement/N77` (step 5 deletes them, no class needed);
      `host-stop`'s five callers `excluded`, owner `E257`. ⚑ *Audit: `:96`
      read owner `enforcement/N77` unconditionally beside `:88` under
      `L9`, one class;*
    - one entry per site a build ahead added, where step 0 found it landed:
      `E176` step 3's three arms (§2), `N82` step 2's two tails, owner
      `enforcement/N8`;
    - one entry per kept guard the verdict files hold.
  - **L10** every site and kept guard accounted through `gj-residue`, no
    finding from `gc-checks`, at least one source and one verdict file read.
    Only `chk.` and kept `grd.` keys are owed, so an entry for a
    `discharged` or `handled` guard reads stale here; a `handled` guard
    prints by class in the view. ⚑ *Audit: a row L11 held these two clauses
    and no mutant reddened it apart from L10 (`E213`'s rule, a base row with
    no run mutant); the fixture's `discharged` and `handled` rows pin
    `gc-owe`'s composition at X18, and L12, L13 are renumbered L11, L12.*
  - **L11** the three derived sets equal the pins printed beside them.
  - **L12** one well-formed verdict file per listed root.
  - **Source mutants**, each a scratch `lib/` handed as `mlib` and judged on
    `mjudge`, numbered from MS13, since `E367` holds MS10 to MS12 in Phase
    161 (`E367-lowerings-refusal-profile-SPEC.md:322-331`; ⚑ *audit: these
    read MS10 to MS15*):
    - MS13 a kept predicate guard replaced by its `BODY` (the guard's check
      deleted): L10 on its stale `grd.` entry. Runs once `N76` has written
      one; until then a fixture guard in `samples/e365/` stands in and the
      row says so.
    - MS14 a new `x-trap` reference in `mach.chiral`: L10.
    - MS15 a new `ti-call` to `nb-arena-fail` in `sys.chiral`: L10.
    - MS16 a new `halt` in `lib/memory/mem-region.chiral`: L10.
    - MS17 a new straight-line `TIFn` ending in `ti-sys _ 231`, called from a
      deciding routine: L10, L11.
    - MS18 a new def in `lib/lowering/x64/mach.chiral` holding no `case` and
      `(b1 15) (b1 11)`, referenced from a def holding one: L10, L11.
  - **Front-end mutants:** MV1 the verdict file of `prog/compiler.prog`
    deleted: L12. MV2 a fixture program run by the judge prints a
    verdict-shaped line naming a live kept guard `discharged`; its pin is
    empty, so it passes on every row green and fails on any red, which a
    front end reading the program's stdout produces (a second row for the
    key, refused; or the guard read as discharged, its entry stale).
  - The status-ledger key gains `X18 L10 … L12 MF28 … MF36 MS13 … MS18 MV1
    MV2`.
- **Gate:** Phase 161 at step 2's count plus 11, every mutant killed on its
  pin, MV2 green. The closure blob is unchanged. The contained peak recorded.
- **Size:** M. About 30 judge lines, 20 shell lines, a census module of about
  80 lines.

### Step 4: the reading tokens and the conditional rows
- **Target:** `lib/evidence/gate-census.chiral` (`gc-tokens`);
  `records/census-readings.md`.
- **Change:** `gc-tokens` appends `checks=<n> kept=<n> handled=<n>
  residue=<n> excluded=<n>`; `--record` writes the next `CR-refusal-<n>`.
  Under `records/author-calls.md:810` (b) only, R6: the reader refuses a
  `handled` row on a class `L9` declares fatal. Under `:809` (b) only, M10: a
  kept guard's reaching def with its alarm entry dropped, refused. Neither is
  built while its call is unruled.
- **Gate:** X13 holds; the reading carries the tokens; `git status` clean
  after a plain run.
- **Size:** S.

### Step 5: the moves (compiler source)
- **Target:** `lib/lowering/tal/sys.chiral`; `lib/memory/mem-region.chiral`;
  `lib/lowering/mach/asm-reloc.chiral`; `lib/lowering/mach/emit-core.chiral`;
  `hand-checks.chiral`. Waits on `N76` built, `E176`'s routine and `L9`'s
  classes; each site moves only when its class is declared.
- **Change:**
  - Each site is found by its `hand-checks.chiral` key and its line re-read
    there; the lines below are HEAD's, which `E300` and `E330` move.
  - Each rule T site whose class `L9` declares and whose status is a constant
    onto `tg-guard`: `:140`, `:152` (capacity, crossing), `:1429`, `:1490`,
    `:1497`, `:1512` twice (capacity, bounds), and `nb-cmd-child`'s five,
    of which `:2803`, `:2815`, `:2843`, `:2855` gain the compare of the exec
    call's return. The 11 run-time statuses stay residue owned by
    `diagnostics/L9`; `:911`, `:912` gain the compare when they move.
    ⚑ *Audit: read "`:911`, `:912` gain the `exec` compare", two of the 11
    that stay.*
  - `mem-region.chiral:44` and `asm-reloc.chiral:96` onto `(guard capacity
    ...)` and `(guard invariant ...)`, each once `L9` declares its class;
    `mem-region`'s `pool-close` before
    the `halt` is dropped (the kernel closes at `exit_group`, `enforcement-N77.md:139-141`).
  - `asm-reloc.chiral:88`, `emit-core.chiral:388` onto `(guard invariant (is
    e PAT) ...)`.
  - `fused-of` returns `(Maybe FusedM)` with the fields its caller re-matched;
    `emit-code` matches `(some ...)` and `none`; `:497`, `:498` deleted.
  - Each moved site's entry deleted; each kept guard's entry added.
  - **Exit statuses**, before and after, one line each in the step's report:
    `:140` 1, `:152` 2, `:1429` `-22` (234), `:1490`, `:1497`, `:1512` `-22`,
    `nb-cmd-child`'s five 127; after, `L9`'s status for the class.
- **Build:** the cycle in [[working-discipline]]. Emission is unchanged for
  the TAL builder's output only if `tg-guard` emits today's instruction
  sequence; otherwise `C1 != C2` is expected and `C2 == C3` is the fixpoint.
  Report the sizes and the first differing byte.
- **Gate:** Phase 161 green with each moved site's entry gone and each kept
  guard's entry present; every suite phase as at the step's base.
- **Size:** M. About 120 lines in `sys.chiral`, 30 across the three source
  files, 20 in `emit-core.chiral` for `FusedM`.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 1 to 4 sit outside the compiler's
> closure, so the blob check stands in for generations unless it differs;
> step 5 owes the full cycle.

## 4. Conformance gate

- **Baseline:** Phase 161 at its count when step 0 runs (58 at `E361`'s step
  4, 69 after `E367`'s). It counts no hand-written check and reads no verdict.
- **Expected:** Phase 161 at the baseline plus 21: X18, L10 to L12 green;
  MF28 to MF36, MS13 to MS18 and MV1 each `RUN, killed` on its pin; MV2
  green on its empty pin. The reading carries the `checks=` tokens. R6 and
  M10, built only under `:810` (b) and `:809` (b), add one row each.
- **Named phase:** 161, `tools/test/refusal-census.sh`.
- **Mutant:** MS13 deletes one guard's check, the row's mutant: its `grd.`
  entry goes stale and L10 reddens. MS17 and MS18 add an ending and a trap
  constant no fixed list names, so a census aimed at today's names would
  pass them. Each runs on every suite run; one with a non-empty pin that
  matches nothing, fails to build or leaves every row green fails its own
  row through `gj-mut` (`E213-gate-witness-SPEC.md:380-396`); MV2, pinned
  empty, fails on any red.
- **The gate log** (FD-220, `docs/banks/attack-position.md:351-365`), carried
  from `enforcement-N77.md:377-387`:

| class | CWE | held by |
|---|---|---|
| a forged verdict row printed by a program under check | 117 | the front end hands the compiler's file at a path it names, never stdout; MV2 |
| one row read as two | 117, 93 | a control byte refuses the file; MF34 |
| a separator inside a field, a field missing or extra | 1286 | four fields exactly; MF32 |
| two rows for one (def, ordinal) | 1288 | refused; MF33 |
| a truncated or interleaved row | 1286 | the last line's terminator required; one writer |
| a row naming a deleted site, a guard with no row | 20 | stale finding; a marker with no row reads `kept`; MF31, MS13 |
| no file read as no kept guard | 20 | L12 per listed root; a marker outside every root a finding; MV1 |
| a file too large | 400 | a row over 256 bytes refused; the file stands apart from program output |
| a forged host stop | 117 | not at this reader; `E210`'s witness reads a host stop only from exit 99 |

- **Done when:** a suite run shows Phase 161 at the baseline plus 21 with
  every mutant killed on its pin, `hand-checks.chiral` holds every site and
  kept guard with a reason and an owner, and after step 5 no rule T or S site
  stands whose class `L9` declares with a constant status.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `N82`'s (`E371`'s) two emitter tails, entered by its step 2, owner
    `enforcement/N8` (EN-103).
  - The 3 x64 sites: `lowering-and-emit/LE49`.
  - The 11 run-time statuses and the classes: `diagnostics/L9`.
  - The `alarm` collision with `lib/runtime/supervisor.chiral:39`: `N76`'s
    build.
  - R6 and M10: under `:810` (b) and `:809` (b) only.
  - The call sites: `E314`, `diagnostics/L7`, `enforcement/N18`. The clamp:
    `E198`, owner `E176`.
  - `prog/`'s endings, a measured line (question 3).
  - Owed research: Go's `check_bce`, `cargo-geiger`, `gnatprove`'s gating.
- **Follow-on:** `E210` and `E361`, minted, build first; `E176` steps 1 and 2
  in flight; `E300`, `E330`, `E319`, audited, move rule T's forms and
  paths in whichever order they land (step 0). `N76` (`enforcement/N76`), `L9`, `LE49` are roster rows,
  unminted.
- **NEEDS-AUTHOR:** none from this run. `:796`, `:809`, `:810` stay
  `N76`'s and `N18`'s.
- **Related:** [[arcs/parts/enforcement-N77]]; [[arcs/parts/enforcement-N76]];
  [[decisions/decision-census-gates]]; [[banks/attack-position]] Shard 3
  (FD-220); `records/findings.md` FD-22, FD-63, FD-137, FD-214;
  `docs/elements/specs/E210-gate-census-SPEC.md`;
  `docs/elements/specs/E361-refusal-sums-SPEC.md`;
  `docs/elements/specs/E176-str-sub-bounds-SPEC.md`.
