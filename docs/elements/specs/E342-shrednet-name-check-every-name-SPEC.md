---
element: E342
slug: shrednet-name-check-every-name
title: "**The shrednet name check: every name a shrednet row defines is checked against every top-level name the tree assigns, and against the …"
design: arcs/parts/shrednet-SN41.md
status: draft
updated: 2026-11-18
---

# E342 SPEC: **The shrednet name check: every name a shrednet row defines is checked against every top-level name the tree assigns, and against the …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN41.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** Phase 139 fails when a name defined under
  `lib/protocol/shrednet/`, or listed in the outside module, has a second
  top-level definition site anywhere in the tracked `lib/` and `prog/` sources,
  in either direction and across every site kind, a `declare` and its `def` in
  one file counting as one site; when one of its hyphen or camel-case
  components, case-folded, is a reserved component word; or when the whole
  name, case-folded, is a reserved bare word. `prog/shape-census.prog` prints
  every definition site as `inst SC-name-site <path> <name> <kind>`, never
  folded.
- **Chosen shape:** Shape C, a one-time ruling plus a gate (design §5,
  `docs/arcs/parts/shrednet-SN41.md:198-202`). The ruling is the design's §5
  tables and `shrednet/SN38`'s decision; this element builds the gate of
  questions 5 to 9 (`:268-272`).
- **Non-goals:** no meaning judgment beyond the reserved words, which the
  design made once by reading (`:173-175`). No tree-wide uniqueness: that is
  Shape D, `E154`'s and `enforcement/N53`'s ground (`:179-186`). No load-time
  refusal (Shape E). No rename in another lane: grid keeps `clear`, scriba's
  `Mark` waits on `scriba/S16`. No change to the walker's existing fourteen
  readings.

## 2. What the code forces

Read 2026-11-18 at `f9d03cf0`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `take-hit`'s default arm, `prog/shape-census.prog:545-548` | an id outside the three folds prints every instance (Q8) | it prints `inst-line id path name note` and calls `bump id 1 inc ts`; `bump` passes an id absent from `register-ids` through unchanged (`:477-487`), so the row's `pred` reading needs the register entry the design names (`:467-472`) | agrees |
| `inst-line`, `:508-512` | `inst SC-name-site <path> <name> <namespace>` | the fourth field is the hit's `note`, printed after a space when non-empty | agrees: the kind rides in `note` |
| `form-hits`, `:419-429` | one row over every top-level form | only `data` and `def` heads reach a collector; every other head returns the case hits alone (`:429`), so `declare`, `extern`, `porttype`, `profile` and `target` names reach nothing | **constrains:** a new collector `name-site-hits`, called for every head, its hits put in front of the existing ones |
| `ctor-heads-of`, `:161-169`, and `tools/test/shape-census.sh:338` | the row may take constructor heads where the walker finds them | `ctor-heads-of` is M3's needle in the census gate: M3 makes a `def` contribute its name, and its pinned line moves only `ctor-head` and `ctor-head-sites` | **constrains:** `name-site-hits` takes arm heads through `arm-heads (data-arms form)` (`:145-150`) directly, so M3's pinned line holds |
| the top-level heads of the tracked sources | seven namespaces: `def`, `declare`, `data`, constructors, `extern`, `porttype`, `profile` (`:62-68`, Q6) | an eighth naming form stands: six `(target <name> …)` forms, each beside a `(profile <name> …)` of the same spelling, `prog/demo/profile-duo.chiral:8`, `:13`, `prog/demo/verify-total.chiral:23` and four more under `prog/demo/` | **constrains:** `target` is an eighth site kind. The obligation is every top-level name (`:22-25`) and Q6 counts two sites of one spelling as a collision with one exception, `declare` beside `def`; a target and its profile of one spelling are two sites under it. No shrednet subject defines either today. The catalog row's "seven" is a census count, owed a clerical correction (§5) |
| `declare` beside `def`, `lib/protocol/grid.chiral:134`, `:181` | one site per file (Q6) | the walker sees two forms; the merge is the judge's | agrees: the judge merges a `declare` and a `def` of one name in one path |
| `tools/test/shape-census.sh` pins | a new id moves R1's set and `WANT_LIVE` (`:19`, `:94`) | R3 also pins the fixture whole (`WANT_FIX`, `:111-124`), from the hand counts in `tools/test/samples/shape-census-fixture.chiral:12-27`, and the M7 and M8 verdicts list every live id (`:367`, `:373`) | **constrains:** `WANT_FIX` gains `SC-name-site 38 0` (7 `def`, 10 `data`, 21 constructor sites, `circle` twice, read from the fixture header), the fixture header gains that hand count, and `M7_LIVE` and `M8_LIVE` gain `name-site` |
| `WANT_LIVE`, `shape-census.sh:89-107`, and its `not-a-phase` line, `:3` | the pins are current | pinned 2026-09-29 over 312 files, and the script is held out of the suite pending the author's R2 | **constrains:** this element adds its own reading only, measured at implement time; the other thirteen pins stay `E201`'s (owner `errors-as-values/EV12`, `tools/test/census/gate-reach.chiral:63`) |
| R5, `shape-census.sh:25` | none | every `SC-` id cited under `docs/` or `records/` must be a register row. `SC-name-site` is cited today by the catalog and the design, and `E341`'s SPEC cites `SC-declare-name`, `SC-extern-name` and `SC-profile-name` (`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:52`), an earlier draft of this design's question 8 | **constrains:** the register row lands in the walker's commit. The three `E341` ids are that SPEC's to drop on its re-run (§5) |
| the gate's form, design Q8 (`:271`) and the catalog row, *"a bash judge"* | the verdict in bash, as `prog/shape-census.prog:11-14` says | since 2026-10-03 every gate is chirality and every gate row owes a run mutant (`records/author-calls.md:545`, `:546`, `:549`); a judge is a raw `.chiral` entry module holding no `extern` (`:698`), built with the promoted binary by `tools/test/judge.sh:44-56`, on `E208`'s floor (`lib/evidence/gate-judge.chiral`). `E199`'s SPEC (`docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:96`) and `E341`'s (`:50`) took the same reading | **constrains:** the walker stays in `prog/shape-census.prog` and asserts nothing; the verdict is `prog/gate-name-check.chiral`, entry `gate-name-check-main`, run last by the front end `tools/test/name-check.sh`, which builds and judges nothing itself (`tools/test/guard-audit.sh:4-7`). Every deadline is the judge's, through `gj-run`; no `timeout` in shell |
| the reserved file and the outside file, Q5 and Q7 | data files, one word per line with owner and citation | a native judge's declared data is a `.chiral` data module under `tools/test/census/`, the root `judge_blob` adds (`tools/test/judge.sh:44-47`; precedent `tools/test/census/gate-reach.chiral:1-12`) | **constrains:** two data modules, `tools/test/census/name-reserved.chiral` and `tools/test/census/name-outside.chiral`. Outside `lib/` and `prog/`, neither is walked, so their own names enter no site set |
| the outside file's seed, design §6 *"`SN3`'s five"* (`:296`) | `sock-recv-fd`, `RecvFdR`, `rfd-r`, `rfd-closed`, `rfd-err` | `E339`'s audited SPEC spells twelve top-level names: the extern `sock-recv-fd`; `RecvFdR` and its five arms `rfd-r`, `rfd-bare`, `rfd-closed`, `rfd-refused`, `rfd-err` (`docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md:514-519`); the TIFn defs `nb-sys-recvmsg-t` (`:274`), `nb-rfd-count-t` (`:281`), `nb-rfd-class-t`, `nb-rfd-drop-t` and `nb-sock-recv-fd-t` (`:396`). None is defined in the tree today, measured | **constrains:** the seed is `E339`'s twelve plus `SN4`'s eight from the design (`:258-260`). `SN4` reopened at `f9d03cf0` and its design reads `draft`; its SPEC re-lists its names under Q5 |
| the bounds census, `records/bounds-census.md:3-6` | none | every `str-sub` and `bslice` call in `lib/` and `prog/` carries a committed verdict, read by Phase 116 | **constrains:** the walker row and the judge add no `str-sub` or `bslice` call. A component is compared to a reserved word in place, byte by byte through `bget` over `str->bytes`, with its bounds held by the loop |
| `lib/protocol/shrednet/` | the live subject set is empty until `E341` builds (`:308-309`) | the directory does not exist | agrees: the fixtures carry the gate, and the live row anchors the walk on a known site |
| the walker and the judge as leaves, `prog/shape-census.prog:16-18`; `shape-census.sh:189` | no compiler generation (Q8) | the build rule's generations apply when the compiler's own sources change (`docs/definitions/working-discipline.md:23`); everything else has no ceremony (`:72`). The judge is imported by nothing | agrees |
| `tools/test/run-tests.sh` | one phase line | the working copy carries another lane's uncommitted `run_phase 46` and `run_phase 81` hunks | **constrains:** the commit carries the Phase 139 hunk alone, staged by `git apply --cached` and committed without a pathspec |
| the phase number | none named | SPECs claim 136 (`E339`, committed), 137 (`E340`) and 138 (`E341`, reserved). Nothing names 139, re-grepped over `docs/`, `records/`, `.planning/` and `tools/` at `f9d03cf0` | **constrains:** Phase 139, re-grepped before the line lands |

- **Constraints carried into §3:** the collector `name-site-hits` over every
  head, `target` included, taking arm heads directly; the census gate's four
  pin sites and the fixture header; the register row with the walker; the
  native judge and its front end; two census data modules; the outside seed of
  twenty; no new `str-sub` or `bslice`; the one-hunk phase commit; Phase 139.
- **Refusals:** none. Each constraint above keeps question 5 to 9's shape; the
  judge's language and the data files' kind follow rulings the design did not
  cite, and the site kinds and the seed follow the live tree and `E339`'s SPEC.

**Prior art.** FD-136 (`records/findings.md:4453`) and `ENTH2010`
(`:5311`) stand as the design states them: Haskell refuses an ambiguous name at
its use, which needs module-qualified names this tree's flat lookup lacks
(`lib/surface/surface.chiral:207-219`). FD-163 (`records/findings.md:5315`)
now pins half of the design's owed research: GNU `ld` and `lld` refuse two
strong definitions of one symbol at link (`:5323`), the single-namespace case
this tree meets per blob with `duplicate label` (`lib/module/resolve.chiral:57`);
this gate refuses the second definition across modules, where a constructor
otherwise shadows a global silently. Queries run over `records/findings.md` this
stage: `package-lint`, `emacs lisp`, `elisp`, `symbol prefix`,
`one definition rule`, `multiple definition`; FD-163 is the one new match.
**Owed research, unpinned:** Emacs Lisp's coding conventions (a package prefix
on every global in one flat namespace) and `package-lint`'s check that each
definition carries it, the nearest published gate of this shape.

## 3. Change plan (ordered, commit-sized)

### Step 1: measure the walker's cost

- **Target:** none written. `prog/shape-census.prog` at HEAD, built as
  `tools/test/shape-census.sh:145-152` builds it, run over
  `git ls-files lib prog` filtered to `.chiral`, `.port`, `.prog` (`:194`).
- **Change:** one run under `tools/contain/contain.sh` at the fixed 3072 MB
  cap, recording peak memory, wall clock and output bytes. Repeat after step 2
  with the row in. Stop and report if the second run nears the cap: the live
  row reads the whole tree once per phase run.
- **Size:** S, no file.

### Step 2: the `SC-name-site` row (`E201`'s files, one commit)

- **Target:** `prog/shape-census.prog`, at a new section after `def-hits`
  (`:409-415`), `form-hits` (`:419-429`), `register-ids` (`:467-472`), and the
  header's output block (`:31-37`); `docs/definitions/shape-census.md`, a row
  after `:71`; `tools/test/shape-census.sh` at `WANT_LIVE` (`:94-107`),
  `WANT_FIX` (`:111-124`), `M7_LIVE` (`:367`), `M8_LIVE` (`:373`), and the
  header's row count; `tools/test/samples/shape-census-fixture.chiral`'s hand
  counts (`:12-27`).
- **Change:** `name-site-hits (-> Sexp (List Hit))` returns one
  `(hit "SC-name-site" <name> <kind>)` per definition site of a form: kind
  `def`, `declare`, `extern`, `porttype`, `profile` or `target` for the form's
  own name (`form-name`, `:100-101`); for `data`, kind `data` for its name and
  kind `ctor` for each `arm-heads (data-arms form)`. Any other head, and an
  empty name, give nothing. `form-hits` returns
  `(hits-cat (name-site-hits form) <its present result>)` for every head.
  `register-ids` gains `"SC-name-site"` after `"SC-ctor-head-sites"`. No
  `str-sub` or `bslice`. The register row: counts every top-level definition
  site with its path and kind, unfolded; excludes `module`, `import`, field
  binders and anything inside a string or comment; collector `name-site-hits`,
  through `take-hit`'s default arm. The census gate gains the measured live
  line `SC-name-site <n> <closure>`, dated; `WANT_FIX` gains
  `SC-name-site 38 0`; `M7_LIVE` and `M8_LIVE` gain `name-site`; the fixture
  header gains `SC-name-site 38` with its derivation. The other thirteen live
  pins are left as they stand.
- **Size:** M, about 30 lines of walker, 1 register row, 6 pin lines. A leaf:
  built and run, no generation.

### Step 3: the two census data modules

- **Target:** `tools/test/census/name-reserved.chiral`,
  `tools/test/census/name-outside.chiral`, both new.
- **Change:** each a hand-declared `.chiral` data module on
  `tools/test/census/gate-reach.chiral`'s pattern, a header naming its
  importer, its rule and its source (`docs/arcs/parts/shrednet-SN41.md` §5
  Q5, Q7). `name-reserved` declares `(data NrWord () (nr-word (word Str) (owner Str) (cite Str)))`
  and two lists. `name-reserved-component`, seventeen: `seal`, `seals`,
  `sealed`, `sealing` (owner `E258`, `lib/memory/seal.chiral:18`); `port`,
  `ports` (the vocabulary's port, `docs/definitions/vocabulary.md:62-68`);
  `host`, `hosts` (canvas's surface placer, `docs/arcs/canvas-arc.md:21-22`);
  `pointer`, `pointers` (`docs/banks/memory.md:464`); `ceremony`,
  `ceremonies`, `ceremonial` (`docs/banks/ceremony.md:44-46`); `emit`,
  `emits`, `emitted`, `emission` (`lib/lowering/x64/emit.chiral:11`,
  `records/author-calls.md:788`). `name-reserved-bare`, seven: `table`
  (seventeen top-level names carry a `-table` component, design §2; ruling 1's lean, `records/author-calls.md:786`), `link`
  (`lib/lowering/tal/sys-linkage.chiral:111`), `rule`
  (`lib/typing/reflect-floor.chiral:22`), `identity`
  (`records/author-calls.md:773`), `summary` (`:786`), `splice` (`str-splice`,
  design §2), `index` (`docs/banks/erasure.md:127`). Every `cite` also names
  `shrednet-SN41.md` §5 Q7. `name-outside` declares
  `(data NoName () (no-name (name Str) (row Str) (mark Str)))` and
  `name-outside-entries`, twenty: `E339`'s twelve of §2, row `shrednet/SN3`,
  mark `""`; `SN4`'s eight, row `shrednet/SN4`, `pool-map` and `PoolMapR`
  mark `""`, `nb-sys-get-seals`, `nb-sys-add-seals`, `nb-sys-get-seals-t`,
  `nb-sys-add-seals-t`, `pool-create-sealed` and `pm-unsealed` mark
  `kernel-seal`.
- **Size:** S, about 60 lines.

### Step 4: the fixtures

- **Target:** `tools/test/samples/sn41/`, new: `subj/` (the fixture subject
  root), `other/` (non-subject), `mut/` (mutant needles).
- **Change:** ten modules of 10 to 20 lines, each defining only what its row
  needs and each a cut clean of every other check, so a red row reds for one
  finding. N1 `subj/n1.chiral` a `def clear`, walked after
  `lib/protocol/grid.chiral`. N2 `subj/n2.chiral` a `data` with arm `put`,
  walked after `lib/ports/stdio.port`. N3 `subj/n3.chiral` a `data Frame`,
  walked after `lib/prelude/doc.chiral`. N4 `subj/n4.chiral` a `def party-seal`.
  N5 `subj/n5.chiral` a `def party-seals`. N6 `subj/n6.chiral` a `data Table`.
  N7 `other/n7a.chiral` and `other/n7b.chiral`, each a `def nb-fx-get-seals-t`,
  the name handed to the judge as an outside entry marked `kernel-seal` for
  this row only. N8 `subj/n8.chiral` and `other/n8.chiral`, each a
  `def hop-view-of`, the subject walked first, the later-lane direction. P1
  `subj/p1.chiral` a `data HopTable` with arm `ht-row`, a `def node-link-of`
  and a `def reach-rule-of`, each passing as a component. P2 `subj/p2.chiral`
  a `declare enc-parcel` and its `def`. `mut/` holds `M1` to `M4` as
  `.old`/`.new` needle pairs on `tools/test/samples/e314/mut/`'s pattern.
- **Size:** S to M, about 160 lines over fourteen files.

### Step 5: the judge

- **Target:** `prog/gate-name-check.chiral`, new.
- **Change:** a raw entry module importing `prelude/prelude`,
  `prelude/list`, `prelude/string`, `ports/ports`, `runtime/proc`,
  `evidence/expect`, `evidence/gate-judge`, `name-reserved` and
  `name-outside`; no `extern`, no `porttype`, no `str-sub`, no `bslice`.
  Names prefixed `gnc-`. Its header lists its input lines, rows and mutants
  as `prog/gate-closure-linear.chiral:1-34` does. Inputs on stdin:
  `walker <elf>`, `scratch <dir>`, `live <list>`, `fx <row> <list>` per
  fixture, `ox <row> <name> <mark>` for N7, `mode full`, and
  `mut <M> <walker-elf> <judge-elf> <base-src> <mut-src>` per mutant. Each
  walk runs the walker as a child through `gj-run-argv`, with
  `/bin/sh -c '"$0" <"$1" >"$2"'` so the child reads its own list
  (`prog/gate-closure-linear.chiral:23-27`), and reads the output back with
  `gj-read-path`. The verdict over one walk: keep the `inst SC-name-site`
  lines; the subjects are every name with a site under the subject root
  (`lib/protocol/shrednet/` live, `tools/test/samples/sn41/subj/` for
  fixtures) plus every outside name; the sites of a name are its distinct
  (path, kind) pairs with `declare` and `def` in one path made one. Findings,
  each printed: `exact <name>` with every site, when a subject has two sites
  or more; `component <name> <word>`, when a component equals a component
  word, skipped for a `kernel-seal` name; `bare <name> <word>`, when the
  whole name equals a bare word. Components split at every byte outside
  `[A-Za-z0-9]`, before an upper-case letter that follows a lower-case letter
  or a digit, and before the last upper-case letter of an upper-case run that
  a lower-case letter follows; comparison is ASCII case-folded, in place.
  Rows: **L1** the live walk exits 0, prints its `census` line with
  `skipped=0`, and holds `inst SC-name-site lib/protocol/grid.chiral clear def`
  and its `declare` beside it; **L2** the live walk has no finding, printing
  its subject and site counts; **L3** every reserved and outside entry has a
  non-empty word, owner or row, and citation, a mark of `""` or
  `kernel-seal`, and no word appears twice; **N1 to N8** each red with its
  finding set pinned whole (N1 to N3, N7, N8 `exact` alone; N4 `component seal`;
  N5 `component seals`; N6 `bare table`); **P1, P2** no finding. Under
  `mode full`, each mutant runs over the ten fixture rows (never the live walk),
  its source first checked to differ from the base, and its whole red set
  pinned (§4). Tally through `gj-tally`.
- **Size:** L, about 260 lines. A leaf, built by `judge_build`.

### Step 6: the front end and the phase line

- **Target:** `tools/test/name-check.sh`, new; `tools/test/run-tests.sh`,
  one line.
- **Change:** the front end sources `tools/test/judge.sh`, refuses to run when
  the walker, the two data modules or a fixture is missing, builds the walker
  from `prog/shape-census.prog` as `shape-census.sh:145-152` does, writes the
  live list (`git ls-files lib prog`, the three extensions) and one list per
  fixture row (holder path first where §3 step 4 names one), builds the four
  mutants from scratch copies (M1 to M3 of the judge through `judge_build`,
  M4 of the walker), each edit refused unless its needle occurs once and the
  file changed, builds the base judge and runs it last with the lines of
  step 5. `run-tests.sh` gains
  `run_phase 139 "the shrednet name check (E342)" name-check.sh`, committed as
  that one hunk (§2).
- **Size:** M, about 110 lines plus one.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 2 and 5 touch only leaves outside
> the compiler closure (`prog/shape-census.prog:16-18`; the judge is imported by
> nothing), so they are built and run and owe no generation
> (`docs/definitions/working-discipline.md:23`, `:72`). `shape-census.sh:189`
> checks the walker's key stays out of the compiler blob.

## 4. Conformance gate

- **Baseline:** no check compares a module's names against the tree's; Phase
  139, `tools/test/name-check.sh` and `prog/gate-name-check.chiral` do not
  exist. `shape-census.sh` prints fourteen readings and is held out of the
  suite (`:3`).
- **Expected:** Phase 139 reads L1, L2, L3, N1 to N8, P1, P2 and M1 to M4 ok.
  On the live tree the subject set is the twenty outside names, none defined
  yet, so L2 is green over zero subject sites until `E341` and `E339` land;
  L1 shows the walk saw the tree. `shape-census.sh` prints fifteen readings,
  its R1 and R3 green with `SC-name-site`.
- **Named phase:** Phase 139, `tools/test/name-check.sh`.
- **Mutants, each run:**

  | # | edit | breaks | red set pinned |
  |---|---|---|---|
  | M1 | the judge keeps the first site seen per name, folded to distinct names | the second owner never reaches the verdict, the defect of `ns-add` (`prog/shape-census.prog:514-522`) | N1, N2, N3, N7, N8 |
  | M2 | the `kernel-seal` exemption skips the exact match beside the component match | an exempt name may collide | N7 |
  | M3 | the component match compares the whole name only | an inflected or compound name built on a reserved word passes | N4, N5 |
  | M4 | the walker's `extern` arm of `name-site-hits` gives no site | a crossing's name is invisible, the design's delta item 2 (`docs/arcs/parts/shrednet-SN41.md:138-141`) | N2 |

  A mutant whose red set differs from its pin is a finding to report, never a
  re-pin without a reason written beside it.
- **Done when:** `tools/test/run-tests.sh` prints Phase 139 green with all
  four mutants at their pinned red sets, and `shape-census.sh` run by hand
  shows R1 and R3 green with the `SC-name-site` line.

## 5. Residue and links

- **Deliberately unbuilt:** the meaning collisions the design ruled by reading
  stay in `shrednet/SN38`'s decision, which cites the reserved module and
  restates nothing (design Q7). Tree-wide uniqueness stays `E154`'s and
  `enforcement/N53`'s. `shape-census.sh`'s thirteen other live pins and its
  return to the suite stay `E201`'s, owner `errors-as-values/EV12`.
- **Owed outside this run:** research on Emacs Lisp's prefix convention and
  `package-lint` (§2, prior art). Clerical, for the session: the catalog row
  (`docs/elements/catalog.md`, `E342`) reads "a bash judge" and "seven
  namespaces", where the build is a native judge over eight site kinds (§2).
  `E341`'s re-run drops `SC-declare-name`, `SC-extern-name` and
  `SC-profile-name` from its §2 (`E341` SPEC `:52`), since this design took one
  row; until then the census gate's R5 reads them as unregistered.
- **Follow-on:** each shrednet row's SPEC lists its outside names in
  `tools/test/census/name-outside.chiral` (Q5): `shrednet/SN4` on its
  re-design, `shrednet/SN43`. `E341` builds its module under the subject root.
  `shrednet/SN16` builds after `scriba/S16`. `shrednet/SN23` names the party
  address.
- **Related:** [[arcs/parts/shrednet-SN41]], [[arcs/shrednet-arc]], `E201`,
  `E208`, `E339`, `E341`, `E154`, `E331`, `E258`, `shrednet/SN38`,
  [[decisions/decision-census-gates]], `docs/decisions/decision-ord-verdict-names.md`.
