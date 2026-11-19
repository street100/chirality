---
element: E211
slug: mutant-derive
title: **The mutant derivation**
design: arcs/parts/enforcement-N49.md
status: audited
updated: 2026-11-19
---

# E211 SPEC: **The mutant derivation**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N49.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Measured 2026-11-19 at `f7685a3d`, in this run's scratchpad, every build and
run through `tools/contain/contain.sh` with `ulimit -s unlimited`, load
average 1.1 to 1.9 on 12 cores. `bin/chirality-bin` carries an uncommitted
edit from another lane (`git status`), so the figures below come from that
binary and step 0 re-takes them on the promoted one. Nothing under `lib/`,
`prog/` or `bin/` was written.

## 1. Deliverable

- **After this runs:** suite Phase 162 derives, from the source on every
  run, the kernel refusal profile's change-tier mutants (every mutant of each
  profile `def` whose text moved since the last full run, plus the stored
  required set), builds each by a byte splice into the observer probe's
  blob, observes every fixture of `E210`'s kernel index in the mutant probe,
  writes the kill matrix to `$T/derived/kernel.trace` in `E213`'s grammar,
  and blocks on a live mutant that is unlisted, a stale or unowned entry, a
  stillborn rule-disable, a failed identity control, an observer that
  disagrees with `$CC`, and a splice that did not apply. The promotion
  route, `tools/test/mutant-derive.sh --full`, runs the whole of M1 (1,177
  candidates at HEAD by the design's count), recomputes M2 to M5, cross-checks
  the required set through full compilers (route B), stores the required set
  and the `def` fingerprints in the tree, and prints
  `score <k> / (<g> - <e>) = <s>%   beside required <r>` under the design's
  first-run block (`enforcement-N49.md:309-323`).
- **Chosen shape:** Shape C with route B over the required set at promotion
  as its cross-check (`enforcement-N49.md:215-222`), as amended by §7: the
  observer is a probe built by `$CC` entering at `compile-front` (item 2), the
  matrix is `E213`'s derived trace (item 6), the mutation set is four modules
  (item 4), the residue is a `.chiral` module of `GjEntry`s (item 7), and the
  file kinds are item 8's.
- **What lands, by file:**
  - `lib/evidence/mutant-derive.chiral` (new, prefix `md-`): the profile
    reader, the `def` extent, the re-printer, the generator, the key and its
    escape, the plan, the observation reader, M2 to M5, the required set, the
    fingerprints and the change selection, and `md-name-def`. Pure.
  - `prog/gate-mutant-derive.chiral` (new, prefix `mdj-`, entry
    `gate-mutant-derive-main`): the judge, raw `.chiral` on `E208`'s floor
    (`records/author-calls.md:698`), modes `plan`, `observe`, `judge`.
  - `prog/e211-mutant-probe.prog` (new): the observer, built by `$CC`.
  - `tools/test/mutant-derive.sh` (new): the front end, Phase 162; `--full`
    is the promotion route, `--store` writes the stored set, `--record`
    writes the reading.
  - `tools/test/census/mutant-kernel.chiral` (new): the kernel mutation
    profile, its accept templates, its `def`-to-row map and its residue.
  - `tools/test/census/mutant-kernel-stored.chiral` (new, written whole by
    `--store` alone): the required set and the `def` fingerprints of the last
    full run.
  - `tools/test/census/mutant-e211fx.chiral` (new) and
    `tools/test/samples/e211/` (new): the fixture profile the judge's own
    falsifiers run over.
  - `records/census-readings.md`: `CR-mutant-<n>`.
  - `tools/test/judge.sh`: `census_fx_lines`, the fixture-blob resolver
    moved out of `refusal-census.sh` so both front ends share one copy.
  - `tools/test/run-tests.sh`: one dispatch line.
  - `docs/definitions/status-ledger.md`: `E211`'s row, keyed for `E209`'s L4.
- **Non-goals:**
  - Where each tier is triggered: `enforcement/N44` (Q4).
  - An `equivalent` entry that counts: the key `records/author-calls.md:625`
    rules, `enforcement/N51`. Until it lands every `proposed-equivalent`
    entry accounts its mutant for the census and leaves it live in the score.
  - Writing any owed fixture. Each live mutant lands declared, and its fixture
    is its owner's work.
  - Moving `mutant_build` to the splice, and Phases 3, 4 and 6 with it:
    `enforcement/N44` (`enforcement-N49.md:410`).
  - A profile for a pass with no refusal sum, `compile-front`'s 59 lowering
    `def`s among them (`enforcement-N49.md:409`, §7 item 4).
  - `E213`'s derived half (W8 to W10), `E209`'s step 6 and `E210`'s
    attribution read: each is its element's revisit once this one builds.
  - Constructor replacement over `qtt.chiral`'s tables (Q7): it joins when a
    profile's module set reaches the helpers.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the blob (`bin/chirality-resolve.sh:246-258`) | the blob carries each module verbatim, so a mutant is a splice at a byte offset (probe 2) | each module's bytes are emitted unchanged, then `\n(end-module "<key>")\n`, the key the root-relative path without extension. `prog/e270-entry-probe.prog` resolves to 630,116 B with 44 markers, among them `typing/kernel`, `module/loader`, `typing/port-gate` and `lowering/compile-front` | **constrains**: a module's segment is the bytes between the previous marker line and its own. The judge checks each profile module's file text equals its segment byte for byte and blocks otherwise (a stale blob); a `def`'s blob offset is the segment start plus its offset in the module |
| `lib/surface/sexp.chiral:35-36`, `:89`, `:254`, `:276-287` | M1 replaces one whole `def` at its `FormPos` offset (§5) | `read-all-forms` records `fp pos f` with `pos` taken **before** `skip-trivia` (`:282-285`), and no end offset | **constrains**: a `def`'s extent is `[p, q)`, `p = skip-trivia b pos`, `q` the cursor `read-form b p` returns. The splice replaces exactly those bytes, so the comment above a `def` stays |
| the re-printer and the identity control (§5, §7 item 8) | `sexp.chiral` has no printer; a re-printer that moves compiled bytes would blind M2 | `Sexp` is four arms (`:12-16`); strings unescape `\n`, `\t`, `\"`, `\\` and keep any other `\X` as `X` (`:180-186`). A measurement re-printer (single spaces, comments dropped, those four escapes written back) re-printed all 225 `def`s of `kernel.chiral`, all 92 of `loader.chiral` and `compile-front`'s four: each probe compiled to 803,199 B, byte-identical to the base (`cmp`), with every line after the first re-printed `def` moved | **agrees**, and it fixes the identity control's cost: one build of the blob with every profile `def` re-printed. On a difference the run blocks and rebuilds module by module to name the module |
| the accept templates (§5, §7 item 4) | `(tc-ok stuck nil)`, `(esc-ok stuck)` and the rest, declared per sum | `stuck` is no name at HEAD: the RD mutant at `infer-pi`'s `jg-pi-dom` site (`kernel.chiral:1160`) with `(tc-ok stuck nil)` is refused by `$CC` with `load: unknown name stuck` and builds nothing. With `(tc-ok (v-type 0) nil)` it builds (hash `21051221`, base `39cb5fd2`) and the mutant probe prints `front ok` where the base prints `front refused: load: pi domain is not a type`. `TcR`, `CkR`, `FtR`, `UR`, `CaseR`, `EscR` sit at `kernel.chiral:436-444`, `LoadR` at `loader.chiral:64`, `PortR` at `port-gate.chiral:32`, `FL` at `compile-front.chiral:518` | **constrains**: the profile declares a template per sum against the live constructors, `(tc-ok (v-type 0) nil)` and `(esc-ok (v-type 0))` among them. A template may hold the hole `@Sig`, filled with the enclosing `def`'s `lam` parameter whose declared type is `Sig`; none blocks. **A stillborn RD mutant blocks** (row S1): RD is the premise negated, the mutant `:549`'s reading of *enforced* stands on, and a template that does not type would drop it silently. A stillborn operator mutant is counted by operator and leaves the denominator (§5) |
| RD at a maker (§5; `E210` SPEC §2, the maker row) | one RD mutant per site | `entry-refused` (`compile-front.chiral:544-545`) has no `case` and no `Sig` in scope; `seat-refusal` returns `Judg` (`kernel.chiral:633`), so arm select inside it swaps one refusal for another. `E210` keys a maker site's obligations `<key>.c<k>`, one per call | **constrains**: a site in a maker gives one RD mutant per call of the maker, named `<site key>.c<k>`, which replaces, with that sum's template, the call itself where the maker's codomain is a declared sum (`entry-refused` returns `FL`, so `(fl-ok sig)` at `entry-gate`'s calls, `:555`, `:556`), and otherwise the nearest enclosing expression headed by a declared error constructor (`seat-refusal`'s one call, `(tc-err (r-judged (subj-none) (seat-refusal amb)))` at `kernel.chiral:1248`). A call that is neither blocks. ⚑ *Audit 2026-11-19: read only the enclosing-constructor rule, under which `entry-gate`'s calls, under no error constructor, would block.* The generator's count is the figure of record: `entry-refused`'s second call adds one RD mutant, M1 is 1,178 before merges (`seat-refusal`'s two sites at its one call give one text, merged), and the ten `attr.<arm>` mutants (row below) bring the builds to at most 1,188 |
| `E210`'s exports (`E210-gate-census-SPEC.md:226`, `:242-247`, `:282-310`; ⚑ *Audit 2026-11-19: read `:282-302`, which holds the index and `gc-sites` but neither `GcSite`, `GcSrc` nor `gc-vis`*) | `gc-sites` with `path`, `case-form` and `arm-ix` | as assumed: `GcSite (profile module def arm ord key form premise case-form arm-ix path offset line)`, `form` one of `bool`, `lookup`, `nil`, `ctor`, `cond`, `maker`; `GcSrc (path text)`; `gc-vis`; the index `GcFix (id path phase row key polarity want)` with one fixture per key (`:285`) | **agrees**. A column of the matrix is a bound fixture, its trace id the fixture's obligation `key`, which `E210`'s L1 holds to the alphabet and 64 bytes. The RD rule reads `form` and `arm-ix`: `bool` with a sibling that binds nothing takes the sibling's body; every other form takes the template |
| the observer (§7 item 2) | a probe at `compile-front`, one process per mutant, observations in order | `prog/e270-entry-probe.prog:16-28` reads one blob on stdin and prints one line. A check-style fixture blob needs `compile-main` (`compile-front.chiral:486`), which `bin/chirality check` appends (`bin/chirality:177-178`, ⚑ *Audit 2026-11-19: read `:176-177`*). Over 14 resolved `samples/e270/` blobs the base probe's refusal lines equal `$CC`'s stderr lines exactly, 101 ms for 14 at one process each (7 ms a fixture) against `$CC`'s 297 ms | **constrains**: the probe reads a framed stream, `fx <id> <n>\n` then `n` bytes, per fixture; the front end appends the check stub's text to a blob with no `(def compile-main`, as `bin/chirality:177-178` does |
| the arena (`tools/contain/contain.sh:12-13`) | one probe process per mutant runs every fixture | the arena never frees. A process per fixture peaked at 18 MB over those 14 | **constrains**: a probe process takes a chunk of at most 32 fixtures, so about five processes a mutant at 150 columns. Step 2 measures the base probe's peak over the kernel index and halves the chunk while it exceeds 1,024 MB |
| HOST and the deadline (§7 item 2, item 13) | a mutant probe's deadline or signal is that fixture's `crash`; HOST only from the floor's `host-stop` | `host-stop` owns HOST through the run primitives `gj-run-argv` and `run-src` (`lib/evidence/host-stop.chiral:1-11`); a shell `timeout` holds neither | **constrains**: the probe runs go through the judge's `observe` mode, one judge process per distinct binary, each chunk a `gj-run-argv` child over `/bin/sh -c 'exec "$0" <"$1"'` (E332's form) under a 10 s deadline. The shell keeps the splice, the compile and the hash (§7 item 8). A mutant past three deadlines stops; its remaining fixtures read `unrun`, equal to the base, so a cut errs toward live, and the view prints `cut <n>` |
| the judge's memory | one judge process could splice and judge every mutant | 1,177 spliced 630 KB blobs held in a never-freeing arena is about 740 MB of text before the copy each splice's concatenation makes (⚑ *Audit 2026-11-19: read "about 1.5 GB"; 1,177 x 630,116 B is 742 MB*) | **constrains**: three judge modes. `plan` writes each mutant's `def` text whole through `gj-write-path` and one plan file; `observe` runs one binary's chunks; `judge` reads the plan, the build records, the hashes and the observation files. No mode holds more than one blob |
| X3, the splice applied | the spliced blob holds the mutant `def` once and the base `def` nowhere | `str-find` and `str-find-from` are primitives (`lib/prelude/prelude.chiral:84-85`); reading 1,177 spliced blobs back is the memory row above | **constrains**: the front end hands each spliced blob's length and a window, its bytes from 64 before the offset to 64 past the new text (`dd`). X3 holds when the length is the base's less the old extent plus the new, and the window is the base's 64 bytes, the mutant text, then the base's 64 bytes after the old extent, one window per splice for a multi-splice mutant (row below). That proves the edit at its offset and nowhere else |
| `E213`'s grammar (`E213-gate-witness-SPEC.md:270-310`) | the derived file in `trc-file`'s form, read by `trc-parse` (§7 item 6) | a mutant line's rows must be exactly the base ids in order (`trc-r-rows`); `trc-runs?` is `built` and `matched > 0`; `trc-covers` the rows bad under the mutant and ok in the base; 4,096 lines and 65,536 bytes a line | **agrees**. A stillborn mutant's line reads `built=no` with every row `ok`; a TCE-equivalent or duplicate mutant has no line. At 150 ids of at most 64 bytes a line is under 10 KB, and at most 1,188 mutant lines (the maker row), a base line and an end line fit (⚑ *Audit 2026-11-19: read "1,179 lines"*). The wording *"per derived mutant and phase"* (`:163-166`) stays owed to `E213`'s revisit (§7 item 6) |
| subject text in the phase log | none named; `E210` adds `gc-vis` and MF14 | a mutant probe's refusal line, a stillborn mutant's compile stderr and a garbled stream are a candidate compiler's output relayed into the log | **constrains**: every subject text this judge prints goes through `gc-vis` (`E210-gate-census-SPEC.md:305-310`), so no candidate can spell an `  ok    ` row or a tally. Row V1 and its mutant MV1 |
| route B (X2, §7 item 2) | the vector `E210`'s census phase gives under the mutant built as a full compiler | `E210`'s judge prints rows and fixtures beneath L8, no vector a second judge could read without parsing its log. Its L8 compiles each fixture in a child by `prog/gate-entry-type.chiral:23-26`'s argv. A full compiler with the `jg-pi-dom` mutant built in 8.18 s at 684 MB peak (2,179,455 B) and accepted the fixture, as the probe did | **constrains**: route B runs inside this judge by L8's own argv under the mutant compiler, one child per fixture, and compares exit and stderr line against the probe's observation. One route B build is 8.2 s, a probe build 1.1 to 1.6 s idle: C is about five to seven times cheaper per build, against the audit's two to one estimate. The revisit trigger the audit named, B no dearer than C (§8 item 3), does not fire |
| the change tier (§5, the tier table) | one mutant per changed line | a re-printed `def` has no lines, and `FormPos` gives toplevel offsets only; `:553` bars reading git history | **constrains**: the unit is the `def`. The stored module holds each profile `def`'s FNV-1a 64 fingerprint over its re-printed text (`fnv1a`, `lib/protocol/apc.chiral:126-130`, copied as five lines, no import; ⚑ *Audit 2026-11-19: read "six"*); a `def` whose fingerprint moved is changed, and the change tier runs every RD mutant in it plus, at each other candidate position, the first operator that applies in the order ROR, LCR, AOR, UOI, arm select (MUTGOOGLE:211). A forged collision defers a `def` to the next full run and exempts it from nothing there |
| the multi-site attribution (§5, §7 item 1) | one all-sites mutant per multi-site arm, ten builds | sites of one arm sit in several `def`s (`r-unbound` at 5 sites) | **constrains**: a mutant is a list of splices applied from the highest offset down; the all-sites mutant is named `attr.<arm>` |
| registration and G8 (`prog/gate-registration.chiral:31-38`; `tools/test/judge.sh:45-47`) | the judge built by `judge_build` over the census root | a judge is a `.chiral` under `prog/` or `samples/` carrying the floor import; G8 refuses a run-set line naming a judge's basename outside `judge_build` or an assignment. `judge_blob` resolves `${JB_LIB:-lib}:prog:tools/test/census` | **constrains**: the front end's basename `mutant-derive.sh` holds no judge basename; library paths appear on assignment lines only. Falsifiers of the library take a scratch `lib/` through `JB_LIB`, as `E210`'s do. The probe imports no floor module, so it is no judge, and the fixture probe under `samples/e211/` neither |
| `E209`'s L4 (`E209-ledger-check-SPEC.md:439-443`) | none named | a dispatched phase whose title names an element no status-ledger key names blocks | **constrains**: the commit that dispatches Phase 162 appends `E211`'s row keyed `E211 · P162` with its mutant names |
| the closure | the library and judge sit outside the compiler's closure (§7 item 8) | `prog/compiler.prog` imports `lowering/compile-all` alone (`:13`); registration's C1 holds no `evidence/` module there | **agrees**: no step changes the compiler blob, so no step owes a fixpoint |
| the phase number | free across `run-tests.sh`, `docs/`, `records/` and `.planning/` | claims run to 161 (`E210`, `E210-gate-census-SPEC.md:114`, `:413`, ⚑ *Audit 2026-11-19: read `:115`, `:414`*; `E356` 160, `E357` 159, `E360` 158). `grep -rE '([Pp]hases? \|run_phase \|P)16[2-5]\b'` over the four trees finds nothing | **agrees**: Phase 162, re-checked at step 0 |

- **Constraints carried into §3:** blob segments checked against the files;
  extent `[skip-trivia, read-form)`; one all-`def` identity build; templates
  against live constructors with the `@Sig` hole, RD stillborn blocking; RD
  per maker call; columns keyed by the fixture's obligation key; the framed
  probe input with the check stub; chunks of 32 under 1,024 MB; probe runs
  under the floor in `observe` mode, three deadlines then `unrun`; three judge
  modes; X3 by length and window; `gc-vis` on every relay; route B inside this
  judge by L8's argv; the `def` as the change unit by fingerprint; multi-splice
  mutants; basenames and `JB_LIB`; the status-ledger row with the dispatch.
- **Refusals:** none. `status: draft`.

### Prior art

- **The method.** FD-73 (`records/findings.md:2818`): generation, TCE, the
  kill matrix and dynamic subsumption (MUTMINIMAL:406, MUTTCE:22), per-change
  selection (MUTGOOGLE:211, :240). This SPEC adds nothing to it.
- **The observer.** FD-222 bounds what X1 and X2 buy: two builds of one
  source agree without forced diversity, so they check the harness and say
  nothing about the kernel. That limit is printed with the score.
- **The log.** FD-220 gives Shard 3's classes, carried in §4's position table.
- **Owed research, unpinned:** mutant schemata as the precedent for observing
  kills in a binary other than the shipped one, and Stryker's report schema
  and PIT's XML (EN-92). `grep -c 'schemata\|Stryker' records/findings.md`
  is 0 at `f7685a3d`. Nothing in this plan leans on them; a `research` run
  owes the row before the SPEC audit if the orchestrator holds it needed.

## 3. Change plan (ordered, commit-sized)

**At every step.** Resolve `chirality_blob_file lib:prog prog/compiler.prog`
before and after, check it is non-empty, `cmp` it with the first. No step
touches compiler source, so the blobs agree and nothing is promoted; a
differing blob stops the step and from then on it owes [[working-discipline]]'s
recipe up to `C4`. Judges are built by `judge_build` with the promoted binary
(`records/author-calls.md:545`). Every build and run goes through
`tools/contain/contain.sh` (3072 MB), one heavy job on the box: no suite,
generation or other census beside a full run.

### Step 0: re-checks, no commit

- **Target:** the tree, after `E210` (through its step 3) and `E213` (through
  its step 2, `lib/evidence/gate-trace.chiral`) have built. This element
  starts after both: it imports `gc-sites`, `gc-vis` and the kernel index from
  one and `trc-file` and `trc-parse` from the other.
- **Change:** none. Record in the step's report:
  - Phase 162 still free.
  - `E210`'s built API: `GcSite`'s fields, `GcSrc`, `GcFix`, `gc-vis`, the
    kernel index's fixture count, and the obligation keys' longest length.
  - `E213`'s built API: `trc-file`, `trc-parse`, `trc-runs?`, `trc-covers`
    (its step 2); and whether its step 3 has landed `gj-start`, `gj-mut` and
    `GjMut` (`E213-gate-witness-SPEC.md:375-379`), which decides whether this
    judge starts from `gj-start` or `gj-zero`. ⚑ *Audit 2026-11-19: listed
    those three with step 2's API; they are step 3's.*
  - The idle-box re-take on the promoted binary: the probe blob's size and
    build time over three runs, the all-`def` identity build against the base
    (`cmp`), and one RD mutant build and observation (the `jg-pi-dom` site
    above).
  - The design's candidate count re-run by its `grep -oF` method over the four
    modules, and `E210`'s site count (81) and maker sites.
  - The closure blob's size and its first `cmp` baseline.
- **Size:** S.

### Step 1: the library

- **Target:** `lib/evidence/mutant-derive.chiral` (new). Imports
  `prelude/prelude`, `prelude/list`, `prelude/string`, `surface/sexp`,
  `evidence/gate-judge`, `evidence/gate-census`, `evidence/gate-trace`.
  `(def md-` occurs nowhere in `lib` or `tools` at HEAD; in `prog` only
  `md-config` and `md-pipeline` (`prog/scriba/scriba-manas-test.prog:52`,
  `:54`), a `.prog` no judge or probe imports, and neither a name this
  library defines. ⚑ *Audit 2026-11-19: read "nowhere in `lib`, `prog` or
  `tools`".*
- **Change:**
  - **The profile.** `MdProfile (name census modules defs templates owners)`:
    `census`, the `GcProfile` it rides on; `modules`, each mutated whole or by
    a declared `def` list (`lowering/compile-front`: `entry-dom-ok`,
    `entry-cod-ok`, `entry-refused`, `entry-gate`); `templates`, each
    (sum, error constructor, accept text with an optional `@Sig`); `owners`,
    `def` to row (`eval-term`, `conv` and the NbE `def`s to
    `checker-core/CK7`). A site-holding `def` outside the declared set, a site
    whose sum has no template, and an owner outside `<arc>/<id>` are findings.
  - **Segments and extents.** `md-segments (-> Str (List MdSeg))` splits a
    blob at its markers; `md-seg-check` compares each profile module's file
    text with its segment. `md-extent` gives a `def`'s `[p, q)` in the blob.
  - **The re-printer** `md-print (-> Sexp Str)`: lists with single spaces,
    symbols and integers as read, strings with `\"`, `\\`, `\n` and `\t`
    written back.
  - **The generator** `md-generate (-> MdProfile (List GcSite) (List GcSrc) MdGenR)`,
    walking each mutated `def`'s expression positions in `gc-sites`' order:
    - RD per site by `form` and `arm-ix`, per maker call for a maker site;
    - ROR on `<i`, `<=i`, `=i` (the other two, `true`, `false`) and on
      `str-eq` (`true`, `false`); LCR on `and`, `or` (the other, `true`,
      `false`); AOR on `+`, `-` (the other four of `+ - * / %`); UOI, `not`
      wrapped round a boolean `case`'s scrutinee or a `not` removed; arm
      select, a boolean `case` replaced by either arm's body;
    - the all-sites mutant `attr.<arm>` per arm with two or more sites;
    - textually identical edits merged before any build, the lower name kept.
  - **Names.** `md-esc` writes `_` as `__`, `?` as `_q`, `>` as `_g`, and any
    other byte outside `[A-Za-z0-9.-]` as `_x<HH>`; injective by
    construction. A name is the module key, the escaped `def`, the operator
    word, the ordinal and the replacement word (§7 item 6); an RD name is the
    site key, a maker call's `<key>.c<k>`. A name outside `trc-id?` or a
    collision is a finding. `md-name-def (-> Str (Maybe Str))` gives
    `<module>.<def>` back, for `E209`'s step 6.
  - **The plan.** One `MdMut (name op ord splices)`, each splice (offset, old
    length, new text). `md-plan-line` gives
    `mut <name> <op> <k> <off>:<old>:<newlen> …` with the texts in files.
  - **Observations.** `md-obs-parse (-> (List Str) (List Str) MdObsR)`, the
    handed ids against the stream: `obs <id> accepted`, `obs <id> refused
    <line>`, `obs end <n>`. A control byte, another shape, an id not handed
    or out of order, a second line per id, a line over 65,536 bytes, or a
    missing end is `garbled` from its first bad line. A segment that ended
    abnormally makes its first unobserved fixture `crash`.
  - **M2.** `md-groups` over (name, hash): equal to the base's, TCE
    equivalent; equal to another, a duplicate under the lowest name.
  - **M3.** `md-kills`: per mutant, the fixture keys whose observation
    differs from the base's; `unrun` equals the base.
  - **M4.** `md-required (-> TrcTrace (List Str))`: classes by identical
    `trc-covers`, a class required when no other non-empty cover is a strict
    subset of its own, one representative per class (MUTMINIMAL:406). `E213`
    calls it for its required-mutant block.
  - **M5.** `md-owe`: live mutants (built, run, empty cover) less those whose
    name is a key `E210`'s residue already holds; `gj-residue` over it with
    this element's entries, plus a second-entry and malformed-owner finding.
    Entry kinds `owed` and `proposed-equivalent`, both accounting, neither
    leaving the score.
  - **The change selection.** `md-fnv` (FNV-1a 64, five lines) over each
    `def`'s re-print; `md-changed` against the stored list; `md-select`
    applies the change-tier rule of §2.
  - **The score.** `md-score`: killed over (generated after M2, stillborn out,
    minus keyed equivalents, zero until `N51`), with TCE, duplicate,
    stillborn, cut and required counts beside it, per operator.
- **Gate:** none yet; the module builds inside step 2's judge. Phase 41 and
  registration pass unchanged.
- **Size:** L, about 600 native lines.

### Step 2: the probe, the fixture profile, the judge's generation and observation rows, Phase 162

- **Target:** `prog/e211-mutant-probe.prog` (new); `prog/gate-mutant-derive.chiral`
  (new); `tools/test/mutant-derive.sh` (new);
  `tools/test/census/mutant-e211fx.chiral` (new); `tools/test/samples/e211/`
  (new); `tools/test/judge.sh`; `tools/test/refusal-census.sh`;
  `tools/test/run-tests.sh`; `docs/definitions/status-ledger.md`.
- **Change:**
  - **The probe**, about 45 lines on `e270-entry-probe.prog`: reads the framed
    stream to EOF, runs `compile-front` at `compile-main` per fixture, prints
    one `obs` line each and `obs end <n>`, always exits 0.
  - **The fixture profile** under `samples/e211/`: `lib/fx/vocab.chiral` (a
    two-arm refusal sum with one two-site arm), `lib/fx/check.chiral` (about
    40 lines holding every operator, a maker, a string with `\"` and `\\`, and
    the `def` pair `p?` and `p_q`), `fxprobe.prog` (the probe's twin over
    `fx/check`), `fxcc.prog` (route B's twin: one fixture in, exit 1 and the
    line on refusal), five fixture programs, planted streams for the
    garbled classes (O1's list), and a planted build record whose stderr
    holds a newline then `  ok    ` (V1). The positions and fixtures are
    chosen so the pinned matrix holds a TCE-equivalent mutant and a
    duplicate (M2), a stillborn operator mutant (SC), a mutant that turns
    one refusal arm into the other (M3), a live mutant (M4, M5), a strict
    subset pair of covers (M4), and a stored-module fingerprint for one
    `def` that differs from its text (CH); each of those rows' mutants is
    equivalent without its case. ⚑ *Audit 2026-11-19: the matrix's required
    cases were unstated.* `mutant-e211fx.chiral` holds its profile, index
    with pinned lines, templates and residue.
  - **`census_fx_lines`** in `judge.sh`: `E210`'s literal rule
    (`E210-gate-census-SPEC.md` §2, the blob row) moved here, the check stub
    appended; `refusal-census.sh` calls it in place of its own copy.
  - **The front end**: build the judge and the probe; resolve the probe blob
    once; `plan`; one identity build; per mutant, splice with `head -c` and
    `tail -c`, record length and window, compile with `$CC` (exit, stderr,
    ELF size), `sha256sum`, and when the hash is new run the judge's
    `observe`; delete the binary; then `judge`. It prints nothing it computed
    as a verdict.
  - **The rows, fixture mode**, each with its run mutant (§4's table): I1, G1,
    K1, S1, X1, X3, O1, C1, V1, F1.
  - **Dispatch:** `run_phase 162 "the mutant derivation: generated mutants
    against fixtures, the live census (E211)" mutant-derive.sh`, and `E211`'s
    status-ledger row keyed `E211 · P162` with the step's mutant names.
- **Gate:** Phase 162 reads `mutant-derive: <n> passed, 0 failed` in fixture
  mode, each row's mutant killed on its pin; registration passes; the closure
  blob is unchanged.
- **Size:** L. About 200 judge lines, 45 probe, 150 shell, 120 fixture lines.

### Step 3: the analysis half, the derived trace

- **Target:** `prog/gate-mutant-derive.chiral`; `mutant-derive.sh`;
  `samples/e211/`; `mutant-e211fx.chiral`; the status-ledger key.
- **Change:**
  - `judge` mode writes `$T/derived/<profile>.trace` whole through
    `gj-write-path` to the path the front end hands, then reads it back with
    `trc-parse`.
  - Rows T1, M2, M3, M4, M5, A1, CH, SC (§4), over the fixture profile with
    pinned counts: generated per operator, stillborn, TCE, duplicate,
    killed, live, required, attribution and score.
  - The view: on a block, profile, module, `def`, then each item with why and
    the one fix (the fixture to write, the entry to add with its key, the line
    to delete), the `def`'s `file:line` printed (`decision-census-gates.md:34`,
    `:48-51`); on a pass, the per-operator table and the change since the last
    `CR-mutant-<n>`.
- **Gate:** Phase 162 green with every row of steps 2 and 3, each mutant
  killed on its pin.
- **Size:** M to L. About 150 judge lines.

### Step 4: the kernel profile, the first full run, the reading

- **Target:** `tools/test/census/mutant-kernel.chiral` (new, profile,
  templates and owners, empty residue); `mutant-derive.sh` (`--full`,
  `--record`); `records/census-readings.md`.
- **Change:**
  - Slice first: `--full --limit 10` over the kernel profile, idle box,
    timed per stage. The full run starts only if the slice projects under
    90 minutes.
  - The full run, alone on the box: rows L0 to L7 (§4). L7 blocks, every live
    mutant declared (Q9).
  - `--record` writes `CR-mutant-1` before any residue entry exists, with the
    first-run block's numbers and the per-operator table (FD-73 §8's
    unmeasured line).
- **Gate:** the run completes with L0 to L6 green and L7 listing the live set;
  `CR-mutant-1` exists; wall time and peak recorded.
- **Size:** M, plus the run.

### Step 5: the residue, route B, the store, the change tier

- **Target:** `mutant-kernel.chiral` (residue); `mutant-kernel-stored.chiral`
  (new, by `--store`); the judge (X2, L8); `mutant-derive.sh` (change mode
  as Phase 162's default after the fixture rows).
- **Change:**
  - One `GjEntry` per live mutant `md-owe` returns, `owed` with the obligation
    it adds and the `def`'s row, or `proposed-equivalent` with the argument.
  - X2 and L8: every required mutant built as a full compiler and run over
    the index by L8's argv; a disagreement blocks.
  - `--full --store` writes the stored module whole: the required names and
    each profile `def`'s fingerprint.
  - Phase 162 then runs the fixture rows and the kernel change tier: the
    stored required set and every changed `def`'s selection. A stored name
    the generator no longer produces sits in a `def` whose fingerprint
    moved or vanished, so that `def`'s selection runs in its place; the
    view prints each such name as `gone`, never silently, and the next
    `--full --store` drops it. ⚑ *Audit 2026-11-19: a stored name no
    longer generated was unhandled.*
- **Gate:** a full run reads L0 to L8 green; Phase 162 green in change mode
  with the stored set re-run; its wall time pinned in the status-ledger row.
- **Size:** M, plus the residue (sized by `CR-mutant-1`'s live count).

## 4. Conformance gate

- **Baseline:** no Phase 162. Every mutant in the tree is a hand-written
  needle (`tools/test/mutant.sh:264-304`, ⚑ *Audit 2026-11-19: read
  `:254-294`*, and each native judge's own); 2 of
  38 arms carry a rule mutant (`docs/definitions/status-ledger.md:222`).
- **Expected:** Phase 162 green in the suite (fixture rows and the kernel
  change tier), and one `--full` run green with L0 to L8, its reading
  `CR-mutant-<n>` written.
- **Named phase:** Phase 162, `tools/test/mutant-derive.sh`.
- **Rows and their mutants.** Fixture mode over `samples/e211/`; the source
  mutants take a scratch `lib/` through `JB_LIB`, the probe mutants a scratch
  copy of the probe:

  | row | asserts | mutant | what it breaks |
  |---|---|---|---|
  | I1 | the all-`def` re-print compiles byte-identical | MI1: `md-print` writes `\\` unescaped | the identity build differs |
  | G1 | per-operator counts equal the pins | MG1: arm select generates nothing | `arm` count 0 |
  | K1 | names unique, in the alphabet, injective | MK1: `md-esc` leaves `_` single | `p?` and `p_q` collide |
  | S1 | no RD mutant stillborn | MS1: the fixture template set to `(fx-ok stuck)` | every RD stillborn |
  | X1 | the base probe's observation equals the pinned line per fixture | XM1: probe prints `accepted` always; XM2: probe prints the constructor name | the refused fixtures |
  | X2 | route B's vector equals the probe's per required mutant | XM4: route B handed the base `fxcc` | every required mutant disagrees |
  | X3 | length and window prove the splice | XM3: the front end splices the base `def`'s re-print | every window |
  | O1 | each planted garbled stream reads `garbled` at its line: a control byte, a field extra, an id not handed, an id out of order, a second line per id, a line over 65,536 bytes, a missing `obs end` | MO1: the control-byte check dropped | the control-byte stream |
  | C1 | a crash makes that fixture `crash` and the next is observed | MO2: resume skips one more | the fixture after the crash unobserved |
  | V1 | relayed subject text passes `gc-vis` | MV1: the stillborn stderr relayed raw | a planted stderr spelling `  ok    ` reaches the log |
  | F1 | each fail-closed input blocks: empty plan, base probe silent, stale segment | MF1: an empty plan reads green | the empty-plan input |
  | T1 | the written trace parses, its covers equal M3, and `trc-runs?` holds for exactly the built mutants (⚑ *Audit 2026-11-19: read only "parses and its covers equal M3", which MT1 leaves green: a stillborn line's rows are all `ok`, so its cover is empty either way*) | MT1: stillborn lines written `built=yes` | `trc-runs?` admits them |
  | M2 | TCE and duplicate counts equal the pins | MT2: grouping ignores the hash | both counts 0 |
  | M3 | the kill matrix equals the pin | MM1: compare by `accepted`/`refused` alone | the arm-swap mutant reads live (probe 6) |
  | M4 | the required set equals the pin | MR1: the non-empty filter dropped, so a live mutant's empty cover is a strict subset of every class (⚑ *Audit 2026-11-19: read "strict subset read as subset", equivalent wherever classes, distinct covers by construction, are compared only with others*) | every killed class dropped from the required set |
  | M5 | the planted unlisted, stale and unowned entries each block; owed-by-`E210` needs no entry | MC1: `md-owe` skips the `E210` subtraction | the owed mutant reads unlisted |
  | A1 | the two-site arm's attribution reads per site | MA1: `attr.<arm>` not generated | attribution `none` |
  | CH | an edited fixture `def` is selected; an unedited one is not | MCH1: `md-changed` always false | the edited `def` unselected |
  | SC | the score line equals the pin | MSC1: stillborn left in the denominator | the score |

  Kernel mode, full and change: L0 every profile module's segment equals its
  file; L1 identity; L2 X1 on every bound fixture; L3 X3 on every mutant; L4
  no RD stillborn; L5 names; L6 the derived trace parses; L7 `md-owe` and
  `gj-residue` empty; L8 X2 (full only). Each L row is the same function its
  fixture row falsifies, run over the kernel's inputs.
- **Position** (`docs/banks/attack-position.md:351-365`, FD-220; §7 item 13
  of the design, unchanged): a forged result held by one writer per stream and
  ids handed in order (O1); a forged host stop held by `observe` through
  `gj-run-argv`; one line read as two by the control-byte refusal (O1, MO1); a
  separator or field count by the fixed shape; two lines per key by the
  second-observation rule and `trc-r-dup`; a partial stream by the
  unterminated-line rule and `crash` (C1); a nonexistent or stale name by
  `gj-residue` (M5); nothing read by F1; a flood by the 65,536-byte line bound
  and the deadline; subject text spelling a row by `gc-vis` (V1, MV1).
- **Gate time.** Phase 162 in the suite: the fixture rows (about 30 tiny
  mutants at under 0.5 s each) plus the stored required set and changed
  `def`s at about 2 to 3 s a mutant, about 1 to 4 minutes when the changed
  `def`s are few and small, pinned at step 5. The unit is the `def`, so a
  changed `def` adds a mutant per expression position in it, and the set
  is every `def` changed since the last `--full --store`: the phase grows
  with the kernel edits since then until a full run re-stores, and when
  that runs is `N44`'s. ⚑ *Audit 2026-11-19: read "about 1 to 4 minutes"
  with no dependence on the change.* The `--full` route, alone on the box:
  at most 1,188 builds (the maker row) at 0.05 s splice, 1.1 to 1.6 s build
  (a stillborn one 0.6 s) and up to about 1 s of observation (150 fixtures
  at 7 ms or less, about five chunks), so 30 to 55 minutes, plus up to 30 s
  for each mutant that loops into three deadlines, a count the slice first
  measures; route B at 8.2 s a build plus about 3 s of fixtures per
  required mutant, 3 to 11 minutes at 15 to 60 required. About 35 to 70
  minutes in all, under the audit's 90-minute ceiling (§8 item 3), measured
  on a ten-mutant slice before the first full run. ⚑ *Audit 2026-11-19:
  read 1,177 candidates, route B 2 to 10 minutes and 35 to 65 in all; 60 x
  11.2 s is 11.2 minutes.*
- **Done when:** a suite run shows Phase 162 passing with every listed mutant
  killed on its pin, and a `--full` run on an idle box reads L0 to L8 green
  with `CR-mutant-<n>` and the stored module written by it.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The tier triggers, and the move of `mutant_build` to the splice:
    `enforcement/N44`. Until it lands nothing schedules a `--full` run,
    so a green Phase 162 reads the change tier alone: the fixture rows,
    the stored required set, and the `def`s of the four modules whose
    fingerprint moved. Every other mutant's verdict is the last `--full`
    run's, dated by its `CR-mutant-<n>` row, and a change outside the four
    modules (a helper the kernel calls, `diag`'s rendering) selects no
    `def`, so its effect on the unselected mutants waits for the next full
    run; the required set's re-run is the only part of the suite that
    sees it. ⚑ *Audit 2026-11-19: added; the suite's reach against the
    full run's was unstated.*
  - A counting `equivalent` entry: `enforcement/N51`
    (`docs/arcs/enforcement-arc.md:605`, `records/author-calls.md:625`).
  - Mutation profiles for passes with no refusal sum, `compile-front`'s
    lowering `def`s among them: the needed row the design names beside
    `N23` and `N24` (`enforcement-N49.md:409`).
  - Constructor replacement over `qtt.chiral` and `refine.chiral`: Q7,
    `enforcement/N48` (`E210`) as its module set grows.
  - Every owed fixture: the owner each residue entry names.
  - The build half in chirality: `enforcement/N40`.
  - Owed research: mutant schemata, Stryker's schema, PIT's XML (EN-92).
- **Follow-on:**
  - A `revisit` of `E213` against this element built: W8 to W10, the
    required-mutant block by `md-required` (over a change-mode trace, which
    holds the selected mutants only, so whether that block reads the stored
    set there is the revisit's), and the *"per mutant and phase"*
    wording.
  - A `revisit` of `E209` for its step 6 through `trc-parse` and
    `md-name-def`.
  - A `revisit` of `E210` to read this element's attribution in place of its
    `attr.<arm>` entries under `checker-core/CK25`.
  - A `revisit` of `checker-core/CK26`: its rule mutant per arm is the RD
    half computed here (`enforcement-N49.md:411`).
  - `enforcement/N21`'s M cell and `enforcement/N45`'s hand mutants as first
    derived rows, unchanged seams.
- **Related:** [[arcs/parts/enforcement-N49]], [[decisions/decision-census-gates]],
  [[records/findings]] FD-73, FD-220, FD-222; `E208`, `E209`, `E210`, `E213`;
  `records/author-calls.md:545-549`, `:553`, `:556`, `:625`, `:698`;
  [[banks/attack-position]] Shard 3.
