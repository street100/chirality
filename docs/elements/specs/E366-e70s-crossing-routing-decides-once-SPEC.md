---
element: E366
slug: e70s-crossing-routing-decides-once
title: "**E70's crossing routing decides once: one router answers a two-step route, and the erased call carries it to emit**"
design: arcs/parts/lowering-and-emit-LE69.md
status: audited
updated: 2026-11-19
---

# E366 SPEC: **E70's crossing routing decides once: one router answers a two-step route, and the erased call carries it to emit**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE69.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Every `lib/` line below is read at HEAD `d80fc812`, which carries `E310`'s
promotion (`5dce260a`, binary `5e834762`, 2,179,455 B). `E310` changed
`crossing-wraps.chiral` (the entry label is `lbl-entry c`, `#(entry:<c>)`, and
the import line is `(import "prelude/prelude") (import "lowering/label")`) and
comments only in `compile-emit.chiral`, no line moved there. `erase.chiral`,
`reify.chiral`, `erased-nf.chiral`, `sys-linkage.chiral` and `loader.chiral`
are as the design read them at `e94aa8ac`. `crossing-wraps.chiral` and
`sys-linkage.chiral` are cited by symbol, since other lanes edit them often.

## 1. Deliverable

- **After this runs:** one router, `crossing-route` of type
  `(-> Str (Maybe (Route Str)))` in `lib/lowering/tal/crossing-wraps.chiral`,
  answers `(some (route-of (cw-entry c) (cons w nil)))` for a crossing `c` whose
  row names wrapper `w`, else `none`; `seam-lowered?`, erase's crossing arm and
  `load-extern-honest` ask it; erase takes the entry by `route-next` and writes
  `n-cross dst crossing entry onward args`, a new `NInstr` arm that reify
  rebuilds as today's `ti-call dst entry args`; `cross-entries` and H8 read the
  `NFn`s and the route each `n-cross` carries, so emit asks the table nothing
  per call; `cw-lookup` and `cw-entry-of` are gone. Every emitted program keeps
  its bytes, except one whose import closure holds a changed module, and of
  those only `prose-lint`'s Phase 58 row pins a hash.
- **Chosen shape:** Shape A with H8 as A1 (design §5 "Chosen", rows 1 to 13).
  The route rides on the call, H8 judges the carried entry and names the
  carried crossing, a plain call to a wrapper or to a built entry under a
  profile is refused as around.
- **Non-goals:**
  - the two whole-table reads, `cw-wrappers` (`compile-emit.chiral:235-237`)
    and `sys-bindings` (`sys-linkage.chiral`, `cw->binds`), stay on the table
    (design §5 row 8);
  - `cw-entry` stays, with two callers: the router and the allow keys through
    `h8-key` (design §5 row 11);
  - no check that a hand-built `n-cross`'s `onward` names its own crossing's
    wrapper (design §5 row 13, a named limit);
  - no length in `Route`'s type; a route longer than two steps is an emit
    refusal (design §5 row 5);
  - no change to the table's rows, the wrappers, `link-lib` or the kernel side
    (design §5a);
  - the loader lookup moves onto `E262`'s leaf under `E274`, not here (design §5
    row 10).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `crossing-wraps.chiral`, the import line (symbol: the line after the header) | the leaf imports `prelude/route` beside `prelude/prelude` (design §5 row 9) | since `E310` the line is `(import "prelude/prelude") (import "lowering/label")`; `E310` joined its import onto the existing line so no line moved (E310 SPEC `:160-163`). `lowering/label` and `prelude/route` share no name (git grep `-w` of `Route`, `RouteNext`, `route-of`, `route-next`, `rn-last`, `rn-step` over `lib/` finds only `route.chiral`) | constrains: `(import "prelude/route")` joins the same line |
| `crossing-wraps.chiral`, `cw-lookup`, `cw-entry`, `cw-entry-of` | the router is 5 to 7 lines, `cw-lookup` and `cw-entry-of` deleted (design §3) | the router needs a scan of its own once `cw-lookup` goes. The file defines in order with `declare` for recursion, and `cw-entry` stands after `cw-lookup`. `cw-route-go` is free in `lib/`, `prog/`, `tools/` and every SPEC (grep) | constrains: `cw-entry` first, then `cw-route-go` (declared, recursive) and `crossing-route`; the comment above `cw-entry` restated for the label alone |
| `typing/erased-nf.chiral:25`, `:28-42` | `erased-nf` imports `prelude/route` and gains `n-cross` (design §4 A) | `:25` is the prelude import, `:41` closes `NInstr` with `n-sput`, `:42` is blank, `:43-44` the `NCode` comment. 56 citations in `docs/` and `records/` point into the file, `:53` and `:26` the most cited, eight each | constrains: the import joins `:25`; `n-cross` takes `:42`, `:41` gives up one closing paren, so no line moves |
| `typing/erased-nf.chiral:21-24`, the 1:1 claim | amended with a named exception and the named limit (design §5 rows 12, 13) | four comment lines | constrains: restated within `:21-24`; the limit sentence rides on the `n-cross` line's trailing comment |
| `tal/reify.chiral:24-38`, `reify-instr` | one line (design §6) | the one exhaustive match over `NInstr` in `lib/`; `:38` closes it | constrains: the `n-cross` arm joins `:38` before its closing parens, so `reify-code` (`:40`) keeps its line |
| `tal/erase.chiral:236-239`, `seam-lowered?` | `crossing-route` some/none | the `none` arm is one line; Phase 90's MQ needles that exact text (`tools/test/transparent.sh:105`) | constrains: the line becomes `(none (case (crossing-route op) ((some r) true) (none false))))))`, and MQ re-aims to it |
| `tal/erase.chiral:337-361`, `erase-instr-onto`'s `i-prim` arm (`:343-348`) | `crossing-route`, `route-next`, `rn-last` an erase refusal (design §5 rows 3, 4) | `erase-instr-onto` answers `XC`, so a refusal is `xc-err`. Phase 5's M7 needles `(let (tgt (cw-entry op))` (`syscall-manifest.sh:296`). Phase 90's needles in this file (`transparent.sh:97-106`) and Phase 65's MN9 (`n-ary-return.sh:130`) sit in other functions | constrains: the arm grows by about three lines; a `let` binds the call so M7 re-aims to one needle (§3 step 1) |
| `module/loader.chiral:466-474`, `load-extern-honest` | `crossing-route` some/none | Phase 37's M1 needles `((some w) (ld-err (r-judged (subj-extern name) (jg-extern-pure-crossing))))` (`extern-honesty.sh:215-216`) | constrains: only `(cw-lookup crossing-wraps name)` changes, to `(crossing-route name)`; both arms keep their text, the binder `w` included |
| `compile-emit.chiral:241-272`, `xe-*` and `cross-entries` | re-walked over `NCode`, an error channel, keyed on the carried entry, `cw-entry-fn` from `onward` (design §4 A) | `NCode` has the four arms `TCode` has (`erased-nf.chiral:45-51`), and `reify` maps them one to one in order (`reify.chiral:40-45`), so the walk order holds. `XeR`, `xe-ok`, `xe-err` are free (grep) | constrains: `(data XeR () (xe-ok (fns (List TIFn))) (xe-err (msg Str)))` and the walk threads it; see the first-seen row below |
| the first-seen test and the route read | `route-next` on each first-seen entry's `onward` (design §4 A) | a run mutant for "deduplicating on the onward route" (design §6 ledger row) needs the wrapper in scope at the first-seen test | constrains: `route-next` runs on every `n-cross` before the first-seen test, so a later `n-cross` whose `onward` has two steps is refused, not skipped. No compile-path program reaches the difference: erase builds every `n-cross` from `crossing-route` |
| `compile-emit.chiral:276-335`, H8 | H8 walks the `NFn`s; A1; the around set is wrappers plus the entries built (design §5 rows 6, 7) | `xw-instr` reads `ti-callee` (`:299`), the exhaustive callee reader of `tal/ir.chiral:57-69`, whose header says the next call form is read there before a walk that judges calls. Over `NInstr` no such reader exists. `h8-msg`'s around text says "wrapper", and an entry is no wrapper. `h8-entry` and `xw-plain` are free (grep) | constrains: `xw-instr` matches every `NInstr` arm with no `_`; a new `H8Off` arm `h8-entry` carries row 7's refusal with its own text (§3 decisions) |
| `compile-emit.chiral:450-493`, `emit-elf-m` | `cross-entries` and `manifest-offender` take the `NFn`s (design §4 A) | `image` is built at `:453` before any check, so `cross-entries`' error must be cased before `image`. Four needles sit in this function: Phase 37's M2 `(pure-lib-offender (app-tfn native-lib buf-lib) prim2lib-table)` (`extern-honesty.sh:225`), Phase 70's M2 `(first-dup-go image nil)` (`duplicate-label.sh:103`), Phase 66's MH `(case (self-call-offender am x64-self-calls)` (`tail-stack.sh:135`) and, in `with-buf-lib` above it, Phase 61's MB12 (`region-buffer.sh:143`). `plib-names` (`:378`) answers a `TIFn` list's names | constrains: the route refusal comes first, before E204; the four needle texts stay verbatim; the entries' names come from `plib-names` |
| `compile-emit.chiral:276`, `h8-key` | the allow keys are `cw-entry` over the ports (design §4 A) | Phase 5's M6 needles the whole line `(def h8-key (-> Str Str) (lam (c) (cw-entry c)))` (`syscall-manifest.sh:285`) | agrees: the line stays verbatim; M6's replacement re-aims |
| `sys-linkage.chiral`, `cw-entry-fn` | keeps its type, its first argument becomes the entry label (design §4 A) | the body calls `(cw-entry c)` once; `E176` (queued, SPEC step 1) edits `link-lib` and adds routines in the same file | agrees: cited by symbol; the body's `(cw-entry c)` becomes the parameter |
| callers outside `lib/` | two `prog/` callers of `cross-entries`, M6, M7, MQ (design §2) | as the design lists. One more: Phase 65's MN5, `ti-callee` answering `none` for `ti-calln` (`n-ary-return.sh:126`), pins the red set `W1 W2 W3` (`prog/gate-n-ary-return.chiral:300`). W1 is H8's around rule on a hand-built `n-calln "wrap-put"`, which H8 read through `ti-callee`. Over `NInstr` H8 reads no `ti-callee`, so MN5 no longer reaches W1 | constrains: MN5's pinned set re-pins to `W2 W3`, justified in place; Phase 166's MK8 takes over the `n-calln` arm (§4) |
| `prog/e266-tail-stack.prog:213-216`, `prog/tail-area-census.prog:56-59` | change with `cross-entries`' type (design §4 A) | each is a pure `->` helper answering `(List TIFn)` | constrains: each cases `cross-entries nfns`; on `xe-err` it answers `nil`, the empty image, which G6 reads as `err no g1-go label` and the census as `fns 0`. Neither input holds a hand-built `n-cross`, so the arm is unreached |
| Phase 58's corpus | only `prose-lint` re-pins (design §3) | an import walk of every root in `tools/test/samples/e39/corpus.tsv` over `lib/` finds two reaching the seven files or `tal/ir.chiral` (step 1's comment edit): `prose-lint` (all eight, through `lowering/compile-all`) and `holds` (`module/loader` and `crossing-wraps`, through `surface/parse`). `holds`' row carries `-` in both hash cells and pins its stdout, which no change here reaches | agrees: `prose-lint`'s two cells re-pin, as `E310` re-recorded them at `5dce260a` |
| the build lock | serialised with every lib build | `E310` released at `5dce260a`; `E339`, `E176` steps 1-2, `E362` and `E364` are queued ahead of this build by the orchestrating session | constrains: E366 builds on the HEAD that carries every lib build landed before it, one at a time |

**Refusals:** none. The code admits Shape A and A1 as the design states them.
One narrowing is reported here and not hidden: the design reads `route-next`
on the first-seen entry's `onward` alone (design §4 A); this SPEC reads it on
every `n-cross` before the first-seen test (the first-seen row above, decision
5). The two agree on every compile-path program, and the narrowing only
refuses more.

**Prior art.** WebAssembly resolves each import by its two-level name once, at
instantiation, and matches its type there (FD-154 point 6,
`records/findings.md:5156`: WASMSYNMOD:321, WASMSYNMOD:328, WASMEXECMOD:172);
the call then names the import by index. That is the fork taken: decide by name
once and carry the result. The design's other two precedents, the ELF PLT stub
(an entry that tail-jumps to a shared target) and LLVM's `call` holding the
resolved callee as its operand, have no `FD` row. Their sources are pinned:
`LLVMLANGREF` states `call`'s callee operand, `<fnptrval>` (LLVMLANGREF:13718,
LLVMLANGREF:13867), and `PSABILEVELS` names the PLT entry through its
relocations and code models (PSABILEVELS:1509, PSABILEVELS:2048) without the
stub's tail jump. A query of `records/findings.md` on 2026-11-19 for
`procedure linkage table` (no hit), `psABI` (FD-153's return registers, FD-189's
clobber set and others, none on the PLT) and `LangRef` (LLVM's, cited for
`tailcc` and `sret`, and Zig's; none on `call`'s callee) finds no row for
either. An `FD` row quoting the two pins stays owed research (design §7 residue
2); no step relies on it, since the call rests on the design's measurement of
the tree.

## 3. Change plan (ordered, commit-sized)

### Step 0: base, re-measure, and the gate's red reading

- **Target:** none written in `lib/`. A worktree of the HEAD that carries every
  lib-touching build landed before this one; another lane's uncommitted hunks
  never enter the blob.
- **Change:** confirm §2 by symbol at the base, then apply the sibling orderings
  below to what has landed. Re-grep `cw-lookup`, `cw-entry-of`,
  `cross-entries`, `manifest-offender` and exhaustive `NInstr` and `NCode`
  matches over `lib/`, `prog/` and `tools/`: every caller found re-points in
  step 1. Write Phase 166's files (§4) and run them over the base `lib/`: the
  generator does not resolve, since `n-cross` and `crossing-route` do not exist,
  and every K row reads red. Record that reading beside step 1's.
- **Size:** S.

### Step 1: the router, the carrier, the readers, with Phase 166

- **Target and change**, file by file:
  - `lib/lowering/tal/crossing-wraps.chiral`: `(import "prelude/route")` joins the
    import line. `cw-lookup` and `cw-entry-of` and their declares go. `cw-entry`
    stays, its comment restated for the label alone (E310's spelling, no
    inverse). After it: `(declare cw-route-go (-> (List (Pair Str Str)) Str (Maybe (Route Str))))`,
    `cw-route-go` scanning the rows and answering
    `(true (some (route-of (cw-entry c) (cons w nil))))` on the key, on one line
    of its own (MK5's needle), and
    `(def crossing-route (-> Str (Maybe (Route Str))) (lam (c) (cw-route-go crossing-wraps c)))`.
    The header's `E261` paragraph says erase asks `crossing-route` and the call
    carries the route. About +8, -27.
  - `lib/typing/erased-nf.chiral`: `:25` becomes
    `(import "prelude/prelude") (import "prelude/route")`; `:41` loses one
    closing paren; `:42` becomes
    `(n-cross (dst I64) (crossing Str) (entry Str) (onward (Route Str)) (args (List I64))))`
    with a trailing comment: reifies to `ti-call dst entry args`; erase alone
    writes it, from `crossing-route`; a hand-built one whose `onward` names
    another crossing's wrapper links its entry to that wrapper (design §5 row
    13). `:21-24` restated in place: reify is a 1:1 rebuild except `n-cross`,
    which drops its crossing and onward route (row 12). Net 0 lines.
  - `lib/lowering/tal/reify.chiral:38`: `((n-cross dst c e o args) (ti-call dst e args))`
    joins the line before the closing parens. Net 0 lines.
  - `lib/lowering/tal/erase.chiral`: `seam-lowered?`'s `none` arm as §2. The
    `i-prim` arm of `erase-instr-onto`:
    `(case (crossing-route op)`, `((some r) (case (route-next Str r)`, then
    `((rn-last s) (xc-err (str-cat "crossing " (str-cat op ": its route has no entry step (E366)"))))`
    and `((rn-step entry onward) (let (nc (n-cross dst op entry onward srcs)) (case (is-unit-ty ty)`,
    the Unit arm `(xc-ok (n-seq nc (n-seq (n-con dst 0) tail)))` and the value
    arm `(xc-ok (n-seq nc tail))`, each on its own line as today; the `none` arm
    unchanged. The comment above (`:340-342`) says the route is decided here once
    and rides to emit. About 12 lines changed, +3; lines below `:348` move by 3.
  - `lib/module/loader.chiral:472`: `(cw-lookup crossing-wraps name)` becomes
    `(crossing-route name)`. The `:15` import and its comment stay (the leaf is
    still read here). 1 line.
  - `lib/lowering/tal/sys-linkage.chiral`, `cw-entry-fn`: the parameters
    `(e w k)`, the label `e`; the comment says the label is the carried entry
    and the wrapper the carried onward step. 2 lines and the comment.
  - `lib/lowering/compile-emit.chiral`:
    - `XeR` before `xe-has`. `xe-instr (-> NInstr (List TIFn) XeR)`: on
      `(n-cross d c e o args)`, `(case (route-next Str o)`; `rn-step` answers
      `(xe-err (str-cat "crossing " (str-cat c "'s onward route holds more than one step, and its entry tail-jumps to one wrapper")))`;
      `rn-last w` answers `(case (xe-has acc e) (true (xe-ok acc)) (false (xe-ok (cons (cw-entry-fn e w (length I64 args)) acc))))`,
      the first-seen test on its own line (MK4's needle); any other arm
      `(xe-ok acc)`. `xe-code`, `xe-branches`, `xe-fns` thread `XeR` over
      `NCode` and `NFn` (`n-seq`, `n-ret`, `n-retn`, `n-case`; branches, then
      the default, as today). `cross-entries (-> (List NFn) XeR)` reverses the
      `xe-ok` list.
    - `h8-key` verbatim. `ports->keys` drops the lookup: each port gives
      `(h8-key p)`. Its comment (`:277-279`) says a port with no row gives a key
      no entry carries, so it permits nothing.
    - `H8Off` gains `(h8-entry (entry Str) (fn Str))`; `h8-msg` prints
      `E76 profile REFUSED emit: entry <e> (in <fn>) is called as a plain function, around its crossing`.
      The two existing texts stay byte for byte.
    - `xw-plain (-> (List Str) (List Str) Str Str (Maybe H8Off))`: a name in the
      wrappers answers `h8-around`, else a name in the entries answers
      `h8-entry`, else `none`. `xw-instr (-> (List Str) (List Str) (List Str) Str NInstr (Maybe H8Off))`,
      wrappers, entries, allow, fn, instruction, matches all fourteen arms with
      no `_`: `((n-cross d c e o args) (case (names-mem allow e) (true (none)) (false (some (h8-outside c fn)))))`
      on one line, `((n-call d f args) (xw-plain wr en fn f))` and
      `((n-calln ds f args) (xw-plain wr en fn f))` each on its own line, every
      other arm `(none)`. `xw-code`, `xw-branches`, `xw-fns` walk `NCode` and
      `NFn` and take the entries. `manifest-offender (-> (Maybe (List Str)) (List NFn) (List Str) (Maybe H8Off))`
      passes `(cw-wrappers crossing-wraps)`, the entries, `(ports->keys ps)`.
    - `emit-elf-m`: `obj` as today; then `(case (cross-entries nfns)`, whose
      `xe-err m` answers `(elf-err (str-cat "E366 crossing route REFUSED emit: " m))`
      and whose `xe-ok xents` binds `image` with `xents` where
      `(cross-entries obj)` stood; the H8 call becomes
      `(manifest-offender ports nfns (plib-names xents))` on one line (MK2's
      needle). The binder is `xents`, free in `lib/`, because `E297` binds
      `ents` in this function for its data entries (its SPEC `:147-149`). The
      four needle texts of §2 stay verbatim.
    - The comments at `:220-234` and `:239-240` say the entry rides in
      `n-cross`, emit reads the carried route, and the around set is the
      wrappers plus the entries built.
    - About 70 lines changed, +15; lines below `xe-has` move.
  - `prog/e266-tail-stack.prog`, `ts-image`, and `prog/tail-area-census.prog`,
    `tc-image`: §2's form, 3 lines each.
  - `tools/test/syscall-manifest.sh`, M6 (`:284-288`): the needle stays; the
    sed carries two substitutions, `h8-key` mapping a port to its wrapper
    through `crossing-route` and the second step, and the `n-cross` arm judging
    the onward route's last step in place of `e`. The red set stays the three
    alias rows (`:286-288`): keyed on the wrapper again, the aliases pass.
  - `tools/test/syscall-manifest.sh`, M7 (`:295-305`): the needle becomes
    `(let (nc (n-cross dst op entry onward srcs))`, the replacement
    `(let (nc (n-call dst (case (route-next Str onward) ((rn-last w) w) ((rn-step w o2) w)) srcs))`:
    erase calls the wrapper. The red set stays the nine rows pinned there.
  - `tools/test/transparent.sh:105`, MQ: the needle becomes
    `(none (case (crossing-route op) ((some r) true) (none false)))`, the
    replacement `(none false)` as today; `prog/gate-transparent.chiral:368`'s
    label text names `crossing-route` in place of `cw-lookup`. The pinned set
    stays `S6` (`:354`).
  - `prog/gate-n-ary-return.chiral:300`, MN5's pinned set `"W2 W3 "` (the
    trailing space kept, as every pin there carries one), with a dated note
    beside it: H8 reads `NInstr` since E366, so `ti-callee` no longer feeds W1,
    and Phase 166's MK8 holds the `n-calln` arm. The header's mutant table
    (`:57`) reads `W2 W3` for MN5 in the same edit.
  - `lib/lowering/tal/ir.chiral:57-59`, a comment: `ti-callee`'s header lists
    "H8's manifest" among the walks that read a call through it; after this
    step H8 reads `NInstr`, so the list names E204's pure library and E259's
    buf-lib link alone, re-wrapped within the three lines. No needle sits on
    them (grep of `tools/` and `prog/`), and MN5's needle (`:68`) is untouched.
  - `tools/test/samples/e39/corpus.tsv:37`, `prose-lint`'s two hash cells (§4 B3a).
  - Phase 166's files (§4) and one
    `run_phase 166 "the crossing route decided once, carried from erase to emit (E366)" cross-route.sh`
    line in `tools/test/run-tests.sh`.
- **Build rule:** lib source, so [[working-discipline]]'s recipe
  (`docs/definitions/working-discipline.md:19-47`): build-new from the edited
  blob, `C1` then `C2`, a non-empty check before each `cmp`, stop at `C4`.
  Emission is untouched, so the first agreement is `C1 == C2`. Every run
  through `tools/contain/contain.sh -m 3072` with `ulimit -s unlimited`, one
  heavy job at a time; the generator is a new program, so its first run is
  slice-measured on the candidate before the mutant loop.
- **Size:** about +90 and -80 in `lib/` over seven files, and a comment in
  `tal/ir.chiral`; about 300 lines of
  generator, judge and front end; about 15 lines in the four existing gate
  files and two probes.

### Step 2: the record

- **Target:** `docs/elements/ledger.md` (E366's row, rung `built`),
  `docs/elements/catalog.md` (E366's row), `docs/arcs/lowering-and-emit-arc.md`
  (the `LE69` roster row), `records/` (step 1's B rows and the Phase 166
  reading).
- **Change:** the rung and the readings. The doc citations into
  `erase.chiral` and `compile-emit.chiral` that step 1 moved are ledger-lint
  check R's worklist (`tools/ledger-lint/ledger-lint.py`, `check_r`), run once
  by the orchestrating session.
- **Size:** S, docs only.

### Ordering with siblings

Each is written both ways. "Lands first" means its build reaches HEAD before
this one's step 1.

- **`E310`** (built, `5dce260a`): landed first. `crossing-route` spells the
  entry through `cw-entry`, `lbl-entry c`; this step deletes `cw-entry-of` as
  `E310` re-spelled it, and joins its import onto `E310`'s joined line. Had it
  not landed, `E310`'s `cw-entry-of` edits (its SPEC `:176`) would have dropped.
- **`E339`, `E176`, `E362`, `E364`** (queued ahead): `E339` adds a
  `crossing-wraps` row, which `crossing-route` reads like any other; `E176`
  edits `link-lib` and the E204 block, and keeps the `pure-lib-offender` call's
  text (its SPEC step 1); `E362` and `E364` touch none of the seven files. All
  four re-record `prose-lint`'s cells; this step re-records from its own
  candidate.
- **`E262`** (audited SPEC, `design`): lands first, the table literal is
  `(kx-cross-pairs known-externs)` and `cw-lookup` is still there (its SPEC
  `:163-165`); this step deletes `cw-lookup` and `cw-route-go` scans the
  projection. This lands first: `E262`'s `:165` ("`cw-lookup` stays") reads
  `crossing-route` stays, by a revisit; its fold edits only the literal.
- **`E274`** (audited SPEC): lands first, `load-extern-honest` already asks
  `E262`'s leaf and the loader no longer imports `crossing-wraps` (its SPEC
  `:68-69`); this step's loader edit drops. This lands first: `E274`'s `:68`
  re-aims from `crossing-route name` to its leaf query; the import swap at
  `:15` holds, since the loader reads the leaf at that one site.
- **`E297`** (audited SPEC): lands first, `NInstr` holds `n-kref` and reify,
  erase and emit take its table and `KX` arguments (its SPEC `:139-147`);
  `xw-instr` gives `n-kref` `(none)`, `reify-instr`'s `n-cross` arm ignores the
  table, and `kc-table`'s walk, where exhaustive, gives `n-cross` no cell. This
  lands first: `E297` adds the `n-kref` arm to `xw-instr` and gives `n-cross` an
  arm in `kc-table`'s walk. Either way, Phase 166's K6 calls `erase-fn` with
  `E297`'s `KX` switched off once `erase-fn` takes it (its SPEC `:141`), and
  `E297`'s `ents` stays clear of this step's `xents`.
- **`E319`** (audited SPEC): lands first, `NCode` and `TCode` carry `n-cont` and
  `n-jump` and `xe-code` and `xw-code` carry `E319`'s `TCode` arms (its SPEC
  `:70`, `:173`); this step moves them to `NCode` with the matching `NCode` arms,
  each descending into a continuation body as `E319`'s did, so its W6 (`:336-337`)
  holds. This lands first: `E319`'s census line `:70` names `xe-code` and
  `xw-code` as `NCode` walkers, and its step adds their arms over `NCode`.
- **`E334`** (audited SPEC): lands first, `emit-elf-m` builds its convention
  table from an image holding `(cross-entries obj)` (its SPEC `:57`); this step
  hands that table `xents` from the `xe-ok` arm. This lands first: `E334`'s `:57`
  re-reads the entries as `xents`.
- **`E340`** (audited SPEC): lands first, it adopts no map for `crossing-wraps`
  (its SPEC `:534`), so nothing changes here. This lands first: its candidate
  list (`:117`, `:133`, `:480`) names `cw-route-go`'s scan where it named
  `cw-lookup`.
- **`E343`, `E352`** (audited SPECs): each lands first with a
  `(cw-lookup crossing-wraps op)` some/none site (E343 SPEC `:175`, E352 SPEC
  `:217`); step 0's grep finds it and step 1 re-points it to
  `(crossing-route op)`. This lands first: each spells `crossing-route op`.
- **`E300`** (audited SPEC): lands first, its resolver runs before H8 in
  `emit-elf-m` and its `xw-code` row (its SPEC `:53`) reads `TCode`; this step
  keeps the resolver's place and walks `NCode`. This lands first: its `:53`
  re-reads `xw-*` over `NCode`.
- **`E360`** (audited SPEC): lands first, `emit-elf-m` is the face of
  `emit-elf-p`, and under a sealed meet H8's wrapper test (`h8-around`) runs
  whether or not a profile names ports (its SPEC `:313-322`); this step's route
  refusal and `xents` go where `emit-elf-p` builds the image, and the sealed
  around test is `xw-plain`'s, over the `NFn`s with the wrappers and the
  entries built, so an entry called plainly is refused there too. This lands
  first: `E360`'s around test calls the `NFn` walk with `xents`' names, by a
  revisit; its `ti-callee` walk over the image and `h8-key` (its SPEC `:112`)
  are unchanged here.
- **Siblings that add an `NInstr` arm or an `NFn` field** (audited SPECs):
  `E83`, `E250` and `E252` add `NInstr` arms, `E346` adds a field to eight
  forms, and `E301`, `E334` and `E336` append an `NFn` field. Lands first: step
  0's grep finds each, `xw-instr` gives a new arm `(none)` unless it calls, and
  `xe-fns` and `xw-fns` match `n-fn` at its new arity; a sibling that took
  `erased-nf.chiral:42` leaves `n-cross` the next free line, and the
  no-line-moves count is re-measured. This lands first: each adds its arm to
  `xw-instr`, whose exhaustive match refuses the build otherwise, and counts
  `xe-fns` and `xw-fns` among `n-fn`'s matches.
- **`E295`** (audited SPEC): its R5 takes the crossing's name from H8's text
  (its SPEC `:98`, which still cites `cw-extern-of`, retired by `E261`). The
  `h8-outside` text is unchanged here, so either order holds R5.

### Decisions

| # | question | disposition |
|---|---|---|
| 1 | the phase number | RESOLVED: Phase 166. `run_phase` lines reach 147 at HEAD; SPECs and the queue claim up to 165 (`E362` 163, `E363` 164, `E364` 165); `Phase 166`, `phase 166` and `run_phase 166` occur nowhere under `docs/`, `records/`, `.planning/`, `prog/` or `tools/` (grep, 2026-11-19) |
| 2 | the emit refusal's place and text | RESOLVED: first in `emit-elf-m`, before E204, prefixed `E366 crossing route REFUSED emit: `, naming the crossing and no label, so no pin carries `E310`'s spelling. `image` cannot be built before the entries are known (§2) |
| 3 | how row 7's refusal reads | RESOLVED: a third `H8Off` arm, `h8-entry`. The around text says "wrapper", which an entry label is not; the two pinned texts stay byte for byte |
| 4 | which walk is exhaustive | RESOLVED: `xw-instr` matches every `NInstr` arm, after `ti-callee`'s rule (`tal/ir.chiral:57-59`): H8 judges calls, so a new call form stops the build until classed. `xe-instr` keeps a `_` arm: only `n-cross` builds an entry |
| 5 | the route read on every `n-cross` | RESOLVED: §2's first-seen row. Stricter than the design's form, same on every compile-path program, and it puts the wrapper in scope for MK4 |
| 6 | the `prog/` callers' error arm | RESOLVED: `nil`, which each caller's own output shows (§2) |
| 7 | MN5's pinned set | RESOLVED: re-pinned to `W2 W3` with its reason (§2), the class held by MK8 |
| 8 | line layout | RESOLVED: `erased-nf.chiral` and `reify.chiral` keep every line; `crossing-wraps.chiral` and `sys-linkage.chiral` are cited by symbol; lines below the edits in `erase.chiral`, `compile-emit.chiral` and `crossing-wraps.chiral` move, and check R lists the stale cites |

No NEEDS-AUTHOR.

## 4. Conformance gate

**Phase 166**, `tools/test/cross-route.sh`, the native-gate pattern of
`tools/test/n-ary-return.sh` (Phase 65): a generator that asserts nothing,
resolved through `tools/test/judge.sh`'s `judge_blob` over `lib/` and over a
scratch `lib/` per mutant; `edit` (`n-ary-return.sh:49-58`) refuses a needle
matching other than once or an edit that changes nothing, extended to take
several needle and replacement pairs in order, as `syscall-manifest.sh`'s
`blob_cc` takes several seds (`:113-121`); a refused mutant hands in the base
source, which the judge reads red. One judge, `prog/gate-cross-route.chiral`,
entry `gate-cross-route-main`, holds every verdict.

- `prog/e366-cross-route.prog` imports `prelude/prelude`, `prelude/list`,
  `prelude/string`, `ports/stdio`, `lowering/tal/ssa`, `lowering/tal/erase` and
  `lowering/compile-emit`, as `prog/e263-n-ary-return.prog:22-31` does, and
  prints one line per row. Its first line is `spell put <(cw-entry "put")>`; the
  judge builds every expected text holding an entry label from it, so no row
  pins the spelling `E310` owns.

| row | what it reads | correct | the mutant that reds it |
|---|---|---|---|
| K1 | `emit-elf-m` on `k1-main`: `n-cross 1 "put" (cw-entry "put") (route-of "wrap-put" nil) (0)`, then `n-ret 1`, under `(some ("print"))` | `err E76 profile REFUSED emit: crossing put (in k1-main) is outside the declared profile port set` | MK7: `xw-instr`'s `n-cross` arm answers `(none)`; K1 and K2 read `ok` |
| K2 | the same with the crossing field `"print"` and the entry `(cw-entry "put")`, under `(some ("print"))` | `err ... crossing print (in k2-main) is outside the declared profile port set`: the entry is judged, the carried crossing named (A1) | MK1: `(names-mem allow e)` to `(names-mem allow (h8-key c))`; the row reads `ok`. MK7 |
| K3 | `k3-main`: K1's `n-cross` on `"put"`, then `n-calln (2 3) (cw-entry "put") (0)`, under `(some ("put"))` | `err E76 profile REFUSED emit: entry <spell> (in k3-main) is called as a plain function, around its crossing` | MK2: `(manifest-offender ports nfns (plib-names ents))` to `(manifest-offender ports nfns nil)`; MK8: `((n-calln ds f args) (xw-plain wr en fn f))` to `((n-calln ds f args) (none))`. Each passes H8 and reads `err E263 result arity REFUSED emit: ...`, a ti-calln of two words into an entry that returns one (`ret-arity.chiral` rule 4) |
| K4 | `n-cross 1 "put" (cw-entry "put") (route-of "wrap-put" (cons "wrap-put" nil)) (0)`, no profile | `err E366 crossing route REFUSED emit: crossing put's onward route holds more than one step, and its entry tail-jumps to one wrapper` | MK6: the `rn-step` arm answers as `rn-last` does with its step; the row reads `ok` |
| K5 | `cross-entries` on `k5-main` calling `fd-close`, `close`, `put`, `fd-close` by `n-cross`, each `onward` its row's wrapper; the generator prints each entry's label and the callee of its one `ti-call` | three entries, in that order: `fd-close`'s and `close`'s to `nb-sys-close`, `put`'s to `wrap-put` | MK4: the first-seen test keyed on the wrapper (a one-line helper answering whether a built entry's `ti-call` names `w`, added before `xe-instr`'s declare); `close` gets no entry |
| K6 | `erase-fn nil` on a hand-built `TFn` whose block is `i-prim 1 "put" (0) (tt-data "Unit" nil)`, `i-prim 2 "heap-allocated" nil (tt-i64)`, `t-ret 2`; the generator prints each instruction | `n-cross 1 put <spell> last wrap-put`, `n-con 1 0`, `n-cross 2 heap-allocated <its label> last nb-heap-allocated`, no second `n-con` | MK5: `cw-route-go`'s hit answers `(some (route-of w nil))`; erase refuses with `crossing put: its route has no entry step (E366)` |
| K7 | `cross-entries` on `n-cross 1 "put" (cw-entry "put") (route-of "wrap-print" nil) (0)` | one entry, `<spell>` to `wrap-print`: the entry is built from the carried route (design §5 row 13 names this as the limit) | MK3: in `xe-instr`'s `rn-last w` arm, the wrapper handed to `cw-entry-fn` read from `crossing-route c`'s second step in place of `w` (`cw-entry-fn` holds no crossing once it takes the label); the entry jumps to `wrap-put` |
| K8 | the front end's census over the `lib/` under test: occurrences of `cw-lookup` and `cw-entry-of` in `lib/`; files defining `crossing-route`; whether `erase-instr-onto`'s crossing arm holds `route-next` | 0, 0, `lib/lowering/tal/crossing-wraps.chiral` alone, yes | MK9: the scratch `lib/` with `cw-lookup`'s old def appended to `crossing-wraps.chiral` |

**Re-aimed and re-pinned rows in other phases**, each run by its own phase
every time the suite runs:

- Phase 5 (`syscall-manifest.sh`): every row green at its text; M6 and M7
  re-aimed (§3 step 1), each reddening exactly its pinned set.
- Phase 90 (`transparent.sh`): MQ re-aimed, `S6` red.
- Phase 65 (`n-ary-return.sh`): W1 green at its text
  (`prog/gate-n-ary-return.chiral:212-213`); MN5 red on `W2 W3`.
- Phase 37 (`extern-honesty.sh`): M1 and M2 at their pinned sets, needles
  unchanged.
- Phase 66 (`tail-stack.sh`): green with `ts-image` on the new `cross-entries`;
  MH's needle unchanged.
- Phases 4, 61, 70, 112, 132, 135: green, their needles in the seven files
  unchanged.
- `prog/tail-area-census.prog` resolves and compiles (run by hand,
  `tools/test/census/gate-reach.chiral:36`).

**The build-rule equality rows**, read by the implementation run and
recorded, not by Phase 166:

- **B1:** `C1`, built by the promoted binary from the edited blob, compiles
  the pre-change source's blob to bytes `cmp`-equal to the pre-change
  `bin/chirality-bin`.
- **B2:** `C1 == C2`, non-empty checked.
- **B3a, re-pinned.** `prose-lint`'s `blob-sha256` and `elf-sha256` cells
  (`tools/test/samples/e39/corpus.tsv:37`), through
  `tools/test/effect-row.sh --record` in the commit that lands step 1 ("the
  commit that moves a row re-records it", `effect-row.sh:22-25`), as `E362`'s
  B3a states the form (E362 SPEC `:255`) and `E310` did at `5dce260a`. The
  re-pin stands on two readings recorded beside it: B1 and B2 hold, and the
  promoted binary compiles the pre-change `prose-lint` blob, resolved over the
  base `lib/`, to an ELF whose sha256 is the cell being replaced. Then
  `git diff` of `corpus.tsv` is line `:37`, columns 4 and 5 alone. A wider
  diff, or the old blob's ELF off its cell, is a red saying the step moved
  bytes, and the step stops.
- **B3b, unmoved.** Every other Phase 58 row (§2: `holds` reaches two of the
  files and pins no hash). Phase 25's R6 fixture imports `prelude/prelude`
  alone (`tools/test/samples/e185_apply_word.prog:19`). Phase 61's Q reads
  `q_no_buffer`'s ELF, whose bytes are its own code plus the runtime, link-lib
  and entries, none of which moves. A re-pin of any of them is a red.

- **Baseline:** Phase 166 does not exist; on the base `lib/` its generator does
  not resolve and every K row reads red (step 0).
- **Expected:** after step 1, K1 to K8 green and MK1 to MK9 each red on the row
  named; Phases 5, 37, 65, 66 and 90 as listed; the suite otherwise at its
  saved baseline.
- **Mutants:** MK1 to MK9, nine runs, each an edit to one `lib/` file (MK4 two
  edits in one file), run by the front end every time the phase runs.
- **Done when:** the promotion reads B1, B2, B3a and B3b, Phase 166 reads K1 to
  K8 green with its nine mutants each red on its row, and Phases 5, 65 and 90
  read their re-aimed mutants on their pinned sets.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the check that an `n-cross`'s `onward` names its crossing's own wrapper:
    a named limit in `erased-nf`'s header, no row (design §5 row 13; K7 shows
    the behaviour);
  - a plain call to an entry label no `n-cross` built links nothing and the
    assembler halts on it (`lib/lowering/mach/asm-reloc.chiral:88`): a named
    limit, fail-closed (design §5 row 7);
  - a route's length in its type: rejected by SN42 (decision 10,
    `docs/arcs/parts/shrednet-SN42.md:293`), held by the emit refusal;
  - pinning the ELF PLT stub and LLVM's `call` operand: owed `research` run
    (design §7 residue 2);
  - `docs/banks/wire.md:96` lists `route` as absent: owed `doc-audit`, homed
    by SN42 residue 2 (`docs/arcs/parts/shrednet-SN42.md:383-385`);
  - `tools/bounds-census/census.tsv:43`, `cw-entry-of`'s `str-sub` row, drops
    when the census is next generated against a `lib/` tree (`:1`);
  - SPECs citing what this deletes or moves take a `revisit` when they build
    after it: `E262` (`:165`), `E274` (`:68`), `E297`, `E300` (`:53`), `E319`
    (`:70`), `E334` (`:57`), `E340` (`:117`), `E343` (`:175`), `E352` (`:217`),
    `E360` (`:313-322`), and the `NInstr` and `NFn` siblings, per §3's
    orderings.
- **Follow-on:** `E274` moves the loader site onto `E262`'s leaf; no new row is
  owed.
- **Related:** [[arcs/parts/lowering-and-emit-LE69]],
  [[arcs/lowering-and-emit-arc]], [[arcs/parts/shrednet-SN42]],
  [[banks/port]], [[banks/attack-position]], [[working-discipline]], `E350`,
  `E261`, `E70`, `E310`, `E262`, `E274`, `E297`, `E319`, `E334`, `E295`, `E300`,
  `E176`, `E339`, `E362`.
