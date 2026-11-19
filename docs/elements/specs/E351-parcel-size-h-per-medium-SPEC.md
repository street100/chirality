---
element: E351
slug: parcel-size-h-per-medium
title: "**Parcel size and H per medium: every sized shrednet type carries its medium's payload bytes and hop count as two erased I64 indices, and a …"
design: arcs/parts/shrednet-SN8.md
status: draft
updated: 2026-11-19
---

# E351 SPEC: **Parcel size and H per medium: every sized shrednet type carries its medium's payload bytes and hop count as two erased I64 indices, and a …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN8.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/payload.chiral` defines
  `Payload` (one constructor `payload (bytes Bytes)`) at `CryptoForm` then the
  pair `(n I64) (h I64)`, `payload-crypto-form`, `PayloadMade` (arms
  `payload-made`, `payload-wrong-length`, `payload-no-medium`), `medium-pair?`
  over the three rows `(2048, 8)`, `(1024, 8)`, `(256, 3)`, and `payload-make`,
  `Payload`'s one introduction, which tests the row first and the length
  second. Phase 151 (`tools/test/payload.sh`, a native judge
  `prog/gate-payload.chiral`) is green on rows M1 to M5 and L1 to L5, and each
  of the six mutants K1 to K5 and KC1 reads its pinned red set.
- **Chosen shape:** Shape B, two erased `I64` indices, the pair set closed by
  construction (design §5, `docs/arcs/parts/shrednet-SN8.md:230-239`;
  decisions 1, 2, 9, 13 and 14 at `:243-244`, `:251`, `:255-256`; the face at
  `:258-271`).
- **Non-goals:** no parcel, frame or codec (`shrednet/SN10`, `E354`); no
  medium arm or porttype handle (`shrednet/SN7`, `E357`); no census of literal
  pairs (design `:210-220`, refused); no ceremonial row (decision 3,
  `shrednet/SN22`); no crossing between two pairs on a route (decision 11,
  `shrednet/SN18`); no size classes (decision 12, `shrednet/SN36`); no content
  length inside the payload (decision 7, `shrednet/SN17`, `shrednet/SN47`); no
  kept constructor (decision 10, `enforcement/N54`); no compiler change, so no
  generation and no promotion.

## 2. What the code forces

Read 2026-11-19 at `0263142a` and re-checked at `7cd60dd9`. Every probe below
was compiled by the promoted `bin/chirality-bin` `efb42830` (2,150,776 B) over
a scratch overlay root holding Step 1's text and a copy of `E341`'s kind,
resolved by `chirality_blob_file "<overlay>:lib:prog"`, under
`tools/contain/contain.sh` at the 3072 MB cap; probe sources sit in this run's
scratchpad, outside the tree. **Measured, unpinned.**

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/protocol/shrednet/`, `E341`'s kind module `crypto-form.chiral` (`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-36`, Step 2 `:138-153`) | the directory and the kind exist (design §6 build order, `:354-355`) | neither exists at `7cd60dd9`; `E341` is SPEC audited and unbuilt, and its SPEC builds after `E342` (`:67`, Step 0 `:119-126`) | **constrains:** the build order is `E342`, then `E341`, then E351. Step 0 refuses to start unless both have landed |
| `E341`'s census over the new module (its §4, rows at `:257-270`) | every data under the directory takes `CryptoForm` first; the one constant is spelled `<part>-crypto-form` (catalog row) | Phase 138 reads a `param` finding for a data under `lib/protocol/shrednet/` whose first kind is not `CryptoForm`, and counts every `insecure` atom outside a `(def <name> CryptoForm insecure)` of exactly four items under that root | agrees: `Payload` and `PayloadMade` take `CryptoForm` first, and the module's one `insecure` is the four-item constant. The judge and every fixture spell no `insecure`; the judge sits under `prog/`, which that census walks |
| `E342`'s name check over the new module (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:18-25`, split rule `:216-219`, reserved lists `:148-162`) | the nine names of decision 14 free and passing (`:256`) | re-grepped at `7cd60dd9` over `lib/` and `prog/`: no definition site of `Payload`, `payload` (a constructor head nowhere; a field at `lib/protocol/http.chiral:551` and a `let` binder at `lib/protocol/vt-parser.chiral:116`, neither a subject), `PayloadMade`, `payload-made`, `payload-wrong-length`, `payload-no-medium`, `payload-make`, `payload-crypto-form` or `medium-pair?`. Components `payload`, `made`, `wrong`, `length`, `no`, `medium`, `make`, `crypto`, `form`, `pair` (the `?` splits off): none is a component word, no name is a bare word. The subject root is `lib/protocol/shrednet/`, so the names are subjects with no entry in the outside file | agrees. The build runs Phase 139 once beside Phase 151, which reads nine more subjects and no finding (its L2 pins no count) |
| the face, design `:258-269`; `and`, `or` at `lib/prelude/prelude.chiral:169`, `:172` | `medium-pair?` "the three rows, once", body elided | the probe's first body nested three `case`s, which spells `(true (=i h 8))` twice, so no single-line needle names one row. Written as `or` over three `and`s, each row is one line and occurs once | **constrains:** Step 1's text puts each row on its own line, the needles of K2 and K5 |
| `payload-make` over `(w n I64) (w h I64)`, design P10 (`:88`) | the row test first, then the length | measured over the Step 1 text: 2048, 1024 and 256 B made at their rows; `n - 1` and `n + 1` answer `payload-wrong-length` at each row; 2048 B at `(2048 3)` answers `payload-no-medium`; 256 B at `(2048 8)` answers `payload-wrong-length 256`; a pair read at run time, `(+ x 7)` at both seats with `x` reading 0, answers `payload-no-medium` | agrees. M1 to M5 pin these lines |
| `con-with-targs`, `lib/typing/kernel.chiral:1441-1449`; `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`) | the constructor stays callable until `N54` (decision 10, `:252`) | a generic def over `(0 n I64) (0 h I64)` building `(payload b)` builds at `(7 7)` and at `(2048 8)` alike (design Q1). `N54`'s row keeps both building a value and casing one open to the defining module | **constrains:** L5's twin builds at `(2048 8)` through that same def, so the refusal half differs from it only by the pair. The M fixture reads a made payload's bytes by casing `payload` open, as `E354`'s encode will from `parcel.chiral` (`docs/arcs/parts/shrednet-SN10.md:264-265`); both lose that read when `N54` lands (§5) |
| the kernel's literal conversion, `lib/typing/kernel.chiral:860` | a departing pair refused at every seat (P4, P5, P10) | `((v-lit-i n) (case b ((v-lit-i m) (=i n m)) (_ false)))`: two `I64` literals convert when equal. L1, L2 and L5's refusals rest on this line alone; L3's on `t-global` staying stuck (`:785`, `checker-core/CK64`), L4's on the refinement entailment | **constrains:** a kernel mutant KC1 at `:860`, built as a compiler over a scratch `lib/` the way `tools/test/refine-empty.sh:79-93` builds its four. Measured: the build takes 7 s at a 671 MB peak, the result differs from `bin/chirality-bin` at byte 3,040, and under it L1, L2 and L5's refusals compile and exit 42 while L3 and L4 still refuse |
| the design's gate, `:274-294` | K1 to K3 run; L1 to L5 refusals | K1 to K3 red only M rows; no L row reds under any of them | **constrains:** every L row carries an accept twin, its ELF exiting 42, and two module mutants join: K4 types the made value at `(2048 8)` whatever its pair (red L1 to L4), K5 sets the radio row's `h` to 8 (red M1, M2 and the radio twins). KC1 reds L5. §4 gives every red set |
| fixture names, `tools/test/arity.sh:39-44` | none named | three censuses grep `lib prog tools` for `^\((def\|data\|declare) <name>` | **constrains:** fixture names take `pyf-` (the data `PyfArm`), judge names `gpy-`; neither prefix has a site today |
| the fixture directory, `tools/test/user-refusal.sh:62` | `tools/test/samples/e<NN>/` (design `:279`) | Phase 44 reads `tools/test/samples/*.chiral` at the top level alone | agrees: `tools/test/samples/e351/` |
| the bounds census, `records/bounds-census.md:3-6` | none | every `str-sub` and `bslice` call in `lib/` and `prog/` carries a verdict | **constrains:** the module and the judge add none; the judge parses through `prelude/string`'s `str-split`, `str-trim`, `str-starts-with` |
| the registration witness, `prog/gate-registration.chiral:31-38` | none | G7 and G8: every judge named by a `judge_build` call or the one assignment it reads | **constrains:** one `JUDGE=` line (precedent `tools/test/user-refusal.sh:40`) |
| the compiler closure | a leaf (design §6 size, `:360-366`) | nothing the compiler imports reaches `protocol/shrednet/`; the judge imports no `typing/` or `protocol/` module | agrees: no generation is owed (`docs/definitions/working-discipline.md:23`, `:72`) |
| `tools/test/run-tests.sh` | one phase line, its number at SPEC time (design `:364-365`) | the working copy carries another lane's uncommitted hunks (2 insertions, 3 deletions at `7cd60dd9`); the last dispatch line at HEAD is `run_phase 147` (`route.sh`), before the `# ---- registration` block | **constrains:** the patch is cut against the index's copy, as `E342`'s SPEC places its line |
| the phase number | none | committed claims: 147 `E350` (built), 148 `E349`, 149 `E352` (`docs/elements/specs/E352-eval-crossing-SPEC.md:40`), 150 `E209` (`docs/elements/specs/E209-ledger-check-SPEC.md:30`). `Phase 151`, `phase 151` and `run_phase 151` occur nowhere under `docs/`, `records/`, `tools/`, `.planning/`, `prog/` or `lib/`, working tree included, at `7cd60dd9` | **constrains:** Phase 151, re-grepped at Step 0 |

**The probes.** Each fixture imports `prelude/prelude` and
`protocol/shrednet/payload` (the M fixture also `ports/ports`) and defines its
own `compile-main`. Readings on the base text, then the line each mutant moves:

| fixture | base | K1 | K2 | K3 | K4 | K5 | KC1 |
|---|---|---|---|---|---|---|---|
| `make` | 13 lines (§3 Step 2), exit 0 | the three `short` lines and `m4` read `made` | `m3 … made 2048` | `m3 … made 2048`, `m5 run-time made 7` | as base | `m1 256 3`, both `m2 256 3` lines read `no-medium` | as base |
| `l1r` | `load: type mismatch` | | | | runs, 42 | | runs, 42 |
| `l1a` | runs, 42 | | | | `load: type mismatch` | runs, 3 | |
| `l2r` | `load: type mismatch` | | | | | | runs, 42 |
| `l2a` | runs, 42 | | | | `load: type mismatch` | runs, 3 | |
| `l3r` | `load: type mismatch` | | | | | | |
| `l3a` | runs, 42 | | | | `load: type mismatch` | | |
| `l4r` | `load: cannot prove refinement` | | | | `load: type mismatch` | | |
| `l4a` | runs, 42 | | | | `load: type mismatch` | runs, 3 | |
| `l5r` | `load: type mismatch` | | | | | | runs, 42 |
| `l5a` | runs, 42 | | | | | | |

An empty cell reads as the base. Peak 30 MB over every fixture compile.

- **Constraints carried into §3:** the build after `E342` and `E341`; one row
  per line in `medium-pair?`; an accept twin per L row; K4, K5 and KC1 beside
  K1 to K3; L5's twin through the same generic def; `pyf-` and `gpy-`; no
  `str-sub` or `bslice`; the `JUDGE=` line; the index-cut phase commit;
  Phase 151.
- **Refusals:** none. Every target admits Shape B.

**Prior art.** The design's rows stand: Sphinx, HORNET and Loopix each hold one
packet geometry per network, the length a constant of the format (FD-53,
FD-117; design `:119-131`), and a network running two geometries with a
crossing rule stays owed research. This SPEC's own fork, gating a module by
refusal fixtures each beside an accept twin, with a rule-disable mutant per
refusal site, is FD-73's method (`records/findings.md:2818`): one negative
fixture per premise and one mutant that disables the rule the fixture leans
on. The tree's precedents are `E271`'s kernel mutants built in-phase
(`tools/test/refine-empty.sh:79-93`) and `E350`'s module mutants over a
scratch `lib/` (`tools/test/route.sh:76-95`). Queries run over
`records/findings.md` this stage: `mutation test`, `geometry`, `MTU`; the
first finds FD-73, the others nothing new.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check

- **Target:** none written.
- **Change:** at the build's HEAD confirm that `E342` and `E341` have landed:
  `prog/gate-name-check.chiral`, `tools/test/name-check.sh` and
  `tools/test/census/name-outside.chiral` tracked, and `run_phase 139` in
  `tools/test/run-tests.sh`; `lib/protocol/shrednet/crypto-form.chiral`
  tracked, holding `(data CryptoForm () (insecure))`, and `run_phase 138`.
  Either missing stops the run and returns to the session. Re-run §2's name
  grep (no definition site of the nine names, nor of a `pyf-` or `gpy-` name),
  confirm `lib/protocol/shrednet/payload.chiral`, `tools/test/samples/e351/`,
  `prog/gate-payload.chiral` and `tools/test/payload.sh` absent, and re-grep
  `Phase 151` and `run_phase 151`. Any hit stops the run.
- **Size:** none.

### Step 1: the module

- **Target:** `lib/protocol/shrednet/payload.chiral`, new.
- **Change:** this text, under a header comment naming this SPEC and the
  design, stating that the pair is the medium's payload bytes and hop count
  (`docs/banks/wire.md:249-253`), that a holder takes `(0 n I64) (0 h I64)`
  and spells a fixed pair as literals (decision 8), that `payload-make` is the
  one introduction, and decision 10's limit as §5 quotes it. The comment
  spells no needle of §4's table and no `insecure`.

  ```
  (import "prelude/prelude")
  (import "protocol/shrednet/crypto-form")

  (data Payload ((f CryptoForm) (n I64) (h I64))
    (payload (bytes Bytes)))

  (def payload-crypto-form CryptoForm insecure)

  (data PayloadMade ((f CryptoForm) (n I64) (h I64))
    (payload-made (p (Payload f n h)))
    (payload-wrong-length (len I64))
    (payload-no-medium))

  (def medium-pair? (-> I64 I64 Bool)
    (lam (n h)
      (or (and (=i n 2048) (=i h 8))
        (or (and (=i n 1024) (=i h 8))
          (and (=i n 256) (=i h 3))))))

  (def payload-make (-> (0 f CryptoForm) (w n I64) (w h I64) Bytes (PayloadMade f n h))
    (lam (f n h bs)
      (case (medium-pair? n h)
        (false payload-no-medium)
        (true
          (case (=i (blen bs) n)
            (false (payload-wrong-length (blen bs)))
            (true (payload-made (payload bs))))))))
  ```

  No `module` coordinate, as `E341`'s kind module carries none. Before and
  after: `chirality_blob_file lib:prog prog/compiler.prog` carries no
  `end-module "protocol/shrednet/payload"`.
- **Size:** S, about 45 lines.

### Step 2: the fixtures

- **Target:** `tools/test/samples/e351/`, eleven modules, each with a one-line
  header naming its row.
- **Change:** each imports `prelude/prelude` and `protocol/shrednet/payload`
  and defines its `compile-main`; `B` below is `(brepeat (str->bytes "a") k)`
  at the stated `k`, and an `rN` file's twin `aN` differs from it in the one
  place named.
  - `make.chiral` also imports `ports/ports`. `pyf-show` renders a
    `(PayloadMade payload-crypto-form n h)` at `(0 n I64) (0 h I64)` as
    `made <blen>` (casing `payload-made` then `payload`), `wrong-length <len>`
    or `no-medium`; `pyf-try` puts `<tag> <shown>` and a newline for one
    `payload-make` call. `compile-main` over `x` prints, in order:
    `m1 2048 8 made 2048`, `m1 1024 8 made 1024`, `m1 256 3 made 256`;
    `m2 2048 8 short wrong-length 2047`, `m2 2048 8 long wrong-length 2049`,
    the same pair for 1024 (1023, 1025) and 256 (255, 257);
    `m3 2048 3 no-medium` (2048 B); `m4 2048 8 at 256 wrong-length 256`;
    `m5 run-time no-medium`, the call `(payload-make payload-crypto-form (+ x 7) (+ x 7) B)`
    at `k` `(+ x 7)`; and `end`. Exit 0, asserting nothing.
  - `l1r.chiral`: `pyf-hold` at `(-> (Payload payload-crypto-form 2048 8) I64)`
    answering 42, handed the `payload-made` value of `payload-make` at
    `256 3` with `k` 256; the other arms answer 2 and 3. `l1a.chiral`: the
    holder at `256 3`.
  - `l2r.chiral`: `(data PyfArm ((f CryptoForm)) (pyf-arm-bus (p (Payload f 2048 8))) (pyf-arm-radio (p (Payload f 256 3))))`;
    `pyf-field` cases a `(PyfArm payload-crypto-form)` and hands the radio
    arm's field to `pyf-hold` at `2048 8`; `compile-main` wraps the made
    `256 3` payload in `pyf-arm-radio`. `l2a.chiral`: `pyf-hold` at `256 3`.
  - `l3r.chiral`: `(def pyf-tether-n I64 1024)`, `pyf-hold` at
    `(Payload payload-crypto-form pyf-tether-n 8)`, handed the made `1024 8`
    payload with `k` 1024. `l3a.chiral`: the holder at the literal `1024 8`.
  - `l4r.chiral`: `pyf-slot` at
    `(-> (0 n I64) (0 h I64) (Payload payload-crypto-form n h) (refine I64 (>= 0) (< h)) I64)`
    answering `(+ i 40)`, called `(pyf-slot 256 3 p 3)` on the made `256 3`
    payload. `l4a.chiral`: index 2.
  - `l5r.chiral`: `pyf-mk` at `(-> (0 n I64) (0 h I64) Bytes (Payload payload-crypto-form n h))`
    building `(payload b)`, and `(pyf-hold (pyf-mk 7 7 (str->bytes "abc")))`
    with `pyf-hold` at `2048 8`. `l5a.chiral`: `(pyf-mk 2048 8 …)`.
- **Size:** S, about 140 lines.

### Step 3: the judge

- **Target:** `prog/gate-payload.chiral`, new.
- **Change:** a raw entry module, entry `gate-payload-main`, importing
  `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`,
  `runtime/proc`, `evidence/expect`, `evidence/gate-judge`; no `typing/` or
  `protocol/` module, no `extern`, `porttype`, `str-sub`, `bslice` or
  `insecure`. Names prefixed `gpy-`. Its header lists inputs, rows and mutants
  as `prog/gate-refine-empty.chiral:1-35` does. Inputs on stdin: `cc <path>`;
  `scratch <dir>`; `set base <dir>`; `mut <K> <dir>` per module mutant;
  `mutc KC1 <compiler> <base-src> <mut-src>`; `mode full`. A set directory
  holds one `<fixture>.blob` per Step 2 module and `payload.chiral`, the
  module source it was resolved over. Each blob compiles as a child,
  `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <elf>`, through
  `gj-run-argv` under a 60 s deadline (`prog/gate-refine-empty.chiral:23-25`,
  on `tools/test/dep-seat.sh:29-30`'s `cc`); an emitted ELF runs as a child.
  A refusal half reads: exit non-zero, no non-empty ELF, the last non-empty
  stderr line exactly its message. An accept half reads: a non-empty ELF that
  exits 42 with stderr empty. Rows over one set and one compiler:
  - **M1 to M5** read `make`'s run, which must exit 0 with stderr empty and
    stdout exactly the thirteen lines of Step 2 in order through `end`; else
    every M row is red. **M1** the three `m1` lines; **M2** the six `m2`
    lines; **M3** the `m3` line; **M4** the `m4` line; **M5** the `m5` line,
    each equal to its pinned text.
  - **L1** `l1r` refused `load: type mismatch`, `l1a` accepted. **L2** `l2r`
    refused `load: type mismatch`, `l2a` accepted. **L3** `l3r` refused
    `load: type mismatch`, `l3a` accepted. **L4** `l4r` refused
    `load: cannot prove refinement`, `l4a` accepted. **L5** `l5r` refused
    `load: type mismatch`, `l5a` accepted.

  The base set under `cc` must read every row ok. Under `mode full` each `mut`
  set is first checked to hold a `payload.chiral` differing from the base
  set's, and `mutc` to name a compiler differing from `cc` and a `mut-src`
  differing from `base-src`; an unapplied mutant reads red. Each is judged by
  the same row functions (KC1 over the base set with its compiler) and its
  whole red set compared with §4's table; a mismatch prints each red row's
  observation. Tally through `gj-tally`; the judge exits 0 only when every row
  is ok and every red set matches.
- **Size:** M, about 230 lines.

### Step 4: the front end

- **Target:** `tools/test/payload.sh`, new.
- **Change:** the body of `tools/test/route.sh`, judging nothing. `CC` from
  `CHIRALITY_COMPILE`, else `bin/chirality-bin`; `judge.sh` sourced;
  `JUDGE="$REPO/prog/gate-payload.chiral"` on one line. A `set_of LIB DIR SRC`
  helper resolves the eleven fixtures with `chirality_blob_file "<lib>:$REPO/prog"`
  into `DIR` and copies `SRC` beside them as `payload.chiral`; the base set
  resolves over `$REPO/lib`. `mutant LABEL NEEDLE REPL` copies `lib/` to a
  scratch directory (refusing a symlink), applies the edit to
  `protocol/shrednet/payload.chiral` with `route.sh`'s `edit` (refused unless
  the needle matches once and the file changed; a refused edit hands in the
  base source so the judge reads that mutant red), and resolves its set. KC1
  copies `lib/` likewise, applies its edit to `typing/kernel.chiral`, builds a
  compiler from `prog/compiler.prog` over that copy with `$CC`, as
  `tools/test/refine-empty.sh:79-93`, and hands `mutc KC1` its compiler and
  the kernel source before and after. The judge is built with
  `judge_build "$JUDGE" gate-payload-main` and run last under
  `ulimit -s unlimited`. No `timeout` and no stderr file: every deadline is the
  judge's (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 110 lines.

### Step 5: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** `run_phase 151 "parcel size and H per medium: a payload made only at its pair (E351)" payload.sh`
  as the last dispatch line before the `# ---- registration` block, found by
  name. The patch is cut against the index's copy
  (`git show :tools/test/run-tests.sh`) and staged by `git apply --cached`,
  the line also added to the working copy, so no other lane's hunk enters it.
  A commit with no pathspec takes the whole index, so it runs only when
  `git diff --cached --name-only` lists this step's paths alone; otherwise
  through a scratch index, `E342`'s procedure.
- **Size:** S, one line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule
> in [[working-discipline]]: build-new, test, promote, generations from the
> same blob until two consecutive agree, a non-empty check before every `cmp`,
> a stop at `C4`. A comment-only edit counts. Steps 1 and 3 add leaves outside
> the compiler closure, which Step 1's closure check confirms; the promoted
> binary compiles them and nothing is promoted (`docs/definitions/working-discipline.md:23`,
> `:72`). KC1's compiler is a scratch build inside the phase, never promoted.
> With no promotion the build takes no promotion lock on `bin/chirality-bin`
> and holds no place in the order of compiler builds. It still changes `lib/`,
> `prog/` and `tools/` and runs the suite, so it runs as the one gate stage
> live (`docs/decisions/decision-dispatch-cadence.md:55-59`).

## 4. Conformance gate

- **Baseline:** no sized shrednet type, maker or table exists; Phase 151 is
  absent.
- **Expected:** Phase 151 prints M1 to M5 and L1 to L5 ok on the base set, and
  each mutant's red set as pinned. Measured by this run's probe over the Step 1
  text and Step 2 fixtures (§2):

  | mutant | edit (needle, then replacement) | breaks | red set |
  |---|---|---|---|
  | K1 | `(=i (blen bs) n)` → `(<=i (blen bs) n)` | a short payload is made | M2, M4 |
  | K2 | `(and (=i n 2048) (=i h 8))` → `(and (=i n 2048) (or (=i h 8) (=i h 3)))` | the table admits `(2048, 3)` | M3 |
  | K3 | `(case (medium-pair? n h)` → `(case true` | the maker skips the row test | M3, M5 |
  | K4 | `(payload-made (p (Payload f n h)))` → `(payload-made (p (Payload f 2048 8)))` | the made value leaves its own pair | L1, L2, L3, L4 |
  | K5 | `(and (=i n 256) (=i h 3))` → `(and (=i n 256) (=i h 8))` | the radio row's `h`: `H` not per medium | M1, M2, L1, L2, L4 |
  | KC1 | `lib/typing/kernel.chiral:860`, `((v-lit-i n)    (case b ((v-lit-i m) (=i n m)) (_ false)))` → `((v-lit-i n)    (case b ((v-lit-i m) true) (_ false)))` | any two `I64` literals convert | L1, L2, L5 |

  K1 to K5 edit `lib/protocol/shrednet/payload.chiral` in a scratch `lib/`;
  KC1 is a compiler built over a scratch `lib/` with that one kernel edit.
- **Named phase:** Phase 151, `tools/test/payload.sh`, judge
  `prog/gate-payload.chiral`.
- **Mutant:** the six above, each run on every run of the phase. Every row is
  red under at least one: M1 under K5, M2 under K1 and K5, M3 under K2 and K3,
  M4 under K1, M5 under K3, L1 to L4 under K4, L5 under KC1. Two refusal halves
  have no mutant of their own here. L3's is `checker-core/CK64`'s open rule,
  globals never unfolding in conversion (`lib/typing/kernel.chiral:785`): it is
  gated and unproven under `records/author-calls.md:549`, and `CK64`'s build
  re-pins it, since `l3r` then loads. L4's is the kernel's refinement
  entailment, red under K4 only because the earlier argument mismatch changes
  its line; that refusal's own mutants are the kernel phases'
  (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:383-384`).
- **Build state:** no generation and no promotion; `git status --short bin/`
  empty at the commit. Phases 138 and 139 run once beside Phase 151 and read
  no finding with the new module among their subjects.
- **Done when:** `tools/test/run-tests.sh` prints Phase 151 green with M1 to
  M5 and L1 to L5 ok and K1 to K5 and KC1 each at its pinned red set, Phases
  138 and 139 are green on the same tree, and the build state above holds.

## 5. Residue and links

- **The named limit, the design's decision 10 as it stands**
  (`docs/arcs/parts/shrednet-SN8.md:252`): *"the constructor called directly,
  at any length and any pair (P3, Q1 to Q6) | DEFERRED(`enforcement/N54`) |
  the hold `E341` waits on for `secure` (`docs/arcs/parts/shrednet-SN1.md:257`);
  until then the maker is the module's one introduction by convention,
  `SN10`'s encode re-checks length and pair, and a value at an outside pair
  converts with no row seat (P4), so no medium carries one"*. L5 reads the
  last clause; nothing in this build closes the first.
- **Deliberately unbuilt:** the ceremonial row, `shrednet/SN22` (decision 3);
  a crossing between two pairs on a route, `shrednet/SN18` (decision 11); size
  classes, `shrednet/SN36` (decision 12); a content length inside the payload,
  `shrednet/SN17` and `shrednet/SN47` (decision 7); the parcel, frame and
  codec, `E354`, and the medium arms and any porttype handle, `E357`; the
  unfolding of an index constant, `checker-core/CK64`, which re-pins L3.
- **For the session, from this run:**
  1. `Payload` has no reader. Its consumers read the bytes by casing `payload`
     open: this gate's M fixture, and `E354`'s encode from `parcel.chiral`
     (`docs/arcs/parts/shrednet-SN10.md:264-265`). `enforcement/N54`'s row
     keeps casing open to the defining module as well as building
     (`docs/arcs/enforcement-arc.md:608`), so when it lands every reader
     outside `payload.chiral` is refused unless the module exports a reader or
     `N54` keeps casing open within the directory. `N54`'s open questions (2)
     and (3) cover it; the question belongs to `enforcement/N54` and its
     consumer `shrednet/SN10`.
  2. The ledger row (`docs/elements/ledger.md:604`) reads "run mutants K1 to
     K3"; this SPEC runs six, K4, K5 and KC1 added by §2. The row is restated
     at implement.
  3. Build order: `E342`, then `E341`, then E351.
- **Owed research:** a mix or mesh network running more than one packet
  geometry, and its crossing rule (design `:127-131`), unpinned.
- **Follow-on:** `pipeline-audit` at SPEC level on this file; implement after
  `E342` and `E341` land; then `E354` and `E357`, which name this element.
- **Related:** [[arcs/parts/shrednet-SN8]], [[arcs/parts/shrednet-SN10]],
  [[arcs/parts/shrednet-SN41]], [[arcs/shrednet-arc]], [[banks/wire]],
  `E208`, `E259`, `E271`, `E341`, `E342`, `E350`, `E354`, `E357`,
  `checker-core/CK64`, `enforcement/N54`, [[working-discipline]].
