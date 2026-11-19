---
element: E341
slug: security-index-every-shrednet-values
title: "**The security index: every shrednet value's type says whether its reserved crypto is applied**"
design: arcs/parts/shrednet-SN1.md
status: audited
updated: 2026-11-18
---

# E341 SPEC: **The security index: every shrednet value's type says whether its reserved crypto is applied**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN1.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**Re-run, 2026-11-18.** The first run stopped at `status: blocked`: its probes
S1 to S3 built `(Parcel secure)` from a seat's expected type, which the
design's census of `secure` positions left uncounted. The design was revisited
AMEND (`records/shrednet.md` SN-03): the kind has the one constructor
`insecure`, a type naming `secure` fails to load, and no census of `secure`
positions exists. `secure` joins the kind in `shrednet/SN44`. This file is
written to the amended design and keeps the first run's §2 constraints that
still apply.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/crypto-form.chiral` holds
  `(data CryptoForm () (insecure))`. A program naming `secure` at a
  `CryptoForm` index fails `load: unknown name secure`, S1 to S3 among them.
  Phase 138 judges three counts over `lib/` and `prog/` natively: every data
  under `lib/protocol/shrednet/` takes `CryptoForm` as its first parameter;
  the tree holds one `(data CryptoForm …)`, at the kind's path, whose
  constructor list is `insecure` alone; every `insecure` atom outside an index
  constant's body is a listed residue site. Each reads zero today. The phase
  also runs the load rows R1 to R3, A1 and A2, and the mutant K1 that adds
  `(secure)` to the kind turns it red.
- **Chosen shape:** Shape A, a closed data kind with producer-owned index
  constants spelled `<part>-crypto-form` and one index per part
  (`docs/arcs/parts/shrednet-SN1.md:172`, §5 questions 1, 2, 5, 6, 12 at
  `:253`, `:254`, `:257`, `:258`, `:264`).
- **Non-goals:** `secure` and requirement 5's seat fixture (`shrednet/SN44`,
  after `enforcement/N54`). The kernel unfolding an index constant
  (`checker-core/CK64`). Kept constructors (`enforcement/N54`). Which payloads
  require `secure` (`SN2`). Which constant each shrednet type takes (`SN7`,
  `SN10`, `SN16`, `SN21`, `SN23`, `SN24`, `SN25`, `SN40`). No census of
  `secure` positions. No `lib/typing/` change.

## 2. What the code forces

Read at `e744b7af`. Probes ran on `bin/chirality-bin` `e6a7a6cb`
(2,118,008 B) through `bin/chirality run`, which runs contained. The SPEC
audit re-read every citation at `a1cc5c80` and re-ran every probe below, with
S2 and S3 under both kinds and A1 and A2 under K1's kind, on the promoted
`6b355a06` (2,122,104 B): each reading the same.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/typing/kernel.chiral:1441-1455`, `con-with-targs`; `lib/surface/surface.chiral:207-219`, `resolve` | a type naming `secure` fails at name lookup, whatever position it sits in (design Q5, `:257`) | a constructor still takes its index from the expected type unchecked (`:1445-1448`), but with one constructor the only index a type can name is `insecure`. Re-probed: H1c's `(the (Parcel secure) (parcel 7))` is `load: unknown name secure` under the one-constructor kind and runs, exit 7, under the two-constructor kind | agrees. The first run's refusal is closed by the kind |
| the kind module, `lib/protocol/shrednet/crypto-form.chiral` (new) | about 15 lines: `(data CryptoForm () (insecure))` | `lib/protocol/` holds no `shrednet/` directory, and no `.chiral`, `.prog` or `.port` form under `lib/` or `prog/` holds the atom `insecure` or `secure`, re-grepped at `e744b7af`. A module with no import loads (`lib/lowering/mach/slot-width.chiral`) | agrees: the module holds its header and the one form, no import |
| `MAP.md:127`, the `lib/` tree block | one line for the directory (Q10, `:262`) | a subdirectory line is indented under its parent, as `lowering/`'s `upper/` (`MAP.md:118`) | agrees |
| `CryptoForm`'s own declaration, under the census | every data under the shrednet directory carries a `CryptoForm` parameter, and every `insecure` outside a constant's body is counted | the kind is itself a data in that directory with no parameter, and its constructor list spells `insecure` | **constrains:** the census exempts exactly one form, `(data CryptoForm …)` at `<root>crypto-form.chiral`, matched by path and name together, from the parameter count and the `insecure` count. A fixture moves the declaration to another path and must read red, and a judge mutant matching by name alone turns that fixture red |
| the parameter rule: design Q8 (`:260`), the catalog row (`docs/elements/catalog.md:772`), Shape A's form (`:172`) | Q8 reads "at least one `CryptoForm` parameter"; the catalog row and Shape A put it first, a composite taking one per part | the two readings differ only for a data whose `CryptoForm` parameter is not its first | **constrains:** the rule is the catalog row's, first parameter `CryptoForm`, which satisfies Q8. A fixture with `CryptoForm` second must read red. The walker prints every parameter's kind in order and the judge applies the first-position rule, so the rule sits in the judge, where a mutant can widen it; a walker printing the first kind alone would leave no judge rule to mutate (`build-params` takes each parameter as `(P kind)`, `lib/surface/parse.chiral:579-593`) |
| the gate's form: design §6, *"leaves verdicts to bash"*; `prog/shape-census.prog:11-14` | a walker that asserts nothing, plus a shell gate on `tools/test/closure-linear.sh`'s pattern | every gate is chirality and every gate row owes a run mutant (`records/author-calls.md:545`, `:546`, `:549`). A judge is a raw `.chiral` entry module holding no `extern` (`:698`), built with the promoted binary by `tools/test/judge.sh:51-58`'s `judge_build` on `E208`'s floor (`lib/evidence/gate-judge.chiral`) | **constrains:** the walker stays in `prog/shape-census.prog` and prints facts. The verdict is `prog/gate-crypto-form.chiral`, entry `gate-crypto-form-main`, run last by the front end `tools/test/crypto-form.sh`, which builds and judges nothing itself. Deadlines are the judge's, through `gj-run` and `gj-run-argv` (`lib/evidence/gate-judge.chiral:163-168`) |
| the residue: [[decisions/decision-census-gates]] `:32-46`; `lib/evidence/gate-judge.chiral:296-349` | an empty residue file (design §6) | the floor holds `GjEntry` (`site`, `why`, `owner`) and `gj-residue`, which returns unlisted, stale and no-reason or no-owner findings. A native judge's declared data is a `.chiral` module under `tools/test/census/`, the root `judge_blob` adds (`tools/test/judge.sh:45-47`; precedent `tools/test/census/gate-reach.chiral:1-30`, whose sites are files). `read-all-forms` returns each top-level form with the byte offset where the reader began it, before trivia (`FormPos`, `lib/surface/sexp.chiral:34-35`, `:276-284`); an atom inside a form carries no position. `gj-residue` matches sites to entries as sets (`gj-listed`, `gj-found`, `lib/evidence/gate-judge.chiral:304-318`), so one entry absorbs every site sharing its key. A form's name alone is shared by a `declare` and its `def`, and by every `insecure` inside one form | **constrains:** the residue is `tools/test/census/crypto-form.chiral`, list `crypto-form-entries`, empty. A site's key is `<path>:<head>:<name>:<i>`: the top-level form's head and name, and `<i>` the site's 1-based ordinal among the `insecure` atoms of that file's forms with that head and name, in walk order. Each site has its own key, so a second literal in a listed form is an unlisted site, and the key survives an unrelated edit above it. The ruling's `file:line` names a site's line, which the reader cannot give an atom; the walker prints the line of the site's form, and every site finding and the view carry `<path>:<line>` beside the key |
| the view and the reading: [[decisions/decision-census-gates]] `:47-50`; `records/census-readings.md:9-21` | none named | the ruling prints a tree of blocking items on failure and the full tree with each node's change since the last dated reading on a pass. Only a witness writes the readings file, under `--record`; the precedent is `prog/gate-registration.chiral:1047`, `:1191`, `:1234-1252` for `CR-reach` | **constrains:** the judge prints that view and reads the last `CR-crypto-form-<n>` row. `crypto-form.sh --record` appends `CR-crypto-form-1` on the first green run. A plain run writes nothing |
| the walk's file set | Q5 and Q12 count the whole tree | crossings live in `.port` files, nine under `lib/` and `prog/`; `tools/test/shape-census.sh:194` hands the walker `.chiral`, `.port` and `.prog` | **constrains:** the walk takes all three kinds, from `git ls-files lib prog` |
| `prog/shape-census.prog`, shared with `E342` | the census adds the kind's constructor list and one name, and no arrow polarity (design §6) | `E342` adds one register row, `SC-name-site`, its collector `name-site-hits` in `form-hits` (`:419-429`) and its id in `register-ids` (`:467-472`); `shape-census.sh`'s R1 compares register ids as a set, and R5 requires every `SC-` id cited under `docs/` or `records/` to be a register row (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md` §2). `shape-census.sh:161` reads only `pred SC-` lines | **constrains:** E341 touches neither `form-hits` nor `register-ids`. Its section is called once from `parsed` (`:571-577`) and prints lines prefixed `cf`, which no reading parses and which carry no `SC-` id, so R1, R5 and `docs/definitions/shape-census.md` are left alone. The one region both elements edit is the header's output block (`:31-37`), and E341's lines go in after whatever `E342` landed there. **Build order:** `E342` first; E341 rebuilds on the HEAD that holds `SC-name-site`. The walker is a leaf outside the compiler closure (`:16-18`), so neither build owes a compiler generation |
| `shape-census.sh:360-362`, mutant M6 | none | M6's needle is the text `((af-err m p) (note-skip path m a))`, on `parsed`'s line `:574`. Its `sed` edit is refused only when it leaves the file unchanged (`sub`, `:136-141`), so a moved or reworded needle reads as a stale pattern, and a second copy on another line would be mutated with it | **constrains:** the hook goes into `parsed`'s `af-ok` arm alone, the `af-err` line stays byte-identical, and no second copy of the needle enters the file |
| the bounds census, `records/bounds-census.md:3-8` | none | every `str-sub` and `bslice` call in `lib/` and `prog/` carries a committed verdict | **constrains:** no new `str-sub` or `bslice` call. A path prefix is `str-starts-with` (`lib/prelude/string.chiral:15`) |
| `E342`'s name check over the new module | `SN41` ruled the names (Q9) | `E342`'s phase judges every name defined under `lib/protocol/shrednet/` against every other top-level site and the reserved words. `CryptoForm`, `insecure` and `crypto-form` have no second site, and no component is reserved (`docs/arcs/parts/shrednet-SN41.md` §5 Q7). E341's fixtures sit under `tools/test/samples/`, which that walk does not read | agrees |
| `tools/test/run-tests.sh`, the phase | none named | `run_phase` lines reach 122 in HEAD and in the working copy. SPECs claim 135 (`E338`), 136 (`E339`), 137 (`E340`) and 139 (`E342`). Nothing else names 138, re-grepped over `docs/elements/specs/` at `e744b7af` and over `docs/`, `records/` and `tools/` at `a1cc5c80`, where `E343` and `E344`, scaffolded since, claim no phase. The working copy carries another lane's uncommitted hunks in this file | **constrains:** Phase 138, re-grepped before the line lands, committed as its one hunk by `git apply --cached` and a commit with no pathspec |
| the load rows' compiler | none named | `tools/test/dep-seat.sh:29-30` hands its judge `cc`, `$CHIRALITY_COMPILE` or else `bin/chirality-bin`, and the judge runs each compile as a child under a deadline (`prog/gate-dep-seat.chiral:20-24`) | **constrains:** the same `cc` line and the same child form |
| `lib/lowering/compile-front.chiral:71-79`, `E243`'s kind map | a one-constructor kind and a constant at an index lower | unchanged. Re-probed: A2, V1's whole pattern over the one-constructor kind, runs, exit 5 (H1a) | agrees |
| `lib/memory/buf.chiral:87`, explicit erased arguments | holders name the constant | unchanged. A1, a generic consumer handed the constant, runs, exit 6 | agrees |

**The probes, this run.** Each file starts with
`(import "prelude/prelude")`, the kind, and
`(data Parcel ((l CryptoForm)) (parcel (n I64)))`.

| # | kind | added | result |
|---|---|---|---|
| H1c' | `(insecure)` | `need : (=> (Parcel secure) I64)`; main `(need (the (Parcel secure) (parcel 7)))` | `load: unknown name secure` |
| K1-R1d | `(insecure) (secure)` | the same | runs, exit 7 |
| K1-R1a | `(insecure) (secure)` | `need`; main `(need (parcel 3))`, S1 | runs, exit 3 |
| K1-R2 | `(insecure) (secure)` | `(data Other () (secure))` after the kind, then S1 | `load: secure checked against a different data type`, as under the one-constructor kind (H1d) |
| K1-R3 | `(insecure) (secure)` | `(def k CryptoForm insecure)`, `hold : (=> (Parcel k) I64)`; main `(hold (the (Parcel insecure) (parcel 3)))` | `load: type mismatch`, as H1e |
| A1 | `(insecure)` | `k`, generic `mk` and `relay : (=> (0 l CryptoForm) (Parcel l) I64)`; main `(relay k (mk k 6))` | runs, exit 6 |
| A2 | `(insecure)` | V1: `k`, `mk`, `hold`, `hear : (=> I64 (Parcel k))`; main `(+ (hold (hear 3)) (hold (mk k 2)))` | runs, exit 5 |

S2 and S3 under the two-constructor kind ran exit 4 and exit 5 in the first
run, and fail `load: unknown name secure` under the one-constructor kind
(design §2 H1b); the audit re-ran both under each kind with the same
readings. A1 and A2 under the two-constructor kind still run, exit 6 and 5.
K1's red set below rests on these readings.

- **Constraints carried into §3:** the one exemption by path and name, with
  its fixture and mutant. The first-parameter rule, in the judge. The native
  judge, its front end and its `.chiral` residue file, keyed
  `<path>:<head>:<name>:<i>`, with each site's form line in its finding and
  the view. The view and the
  `CR-crypto-form` reading under `--record`. The walk over `.chiral`, `.port`
  and `.prog`. The hook in `parsed`'s `af-ok` arm with the `cf` prefix and M6's
  needle untouched; the build after `E342`. No new `str-sub` or `bslice`. The
  same `cc` and child form as `E277`. Phase 138 as one hunk.
- **Refusals:** none. Each constraint keeps the amended design's shape.

**Prior art.** The design's rows stand: FD-72 (`records/findings.md:2742`)
lands this kind of fact as a type index, FD-65 (`:2114`) is the subsumption
this kernel departs from, and FD-64 (`:2037`) keeps code from branching on the
index. Queries run over `records/findings.md` this stage: `Russo`, `Sec s a`,
`export list`; none matches. No published system closes introduction by
withholding the high constructor until privacy exists; the nearest is
Haskell 2010's export list, `N54`'s, unpinned there. **Owed research,
unpinned:** Russo, Claessen and Hughes's `Sec` library (Haskell 2008), read
for where it closes introduction of a high value, as the design owes.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base

- **Target:** none written.
- **Change:** confirm HEAD holds `E342`'s walker row (`"SC-name-site"` in
  `register-ids`, `prog/shape-census.prog`) and re-grep `run_phase 138` and
  `Phase 138` over `docs/`, `records/`, `.planning/` and `tools/`. If `E342`
  has not landed, stop and report; E341 does not build on an older walker.
- **Size:** S, no file.

### Step 1: measure the walker's cost

- **Target:** none written. `prog/shape-census.prog` at HEAD, built as
  `tools/test/shape-census.sh:145-152` builds it, run over the live list.
- **Change:** one run under `tools/contain/contain.sh` at the fixed 3072 MB
  cap, recording peak memory, wall clock and output bytes. Repeat after step 3.
  The new section visits every atom of every form once; stop and report if the
  second run's peak passes twice the first or nears the cap.
- **Size:** S, no file.

### Step 2: the kind module and its `MAP.md` line

- **Target:** `lib/protocol/shrednet/crypto-form.chiral`, new; `MAP.md`, one
  line after `:127`.
- **Change:** the module holds a header and one form,
  `(data CryptoForm () (insecure))`, no import. The header states: the kind of
  the security index (E341, design `docs/arcs/parts/shrednet-SN1.md`); every
  data under this directory takes it as its first parameter; `secure` joins in
  `shrednet/SN44` after `enforcement/N54`, and until then a type naming
  `secure` fails to load; a holder names its producer's `<part>-crypto-form`
  constant, never the literal; a constant is the four-item
  `(def <part>-crypto-form CryptoForm insecure)` in this directory, and any
  other spelling of it counts as a site of Phase 138's census. `MAP.md` gains
  `    shrednet/  the shrednet types, each indexed by CryptoForm (E341)` under
  `protocol/`. A leaf: nothing in the compiler closure imports it.
- **Size:** S, about 15 lines plus one.

### Step 3: the walker section (`E201`'s file, one commit)

- **Target:** `prog/shape-census.prog`: a new section before `parsed`
  (`:571`), `parsed`'s `af-ok` arm, and the header's output block (`:31-37`).
- **Change:** `cf-file (=> Str Str (List FormPos) Unit)`, over a file's path,
  body and forms, prints for each form, in order:
  - `cf data <path> <dname> <kinds>` for every `data` form, `<kinds>` the kind
    of every parameter in order, comma-joined, each the parameter's second
    element when it is a symbol and `?` otherwise, and `-` when the form has no
    parameter (the parameter list is `(sx-nth 2 …)`);
  - `cf kind <path> <arms>` for every `(data CryptoForm …)`, `<arms>` each arm
    as `<head>/<field count>`, comma-joined, from `arm-heads (data-arms form)`
    (`:145-150`) and each arm's item count less one;
  - `cf insecure <path> <line> <head> <name> <shape>` for every symbol atom
    `insecure` anywhere inside the form, descending every list, in reading
    order. `<line>` is the 1-based line of the form's first byte: the
    `FormPos` offset is where the reader began, before trivia, so the walker
    applies the reader's own `skip-trivia` (`lib/surface/sexp.chiral:89`) to it
    and counts the newline bytes before that point with `bget`, carried from
    one form to the next over the file's ascending offsets. `<head>` and
    `<name>` are the top-level form's (`sx-head`, `form-name`, `:100-101`), and
    `<shape>` `const` when the form is exactly `(def <name> CryptoForm insecure)`
    (four items, the third the symbol `CryptoForm`, the fourth the symbol
    `insecure`), else `body`.
  Each line is `put` as it is found; nothing is accumulated. `parsed`'s
  `af-ok` arm becomes `(do (cf-file path body fs) (take-hits …))`, its body
  otherwise unchanged; the `af-err` line is not touched (M6). The header's
  output block gains the three `cf` lines and one sentence: they are E341's
  facts, judged by `prog/gate-crypto-form.chiral`, and no reading. No
  `str-sub` or `bslice`.
- **Size:** M, about 70 lines. A leaf: built and run, no generation.
  `shape-census.sh` run by hand after it shows R1 to R6 as before.

### Step 4: the residue module

- **Target:** `tools/test/census/crypto-form.chiral`, new.
- **Change:** on `tools/test/census/gate-reach.chiral`'s pattern: a header
  naming its importer (`prog/gate-crypto-form.chiral`), the three counts, the
  site key `<path>:<head>:<name>:<i>` and why it is not `file:line` (§2),
  what blocks (an unlisted site, a stale entry,
  an entry with no reason or no owner) and the owners a future entry may name
  (`checker-core/CK64` for a holder that names the literal, `shrednet/SN44`
  for the kind); `(import "prelude/prelude")`, `(import "evidence/gate-judge")`,
  and `(def crypto-form-entries (List GjEntry) (the (List GjEntry) nil))`.
- **Size:** S, about 25 lines.

### Step 5: the fixtures

- **Target:** `tools/test/samples/e341/`, new.
- **Change:** modules of 5 to 20 lines, each a cut clean of every other check
  so a red row reds for its own finding.
  - Census fixtures, walked by the walker, never compiled. `subj/` is the
    fixture root: `subj/crypto-form.chiral` the kind as in step 2;
    `subj/c1.chiral` `(data Frame () (frame (n I64)))`; `subj/c2.chiral`
    `(data Frame ((n I64) (l CryptoForm)) (frame (m I64)))`; `subj/p1.chiral`
    `(data Parcel ((l CryptoForm)) (parcel (n I64)))`,
    `(def parcel-crypto-form CryptoForm insecure)`, a producer returning
    `(Parcel parcel-crypto-form)` and a consumer generic in `(0 l CryptoForm)`;
    `subj/p2.chiral` a composite `(data Link ((lp CryptoForm) (lr CryptoForm)) (link (n I64)))`.
    `other/c3.chiral` `(def hold (=> (Parcel insecure) I64) (lam (p) 0))`;
    `other/c9.chiral` `(def x-crypto-form CryptoForm insecure)`;
    `other/c10.chiral` a comment on line 1, a blank line 2, and on line 3
    `(def hold2 (=> (Parcel insecure) (Parcel insecure)) (lam (p) p))`;
    `other/dup.chiral` a second `(data CryptoForm () (insecure))`.
    `kind2/crypto-form.chiral` `(data CryptoForm () (insecure) (secure))`.
    `move/other.chiral` `(data CryptoForm () (insecure))`, with no
    `move/crypto-form.chiral`. Every census fixture other than `c10.chiral`
    holds its forms from line 1 with no header comment, so each site's form
    line is pinned, and `c10.chiral` alone moves it.
  - Load fixtures under `load/`, each importing `prelude/prelude` and
    `protocol/shrednet/crypto-form`, declaring `Parcel` as §2's prelude does,
    and holding its own `compile-main`: R1a S1, R1b S2, R1c S3, R1d H1c'
    (§2's probes and the first run's S2, S3); R2 H1d; R3 H1e; A1 and A2 as §2.
  - `mut/`: K1 and the judge and walker mutants of §4 as `.old`/`.new` needle
    pairs on `tools/test/samples/e314/mut/`'s pattern.
- **Size:** M, about 200 lines over twenty-odd files.

### Step 6: the judge

- **Target:** `prog/gate-crypto-form.chiral`, new.
- **Change:** a raw entry module importing `prelude/prelude`, `prelude/list`,
  `prelude/string`, `ports/ports`, `runtime/proc`, `evidence/expect`,
  `evidence/gate-judge` and `crypto-form` (the residue); no `extern`, no
  `porttype`, no `str-sub`, no `bslice`. Names prefixed `gcf-`. Its header
  lists its input lines, rows and mutants as `prog/gate-dep-seat.chiral:1-60`
  does. Inputs on stdin: `walker <elf>`, `cc <path>`, `scratch <dir>`,
  `samples <dir>` (the census fixture tree, `tools/test/samples/e341`),
  `live <list>`, `walk <row> <root> <list>` per census fixture,
  `rx<TAB><row><TAB><site><TAB><why><TAB><owner>` per fixture residue entry,
  tab-separated so an empty field and a `why` with spaces survive,
  `fx <row> <blob>` per load fixture, `repo <path>`, `readings <path>`,
  `mode full`, `mut <M> <kind> <args…>` per mutant, and `record yes`,
  `date <d>`, `commit <c>` under `--record`.
  - **One walk** runs the walker as a child through `gj-run-argv`, with
    `/bin/sh -c 'cd "$0" && ulimit -s unlimited && "$1" <"$2" >"$3"' <tree>
    <walker> <list> <out>`: `<tree>` is `repo` for a live walk and `samples`
    for a fixture walk, so each list's relative paths resolve; the shell opens
    the list, since a `gj-run` child inherits the judge's stdin already read to
    EOF (`prog/gate-closure-linear.chiral:23-27`); and the stack is unlimited
    as `shape-census.sh`'s own run gives it (`tools/test/shape-census.sh:155-158`).
    The judge reads the output with `gj-read-path`. A walk requires exit 0 and
    a `census` line with `skipped=0`.
  - **The verdict over one walk, at root `R`**, the kind path `K` being
    `R` followed by `crypto-form.chiral`. Findings, each printed as one line:
    `param <path> <dname>` for every `cf data` whose path starts with `R` and
    whose `<kinds>` does not begin with `CryptoForm` (its first comma-separated
    item), except `CryptoForm` at `K`; `kind` when the walk holds other than
    one `cf kind` line, or that line's path is not `K`, or its arms are not
    exactly `insecure/0`; and the residue findings of `gj-residue` over the
    sites against the module's entries (live) or the row's `rx` entries
    (fixtures). The sites are every `cf insecure` line except `data CryptoForm`
    at `K` and except shape `const` under `R`, each keyed
    `<path>:<head>:<name>:<i>`, `<i>` counted by the judge over the walk's
    lines in order per path, head and name. An unlisted finding reads
    `unlisted <key> <path>:<line>`; the stale, no-reason and no-owner
    findings read `stale <key>`, `unreasoned <key>`, `unowned <key>`.
  - **Rows.** **L1** the live walk at root `lib/protocol/shrednet/` exits 0,
    reads `skipped=0`, and holds `cf data lib/protocol/shrednet/crypto-form.chiral CryptoForm -`,
    which shows the walk read the kind module whatever its arms.
    **L2** the live walk has no finding; it prints the view, the tree of
    blocking items on failure, and on a pass the full tree of counted files
    with each node's change since the last `CR-crypto-form-<n>` row (first
    reading: none), a site's leaf reading `<path>:<line>` and its key.
    **C1** `param subj/c1.chiral Frame`. **C2** `param subj/c2.chiral Frame`.
    **C3** `unlisted other/c3.chiral:def:hold:1 other/c3.chiral:1`. **C3b**
    C3's walk with that key listed, no finding. **C4** P1's walk with an `rx`
    entry `other/gone.chiral:def:hold:1`, `stale other/gone.chiral:def:hold:1`.
    **C5** C3's walk with the key listed and an empty owner,
    `unowned other/c3.chiral:def:hold:1`. **C6** root `kind2/`, `kind`.
    **C7** root `subj/` with `other/dup.chiral`, `kind` and
    `unlisted other/dup.chiral:data:CryptoForm:1 other/dup.chiral:1`. **C8**
    root `move/`, `kind`, `param move/other.chiral CryptoForm` and
    `unlisted move/other.chiral:data:CryptoForm:1 move/other.chiral:1`.
    **C9** `unlisted other/c9.chiral:def:x-crypto-form:1 other/c9.chiral:1`.
    **C10** `other/c10.chiral` with an `rx` entry
    `other/c10.chiral:def:hold2:1`, `unlisted other/c10.chiral:def:hold2:2 other/c10.chiral:3`:
    the second literal in a listed form is its own site, at its form's line.
    **P1**, **P2** no finding. Every census fixture walk is rooted at `subj/`
    and lists `subj/crypto-form.chiral` first, then its row's files, unless
    its root is `kind2/` or `move/`, which list that directory's one file; each
    row's finding set is pinned whole.
    **R1a to R1d** refused, first `load:` line `load: unknown name secure`.
    **R2** refused, `load: secure checked against a different data type`.
    **R3** refused, `load: type mismatch`. **A1**, **A2** compile, the ELF run
    through `gj-run` exits 6 and 5. Each compile is a child under a 60 s
    deadline, as `prog/gate-dep-seat.chiral:20-24`, its output removed unread
    for an R row.
  - **Under `mode full`**, each mutant of §4 runs over the rows its kind
    reaches, its source first checked to differ from the base, and its whole
    red set compared with the pin. Tally through `gj-tally`.
  - **Under `record yes`**, after a green tally, the judge appends
    `CR-crypto-form-<n+1>` to `readings` and retires the previous row, as
    `prog/gate-registration.chiral:1191` does; `measured:` reads
    `subjects=<n> constants=<n> sites=<n> listed=<n>` and then every counted
    file as `<path>=<data>d<const>k<sites>s`.
- **Size:** L, about 400 lines. A leaf, built by `judge_build`.

### Step 7: the front end, the phase line and the first reading

- **Target:** `tools/test/crypto-form.sh`, new; `tools/test/run-tests.sh`, one
  line; `records/census-readings.md`, one row written by the witness.
- **Change:** the front end sources `tools/test/judge.sh`, refuses to run when
  the walker source, the kind module, the residue module or a fixture is
  missing, builds the walker from `prog/shape-census.prog` as
  `shape-census.sh:145-152` does, writes the live list (`git ls-files lib prog`,
  the three extensions) and one list per census row, resolves each load
  fixture's blob under `lib:prog`, and builds the mutants: K1 over a scratch
  tree holding copies of `lib/` and `prog/` with the kind edited, its load
  blobs resolved there and its live walk run with that tree as working
  directory so every path reads as in the live walk; J1 to J6 from scratch
  copies of the judge through `judge_build`; W1 and W2 from scratch copies of
  the walker. Each edit is refused unless its needle occurs once and the file
  changed. It builds the base judge and runs it last with the lines of step 6;
  `--record` adds the three record lines. `run-tests.sh` gains
  `run_phase 138 "the security index (E341)" crypto-form.sh`, committed as
  that one hunk (§2). After the phase is green, one run of
  `bash tools/test/crypto-form.sh --record` writes `CR-crypto-form-1`, its own
  commit.
- **Size:** M, about 150 lines plus one, and one witness-written row.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule
> in [[working-discipline]]: build-new, test, promote, generations from the
> same blob until two consecutive agree, a non-empty check before every `cmp`,
> a stop at `C4`. A comment-only edit counts. Steps 2, 3 and 6 touch only
> leaves outside the compiler closure: the kind module and the judge are
> imported by nothing the compiler reaches, and the walker states it
> (`prog/shape-census.prog:16-18`). They are built and run and owe no
> generation (`docs/definitions/working-discipline.md:23`, `:72`).
> `prog/gate-registration.chiral`'s C1 and C2 check the judge's closure against
> the compiler's on every suite run.

## 4. Conformance gate

- **Baseline:** no `CryptoForm` and no shrednet directory exist; Phase 138,
  `tools/test/crypto-form.sh` and `prog/gate-crypto-form.chiral` do not exist.
  `shape-census.sh` is held out of the suite (`:3`).
- **Expected:** Phase 138 reads L1, L2, C1 to C10, C3b, P1, P2, R1a to R1d,
  R2, R3, A1, A2 and the nine mutants ok. On the live tree the subject set is the
  kind alone: zero shrednet data besides it, zero constants, zero sites, zero
  entries. `shape-census.sh` run by hand prints its readings unchanged.
- **Named phase:** Phase 138, `tools/test/crypto-form.sh`.
- **Mutants, each run:**

  | # | edit | breaks | red set pinned |
  |---|---|---|---|
  | K1 | the kind module gains `(secure)` (the tree, scratch copy) | `secure` exists before `N54`; S1 to S3 build it (§2 K1 probes) | L2, R1a, R1b, R1c, R1d |
  | J1 | the parameter rule accepts `CryptoForm` at any position | a data whose first index is another kind passes | C2 |
  | J2 | the index-constant exemption drops its root condition | a constant outside the shrednet directory hides a literal | C9 |
  | J3 | the kind rule accepts any arm list holding `insecure/0` | a second constructor passes | C6 |
  | J4 | the kind's exemption matches the name alone | a `CryptoForm` declared elsewhere escapes the parameter and `insecure` counts | C7, C8 |
  | J5 | stale findings are dropped before the verdict | a fixed site's entry rots in the residue | C4 |
  | J6 | the site ordinal reads 1 for every site | a second literal in a listed form shares the listed key and passes | C10 |
  | W1 | the walker's atom walk stops at a form's top-level items | a literal inside a signature or an arm is never seen | C3, C3b, C5, C7, C8, C10 |
  | W2 | the walker's form line reads 1 for every form | a finding and the view point at the wrong line | C10 |

  R2, R3, A1 and A2 hold under K1 (§2 K1-R2, K1-R3, and A1 and A2 re-run
  under the two-constructor kind), and L1 reads the kind's `cf data` line,
  which K1 leaves alone; a red outside a pin is a finding
  to report, never a re-pin without a reason written beside it.
- **Done when:** `tools/test/run-tests.sh` prints Phase 138 green with all
  nine mutants at their pinned red sets, and `records/census-readings.md`
  holds `CR-crypto-form-1` written by `crypto-form.sh --record`.

## 5. Residue and links

- **Deliberately unbuilt:** `secure`, with requirement 5's seat fixture (the
  first run's S0, `insecure` refused at a `secure` seat), in
  `shrednet/SN44` after `enforcement/N54`. When it lands, R1a to R1d become
  accept or refuse rows by the producing-module rule, and the kind row's pin
  moves to `insecure/0,secure/0`. The unfolding stays `checker-core/CK64`'s;
  when it lands R3 loads, and C3's census count is what holds a literal
  holder (design Q12, `:264`), so `CK64`'s build re-pins R3. Kept constructors
  stay `enforcement/N54`'s. `secure` payloads stay `SN2`'s.
- **The design's named residue, unchanged:** a module can mint an index of its
  own by `(declare x CryptoForm)` with no def or `(def x CryptoForm x)`, which
  loads and converts with no constructor (design §2 H3, H4); SN-03 records
  that it holds nothing open and that a `declare` with no def accepted at
  check is owned by no row. This census does not count it.
- **Owed outside this run:** the `Sec` research of §2.
- **Follow-on:** `pipeline-audit` at SPEC level on this file, then implement
  after `E342` lands. Each shrednet type row (`SN7`, `SN10`, `SN16`, `SN21`,
  `SN23`, `SN24`, `SN25`, `SN40`) adds its data under the parameter rule and
  its constant under the `const` shape.
- **Related:** [[arcs/parts/shrednet-SN1]], [[arcs/parts/shrednet-SN41]],
  [[arcs/shrednet-arc]], [[decisions/decision-census-gates]], `E201`, `E208`,
  `E212`, `E243`, `E277`, `E342`, `checker-core/CK64`, `enforcement/N54`,
  `shrednet/SN44`.
