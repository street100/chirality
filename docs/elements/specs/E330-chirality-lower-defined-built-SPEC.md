---
element: E330
slug: chirality-lower-defined-built
title: **Chirality lower defined as built**
design: arcs/parts/lowering-and-emit-LE51.md
status: draft
updated: 2026-11-18
---

# E330 SPEC: **Chirality lower defined as built**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE51.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**The names this SPEC applies.** Two author rulings of 2026-11-18 reached this
run through the session. The first re-rules the level names as chirality
upper, chirality lower and chirality raw: `tal` becomes `lower`, `upper` is
untouched, and the lowering pass's `Low*`/`low-*` identifiers stay. The second
reads: *"raw goes to hardware level and we need to fix our wording for that
part. Those conflicting examples are from me calling all chirality on the non
specialized filetypes raw i believe"*. So chirality raw names only the future
instruction level on specialized hardware, and the tree's older use of "raw"
for plain `.chiral` chirality is reworded in this sweep: "chirality upper"
where the level is meant, "the s-expression surface" where the notation is
meant. `records/author-calls.md:61` already carries the session's dated note
for the second. `records/author-calls.md:782` still reads high, low, raw, and
so do the catalog cell, the ledger cell and the design's §8; §5 lists them.
The slug `pack.py` derived from the catalog title read `low`; this file is
renamed to `lower`, so `pack.py E330` will not find it by slug until the
catalog title moves.

Measured at HEAD `3a4add90` (`bbdb7fdb` touches only the lock), 2026-11-18.
The working copy's uncommitted `tools/test/run-tests.sh` edit and the
untracked `prog/gate-peel-index.chiral`, `tools/test/peel-index.sh`,
`tools/test/samples/e243/` and `prog/demo/passman-min` belong to another
session; none of them carries either stem.

## 1. Deliverable

- **After this runs:** chirality's lowest authored level has one definition,
  `docs/definitions/lower.md`, titled "Chirality lower", that states the level
  as built; the name `tal` is gone from every live surface (directory
  `lib/lowering/lower/`, type stem `Lower`, function stem `lower-`, altitude
  keyword `(alt lower)`); "raw" in the live tree names only the hardware
  level; and the compiler converges at `C1 == C2` on every promotion.
- **Chosen shape:** Shape A for the definition and Shape N2 for the name
  (design §5, `docs/arcs/parts/lowering-and-emit-LE51.md:346-352`), under the
  re-ruled spelling. `tal-spec.md` is superseded in place with no line moved
  (design §4 Shape A, `:280-294`).
- **Non-goals:** `upper` and `lib/lowering/upper/` stay as they are. The
  lowering pass's `LowBind`, `Lowdef`, `LowRes`, `LowE`, `lowbind`, `lowdef`,
  `le-ok`, `le-skip` (`lib/lowering/upper/lower.chiral:30-131`, 27 matching
  lines) stay. `metal` and the raw level itself are `chirality-machine/CM24`'s.
  `records/`, `docs/arcs/parts/`, `docs/elements/`, the retired
  `docs/examples/` tier and `.planning/` stay as written. Adopting `ck-prog`
  (`enforcement/N8`), the evaluator's coverage (`enforcement/N35`, E218), the
  golden call (`chirality-machine/CM1`), the gate texts and pins (question 8,
  `enforcement/N8`) and the neutral form's fate stay out.

## 2. What the code forces

### Scope classes

| class | trees | `tal` | "raw" in the old sense |
|---|---|---|---|
| code | `lib/`, `prog/`, `tools/`, `bin/` | swept whole | reworded whole |
| live docs | `docs/definitions`, `decisions`, `banks`, `modules`, `goals`, `implementation`, `benchmarks`, `translations`, `MAP.md`, `README.md`, `CLAUDE.md`, `.claude/` | paths swept whole; prose swept outside dated blocks | reworded whole, verbatim author quotes excepted |
| arc files | `docs/arcs/*-arc.md` | paths and prose swept outside dated blocks | reworded whole, quotes excepted |
| history | `records/`, `docs/arcs/parts/`, `docs/elements/`, `docs/examples/` | stays | stays |
| agent tier | `.planning/` | stays, counted | stays, counted |

A **dated block** is the rule ledger-lint already uses for history
(`tools/ledger-lint/ledger-lint.py:1600-1640`): a table row, or else a
blank-line paragraph, that carries a `20YY-MM-DD` date or a retirement word.
A `tal` hit there is a measurement taken at a commit and keeps its text. A
"raw" hit carries no measurement: it is a wording the author named as his
own error, so it is reworded in dated cells as well.

### The `tal` footprint at HEAD

Counted with one stem pattern,
`(?<![A-Za-z])[Nn]?(?:tal|Tal|TAL)(?![a-z])|(?<![A-Za-z])n?tal(?=ty|sig|term)`,
over `git ls-tree HEAD`, chirality files split into code, string and comment
by `;` and `"`. Two hits are other words (`TALLIED` at
`tools/test/run-tests.sh:208`, `TALLY` in one `lib/` comment).

| what | count |
|---|---|
| import lines into `lowering/tal/` | **56 lines in 40 files**: `lib/` 30 in 21, `prog/` 17 in 11, `tools/` 9 in 8 (seven fixtures under `tools/test/samples/`, two in `tools/test/tal-check.sh:163-164`). The design's 58 in 41 counted `tools/test/pretty.sh:564`, a grep needle |
| stem tokens in `lib/` | 517 in 45 files: 244 code, 37 string (30 of them import keys), 235 comment |
| stem tokens in `prog/` | 183 in 56 files: 49 code, 36 string, 98 comment |
| stem tokens in `tools/` | 176 in 46 files; 33 of the files name the path `lowering/tal` |
| distinct code identifiers with the stem | `TalTy` (`ssa.chiral:22`), `NTalTy` (`lib/lowering/lowspec.chiral:30`), `TalSig` and its constructor `talsig` (`ssa.chiral:48`), `TalTerm` (`ssa.chiral:41`), `ntalty->talty`, `ntalty->talty-list` (`compile-back.chiral:24-31`), `term->ntalty`, `term->ntalty-list`, `term->ntalty-targs` (`compile-front.chiral:87-111`), `tal-ty=?` (`check.chiral:62`), `tal-eval` (`eval.chiral:130`), `tal-spec` (`spec.chiral:125`), `alt-tal` (`lib/typing/kernel.chiral:116`), `ship-tal` (`prog/climb.manifest:35`), the coordinate `lowering/tal/target-linux` and the keyword `tal` (`target-linux.manifest:18`) |
| the compiler closure | 11 of the 14 modules under `lowering/tal/` are in `prog/compiler.prog`'s blob; `check`, `eval` and `spec` are outside it. Closure labels that change: the five level labels above (`ntalty->talty` to `term->ntalty-targs`) and the four act labels below |
| live docs | 78 files, 694 lowercase stem tokens, 378 of them in 66 files outside dated blocks, and 39 uppercase `TAL`. 217 lines in 46 files cite a `lowering/tal` path; `docs/definitions/status-ledger.md` holds 18, which check A reads as evidence paths (`ledger-lint.py:163-188`). `tal-spec` appears on 15 live lines |
| arc files | 454 tokens, 218 of them (164 lines) in 24 files outside dated blocks; the most in `custody-executes-arc.md` 22, `sys-face-arc.md` 19, `chirality-machine-arc.md` 19, `enforcement-arc.md` 18 |
| history and agent tier | `docs/arcs/parts/` and `docs/elements/` about 3,300 tokens, `docs/examples` 77 files, `records/` 36 files and 929 tokens, `.planning/` 159 files. 1,754 doc lines, 383 `records/` lines and 107 `.planning/` lines cite a `lowering/tal` path |
| file names with the stem | `lib/lowering/tal/`, `tools/test/tal-check.sh`, `prog/demo/_tal.chiral` (one line, no reader), `docs/definitions/tal-spec.md`, `docs/decisions/decision-tal-word-top.md` (cited on 10 lines in 6 files), two retired examples |

### The "raw" footprint at HEAD

The coordinator's candidate list holds 134 lines from a loose grep. A second
pass with the needle below over the code, live-doc and arc-file classes found
94 lines. 34 of the list's lines fall in those classes (30 rewordings, 4 that
stay); the other 100 are history, records, the agent tier or other senses.
58 in-scope rewordings were missing from the list: the 24 code comments and 34
doc lines in phrasings the loose grep did not reach. The needle,
case-insensitive:

```
\braw `?\.(chiral|port)\b|`\.chiral`,? (is )?raw\b|\.chiral is raw\b|\braw s-expressions?\b|\b(translates?|translated|translation|parsed|lowers?|lowered|shown as|notation over|language above|producing|construction in) (in)?(to )?raw\b|names raw as|\braw (layer|reader|datum|syntax|source|core|form list|parts|module|entry module|split|shapes|side|cleanup)\b|\| raw file \||\*\*raw\*\* s|relation to raw|\braw (stays|is the golden)|\bis raw and|\bit raw\.|surface raw\b|kind of raw|chirality raw|\braw,? under the hood|whether raw is|runs raw|level of raw|makes `\.port` raw|raw-layer|one raw file
```

| class | needle lines | disposition |
|---|---|---|
| code | 24 | reword (comments only) |
| arc files | 47 | 46 reword; `chirality-machine-arc.md:246` is the hardware level, stays |
| live docs | 23 | 18 reword; 5 stay (below) |
| `docs/arcs/parts/` | 54 | history, stays |
| `docs/elements/` | 54 (this SPEC among them) | history, stays |
| `docs/examples/` | 1 | history, stays |
| `records/` | 25 | stays; the session's notes sit beside the quotes (`author-calls.md:61`, `:543`) |
| `.planning/` | 29 | agent tier: counted, outside the gate |

**Classification of the 134 candidate lines** (numbered as the list numbers them):

| list lines | file:line | sense | disposition |
|---|---|---|---|
| 1 | `docs/definitions/axis-altitude.md:27` | the hardware level | stays |
| 2 | `docs/definitions/bug-classes.md:442` | notation | reword |
| 3, 4 | `docs/elements/catalog.md:358` (raw `nb-sys-mremap`), `:726` (raw byte) | other | stays |
| 5, 6, 7, 17, 18 | `E104` SPEC `:171` (raw mode), `E127` `:152` (raw-fused), `E31` `:136`, `E299` `:56` (raw NUL), `E295` `:94` (raw byte count) | other | stays |
| 8 to 16 | `E221` SPEC `:82`, `:97`; `E220` `:98`, `:113`; `E219` `:92`, `:111`; `E208` `:190`, `:293`; `E248` `:27` | notation | history, stays |
| 19, 20, 21, 23, 24 | `docs/decisions/decision-pin-digest.md:28`, `:94`; `decision-program-kinds.md:51`, `:121`; `decision-child-run-deadline.md:146` | notation (`:121`'s "raw core" is the level) | reword |
| 22 | `decision-program-kinds.md:52` | verbatim author quote | stays |
| 25, 26 | `docs/arcs/substrate-floor-arc.md:189`, `:388` (raw `nb-sys-mremap`) | other | stays |
| 27 | `docs/arcs/crypto-primitives-arc.md:354` (tuned raw syntax) | notation | reword |
| 28 to 48 | `surface-syntax-arc.md:127`, `:128`, `:145`, `:190`, `:192`, `:193`, `:194`, `:198`, `:275`, `:276`, `:332`, `:359`, `:360`; `file-types-arc.md:125`, `:166`, `:215`, `:216`, `:219`, `:221`, `:265`, `:293` | notation | reword |
| 49 | `docs/arcs/chirality-machine-arc.md:246` | the hardware level | stays |
| 50, 51 | `docs/arcs/enforcement-arc.md:600`, `:849` | notation | reword |
| 52 to 85, except 69, 75, 81 to 84 | `docs/arcs/parts/` designs: `enforcement-N46:313`, `N10:279`, `surface-syntax-SY6:303`, `crypto-primitives-K38:103`, `K16:75`, `:169`, `enforcement-N35:372`, `K59:283`, `K61:283`, `K62:300`, `K54:74`, `K56:138`, `:187`, `:215`, `:293`, `K58:259`, `:541`, `K57:164`, `:317`, `K15:80`, `:174`, `:281`, `K24:51`, `:65`, `:156`, `:208`, `:234`, `enforcement-N72:290` | notation | history, stays |
| 69, 75, 81 to 84 | `crypto-primitives-K6:634` (raw hashes), `checker-core-CK36:112` (raw copies), `CK53:57`, `:297`, `:312`, `:347` (raw bytes and newlines) | other | stays |
| 86 | `docs/goals/coding-agent.md:77` (raw lexemes) | other | stays |
| 87 to 92 | `records/surface-syntax.md:20`, `records/file-types.md:103`, `records/enforcement-arc.md:488`, `:585`, `:589`, `:598` | notation | records, stays |
| 93 to 102 | `records/author-calls.md:57`, `:61`, `:92`, `:543`, `:554`, `:561`, `:562`, `:563`, `:626`, `:700` | notation (`:61`'s quote is the level) | records, stays; verbatim quotes at `:61`, `:543` get the session's notes |
| 103 | `records/author-calls.md:782` | the hardware level | stays |
| 104, 105 to 108, 110 | `records/lenses/problems.md:2533`; `records/findings.md:757`, `:2542`, `:2659`, `:3085`, `:5393` (pin origin `raw`) | other | stays |
| 109 | `records/findings.md:3782` | notation | records, stays |
| 111 to 119, 121 to 123, 125 to 133 | `.planning/FILE-KIND-STRUCTURES.md:393` (the level), `:411` (quote), `:422`, `:423`, `:427`, `:429` to `:432`; `DISPATCH-QUEUE.md:242`, `:248`, `:801`; `FORM-INVENTORY.md:17`; `SYNTAX-REWORK.md:381`, `:389` (quote), `:392`, `:394`, `:435`, `:446`; `E208-UNBLOCK-ROADMAP.md:141`, `:232` | notation, except as marked | agent tier, counted |
| 120, 124, 134 | `.planning/LANGUAGE-INVENTORY.md:325` (raw lexemes), `USER-LAYER-GAP.md:543` (raw prose blocks), `archive/audit/family-4-substrate.md:287` (raw pointer words) | other | stays |

**In-scope rewordings missing from the list, all notation:** `MAP.md:15`;
`docs/definitions/status-ledger.md:204`; `decision-program-kinds.md:55`, `:56`,
`:76`, `:78`, `:113`, `:119`, `:124`, `:137`, `:157`, `:162`;
`file-types-arc.md:131`, `:264`, `:266`, `:279`, `:280`, `:295`, `:305`;
`surface-syntax-arc.md:148`, `:161`, `:162`, `:164`, `:201`, `:274`, `:299`,
`:317`; `enforcement-arc.md:530`, `:815`, `:817`, `:850`, `:853`, `:855`;
`crypto-primitives-arc.md:1344`; and the 24 code lines:
`lib/evidence/pin-text.chiral:6`; "A raw entry module" in the headers of 20
gate judges, `prog/gate-closure-dispatch.chiral:3`, `gate-closure-linear:3`,
`gate-dep-seat:3`, `gate-guard-audit:2`, `gate-let-escape:3`,
`gate-linear-record:3`, `gate-open-ro:3`, `gate-pin:3`, `gate-positivity:3`,
`gate-refine-bits:3`, `gate-refine-seat:3`, `gate-registration:3`,
`gate-run-bounded:3`, `gate-run-cgroup:3`, `gate-shamir:2`,
`gate-shamir-refresh:3`, `gate-stuck-case:3`, `gate-test-floor:3`,
`gate-transparent:3`, `gate-user-refusal:3`; `prog/zero-subject.chiral:2`;
`tools/test/judge.sh:6`; `tools/test/samples/e208_floor_judge.chiral:2`.

**In-scope lines that stay**, the allow-list's "raw" half:
`axis-altitude.md:27` and `chirality-machine-arc.md:246` (the hardware level),
`decision-program-kinds.md:52`, `:133` (verbatim author quotes),
`docs/definitions/train-of-thought.md:79`, `:81` (the local-AI model's raw
layer, a third sense). Other senses in scope (raw bytes, raw mode, raw fds,
raw counts in `testing-floors.md:120-133`, raw pins in `docs/translations/`,
`reflect-raw`, raw descriptors, raw `mmap`) do not match the needle.

### Emitted bytes

**Measured: the committed compiler's bytes carry `tal` in three strings, all
from `lib/surface/parse.chiral`, and in no label.** `strings bin/chirality-bin`
finds the literal `"tal"` (`parse.chiral:1238`), the grammar message
(`:1210`) and the altitude refusal (`:1217`). It finds no def name
(`ncore->core`, `compile-fn` and `erase-fn` each 0 hits) and no module key
(`lowering/` 0 hits), so labels and the `(end-module "<key>")` markers do not
reach the binary. Programs that import `check` or `eval` carry four more
literals: `"prim: no tal signature"` (`check.chiral:255`), `"call: unknown tal
function"` (`check.chiral:259`, `eval.chiral:174`), `"non-exhaustive tal
case"` (`check.chiral:327`). No emitted string carries the old sense of
"raw"; the 24 code lines are comments.

The emitter and the loader match no `tal` string: no non-import literal in
`lib/` names a `lowering/tal` key, and the blob's 30 `"lowering/tal/..."`
strings are import keys and extent markers. So the rename changes compiler
data and leaves the code generator alone, and each promotion converges at
`C1 == C2` (`docs/definitions/working-discipline.md:35-41`). `C1` may differ
from the committed binary (the parser's strings and arms change) or equal it
(a step that renames only labels); either is a correct build.

### Collisions, in three groups

**Group 1: identifiers that become ambiguous.** The level owns the `lower-`
prefix and the `Lower` type stem. No code identifier starts with `Lower`
today. Four start with `lower-`, and every one names the pass's act:

| identifier | where | disposition |
|---|---|---|
| `lower-def` | `lib/lowering/upper/lower.chiral:97-98`, closure | `lowering-def` |
| `lower-all` | `lower.chiral:103-105`, comments `:8`, `:96`, closure | `lowering-all` |
| `lower-pool` | `lib/lowering/compile-back.chiral:259-275`, `:442`, comments `:246`, `:256`, `:358`, closure; comment `prog/e259-region-buffer.prog:6` | `lowering-pool` |
| `lower-defs` | `compile-back.chiral:277-279`, `:349`, comment `:338`, closure; comments `prog/optimizer-census.prog:5`, `:150-151`, `tools/test/opt-census.sh:82` | `lowering-defs` |
| `lowerable-prim?` | `compile-back.chiral:289-290` | stays: it does not start with `lower-` |
| `eff-lower` (module key `lowering/upper/eff-lower`), `str-lower`, `su-lower-go`, `str-lower-go` (`lib/prelude/string.chiral:103-116`), `cls-lower` (`lib/text/matcher.chiral:33`), `doms-lower?`, `types-lower?` (`lower.chiral:72-79`), `seam-lowered?` (`erase.chiral:236`), `ur-lower?` (`lib/evidence/user-refusal.chiral:78`), `g-lower`, `p-lower1`, `rr-lower`, `g1-lower`, `e259-lower` (`prog/e259-region-buffer.prog:121`) | mid-name | stay |
| `LowBind`, `Lowdef`, `LowRes`, `LowE` and constructors | `lower.chiral:30-131` | stay: `Low` and `Lower` are distinct stems |

No new name collides with an existing label: `lowering-def`, `lowering-all`,
`lowering-pool`, `lowering-defs`, `LowerTy`, `NLowerTy`, `LowerSig`,
`lowersig`, `LowerTerm`, `nlowerty->lowerty`, `term->nlowerty`, `lower-ty=?`,
`lower-eval`, `lower-spec`, `alt-lower` and `ship-lower` have zero hits in
`lib/`, `prog/` and `tools/` at HEAD. Two readings stay close: `lower-spec`
(the spec entries) beside the module `lowering/lowspec` (the neutral
"lowerable spec" ADT, `lowspec.chiral:2`), and the checker message
"non-exhaustive tal case", which reads as "lowercase" under a bare
substitution. Step 5 rephrases the four messages.

**`lib/lowering/upper/lower.chiral` keeps its name.** It is the drop from upper
to lower, and its name is the act. Module keys are root-relative paths
(`MAP.md`), so `lowering/upper/lower` and `lowering/lower/ssa` are distinct keys
in distinct directories, and the directory says which altitude a file sits
at. The `lower-` rule protects the flat label space ([[banks/module]] §5,
`docs/banks/module.md:434-445`), where a bare `lower-def` would read as the
level's; a module key is outside that space. Renaming it would move one
import (`compile-back.chiral:15`) and its readers in 361 doc lines across 132
files, most of them dated citations, for no gain in the label space.

**Group 2: strings a gate greps.** No `run_phase` name carries the stem:
`tools/test/run-tests.sh` at HEAD names `tal-check.sh` only in comments
(`:361`, `:366`), and `tal-check.sh` and `opt-census.sh` are unregistered.
The directory move breaks these registered phases unless their files move
with it:

| phase | file and line | what it greps or names |
|---|---|---|
| 13 | `tools/test/diag.sh:260`, `:281-284` | `keep lib/lowering/tal/check.chiral`; `grep -RIl 'import "lowering/tal/check"'`. **Left stale, `:281` counts zero and reports `ok` on nothing** |
| 18 | `tools/test/pretty.sh:564-565`; fixture `tools/test/samples/e181_pretty.prog:40` | `grep -q '^(import "lowering/tal/erase")'` |
| 26 | `tools/test/capture-fields.sh:241` | mutant text `term->ntalty-targs` |
| 33 | `tools/test/span-over.sh:137-138`, `:557-665` | six mutants over `lib/lowering/tal/bytes.chiral` and `erase.chiral` |
| 37 | `tools/test/extern-honesty.sh:152-168` | paths into `bytes`, `erase`, `target-linux.manifest` |
| 56, 59, 95, 100 | `zero-contract.sh:45`, `run-cgroup.sh:76`, `open-ro.sh:49`, `run-bounded.sh:48` | `SYS=lowering/tal/sys.chiral` |
| 61 | `region-buffer.sh:49`, `:54` | `bytes`, `check` |
| 65 | `n-ary-return.sh:45`, `:125-130` | mutants MN4 to MN9 keyed by path |
| 71 | `i64-str.sh:48` | `bytes` |
| 79 | `op-agree.sh:45`; fixture `samples/e284/op-probe.prog:26-78` | `erase`; `NTalTy` |
| 90 | `transparent.sh:46` | `erase` |
| 116 | `guard-audit.sh:144`; `samples/e314/mut/M23.old`, `M23.new` (`:10`, `:13`); `tools/bounds-census/census.tsv:35-47`, `verdicts.tsv:5-12` | mutant M23 over `eval.chiral` quotes `"call: unknown tal function"` and `tal-eval`; census rows keyed by path and line, read by `prog/gate-guard-audit.chiral` |
| registration witness | `prog/gate-registration.chiral:699`, `:701`, `:861`; `tools/test/census/gate-reach.chiral:66` | the name `tal-check.sh` in the list of unregistered scripts |
| unregistered | `tools/test/tal-check.sh` (`:163-164`, `:357` `W_EXH="reject: non-exhaustive tal case"`, `:397`, which has the same vacuous shape as `diag.sh:281`); `tools/test/opt-census.sh:128`, `:148` `WANT_MSG="call: unknown tal function"`, `:282` | paths and emitted messages |

Phases 25, 27, 28, 29, 30, 32 and 14 carry the stem in comments only
(`apply-word.sh`, `defunc-blame.sh`, `apply-spine.sh`, `encoding.sh`,
`recording.sh`, `mul-widen.sh`, `doc.sh`). The "raw" rewording touches gate
files in comments only: the 20 judge headers, `judge.sh:6` and the Phase 41
fixture `e208_floor_judge.chiral:2`. No gate greps the word.

**Group 3: labels embedded in emitted bytes.** None, measured above. The three
parser strings and the four checker and evaluator messages are the whole of
the emitted `tal`.

### Targets against the design

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/surface/parse.chiral:1235-1240`, `lib/typing/kernel.chiral:116` | the sweep is a rename and needs one promotion (catalog cell; design §8) | the altitude keyword is parsed by the compiler at load. A module headed `(alt low)` checked against the committed binary at HEAD fails `load: module probe-low: unknown altitude low (have upper, tal, metal)`, and `(alt tal)` loads, measured under `tools/contain/contain.sh -m 1024 -t 900` (peak 9 MB). `k-alt-of` refuses every string outside its three arms, so `lower` takes the same path. `lib/lowering/tal/target-linux.manifest:18` is in the closure, so the binary that compiles the renamed header must already accept `lower` | **constrains**: two promotions at least, the parser's first |
| `bin/chirality-resolve.sh:246-257` | the directory moves with its imports | the blob writes `(end-module "<key>")` after each module, and a coordinate must spell its key (`parse.chiral:1203-1204`). The manifest's coordinate moves in the same commit as the file | constrains: one commit for the move |
| `docs/definitions/status-ledger.md` | the live docs follow the code | 18 evidence paths that check A resolves | constrains: they move with the directory |
| line citations into the moved files | dated citations stay as written | every `file:line` in history keeps its content only if no line moves | constrains: every edit in this element keeps line counts (below) |
| `lower.chiral`, `check.chiral`, `eval.chiral`, `ssa.chiral`, `ir.chiral`, `sys-check.chiral`, `erase.chiral`, `target-linux.manifest`, `reify.chiral:5-8`, `erased-nf.chiral:4-16` | question 7's 26 cut-Python lines and 11 pre-migration lines | re-counted: 26 lines (check 8, lower 8, eval 5, one each in ssa, ir, sys-check, erase, the manifest) and 11 lines; "stays the oracle" at `check.chiral:9`, `eval.chiral:8`, `lower.chiral:5` | agrees |
| `lib/lowering/upper/lower.chiral:30-131` | the pass's `Low*` take `lowering` (design §8) | the re-ruling drops that item | superseded by the re-ruling; nothing to build |
| `lib/evidence/pin-text.chiral:6`, the 20 gate judges, `prog/zero-subject.chiral:2` | outside the design | `pin-text.chiral:9-10` states it sits outside the compiler's blob, and the judges and `zero-subject` are roots of their own blobs | constrains: the "raw" step owes a build whose `C1` must equal the committed binary |

- **Constraints carried into §3.**
  1. The parser accepts `lower` and is promoted before any source says
     `(alt lower)`.
  2. The directory move, its 56 import lines, the manifest's coordinate and
     header, the 18 status-ledger evidence paths and every path string in
     `tools/` and the fixtures land in one commit.
  3. **Line-preserving edits.** Every edit to a `lib/`, `prog/` or `tools/`
     file in this element rewrites lines in place and adds or removes none,
     so a dated `lib/lowering/tal/X.chiral:N` citation reads the same content
     at `lib/lowering/lower/X.chiral:N`. Question 7's comment corrections and
     the "raw" rewordings are restated within their own lines; doc rewordings
     keep line counts too, since `records/` and the designs cite arc and
     decision files by line.
  4. A label rename hits every user in one commit, since the label space is
     flat.
- **Refusals:** none. The chosen shape stands; the promotion count changes.

## 3. Change plan (ordered, commit-sized)

Every step that touches `lib/` or `prog/` owes the build rule
([[working-discipline]]): build-new, test, promote, `C1` and `C2` from one
blob, a non-empty check before each `cmp`, a stop at `C4`. Each expects
`C1 == C2`. `bin/chirality-bin` is under a promotion lock at `bbdb7fdb`, and
promotions serialize, so each step that promotes takes the lock first.

### Step 1: the definition, docs only
- **Target:** new `docs/definitions/lower.md`; `docs/definitions/tal-spec.md`;
  `docs/definitions/axis-altitude.md:20-51`; `docs/modules/modules-lowering.md:17-26`,
  `:46-52`; `docs/definitions/floor-agreement.md:12-20`, `:13`, `:31`;
  `docs/examples/E110-cloexec-pty.md:212`.
- **Change:** write "Chirality lower" with the sections design §4 Shape A
  lists (`:280-294`): the level and its altitude, the three forms with their
  files (cited at their post-move paths, noting they sit at
  `lib/lowering/tal/` until step 3 lands), the tree law, categories A, B, C
  with the 156 hand-written functions named as typeable code below the check,
  the checker off the path and the five shipping judges, the evaluator, the
  executors with the one that ships, the observables and the two spec
  entries, the golden reading open at `records/author-calls.md:602`, and the
  seats for `:775` and `:769` with the program grain unrowed. It says the
  level was inspired by typed assembly and differs in §2's four ways
  (design `:179-183`), and that chirality raw names the hardware level below
  it. `tal-spec.md` takes `status: superseded` in place of `status: draft`
  and one pointer line appended at its end. The three describing documents
  keep a paragraph each and link to `[[lower]]`; the two `[[tal-spec]]` links
  repoint.
- **Size:** M, about 300 lines, one new file and five edited. No build.

### Step 2: the parser accepts `lower`
- **Target:** `lib/surface/parse.chiral:1200`, `:1210`, `:1217`, `:1238`;
  `lib/typing/kernel.chiral:116`.
- **Change:** `KAlt`'s `alt-tal` becomes `alt-lower`. `k-alt-of` maps both
  `"lower"` and `"tal"` to `alt-lower`; the second arm is the bridge for one
  promotion and goes in step 3. The `"tal"` arm becomes a `"lower"` arm on
  `:1238` and the bridge `"tal"` arm shares a line with it, so no line is
  added. The grammar message and the refusal read `upper|lower|metal`.
- **Size:** S, five lines. Promote P1 at `C1 == C2`. M-keyword's first half
  passes on the promoted binary before step 3 starts.

### Step 3: the move
- **Target:** `lib/lowering/tal/` (14 files) to `lib/lowering/lower/` by
  `git mv`; the 56 import lines in 40 files; `target-linux.manifest:18`;
  `parse.chiral:1238`; `prog/demo/_tal.chiral` to `_lower.chiral`; every
  `lowering/tal` path string in `tools/` (the 33 files, `syscall-map.py:119`
  among them); `MAP.md:83`, `:118-119`; the 217 live-doc path lines, the 18
  status-ledger evidence paths first; path citations in arc files outside
  dated blocks.
- **Change:** the coordinate becomes
  `(module lowering/lower/target-linux (cat B) (alt lower))`. The bridge
  `"tal"` arm of `k-alt-of` is removed by restoring the line to a single
  `"lower"` arm. Path strings change from `lowering/tal/` to `lowering/lower/`
  and nothing else in those lines. The gate files in §2 group 2 are among the
  touched files: see §5 residue 1.
- **Size:** L by file count (about 130 files), S per line. Promote P2 at
  `C1 == C2`. The step-2 binary compiles this blob because it accepts
  `(alt lower)`.

### Step 4: the pass's act takes `lowering-`
- **Target:** `lib/lowering/upper/lower.chiral:8`, `:96-105`;
  `lib/lowering/compile-back.chiral:246-442`; comments in
  `prog/optimizer-census.prog:5`, `:150-151`, `prog/e259-region-buffer.prog:6`,
  `tools/test/opt-census.sh:82`; `docs/decisions/decision-created-def-origin.md`,
  `docs/decisions/decision-def-partition.md` (two lines each).
- **Change:** `lower-def`, `lower-all`, `lower-pool`, `lower-defs` become
  `lowering-def`, `lowering-all`, `lowering-pool`, `lowering-defs` at every
  site. This clears the `lower-` prefix before the level's names land.
- **Size:** S, about 25 lines, four closure labels. Promote P3 at `C1 == C2`.

### Step 5: the level's stems
- **Target:** every code, string and comment site of the identifiers in §2's
  table across `lib/`, `prog/` and `tools/`; the four message literals at
  `check.chiral:255`, `:259`, `:327`, `eval.chiral:174`; `tools/test/tal-check.sh`.
- **Change:** `TalTy` to `LowerTy`, `NTalTy` to `NLowerTy`, `TalSig` to
  `LowerSig`, `talsig` to `lowersig`, `TalTerm` to `LowerTerm`,
  `ntalty->talty(-list)` to `nlowerty->lowerty(-list)`, `term->ntalty(-list,
  -targs)` to `term->nlowerty(...)`, `tal-ty=?` to `lower-ty=?`, `tal-eval` to
  `lower-eval`, `tal-spec` to `lower-spec`, `ship-tal` to `ship-lower`. The
  messages read `prim: no signature at chirality lower`, `call: unknown
  function at chirality lower` (both sites) and `non-exhaustive case at
  chirality lower`. `tal-check.sh` becomes `lower-check.sh`. The needles that
  quote any of these move with them: `capture-fields.sh:241`,
  `opt-census.sh:148`, `tal-check.sh:357`, `M23.old` and `M23.new`,
  `op-probe.prog`, `gate-registration.chiral:699`, `:701`, `:861`,
  `gate-reach.chiral:66`.
- **Size:** M, about 330 code tokens and 40 string sites. Promote P4 at
  `C1 == C2`: five closure labels and no emitted string inside the compiler.

### Step 6: the stale comments (question 7) and the rest of the prose in code
- **Target:** the 26 cut-Python lines and 11 pre-migration lines in §2;
  `reify.chiral:5-8`; `erased-nf.chiral:4-16`; `lower.chiral:9-10`, `:13`;
  every remaining `tal` comment in `lib/`, `prog/`, `tools/`.
- **Change:** provenance read as history is restated in the past tense
  ("ported from the cut `tal.py`"); present-tense claims ("stays the oracle",
  "mirrors", the constructor collision, "E18 ck-fn, now landed") are
  corrected to what §2 of the design measured; pre-migration paths name the
  current path. `tal` as the level becomes "chirality lower" or "the lower
  level"; `TAL` naming the published system stays. Each line rewritten in
  place.
- **Size:** M, about 330 comment lines in about 90 files. Comment-only in
  closure files, so it owes the build: promote P5 at `C1 == C2`. Steps 4, 5
  and 6 may share one build when run back to back; steps 2 and 3 may not.

### Step 7: the `tal` prose in live docs and arc files
- **Target:** the 378 live-doc tokens in 66 files and the 218 arc-file tokens
  (164 lines) in 24 files that sit outside dated blocks, beyond the paths
  step 3 moved.
- **Change:** the level's name becomes "chirality lower" or "the lower level";
  identifier names follow step 5; `TAL` naming the published system stays.
  Dated blocks keep their text. `docs/decisions/decision-tal-word-top.md`
  keeps its file name.
- **Size:** M, about 450 lines. No build.

### Step 8: "raw" names only the hardware level
- **Target:** the 88 rewordings in §2: 18 live-doc lines, 46 arc-file lines,
  24 code comment lines (`lib/evidence/pin-text.chiral:6`, the 20 gate judge
  headers, `prog/zero-subject.chiral:2`, `tools/test/judge.sh:6`,
  `tools/test/samples/e208_floor_judge.chiral:2`).
- **Change:** "raw" as a noun for the notation becomes "the s-expression
  surface" ("raw s-expressions stay" to "the s-expression surface stays",
  "translates to raw and back" to "translates to the s-expression surface and
  back", "the raw layer is two shapes" to "the s-expression surface is two
  shapes", "whether raw is a kind of its own" to "whether the s-expression
  surface is a kind of its own", "`.chiral` is raw" to "`.chiral` is the
  s-expression surface"). "raw" as a modifier of a file kind becomes
  "s-expression" ("raw `.chiral`" to "s-expression `.chiral`", "a raw entry
  module" to "an s-expression entry module", "the raw reader" to "the
  s-expression reader", "the raw datum grammar" to "the s-expression datum
  grammar", "| raw file |" to "| s-expression file |"). Where the level is
  meant, "chirality upper" (`decision-program-kinds.md:121`'s "a small raw
  core" to "a small chirality upper core"). The heading at
  `decision-program-kinds.md:124` changes with its text; no tracked file links
  its anchor. Verbatim quotes stay, and so do the five allow-listed lines.
  Each line rewritten in place.
- **Size:** S to M, 88 lines in 34 files. Its `lib/` and `prog/` files sit
  outside the compiler's blob, so it owes one build whose `C1` is
  byte-identical to the binary P5 promoted; a difference there means an
  edited file reached the blob, and the step stops.

## 4. Conformance gate

- **Baseline:** at HEAD the `tal` pattern finds 517 tokens in `lib/`, 183 in
  `prog/`, 176 in `tools/`, 378 undated tokens in live docs and 218 in arc
  files; the "raw" needle finds 94 in-scope lines; `strings
  bin/chirality-bin` finds three `tal` strings. The suite reads 1,367/0 at the
  last `lib/` change (`2409f649`); the session's `gate-check` baseline, taken
  before step 2, is the number this gate compares against.
- **Expected:** after step 8,
  1. **the `tal` grep:** the stem pattern over `git ls-files` of the code and
     live-doc classes, file names included, plus `docs/arcs/*-arc.md` outside
     dated blocks, finds zero lines outside the allow-list. The `tal`
     allow-list: `docs/definitions/tal-spec.md` whole; the file name
     `docs/decisions/decision-tal-word-top.md` and its slug in links; lines
     where `TAL` or a `TALTOPLAS`/`TALTR` pin key names the published system;
     past-tense provenance lines naming the cut `tal.py`;
     `tools/ledger-lint/ledger-lint.py:1692` (the moved-key table);
     `tools/syscall-map/MIGRATION-NOTES.md` and `tools/test/MIGRATION-NOTES.md`
     (migration history); live-doc lines inside dated blocks;
  2. **the "raw" needle:** the needle in §2 over the code, live-doc and
     arc-file classes finds zero lines outside its allow-list:
     `docs/definitions/axis-altitude.md:27`,
     `docs/arcs/chirality-machine-arc.md:246`, the lines of
     `docs/definitions/lower.md` that name chirality raw,
     `docs/decisions/decision-program-kinds.md:52`, `:133`,
     `docs/definitions/train-of-thought.md:79`, `:81`. `.planning/` is counted
     and reported (29 lines at HEAD) and does not gate;
  3. each allow-listed line is listed by `file:line` in the step-8 commit
     message;
  4. `strings bin/chirality-bin` finds no `tal` stem string;
  5. P1 to P5 each read `C1 == C2`, step 8's build reads `C1` equal to P5's
     binary, every artifact non-empty;
  6. the full suite reads its baseline count with zero FAIL, and the
     registration witness passes.
- **Named phase:** none new. The phases that carry the moved files are 13, 18,
  26, 33, 37, 56, 59, 61, 65, 71, 79, 90, 95, 100 and 116, plus the
  registration witness; step 8 touches Phase 41's fixture and the judges'
  headers in comments.
- **Mutants, each run:**
  - M-keyword: a module headed `(alt tal)` checked against P2's binary refuses
    with `unknown altitude tal (have upper, lower, metal)`, and the same file
    headed `(alt lower)` loads. Against P1's binary both load. This proves
    the bridge existed for exactly one promotion.
  - M-sweep: one `TalTy` restored in a scratch copy of
    `lib/lowering/lower/ssa.chiral`, and one `(import "lowering/tal/bytes")`
    restored in a scratch fixture; the `tal` grep reports both.
  - M-raw: "raw `.chiral`" restored in a scratch copy of
    `docs/decisions/decision-pin-digest.md:28`, and "A raw entry module" in a
    scratch copy of `prog/gate-pin.chiral:3`; the needle reports both, and it
    reports nothing on `testing-floors.md:120-133`'s raw counts.
  - M-vacuous: `diag.sh:281`'s needle left at `lowering/tal/check` in a
    scratch copy reports `ok` on zero files while the `tal` grep reports its
    line. This is the case the sweep grep exists to catch: a stale needle in
    a gate that passes.
- **Done when:** both greps are empty outside their allow-lists, the binary
  carries no `tal` string, every build converged as stated, and the suite
  matches its baseline.

## 5. Residue and links

- **Deliberately unbuilt, with owners:**
  1. **Gate files the sweep touches anyway.** Question 8 defers the gate texts
     to `enforcement/N8` (design `:363`). The directory move cannot leave the
     phases in §2 group 2 green without changing their path strings, mutant
     texts and fixtures, and the `tal-check.sh` rename cannot pass the
     registration witness without `gate-registration.chiral` and
     `gate-reach.chiral` changing. Step 8 rewords comments in 20 gate judges,
     `judge.sh` and a Phase 41 fixture. Steps 3, 5 and 8 list those lines as
     touched. Whether E330 writes the path, needle and comment substitutions,
     with the counts, pins and stale headers (`tal-check.sh:8`,
     `run-tests.sh:365-367`, `opt-census.sh`'s pins) left to `N8`, or `N8`
     takes the substitutions too, is the session's call. **Settled by the
     session, 2026-11-18:** E330 writes the path, needle, registration and
     comment substitutions the move forces, since a rename that leaves 15
     phases red is no complete step; the counts, pins and stale headers
     stay `N8`'s. The queue names every gate file touched for the
     enforcement lane.
  2. **Dated citations of the old path.** 1,754 doc lines, 383 `records/`
     lines and 107 `.planning/` lines cite `lib/lowering/tal/...`, and they
     stop resolving at step 3. Constraint 3 keeps their line content. How
     ledger-lint reads them is unmeasured here (this run does not run it):
     its history excuse (`ledger-lint.py:1600-1640`) covers dated blocks, and
     check X's moved-key table (`:1689-1696`) is the 2026-08-31 migration's
     precedent for a moved key. The session takes the lint before and after.
  3. **Arc files of other lanes.** Steps 7 and 8 reword undated `tal` and every
     old-sense "raw" in 24 and 4 arc files, among them `file-types`,
     `surface-syntax`, `enforcement` and `crypto-primitives`. The rewordings
     are line-preserving and change no row's state.
  4. The neutral form's fate, the bank's copy of the collision claim
     (`docs/banks/erasure.md:152-169`, a `doc-audit` run's) and the program
     grain's row stay where design §7 left them.
- **Owed by the rulings, outside this file:** `records/author-calls.md:782`
  carries high, low, raw, and the re-ruling to upper, lower, raw has no
  tracked row; the "raw goes to hardware" ruling has the session's note at
  `:61` and owes one at `:543`. The catalog cell, the ledger cell, the
  design's §8 and the arc's `LE51` row name `low` and "one promotion".
  `docs/arcs/chirality-machine-arc.md:246` still reads "low's encoding".
  `lowering-and-emit/LE63` (the high sweep) has no subject under the
  re-ruling. The roster row was left at `minted` (scaffolded with
  `--no-index`) and owes `specced`; the catalog title owes the name so the
  pack's slug matches this file's.
- **Prior art.** `records/findings.md` searched for bootstrap, rename,
  keyword, self-host and stage0 rows: none. The ordering is forced by the
  probe in §2, so no outside source is owed. In-tree precedent: the
  2026-08-31 migration moved module keys and left history citing the old
  ones (`ledger-lint.py:1689-1696`).
- **Follow-on:** `enforcement/N8` (E18) adopting the checker and owning the
  gate texts; `lowering-and-emit/LE52`, `LE54`, `LE55`, `LE56` extend the
  definition; `chirality-machine/CM1` the golden call; `chirality-machine/CM24`
  raw.
- **Related:** [[arcs/parts/lowering-and-emit-LE51]], [[working-discipline]],
  [[banks/module]], [[banks/erasure]], [[axis-altitude]], [[floor-agreement]],
  [[status-ledger]], [[decisions/decision-program-kinds]].
