---
element: E330
slug: chirality-lower-defined-built
title: **Chirality lower defined as built**
design: arcs/parts/lowering-and-emit-LE51.md
status: audited
updated: 2026-11-18
---

# E330 SPEC: **Chirality lower defined as built**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE51.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**The names this SPEC applies.** Two author rulings of 2026-11-18, both
recorded at `records/author-calls.md:782`. The first settles the level names
as chirality upper, chirality lower and chirality raw: `tal` becomes `lower`,
`upper` is untouched, and the lowering pass's `Low*`/`low-*` identifiers stay.
The second reads: *"raw goes to hardware level and we need to fix our wording
for that part. Those conflicting examples are from me calling all chirality on
the non specialized filetypes raw i believe"*. So chirality raw names only the
future instruction level on specialized hardware, and the tree's older use of
"raw" for plain `.chiral` chirality is reworded in this sweep: "chirality
upper" where the level is meant, "the s-expression surface" where the notation
is meant. `records/author-calls.md:61` and `:543` carry the session's dated
notes beside the older quotes. The catalog cell (`docs/elements/catalog.md:761`),
the ledger cell (`docs/elements/ledger.md:583`), the design's §8 and the arc's
`LE51` row read upper, lower and raw, and the catalog title gives `pack.py` the
slug this file carries.

Measured at HEAD `3a4add90` (`bbdb7fdb` touches only the lock), 2026-11-18.
Re-checked by the SPEC audit at `1f6d6a72`: `git diff 3a4add90 1f6d6a72 -- lib
prog tools bin` is empty, and the doc edits between them rewrite lines in place
or append. The working copy's uncommitted `tools/test/run-tests.sh`,
`docs/goals/README.md`, `docs/goals/own-web.md` and `records/author-calls.md`
edits and the untracked `prog/gate-peel-index.chiral`,
`tools/test/peel-index.sh`, `tools/test/samples/e243/` and
`prog/demo/passman-min` belong to other sessions; none of them carries either
stem.

## 1. Deliverable

- **After this runs:** chirality's lowest authored level has one definition,
  `docs/definitions/lower.md`, titled "Chirality lower", that states the level
  as built; the name `tal` is gone from every live surface (directory
  `lib/lowering/lower/`, type stem `Lower`, function stem `lower-`, altitude
  keyword `(alt lower)`); "raw" in the live tree names only the hardware
  level; and the compiler converges at `C1 == C2` on every promotion.
- **Chosen shape:** Shape A for the definition and Shape N2 for the name
  (design §5, `docs/arcs/parts/lowering-and-emit-LE51.md:336-340`), under the
  ruled spelling. `tal-spec.md` is superseded in place with no line moved
  (design §4 Shape A, `:268-286`).
- **Non-goals:** `upper` and `lib/lowering/upper/` stay as they are. The
  lowering pass's `LowBind`, `Lowdef`, `LowRes`, `LowE`, `lowbind`, `lowdef`,
  `le-ok`, `le-skip` (`lib/lowering/upper/lower.chiral:30-131`, 27 matching
  lines) stay. `metal` and the raw level itself are `chirality-machine/CM24`'s.
  `records/`, `docs/arcs/parts/`, `docs/elements/`, the retired
  `docs/examples/` tier and `.planning/` stay as written, except that step 3
  moves the `lowering/tal` path citations outside dated blocks in the designs
  and in the pre-build SPECs and examples (§2, scope classes). Adopting `ck-prog`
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
| pipeline artifacts | `docs/arcs/parts/`; the SPECs and examples at a pre-build status in `docs/examples/INDEX.md` | `lowering/tal` paths moved outside dated blocks; prose stays | stays |
| history | `records/`, the other `docs/elements/` and `docs/examples/` files | stays | stays |
| agent tier | `.planning/` | stays, counted | stays, counted |

The pipeline-artifact row follows two settled rules. Shape N2 keeps only "the
dated cells of arcs and specs" as written (design `:316-318`), and ledger-lint's
tier rule reads `docs/arcs/` at any depth as the present tense and a pre-build
SPEC or example as "a live blueprint an implementer will follow, so a dead
reference is a defect" (`tools/ledger-lint/ledger-lint.py:1515-1521`,
`rot_corpus` at `:1570-1597`). Measured with `rot_excused` at `1f6d6a72`: 516
undated `lowering/tal` hits on 463 lines in 100 design files, and 15 in seven
pre-build files (`E184`, `E20` and `E71` SPECs; `E172-NAME-MAP.md`,
`E172-file-kinds.md`, `E184-def-fate-sum.md`, `E20-loader.md` examples). A
path substitution keeps each cited line's content (constraint 3).

A **dated block** is the rule ledger-lint already uses for history
(`tools/ledger-lint/ledger-lint.py:1597-1641`): a table row, or else a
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
\braw `?\.(chiral|port)\b|`\.chiral`,? (is )?raw\b|\.chiral is raw\b|\braw s-expressions?\b|\b(translates?|translated|translation|parsed|lowers?|lowered|shown as|notation over|language above|producing|construction in) (in)?(to )?raw\b|names raw as|\braw (layer|reader|datum|syntax|source|core|form list|parts|module|entry module|split|shapes|side|cleanup)\b|\| raw file \||\*\*raw\*\* s|relation to raw|\braw (stays|is the golden)|\bis raw and|\bit raw\.|surface raw\b|kind of raw|chirality raw|\braw,? under the hood|whether raw is|runs raw|level of raw|makes `\.port` raw|raw-layer|one raw file|\braw is the (module|carrier)\b
```

The needle runs over each line and over each pair of adjacent lines joined by
one space after the second line's comment leader (`;`, `#`, `>`, `|`, `*`,
`-` and blanks) is stripped. Line by line it missed nine judge headers that
wrap "A raw" or "A raw entry" before "entry module" or "module", and the last
alternation reaches two phrasings it lacked (the SPEC audit, below). A hit on a
joined pair counts once, at its first line.

| class | needle lines | disposition |
|---|---|---|
| code | 33 | reword (comments only) |
| arc files | 48 | 47 reword; `chirality-machine-arc.md:246` is the hardware level, stays |
| live docs | 24 | 19 reword; 5 stay (below) |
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
`docs/definitions/status-ledger.md:204`; `decision-program-kinds.md:47` (a
heading, "raw is the module"; no tracked file links its anchor), `:55`, `:56`,
`:76`, `:78`, `:113`, `:119`, `:124`, `:137`, `:157`, `:162`;
`file-types-arc.md:128` ("raw is the carrier"), `:131`, `:264`, `:266`, `:279`, `:280`, `:295`, `:305`;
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
`gate-transparent:3`, `gate-user-refusal:3`; the nine headers that wrap the
phrase across lines 2 and 3, `prog/e273-i64str-subject.chiral:2`,
`gate-duplicate-label:2`, `gate-effect-row:2`, `gate-i64-str:2`,
`gate-n-ary-return:2`, `gate-op-agree:2`, `gate-region-buffer:2`,
`gate-seal:2`, `gate-zero-contract:2` (each rewords within lines 2 and 3);
`prog/zero-subject.chiral:2`; `tools/test/judge.sh:6`;
`tools/test/samples/e208_floor_judge.chiral:2`. That is 33 code lines.

**In-scope lines that stay**, the allow-list's "raw" half:
`axis-altitude.md:27` and `chirality-machine-arc.md:246` (the hardware level),
`decision-program-kinds.md:52`, `:133` (verbatim author quotes),
`docs/definitions/train-of-thought.md:79`, `:81` (the local-AI model's raw
layer, a third sense). Other senses in scope (raw bytes, raw mode, raw fds,
raw counts in `testing-floors.md:120-133`, raw pins in `docs/translations/`,
`reflect-raw`, raw descriptors, raw `mmap`, "raw hardware access" at `modules-lowering.md:25` and
`docs/implementation/README.md:222`, the B sense at `vocabulary.md:103` and
`node-architecture.md:64`) do not match the needle.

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
files in comments only: the 29 judge and subject headers, `judge.sh:6` and the Phase 41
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
| `lib/lowering/upper/lower.chiral:30-131`, `compile-back.chiral:259-279` | an identifier that begins with `lower-` and names the pass's act takes `lowering-`; a verb in mid-name stays; `Low*` is not named (design §8, `:465-471`) | four such identifiers, all the pass's act (group 1); `Low*` is a distinct stem | agrees |
| `lib/evidence/pin-text.chiral:6`, the 28 gate judges and `e273-i64str-subject`, `prog/zero-subject.chiral:2` | outside the design | `pin-text.chiral:9-10` states it sits outside the compiler's blob, and the judges and `zero-subject` are roots of their own blobs | constrains: the "raw" step owes a build whose `C1` must equal the committed binary |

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
- **Refusals:** none. The audit stated one and the session withdrew it (§6,
  "Settled by the session"): Shape N2 keeps only the dated cells of arcs and
  specs as written (design `:316-318`), so step 7 sweeps the undated prose
  `tal` in the designs and the pre-build SPECs and examples beside their
  paths. The chosen shape stands; the promotion count changes.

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
  `docs/examples/E110-cloexec-pty.md:212`; `docs/definitions/bug-classes.md:4`.
- **Change:** write "Chirality lower" with the sections design §4 Shape A
  lists (`:268-286`): the level and its altitude, the three forms with their
  files (cited at their post-move paths, noting they sit at
  `lib/lowering/tal/` until step 3 lands), the tree law, categories A, B, C
  with the 156 hand-written functions named as typeable code below the check,
  the checker off the path and the five shipping judges, the evaluator, the
  executors with the one that ships, the observables and the two spec
  entries, the golden reading open at `records/author-calls.md:602`, and the
  seats for `:775` and `:769` with the program grain unrowed. It says the
  level was inspired by typed assembly and differs in §2's four ways
  (design `:167-171`), and that chirality raw names the hardware level below
  it. `tal-spec.md` takes `status: superseded` in place of `status: draft`
  and one pointer line appended at its end. The three describing documents
  keep a paragraph each and link to `[[lower]]`; the `[[tal-spec]]` links at
  `floor-agreement.md:13`, `:31` and `E110-cloexec-pty.md:212` and the
  `related:` entry at `docs/definitions/bug-classes.md:4` repoint to `lower`.
- **Size:** M, about 300 lines, one new file and six edited. No build.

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
  dated blocks; path citations outside dated blocks in `docs/arcs/parts/`
  (463 lines in 100 files) and in the seven pre-build SPECs and examples
  (§2, scope classes); `tools/ledger-lint/ledger-lint.py:1695`, `:1710-1711`.
- **Change:** the coordinate becomes
  `(module lowering/lower/target-linux (cat B) (alt lower))`. The bridge
  `"tal"` arm of `k-alt-of` is removed by restoring the line to a single
  `"lower"` arm. Path strings change from `lowering/tal/` to `lowering/lower/`
  and nothing else in those lines. Dated blocks are found with ledger-lint's
  own `rot_excused` (`:1632-1641`), so the line set this step moves is the
  one the lint reads as live. Check X's moved-key table gains the old key
  `lowering/tal/` on the `typing/pretty` line (`:1695`), so no line moves, and
  its existence test (`:1710-1711`) reads a key ending in `/` as the directory
  `lib/<key>`: from this step on, a live undated citation of the old key is a
  lint finding, the detector the lint's header asks of every sweep
  (`:1506-1509`). The gate files in §2 group 2 are among the touched files:
  see §5 residue 1.
- **Size:** L by file count (about 240 files), S per line. Promote P2 at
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
  keeps its file name. Per the session's settlement (§6), the undated prose
  `tal` in `docs/arcs/parts/` and the pre-build SPECs and examples is swept
  here too; the step's run re-counts it before editing.
- **Size:** M, about 450 lines plus the design and pre-build prose. No build.

### Step 8: "raw" names only the hardware level
- **Target:** the 99 rewordings in §2: 19 live-doc lines, 47 arc-file lines,
  33 code comment lines (`lib/evidence/pin-text.chiral:6`, the 28 gate judge
  headers, `prog/e273-i64str-subject.chiral:2`, `prog/zero-subject.chiral:2`,
  `tools/test/judge.sh:6`,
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
  its anchor, and the same holds for the heading at `:47`. Verbatim quotes
  stay, and so do the six allow-listed lines. Each line rewritten in place; a
  header wrapped across two lines is rewritten within those two.
- **Size:** S to M, 99 lines in 43 files. Its `lib/` and `prog/` files sit
  outside the compiler's blob, so it owes one build whose `C1` is
  byte-identical to the binary P5 promoted; a difference there means an
  edited file reached the blob, and the step stops.

## 4. Conformance gate

- **Baseline:** at HEAD the `tal` pattern finds 517 tokens in `lib/`, 183 in
  `prog/`, 176 in `tools/`, 378 undated tokens in live docs and 218 in arc
  files; the "raw" needle, run over lines and adjacent-line pairs, finds 105
  in-scope lines (24 live, 33 code, 48 arc); `lowering/tal` sits on 463
  undated lines in `docs/arcs/parts/` and 15 times in the seven pre-build
  files; `strings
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
     past-tense provenance lines naming the cut `tal.py`; the file name
     `tal-spec.md` where a line cites the superseded document by path (a
     stale `docs/tal-spec.md`, as at `bootstrap.md:9` and
     `prog/climb.manifest:73`, is corrected to `docs/definitions/tal-spec.md`
     in step 7); the pre-migration key `sys-tal` (`lib/sys-tal.chiral`, gone
     since 2026-08-31 and held in check X's table), as at `MAP.md:51`;
     `tools/ledger-lint/ledger-lint.py:1692` and the old key step 3 adds at
     `:1695` (the moved-key table);
     `tools/syscall-map/MIGRATION-NOTES.md` and `tools/test/MIGRATION-NOTES.md`
     (migration history); live-doc lines inside dated blocks;
  2. **the path grep in pipeline artifacts:** `lowering/tal\b` over
     `docs/arcs/parts/` and the pre-build SPECs and examples finds no hit
     that `rot_excused` passes over, and `python3
     tools/ledger-lint/ledger-lint.py --only X` after step 3 reports the
     same files and hit counts as its run before step 3, when the table held
     four keys;
  3. **the "raw" needle:** the needle in §2, over lines and adjacent-line
     pairs of the code, live-doc and arc-file classes, finds zero lines
     outside its allow-list:
     `docs/definitions/axis-altitude.md:27`,
     `docs/arcs/chirality-machine-arc.md:246`, the lines of
     `docs/definitions/lower.md` that name chirality raw,
     `docs/decisions/decision-program-kinds.md:52`, `:133`,
     `docs/definitions/train-of-thought.md:79`, `:81`. `.planning/` is counted
     and reported (29 lines at HEAD) and does not gate;
  4. each allow-listed line is listed by `file:line` in the step-8 commit
     message;
  5. `strings bin/chirality-bin` finds no `tal` stem string;
  6. every promotion reads `C1 == C2` (P1 to P5, or P1, P2 and one shared
     build where steps 4 to 6 run back to back), step 8's build reads `C1`
     equal to the last promoted binary, every artifact non-empty;
  7. the full suite reads its baseline count with zero FAIL, and the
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
    scratch copy of `prog/gate-pin.chiral:3`, and "A raw entry" ending line 2
    with "; module" opening line 3 in a scratch copy of
    `prog/gate-seal.chiral`; the needle reports all three, and it reports
    nothing on `testing-floors.md:120-133`'s raw counts.
  - M-path: in a scratch worktree, one `lib/lowering/tal/check.chiral:289`
    restored in a design paragraph that carries no date; the path grep
    and check X both report it, and neither reports the same citation inside
    a dated table row.
  - M-vacuous: `diag.sh:281`'s needle left at `lowering/tal/check` in a
    scratch copy reports `ok` on zero files while the `tal` grep reports its
    line. This is the case the sweep grep exists to catch: a stale needle in
    a gate that passes.
- **Done when:** the three greps are empty outside their allow-lists, the binary
  carries no `tal` string, every build converged as stated, and the suite
  matches its baseline.

## 5. Residue and links

- **Deliberately unbuilt, with owners:**
  1. **Gate files the sweep touches anyway.** Question 8 defers the gate texts
     to `enforcement/N8` (design `:351`). The directory move cannot leave the
     phases in §2 group 2 green without changing their path strings, mutant
     texts and fixtures, and the `tal-check.sh` rename cannot pass the
     registration witness without `gate-registration.chiral` and
     `gate-reach.chiral` changing. Step 8 rewords comments in 28 gate
     judges, `e273-i64str-subject`, `judge.sh` and a Phase 41 fixture. Steps 3, 5 and 8 list those lines as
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
     stop resolving at step 3, less the undated design, SPEC and example
     lines step 3 moves. Constraint 3 keeps their line content. Read from
     the checks' code by the SPEC audit, with no whole-tree run: check A
     reads `status-ledger.md` alone and has no history excuse, so its 18
     paths move in step 3 (`ledger-lint.py:163-187`). Checks G and R skip a
     full path that names no file (`_find_src` returns `None`,
     `:484-487`, `:567-569`), so a dated `lib/lowering/tal/X.chiral:N`
     draws no finding and is checked by nothing after step 3; a bare
     basename citation (`bytes.chiral:581`) resolves through `_unique_src`
     (`:432-445`) to the moved file and, by constraint 3, still lands on
     the cited content. Check U finds no quotation in `docs/` attributed to
     a moved file, and none whose quoted text carries the stem or the old
     sense of "raw", so it moves by nothing. Check F still resolves
     `[[tal-spec]]`, since the file keeps its name. Check X gains the old
     key in step 3 and excuses dated blocks by the same `rot_excused`.
     Check AI reads `- evidence:` paths in `records/` and skips a path that
     does not exist (`:2493-2495`): 57 open rows cite a `lowering/tal` path
     there, and after step 3 those paths leave AI's staleness test without
     a finding; four rows, among them PRB-15, keep no resolvable evidence
     path at all. That is a session FLAG in §6. The session takes the lint
     before and after.
  3. **Arc files of other lanes.** Steps 7 and 8 reword undated `tal` and every
     old-sense "raw" in 24 and 4 arc files, among them `file-types`,
     `surface-syntax`, `enforcement` and `crypto-primitives`. The rewordings
     are line-preserving and change no row's state.
  4. The neutral form's fate, the bank's copy of the collision claim
     (`docs/banks/erasure.md:152-169`, a `doc-audit` run's) and the program
     grain's row stay where design §7 left them.
- **Owed by the rulings, outside this file:** discharged at `2cdcb35b` and
  `b488906d`, re-read by the SPEC audit: `:782` carries both rulings, `:61`
  and `:543` carry the session's notes, the catalog and ledger cells, the
  design's §8 and the arc's `LE51` row read upper, lower and raw with two
  promotions, the roster row reads `specced`, and `lowering-and-emit/LE63`
  is retired (`docs/arcs/lowering-and-emit-arc.md:704`). One remains:
  `docs/arcs/chirality-machine-arc.md:246` still reads "low's encoding" and
  "the low level", prose of `CM24`'s row that neither grep reaches.
- **Prior art.** `records/findings.md` searched for bootstrap, rename,
  keyword, self-host and stage0 rows: none. The ordering is forced by the
  probe in §2, so no outside source is owed. In-tree precedent: the
  2026-08-31 migration moved module keys and left history citing the old
  ones (`ledger-lint.py:1687-1696`).
- **Follow-on:** `enforcement/N8` (E18) adopting the checker and owning the
  gate texts; `lowering-and-emit/LE52`, `LE54`, `LE55`, `LE56` extend the
  definition; `chirality-machine/CM1` the golden call; `chirality-machine/CM24`
  raw.
- **Related:** [[arcs/parts/lowering-and-emit-LE51]], [[working-discipline]],
  [[banks/module]], [[banks/erasure]], [[axis-altitude]], [[floor-agreement]],
  [[status-ledger]], [[decisions/decision-program-kinds]].

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, at `1f6d6a72`, the other sessions' working-copy
edits left as found. **Verdict: PASS.** No blocking FLAG; two session FLAGs
below.

**What holds.**

- *Two promotions.* `(alt tal)` stands once in `lib/`, `prog/`, `tools/` and
  `bin/` (`target-linux.manifest:18`), `alt-tal` is built only at
  `parse.chiral:1238`, and no gate needles the grammar or refusal text
  (`:1210`, `:1217`). Each intermediate tree builds: step 2's blob still says
  `(alt tal)`, which the committed binary and P1's bridge arm both accept;
  step 3's blob says `(alt lower)`, which P1 accepts and which `C1`, without
  the bridge, reads again for `C2`. No tool script writes an altitude header
  at run time. The bridge shares `:1238`, so the line count holds.
- *Emitted bytes.* `strings -n 3 bin/chirality-bin` (last changed at
  `2409f649`) finds exactly the three stem strings §2 names, all from
  `parse.chiral`, and no `lowering/`; its five "raw" strings are names
  (`nb-winsz-raw`, `raw-proc-spawn`). Step 8's `C1` equals the last promoted
  binary because no file it edits is in the compiler's blob
  (`pin-text.chiral:9-10`; the judges and subjects are roots).
- *The sweep grep.* Every token holding t-a-l in any case over the code,
  live-doc and arc classes, less the stem pattern's hits and English words,
  leaves `fractal`, `staleness`, `pivotal`, `Talpin`, `TOFTETALPIN97`,
  `pap/talf` (`lib/evidence/interp.chiral:19`) and `TALx86`, the published
  system: no name of the level escapes the pattern.
- *Collisions.* The code identifiers that begin with `lower` are the four of
  group 1 and `lowerable-prim?`; every other `lower`-initial token
  (`lower-to-upper`, `lower->erase`, `lower_all`, `lowerer`, `lowerme`,
  `lowering-level`, `lowering-image`) is in a comment or a string. The new
  names have no prior holder. The four checker and evaluator messages are
  needled at `opt-census.sh:148`, `tal-check.sh:357` and `M23.old`/`M23.new`
  alone, all in step 5.
- *Old-sense "raw".* Twenty-two lines read against §2:
  `bug-classes.md:442`, `decision-pin-digest.md:28`,
  `decision-program-kinds.md:52`, `:121`, `:124`, `:133`,
  `decision-child-run-deadline.md:146`, `crypto-primitives-arc.md:354`,
  `surface-syntax-arc.md:190`, `:299`, `file-types-arc.md:216`,
  `enforcement-arc.md:849`, `train-of-thought.md:79`, `axis-altitude.md:27`,
  `MAP.md:15`, `status-ledger.md:204`, `coding-agent.md:77`,
  `gate-pin.chiral:3`, `pin-text.chiral:6`, `judge.sh:6`,
  `chirality-machine-arc.md:246`, `substrate-floor-arc.md:189`. Each carries
  the sense and disposition §2 gives it.
- *Ledger-lint.* Read from the checks' code, with no whole-tree run; residue 2
  holds the result.

**FIXes, in place.** (1) The preamble said `:782` read high, low, raw, `:543`
owed a note and the catalog title owed the slug; `2cdcb35b` and `b488906d`
discharged all three, and the HEAD re-check is added. (2) Design citations
moved by the design's own §8 rewrite: `:346-352` to `:336-340`, `:280-294` to
`:268-286` (twice), `:179-183` to `:167-171`, `:363` to `:351`. (3)
Ledger-lint citations: the history excuse `:1600-1640` to `:1597-1641`, the
moved-key table `:1689-1696` to `:1687-1696`. (4) The targets row for
`lower.chiral:30-131` described the superseded §8 (`Low*` take `lowering`);
it now states the current §8's `lower-` rule, which the code agrees with. (5)
The "raw" needle missed eleven in-scope lines: nine judge and subject headers
that wrap "A raw" across lines 2 and 3, `decision-program-kinds.md:47` and
`file-types-arc.md:128`. Gate item 3 would have passed over the nine. The
needle gains `raw is the (module|carrier)` and runs over adjacent-line pairs,
measured at 105 lines (24 live, 33 code, 48 arc); §2, step 8 (99 lines in 43
files) and §4 restate the counts, and M-raw gains a wrapped case. (6) The
judge count reads 28 judges and `e273-i64str-subject` wherever it read 20. (7)
The `tal` allow-list lacked the lines that cite `tal-spec.md` by path
(`chirality-machine-arc.md:82`, `:223`, `lowering-and-emit-arc.md:692`,
`goals/ownership-and-trust.md:142`, `bootstrap.md`, `climb.manifest`) and the
pre-migration key `sys-tal` (`MAP.md:51` among four undated hits); no step
could clear either, so the gate could not go empty. (8) Step 1 named two
`[[tal-spec]]` links where there are three sites and a `related:` entry
(`bug-classes.md:4`), now listed and targeted. (9) §2 filed all of
`docs/arcs/parts/`, `docs/elements/` and `docs/examples/` as history, which is
narrower than Shape N2 (dated cells alone stay) and against ledger-lint's tier
rule. Step 3 now moves the undated path citations there (463 lines in 100
designs, 15 hits in seven pre-build files), classified by `rot_excused`; the
scope table, non-goals, step 3, gate item 2 and M-path follow, and the prose
left as written is stated as a refusal. (10) Step 3 adds the old key to check
X's table on one line, so the sweep keeps a standing detector, and gate item 2
compares X before and after. (11) Residue 2 now states what checks A, G, R,
U, F, X and AI do with the old path. (12) Gate item 6 named P3 to P5 though
step 6 lets steps 4 to 6 share one build; restated, and the items renumbered
where two read 3. (13) The owed list is restated as discharged, with
`CM24`'s "low" prose the one item left.

**FLAGs for the session. Neither blocks.**

1. Prose `tal` outside dated blocks in `docs/arcs/parts/` and in the pre-build
   SPECs and examples. Shape N2's form reaches it; the SPEC as amended moves
   only the paths and records the rest as a refusal. Keep that, or sweep the
   prose in step 7?
2. Check AI goes blind on 57 open `records/` rows whose `- evidence:` cites a
   `lowering/tal` path: after step 3 it skips those paths without a finding,
   and four rows keep no path it can read. Records keep their line content,
   so either AI resolves a moved key through check X's table (the rows then
   read unverified, correctly, since steps 5 and 6 edit those files), or the
   rows stay outside the test. Which?

**Settled by the session, 2026-11-18.** (1) Step 7 sweeps the undated prose
`tal` in `docs/arcs/parts/` and the pre-build SPECs and examples too: the
tier rule counts them live, and a sweep that leaves the old name in live text
is incomplete (Shape N2). The refusal recorded in step 3 is withdrawn for
prose; dated blocks stay as written. (2) Check AI resolves a moved key through
check X's table, so the 57 rows stay under test and read unverified where
steps 5 and 6 edit their files. The lint change is part of step 3. `CM24`'s
"low" prose is fixed at the session's commit.

**Prior art.** As §5 states; this audit searched nothing further, since every
fork it gated is settled inside the tree.

**Next.** Implement step 1. The FLAGs touch steps 3 and 7 and the lint, and
neither blocks step 1 or step 2.
