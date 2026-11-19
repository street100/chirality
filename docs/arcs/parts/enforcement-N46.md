---
row: enforcement/N46
arc: enforcement
title: the raw layer's content rule, refused at load, a `.port` held to its allow-list and a `.chiral` to holding no crossing, with one function every higher view calls on its output
kind: law
origin: new
req: 1
status: audited
updated: 2026-11-18
---

# enforcement/N46: the raw layer's content rule, refused at load

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every module in a blob is judged against its raw shape before
  any of its forms is acted on. A `.port` holds at least one `extern` or
  `porttype`, may also hold `import` and a `data` its own crossings name, and
  holds nothing else. A `.chiral` holds no `extern` and no `porttype`. A refusal
  is a `Reason` value naming the judgment, and the function that judges is the
  one a higher view's parser calls on its own output before that output lowers.
- **Serves:** requirement 1 of [[arcs/enforcement-arc]]
  (`docs/arcs/enforcement-arc.md:43`), "A capability sits at ENFORCED, or its
  ledger row says why it does not", read on the cascade cells through
  [[goals/enforcement]] condition 1. The roster's `req` cell reads `1`.
- **Goal:** [[goals/enforcement]] condition 1 (`docs/goals/enforcement.md:27`),
  and condition 2 by its observable (`:33`): a `Judg` constructor for the class,
  with no gated refusal whose verdict is text. ⚑ *2026-11-18: condition 2 sits at `:40-45`, its observable at `:42-43`; this read `:33` until 2026-11-18. The `.port` half of `records/lenses/problems.md` PRB-19, "the file kind is never checked", is homed here since 2026-11-18 (`:269`); its `.manifest` half is `file-types/K1`.*
- **The ruling it carries out:** [[decisions/decision-program-kinds]] §Amended
  2026-10-02: the raw layer is two shapes (`docs/decisions/decision-program-kinds.md:124-157`),
  and its homing, *"Need to pre-mint these parts and home in enforcement"*
  (`:134-135`). ⚑ *2026-11-18: the amendment, with its 2026-10-03 data clause, now runs `:124-164`, the final table at `:157-160`; this read `:124-157` until 2026-11-18. The census rule the author ruled 2026-10-03, [[decisions/decision-census-gates]] (`docs/decisions/decision-census-gates.md:32-51`), names this row's `.chiral` count among the gates it reaches (`:66-68`); §5 question 5 and R8 carry it.*

## 2. What the tree holds

Measured 2026-10-02 at `288c4f7`. ⚑ *Re-taken 2026-11-18 at `6f08b699` by the design audit: each citation below carries its line at HEAD in a dated note, and what the tree gained since is in §7 at the end.*

- **Bank:** [[banks/port]] homes the porttype (Shard 1) and the extern (Shard 2)
  in *"the nine registries under `lib/ports/`"* (`docs/banks/port.md:103-106`,
  `:122-123`), and states no rule about what else a registry may hold.
  [[banks/module]] reads a file as a module; it has no shard for a file's shape.
  So the concept is a placement rule over two built shards, and the bank holds
  the shards. The rule itself is unbuilt: `MAP.md:11` states `.port`'s test,
  *"declarations only, zero lambdas, at least one extern or porttype"*, and
  `.planning/FORM-INVENTORY.md:840` measured it held by habit with no check. ⚑ *2026-11-18: that citation is agent tier; the human-tier authority is `records/lenses/problems.md` PRB-19 (`:257-270`), which measured a `.port` holding a `def` passing `chirality check` at exit 0, re-run as §7 probe P1.*

| what exists | where | rung | reached by |
|---|---|---|---|
| the two raw shapes, ruled | `docs/decisions/decision-program-kinds.md:150-157` ⚑ *`:150-160` at `6f08b699`* | DESIGNED | nothing |
| `.port`'s structural test, stated | `MAP.md:11` | DESIGNED | nothing |
| the extension, known to both providers | `bin/chirality-resolve.sh:65`, `:180-182`; `lib/module/resolve.chiral:112-113` (`Mod`'s `path`), `:221-245` ⚑ *`Mod` at `:117-118`, `try-exts` at `:223-251` since; the shell lines hold* | IMPLEMENTED | every resolve |
| the extension dropped at concatenation | `bin/chirality-resolve.sh:254-258`; `lib/module/resolve.chiral:347-357` emits `name` alone ⚑ *`concat-mods` at `:352-361`* | IMPLEMENTED | every blob |
| the declared extent marker, one argument | `lib/surface/parse.chiral:1238-1259`; refuses a second argument as `k-extent-shape` ⚑ *`handle-end-module` at `:1343-1361`, the refusal at `:1359-1361`, `KErr`'s arm at `:1203`* | ENFORCED (E161) | every blob |
| the root extent, unmarked to EOF | `bin/chirality-resolve.sh:299-305`; `lib/module/resolve.chiral:380-404` ⚑ *`bundle-src` and its note at `:385-406`* | IMPLEMENTED | every root |
| the hoisted install, then the linear pass | `lib/surface/parse.chiral:1431-1466` ⚑ *`load-source` at `:1546-1582`. The shipping compile runs its twin, `load-source-batched` (`lib/module/load-batch.chiral:96-124`, called at `lib/lowering/compile-front.chiral:519`), with the same three phases; this row named one entry until 2026-11-18* | ENFORCED | every compile |
| the per-form dispatch on the head | `lib/surface/parse.chiral:1265-1307` ⚑ *`load-form` at `:1371-1412`* | ENFORCED | every compile |
| `cat-fenced`, the precedent | `lib/module/loader.chiral:295-301` ⚑ *`:298-305`* | ENFORCED (E161) | at extent close, `parse.chiral:1218`, `:1252`, `:1465` ⚑ *`:1323`, `:1357`, `:1580` and `lib/module/load-batch.chiral:83`* |
| the charge list a sheet is built from | `lib/module/loader.chiral:374` (`sig-charge`), `:248-254` ⚑ *`sig-charge` at `:377-379`, `build-sheet` at `:248-257`* | ENFORCED | only while a coordinate is open |
| the `Judg` register | `lib/typing/diag.chiral:99-113`, 38 constructors ⚑ *`:101-121`, 50 constructors at `6f08b699`* | ENFORCED | `r-judged` at `:139` ⚑ *`:147`* |
| `Subject` | `lib/typing/diag.chiral:80-92`, twelve arms, none a module ⚑ *`:80-94`, fourteen arms, still none a module* | ENFORCED | every `Reason` |
| one arm per judgment, subject the form's name | `jg-extern-pure-crossing`, `lib/typing/diag.chiral:112` (E204) ⚑ *`:116`* | ENFORCED | Phase 37 |
| `.port`'s check, rostered on the view | `file-types/K5` (`docs/arcs/file-types-arc.md`) | none | open |
| a census root outside the closure | `prog/shape-census.prog`, `tools/test/shape-census.sh:2-3` (E201) | IMPLEMENTED | held out of the suite on the census-pin row |

**Reading 1, where the judgment can run.** The compiler is `Str -> ELF` and sees
no file. The provider knows each module's extension and drops it: the shell emit
loop writes `(end-module "<key>")` (`bin/chirality-resolve.sh:257`), and the
native `concat-mods` reads `(mod name _ src)` and discards the path that holds
the extension (`lib/module/resolve.chiral:352`, ⚑ *`:357` at `6f08b699`*). The root gets no marker
(`bin/chirality-resolve.sh:299-305`). **So the kind is lost before the loader
runs, and nothing downstream can recover it.** The charge list cannot stand in:
`sig-charge` charges only while a coordinate is open (`lib/module/loader.chiral:140`, `:362`; ⚑ *`:141-143`, `:375` at `6f08b699`*),
and 0 of the 9 `lib/ports/*.port` files declare a `(module ...)` form, so a
port module builds no sheet and `cat-fenced` never sees it.

**Reading 2, the precedent's own verdict is text.** `cat-fenced` returns a
`SheetErr` value, and every call site renders it with `sh-msg` and relays the
string: `(step-err (sh-msg e))` at `lib/surface/parse.chiral:1218` and `:1252`,
`(r-relayed (rl-shape) (sh-msg e))` at `:1465` (⚑ *at `6f08b699`: `:1323`, `:1357`, `:1580`, and `lib/module/load-batch.chiral:83` on the shipping path*). The precedent supplies the site
and the timing. Its verdict shape is what condition 2 counts against.

**Reading 3, the forms in the nine sheets.** Counted by toplevel head:

| file | `import` | `porttype` | `extern` | `data` | other |
|---|---|---|---|---|---|
| `clock.port` | 1 | 3 | 5 | 3 | 0 |
| `fd.port` | 1 | 1 | 5 | 0 | 0 |
| `file.port` | 1 | 0 | 2 ⚑ *3 since E240 added `open-ro` (`lib/ports/file.port:16`)* | 0 | 0 |
| `pool.port` | 2 | 1 | 4 | 2 | 0 |
| `process.port` | 1 | 0 | 6 | 0 | 0 |
| `pty.port` | 1 | 1 | 9 | 2 | 0 |
| `sock.port` | 2 | 2 | 12 | 8 | 0 |
| `stdio.port` | 1 | 0 | 3 | 0 | 0 |
| `tty.port` | 1 | 0 | 5 | 3 | 0 |
| total | 11 | 8 | 51 ⚑ *52* | 18 | 0 |

**Reading 4, the data clause, measured against three readings.** Each `data`
in a port file, and the crossing in the same file whose signature names it:

| file | data | named by | direct | through a named data | holds a porttype of its file |
|---|---|---|---|---|---|
| `clock.port:21` | `TimeR` | `time-mono` `:32` | yes | yes | yes |
| `clock.port:24` | `SleepR` | `sleep-ms` `:33` | yes | yes | yes |
| `clock.port:28` | `EnvR` | `env-view` `:34` | yes | yes | yes |
| `pool.port:15` | `PoolR` | `pool-create` `:26` | yes | yes | yes |
| `pool.port:19` | `PoolReadR` | `pool-read` `:30` | yes | yes | yes |
| `pty.port:19` | `PtyAcqR` | none | **no** | **no** | yes |
| `pty.port:25` | `PtyReadR` | `pty-read` `:37` | yes | yes | yes |
| `sock.port:22` | `RecvR` | `sock-recv` `:69` | yes | yes | yes |
| `sock.port:27` | `Poll2R` | `poll2` `:71` | yes | yes | yes |
| `sock.port:28` | `AccR` | `sock-accept` `:65` | yes | yes | yes |
| `sock.port:31` | `ConnR` | `sock-connect` `:54`, `nb-sock-connect-in` `:60` | yes | yes | yes |
| `sock.port:38` | `SockPairR` | `socketpair` `:63` | yes | yes | yes |
| `sock.port:41` | `LisR` | `sock-listen` `:64` | yes | yes | yes |
| `sock.port:44` | `SendR` | `sock-send` `:67` | yes | yes | yes |
| `sock.port:50` | `SendFdR` | `sock-send-fd` `:68` | yes | yes | yes (`Fd` by import) |
| `tty.port:13` | `Key` | none | **no** | **no** | **no** |
| `tty.port:22` | `KeySeq` | none | **no** | **no** | **no** |
| `tty.port:23` | `Keymap` | none | **no** | **no** | **no** |

Direct: 14 of 18. Transitive through the file's other `data`: 14 of 18, since
the one chain among them, `Keymap` to `KeySeq` to `Key`, starts at a type no
crossing names. A third reading, a `data` whose fields hold a porttype, admits
`PtyAcqR` and reaches 15. **No computable reading admits all 18.** The ruling's
premise, *"each a shape a crossing in the same file takes or returns"*
(`docs/decisions/decision-program-kinds.md:143-145`), is false for four.
`PtyAcqR` is the return type of `open-pty-cap`, a `def` at
`lib/capability/session.chiral:31`. `Key`, `KeySeq` and `Keymap` are the
editor's key vocabulary: `read-key` returns `Bytes` (`lib/ports/tty.port:25`),
and every consumer sits under `prog/scriba/`, 13 files by a word grep over
the type and constructor names.

**Reading 5, the `.chiral` arm's population.** Toplevel `extern` and `porttype`
over tracked `.chiral`, `.prog`, `.port` and `.manifest` files outside
`lib/ports/`: 80 externs in 24 files, 10 `.chiral` and 14 `.prog`, 35 of them
in `lib/prelude/prelude.chiral`; 8 porttypes in 8 of those files
(`lib/capability/secret.chiral:21`, `prog/prapanca/backend.chiral:32`, five
fixtures under `prog/samples/`, one under `tools/test/samples/`). No
`.manifest` holds either. Ten of the 24 are refusal or acceptance fixtures
(`prog/samples/e124_*`, `e204_reject_*`, `e106_*`, `e123_*`, `e42_*`,
`tools/test/samples/e145_*`) that declare their crossings locally on purpose. ⚑ *Re-counted 2026-11-18 at `6f08b699` with the same head walk: 305 externs in 113 files and 27 porttypes in 27 files, 115 files outside `.port` in all. Twelve tree modules hold 76 externs and 2 porttypes, the ten above plus `lib/memory/buf.chiral` (23, E259) and `lib/memory/seal.chiral` (1, E258); 103 fixtures, 54 `.chiral` and 49 `.prog`, hold the other 229 externs and 25 porttypes. Still no `.manifest` holds either. This read 80 in 24 files until 2026-11-18.*

**Reading 6, the providers' agreement.** Both providers say they are *"pinned
against each other AND against a fixed expected blob"*
(`lib/module/resolve.chiral:343-346`, ⚑ *`:348-351`*; `bin/chirality-resolve.sh:252-253`). No
script under `tools/test/` names `concat-mods`, `bundle-src` or `prog/resolve`,
and the anchor `tools/test/samples/e170_fixed_digest.prog:55` (⚑ *`:58` at `6f08b699`*) names,
`scaffold/tests/fixed/end-module-prelude.txt`, does not exist. A change to the
marker therefore lands with no differential behind it today. ⚑ *2026-11-18: still true. `tools/test/guard-audit.sh` builds `prog/resolve.prog` for E314's R25, on a blank line only (`prog/gate-guard-audit.chiral:164`), and `E331`'s SPEC, specced and unbuilt, plans an R7 that pins both providers' blobs byte-identical on one marked-import root.*

**Drift against the dispatch prompt and the row.**

| claim | measured | |
|---|---|---|
| `cat-fenced` at `lib/module/loader.chiral:295-300` | `:295-301`; the `def` closes on `:301` | one line |
| the `Judg` register at `lib/typing/diag.chiral:99-113`, 38 constructors | holds | none |
| 51 externs in `lib/ports/*.port`; 80 in 24 files elsewhere, 35 the prelude's; 8 porttypes outside; 18 `data` in 5 of 9; every port file imports | all hold at `288c4f7` | none |
| the `.port` arm passes on all 9 files today | it passes the `def`, `lam` and crossing-presence clauses; the ruled data clause refuses `pty.port` and `tty.port` | **four forms** |
| the row cites the view sentence at `decision-program-kinds.md:142-144` | `288c4f7` inserted the data clause; the sentence sits at `:155-157` and the first table at `:137-140` ⚑ *at `6f08b699` the sentence sits at `:162-164`; the first table holds* | citation only |

## 3. The delta

1. **A kind carrier.** The loader cannot judge a shape it is never told. Each
   provider must write the extension it resolved into the marker it already
   emits, and the loader must read it.
2. **The judging function.** A pure function from a kind and a module's
   toplevel forms to a verdict: the `.port` allow-list, crossing presence, the
   data clause's closure, and the `.chiral` deny-list. Nothing in the tree
   computes any of the four.
3. **The call site.** A pass over the read blob that segments it at the
   markers and judges each segment before `load-source`'s step 1. ⚑ *2026-11-18: claimed in part. `E331` (`enforcement/N53`, specced) builds `scope-plan`, a pre-scan over the read blob giving each extent's key, its imports and each form's key, run at the start of step 1 in both `load-source` and `load-source-batched` (`docs/elements/specs/E331-import-scope-SPEC.md:292-304`, §3 step 2). This element's pass is that plan with each extent's kind added, judged before the plan installs anything; it builds no second segmenter. Whichever lands first builds the pass, and the other rebases on it.*
4. **The vocabulary.** Four `Judg` arms and one `Subject` arm, since `Subject`
   cannot name a module and a port with no crossing has only its module as
   evidence.
5. **The four unnamed `data` forms** leave their port files, or the ruling
   moves. NEEDS-AUTHOR 1. ⚑ *Ruled 2026-10-03, (a): they move, as the first landing step (`records/author-calls.md:613`). Still in place at `6f08b699`.*
6. **A gate**, a phase with a positive and a negative fixture per arm, a run
   mutant per arm, a provider-agreement row over the new field, and the
   `.chiral` arm's count printed while it waits. ⚑ *2026-11-18: the gate is a native judge on E208's floor (`records/author-calls.md:545`, `:546`, `:698`), and the count is a census under [[decisions/decision-census-gates]]: every site fixed or listed in a residue file with its reason and owning row, read by `gj-residue` (`lib/evidence/gate-judge.chiral:349`). It read "printed while it waits" until 2026-11-18.*
7. **The `.chiral` arm's turn-on** once `enforcement/N47` and
   `tool-authority/TA15` bring its count to zero. ⚑ *2026-11-18: when the residue file is empty, which also needs owners for the 24 known-key externs E258 and E259 placed in `.chiral` (§6, Needed and unrostered).*

**Verdict:** a real delta. Nothing judges either shape today. ⚑ *Re-measured 2026-11-18: no `RawKind`, `raw-judge` or `jg-port-*` exists under `lib/`, `prog/`, `tools/` or `bin/`; §7 probe P1.*

## 4. The shapes

Three axes. The data clause's reading is §2 Reading 4 and §5 question 1.

### Axis 1: where the judgment runs

#### Shape A: a pre-pass over the read forms
- **Form:** `load-source` reads the blob, segments the form list at the
  `end-module` markers, and runs `raw-judge` on each segment with its kind
  before step 1's porttype install (`lib/surface/parse.chiral:1436-1438`; ⚑ *`:1551`, and `lib/module/load-batch.chiral:103` on the shipping path: the pass runs in both entries, as `E331`'s `scope-plan` does*). The
  judge is pure, `(-> RawKind (List Sexp) (Maybe Reason))`, in a module the
  loader, a census root and a view's parser can each import. ⚑ *2026-11-18: not the census root. A native judge's import closure holds no module that defines what it judges (`records/author-calls.md:545`, ruled 2026-10-03), so the gate and its census read extents with `lib/evidence/blob-owner.chiral` (E219, built; `bo-split`, `:126-140`) and their own head test, and `raw-judge` is imported by the loader and the views alone.*
- **Costs:** one walk over the toplevel forms per compile, plus a closure over
  each port segment's `data` names, linear in the forms. A new module.
- **Forbids:** acting on any form of a module whose shape is wrong. This is
  the decision's own principle, *"a file's kind is part of its input, so it is
  checked before any form is acted on"* (`docs/decisions/decision-program-kinds.md:174-175`, ⚑ *`:181-182` at `6f08b699`*,
  [[records/findings]] FD-67 at `records/findings.md:2308`).

#### Shape B: at extent close, beside `cat-fenced`
- **Form:** the linear pass keeps a per-extent tally of heads and names in
  `SrcSt`, and `handle-end-module` judges it where `close-sheet` fences.
- **Costs:** a tally that must exist with no coordinate open, since no port
  declares one (§2 Reading 1), so it duplicates the charge list on a second
  path. The data and porttype forms are already installed by then
  (`parse.chiral:1439-1453`; ⚑ *`:1551-1563`*).
- **Forbids:** nothing Shape A forbids, and it judges after two install phases
  have acted on the forms.

#### Shape C: in the providers
- **Form:** each provider judges a module's source before it concatenates.
- **Costs:** the judgment twice, once in bash. A third provider, which the
  shell header invites (`bin/chirality-resolve.sh:6-8`), drops it.
- **Forbids:** nothing once a provider is swapped. Out.

#### Shape D: a carrier per shape
- **Form:** the reader yields a `PortUnit` of `extern`, `porttype`, `import`
  and `data` items, or a `ChiralUnit` with no crossing item, so a forbidden
  form has no constructor.
- **Costs:** a typed toplevel sum between the reader and `load-form`, which
  dispatches on `Sexp` heads today (`parse.chiral:1265-1307`; ⚑ *`:1371-1412`*): a front-end
  rewrite. The data clause relates forms to each other, so the unit still
  needs a check no constructor can carry.
- **Forbids:** an unjudged unit reaching the loader. That guarantee belongs to
  a view's output type, which is `surface-syntax/SY3`'s.

### Axis 2: the kind carrier

#### Shape K1: the marker carries the kind
- **Form:** `(end-module "<key>" <kind>)`, `<kind>` one of `port`, `chiral`,
  `manifest`, written by both providers from the extension they resolved. An
  unmarked extent, the root or a `B1 < file`, reads as `chiral`.
- **Costs:** ⚑ *2026-11-18, added: two line-anchored marker readers that match one argument only, `tools/test/registration.sh:55` and `tools/test/shape-census.sh:187`, each widened to the optional kind; `blob-owner`'s `bo-end-key` reads item 1 and tolerates a second (`lib/evidence/blob-owner.chiral:118-122`); `E331` edits `handle-end-module` too (`docs/elements/specs/E331-import-scope-SPEC.md:61`).* A two-provider edit, `handle-end-module`'s arity, a bootstrap
  order for the shipped binary, and a provider-agreement row (§2 Reading 6).
- **Forbids:** a module reaching the loader with its kind unstated.

#### Shape K2: a begin marker
- **Form:** `(begin-module "<key>" <kind>)` before each module.
- **Costs:** a second marker E161 ruled unneeded
  (`lib/module/loader.chiral:123-124`; ⚑ *`:126-127`*). **Forbids:** the same as K1.

#### Shape K3: the extension inside the key
- **Form:** `(end-module "ports/sock.port")`.
- **Costs:** `k-extent-name` compares the marker against a coordinate's name
  (`lib/surface/parse.chiral:1249-1250`; ⚑ *`:1354-1355`*), which carries no extension. Out.

#### Shape K4: a kind stated inside the file
- **Form:** a header form each file writes.
- **Costs:** every file edited, and the decision leaves *"how a file names its
  kind"* open (`docs/decisions/decision-program-kinds.md:183-184`; ⚑ *`:190-191`*).
  **Forbids:** a provider misreporting a kind.

### Axis 3: the vocabulary

#### Shape V1: one `Judg` arm per refusal, the subject the offending form
- **Form:** `jg-port-no-crossing`, `jg-port-foreign-form`,
  `jg-port-data-unnamed`, `jg-raw-crossing`, each under `r-judged`. `Subject`
  gains `subj-module`.
- **Costs:** four arms and one subject arm; four renderings.
- **Forbids:** a refusal that does not say which rule.

#### Shape V2: one `Reason` constructor carrying a sub-sum
- **Form:** `(r-raw (module Str) (kind RawKind) (why RawWhy))`.
- **Costs:** a new evidence shape and a sub-sum outside `Judg`, so CK26's per-arm
  count misses it. **Forbids:** the same, and carries the module on every arm.

## 5. The call

- **Chosen:** Shape A with K1 and V1. A runs the judgment where the decision's
  own principle puts it, before any form is acted on, and its pure function is
  the one a view can call. K1 changes one form the providers already write and
  keeps E161's single marker. V1 follows the house rule that a judgment whose
  evidence is its subject shares `r-judged` (`lib/typing/diag.chiral:13-17`)
  and E204's precedent of one arm with the form's name as subject.

**The six questions.**

1. **Where the judgment runs.** At load, per module, keyed by the kind on its
   marker, in a pre-pass over the read blob. The kind is lost today at
   concatenation (§2 Reading 1). K1 carries it.
2. **The vocabulary.** Four nullary `Judg` arms (38 to 42; ⚑ *50 to 54 at `6f08b699`*), one per refusal,
   and one `Subject` arm:
   - `jg-port-no-crossing`, subject `subj-module key`: a `.port` with no
     `extern` and no `porttype`.
   - `jg-port-foreign-form`, subject `subj-def n` for a `def` or `declare`,
     `subj-module key` for any other head: a `.port` holding a form outside
     its allow-list. The ruling's `lam` falls here, since a toplevel `lam` has
     no head of its own and sits inside a `def`.
   - `jg-port-data-unnamed`, subject `subj-data n`: a `data` no crossing in
     its file names.
   - `jg-raw-crossing`, subject `subj-extern n` or `subj-atom n` for a
     porttype: a `.chiral`, or a view's raw output, binding a crossing.
   One run mutant per arm, as `checker-core/CK26` asks.
3. **The data clause.** No reading admits all 18 (§2 Reading 4). Carried as
   NEEDS-AUTHOR 1, with the transitive reading recommended.
4. **The views' check.** `raw-judge` is exported from its own module. A view's
   parser hands it the view's raw output as a toplevel form list before
   lowering. Today `.prog` and `.manifest` lower by identity, so the root
   segment and every `.manifest` segment meet the `.chiral` arm in the loader
   itself. The seams, none taken:
   - `surface-syntax/SY3` owns the coder front end's call. Its row produces
     `Surf`, so the call needs the raw form list `surface-syntax/SY4`'s
     coder-to-raw direction already produces.
   - `file-types/K5`'s check is this element's `.port` arm, the view being the
     identity. K5 keeps the view and its translation statement.
   - `file-types/K4` holds raw `.chiral` to `file-types/M1`'s schema. This
     element is that schema's crossing clause, and K4 composes it.
   - `file-types/K6` judges `.prog`'s own content, the entry first. This
     element judges what `.prog` lowers to, after.
5. **Turn-on order.** The `.chiral` arm lands built and gated off, its count
   printed. It cannot land with the files moved without taking
   `enforcement/N47`'s and `tool-authority/TA15`'s scope. Following the
   census-pin row's recommendation (`records/author-calls.md:551`), the gate
   pins what the requirement gates (the nine sheets accepted, each fixture
   refused by its named arm) and prints the `.chiral` count with its date. The
   loader consults the `.port` arms from the first build step. The turn-on is
   the element's last step, run when the printed count reads zero, and the
   element reads `built` only after it. ⚑ *2026-11-18: `:551` is ruled, the other way: [[decisions/decision-census-gates]] (`docs/decisions/decision-census-gates.md:32-51`) accounts for every site and blocks on anything unaccounted, and names this count (`:66-68`). So the gate lists every site the `.chiral` arm would refuse in a residue file, each with its `file:line`, why it stands and the roster row that owns its fix, and blocks on an unlisted site, a stale entry, or an entry with no reason or owner. Nothing is printed for citing by date and no number is pinned. The turn-on runs when the residue file is empty, and deletes it. This read "prints the `.chiral` count with its date" until 2026-11-18.*
6. **The gate.** One script, one phase, rows and mutants in §6. ⚑ *2026-11-18: one native judge and its front end, one phase (§6, the gate line).*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The data clause: four of 18 port `data` forms are named by no crossing in their file, so the ruled rule refuses `pty.port` and `tty.port` today | ⚑ RULED 2026-10-03, (a): *"A"* | §2 Reading 4. Recommendation: hold the rule as ruled. Take the transitive reading, a `data` a crossing in the file names or a field of such a `data` names; it agrees with the direct reading on all 18 and matches the ruling's heading, *"a port keeps the types its own crossings use"*. Move the four as this element's first landing step: `PtyAcqR` beside its producer at `lib/capability/session.chiral:31`, and `Key`, `KeySeq`, `Keymap` into a module of their own, whose home the SPEC fixes from the 13 consumers |
| 2 | How the loader learns a module's kind | RESOLVED | Shape K1. For the raw layer the kind is the extension, which the ruled table names (`docs/decisions/decision-program-kinds.md:150-153`). The general question, extension or in-file statement, stays the decision's (`:183-184`) and is unrostered. ⚑ *At `6f08b699`: the table at `:157-160`, the open question at `:190-191`* |
| 3 | Whether `.port`'s table is an allow-list | RESOLVED | The proposition the author accepted reads *"and nothing else"* (`docs/decisions/decision-program-kinds.md:146-147`). So `declare`, `module`, `target` and `profile` are refused in a `.port`. 0 of 9 sheets hold any. ⚑ *2026-11-18: still 0 of 9, and 0 in the one fixture `.port`, `tools/test/samples/e219/e219fx/port.port`. An `import` carrying `E331`'s `carry` mark (`records/author-calls.md:732`, ruled 2026-10-14) is an `import` and is admitted* |
| 4 | What counts as a crossing for the data clause and for crossing presence | RESOLVED | `extern` and `porttype`, per *"only declares crossings, `extern` and `porttype`"* (`:126-127`) |
| 5 | What an unmarked extent reads as | RESOLVED | `chiral`. Every view lowers to it, and *"a `.prog` lowers by identity"* (roster row). A `.port` reaches the loader marked when its file sits on a search root (`bin/chirality-resolve.sh:275-292`) |
| 6 | Landing the `.chiral` arm | RESOLVED | Gated off with its count printed, per the census-pin row's recommendation (`records/author-calls.md:551`, `unreviewed`). The turn-on waits on `enforcement/N47` and `tool-authority/TA15`. ⚑ *2026-11-18: `:551` was ruled 2026-10-03 against that recommendation. Gated off, every site accounted for in a residue file and the gate blocking on anything unaccounted, per [[decisions/decision-census-gates]] `:32-51`, which names this count at `:66-68`. The turn-on waits on an empty residue: `enforcement/N47`, `tool-authority/TA15`, and owners for the E258 and E259 externs (§7)* |
| 7 | The views' call sites | DEFERRED | `surface-syntax/SY3`, `surface-syntax/SY4`, `file-types/K4`, `file-types/K5`, `file-types/K6` |

## 6. The mint packet

- **Elements:** one. Both arms and the views' check are one judgment over a
  module's toplevel forms keyed by its kind, the carrier exists only for that
  judgment, and the data clause binds the `.port` arm to the forms it moves.
  They constrain each other.
- **Band:** none. `E184-E189` is spent and bands are advisory (`docs/decisions/decision-lane-split.md:39-49`); `--mint` takes the next free.
- **Catalog row:** ⚑ *Rewritten 2026-11-18: both loader entries, the transitive data clause, the residue census, `:124-164`, and PRB-19 in place of an agent-tier citation; backticks unescaped.*
  `| E<NN> | **The raw layer's content rule, refused at load.** Each provider writes the extension it resolved into the module's `end-module` marker, and both loader entries, `load-source` and `load-source-batched`, judge every extent of the read blob before any form installs: a `.port` holds at least one `extern` or `porttype`, may hold `import` and a `data` its crossings name or such a `data`'s fields name, and holds nothing else; a `.chiral`, and an unmarked root, holds no `extern` and no `porttype`. `raw-judge` is the function a higher view's parser calls on its own output. The `.chiral` arm lands off with every site it would refuse listed in a residue census, and turns on when the residue is empty | law | none | internal | `docs/decisions/decision-program-kinds.md:124-164` rules the raw layer as two shapes and nothing checks either (`records/lenses/problems.md` PRB-19) | SH |`
- **Ledger row:** ⚑ *Rewritten 2026-11-18: it read "refuses 24 files" and "until N47 and TA15 bring it to zero".*
  `| E<NN> | raw-shape | design | **The raw layer's two shapes, judged at load.** The `.port` arms refuse 4 `data` forms in 2 sheets today, moved out as the first landing step; the `.chiral` arm would refuse 115 files today, 12 tree modules and 103 fixtures, and lands off with every site in a residue census read by a native judge on E208's floor, turning on when the residue is empty. Modules: `module/raw-shape`, `surface/parse`, `module/load-batch`, `module/resolve`, `typing/diag`. | `enforcement/N46`, EN-43 | SH |`
- **Gate:** `tools/test/raw-shape.sh` at the first free phase, 38 at `288c4f7` (34 and 35 are claimed by E201 and E202). ⚑ *2026-11-18: every gate is chirality (`records/author-calls.md:545`, `:546`), so the judge is a raw entry module, `prog/gate-raw-shape.chiral`, its crossings imported from `.port` files (`:698`), built by `tools/test/judge.sh`'s `judge_build` with the promoted binary; `tools/test/raw-shape.sh` keeps the build half and judges nothing. The residue file is a `.chiral` data module, `tools/test/census/raw-chiral.chiral`, on `tools/test/census/gate-reach.chiral`'s pattern. 38 is registered since; the phase is numbered at SPEC.*
  The judge reads extents with `blob-owner`, never with `raw-judge` (§4 Shape A).

| row | asserts | arm |
|---|---|---|
| R1 | the nine `lib/ports/*.port` sheets load, each judged `port` | all `.port` arms, positive |
| R2 | a sample `.port` with no crossing is refused, `jg-port-no-crossing` | 1 |
| R3 | a sample `.port` holding a `def` is refused, `jg-port-foreign-form` | 2 |
| R4 | a sample `.port` holding a `data` no crossing names is refused, `jg-port-data-unnamed`; a `data` reached through another `data` loads | 3 |
| R5 | a sample `.chiral` holding `def`, `data` and `declare` and importing a port loads | 4, positive |
| R6 | a sample `.chiral` holding an `extern` is refused, `jg-raw-crossing`; before turn-on through the census root, after it through the loader | 4 |
| R7 | both providers write the same kind field over a blob holding a `.port`, a `.chiral` and a `.manifest` | the carrier |
| R8 | ⚑ *rewritten 2026-11-18; it read "prints `raw-census chiral-refused=<files> forms=<n>` with its date; pinned only at zero, after turn-on"*: every `extern` and `porttype` site in an extent read as `chiral`, over every tracked root, is listed in the residue file with its `file:line`, why it stands and its owning row, by `gj-residue` (`lib/evidence/gate-judge.chiral:349`); an unlisted site, a stale entry and an entry with no reason or owner each block, and the failure prints the tree view of [[decisions/decision-census-gates]] `:48-51`. The turn-on deletes the file | the `.chiral` count |

| mutant | change | reddens |
|---|---|---|
| M1 | `jg-port-no-crossing`'s refusal site returns none | R2 |
| M2 | `jg-port-foreign-form`'s refusal site returns none | R3 |
| M3 | the data clause admits every `data` | R4 |
| M4 | `jg-raw-crossing`'s refusal site returns none | R6 |
| M5 | the marker's kind ignored, every segment read as `chiral` | R1 |
| M6 | the native provider writes `chiral` for a `.port` | R7 |
| M7 | ⚑ *added 2026-11-18:* the census reader skips `porttype` heads | R8, each `porttype` entry read stale |

- **Size:** about 16 to 22 files and 550 to 700 lines, from the parts §3
  names. A new `lib/module/raw-shape.chiral` at 120 to 160 lines (segmenter,
  `RawKind`, the four judgments, the data closure). `lib/typing/diag.chiral`
  four `Judg` arms, one `Subject` arm and their renderings, about 25.
  `lib/surface/parse.chiral` about 20: `handle-end-module`'s second argument and
  the pre-pass call in `load-source`. `lib/module/resolve.chiral` about 8 and
  `bin/chirality-resolve.sh` about 3, the kind from the path each already
  holds. The four `data` forms out of `lib/ports/pty.port` and
  `lib/ports/tty.port`, into `lib/capability/session.chiral` and one new
  module, with the importers the SPEC counts among 13 scriba files. A census
  root at about 60 lines on `prog/shape-census.prog`'s pattern. The gate at
  about 220 lines with six fixtures of about 8 lines each. The turn-on step at
  about 5 lines. **Bootstrap:** compiler source, so the build rule and a
  fixpoint (`docs/definitions/working-discipline.md:15-40`). The compiler
  accepts the two-argument marker and rebuilds to `C1 == C2` before either
  provider writes it, since the shipped binary refuses a second argument as
  `k-extent-shape`. **Emission:** the judgment reads and refuses and emits
  nothing, so an accepted program's bytes do not move. ⚑ *2026-11-18, the size moves: the segmenter is `E331`'s `scope-plan` with a kind added, about 15 lines in place of 40; `lib/module/load-batch.chiral` about 6 for the second entry; the two marker readers, `tools/test/registration.sh:55` and `tools/test/shape-census.sh:187`, a line each; the gate is a native judge of about 300 lines beside a front end of about 60, in place of a 220-line script; the residue file about 340 lines, one entry per site (305 externs and 27 porttypes at `6f08b699`), each entry deleted as its owner moves the site. About 20 to 26 files and 900 to 1,100 lines. The second argument refused by the shipped binary is §7 probe P2.*
- **Related:** [[decisions/decision-program-kinds]], [[arcs/parts/enforcement-N27]],
  [[banks/port]], [[banks/module]]. ⚑ *Added 2026-11-18:* `E331` (`enforcement/N53`, its `scope-plan` and `handle-end-module` edit; the two promotions serialize, and the one landing second rebases on the first), `E219` (`blob-owner`, the census's reader), `E208` (the judge floor, `gj-residue`), [[decisions/decision-census-gates]], `records/lenses/problems.md` PRB-19.

### NEEDS-AUTHOR

⚑ **Ruled 2026-10-03: (a).** The author: *"A"*. The four forms move out as this element's first landing step, and the clause takes the transitive reading. Recorded in [[decisions/decision-program-kinds]]. The question as put stands below.

1. **The data clause's premise is false for four forms.** *In plain words:* the
   ruling lets a port file keep a data type when one of its own crossings uses
   it, and was agreed on the reading that every data type in the port files is
   used that way. Four are used by none. `PtyAcqR` in `lib/ports/pty.port:19` is
   returned by an ordinary function in `lib/capability/session.chiral:31`, and
   `Key`, `KeySeq` and `Keymap` in `lib/ports/tty.port:13-23` are the text
   editor's key types. *Options:* (a) hold the rule and move the four out as
   this element's first step; (b) widen the rule to admit any `data` in a port
   file; (c) land the data clause gated off like the `.chiral` arm. *Recommended:*
   (a), with the transitive reading, a `data` a crossing names or one that such
   a `data`'s fields name. It agrees with the direct reading on all 18 forms and
   keeps a crossing's result type whole inside its port. Option (b) reopens the
   ruling, and (c) leaves four forms the rule already refuses with nothing
   moving them.

### Needed and unrostered

| need | measured | owner |
|---|---|---|
| how a file names its kind, extension or in-file statement, for the views and `.m.<facet>` | `docs/decisions/decision-program-kinds.md:183-184` (⚑ *`:190-191`*) leaves it open; no register row names it | an `author-calls` row, opened clerically |
| `tool-authority/TA15`'s *"or named exempt with its reason"* branch | the 2026-10-02 ruling admits no exempt crossing in a `.chiral` (`docs/decisions/decision-program-kinds.md:153`, ⚑ *`:160`*); TA15 opened 2026-10-01; ⚑ *not yet revisited at 2026-11-18, its row still counting 67 crossings in 20 files* | a `revisit` of `tool-authority/TA15` against the ruling |
| `file-types/K5`'s check half | it is this element's `.port` arm; the ruling homed the raw layer in enforcement (`:134-135`) | a `revisit` of `file-types/K5`, RESCOPE to the view and its translation |
| the two providers' differential | no gate pins `concat-mods` against the shell emit loop; the anchor `tools/test/samples/e170_fixed_digest.prog:55` names is absent | R7 covers the kind field alone; the whole-blob differential has no row. ⚑ *2026-11-18: the anchor's line is `:58`; `E331`'s planned R7 pins both providers byte-identical on one marked-import root (`docs/elements/specs/E331-import-scope-SPEC.md:350`), a differential over one blob, and still no row pins the emit loops over the tree* |
| `cat-fenced`'s verdict as text | relayed through `sh-msg` at `lib/surface/parse.chiral:1218`, `:1252`, `:1465` (⚑ *`:1323`, `:1357`, `:1580`, `lib/module/load-batch.chiral:83`*) | a row against goal condition 2, or one of the four text verdicts it counts unrostered |
| the ten fixtures that declare crossings locally | `prog/samples/e124_*`, `e204_reject_*` and four more (§2 Reading 5); E204's Phase 37 asserts a refusal one of them carries | `tool-authority/TA15`'s rest, each fixture's crossing moved into a fixture `.port` on a search root. ⚑ *2026-11-18: 103 fixtures now, 54 `.chiral` and 49 `.prog`, most under `tools/test/samples/` from E242, E259, E276, E277 and E278; each is a residue entry until moved* |
| ⚑ *2026-11-18:* the 24 known-key externs E258 and E259 placed in `.chiral` after the ruling | `lib/memory/buf.chiral:41-69` (23, E259) and `lib/memory/seal.chiral:18` (1, E258); `docs/elements/specs/E259-region-indexed-buffer-SPEC.md` does not cite the raw-layer ruling; `tool-authority/TA15`'s measured list predates them and `enforcement/N47` moves the prelude's alone | a row moving them into a `.port` as `N47` moves the prelude's, or `N47` widened by a revisit. Until one exists their residue entries have no owning row, which the census blocks on |
| ⚑ *2026-11-18:* the port tier's missing coordinates | `records/author-calls.md:104`, `unreviewed`, recommends this element's landing, option (a); the nine sheets still declare no `(module ...)` form | the author's call on `:104`. Ruled (a), it reaches this element as a revisit adding a coordinate clause to the `.port` arm; (b) or (c) leave it untouched |
| ⚑ *2026-11-18:* `E331`'s R7 expected text | `docs/elements/specs/E331-import-scope-SPEC.md:350` expects `(end-module "mk/m")`, a one-argument marker | whichever of `E331` and this element lands second re-expects it |

## 7. The 2026-11-18 design audit

Re-taken at `6f08b699`. The dated notes above carry each moved citation; this
section holds what the tree gained since 2026-10-02 and the audit's own probes.

- **Rulings that reach the design**, each scoped to its subject.
  [[decisions/decision-census-gates]] (`records/author-calls.md:551`, ruled
  2026-10-03) governs the `.chiral` count: §5 question 5, row 6 and R8.
  `:545` and `:546` (ruled 2026-10-03) make the gate a native judge whose
  closure holds nothing it judges, and `:698` writes it as `.chiral` beside
  `.port`: §4 Shape A and the gate line. `:732` (ruled 2026-10-14, `carry`)
  touches the allow-list only as an `import`: row 3. `:613` is the data clause,
  carried since 2026-10-03. `:104` is open and named above.
- **Built or claimed elsewhere.** `E331`'s `scope-plan` claims the segmenting
  pass (§3 item 3). `E219`'s `blob-owner` is a built extent reader the census
  uses. `E208`'s `gj-residue` is the residue accounting. Nothing builds the
  kind carrier, the judgment, its arms or the turn-on; the catalog, the ledger
  and the enforcement roster name no other owner.
- **Probes**, one `bin/chirality-bin` compile each through
  `tools/contain/contain.sh`, roots `lib:prog` and a scratch root.
  P1: a `.port` on a search root holding `(porttype PzCap)`, an `extern` and a
  `def`, imported by a root that calls the `def`. P2: a root carrying
  `(end-module "x" port)`. P1 compiles at exit 0 and the program exits 7: the
  blob holds the `def` at its line 189 and `(end-module "pz/bad")` at 191, so
  the `.port` arrives marked with no kind and nothing refuses it (PRB-19 still
  holds). P2 is refused at exit 1 with `load: (end-module "<module>")`,
  `k-extent-shape`'s text, so the shipped binary refuses the two-argument
  marker and §6's bootstrap order stands. Peaks 17 MB and 9 MB under a
  1024 MB cap.
- **The position sweep does not apply.** The row designs a law over forms the
  reader has already read: it builds, formats, frees and indexes nothing, and
  hands nothing across a crossing. The one new input is the marker's kind, a
  closed set of three symbols the provider writes, whose malformation the
  loader already refuses as `k-extent-shape`.
- **Prior art.** FD-67 pins the principle the call rests on, recognize the
  whole input before acting on it. FD-103 pins that no build system surveyed
  makes a test program a file kind of its own. No `FD` row pins how a compiler
  holds a file kind's content to a rule keyed by its extension (OCaml's `.mli`,
  Haskell's `.hs-boot` and `.hsig`, Ada's specification files), searched by
  grep over `records/findings.md` headings for `mli`, `hs-boot`, `hsig`,
  `extern`, `foreign`, `interface file` and `file kind`. Owed research, which
  informs §4 Axis 2 and moves no shape the tree settles.
