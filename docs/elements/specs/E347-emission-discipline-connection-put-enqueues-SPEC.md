---
element: E347
slug: emission-discipline-connection-put-enqueues
title: "**The emission discipline: connection-put enqueues, and each beat of a link's schedule fills one parcel, real or idle**"
design: arcs/parts/shrednet-SN9.md
status: draft
updated: 2026-11-19
---

# E347 SPEC: **The emission discipline: connection-put enqueues, and each beat of a link's schedule fills one parcel, real or idle**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN9.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/beat.chiral`, a pure `(cat A)`
  module generic in the link's `CryptoForm` and in the parcel type, holds
  `Beat`, `Outbox`, the three result sums, `outbox-new`, `outbox-put`,
  `outbox-drain`, `beat-fill`, `beat-due` and the canonical values. Phase 144
  runs `prog/gate-beat.chiral` over a subject built from it, reads rows L1,
  B1 to B8, S1 to S3 and F1 green, and turns each row red under its run mutant
  M1 to M11. Phases 138 (`E341`) and 139 (`E342`) stay green with the module
  counted.
- **Chosen shape:** Shape C (design §5, `docs/arcs/parts/shrednet-SN9.md:272-276`):
  `connection-put` is a pure enqueue that never crosses, each link holds a
  schedule value, fixed canonical and free by profile, and one total function
  fills each beat. The decisions are the design's table, `:304-322`.
- **Non-goals:** the driver loop, the medium handles, the read budget, the held
  frame across a short write and the missed-beat count (`shrednet/SN7`, design
  `:333-363`); the idle frame's bytes (`shrednet/SN10`, `:365-372`); the
  forwarder's drop and its per-link counter (`shrednet/SN19`); `time-mono`'s
  routing (`sys-face/SF4`); cover content, priority classes and the packer
  (`shrednet/SN45`, `SN46`, `SN47`); a profile clause that carries a sizing
  value. No `lib/typing/` change, no crossing, no compiler generation.

## 2. What the code forces

Read 2026-11-18 and 2026-11-19 at `c519768c` to `7b55b778`. One probe ran on the
working copy's `bin/chirality-bin` through `bin/chirality run`, contained.

**The probe, P1.** A scratch module importing `prelude/prelude`, `prelude/ord`,
`prelude/list` and `prelude/map`, declaring `(data CryptoForm () (insecure))`
locally (E341 unbuilt), and §3 step 1's five data spelled as below:
`(data Outbox ((l CryptoForm) (P (type 0))) (outbox (depth I64) (room I64) (held I64) (queues (Map I64 (Pair (List P) (List P)))) (ring (Pair (List I64) (List I64)))))`,
the two-list FIFO helpers, `outbox-new`, `outbox-put` and `beat-fill` generic in
`(0 l CryptoForm) (0 P (type 0))`, instantiated at an index constant and `I64`.
Puts source 2 parcel 21, source 1 parcels 12 and 11; four fills under
`(beat-fixed 2)` answered 21, 12, 11, idle, and the probe exited 132
(21 + 11 + 100) at a peak of 26 MB. A data with a data-kind index first, a type
parameter and constructors whose fields name both checks, constructs from the
expected type, and cases. A second probe, P2, a module declaring
`(module p2 (cat A) (alt upper))` and binding an `extern`, was refused:
`load: module p2 declared (cat A) -- correctness by proof -- but reaches the crossing p2-x (a crossing is an admitted hole; this module is B or C)`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| a data with a `CryptoForm` index, a type parameter and fields over both, `lib/protocol/shrednet/beat.chiral` (new) | `Outbox`, generic in its parcel type, `CryptoForm` first (decision 19, `:322`) | the tree's one data of that kind shape is abstract, `Buf ((s Region) (A (type 0)) (n I64))` with no constructor (`lib/memory/buf.chiral:34`); P1 shows the constructor form checks and runs | agrees |
| `E341`'s census, `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-36`, `:257-270` | every data CryptoForm-first (catalog row, `docs/elements/catalog.md:778`) | the census counts every data under `lib/protocol/shrednet/`, the three result sums and `BeatDueR` included, though `BeatDueR` carries no parcel and `Beat` reads no index; a parameter's kind is read as its second element, so `(l CryptoForm)` first and `(P (type 0))` second pass | **constrains:** all five data take `(l CryptoForm)` first, the sums too; no `insecure` atom and no `(def … CryptoForm …)` in the module |
| `E342`'s name check, `docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:149-162`, `:216-219` | the fifteen names of the design (`:440-448`) grepped free | the module needs names the design did not list: three sum names, `outbox-new`, `beat-span`, five FIFO and ring helpers and three canonical defs. Every one, and the fifteen, has zero sites in tracked `.chiral`, `.prog` and `.port` files (`git grep -w`, 2026-11-18); no component is one of the seventeen reserved component words and no whole name is one of the seven reserved bare words. `DueR` and `none` are taken (`lib/runtime/supervisor.chiral:41`, `lib/prelude/prelude.chiral:23-24`) | **constrains:** the names of §3 step 1 exactly; the subject and the judge prefix every def `bsj-` and `gb-`, so no prog site doubles a module name. A name added at implement time is grepped first |
| `lib/prelude/map.chiral:19-23`, `:86`, `:99`, `:146`; `lib/prelude/ord.chiral:16` | the source map over `E27` | every map def takes its key and value types as explicit erased arguments and a total comparator; `i64-cmp` is the `I64` one | agrees: source ids are `I64` keys under `i64-cmp`, called as `(m-insert I64 (Pair (List P) (List P)) i64-cmp …)` |
| a FIFO in `lib/` | a two-list FIFO over `List` (design `:111-117`, `:425-427`) | none exists; `prelude/list` gives `reverse`, `append`, `filter`, `length` (`lib/prelude/list.chiral:15`, `:21`, `:33`, `:43`); `with-default` is `lib/prelude/maybe.chiral:19` | **constrains:** the FIFO is a `(Pair (List A) (List A))`, front and back, with helpers generic in `A`, serving the parcel queues and the ring alike; no sixth data, so the census meets no helper data |
| the range of `k`, decision 4 (`:307`) | `k` from 0 to 10 | the tree has no constructor privacy (kept constructors are `enforcement/N54`'s), so `(beat-fixed 12)` constructs, and `BeatDueR` has the two arms decision 18 fixes (`:321`), no refusal arm | **constrains:** the interval is read at one site, `beat-span`, as `2^k` with `k` clamped to 0..10, so every fixed link's rate is one of the eleven classes decision 4 bounds; row B6 pins the clamp at `k` = -1 and 11, and the refusal at construction is `N54`'s residue |
| the canonical values, decision 14 (`:317`) | each a profile line | a `(profile …)` form takes `ports`, `target`, `memory` and `total` clauses only (`lib/surface/parse.chiral:822`, `:867-870`); no clause carries a value | **constrains:** the canonical values are three defs in the module, `beat-canon-local` (`k` 2, stream and bus), `beat-canon-tether` (`k` 6) and `outbox-canon` (depth 16, room 256), read by `SN7`'s link constructor; a profile override is residue (§5) |
| the purity of `connection-put`, decision 1 (`:304`) | a pure step, only the link's beat step crosses | the loader fences a module declaring `(cat A)` that binds a crossing (`lib/module/loader.chiral:283-300`, `:329`), live under the promoted compiler (P2); no gate under `tools/test/` or `prog/` exercises the fence | **constrains:** the module declares `(module protocol/shrednet/beat (cat A) (alt upper))`, the form of `lib/crypto/chacha.chiral:19`, so a crossing added to it is refused at load; rows S3 and F1 hold the declaration and the fence for this module |
| `E42`'s `wait-ms`, `lib/runtime/supervisor.chiral:39`, `:59-64` | `SN7`'s driver folds the next beat into poll's timeout (decision 13, `:316`) | an alarm is an absolute monotonic-ms deadline, and `wait-ms` takes `now` | agrees: `beat-at` answers the absolute instant and the beat's index, `beat-due` takes the start and `now`, and the outbox appears nowhere in its type |
| a type variable's linearity, `docs/definitions/status-ledger.md:199`, `:210` | parcels at ω, the fd-handoff arm deferred (decision 16, `:319`) | unchanged | agrees: every result arm threads the outbox, so a later linear outbox changes no arm |
| the gate's form | a native judge `prog/gate-beat.chiral` and `tools/test/beat.sh` (ledger row, `docs/elements/ledger.md:600`) | every gate is chirality and every gate row owes a run mutant (`records/author-calls.md:545`, `:546`, `:549`); a judge is a raw `.chiral` entry module holding no `extern` (`:698`), built by `tools/test/judge.sh:51-58`'s `judge_build` on `E208`'s floor, as `E199`'s SPEC reads it (`docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:96`). A pure lib module under mutation is built over a scratch `lib/` through `JB_LIB` (`tools/test/judge.sh:38-47`; precedent `tools/test/i64-str.sh`, whose subject is built per lib and handed to one judge). A judge reading source imports `surface/sexp` (`prog/gate-dep-seat.chiral`), which `gate-registration`'s C2 does not refuse (`prog/gate-registration.chiral:40-42`) | **constrains:** a subject, `prog/beat-subject.chiral`, entry `beat-subject-main`, prints facts and judges nothing; it is built over the base lib and each mutant lib. The judge runs each subject through `gj-run` and reads the source through `read-all-str` (`lib/surface/sexp.chiral:272-273`). The subject's basename holds no `gate-beat`, so G8's basename rule (`prog/gate-registration.chiral:35-37`) reads only the judge's lines; it imports no floor, so G7 does not count it a judge |
| the bounds census, `records/bounds-census.md:3-8` | none | every `str-sub` and `bslice` call carries a committed verdict | **constrains:** no new `str-sub` or `bslice` in the module, the subject or the judge |
| `MAP.md:127` | one `MAP.md` line (design `:431`) | `E341`'s step 2 adds the `shrednet/` directory line; `MAP.md` lists directories, not modules | **constrains:** no `MAP.md` line here |
| the phase number | none | `run_phase` lines and SPEC claims run to 143: 138 `E341`, 139 `E342`, 140 `E343`, 141 `E344`, 142 `E218`, 143 `E346` (`d22cb27f`). `Phase 144` and `run_phase 144` occur nowhere under `docs/`, `records/`, `tools/` or `.planning/` (re-grepped at `7b55b778`); `E345`'s SPEC is a scaffold and claims none | **constrains:** Phase 144, re-grepped before the line lands |
| the build order | `E341` built; names pass `E342` (design `:403-407`) | `E341`'s SPEC builds after `E342` (`E341` SPEC:67). The module imports `protocol/shrednet/crypto-form`, which `E341` creates; Phase 139's live row is the only check of these names | **constrains:** **`E342`, then `E341`, then `E347`.** Step 0 refuses to start on a HEAD without both |

- **Constraints carried into §3:** CryptoForm first on all five data; the names
  of step 1 and the `bsj-` and `gb-` prefixes; the two-list FIFO, no sixth data;
  `beat-span`'s clamp; the canonical defs; the `(cat A)` module form; the
  subject beside the judge, built per lib through `JB_LIB`; no `str-sub` or
  `bslice`; Phase 144; the order `E342`, `E341`, `E347`.
- **Refusals:** none. Every constraint keeps Shape C and the decisions as
  written.

**Prior art.** FD-94 (`records/findings.md:3600`) stands as the design reads
it: the fixed-interval send with dummies (`WPDTAMARAW:627-628`), Loopix's
buffer and drop cover (`LOOPIX:466-485`), CS-BuFLO's adaptation leak and
power-of-two rounding (`WPDCSBUFLO:630`, `:677`), DRR (`WPDRFC8290:409`), Tor's
unbounded queue (`WPDTORCPD:221-227`). The two-list FIFO is Okasaki's banker's
queue, met in the tree only secondhand, through Swierstra and Chitil's
dequeue in FD-179 (`records/findings.md:5664`, `LPSWCHITIL:425`). Queries run
over `records/findings.md` this stage: `Katzenpost` (two hits, FD-117 at
`:4072`, the Sphinx header, no queue), `Murdoch`, `KIST`, `two-list`,
`round-robin` (none), `round robin` (FD-94's own row). **Owed research,
unpinned, unchanged from the design:** overflow in Nym and Katzenpost, Murdoch
and Danezis's congestion probe, Tor's KIST scheduler, scheduler jitter on a
fixed send clock. Okasaki 1998 is unpinned; nothing here leans on its bounds.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base

- **Target:** none written.
- **Change:** confirm HEAD holds `lib/protocol/shrednet/crypto-form.chiral`
  with Phase 138 dispatched, and Phase 139 dispatched with `SC-name-site` in
  `prog/shape-census.prog`. Re-grep `Phase 144`, `phase 144` and
  `run_phase 144` over `docs/`, `records/`, `tools/` and `.planning/`, and on a
  collision take the next free number in every file this element writes.
  Re-grep every name of step 1 over tracked `.chiral`, `.prog` and `.port`
  files: each must have zero sites. If `E342` or `E341` has not landed, stop
  and report.
- **Size:** S, no file.

### Step 1: the module

- **Target:** `lib/protocol/shrednet/beat.chiral`, new.
- **Change:** a header naming the element, the design and decisions 1, 2, 4, 6,
  7, 11, 17, 18, 19; that the module crosses nothing and the fence holds it;
  that every data takes the link's `CryptoForm` first and no index constant
  lives here; that a parcel is at ω (decision 16). Then
  `(module protocol/shrednet/beat (cat A) (alt upper))` and imports
  `prelude/prelude`, `prelude/ord`, `prelude/list`, `prelude/maybe`,
  `prelude/map`, `protocol/shrednet/crypto-form`. The forms, `l` and `P`
  erased (`(0 l CryptoForm)`, `(0 P (type 0))`) and passed explicitly:
  - `(data Beat ((l CryptoForm)) (beat-fixed (k I64)) (beat-free))`.
  - `(data Outbox ((l CryptoForm) (P (type 0))) (outbox (depth I64) (room I64) (held I64) (queues (Map I64 (Pair (List P) (List P)))) (ring (Pair (List I64) (List I64)))))`:
    `held` the parcels queued over every source, `queues` one FIFO per source
    id holding parcels, `ring` the FIFO of source ids holding parcels.
  - `(data OutboxPutR ((l CryptoForm) (P (type 0))) (outbox-queued (box (Outbox l P))) (outbox-full (parcel P) (box (Outbox l P))))`.
  - `(data BeatFillR ((l CryptoForm) (P (type 0))) (fill-parcel (parcel P) (box (Outbox l P))) (fill-idle (box (Outbox l P))) (fill-none (box (Outbox l P))))`.
  - `(data BeatDueR ((l CryptoForm)) (beat-at (at I64) (index I64)) (beat-on-put))`.
  - FIFO helpers generic in `A` over `(Pair (List A) (List A))`:
    `outbox-fifo-push` (onto the back), `outbox-fifo-pop` (answers
    `(Maybe (Pair A <rest>))`, reversing the back when the front is empty),
    `outbox-fifo-count`, `outbox-fifo-list` (oldest first, `append` of the
    front and the reversed back), and `outbox-ring-drop` (an `I64` id removed
    from both lists by `filter`).
  - `outbox-new : depth room -> (Outbox l P)`, empty, `held` 0.
  - `outbox-put : source parcel outbox -> (OutboxPutR l P)`: `outbox-full`
    with the parcel and the outbox as given when `held >= room` or the
    source's count `>= depth`; otherwise `outbox-queued` with the parcel on
    the source's back, `held + 1`, and the source pushed on the ring's back
    when it held none.
  - `beat-fill : (Beat l) outbox -> (BeatFillR l P)`: pop the ring's front
    source, pop that source's oldest parcel, `held - 1`; the source re-enters
    the ring's back when parcels remain, else its map entry is deleted. An
    empty ring answers `fill-idle` under `beat-fixed` and `fill-none` under
    `beat-free`, the outbox as given. No arm reads `k`.
  - `outbox-drain : source outbox -> (Pair (List P) (Outbox l P))`: the
    source's parcels oldest first, its map entry deleted, its id dropped from
    the ring, `held` less their count. An absent source answers `nil` and the
    outbox as given.
  - `beat-span : (-> I64 I64)`, `shl 1` of `k` clamped to 0..10.
  - `beat-due : (Beat l) t0 now -> (BeatDueR l)`: under `beat-fixed k`,
    `beat-at (t0 + i·s) i` for the least `i >= 0` with `t0 + i·s >= now`,
    `s = beat-span k`; under `beat-free`, `beat-on-put`. Its type names no
    `Outbox`.
  - `beat-canon-local` (`beat-fixed 2`), `beat-canon-tether` (`beat-fixed 6`),
    each `(-> (0 l CryptoForm) (Beat l))`; `outbox-canon`, `outbox-new 16 256`.
- **Check:** a scratch root importing the module, P1's sequence, exits 132
  under `bin/chirality run`; Phases 138 and 139 run by hand read green with the
  module counted.
- **Size:** M, about 220 lines. A leaf: imported by nothing the compiler
  reaches; built and run, no generation.

### Step 2: the subject

- **Target:** `prog/beat-subject.chiral`, new, entry `beat-subject-main`.
- **Change:** imports the module and the preludes it needs; every def prefixed
  `bsj-`; no `extern`, no floor import. Parcels are `Bytes`, each
  `pack-u32 (source·100 + seq)`, printed by `unpack-u32 b 0` and compared byte
  by byte through `bget` over equal `blen`. It prints one line per reading, in
  this order, and nothing else:
  - `B1 <h> parcels=<p> idle=<i> none=<z> wrong=<w>` for `h` in `empty`,
    `full`, `alternating`, under `beat-fixed 2` over `outbox-new 16 256`, 64
    fills each. `empty`: no put. `full`: sources 1, 2, 3 put 16 each before
    the first fill. `alternating`: source 1 puts one before each fill of even
    0-based index. `wrong` counts fills answering `fill-idle` while `held > 0`
    or `fill-none` at all.
  - `B2 <h> …` the same three under `beat-free`; `wrong` counts fills whose
    `fill-none` disagrees with `held = 0` before the fill, or that answer
    `fill-idle`.
  - `B3 sources=<ids> wait=<w>`: `outbox-new 16 256`, sources 1, 2, 3 put 3
    each, source-major; fills to empty under `beat-free`; `ids` the source of
    each filled parcel, comma-joined; `w` the most fills any source holding a
    parcel went since its last service, or since the start.
  - `B4 order=<serials>`: source 1 puts seq 1 to 8, then 8 fills.
  - `B5 depth=<arm> eq=<0|1> same=<0|1> room=<arm> eq=<0|1> same=<0|1>`:
    `outbox-new 4 10`; source 1 puts 101 to 104, and 105 is the depth put;
    sources 2 and 3 put 3 each, and source 4's 401 is the room put. `eq` reads
    the returned parcel byte-equal to the one put, `same` the outbox's `held`
    and every source's `outbox-fifo-list` equal before and after.
  - `B6 k=<k> t0=<t0> now=<now> at=<at> index=<i>` for the points of §4, then
    `B6 free on-put`.
  - `B7 drained=<serials> held=<n> rest=<0|1> gone=<0|1>`: `outbox-new 16 256`,
    sources 1, 2, 3 put 3 each; drain source 2. `rest` reads sources 1 and 3
    drained from the result equal to the same drained from the original;
    `gone` reads no `2xx` serial among the parcels filled from the result to
    empty. Then `B7 absent drained=- held=<n> rest=<0|1>` for source 9.
  - `B8 local=<arm>:<k> tether=<arm>:<k> depth=<d> room=<r> held=<n>`.
  - `done`.
- **Size:** M, about 250 lines. A leaf, built by `judge_build`.

### Step 3: the judge, the front end, Phase 144 (one commit)

- **Target:** `prog/gate-beat.chiral`, new, entry `gate-beat-main`;
  `tools/test/beat.sh`, new; `tools/test/run-tests.sh`, one line.
- **Judge.** A raw entry module importing `prelude/prelude`, `prelude/list`,
  `prelude/string`, `surface/sexp`, `evidence/expect` and
  `evidence/gate-judge`; no `extern`, no `porttype`, no `str-sub`, no
  `bslice`; names prefixed `gb-`. Its header lists its input lines, rows and
  mutants as `prog/gate-dep-seat.chiral:1-60` does. Inputs on stdin:
  `cc <path>`, `scratch <dir>`, `source base <path>`, `subject base <elf>`,
  `fx F1 <blob>`, `mut <M> <src> <elf|->` and `fxm <M> <blob>` per mutant,
  `mode full`.
  - A subject runs through `gj-run` at a 20 s deadline
    (`lib/evidence/gate-judge.chiral:163-168`); its readings are its stdout
    lines. Each row compares its lines with the pins of §4 as whole strings.
  - S1 to S3 read the source by `read-all-str`: S1 finds one top-level
    `def beat-due` and no symbol `Outbox`, `OutboxPutR` or `BeatFillR` in its
    type (its third item); S2 finds no symbol `insecure` and no top-level `def`
    whose type is the symbol `CryptoForm`; S3 finds the first form
    `(module protocol/shrednet/beat (cat A) …)`.
  - F1 compiles the `F1` blob with `cc` as a child under a 60 s deadline, as
    `prog/gate-dep-seat.chiral:20-24` does, and requires refusal with the line
    `load: module protocol/shrednet/beat declared (cat A) -- correctness by proof -- but reaches the crossing beat-fence-x (a crossing is an admitted hole; this module is B or C)`.
  - Under `mode full`, each mutant's source is first checked to differ from the
    base (an empty source, a refused edit, reads red), then its rows are run:
    the subject rows when it has an ELF, S1 to S3 over its source, F1 over its
    `fxm` blob when it has one. Its whole red set is compared with §4's pin;
    a red outside the pin fails the mutant. Tally through `gj-tally`.
- **Front end.** On `tools/test/i64-str.sh`'s pattern: contains itself when
  run bare, sources `tools/test/judge.sh`, exports `CHIRALITY_NO_CACHE=1`,
  refuses to run when the module, the subject or the judge is missing. It
  builds the base subject with `judge_build` over `lib/`; builds the F1 blob
  by `judge_blob` of the subject over a scratch `lib/` whose `beat.chiral`
  gains `(extern beat-fence-x (=> I64 I64))` after the imports; and for each
  mutant copies `lib/`, applies its edit to `protocol/shrednet/beat.chiral`
  (refused unless the needle occurs once and the file changed, `i64-str.sh`'s
  `edit`), copies the edited file as the mutant's source, and builds the
  subject over that lib through `JB_LIB` (M1 to M7, M9), or hands `-` (M8,
  M10, M11); M11 also hands the F1 blob resolved over its lib with the F1
  extern added. The needles are spelled against the written module. The judge
  is named on one assignment its `judge_build` call reads, as
  `tools/test/user-refusal.sh:40` does. No `timeout`; every deadline is the
  judge's. The header names suite phase 144.
- **`run-tests.sh`:** `run_phase 144 "the emission discipline (E347)" beat.sh`,
  placed and staged as `E342`'s SPEC places its line (§2, its phase row):
  after the last dispatch line found by name, the patch cut against the
  index's copy, staged by `git apply --cached`, committed with no pathspec
  only when the index holds this step's paths alone.
- **Check:** measure first: one base subject build and run under
  `tools/contain/contain.sh` at the 3072 MB cap, wall clock and peak recorded;
  stop and report if eight builds would pass 120 s. Then Phase 144 green by
  hand, every mutant at its pin.
- **Size:** L. Judge about 300 lines, front end about 140, one line.

### Step 4: the ledger

- **Target:** `docs/elements/ledger.md`, the E347 row at `:600`.
- **Change:** the state to `built`, naming Phase 144, its rows and its eleven
  run mutants, and the measured build cost of step 3.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule
> in [[working-discipline]]: build-new, test, promote, generations from the
> same blob until two consecutive agree, a non-empty check before every `cmp`,
> a stop at `C4`. A comment-only edit counts. Steps 1 to 3 touch only leaves:
> the module, the subject and the judge are imported by nothing the compiler
> reaches, so they are built and run and owe no generation
> (`docs/definitions/working-discipline.md:23`, `:72`). Nothing is promoted.

## 4. Conformance gate

- **Baseline:** no `beat.chiral`, no subject, no judge, no Phase 144.
- **Expected:** Phase 144 reads L1, B1 to B8, S1 to S3, F1 and M1 to M11 ok.
  The pins, each a whole line:
  - **L1** the base subject ran, exit 0, every row line once, last line `done`.
  - **B1** `B1 empty parcels=0 idle=64 none=0 wrong=0`,
    `B1 full parcels=48 idle=16 none=0 wrong=0`,
    `B1 alternating parcels=32 idle=32 none=0 wrong=0`.
  - **B2** `B2 empty parcels=0 idle=0 none=64 wrong=0`,
    `B2 full parcels=48 idle=0 none=16 wrong=0`,
    `B2 alternating parcels=32 idle=0 none=32 wrong=0`.
  - **B3** `B3 sources=1,2,3,1,2,3,1,2,3 wait=3`.
  - **B4** `B4 order=101,102,103,104,105,106,107,108`.
  - **B5** `B5 depth=full eq=1 same=1 room=full eq=1 same=1`.
  - **B6** at `k=2 t0=1000`: `now` 995, 1000, 1001, 1020, 1021 read `at`
    1000, 1000, 1004, 1020, 1024 and `index` 0, 0, 1, 5, 6; `k=6 t0=0 now=130`
    reads `at=192 index=3`; `k=10 t0=7 now=3080` reads `at=4103 index=4`;
    `k=0 t0=5 now=9` and `k=-1 t0=5 now=9` read `at=9 index=4`;
    `k=11 t0=0 now=1025` reads `at=2048 index=2`; `B6 free on-put`.
  - **B7** `B7 drained=201,202,203 held=6 rest=1 gone=1`,
    `B7 absent drained=- held=9 rest=1`.
  - **B8** `B8 local=fixed:2 tether=fixed:6 depth=16 room=256 held=0`.
  - **S1**, **S2**, **S3** as §3 step 3. **F1** the fence line.
  - Phases 138 and 139 green with the module counted.
- **Named phase:** Phase 144, `tools/test/beat.sh`, judge
  `prog/gate-beat.chiral`, subject `prog/beat-subject.chiral`.
- **Mutants, each run:**

  | # | edit, in a scratch `beat.chiral` | breaks | red set pinned |
  |---|---|---|---|
  | M1 | the empty-ring arm under `beat-fixed` answers `fill-none` | a fixed link goes silent on an empty outbox, so its timing follows the queue | B1 |
  | M2 | a source with parcels left re-enters the ring's front | one source holds the link until it empties | B3 |
  | M3 | `outbox-put` drops the depth comparison | one source fills the link's room | B5 |
  | M4 | the empty-ring arm under `beat-free` answers `fill-idle` | a free link sends padding it never promised | B2 |
  | M5 | `outbox-put` pushes a parcel on its source's front | a source's parcels leave newest first | B4, B7 |
  | M6 | `outbox-drain` answers its source's list without the newest | a closing connection loses a parcel silently | B7 |
  | M7 | `beat-due` takes the greatest `i` with `t0 + i·s <= now` | a due instant in the past, a late write by construction | B6 |
  | M8 | `beat-due`'s type gains an `(Outbox l P)` parameter (source only) | the beat's instant may depend on the queue | S1 |
  | M9 | `beat-canon-tether` answers `beat-free` | the canonical profile leaks a tether's timing | B8 |
  | M10 | the module gains `(def beat-crypto-form CryptoForm insecure)` (source only) | an index constant here, which `SN30`'s upgrade would have to edit | S2 |
  | M11 | the module form drops `(cat A)` (source, and the F1 blob over its lib) | a crossing in this module loads | S3, F1 |

  L1 has no mutant of its own: every M1 to M7 and M9 leg runs a built subject,
  and an unbuilt subject reds every subject row, outside each pin. A red
  outside a pin is a finding to report, never a re-pin without a reason
  written beside it.
- **Done when:** `tools/test/run-tests.sh` prints Phase 144 green with M1 to
  M11 at their pinned red sets, Phases 138 and 139 green, and the ledger row
  reads `built`.

## 5. Residue and links

- **Deliberately unbuilt:** the driver, the medium handles, the held frame, the
  read budget per link and the missed-beat count (`shrednet/SN7`, design
  `:333-363`); the idle frame and its reserved link id (`shrednet/SN10`); the
  forwarder's drop on `outbox-full` and its counter (`shrednet/SN19`);
  `time-mono` routed (`sys-face/SF4`); `nb-poll`'s cell defect
  (`memory-discipline/M16`); cover (`shrednet/SN45`), priority classes
  (`shrednet/SN46`), the packer (`shrednet/SN47`); a free link refused at
  route formation (`shrednet/SN27`, `shrednet/SN42`); a linear parcel in an
  outbox (`shrednet/SN7`, `checker-core/CK35`); refusing `k` outside 0..10 at
  construction (`enforcement/N54`'s kept constructors).
- **For homing:** a profile clause that sets a link's schedule or sizes; no
  `(profile …)` clause carries a value (`lib/surface/parse.chiral:822`). Its
  natural home is `SN7`'s design, which constructs links from the canonical
  defs; no row states it yet. The fence has no gate of its own; F1 exercises
  it for this module only.
- **Owed research:** the design's four items, §2's prior art.
- **Follow-on:** `pipeline-audit` at SPEC level on this file, then implement
  after `E342` and `E341` land.
- **Related:** [[arcs/parts/shrednet-SN9]], [[arcs/shrednet-arc]],
  [[banks/wire]], `E27`, `E42`, `E199`, `E208`, `E273`, `E341`, `E342`,
  `shrednet/SN7`, `shrednet/SN10`, `shrednet/SN19`, `sys-face/SF4`,
  `enforcement/N54`.
