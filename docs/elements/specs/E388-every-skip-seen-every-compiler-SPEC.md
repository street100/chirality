---
element: E388
slug: every-skip-seen-every-compiler
title: **Every skip is seen and every compiler fault is an error**
design: arcs/parts/lowering-and-emit-LE87.md
status: audited
updated: 2026-11-22
---

# E388 SPEC: **Every skip is seen and every compiler fault is an error**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE87.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

SPEC audit at HEAD `004ec82a`, 2026-11-22: `git log 19d64393..HEAD -- lib prog/compiler.prog
bin/` is empty; its probes (`n2`, `n3`, the design audit's unlogged ones, the census script and
logs) are `records/probes/session-5ac3cc62-e388-audit.tar.xz`, run on the base binary under
`tools/contain/contain.sh -m 1280`, peak 26 MB.

Read at HEAD `19d64393`, 2026-11-22. `git log ba2ebe84..HEAD -- lib prog/compiler.prog bin/`
is empty, so every `file:line` the design and its audit read stands unchanged, and `lib/`,
`prog/compiler.prog` and `bin/` hold no uncommitted edit. No probe was run for this SPEC; the
bundle came from `tools/pack/pack.py E388 --spec --start --no-index`, which left the roster row
alone (owed: `lowering-and-emit/LE87` to `specced`).

## 1. Deliverable

- **After this runs:** every compile prints, to stderr on every run, emitted or refused, one
  line per def, data type or extern the lowering did not lower and one count line; a skip
  reason that can only mean the compiler is wrong fails the compile as `internal error`,
  reached or not; and `tools/skip-ledger/skip-ledger.sh` lists those lines per root as
  `E367`'s ledger 1.
- **Chosen shape:** part 1 V-A, report and continue; part 2 F-C, a closed `LWhy` typed at the
  producer; part 3 R-A, the compiler emits and a thin tool collects
  (`docs/arcs/parts/lowering-and-emit-LE87.md` §5). `LE48`'s Shape B with its extern half is
  folded in (design §5 item 1, decision 7).
- **Prior art:** carried from the design's §Prior art with its pins: GCC's warning report with
  `-Werror` opt-in (`.planning/sources/GCCWARN.txt:6679-6683`, FD-40); GCC's clone and removal
  dump for a named consumer (`.planning/sources/GCCDEVOPTS.txt:520-523`, FD-22 §7); rustc's
  `bug!` at a structural impossibility (`.planning/sources/RUSTTYSTY.txt:662`) and GCC's ICE
  class (`.planning/sources/GCCDEVOPTS.txt:446-447`); rustc tidy's shrink-only list
  (`.planning/sources/RUSTTIDYEC.txt:35`, `:258-262`, FD-28 §6); FD-25 §7 and §9, the producer
  attaches the evidence and the reader only reads. The SPEC-level fork, how a record line is
  marked and separated, rests on the same GCC dump (one line per event, a fixed prefix). Owed
  research, unchanged: ESLint's bulk suppressions, the type checkers' baseline files, rustc's
  ICE exit status (design residue 6). No step rests on them.
- **Non-goals:** nothing here makes a skipped def lower; the ledger file, its populations and
  its new and stale rules are `E367`'s; ledger 2 is `E367`'s after `E210` step 3 and `E361`;
  erase's faults and `filter-erasable`'s silent arm `:193` are `E303`'s; a distinct exit
  status for an internal error is refused (design decision 6).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/upper/lower.chiral:125-131` | seven sums carry `(reason Str)` | `ExprR`, `TailR`, `EA`, `TB`, `TD`, `BO`, `LowE`, each `(<x>-skip (reason Str))` | agrees |
| producers, `lower.chiral:290`-`:473` | twenty-one sites, literal or `str-cat` | twenty-one, as the design lists; `:297`, `:302`, `:331`, `:334` join a name `n`; `:349`, `:381`, `:408` print no name | agrees; the three unknown-data cascades take their next name from the data name the site misses, and their text stays nameless |
| `lower.chiral:183-191`, `case-sty` | answers which `:365`/`:414` code holds | answers a `TalTy` only; the `arms` list it reads is in scope at both producers | constrains: a sibling `case-why` over the same `arms` answers the code (§3 step 2) |
| `lib/lowering/skip-diag.chiral:8`, `:15` | `SkReason` gains a typed record arm carrying `LWhy` | `skip-diag` imports only `prelude/prelude`; `lower.chiral` does not import `skip-diag` (`:17`, `:21`) | constrains: `LWhy` cannot live in `lower.chiral` if `SkReason` carries it, and `LE88` deletes `skip-diag` while `LWhy`'s fault arm outlives it (design §5 Order). `LWhy` gets its own module, `lib/lowering/lwhy.chiral`, imported by both |
| `skip-diag.chiral:25-29`, `blame-chain`, `any-disp-skip`, `skip-nodefunc` | `format-blame` renders every record that exists today to the same bytes | `blame-chain` and the dispatch readers key on `skwhy-tag`'s strings, and `sk-extern` is a leaf | constrains: `sk-lower` answers tag `extern` and detail `lwhy-text`, so every renderer and tag reader sees today's record; the report's kind word comes from a separate `skwhy-kind` |
| `lib/lowering/compile-front.chiral:85-98`, `term->ntalty` | the `t-tcon` arm refuses a dropped name | `kmap-get` answers `nil` for an absent name and `term->ntalty-targs` then answers `(some nil)`, so an absent nullary name passes today | constrains: dropping a name from the kind map refuses nothing. The arm tests membership first (`kmap-has`) and the kind map handed to the peel is the kept one |
| `compile-front.chiral:101`, `term->ntalty`'s `t-pi` arm | item 1's `t-tcon` refusal peels every def whose signature names a dropped type, which closes `:420`'s and `:290`'s route (design §2.3, decision 2) | the `t-pi` arm answers `nt-word` without reading the arrow, so a dropped type under an arrow escapes the `t-tcon` arm twice: in a kept parameter, and in a kept data type's field. The SPEC audit's probes `n2` (`f` takes `(-> I64 DD)`) and `n3` (`f` takes a `KK` whose field is `(-> I64 DD)`), `DD` dropped for a `Cap` field and its first constructor shared with a kept `AA`, both reach `LOWER f \| branch not a ctor` on the base binary, and nothing in item 1 as written peels `f` or drops `KK` (`records/probes/session-5ac3cc62-e388-audit.tar.xz`) | constrains: the `t-pi` arm walks its domains and codomain and answers `none` on a `t-tcon` absent from the kept kind map, `nt-word` otherwise; `field-tys->n` reuses `term->ntalty`, so the walk also drops `KK` in the closure. Without it `wf-branch` fails a program the kernel accepts as an internal error. This keeps the design's call and makes its stated ground hold; it re-decides nothing |
| `compile-front.chiral:286-290`, `why-ty` | answers `<T> is dropped: <why>` | takes the kind map only | constrains: `why-ty` and `peel-why` (`:346`) take the drop list beside `km`, and `why-ty` gains a `t-pi` arm naming the first dropped type the arrow holds, since `_` would answer *"has no runtime carrier"* |
| `compile-front.chiral:391-397`, `:473-476` | `datas->n-k` and `prims->n` answer drops | each returns the kept list and drops by recursion | agrees; each becomes a pair, iterated in `bridge-sig` until no new drop |
| `compile-front.chiral:457`, `:482-491`, `FR` | `bridge-sig` appends drop records to the records it passes on; `fr-err` carries records | `fr-ok`'s last field `dsk` already carries `lapp-skip dsk peel-recs`; `fr-err` is `(fr-err (msg Str))` with readers in ten files (`grep -rln '(fr-err\|fr-ok ' lib prog tools`) | agrees for `fr-ok`, no new field; `fr-err` gains `(recs (List SkRec))` and each reader one pattern |
| `lib/lowering/upper/closconv-driver.chiral:99-108`, `:204-208`, `:316-321` | one `sk-defunc` per poisoned family's site global, at `keep-fams`' call | `keep-fams` filters by `key-in? pois key`; `u-dsk-fam`'s form builds `mk-skrec g (sk-defunc g why)` deduplicated by `find-skip` | agrees |
| `lib/lowering/compile-back.chiral:262-275`, `lower-pool` | answers `br-err` on a fault | returns a `Pair` and is read by `lower-defs` (`:277-281`) and `back-program-x` (`:442`); `E283` checks before `lower-pool` and does not change it (`E283 SPEC:57-58`) | constrains: `lower-pool` answers a new sum `LP` (`lp-ok`, `lp-fault`); its two readers map `lp-fault` to `br-err` |
| `compile-back.chiral:207-215`, `prune-pass` `:214` | the `none` arm becomes a fault | `prune-pass` and `prune-fix` (`:218`) return pairs | constrains: both answer a sum `PX` (`px-ok`, `px-fault`) |
| `compile-back.chiral:391-404`, `probe-arms` | a fault fails through `back-program-x`'s `br-err` | `PrR` is `(prr fails pool live)`, built at `:396`-`:404` and read at `:448` | constrains: `PrR` gains `(flt (Maybe Str))`, set on the first fault; `back-program-x` answers `br-err` when it is `some` |
| `lib/lowering/compile-all.chiral:17`, `:34-64` | `ca-ok` and `ca-err` carry records | `ca-err` is built from `fr-err` (`:37`), `br-err` (`:41`), the settled round (`:63-64`) and `fl-err` (`:68-69`) | agrees; `fl-err` and `br-err` carry `nil` records, `fr-err` its own, the settled round its `skips` |
| `CAllR` readers | five | `prog/compiler.prog:19-20`, `prog/wield.prog:43-44`, `prog/e265-self-heap.prog:21-24`, `lib/evidence/test-floor.chiral:145-146`, `compile-all.chiral` | agrees, one pattern each |
| `le-skip` readers outside `lower.chiral` | four | `compile-back.chiral:273`, `:399` read the payload; `prog/optimizer-census.prog:161` and `prog/e259-region-buffer.prog:127` bind `er` and never read it | agrees: the two `prog/` readers compile unchanged, so `opt-census.sh`'s `skipped=10` (`:58`, `:144`) counts what it counted (design residue 7 needs no line) |
| `bin/chirality:130-136`, `:179-181` | `compile`, `check`, `run` forward stderr on success | `cmd_compile` deletes `$err` on exit 0 (`:136`), `cmd_check` likewise (`:181`); `cmd_run` calls `cmd_compile` (`:154`) | agrees; two edits cover all three |
| `lib/prelude/string.chiral`, `str-shown` | built first by `E295` | `grep -rn '(def str-shown' lib` is empty; `E295` is `design` (`docs/elements/ledger.md:548`) | **blocking condition, not a refusal**: step 0 stops until `E295` is built |

- **Constraints carried into §3:** `LWhy` in its own module; `sk-lower` renders under tag
  `extern`; `kmap-has` before `kmap-get` in `term->ntalty`, and its `t-pi` arm walking for a
  dropped name; `why-ty` takes the drop list and gains a `t-pi` arm; `LP`,
  `PX` and `PrR`'s `flt` as the fault route; `fr-err` gains records; `case-why` beside `case-sty`.
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

Steps 1 to 6 are one source change built once under step 7; they are separate for review, not
for landing. Scratch for every step: the build run names its own subfolder, and every heavy run
goes through `tools/contain/contain.sh -m 1280`.

### Step 0: preconditions and the baseline
- **Target:** none in the tree.
- **Change:** (a) stop unless `E295` is built (`str-shown` defined in
  `lib/prelude/string.chiral`). (b) Read the state of `E398` (`LE89`), `E294`, `E383`
  (`LE80`), `E283`, `E303`, `E384` (`LE79`), `E323`, `E327`, `LE81`, `LE82`: each built one
  moves a code in step 2, as §3 step 2's table says. (c) Re-run the inventory's probe
  (`records/lowering-and-emit.md` LE-33's archive) over population P on the base binary,
  per-root output kept, to name the two cascade records that resolve to no leaf (design
  residue 4). (d) Hash every P root's ELF under the base binary, the U1 baseline, and list the
  roots holding a kept def or kept data type that names, under an arrow or not, a type step 3
  drops. (e) Save the suite baseline the way `gate-check` does. (f) List every gate that reads
  the compiler's whole stderr by equality or emptiness, since step 6 adds record lines to it.
  Read at `004ec82a`: `tools/test/face.sh:652` asserts the stderr of a successful compile of
  `protocol/render` is empty, and step 9 re-pins it; `tools/test/diag.sh:128-131`, `:192-193`,
  `tools/test/arity.sh:320-321` and `tools/test/doc.sh:353-354` compare refusal text whole, and
  each stays only if its source refuses at load, before any record exists (confirm it on the
  base binary). Every other reader found (`build_err`, `refuse_msg`, `blame_of`, `refusal_of`,
  the `$(... compile ... 2>&1)` captures in `extern-honesty.sh`, `linear-mint.sh`,
  `membrane.sh`, `syscall-manifest.sh`, `row.sh:346`) matches a substring or a first marker,
  and the message still prints first. Logs and sources only go to
  `records/probes/session-<id>-e388-build.tar.xz`.
- **Size:** S (no source).

### Step 1: `LWhy` and the record arms
- **Target:** new `lib/lowering/lwhy.chiral`; `lib/lowering/skip-diag.chiral` at `SkReason`
  (`:15`), `skwhy-name`, `skwhy-tag`, `skwhy-detail` (`:25-41`).
- **Change:** `lwhy.chiral` imports `prelude/prelude` and declares
  `(data LDebt () (wd-prim) (wd-lam) (wd-partial) (wd-over) (wd-hoapp) (wd-chain) (wd-case-nodata))`,
  `(data LCasc () (wc-ref) (wc-call) (wc-extern) (wc-con-data) (wc-outline-data) (wc-case-data) (wc-case-ctor))`,
  `(data LFault () (wf-unbound) (wf-lit) (wf-multi) (wf-ctor) (wf-branch))`,
  `(data LWhy () (lw-debt (c LDebt)) (lw-casc (c LCasc) (next Str)) (lw-fault (c LFault)))`,
  and `lwhy-text`, which cases on every constructor with no `_` and answers today's text byte
  for byte (`wc-ref` gives `reference stays upper: <next>`, `wc-extern` `extern does not lower:
  <next>`, `wc-call` `call target not lowered: <next>`, `wd-case-nodata` and `wc-case-ctor`
  both `case on non-data`, `wf-multi` `call returns several words: no one-word lowering`). The
  prefixes `wd-`, `wc-`, `wf-`, `lw-` are unused in `lib/`. `wd-case-nodata` exists only if
  `E398` is unbuilt (step 2). `skip-diag` imports `lowering/lwhy` and `prelude/string`;
  `SkReason` gains `(sk-ddrop (name Str) (why Str))`, `(sk-pdrop (name Str) (why Str))`,
  `(sk-lower (why LWhy))`. `skwhy-tag` answers `extern` for `sk-lower` and `peel` for the two
  drops, so `blame-chain`, `format-causes`, `any-disp-skip` and `skip-nodefunc` read today's
  shapes; `skwhy-detail` answers `lwhy-text` and the drop's `why`. New `skwhy-kind` answers the
  report's kind word: `peel`, `defunc`, `callee`, `erase` (`sk-extern`), `data`, `extern`,
  `debt`, `cascade`. New `skrec-line` renders one record:
  `skip<TAB><def><TAB><kind><TAB><detail>`, and for a cascade `<TAB><next>` after it, every
  name and detail through `str-shown` once. TAB (0x09) is a byte `str-shown` escapes, so no
  field holds one, and a source name holds no whitespace, so no refusal message begins with
  `skip<TAB>`. `skip-count<TAB><n>` is the count line.
- **Size:** M (`lwhy.chiral` about 30 lines, `skip-diag` about 25).

### Step 2: the producers
- **Target:** `lib/lowering/upper/lower.chiral`, the seven sums (`:125-131`), the twenty-one
  producers, `case-sty` (`:183-191`).
- **Change:** import `lowering/lwhy`; each sum's payload becomes `(reason LWhy)`; the eighteen
  relays stay as they are. Producers, at a base where no handing row is built:

  | site | constructor |
  |---|---|
  | `:290` | `lw-fault wf-unbound` |
  | `:293` | `lw-fault wf-lit` |
  | `:299`, `:339` | `lw-fault wf-multi` |
  | `:351` | `lw-fault wf-ctor` |
  | `:420` | `lw-fault wf-branch` |
  | `:297`, `:302` | `lw-casc wc-ref n` |
  | `:331` | `lw-casc wc-extern n` |
  | `:334` | `lw-casc wc-call n` |
  | `:349`, `:381`, `:408` | `lw-casc wc-con-data`, `wc-outline-data`, `wc-case-data`, the data name the lookup misses |
  | `:365`, `:414` | `case-why arms`: `lw-debt wd-case-nodata` on no arm, `lw-casc wc-case-ctor <first arm's cn>` on an arm |
  | `:303`, `:304` | `lw-debt wd-prim`, `wd-lam` |
  | `:319`, `:321` | `lw-debt wd-partial`, `wd-over` |
  | `:336` | `lw-debt wd-hoapp` |
  | `:473` | `lw-debt wd-chain` |

  A built handing row moves its site to a fault code in this step (design §5 item 3, census at
  zero): `E398` built deletes `wd-case-nodata` and `case-why`'s nil arm becomes unreachable
  data, so `:365`/`:414` answer `wc-case-ctor` only; `LE81` built moves `:473`, `:319`,
  `:321`; `LE79`, `LE83` and `E327` all built move `:336`; `LE82`, `E327` and `E323` all built
  move `:304`; `LE80` and `LE85` built move the cascade codes. Each moved code is a new
  `LFault` constructor and its text unchanged. **If `E398` is unbuilt,** this build adds
  `wd-case-nodata` and R8 pins it, and `E398`'s commit carries the deletion: it removes the
  constructor and its `lwhy-text` arm, flips R8 to "lowers to its default", and retires mutant
  MD. `:303`'s debt code covers both `seal`'s case (`LE86`) and any primitive used as a value
  (`LE90`), per the design's 2026-11-22 flag; the owner map is `E367`'s, not the code's.
- **Size:** M (about 45 lines).

### Step 3: the drop records, closed under reference
- **Target:** `lib/lowering/compile-front.chiral`: `term->ntalty` (`:90-98`), `why-ty`
  (`:286-290`), `peel-why` (`:346`), `peel-globals` (`:362`), `ctors->n` (`:383`),
  `datas->n-k` (`:391-397`), `prim->n` (`:465`), `prims->n` (`:473-476`), `FR` (`:457`),
  `bridge-sig` (`:482-491`).
- **Change:** `datas->n-k` answers `(Pair (List NData) (List SkRec))`, each drop
  `sk-ddrop dn "constructor <cn> field <fn>: <why-ty>"` for the first refusing field (`LE48`
  question 5); `prims->n` answers the same pair, `sk-pdrop nm <why-ty of the first refusing
  domain or result>`. `bridge-sig` iterates both from the full kind map: each round removes
  the dropped names from the kind map handed to the next, until a round adds no drop; a field
  or domain naming a dropped type then refuses, and `why-ty`'s new arm answers
  `<T> is dropped: <why>`. `term->ntalty`'s `t-tcon` arm tests a new `kmap-has km dn` (beside
  `kmap-get`, `:85`; no `kmap-has` exists in `lib/`) first and answers `none` when absent. Its
  `t-pi` arm (`:101`) walks the arrow's domains and codomain, type arguments included, and
  answers `none` when a `t-tcon` it holds is absent from the kind map, `nt-word` otherwise
  (§2, probes `n2`, `n3`); `why-ty`'s matching `t-pi` arm names that type as
  `<T> is dropped: <why>`. Because `field-tys->n` and `prim->n` call `term->ntalty`, the walk
  drops a data type or extern whose arrow-typed field or domain names a dropped type in the
  same iteration. `peel-globals` runs on the final kind map with the drop list, so
  a def whose kept signature names a dropped type, under an arrow or not, files `sk-peel` with
  that text. `fr-ok`'s
  `dsk` becomes `(lapp-skip dsk (lapp-skip drop-recs peel-recs))`; `fr-err` at `:489` becomes
  `(fr-err <msg> (lapp-skip dsk (lapp-skip drop-recs peel-recs)))`, its text unchanged, and
  `:486`'s `no such def` carries `nil`. If `E294` is built first, its `datas-drops` is deleted
  here and its reader takes this walk's list (`LE48` question 2); if `E383` is built first, the
  walk takes the `Sig` its `datas->n` takes and the rebase is the second build's. Every
  `fr-err` reader in the ten files takes one pattern.
- **Size:** M (about 65 lines, ten one-line readers).

### Step 4: the poison records
- **Target:** `lib/lowering/upper/closconv-driver.chiral`, `closconv-sig-x` (`:316-321`).
- **Change:** beside `keep-fams fams pois`, a walk over the families whose key is in `pois`
  files one `mk-skrec g (sk-defunc g "family poisoned")` per site global, deduplicated by
  `find-skip` as `u-dsk-fam` does, appended to the driver's `dsk`. A driver record; it
  survives `E375`.
- **Size:** S (about 12 lines).

### Step 5: the faults in the back half
- **Target:** `lib/lowering/compile-back.chiral`: `prune-pass` (`:207-215`), `prune-fix`
  (`:218`), `lower-pool` (`:262-275`), `lower-defs` (`:276-281`), `PrR` and `probe-arms`
  (`:391-404`), `back-program-x` (`:433-450`).
- **Change:** `lower-pool` answers `LP`: on `le-skip` with `lw-fault`, `lp-fault
  "internal error: lowering: <def>: <lwhy-text>"` with the def through `str-shown`, before any
  prune; on any other `le-skip`, the record `mk-skrec name (sk-lower er)` in place of
  `(sk-extern er)`. `prune-pass` and `prune-fix` answer `PX`; `:214`'s arm answers
  `px-fault "internal error: lowering: <def>: a callee is missing and none is named"`.
  `probe-arms` on a fault sets `flt` once; on a debt or cascade keeps `its arm does not lower:
  <lwhy-text>`. `lower-defs` and `back-program-x` map `lp-fault`, `px-fault` and a `some` `flt`
  to `br-err`; `back-program-x` reads `prune-fix` twice (`:443`, and `:449` over the probe
  pool), and both map `px-fault`. `compile-fn` stops at the first skip in traversal order, so a
  fault behind an earlier debt or cascade in one def is filed as that debt until its row is
  paid; `probe-arms` is the one place a dispatcher's later arm is compiled alone, which is why
  R9 builds that masking case. If `E303` is built first, these reuse its route and its message form; if after,
  `E303` reuses these.
- **Size:** M (about 35 lines).

### Step 6: the report
- **Target:** `lib/lowering/compile-all.chiral` (`:17`, `:34-69`); `prog/compiler.prog:19-20`;
  `prog/wield.prog:43-44`; `prog/e265-self-heap.prog:21-24`;
  `lib/evidence/test-floor.chiral:145-146`; `bin/chirality` (`:130-136`, `:175-181`).
- **Change:** `CAllR` becomes `(ca-ok (elf Bytes) (recs (List SkRec)))` and
  `(ca-err (msg Str) (recs (List SkRec)))`; `ca-round`'s `elf-ok` arm answers `ca-ok b skips`,
  the settled `elf-err` arm `ca-err <today's text> skips`, `fr-err m rs` `ca-err m rs`,
  `br-err` and `fl-err` `ca-err m nil`. `compile-main` prints, after the ELF on `ca-ok` and
  after `(trace m)` on `ca-err`, one `trace` per `skrec-line` in list order, then
  `skip-count<TAB><n>`; nothing when the list is empty. The three other readers bind `recs`
  and ignore it. `bin/chirality`: `cmd_compile` copies `$err` to stderr before deleting it on
  exit 0, keeping the 600-byte head on failure; `cmd_check` the same on its OK arm.
- **Size:** M (about 30 lines).

### Step 7: build and promote
- **Target:** `bin/chirality-bin`.
- **Change:** the build rule in [[working-discipline]] (`docs/definitions/working-discipline.md`):
  `build-new`, test, promote, generations from one blob until two consecutive agree, a
  non-empty check before every `cmp`, a stop at `C4`. Expected first agreement `C1 == C2`:
  no step touches emission. If the compiler has a kept def naming a type step 3 now drops, its
  ELF moves and the first agreement is `C2 == C3`; the build reports which and U1's step-0
  list says why. One lib-touching build in flight at a time; a build on an older base is
  re-run on `HEAD` before landing.
- **Size:** L (time, not lines).

### Step 8: the reader
- **Target:** new `tools/skip-ledger/skip-ledger.sh` (`MAP.md:131`, one folder per tool).
- **Change:** reads root paths one per line on stdin; per root, resolves it as `bin/chirality`
  does, appends `bin/chirality check`'s trivial entry to an entry-less module (`:177-178`),
  runs `${CHIRALITY_COMPILE:-bin/chirality-bin}` alone and waits for its exit, and prints
  `<root><TAB><line>` for every line that opens `skip<TAB>` or `skip-count<TAB>`. A root that
  fails to resolve prints `<root><TAB>unresolved`; a compile that dies by a signal, or ends
  with neither an ELF nor a refusal message, prints `<root><TAB>no-verdict <status>`; never an
  empty record set. Output sorted by `LC_ALL=C sort`, so the root order and the record order
  within a root are both fixed.
- **Size:** S (about 45 lines).

### Step 9: Phase 184 and its fixtures
- **Target:** new `tools/test/skip-report.sh`, `prog/gate-skip-report.chiral`,
  `tools/test/samples/e388/`; `tools/test/run-tests.sh` one `run_phase 184` line and its
  header block.
- **Change:** the rows and mutants of §4. Phase 184 is free: `git show
  HEAD:tools/test/run-tests.sh`, every SPEC committed or not, and `git log --since=2026-11-19`
  claim to 182 (`E390`), and `E387`'s uncommitted SPEC claims 183
  (`docs/elements/specs/E387-every-lambda-literal-lifted-global-SPEC.md:142`). Re-check at
  build and take the next free number if 184 has gone. Re-pin, if built second, `E283`'s R3 and
  R5 (`E283 SPEC:379-380`) from `skip unbound var` to the internal error. Re-pin every gate step
  0 (f) lists whose read takes in record lines: `face.sh:652`'s G8 control asserts emptiness
  over the compiler's stderr with `skip<TAB>` and `skip-count<TAB>` lines removed, and a
  whole-text golden whose source refuses after the peel compares the stderr's first line. Each
  re-pin is one line in its own script, landed in this commit, so U3 holds at it.
- **Size:** L (about 170 lines).

### Step 10: landing records
- **Target:** what the build rule and [[working-discipline]] require at landing: the ledger row
  to `built` with the commit and Phase 184, `LE87`'s roster row, and the stale texts in §5.
- **Change:** written by the build run's landing, not by this SPEC.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no phase prints a record; Phase 184 does not exist; the compiler's own compile
  prints 0 bytes over 11 records (design §2.6); step 0's ELF hashes and suite baseline.
- **Expected:** Phase 184 green, each mutant red on its rows:
  - **R1** `prog/compiler.prog`'s compile through `bin/chirality compile`, with
    `CHIRALITY_COMPILE` naming the binary under test, exits 0 and prints its records and a
    count to stderr, the two `PtyReadR`/`PtyAcqR` data drops and three extern drops among them
    while `LE80` is unbuilt. It runs through the front end because MW mutates the front end.
  - **R2** `prog/scriba/samples/t7_pty_cap.prog` prints `PtyReadR`'s drop with its reason, and
    `sk-peel` lines naming it on `one-vec`, `acquire-then-read` and `open-pty-cap`.
  - **R3** a fixture extern whose signature names a dropped type prints `extern` with
    `<T> is dropped: <why>`, and a data type whose field names it drops in turn.
  - **R4** `prog/e196-encoding-sweep.prog` prints `foldl`'s and `list-sort`'s cascade lines with
    the next name as the fifth field, while `LE79` is unbuilt.
  - **R5** the judge over hand `LCore`, one def per `LFault` code, each failing the compile with
    `internal error: lowering: <def>`, unreached beside a clean entry.
  - **R6** a def name holding byte 27 prints `\x1b` once in its line.
  - **R7** `skip-ledger.sh` over three roots, byte-identical across two runs.
  - **R8** the audit's `b5`, a default-only case over a word scrutinee, prints a `debt` line and
    never an internal error (while `E398` is unbuilt; flipped by `E398`, step 2).
  - **R9** in process, over a hand pool: a `disp?`-named def whose first arm carries a debt and
    whose second carries a fault code, so `lower-pool` files the debt and `probe-arms` alone
    compiles the faulting arm; the compile fails with `internal error: lowering:` through
    `probe-arms`' `flt`. No source reaches a fault, so no source fixture can.
  - **R10** an entry the front refuses prints its peel records as lines after the message.
  - **R11** the audit's `n2` and `n3` with an entry that does not call `f`: `f` prints a `peel`
    line naming `DD`'s drop, `n3`'s `KK` prints a `data` line, the compile emits, and no
    internal error is printed.
  - **U1** every P root's ELF byte-identical to step 0's hash, except the roots step 0 (d)
    lists as holding a kept def or data type that names a type step 3 drops, under an arrow or
    not.
  - **U2** every refusal text a gate pins unchanged, the message first on a refused compile
    (the nine files of design §2.6 among them).
  - **U3** every phase's verdict unchanged against step 0's saved baseline.
- **Named phase:** Phase 184, `tools/test/skip-report.sh`, judged by
  `prog/gate-skip-report.chiral`.
- **Mutants, each built and run:** MS a drop with no record (R1, R2 red); MF a fault filed as a
  debt (R5, R9 red); MD `case on non-data` typed a fault (R8 red); MP `ca-ok`'s records dropped
  (R1, R4 red); MC no closure under reference (R3 red); ME no `str-shown` (R6 red); MW
  `bin/chirality` deleting stderr on success (R1 red), run as a scratch copy of
  `bin/chirality` in place of the tree's, since `tools/test/mutant.sh` mutates `lib/` only; MR
  `probe-arms` filing a fault as `its arm does not lower` (R9 red; MF reddens R9 through the
  same arm, MR proves the route is `probe-arms`' own); MA the `t-pi` arm answering `nt-word`
  without its walk (R11 red: the base binary already reaches `branch not a ctor` on `n2` and
  `n3`, and under E388 that is `internal error`).
- **Done when:** Phase 184 is green on the promoted binary with every mutant red on its rows,
  U1 to U3 hold, and the build rule agreed at `C1 == C2` or, as step 7 states, `C2 == C3`.

## 5. Residue and links

- **Deliberately unbuilt:** `filter-erasable`'s silent arm `:193` and erase's faults, `E303`;
  the ledger file, populations P and M, the new and stale rules, `E367` via `LE70`'s re-run
  design; ledger 2's baseline of the two drop arms (owned by `LE80` and `LE85`) and the
  `sk-lower` arm (owned by each code's row), `E367` after `E210` step 3 and `E361`; deleting
  the record channel, the printer and `tools/skip-ledger/`, `LE88`; a default-only case over a
  word scrutinee lowering, `E398`; `LE48`'s S2 and S5 drops lowering, a row owed in this arc
  (design residue 9); S3, `E383`.
- **Limit, named:** a fault behind an earlier debt or cascade in the same def is filed as that
  debt (step 5), and surfaces as an internal error when the debt's row is paid.
- **For the orchestrating session:** the design's §2.3 says item 1's `t-tcon` refusal closes
  `:420`'s route; the SPEC audit's probes `n2` and `n3` show it does not without the `t-pi`
  walk this SPEC adds (§2). The design text is the session's to amend.
- **Stale on build** (the landing names them): `docs/banks/erasure.md:92-94` *"dropped
  silently"*; `LE48`'s and `E303`'s *"discarded on success"*; `E367` SPEC §6's in-process
  reader left open (`E367-lowerings-refusal-profile-SPEC.md:474-475`); `E184`'s
  `compile-all.chiral:34-38` clause.
- **Follow-on:** `E367`, `E398`, `E294`, `E383`, `E283`, `E303`, `E384`, `E323`, `E327`,
  `E375`, `E295`; roster rows `lowering-and-emit/LE70`, `LE81`, `LE82`, `LE83`, `LE85`,
  `LE86`, `LE88`, `LE90`.
- **Related:** [[arcs/parts/lowering-and-emit-LE87]], [[arcs/parts/lowering-and-emit-LE48]],
  [[arcs/parts/lowering-and-emit-LE70]], [[arcs/parts/lowering-and-emit-LE43]],
  [[banks/erasure]], [[banks/verification]], [[banks/attack-position]].
