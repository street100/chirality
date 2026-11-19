---
element: E315
slug: def-refused-unlowerable
title: **A root definition that cannot lower under any use is refused**
design: arcs/parts/baseline-alignment-AL12.md
status: audited
updated: 2026-11-18
---

# E315 SPEC: **A root definition that cannot lower under any use is refused**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/baseline-alignment-AL12.md` made the design decisions and an audit gated
> them before this element minted (`c1b24254`). An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** when emit accepts a program, `compile-all` refuses it if a
  `def` of the root extent has no emitted label, is not type-level, is not itself
  an arm, and its blame leaf falls in a refusing class of the closed list C4; the
  message names each such def, its chain and its leaf. `chirality check` and
  `chirality compile` go through the same refusal, so neither answers OK over a
  root def that has no object code under any use (PRB-90). Under it, the skip
  records the refusal reads are made true: the peel reads only the global a name
  resolves to (PRB-217), erase's record names the op erase refused and exists for
  every erase failure (PRB-219), and the closure pass records each form it
  declines (Q13).
- **Chosen shape:** B2 with C4, D1 and T1 (design §5). The refusal sits inside
  `compile-all` (B2). Which defs refuse is C4: the blame leaf decides, through the
  closed list of design §4 C4, with the closure pass's own declines recorded (D1)
  and two record repairs where each record is built (T1).
- **What rides on the author's veto.** Two things here are the session's design
  call of 2026-11-18 and no ruling: the narrowing that settles Q12 (a def whose
  lowering a use or the containing program decides keeps E256's rule), and C4 with
  its closed leaf list as the reading of that narrowing (design §5, Q12, and the
  line "No NEEDS-AUTHOR. Two calls ride on the author's veto"). This SPEC builds
  them as written and changes neither. A veto of either reopens the design by
  `revisit`; the census of step c is the measurement a veto would be weighed
  against.
- **Non-goals:**
  - the exit-code class of the new refusal, `baseline-alignment/AL2` (Q7). It is
    raised as `ca-err` from the lowering seam of `ca-round`, where AL2's split
    finds it;
  - a def whose type contradicts its own declare (P9, PRB-218), owned by
    `checker-core/CK28` (E328; CK61 closed into it). T1 stays true after that fix (design §4 T3);
  - routing rows for `env-close`, `poll2`, `sock-send-fd`, `time-mono`,
    `notify`, `port-close`, `secret-seal`; their owners lift the limit rows of
    step e when they land (Q11);
  - the leaves of a root def that is itself an arm. Exempt whatever its leaf, the
    named under-refusal of design §4 C4 (R15's law kept whole);
  - a bank for "a gate reaches its subject" (Q10, reported to the session).

## 2. What the code forces

Read at HEAD `c1b24254`; the SPEC audit re-read the cited lines at `b5d8bee4`, with no change to `lib/`, `prog/`, `bin/` or `tools/` between the two. Probes reused from the design:
`/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/census2`
(the final-round census, `an3.py`, `out81/`) and
`/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/al12q`
(`an5.py`, the C4 classifier as measured; `dwalk.prog`, the decline walk;
`erase.prog`; `decl81.txt`). No probe was re-run by this stage. The SPEC audit added one, `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/e315a` (`rerun.prog` over a scratch `lib/` whose `closconv.chiral` writes each decline into `dsk`; `cmp.py`), cited at the `CCOut` row.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/compile-all.chiral:34-64`, `ca-round` | the refusal after `elf-ok`, inside the round loop | `(elf-ok b) (ca-ok b)` at `:52` is the one accepting arm; `skips`, `fns`, `sig` and `ex` are all in scope there (`:35-42`). A refused round re-enters at `:61` with `ex2`, so the refusal sees only the final round | agrees |
| emitted labels | "a def with no emitted label" | `emit-elf-m` reifies every NFn it is handed (`compile-emit.chiral:381-384`, `reify-all nfns`) and prunes nothing, so the label set is the names of `fns` in `br-ok` (`compile-back.chiral:133`). An NFn's name is `n-fn`'s first field (`lib/typing/erased-nf.chiral:53`) | agrees |
| the root extent | the forms after the last `(end-module …)`, the whole blob without a marker | both providers write each marker on its own line, `printf '\n(end-module "%s")\n'` (`bin/chirality-resolve.sh:257`, byte-pinned to `lib/module/resolve.chiral`'s concat-mods), and the root file gets none (`:299-305`). `bin/chirality` appends its stub and its `--entry` alias after the root (`:101`, `:177-178`), so both sit in the root extent. The loader charges names to a coordinate only when a `(module …)` form opened one (`lib/module/loader.chiral:122-140`), and a root file usually opens none, so the Sig cannot answer "is this name the root's" | constrains: the name set is read from `src`, which `compile-all` holds (`:65-69`) |
| reading `src` twice | a root-extent name set "from the front" | `bo-split` reads the whole blob (`lib/evidence/blob-owner.chiral:127-145`); on the compiler's own blob that doubles the parse inside a self-build kept under 1 GB (`bin/chirality:40-43`). `bo-defined` and `bo-head` (`:175-195`, `:72`) are the tree's reader of a form's defined name, and the module imports only the preludes and `surface/sexp`, which are already in the compiler's closure (its header, `:6-12`) | constrains: locate the last marker line by a text scan, read the tail alone, keep `def` heads only |
| `lib/lowering/skip-diag.chiral:15-16` | the refusal reads the four record kinds | every body-compile failure is `sk-extern <lower's string>` (`compile-back.chiral:259-276`), so `call target not lowered: X` and `reference stays upper: X` are `sk-extern` strings, and an erase record is a bare op in the same constructor (`:192-197`). `blame-chain` treats every `sk-extern` as a leaf (`skip-diag.chiral:98-115`) | constrains: the classifier has its own walker, parsing those two prefixes; `blame-chain`, `format-blame` and `format-causes` are untouched (E187 R5) |
| telling erase's record from lower's | design C4 items 1 and 2 | every lower string carries a space (`lower.chiral:290-473`, the list in §3 step c); an extern name carries none; erase's own reasons all carry spaces and are a fixed set (`erase.chiral:271`, `:275`, `:277`, `:279`, `:282`, `:303`, `:307`, `:315`, `:319`, `:320`, `:371`, `:379`, `:440`, `:443`, `:470`, `:471`, `:515`) | constrains: item 1 is a bare symbol or `extern does not lower: X`; item 2 is a string from erase's fixed set; any other string is outside the list and exempt |
| `compile-back.chiral:189-197`, `filter-erasable` | T1: record erase's op, a record for every failure | erase's reason `m` is in hand at `:191` and dropped; the op is re-derived by `first-nonlowering-op` (`:330-333`) through `lowerable-prim?` (`:290-298`), which knows no routed crossing (routing at `erase.chiral:340`) | agrees. `first-nonlowering-op`, its four helpers and `lowerable-prim?` (`:285-333`) have no other caller in `lib`, `prog` or `tools` (grep, 2026-11-18) and go with the repair |
| `compile-front.chiral:361-370`, `peel-globals` | T1: peel only the first entry of each name | the walk recurses over the whole list and peels every entry; `glookup` (`:227-229`) and `sig-global-ty` (`lib/typing/kernel.chiral:398-399`) take the first; `sig-add-global` conses (`loader.chiral:79-80`) | agrees: a `seen` list threaded through the walk, an entry whose name is already seen skipped |
| `format-causes` (`skip-diag.chiral:44-75`) | T1 moves messages only where the old record was untrue | every `peel` record in the list prints as `X does not lower: …` in any refusal that reaches `format-causes`, imported or not (`defunc-lines`, `:54-56`). The 30 declare-then-retype files include `lib/typing/kernel.chiral` and `lib/lowering/tal/erase.chiral` (design §2c), so a reject row importing either has printed a false placeholder line until now | constrains: step b's census lists every moved message, imported placeholders included, and checks each gate's pinned text |
| `lib/lowering/upper/closconv.chiral:701-811`, collect | D1: one record per declined form, naming the def | the declines are the silent arms: `reg-lam` `:704` (chain shorter than the arrow), `:707` (`fob` false), `:709` (a capture unknown or a function); `lam-lit` none for a bare literal (`:718-727`), walked at `cwalk-struct` `:764`; `cwalk-app-head` `:796` (a variable head of non-arrow type), `:797` (of unknown type), `:805-806` (a partial application with no arrow type), `:811` (a head that is not a name). A primitive head (`c-prim`) also falls to `:811`'s `_` arm and is no decline: the census's walk exempted it (`al12q/dwalk.prog`, its `((c-prim p) 0)` arm), and the audit probe measured that writing it as one marks every primitive application (`min`, `max`, four in `fill`). An over-applied head shares `:808` with every saturated call, and an over-applied variable shares `:794` with poisoning | constrains: the over-application decline is written only when the argument count exceeds the arity; `:808`'s saturated arm, `:809` (no arity) and a `c-prim` head at `:811` stay silent |
| the def name and "inside a registered literal" | threaded to `reg-lam`, `cwalk-struct`, `cwalk-app-head` | `cwalk` and its eleven helpers share one signature (`:731-743`) and thread only `CState` (`:581`). `collect-defs` (`:891-902`) knows `fname` and walks the def's body after `def-ctx` strips its own lambdas. `reg-lam` returns the state unchanged on a decline, and its one caller (`:749`) then descends anyway at `cwalk-descend` (`:754-758`) | constrains: the def name and the inside flag ride `CState`, and `reg-lam` reports whether it registered, so `cwalk-descend` sets the flag only over a registered literal |
| `CCOut` (`closconv-driver.chiral:148`), `FR` (`compile-front.chiral:456`) | the decline list rides out beside `dsk`, through `CCOut` and the front | `ccout` is destructured with three fields by three gated probes (`prog/e256-closure-dispatch.prog:77`, `prog/e186-capture-fields.prog:287`, `prog/e258-seal-probe.prog:59`; Phases 57, the capture-fields phase, the seal phase), and `fr-ok` with five by five more (`prog/e188-apply-spine.prog:62`, `prog/optimizer-census.prog:210`, `prog/e185-apply-word.prog:120`, `prog/e259-region-buffer.prog:145`, `tools/test/samples/e284/op-probe.prog:102`). Collect reads the def's own text and the Sig's types and never `ex` (`closconv-driver.chiral:174`), and `ca-round` holds the same `sig` the closure pass is run on (`front-round`, `compile-front.chiral:519-520`) | constrains: the path. The refusal calls `collect-defs` itself on the one leaf def it must decide, over `build-sigv sig` (`closconv-driver.chiral:94`), and reads the declines collect wrote. The design left the path to this SPEC (§6, "the decline record's type and its path"); the record is still written by the walk that decides it, so this is D1: the one decision is stated once, by `cwalk`. The refusal runs that walk a second time on one def; D2's second walker, a mirror of collect's predicates that drifts when `cwalk` changes, does not arise. The re-run equals the pass because no branch of `cwalk`, `reg-lam`, `lam-lit` or `cwalk-app-head` reads a `CState` field (`closconv.chiral:701-811`; the state is only threaded and written by the `st-add-*` helpers), and collect does not read `ex`. Measured by the audit probe (`e315a`), contained, peak 646 MB building it: on `c09_seal_pure.prog`, `c15_written.prog` and E277's `a3_t8.chiral`, every def's declines from the full pass, from a second full pass, and from `collect-defs` on that def alone with a fresh `CState` are equal (13, 15 and 17 defs), and `c9`, `c15` and `ok` carry exactly `decl81.txt`'s declines. `CCOut` and `FR` keep their arity and no probe changes |
| the projector and type-level tests | as the census classified | `an5.py:4` reads a projector off the leaf def's type, `(-> D (-> …))` or `(=> …)` with `D` a data name; type-level is `an3.py`'s `type_level` over the def's signature. The compiler holds the Sig: `sig-global-ty` for the type, `ty-cod` (`compile-front.chiral:203-204`) for the codomain, `data-has-fn` (`specialize-singleton.chiral:55`) for a data with a function field | constrains: projector = a one-domain arrow from a data type `data-has-fn` holds of, whose codomain is an arrow; type-level = `ty-cod` is a universe |
| arms | "not itself an arm" | `an5.py` takes an arm as a name owning an `sk-defunc` record, and walks `reference stays upper: X` to `X`. `ca-round`'s `ex` names the arms later rounds excluded (`compile-all.chiral:25-32`) | constrains: an arm is a def owning an `sk-defunc` record or named in `ex` |
| record owners | a skip counts against the root by name | `an5.py`'s `owner` maps `f$…` to `f` | constrains: a record is the root def's when its name is the def or the def followed by `$` |
| `bin/chirality:161-178`, the stub | stays, stops hiding anything | the comment at `:161-165` says "the loader has already checked every def by then", untrue after step c only in what it omits | constrains: reworded in step c |
| Phase 12's front door | a fixture module under `tools/test/samples/` | Phase 12 builds through `bin/chirality` (`tools/test/test-floor.sh:22`, `:39`), whose roots are fixed at `lib:prog` (`bin/chirality:48`), and its run rows are the glob `tools/test/samples/e168_*.prog`, `e170_*.prog` (`prog/gate-test-floor.chiral:13`) | constrains: Phase 12's fixture module sits under `prog/samples/e315/`, below the globs eight front ends take over `prog/samples` |
| Phases 45, 57, 58, 74 | each adds its fixture directory to its roots | the fixture blob lines are `tools/test/linear-record.sh:73`, `tools/test/closure-dispatch.sh:103`, `tools/test/effect-row.sh:94`, `tools/test/dep-seat.sh:65` (`closure-dispatch.sh:78` and `dep-seat.sh:55` define the shared `blob` helper, which also resolves `closure-dispatch.sh`'s probe at `:106` and `:122`); `effect-row.sh:122` also resolves fixtures over each mutant's scratch `lib/`, and the same files resolve mutant compilers (`tools/test/open-ro.sh:122`'s form) | constrains: the fixture root goes on every line that resolves a fixture, over the real `lib/` and over a mutant's, and on no line that resolves a compiler |

- **Refusals:** none. Every target admits the chosen shape; the constraints
  above are carried into §3.

## 3. Change plan (ordered, commit-sized)

Eleven steps. Two promote: **b** and **c**. The rest edit no file in
`prog/compiler.prog`'s resolved closure. Each such step says so and checks it:
the compiler blob, resolved with `chirality_blob_file` before and after the
step, is byte-identical (`cmp`, each side checked non-empty first). One writer
per file, one agent on the gate.

### Step 0: preconditions

- **The lock.** The promotion lock on `bin/chirality-bin` is agent-tier
  procedure, held by the session's relay under the heading "Promotion lock on
  `bin/chirality-bin`". Before steps b and c, wait for any live `LOCK`
  to release, append `LOCK bin/chirality-bin: <session> for E315 step <b|c> from
  <HEAD>`, and after the landing commit `RELEASE bin/chirality-bin: <session>,
  E315 step <b|c> at <commit> (binary <sha8>, <bytes> B)`. A build on an older
  base is re-run on HEAD before landing.
- **A worktree of HEAD**, outside the shared tree. Every step edits there; no
  other lane's hunk is staged. At this writing the shared tree carries another
  lane's uncommitted `run_phase 46` (E243 peel-index) and untracked
  `prog/demo/passman-min`; neither is this element's.
- **The base is its own fixpoint**, in the worktree: `prog/compiler.prog`'s blob
  resolved with `chirality_blob_file`, checked non-empty and saved (65 modules and the root, 66 files, at `b5d8bee4`);
  `bin/chirality-bin` compiles it to `C1`, checked non-empty and `cmp`ed equal to
  `bin/chirality-bin`. A difference stops the run.
- **Phase 114 is free.** `grep -n 'Phase 114\|run_phase 114'` over
  `tools/test/run-tests.sh` (highest `run_phase` 100 at HEAD), `docs/elements/specs/`,
  `docs/arcs/parts/` and `.planning/` finds only the AL12 and AL1 designs, this
  SPEC, and the session relay's line naming AL12 (re-checked at `b5d8bee4`).
  Re-run at step d.
- **The census, re-taken at HEAD.** The census2 probe compiler rebuilt by the
  promoted binary and run over the 81 roots, then `an5.py`, each under
  `tools/contain/contain.sh -m 1024 -t 900`, one at a time: 47 roots refusing, 24
  of them newly, the 13 gated roots of step a among them, and no module of the
  compiler's closure among the 47 (`mach.chiral`, `alloc.chiral`,
  `emit-core.chiral` exempt as projectors; design §6, "The build rule"). The
  compiler's root extent is `compile-main` alone (`prog/compiler.prog:15-20`),
  which lowers. A different count stops the run and goes back as a `revisit`
  on the design.
- **Size:** none in the tree.

### Steps a1 to a6: the 13 gated repairs, one phase each

Each moves a deliberately dead def out of its root into a fixture module the
root imports; the row's subject holds across the import (design Q16). Each
phase is re-run green **on the promoted base** before its commit, so no phase is
red at any commit, and every repair lands before step c. None edits the
compiler's closure; each checks the blob `cmp` above and promotes nothing. A
fixture module holds no `compile-main` and no `(module …)` form.

| step | phase | rows and defs (design §6) | module and root |
|---|---|---|---|
| a1 | 7 | `prog/scriba/samples/t7_pty_cap.prog`: `acquire-then-read`, `one-vec` into `prog/scriba/samples/t7-pty-cap-dead.chiral`, imported; the header `:5-9` kept. `prog/scriba/scriba-test-b1.prog`: `test2-alist-get` (`:12-14`) wraps `str-eq` in a lambda, no module | `prog` resolves both; Phase 7's root list (`tools/test/run-tests.sh:184`) takes only files with `compile-main` |
| a2 | 12 | `tools/test/samples/e170_port_twin.prog`: `pe-secret-out` (`:74`) into `prog/samples/e315/e170-secret-out.chiral`, imported as `samples/e315/e170-secret-out`; its reject twin keeps the subject | `lib:prog` through `bin/chirality`. Before the commit, every front end that globs `prog/samples` (`effect-row.sh`, `extern-honesty.sh`, `membrane.sh`, `span-over.sh`, `tal-check.sh`, `run-tests.sh`, `user-refusal.sh`, `transport.sh`) is read to confirm the subdirectory is outside its glob, and each such phase re-run |
| a3 | 45 | A1 `once`, A3 `drain` (`prog/gate-linear-record.chiral:138`, `:142`; fixtures `tools/test/samples/e242/A1.chiral`, `A3.chiral`) into `tools/test/samples/e242/mods/` | `linear-record.sh:73` resolves the fixture blob over `$REPO/tools/test/samples/e242/mods:$REPO/lib` |
| a4 | 57 | R24 `sh` (`e256_callee_fails.prog`), R29 `usep`, `unused` (`e256_erased_unused.prog`) into `tools/test/samples/e256-mods/` | the fixture line of `closure-dispatch.sh` (`:103`; none resolves a fixture over a mutant `lib/` at HEAD) gains the root; the `blob` helper (`:78`), the probe lines and the compiler blob lines (`:116`) do not. R29's `idp` site and its erased stored domain stay in the program, since collect walks every def of the blob |
| a5 | 58 | C9 `c9`, C15b `c15`, C22b `c22` (`prog/gate-effect-row.chiral:234`, `:244`, `:257`) into a `mods/` directory beside their fixtures | `effect-row.sh:94` and `:122`, the fixture lines over the real and the mutant `lib/`. Mutant MC's red set (`:482`) still holds C15b, a load-time refusal |
| a6 | 74 | A2 `fill`, A3 `fill` and `ok`, P1 `f` and `g` (`prog/gate-dep-seat.chiral:262`, `:264`, `:268`; fixtures under `tools/test/samples/e277/`) into `tools/test/samples/e277/mods/` | `dep-seat.sh:65`'s fixture blob line; the `blob` helper (`:55`) and the compiler line (`:82`) unchanged. MK2 still reddens A2 (the seat judgment at `fill`'s recursive call runs at load); P1's load stays inside its deadline |

- **Size:** about 13 new fixture modules and 13 edited sources, +150 and -90;
  five front-end lines; each step S.
- **Check per step:** the phase green on the base with its row count unchanged;
  for a4 to a6, each phase's mutants keep their pinned red sets.

**Built 2026-11-18** (`198b42c6` to `4609783f`), blob byte-identical at every
step, suite equal to its baseline row for row (1,254/13, the same deadline reds in
Phases 12 and 71, each green alone). Two departures, both to keep a phase green:

- a4's modules sit in `prog/samples/e315/`, and `closure-dispatch.sh` is unchanged.
  Phase 44's live set (`tools/test/user-refusal.sh:62`) resolves every
  `tools/test/samples/*.prog` under `lib:prog` alone, so a module imported by a
  top-level `tools/test/samples` root must sit under `prog`. The row above put it
  under `tools/test/samples/e256-mods/` and turned Phase 44 16/11. Steps c and d
  face the same constraint for any fixture a top-level root imports.
- a5 re-records the blob-sha cells of C9, C15b and C22b in
  `tools/test/samples/e39/corpus.tsv` (row N61 pins each root's blob); their ELF sha,
  verdict and observation are unchanged.

### Step b: the two record repairs (T1), promotes

- **Target:** `lib/lowering/compile-front.chiral`, `peel-globals` (`:360-370`);
  `lib/lowering/compile-back.chiral`, `filter-erasable` (`:187-197`) and the
  family `first-nonlowering-instr`, `-term`, `-branches`, `-block`, `-op`,
  `lowerable-prim?` (`:285-333`).
- **Change:**
  - `peel-globals` gains a `(List Str)` of names already walked, threaded from the
    head of the list; an entry whose name is in it is passed over with no NDef and
    no record. Its one caller, `bridge-sig` (`:486`), passes `nil`. The first entry
    of each name is the one `glookup` resolves (PRB-217).
  - `filter-erasable` keeps erase's reason `m` from `(xf-err m)`. When `m` begins
    `prim not in native subset: `, the record is `sk-extern <the rest of m>`, the
    op erase refused, so `leaf-label`'s line keeps its shape and names the right
    extern. Otherwise the record is `sk-extern m`, erase's reason verbatim, on the
    arm that today writes nothing (PRB-219). The `first-nonlowering-*` family and
    `lowerable-prim?` are deleted: nothing else reads them, and a second reading
    of erase's table is the defect.
- **Emission:** untouched. A shadowed placeholder never peeled (its body is
  `(t-type 0)`, P4), so the NDef list is unchanged; `filter-erasable` changes
  records only. **Expected first agreement `C1 == C2`**; a difference is a defect
  to report, never absorbed.
- **The census of moved messages.** On the candidate beside the base, every root
  of the census plus every Phase 12 reject, punch and run fixture: the refusal
  message, old and new. Expected movers: the three wrong erase ops of P7
  (`wl-init` `sock-connect` to `sock-send-fd`; `wl-path`, `headless.chiral`'s
  `main` `env-open` to `env-close`), and every message that printed a shadowed
  placeholder's `does not lower: body: (type 0)` line, imported ones included
  (§2). Each mover listed in the commit; each gate whose pinned text holds a
  mover is re-read, and a pinned false line is a red this step owns and fixes in
  the same commit.
- **Gates:** the full suite on the candidate, then promote under the build rule
  ([[working-discipline]] `:19-50`: build-new, test, promote, a non-empty check
  before every `cmp`, a stop at `C4`).
- **Size:** about +25 and -55 in two files; M.

### Step c: the refusal, promotes

- **Target, new:** `lib/lowering/root-lowers.chiral`, every top-level name
  prefixed `rl-`, importing `prelude/prelude`, `prelude/list`, `prelude/string`,
  `lowering/skip-diag` and nothing that imports the compiler's front or back, so
  the classifier mutants build over it alone.
  - `(data RlFact () (rl-fact (name Str) (tylevel Bool) (projector Bool) (declined (List Str))))`.
    `declined` holds the reasons of the leaf def's own declines outside every
    registered literal.
  - `(data RlHit () (rl-hit (chain (List Str)) (detail Str)))`.
  - `rl-erase-reasons`, the fixed prefixes of erase's reasons as a `(List Str)`:
    `native prim needs 2 operands: `, `bget needs 2 operands`, `blen needs 1
    operand`, `str-len needs 1 operand`, `const of a data type does not erase`,
    `call: no result register for `, `con: unknown constructor `, `con: a
    transparent constructor reached erase-instr: `, `con: no declared data of `,
    `ret: no result register`, `case: a transparent case with no branch`,
    `erase: ` (`erase.chiral` lines in §2).
  - `rl-refusals : (List Str) (List Str) (List Str) (List SkRec) (List RlFact) -> (List RlHit)`,
    over the root def names, the emitted labels, the arms (owners of `sk-defunc`
    records, and `ex`'s names), the final round's skip list, and the facts. The
    subjects are root defs with no label of their own name that own a record
    (name `d` or `d$…`), are not type-level, and are not arms. For each, the leaf
    walk, fuel 100 as `blame-chain`'s, a cycle or spent fuel exempt:
    - a name beginning `$applyn`, or an arm: **exempt** (an `sk-defunc` leaf);
    - no record: **exempt** (lowered, or imported with no record; none measured);
    - `sk-peel`: **refuse, item 3**, unless the leaf is type-level;
    - `sk-callee c`: walk to `c`;
    - `sk-extern s` with `s` beginning `call target not lowered: ` or `reference
      stays upper: `: walk to the named def;
    - `sk-extern s`, `s` a bare symbol, or beginning `extern does not lower: `:
      **refuse, item 1**;
    - `sk-extern s`, `s` beginning one of `rl-erase-reasons`: **refuse, item 2**;
    - `con: unknown data`, `con: unknown ctor`, `outline: unknown data`, `case on
      unknown data` (`lower.chiral:349`, `:351`, `:381`, `:408`): **refuse, item 4**;
    - `prim stays upper` (`:303`): **refuse, item 5**;
    - `body is not a lambda chain` (`:473`): **refuse, item 6**, unless the leaf
      is a projector;
    - `higher-order application`, `lambda stays upper`, `partial application`
      (`:336`, `:304`, `:319`): **refuse, item 7** when the leaf's `declined` is
      non-empty, **exempt** otherwise;
    - `unbound var`, `string literal not in the literal table`, `call returns
      several words: no one-word lowering`, `over-application`, `case on
      non-data`, `branch not a ctor` (`:290`, `:293`, `:299`, `:339`, `:321`,
      `:365`, `:414`, `:420`): **refuse, item 8**;
    - any other string: **exempt**. The list is closed; a string a later change
      adds refuses nothing until this table names it.
    Records are read in list order, `peel` first, as `an5.py:37-56` reads them.
  - `rl-message : (List RlHit) -> Str`:
    `a root def lowers under no use: ` then each hit as its chain joined by
    `join-arrows` (`skip-diag.chiral:117-125`), `: `, its detail, the hits joined by
    `join-semi`. Details: item 1 `extern does not lower: X`; item 2 `erase
    refused: <reason>`; item 3 `no runtime carrier: <the peel's why>`; items 4, 5,
    6 and 8 the lower string; item 7 `closure form declined: <reasons joined by
    ", ">`.
- **Target:** `lib/lowering/upper/closconv.chiral`.
  - `(data CDecl () (cdecl (def-name Str) (why Str) (inside Bool)))`.
  - `CState` (`:581`) gains `(cur Str)`, `(inreg Bool)` and `(dcl (List CDecl))`;
    the nine `cstate` sites in the file and `closconv-driver.chiral:320` follow.
    `collect-defs` sets `cur` to `fname` before each def; `collect` starts at `""`,
    `false`, `nil`. A helper `st-decline st why` conses `(cdecl cur why inreg)`.
  - `reg-lam` (`:701-713`) declines with `literal chain shorter than its arrow`,
    `literal body not first-order`, `literal capture unknown or a function`, and
    reports whether it registered; `cwalk` (`:745-750`) passes that to
    `cwalk-descend`, which sets `inreg` true over a registered literal's body and
    restores the prior value after it.
  - `cwalk-struct`'s `(c-lam n b)` arm (`:764`): `literal with no arrow type at its
    position`.
  - `cwalk-app-head` (`:787-811`): `head variable of unknown type` (`:797`),
    `head variable of non-arrow type` (`:796`), `over-applied head` when the
    argument count exceeds the arrow's length (`:794`) or the global's arity
    (`:808`, the exceeding case only), `partial application with no arrow type`
    (`:805-806`), `head not a name` (`:811`) for a head that is neither a name
    nor a primitive: a `c-prim` head gets its own silent arm ahead of `:811`'s
    `_`, as the census's walk read it (§2).
  - The main pass carries `dcl` and drops it at `closconv-driver.chiral:320`:
    `CCOut`, `FR` and every message stay as they are.
- **Target:** `lib/lowering/compile-all.chiral`, the `(elf-ok b)` arm of
  `ca-round` (`:52`); imports `lowering/root-lowers` and `evidence/blob-owner`.
  - `rl-root-names src`: the text after the last line beginning `(end-module "`,
    the whole `src` when there is none, read with `read-all-str`; the `def` names
    of its forms (`bo-head`, `bo-defined`).
  - Labels: the names of `fns`. Arms: `sk-defunc` owners in `skips`, and `ex`'s
    names.
  - When no root def lacking a label owns a record, `ca-ok b` with no further
    work, so the compiler's own compile pays one tail read. Otherwise the facts
    for each name owning a record: `tylevel` and `projector` from
    `sig-global-ty sig name`; `declined` from `collect-defs (build-sigv sig)` run
    on that one def's first entry with a fresh `CState`, keeping the `cdecl`s
    whose `inside` is false.
  - `rl-refusals` empty: `ca-ok b`. Otherwise `ca-err (rl-message hits)`. A
    program emit refuses never reaches this arm and keeps its message byte for
    byte (R11).
- **Target:** `bin/chirality:161-165` comment and the `check` help text: the
  stub entry stays, and a root def that lowers under no use is refused whether
  or not an entry reaches it. `docs/banks/profile.md:41-43`, `:200` reworded to
  what `check` then does. Neither is in the compiler's closure.
- **Emission:** untouched. The refusal runs after `elf-ok`; `dcl` changes no
  family; nothing feeds back into the image. **Expected first agreement
  `C1 == C2`**; a difference is a defect to report.
- **The closure re-taken.** `compile-all` now imports `lowering/root-lowers` and
  `evidence/blob-owner`, neither in the closure at HEAD, so the candidate's
  closure is 68 files. Each of the two is checked as its own root on the
  candidate, and the self-compile below reads the 68.
- **The census beside it**, on the candidate before promotion, over every root of
  `lib/`, `prog/` and `tools/test/samples/`, each run under `tools/contain/contain.sh
  -m 1024 -t 900`, one at a time: the 23 roots that refuse at emit keep their
  message byte for byte against the post-b base; the 24 of design §2c start
  refusing, the 13 of step a among them now repaired, so 11 refuse (the step e
  set); no other root does. Phases 3, 4, 7, 12, 15, 44, 45, 57, 58, 73 and 74
  green. The compiler's own compile and each module of its closure checked as its
  own root refuse nothing. Peak memory of the self-build recorded against the
  1 GB cap. A count that differs from the design's goes back as a `revisit`, never
  absorbed.
- **Gates:** the full suite on the candidate; promote under the build rule.
- **Size:** `root-lowers.chiral` +150; `closconv.chiral` +55; `closconv-driver.chiral`
  +2; `compile-all.chiral` +40; shell and bank rewording +10. L.

### Step d: the gate, Phase 114

- **Target, new:** `prog/gate-root-lowers.chiral` (the judge, native per
  `records/author-calls.md:546`, every comparator native per `:547`, mutant
  witnesses native and run per `:548`); `tools/test/root-lowers.sh` (front end:
  resolves, builds, hands the judge `cc`, `chirality` and fixture lines, and puts
  the compiler under test in the child's command as `CHIRALITY_COMPILE`, AL11's
  form); fixtures under `tools/test/samples/e315/`; one line in
  `tools/test/run-tests.sh`:
  `run_phase 114 "a root def that lowers under no use is refused (E315)" root-lowers.sh`.
- **Rows** (design §6; the extern rows use fixture-local names no routing table
  can hold, so a routing row landing flips none):

| row | fixture | expected |
|---|---|---|
| R1 | entry-less root, a monomorphic def calling extern `al12-nowhere` | `check` refuses, naming the def and `al12-nowhere` |
| R2 | R1's def beside a real `compile-main` | `check` refuses the same way; `compile` refuses with the same line |
| R3 | entry-less root, every def lowers | `check` OK |
| R4 | a type-level def | `check` OK |
| R5 | imports a module whose own def does not lower | `check` OK |
| R6 | an unused def with a type parameter applying its function parameter, no closure of that arity built | `check` OK |
| R7 | an arm that does not lower and a monomorphic def naming it, neither reached | `check` OK |
| R8 | a projector with no record value built; a monomorphic higher-order def with no closure of its argument type built | `check` OK |
| R9 | a def whose parameter is `Secret`, no `0` or `w` binder | `check` refuses, naming the def and the peel's reason |
| R10 | `dbl` declared, defined with its signature repeated, unreached | `check` OK |
| R11 | an entry reaching a def that does not lower | today's line, byte for byte, pinned from the post-b base |
| R12 | a monomorphic def handing a lambda literal to a type-parametric `id` | `check` refuses, naming the def and `literal with no arrow type at its position` |
| R13 | a monomorphic def whose literal's arm is excluded, unreached | `check` OK |
| R14 | `(0 s Region)` and `w` binders, the body calling a fixture extern | `check` refuses, naming the extern |
| R15 | R8's higher-order def declared and defined with its signature repeated, unreached | `check` OK |
| R16 | a call to the routed `sock-connect`, then to a fixture extern | the refusal names the fixture extern |
| R0 | R1, R2, R9, R12, R14, R16 under M1 | each reads OK: the phase sees the defect it gates |

- **Mutants, run, each red set pinned.** Five are mutant compilers over a scratch
  `lib/` (`tools/test/open-ro.sh:122`'s form), built one at a time under
  `tools/contain/contain.sh`, about 650 MB each:

| mutant | what it breaks | red set |
|---|---|---|
| M1 | the `rl-refusals` call unwired in `ca-round` | R1 R2 R9 R12 R14 R16 |
| M7 | the refusal run ahead of emit's own refusal | R11 |
| M8 | `st-decline` writes nothing | R12 |
| M10 | `peel-globals` as at the pre-b base | R15 |
| M11 | `filter-erasable` and its family as at the pre-b base | R16 |

  M10 and M11 are the base's own file, its blob sha pinned in the commit, so
  neither is a hand edit. Six run over a classifier subject,
  `tools/test/samples/e315/rl-subject.prog`, importing `lowering/root-lowers`
  alone and built over a scratch `lib/` (Phase 71's form, `tools/test/i64-str.sh`),
  holding each row's classifier input as data (root names, labels, arms, records,
  facts) written from the row's fixture:

| mutant | what it breaks | red set |
|---|---|---|
| M2 | ownership widened to every record | R5 |
| M3 | the type-level exemption dropped | R4 |
| M4 | a `0` or `w` binder exempts its def (C2's reading) | R14 |
| M5 | the walk stops at the subject itself (C1) | R7 R8 R13 R15 |
| M6 | records read in place of labels | R10. Its classifier form carries the pre-b base's `sk-peel` record of `dbl`'s shadowed placeholder beside `dbl`'s label, the record M10 restores; the post-b fixture writes none, and without it M6 would read nothing |
| M9 | every closure-pass leaf refused, declines ignored (C3) | R6 R8 R13 R15 |

  M12: a scratch copy of `bin/chirality` with the stub of `:177-178` dropped
  (B1's reading), handed to the judge as its front door. Red set: R0, R1, R3, R4,
  R5, R6, R7, R8, R9, R10, R12, R13, R14, R15, R16, every row run through `check`
  on a fixture with no `compile-main`; R2 and R11 stay green.
- **Closes:** PRB-90, PRB-217, PRB-219 FIXED on Phase 114 green with M1 to M12 at
  their pins, their state lines edited in place in `records/lenses/problems.md`
  (`:1266`, `:2869`, `:2897`), no row inserted; the ledger row of E315 to built.
- **Compiler closure:** untouched; the blob `cmp` above; promotes nothing.
- **Size:** judge +380, front end +140, seventeen fixtures and the subject +170,
  `run-tests.sh` +1. L.

### Step e: the six limit rows

- **Target:** `records/lenses/limits.md`, six rows appended at the end, the next
  free `LIM-` numbers at write time (`LIM-29` is the highest at HEAD); a line
  naming each `LIM-` id appended to each owner's row in its arc, in the form that
  arc already uses; `lib/capability/secret.chiral:47-52` reworded, which says
  `send-revealed` compiles.

| limit | roots and defs | leaf | owner |
|---|---|---|---|
| 1 | `lib/capability/secret.chiral` `send-revealed`; `tools/test/samples/e219/crypto/e219-sec.chiral` `sec-f` | `Secret` has no carrier | `custody-executes/CU2` |
| 2 | `lib/capability/session.chiral` `open-pty-cap`, `pv-push`, `read-once` | `Pty` has no carrier, `con: unknown data` with it | the carrier row `lowering-and-emit/LE48` defers (S3), not yet opened; `owner: none`, `from: LE48 §5 Q4` until the session registers it |
| 3 | `lib/runtime/supervisor.chiral` `supervise-step`, `supervise`, `fire-earliest` | `time-mono`; `notify` | `clock/TI2`; `tool-authority/TA15` |
| 4 | `prog/demo/headless`, `node-render`, `node-sensor`, `tomodachi`, `wl-client` | `env-close`, `poll2`, `sock-send-fd` | `sys-face/SF4`, `SF3`, `native-window/W5` (`E199`) |
| 5 | `prog/demo/passman-min.chiral` `unlock-and-send` | `secret-seal` | `custody-executes/CU5`, `CU6` |
| 6 | `prog/scriba/puffer.chiral` `puffer-close` | `port-close` | `tool-authority/TA15` |

- **Compiler closure:** `secret.chiral` is outside it; the blob `cmp`; promotes
  nothing.
- **Size:** six rows +60, six arc lines, one comment. S.

## 4. Conformance gate

- **Baseline:** Phase 114 does not exist. On the promoted base, `chirality check`
  answers OK over P3's file and over every refusing row of Phase 114 (R0's six,
  by M1's reading). The census at design: 47 of 81 roots carry a refused def under
  C4, 24 of them newly.
- **Expected:** Phase 114 green, R0 to R16, each of M1 to M12 producing exactly its
  pinned red set; every other phase green, with steps a1 to a6 holding their
  phases green at every commit; the census of step c reproducing 23 unchanged, 11
  newly refusing ungated roots each carrying a limit row, none else.
- **Named phase:** Phase 114, `tools/test/root-lowers.sh`.
- **Mutant:** M1 to M12, every one run each time the phase runs. M1 alone turns
  the six refusing rows to OK, which is R0. M12 is R3's witness.
- **Done when:** `tools/test/run-tests.sh` prints Phase 114 green with its twelve
  mutants at their pinned red sets, on a binary promoted at `C1 == C2` from HEAD's
  blob, and `chirality check` refuses P3's file.

## 5. Residue and links

- **Prior art:** no `FD` row pins the fork. The design's query, `grep -n -i 'dead
  code\|unused function' records/findings.md`, matched none on topic. Owed to a
  `research` run: C compilers emitting object code for every function of a
  translation unit; C++ template bodies whose argument-dependent errors surface
  only at instantiation; `cargo check` stopping before code generation.
- **Deliberately unbuilt:**
  - the exit-code class, `baseline-alignment/AL2`;
  - P9's contradicting retype, PRB-218, `checker-core/CK61`;
  - the leaves of a root def that is itself an arm, a named limit of this row;
  - a root resolved as a module ending on its own marker presents no root
    extent, so nothing in it is judged. `bin/chirality` never builds such a
    blob (`bin/chirality-resolve.sh:299-305`); a gate front end that does is
    under-refused, the safe direction;
  - the crossings without routing rows, each lifting its limit row when it lands:
    `sys-face/SF3`, `SF4`, `native-window/W5`, `clock/TI2`, `tool-authority/TA15`,
    `custody-executes/CU2`, `CU5`, `CU6`;
  - the `Pty` carrier row LE48 defers, owed to the session's registration;
  - the bank for "a gate reaches its subject" (Q10), the session's to decide;
  - archiving `census2` and `al12q` under `records/probes` (design §2c), with
    step c's census beside them.
- **Unsettled:** Q12's narrowing and C4 as its reading stay on the author's veto
  (§1). The decline path in §2 is this SPEC's reading of a choice the design
  left to it (design §6, "its path through `CCOut` and the front"); the SPEC
  audit held it D1 and measured the re-run equal to the pass (§2, the `CCOut`
  row).
- **Follow-on:** roster rows `baseline-alignment/AL2`, `AL6`; `checker-core/CK61`.
- **Related:** [[arcs/parts/baseline-alignment-AL12]], [[arcs/baseline-alignment-arc]],
  [[records/lenses/problems]] PRB-90, PRB-217, PRB-218, PRB-219;
  `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:590` (R15);
  E187 (the record channel), E243 (`sk-peel`), E219 (the blob reader), E262 and
  E274 (disjoint, Q14); [[working-discipline]].

⚑ *2026-11-19, from `lowering-and-emit/LE70`'s design: once `LE70` lands, `SkReason`'s arms and sites carry a refusal profile (`tools/test/census/refusal-skip.chiral`); a build here that adds, removes or moves a `SkReason` arm or site moves the profile in its own commit.*

⚑ *2026-11-19, from `lowering-and-emit/LE74`'s design: `LE74` deletes `st-pois-defunc` and `CState`'s `dsk` field, so this SPEC's count of nine `cstate` sites (`:256-257`) changes; whichever of this element and `LE74` lands second re-counts.*
