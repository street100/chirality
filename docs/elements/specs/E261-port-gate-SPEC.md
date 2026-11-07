---
element: E261
slug: port-gate
title: **The port-check is the type-check, and H8 is keyed on the crossing**
design: arcs/parts/syscall-custody-SC6.md
status: audited
updated: 2026-11-07
---

# E261 SPEC: **The port-check is the type-check, and H8 is keyed on the crossing**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/syscall-custody-SC6.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program declaring a `(profile ...)` whose loaded composite holds a
  def naming a crossing that some profile's port list lacks is refused in `front-load`,
  after `tot-gate` and before the peel, with the text
  `profile (ports): def <def> names crossing <crossing> outside the port set of profile <P>`,
  rendered from a new `Reason` arm. Probe A (`(ports fd-close)` over
  `(fd-close (adopt-fd 9))`) is refused naming `adopt-fd` and `compile-main`; the three
  alias fixtures are refused at check naming `fd-close`, `fd-close` and `poll`. Erase calls a
  per-crossing entry label, `<crossing> entry`, and emit appends one entry `TIFn` per
  distinct entry the object program calls, each tail-jumping to the shared wrapper. H8
  compares entry labels, its refusal names the crossing called and the object fn carrying
  the call, and under a profile a call from object code straight to a wrapper label is
  refused as reached around its entry. `cw-extern-of` is gone. PRB-135 closes, and the
  kernel comment PRB-139 records as false (`lib/typing/kernel.chiral:157-159`) is amended
  with the sense (b) statement at `:171-172`.
- **Chosen shape:** Shape A, the derived per-crossing entry, with the check-time judgment
  beside `tot-gate` (design §5, "Chosen"). The port set names crossings in sense (b) at
  composite grain, the extern names the composite's defs name, and H8 is the floor beneath
  on the same key: a program ships only when both admit (design §5, "Which crossings the
  port set names"). The judgment reads def bodies and never the `Sheet` fold (design §5
  question 2).
- **Non-goals:** reachability-scoped charging, so probes B and C stay refused as they are
  today (design §5, `docs/definitions/totality.md:178-179`); judging the thirteen unwrapped port
  crossings (PRB-136, `enforcement/N71`, which writes no `crossing-wraps` row; their
  wiring is GAP-36's); whether the prelude's
  externs cross (`tool-authority/TA15`); a load-time declaration check beside `cat-fenced`
  (`tool-authority/TA12`); H8's text as a value (`errors-as-values/EV17`); a run mutant for
  `ck-tiprog` (`enforcement/N11`); any change to `sys-row`, `ck-tiprog` or the permitted set.

## 2. What the code forces

Read at `HEAD` `f91daa76`, 2026-11-07. Every line number below is HEAD's. The design's own
line numbers are the working tree's (design header), and the working tree carries another
session's uncommitted `E259` hunks in four files this element edits:
`lib/lowering/compile-emit.chiral` (34 lines), `lib/lowering/tal/erase.chiral` (19),
`lib/typing/diag.chiral` (4) and `tools/test/arity.sh`, plus `lib/module/loader.chiral`
(120), which it reads. `git diff --stat` at `f91daa76`. The audit re-read every HEAD line below
on 2026-11-07 at `HEAD` `3cb14a43`: no file under `lib/`, `prog/` or `tools/` changed between
the two commits, so the numbers stand. E259's uncommitted change reaches past those four files
(`git diff --stat HEAD -- lib prog tools`: 24 files, among them `lib/lowering/tal/bytes.chiral`,
`lib/lowering/upper/lower.chiral` and both `mach` files), every build compiles the whole of
`lib/` from the working tree, and `bin/chirality-bin` is tracked (`git ls-files bin`), so a
build run beside those hunks would promote a binary carrying them. The SPEC's content stands on
HEAD alone: none of the three precedents absent at HEAD is load-bearing below. The precondition
at step 0 is about the shared tree and the one promoted binary.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the gate site, `lib/lowering/compile-front.chiral:511-518` | one case after `tot-gate` at `:516`, the Sig whole and the bodies the loader's | `front-load` cases `tot-gate` at `:516` and builds `fl-ok (seal-erase (specialize-singletons sig))` at `:518`; `tot-gate`'s refusal is a string (`tot-holdout-msg`, `lib/typing/totality-check.chiral:159-160`), and the load's is `(str-cat "load: " (dg-msg m))` at `:514` | agrees. The new case wraps `:518`'s `fl-ok`; its refusal goes through `dg-msg` as the load's does |
| the profile list, `lib/typing/kernel.chiral:65`, `:250` | "the first profile lacking it" (design §5 question 5) | `mk-profile` carries `(name Str) (ports (List Str))` first; `sig-add-profile` conses (`lib/module/loader.chiral:111-112`), so `sig-profiles` is latest declared first. `ports-manifest` lives in `compile-front.chiral:432-438`, which `lib/typing/` cannot import | constrains: the gate keeps no intersection. It walks each profile's own port list in stored order and names the first lacking the crossing, so for the intersect fixture the evidence is `B`, the only profile lacking `fd-close`. The membership helper is local to the new file |
| the walk, `lib/surface/syntax.chiral:22-39` | 17 `Term` arms, the `KArm` list and the default | 17 arms. `t-pi` holds a `Seat` whose row is a `Term` (`:14`, `seat-row` `:41`); `t-refine` holds `RfAtom` operands (`:17`); `t-row` holds `REnt` args and a var list (`:19`, `:39`). `tot-tr` (`lib/typing/totality-check.chiral:84-105`) is the sibling walk and spells `t-app` by spine | agrees, with three small list walks beside the arm walk. `t-app f a` walks `f` before `a`, so `(fd-close (adopt-fd 9))` yields `fd-close` then `adopt-fd`. `t-global` is a leaf: every def is scanned at composite scope, so no call is followed |
| the crossing predicate, `kernel.chiral:405-406` | `sig-prim-crosses` over each `t-prim` | `(sig-prim-crosses s n)` reads `ty-crosses` off the stored extern type; the 35 prelude externs answer false | agrees |
| the `Reason` sum, `lib/typing/diag.chiral:125-145` | one arm, one line in each of eight tables | ten arms; eight exhaustive tables: `dg-reason-tag` `:151-162`, `dg-subject` `:200-211`, `dg-incumbent` `:217-228`, `dg-newcomer` `:232-243`, `dg-declared` `:269-280`, `dg-observed` `:284-295`, `dg-msg` `:331-342`, `dg-doc` `:573-723` (its `r-arity` arm `:711-723`). No `case` over `Reason` exists outside `diag.chiral` (grep for `((r-relayed` and `((r-skipped`) | agrees. `r-arity`'s rows (`(dc-none)`, `(qw)`) are the precedent for an arm with no declaration and no quantity |
| `Reason`'s exhaustiveness rows, `tools/test/arity.sh` | not named | Phase 24's G1 builds one value of "ALL TEN" arms (`arity.sh:196-221`) against `G1_WANT` (`:261`), and M9 renames each tag in a loop over nine names with the count asserted at 9 (`:463-479`). `tools/test/samples/e157_diag.prog`'s `dgt-all` is a sha256-pinned nine-value chain, homed at `diagnostics/V4` (`docs/arcs/diagnostics-arc.md:273`) | constrains: G1's probe and `G1_WANT` gain the eleventh arm, M9's loop gains `port` and its count reads 10, and its `ok` text (`:477`, "all ten tag strings") reads eleven, in the commit that adds the arm. `e157_diag.prog` and Phase 14's nine-arm walk stay `V4`'s |
| the table and its leaf, `lib/lowering/tal/crossing-wraps.chiral:11-65` | the entry-label function lives here, the leaf erase imports | 44 rows `:14-57`, `cw-lookup` `:60-65`, one import, `prelude/prelude` (`:11`), which holds `str-cat`, `str-find`, `str-sub`, `str-eq`. Keys are distinct | agrees. `cw-entry` and its inverse `cw-entry-of` go here; distinct keys give distinct labels |
| the space-in-name precedent, design `erase.chiral:146-147` | "A space in the name keeps each out of the surface's reach" | **absent at HEAD.** `prim2lib-table` ends at `erase.chiral:141`; the sentence and its `seal-arr exit` rows are `E259`'s uncommitted hunk | constrains, without changing the shape: the property is the reader's: an atom ends at the first whitespace, `(`, `)`, `"` or `;` (`lib/surface/sexp.chiral:72-73`, `atom-end` `:101-107`), so no surface symbol holds a space, and it holds whether or not `E259` lands first. The SPEC cites the reader instead of the precedent |
| erase's crossing rewrite, design `erase.chiral:235-240` | the entry label written into the call | at HEAD `erase-instr-onto` `:217-230`: the `cw-lookup` at `:220`, the two `n-call dst wrapper srcs` at `:223` and `:225`, the Unit overwrite kept | agrees. One `let` binds the target once, which also gives Phase 5's M4 a single needle |
| link-on-use, design `compile-emit.chiral:369-373` | `with-buf-lib`'s rule | **absent at HEAD.** `with-buf-lib` and the `blib-*` walk are `E259`'s uncommitted hunk; at HEAD `emit-elf-m` (`:346-371`) links `native-lib ++ link-lib ++ obj` whole (`:349`) | constrains: E261's collector is its own walk over `obj` and does not depend on `with-buf-lib`. If `E259` has landed at step 0, the entries go inside `with-buf-lib`'s argument; if not, after `obj` |
| the entry's arity, design §4 Shape A | link-lib's wrapper arity or the extern's spine, "the SPEC picks" | every wrapper is a `TIFn` with `nparams` (`lib/lowering/tal/ir.chiral:51-52`) except `nb-heap-allocated`, a label in the x64 trailing block (`lib/lowering/x64/mach.chiral:573`); its call sites pass one argument, `(heap-allocated unit)` (`tools/bench/crypto-kernel.sh:65`). A `ti-call`'s `args` is lowering's rendering of the extern's kept domains, and every call to one entry comes from one extern's one declared type | constrains, and resolved: every entry reads the extern's spine as the call carries it, the length of the first calling `ti-call`'s `args`. The entry forwards exactly what the call passed today, so the wrapper sees the arguments it saw before |
| the entry's body and cost, `lib/lowering/mach/emit-core.chiral:428-439`, `:518-536` | a TIFn whose call is a tail call, about 7 + k instructions | `tail-call-of` takes a `ti-call` whose `dst` the next `ti-ret` returns, at most six args (`:428-439`); `emit-fn` places `(a-label name)` (`:532`), the prologue and `store-params` (`:518-523`); `x-tca` is the jump (`x64/mach.chiral:1055`). The widest wrapper takes six (`nb-sys-mmap`) | agrees. Body `(t-seq (ti-call k w (0 .. k-1)) (ti-ret k))`, `nparams` k, `nregs` k + 1, the `wrap-put-t` register convention (`lib/lowering/tal/sys-linkage.chiral:29-33`) |
| the clobber table, `x64/mach.chiral:1425-1501` | none | `x64-clobbers` keys on the instruction kind (`cal`, `sys`, ...), never on the callee | agrees: a call to an entry clobbers as a call to a wrapper does |
| where the entries are built, `sys-linkage.chiral:84-99` | "the way `sys-bindings` is", from the table | `sys-bindings` derived at `:93`; `link-lib` at `:98-99`; the file imports `ir` and `crossing-wraps` (`:21`, `:24`) | agrees. `cw-entry-fn` (crossing, wrapper, arity to `TIFn`) goes beside `sys-bindings`; the walk over `obj` that finds the calls goes in `compile-emit.chiral` beside H8's |
| H8, `compile-emit.chiral:196-264`, message `:356-359` | entries compared, the crossing named exactly, the object fn named, a direct wrapper call refused, `cw-extern-of` retired | `cw-wrappers` `:212-214`, `cw-extern-of` `:216-219`, `ports->wrappers` `:224-230`, `xw-instr` `:231-238` returning `Maybe Str`, `xw-fns` `:254-258` binding each fn's `nm`, `manifest-offender` `:260-264`; the message names `(cw-extern-of crossing-wraps w)` and the wrapper; `cw-extern-of` is named in the comment at `:275` | constrains: the offender becomes a two-arm sum carrying the crossing or wrapper and the fn, `xw-*` thread the fn name, and the comparison's key is stated once (`h8-key`) so the allow set and the call are keyed by one function |
| the chokepoint and the label check, `compile-emit.chiral:353`, `:361-362` | an entry holds no `ti-sys`; `first-dup-go` sees its label | `ck-tiprog` walks the whole `image` (`:353`); `first-dup-go image` (`:361`) walks `TIFn` names | agrees, provided the entries are inside `image` |
| any pass between erase and emit keyed on a wrapper's name | none | the only `ti-call`s to wrapper labels outside the table are in `lib/lowering/tal/sys.chiral` and in the `wrap-*` bodies of `lib/lowering/tal/sys-linkage.chiral:29-77` (`nb-sys-write` at `:32`, `:42`, `:48`, `:56`, `:62`, `nb-sys-exit-group` at `:77`), both the linked runtime (grep of `"nb-sys-`, `"wrap-` and `"nb-heap-allocated"` over `lib/lowering`, `lib/typing` and `lib/module`); the table's readers are erase `:220`, sys-linkage `:93`, H8 and the loader's extern honesty (`lib/module/loader.chiral:472`), none of which writes a call; no lowering pass under `lib/lowering/` writes one into object code | agrees: under a profile, a direct wrapper call in `obj` is a lowering defect, as design §5's table states |
| the cost of the inverse | not stated | every `ti-call` in `obj` is classified on every compile (the collector) and under a profile (H8). A table walk with `str-cat` per call would allocate per call in an arena nothing reclaims | constrains: `cw-entry-of` tests for a space with `str-find` first (no allocation; `-1` when absent, `lib/prelude/string.chiral:27`), then cuts the six-character suffix `" entry"`, looks the rest up and confirms the spelling. The cut is the suffix, never the prefix before the first space: a table key holding a space, the spelling `E259`'s `prim2lib` rows use, would invert by prefix to the wrong key, and its entry would be neither an entry nor a wrapper to H8 and pass every profile |
| Phase 4, `tools/test/profile-target.sh` | six rows, two mutants | 34 base rows, the red log (`:39-41`), `check` through `bin/chirality check` (`:47-60`), the mutant block `:180-295` with `mut_row` over `mutant_build` (`tools/test/mutant.sh`). M3 (`:268-294`) refuses every profile clause and pins 23 rows | constrains: M3's pinned set gains the six new rows, each of which carries a `(profile ...)` |
| Phase 5, `tools/test/syscall-manifest.sh` | a gate-off compiler by `sed` over the base blob, `CHIRALITY_COMPILE`, three moved rows, alias rows, two mutants with pinned red sets | 12 rows: four `poison` rows (`:113-123`) that build compilers from `BASE_BLOB` (`:76-77`) by `sed` (`poison`, `:79-101`), eight `prof` rows (`:130-163`). No red log, no leg, no mutant pinning: a FAIL is only counted | constrains: Phase 5 gains Phase 4's red-log and leg shape, and one helper that builds a compiler from `BASE_BLOB` under a list of `sed` expressions with a no-match guard |
| Phase 12 | the alias fixtures are `runs_*` and no phase reaches them (design §5 question 7, citing `tools/test/test-floor.sh:44`) | at HEAD Phase 12 is NOT PORTED (`tools/test/run-tests.sh:451`) and `test-floor.sh` is untracked; in the working tree it lists `punch/reject_*.prog` alone. `runs_*` is the punch README's name for "compiles and misbehaves at run time" (`tools/test/samples/punch/README.md:4-6`, working tree). The whole of `tools/test/samples/punch/` is untracked at HEAD (`git status`), the three alias fixtures with it, though PRB-135 cites them (`records/lenses/problems.md:1899`) | constrains: nothing to move, and Phases 4 and 5 read the three fixtures by path, so step 1 commits those three files by pathspec with the rows that read them; a fresh clone otherwise fails P4-2 to P4-4 |
| profiled programs elsewhere | Phases 4 and 5 compile the only profiled programs | `(profile ` appears in `prog/demo/profile-*.chiral` and `prog/demo/verify-total.chiral`, none holding `compile-main` and none imported, so Phase 7's sweep (`run-tests.sh`, `grep -rl '^(def compile-main'`) reaches none; under `tools/` only the two phase scripts | agrees |
| byte pins | emitted bytes move | the suite's byte comparisons are relational (`tools/test/apply-word.sh:211`, `tools/test/span-over.sh:674`); no phase pins an ELF's absolute bytes | agrees: the full suite reads it |

- **Constraints carried into §3:** the gate walks profiles in stored order and names the
  first lacking the crossing; the entry's arity is the first calling `ti-call`'s;
  `cw-entry-of` cuts the suffix, not the prefix; H8 keeps scanning `obj` alone; erase
  binds its target once; H8's key is one function; `cw-entry-of` tests for a space before it
  allocates; Phase 4's M3 pin grows by six; Phase 5 gains a red log, a leg and the blob
  helper; Phase 24's G1 and M9 gain the eleventh arm; the three alias fixtures are committed
  with step 1; `E259`'s uncommitted change, the four shared files and every other file it
  touches, must be committed before this build edits them (step 0).
- **Refusals:** none. Status `draft`.

### Prior art

[[records/findings]] FD-154 (`records/findings.md:5142`) is the design's survey and covers
the key choice: the check-time systems key on the authority's own name, and WebAssembly
keeps one index per import even when two imports resolve alike (WASMSYNMOD:334), which is
the object-level reading the entry labels give. The fork this SPEC adds is how an entry is
built: a forwarding stub per name over a shared body is the ELF procedure linkage table's
shape, one stub per imported symbol. Query run: `grep -n "PLT\|thunk\|trampoline\|import stub"
records/findings.md`, no pinned source. No claim here leans on it, so nothing is owed; a
revisit that cites the PLT owes its pin first.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-50`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, a stop at `C4`. A comment-only edit counts. Step 1 leaves emission
> alone and should converge at `C1 == C2`. Step 2 changes erase, the compiler's own blob
> calls crossings (`read`, `write-fd`, `exit`), so `C1`, emitted by the old erase, differs
> from `C2`, and the first agreement is `C2 == C3`.

**The byte census**, at steps 1 and 2, after E260's SPEC §3: every root under `lib/` and
`prog/` holding `^(def compile-main`, less symlinks, cut once from the step's base commit and
compiled serially under the promoted binary before and the candidate after; a root's record
is its size, its sha256, and a refusal's first 300 characters. The blob is the base commit's,
so a root that imports `typing/diag` or `lowering/compile-front` compiles the old text under
both binaries: the census compares the compiler, not the step's source. Step 1: every root
agrees, since step 1 changes no lowering or emission file and no root declares a profile. Step 2: every root that compiled before compiles after; the
movers and the unmoved are counted, and a root that moved and whose blob names no
`crossing-wraps` key is reported. The record goes in the scratchpad, its counts in the commit
message.

### Step 0: the preconditions and the baseline
- **Target:** none in the tree.
- **Check:**
  - `E259`'s uncommitted change is committed, and its binary promoted, or wholly absent
    from the working tree: its hunks in `lib/lowering/compile-emit.chiral`,
    `lib/lowering/tal/erase.chiral`, `lib/typing/diag.chiral` and `tools/test/arity.sh`, and
    every other file it touches, since the build compiles all of `lib/` and the files outside
    the four depend on the hunks inside them. More generally, `git diff --stat HEAD -- lib prog
    tools/test` names no file but this element's. Until that holds, stop and report with
    nothing written: a pathspec commit cannot separate two elements' hunks in one file, and
    both builds promote the tracked `bin/chirality-bin`.
  - The three `runs_profile_wrapper_alias_*.prog` fixtures exist in the working tree with
    the text PRB-135 measured; they are untracked, and step 1 commits them.
  - Re-take every HEAD line of §2 at the base commit. If `E259` landed, `with-buf-lib`
    exists and takes the entries (step 2).
  - Rerun probes A and D (design §2) and the three alias fixtures on the base binary: A
    and D check OK, the fixtures compile and run to 16, 19 and 0.
  - Save the `gate-check` baseline at the base commit, and `python3 tools/lens/lens.py check`'s
    count.
- **Size:** 0 lines.

### Step 1: the check-time judgment
- **Target:** `lib/typing/port-gate.chiral` (new); `lib/typing/diag.chiral` at the `Reason`
  sum and its eight tables; `lib/lowering/compile-front.chiral` at the imports (`:28`) and
  `front-load` (`:516-518`); `lib/typing/kernel.chiral:155-159`, `:171-172`;
  `tools/test/profile-target.sh`; `tools/test/syscall-manifest.sh`; `tools/test/arity.sh`;
  `tools/test/samples/punch/runs_profile_wrapper_alias_close.prog`, `_intersect.prog` and
  `_poll.prog`, added by pathspec, unchanged.
- **Change:**
  - `diag.chiral`: after `r-arity` (`:145`), `(r-port (what Subject) (crossing Str)
    (profile Str))`, commented as a def naming a crossing some profile's port set lacks.
    Rows: tag `"port"`; `dg-subject` `w`; `dg-incumbent` and `dg-newcomer` `(dc-none)`;
    `dg-declared` and `dg-observed` `(qw)`; `dg-msg` `(dg-port-msg w c p)`; `dg-doc` a
    `diag-head` of the same text. `dg-port-msg` is
    `<dg-subject-tag> <dg-subject-name> names crossing <c> outside the port set of profile <p>`,
    which for `(subj-def "compile-main")` reads `def compile-main names crossing adopt-fd
    outside the port set of profile P`.
  - `port-gate.chiral`, importing `typing/kernel`, `typing/diag` and `prelude/list`:
    `(data PortR () (port-ok) (port-out (why Reason)))`; `pg-names : Sig Term (List Str)`,
    every `t-prim n` with `(sig-prim-crosses sig n)` in walk order, a head before its
    arguments, over all 17 arms with `pg-names-list`, `pg-names-arms`, `pg-names-atoms` and
    `pg-names-ents` beside it, leaves `nil`; `pg-mem`; `pg-lacks : (List Profile) Str
    (Maybe Str)`, the first profile in stored order whose port list lacks the crossing;
    `pg-first : (List Profile) (List Str) (Maybe (Pair Str Str))`; `pg-defs : Sig (List
    Profile) (List (Pair Str (Pair Term Term))) PortR`, whose per-def line is
    `(case (pg-first ps (pg-names sig body))` and whose hit is
    `(port-out (r-port (subj-def nm) c p))`; and
    `port-gate : Sig PortR`, `(nil (port-ok))` on an empty profile list, else
    `(pg-defs sig (sig-profiles sig) (sig-globals sig))`. Those two spellings are the
    mutant needles of §4 and must occur once each in the compiler blob. A header states the
    sense (b) reading, the composite scope (`docs/definitions/totality.md:178-179`) and the
    design.
  - `compile-front.chiral`: `(import "typing/port-gate")` beside `:28`; in `front-load`'s
    `(tot-proven)` arm, `(case (port-gate sig) ((port-out r) (fl-err (str-cat "profile
    (ports): " (dg-msg r)))) ((port-ok) <the fl-ok of :518>))`; the E11 paragraph at
    `:495-502` names the second gate and that a source declaring no profile pays nothing.
  - `kernel.chiral`: `:157-159` states that a crossing the façade re-exports is charged to
    no sheet, since no `lib/ports/*.port` registry opens a coordinate and nothing is charged
    when none is open (`lib/module/loader.chiral` `kinds-charge`), PRB-139; `:171-172`
    states sense (b) as the crossings the composite's defs name, computed by
    `typing/port-gate` from the stored bodies, and no fold over (a). The loader comment
    PRB-139 also names stays open.
  - `profile-target.sh`: six rows after the `(total)` rows, two mutants, M3's pin (§4). A
    leg's red log is in run order and `mut_row` compares it whole (`:240`), so the six
    descriptions enter M3's pin after `no (total): the same unproven def is ADMITTED`, in
    row order.
  - `syscall-manifest.sh`: `blob_cc NAME SED...`, which copies `BASE_BLOB`, applies each
    expression, refuses an expression that changed nothing, builds with `$CC`, checks the
    result non-empty and prints its path or `FAIL:<why>`; the gate-off compiler
    `OFF_CC`, taken from `CHIRALITY_GATE_OFF_COMPILE` when set and otherwise built by
    `blob_cc gate-off "$GATE_OFF"`, with a row for its build, compared against the control
    row's clean-blob build (`:113`) and not against `$CC`, which a caller may have built from
    other text; `prof_off`, `prof` under
    `CHIRALITY_COMPILE="$OFF_CC"`; rows `:138`, `:142`, `:161` moved to `prof_off` with
    their texts unchanged.
  - `arity.sh`: G1's probe gains `(cons (dg-reason-tag (r-port (subj-def "ar-main")
    "ar-cross" "ar-prof")) ...)`, `G1_WANT` gains `port,`, M9's loop gains `port` and its
    count reads 10; "ALL TEN" and "ten" in G1's comments, and "all ten" in M9's `ok` text
    (`:477`), read eleven.
- **Size:** ~M. `port-gate.chiral` ~75, `diag.chiral` ~18, `compile-front.chiral` ~7,
  `kernel.chiral` ~8, `profile-target.sh` ~45, `syscall-manifest.sh` ~35, `arity.sh` ~6.
- **Build:** `C1 == C2` expected. Census: every root agrees. Phases 4, 5, 13, 14, 24 and the
  full suite green against step 0's baseline. Phase 5 at this step: 13 rows.

### Step 2: the per-crossing entry, and H8 keyed on it
- **Target:** `lib/lowering/tal/crossing-wraps.chiral`; `lib/lowering/tal/erase.chiral`
  `:208-230`; `lib/lowering/tal/sys-linkage.chiral` after `:93`;
  `lib/lowering/compile-emit.chiral` `:196-264`, `:266-292`, `:346-362`;
  `tools/test/syscall-manifest.sh`.
- **Change:**
  - `crossing-wraps.chiral`: `(def cw-entry (-> Str Str) (lam (c) (str-cat c " entry")))`
    and `cw-entry-of : Str (Maybe (Pair Str Str))`, the crossing and wrapper a label is the
    entry of: `(str-find l " ")` negative gives `none`, as does a label shorter than seven
    characters; else `c` is the label less its six-character suffix,
    `(str-sub l 0 (- (str-len l) 6))`, and the answer is its `cw-lookup` when
    `(str-eq (cw-entry c) l)`, else `none`. The header
    (`:1-10`) says erase routes to the entry and the entry to the wrapper, and why a space.
  - `erase.chiral`: in `erase-instr-onto`'s `(some wrapper)` arm,
    `(let (tgt (cw-entry op))` binds the target and both `n-call`s (`:223`, `:225`) call
    `tgt`; the comment at `:208-216` says so.
  - `sys-linkage.chiral`: `cw-entry-fn : Str Str I64 TIFn`, crossing, wrapper and arity k
    to `(ti-fn (cw-entry c) k (+ k 1) (t-seq (ti-call k w <0 .. k-1>) (ti-ret k)))`, with
    the register list helper; a comment that it is derived from the table as
    `sys-bindings` is.
  - `compile-emit.chiral`:
    - the walk `xe-code`, `xe-branches`, `xe-fns` over `obj` collecting, per distinct entry
      label, `(cw-entry-fn c w (length I64 args))` from its first call (`length` takes its
      type argument, as `tail-call-of` spells it, `emit-core.chiral:435`), and
      `cross-entries : (List TIFn) (List TIFn)`;
    - `emit-elf-m`'s image (`:349`) puts `(app-tfn obj (cross-entries obj))` where `obj`
      stood, inside `with-buf-lib`'s argument if `E259` landed;
    - `(def h8-key (-> Str Str) (lam (c) (cw-entry c)))`, one line, the mutant needle of M7;
    - `ports->wrappers` becomes `ports->keys`, `(h8-key p)` for each port with a table row;
    - `(data H8Off () (h8-outside (crossing Str) (fn Str)) (h8-around (wrapper Str) (fn Str)))`;
    - `xw-instr`, `xw-code`, `xw-branches`, `xw-fns` take the fn name and return
      `(Maybe H8Off)`: a call whose `cw-entry-of` is `(some (pair c w))` is admitted when
      `(h8-key c)` is in the allow set and is otherwise `(h8-outside c fn)`; a call whose
      label is in `(cw-wrappers crossing-wraps)` is `(h8-around f fn)`;
    - `manifest-offender` returns `(Maybe H8Off)` and is still called on `obj` (`:356`),
      never on `obj` with the entries appended: an entry calls its wrapper by construction,
      and scanning it would refuse every profiled program as reached around; the message at `:356-359` becomes
      `E76 profile REFUSED emit: crossing <c> (in <fn>) is outside the declared profile port
      set` and `E76 profile REFUSED emit: wrapper <w> (in <fn>) is called around its
      crossing's entry`;
    - `cw-extern-of` (`:215-219`) deleted; the comments at `:196-210` (the vocabulary is
      the entry labels; an entry is `TIFn`, so `ck-tiprog` and `first-dup-go` see it) and
      `:275` follow.
  - `syscall-manifest.sh`: the red log and leg after `profile-target.sh:39-41`, `:221-249`;
    every FAIL branch of `poison` and `prof` records its description; rows `:138`, `:142`,
    `:161` re-pinned; three alias rows on `prof_off`; the base-empty row and two mutants (§4).
- **Size:** ~M. `crossing-wraps.chiral` ~14, `erase.chiral` ~6, `sys-linkage.chiral` ~14,
  `compile-emit.chiral` ~55 changed, `syscall-manifest.sh` ~60.
- **Build:** `C2 == C3` expected, `C1 != C2` correct. Census as stated. Phases 4, 5, 7 and
  the full suite green against step 0's baseline.

### Step 3: the tree reads the landing
- **Target:** `docs/elements/ledger.md` and `docs/elements/catalog.md` E261 rows,
  `docs/definitions/status-ledger.md`, `docs/definitions/bug-classes.md:63` (cell M for H8)
  and `:404` (cell R at check), `records/lenses/problems.md` PRB-135 and PRB-139 (the kernel
  half), the roster cells of `syscall-custody/SC6` and `SC7`
  (`docs/arcs/syscall-custody-arc.md:181-182`, working tree: `SC7`'s row is uncommitted at
  HEAD) and its census row at `:86`.
- **Change:** each states what was built, cited at the landed lines. No compiler source.
- **Size:** ~S.

## 4. Conformance gate

- **Baseline:** Phase 4 reads 38 passed (34 rows, the base-empty row, M1 to M3); Phase 5
  reads 12 passed, no mutant; probe A and the alias fixtures admitted at check (design §2).
- **Expected:** Phase 4 reads 46 passed, every mutant's red set as pinned. Phase 5 reads 19
  passed, every mutant's red set as pinned. Phase 24's G1 reads eleven tags and M9 10 of
  10. Every other phase as the baseline.
- **Named phases:** 4, `run_phase 4 "composition manifest (profile/target)"
  profile-target.sh`, and 5, `run_phase 5 "syscall manifest enforced (E76 chokepoint)"
  syscall-manifest.sh` (`tools/test/run-tests.sh:145-146`).

**Phase 4, six new rows.** Each through `check`; a fixture row's source is
`"$(cat "$HERE/samples/punch/<file>")"`. Every text below is the `Reason`'s, which names
the def, and H8's does not.

| row | source | want |
|---|---|---|
| P4-1 `port-check: adopt-fd outside the set is REFUSED at check` | probe A: `(import "ports/fd")`, `(target Svc (require run (-> I64 I64)))`, `(profile P (ports fd-close) (target Svc))`, `(def compile-main (=> I64 I64) (lam (n) (case (fd-close (adopt-fd 9)) (unit 7))))` | 1, `def compile-main names crossing adopt-fd outside the port set of profile P` |
| P4-2 `port-check: wrapper alias close is REFUSED at check` | `runs_profile_wrapper_alias_close.prog` | 1, `def compile-main names crossing fd-close outside the port set of profile P` |
| P4-3 `port-check: wrapper alias intersect is REFUSED at check` | `runs_profile_wrapper_alias_intersect.prog` | 1, `def compile-main names crossing fd-close outside the port set of profile B` |
| P4-4 `port-check: wrapper alias poll is REFUSED at check` | `runs_profile_wrapper_alias_poll.prog` | 1, `def compile-main names crossing poll outside the port set of profile P` |
| P4-5 `port-check: (ports put) over ports/stdio is ADMITTED` | `(import "ports/stdio")`, the target, `(profile P (ports put) (target Svc))`, `(def compile-main (=> I64 I64) (lam (n) (do (put "p") 7)))` | 0, `OK` |
| P4-6 `port-check: a root binding print and put under (ports put) is ADMITTED` | probe D: `(import "prelude/prelude")`, `(module svc (cat C) (alt upper))`, `(extern print (=> Str Unit))`, `(extern put (=> Str Unit))`, the target, `(profile P (ports put) (target Svc))`, `(def compile-main (=> I64 I64) (lam (n) (do (put "d") 7)))` | 0, `OK` (re-run 2026-11-07 on the shipped binary: OK) |

**Phase 5, after step 2.** Base rows run under `CHIRALITY_COMPILE` or `bin/chirality-bin`;
gate-off rows under `OFF_CC`, built from `BASE_BLOB` with
`GATE_OFF='s|(pg-defs sig (sig-profiles sig) (sig-globals sig))|(port-ok)|'`. A gate-off
row's text pattern is a `grep` BRE; `[^)]*` stands for the carrying fn where the SPEC has not
measured it.

| row | compiler | want |
|---|---|---|
| the four H7 `poison` rows, `:113-123` | `$CC` | unchanged |
| `gate-off: the check-time gate switched off in the base blob builds` | `blob_cc` | built, non-empty, differs from the control row's clean-blob build |
| `:130`, `:135`, `:148`, `:151`, `:157` | base | unchanged: compile 0, run 42 |
| `:138` `profile names a DIFFERENT crossing -> REFUSED` | gate-off | 1, `E76 profile REFUSED emit: crossing print (in [^)]*) is outside the declared profile port set` |
| `:142` `empty port set + a crossing -> REFUSED` | gate-off | 1, the same pattern |
| `:161` `two profiles: intersection narrows -> REFUSED` | gate-off | 1, the same pattern |
| `H8: wrapper alias close is REFUSED at emit` | gate-off | 1, `crossing fd-close (in compile-main) is outside the declared profile port set`. ⚑ `compile-main` is UNMEASURED: a reading, below, that the build confirms or re-pins |
| `H8: wrapper alias intersect is REFUSED at emit` | gate-off | 1, `crossing fd-close (in [^)]*) is outside the declared profile port set` |
| `H8: wrapper alias poll is REFUSED at emit` | gate-off | 1, `crossing poll (in [^)]*) is outside the declared profile port set` |

The alias-close row pins the fn as `compile-main` on the reading that the body's own
`case` scrutinee is evaluated in the `TIFn` named for the entry def, the label `emit-elf-m`
resolves (`compile-emit.chiral:366`). If the build measures another fn, the row is pinned on
the measured name and this SPEC amended in the same commit.

At step 1, before H8 is re-keyed, the three moved rows keep their HEAD texts and Phase 5
reads 13; the alias rows and mutants arrive with step 2.

**The mutants.** Phase 4's are `mut_row` over `mutant_build` (`profile-target.sh:231-249`).
Phase 5's are `blob_cc` builds: each mutant's expression over `BASE_BLOB` gives `MUT_CC`,
and the same expression with `GATE_OFF` gives `MUT_OFF_CC`, so one mutant reaches both
compilers; a leg re-runs the whole file with `CHIRALITY_RED_LOG`, `CHIRALITY_COMPILE=MUT_CC`
and `CHIRALITY_GATE_OFF_COMPILE=MUT_OFF_CC`, and the legged run builds `poison` compilers
with `MUT_CC` from the clean blob. Each mutant must build, must differ from the base, and
pins its FULL red set; a base red set that is not empty fails the phase first.

| mutant | phase | patch | red set |
|---|---|---|---|
| M1 `port-purity-off` | 4 | unchanged | unchanged: `port is PURE (does not cross)` |
| M2 `total-clause-dead` | 4 | unchanged | unchanged: `(total): an unproven def is REFUSED` |
| M3 `known-clause-refuses-all` | 4 | unchanged | its 23 rows and P4-1 to P4-6, each declaring a `(profile ...)` the mutant refuses at parse |
| M4 `port-gate-off`, the check-time gate returning ok | 4 | `lib/typing/port-gate.chiral` 1 `(pg-defs sig (sig-profiles sig) (sig-globals sig))` to `(port-ok)` | P4-1 to P4-4. P4-1 compiles at both steps. At step 1 P4-2 to P4-4 compile too, since H8 is still keyed on the wrapper (PRB-135); from step 2 H8 refuses them with a text that names no def |
| M5 `port-gate-sheet-fold`, the gate folding `Sheet.crossings` | 4 | `lib/typing/port-gate.chiral` 1 `(pg-first ps (pg-names sig body))` to `(pg-first ps (concat Str (map-list Sheet (List Str) sheet-crossings (sig-sheets sig))))` | P4-1 to P4-4, the fold empty over registries; and P4-6, `svc`'s sheet holding `print` |
| M6 `h8-keyed-on-wrapper` | 5 | `s|(def h8-key (-> Str Str) (lam (c) (cw-entry c)))|(def h8-key (-> Str Str) (lam (c) (case (cw-lookup crossing-wraps c) (none c) ((some w) w))))|` | the three `H8: wrapper alias` rows, each compiling. The moved rows stay green: `wrap-print` is outside `{wrap-put}` and outside the empty set, and the text still names `print` |
| M7 `erase-calls-wrapper` | 5 | `s|(let (tgt (cw-entry op))|(let (tgt wrapper)|` | the profiled positives `:135`, `:151`, `:157`, each refused around the entry, and the six gate-off rows, each refused with the around text, which carries no `is outside the declared profile port set`. `:130` and `:148` stay green: no profile, and no crossing |

Every new row names a run mutant that reddens it: P4-1 to P4-4 by M3, M4 and M5; P4-5 by
M3; P4-6 by M3 and M5; the three moved rows by M7; the three alias rows by M6 and M7. The
two control rows are reddened by the harness: the base-empty row by any red base row, and
the gate-off build row by `GATE_OFF` matching nothing, which is M4's needle, so a renamed
`pg-defs` call fails M4's build and this row together. The HEAD rows `:130` and `:148`
are reddened by no mutant here and stand as HEAD left them, with the four `poison` rows,
which are themselves mutants of the registry.

- **Done when:** Phase 4 reads 46 passed and Phase 5 19 passed with M1 to M7 each on its
  pinned red set, Phase 24 reads eleven `Reason` tags and M9 10 of 10, steps 1 and 2 each
  recorded a census whose counts are in the commit, and the suite matches step 0's baseline
  elsewhere.

## 5. Residue and links

- **Deliberately unbuilt:** reachability-scoped charging at either gate (probes B and C),
  the refinement `docs/definitions/totality.md:178-179` names, no roster row; the judgment over
  the thirteen unwrapped port crossings, PRB-136 and `enforcement/N71`, and their
  `crossing-wraps` wiring, GAP-36; the prelude's
  crossings, `tool-authority/TA15`; the load-time declaration check,
  `tool-authority/TA12`; H8's text as a value, `errors-as-values/EV17`; M for `ck-tiprog`,
  `enforcement/N11`; the loader comment PRB-139 names (`lib/module/loader.chiral:264-266`)
  and whether the registries open coordinates, PRB-139's open half, `TA12`'s seam; the
  nine-arm `Reason` fixtures, `e157_diag.prog` and Phase 14's G3, `diagnostics/V4`. The
  punch fixtures keep their `runs_*` names, which record the 2026-11-06 defect and are cited
  by PRB-135 (`records/lenses/problems.md:1899`).
- **Follow-on:** `syscall-custody/SC2` (the finer grain), `syscall-custody/SC5` (the default
  profile), `lowering-and-emit/LE33`.
- **Related:** [[arcs/parts/syscall-custody-SC6]], [[arcs/syscall-custody-arc]],
  [[records/findings]] FD-154, `records/lenses/problems.md` PRB-135, PRB-136, PRB-139,
  [[definitions/totality]], [[bug-classes]] `:63`, `:404`, `E11`, `E70`, `E76`, `E157`,
  `E182`, `E204`, `E259`, [[working-discipline]].
