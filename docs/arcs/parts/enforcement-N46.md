---
row: enforcement/N46
arc: enforcement
title: the raw layer's content rule, refused at load, a `.port` held to its allow-list and a `.chiral` to holding no crossing, with one function every higher view calls on its output
kind: law
origin: new
req: 1
status: draft
updated: 2026-10-02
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
  with no gated refusal whose verdict is text.
- **The ruling it carries out:** [[decisions/decision-program-kinds]] §Amended
  2026-10-02: the raw layer is two shapes (`docs/decisions/decision-program-kinds.md:124-157`),
  and its homing, *"Need to pre-mint these parts and home in enforcement"*
  (`:134-135`).

## 2. What the tree holds

Measured 2026-10-02 at `288c4f7`.

- **Bank:** [[banks/port]] homes the porttype (Shard 1) and the extern (Shard 2)
  in *"the nine registries under `lib/ports/`"* (`docs/banks/port.md:103-106`,
  `:122-123`), and states no rule about what else a registry may hold.
  [[banks/module]] reads a file as a module; it has no shard for a file's shape.
  So the concept is a placement rule over two built shards, and the bank holds
  the shards. The rule itself is unbuilt: `MAP.md:11` states `.port`'s test,
  *"declarations only, zero lambdas, at least one extern or porttype"*, and
  `.planning/FORM-INVENTORY.md:840` measured it held by habit with no check.

| what exists | where | rung | reached by |
|---|---|---|---|
| the two raw shapes, ruled | `docs/decisions/decision-program-kinds.md:150-157` | DESIGNED | nothing |
| `.port`'s structural test, stated | `MAP.md:11` | DESIGNED | nothing |
| the extension, known to both providers | `bin/chirality-resolve.sh:65`, `:180-182`; `lib/module/resolve.chiral:112-113` (`Mod`'s `path`), `:221-245` | IMPLEMENTED | every resolve |
| the extension dropped at concatenation | `bin/chirality-resolve.sh:254-258`; `lib/module/resolve.chiral:347-357` emits `name` alone | IMPLEMENTED | every blob |
| the declared extent marker, one argument | `lib/surface/parse.chiral:1238-1259`; refuses a second argument as `k-extent-shape` | ENFORCED (E161) | every blob |
| the root extent, unmarked to EOF | `bin/chirality-resolve.sh:299-305`; `lib/module/resolve.chiral:380-404` | IMPLEMENTED | every root |
| the hoisted install, then the linear pass | `lib/surface/parse.chiral:1431-1466` | ENFORCED | every compile |
| the per-form dispatch on the head | `lib/surface/parse.chiral:1265-1307` | ENFORCED | every compile |
| `cat-fenced`, the precedent | `lib/module/loader.chiral:295-301` | ENFORCED (E161) | at extent close, `parse.chiral:1218`, `:1252`, `:1465` |
| the charge list a sheet is built from | `lib/module/loader.chiral:374` (`sig-charge`), `:248-254` | ENFORCED | only while a coordinate is open |
| the `Judg` register | `lib/typing/diag.chiral:99-113`, 38 constructors | ENFORCED | `r-judged` at `:139` |
| `Subject` | `lib/typing/diag.chiral:80-92`, twelve arms, none a module | ENFORCED | every `Reason` |
| one arm per judgment, subject the form's name | `jg-extern-pure-crossing`, `lib/typing/diag.chiral:112` (E204) | ENFORCED | Phase 37 |
| `.port`'s check, rostered on the view | `file-types/K5` (`docs/arcs/file-types-arc.md`) | none | open |
| a census root outside the closure | `prog/shape-census.prog`, `tools/test/shape-census.sh:2-3` (E201) | IMPLEMENTED | held out of the suite on the census-pin row |

**Reading 1, where the judgment can run.** The compiler is `Str -> ELF` and sees
no file. The provider knows each module's extension and drops it: the shell emit
loop writes `(end-module "<key>")` (`bin/chirality-resolve.sh:257`), and the
native `concat-mods` reads `(mod name _ src)` and discards the path that holds
the extension (`lib/module/resolve.chiral:352`). The root gets no marker
(`bin/chirality-resolve.sh:299-305`). **So the kind is lost before the loader
runs, and nothing downstream can recover it.** The charge list cannot stand in:
`sig-charge` charges only while a coordinate is open (`lib/module/loader.chiral:140`, `:362`),
and 0 of the 9 `lib/ports/*.port` files declare a `(module ...)` form, so a
port module builds no sheet and `cat-fenced` never sees it.

**Reading 2, the precedent's own verdict is text.** `cat-fenced` returns a
`SheetErr` value, and every call site renders it with `sh-msg` and relays the
string: `(step-err (sh-msg e))` at `lib/surface/parse.chiral:1218` and `:1252`,
`(r-relayed (rl-shape) (sh-msg e))` at `:1465`. The precedent supplies the site
and the timing. Its verdict shape is what condition 2 counts against.

**Reading 3, the forms in the nine sheets.** Counted by toplevel head:

| file | `import` | `porttype` | `extern` | `data` | other |
|---|---|---|---|---|---|
| `clock.port` | 1 | 3 | 5 | 3 | 0 |
| `fd.port` | 1 | 1 | 5 | 0 | 0 |
| `file.port` | 1 | 0 | 2 | 0 | 0 |
| `pool.port` | 2 | 1 | 4 | 2 | 0 |
| `process.port` | 1 | 0 | 6 | 0 | 0 |
| `pty.port` | 1 | 1 | 9 | 2 | 0 |
| `sock.port` | 2 | 2 | 12 | 8 | 0 |
| `stdio.port` | 1 | 0 | 3 | 0 | 0 |
| `tty.port` | 1 | 0 | 5 | 3 | 0 |
| total | 11 | 8 | 51 | 18 | 0 |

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
`tools/test/samples/e145_*`) that declare their crossings locally on purpose.

**Reading 6, the providers' agreement.** Both providers say they are *"pinned
against each other AND against a fixed expected blob"*
(`lib/module/resolve.chiral:343-346`, `bin/chirality-resolve.sh:252-253`). No
script under `tools/test/` names `concat-mods`, `bundle-src` or `prog/resolve`,
and the anchor `tools/test/samples/e170_fixed_digest.prog:55` names,
`scaffold/tests/fixed/end-module-prelude.txt`, does not exist. A change to the
marker therefore lands with no differential behind it today.

**Drift against the dispatch prompt and the row.**

| claim | measured | |
|---|---|---|
| `cat-fenced` at `lib/module/loader.chiral:295-300` | `:295-301`; the `def` closes on `:301` | one line |
| the `Judg` register at `lib/typing/diag.chiral:99-113`, 38 constructors | holds | none |
| 51 externs in `lib/ports/*.port`; 80 in 24 files elsewhere, 35 the prelude's; 8 porttypes outside; 18 `data` in 5 of 9; every port file imports | all hold at `288c4f7` | none |
| the `.port` arm passes on all 9 files today | it passes the `def`, `lam` and crossing-presence clauses; the ruled data clause refuses `pty.port` and `tty.port` | **four forms** |
| the row cites the view sentence at `decision-program-kinds.md:142-144` | `288c4f7` inserted the data clause; the sentence sits at `:155-157` and the first table at `:137-140` | citation only |

## 3. The delta

1. **A kind carrier.** The loader cannot judge a shape it is never told. Each
   provider must write the extension it resolved into the marker it already
   emits, and the loader must read it.
2. **The judging function.** A pure function from a kind and a module's
   toplevel forms to a verdict: the `.port` allow-list, crossing presence, the
   data clause's closure, and the `.chiral` deny-list. Nothing in the tree
   computes any of the four.
3. **The call site.** A pass over the read blob that segments it at the
   markers and judges each segment before `load-source`'s step 1.
4. **The vocabulary.** Four `Judg` arms and one `Subject` arm, since `Subject`
   cannot name a module and a port with no crossing has only its module as
   evidence.
5. **The four unnamed `data` forms** leave their port files, or the ruling
   moves. NEEDS-AUTHOR 1.
6. **A gate**, a phase with a positive and a negative fixture per arm, a run
   mutant per arm, a provider-agreement row over the new field, and the
   `.chiral` arm's count printed while it waits.
7. **The `.chiral` arm's turn-on** once `enforcement/N47` and
   `tool-authority/TA15` bring its count to zero.

**Verdict:** a real delta. Nothing judges either shape today.

## 4. The shapes

Three axes. The data clause's reading is §2 Reading 4 and §5 question 1.

### Axis 1: where the judgment runs

#### Shape A: a pre-pass over the read forms
- **Form:** `load-source` reads the blob, segments the form list at the
  `end-module` markers, and runs `raw-judge` on each segment with its kind
  before step 1's porttype install (`lib/surface/parse.chiral:1436-1438`). The
  judge is pure, `(-> RawKind (List Sexp) (Maybe Reason))`, in a module the
  loader, a census root and a view's parser can each import.
- **Costs:** one walk over the toplevel forms per compile, plus a closure over
  each port segment's `data` names, linear in the forms. A new module.
- **Forbids:** acting on any form of a module whose shape is wrong. This is
  the decision's own principle, *"a file's kind is part of its input, so it is
  checked before any form is acted on"* (`docs/decisions/decision-program-kinds.md:174-175`,
  [[records/findings]] FD-67 at `records/findings.md:2308`).

#### Shape B: at extent close, beside `cat-fenced`
- **Form:** the linear pass keeps a per-extent tally of heads and names in
  `SrcSt`, and `handle-end-module` judges it where `close-sheet` fences.
- **Costs:** a tally that must exist with no coordinate open, since no port
  declares one (§2 Reading 1), so it duplicates the charge list on a second
  path. The data and porttype forms are already installed by then
  (`parse.chiral:1439-1453`).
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
  dispatches on `Sexp` heads today (`parse.chiral:1265-1307`): a front-end
  rewrite. The data clause relates forms to each other, so the unit still
  needs a check no constructor can carry.
- **Forbids:** an unjudged unit reaching the loader. That guarantee belongs to
  a view's output type, which is `surface-syntax/SY3`'s.

### Axis 2: the kind carrier

#### Shape K1: the marker carries the kind
- **Form:** `(end-module "<key>" <kind>)`, `<kind>` one of `port`, `chiral`,
  `manifest`, written by both providers from the extension they resolved. An
  unmarked extent, the root or a `B1 < file`, reads as `chiral`.
- **Costs:** a two-provider edit, `handle-end-module`'s arity, a bootstrap
  order for the shipped binary, and a provider-agreement row (§2 Reading 6).
- **Forbids:** a module reaching the loader with its kind unstated.

#### Shape K2: a begin marker
- **Form:** `(begin-module "<key>" <kind>)` before each module.
- **Costs:** a second marker E161 ruled unneeded
  (`lib/module/loader.chiral:123-124`). **Forbids:** the same as K1.

#### Shape K3: the extension inside the key
- **Form:** `(end-module "ports/sock.port")`.
- **Costs:** `k-extent-name` compares the marker against a coordinate's name
  (`lib/surface/parse.chiral:1249-1250`), which carries no extension. Out.

#### Shape K4: a kind stated inside the file
- **Form:** a header form each file writes.
- **Costs:** every file edited, and the decision leaves *"how a file names its
  kind"* open (`docs/decisions/decision-program-kinds.md:183-184`).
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
2. **The vocabulary.** Four nullary `Judg` arms (38 to 42), one per refusal,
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
   element reads `built` only after it.
6. **The gate.** One script, one phase, rows and mutants in §6.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The data clause: four of 18 port `data` forms are named by no crossing in their file, so the ruled rule refuses `pty.port` and `tty.port` today | ⚑ RULED 2026-10-03, (a): *"A"* | §2 Reading 4. Recommendation: hold the rule as ruled. Take the transitive reading, a `data` a crossing in the file names or a field of such a `data` names; it agrees with the direct reading on all 18 and matches the ruling's heading, *"a port keeps the types its own crossings use"*. Move the four as this element's first landing step: `PtyAcqR` beside its producer at `lib/capability/session.chiral:31`, and `Key`, `KeySeq`, `Keymap` into a module of their own, whose home the SPEC fixes from the 13 consumers |
| 2 | How the loader learns a module's kind | RESOLVED | Shape K1. For the raw layer the kind is the extension, which the ruled table names (`docs/decisions/decision-program-kinds.md:150-153`). The general question, extension or in-file statement, stays the decision's (`:183-184`) and is unrostered |
| 3 | Whether `.port`'s table is an allow-list | RESOLVED | The proposition the author accepted reads *"and nothing else"* (`docs/decisions/decision-program-kinds.md:146-147`). So `declare`, `module`, `target` and `profile` are refused in a `.port`. 0 of 9 sheets hold any |
| 4 | What counts as a crossing for the data clause and for crossing presence | RESOLVED | `extern` and `porttype`, per *"only declares crossings, `extern` and `porttype`"* (`:126-127`) |
| 5 | What an unmarked extent reads as | RESOLVED | `chiral`. Every view lowers to it, and *"a `.prog` lowers by identity"* (roster row). A `.port` reaches the loader marked when its file sits on a search root (`bin/chirality-resolve.sh:275-292`) |
| 6 | Landing the `.chiral` arm | RESOLVED | Gated off with its count printed, per the census-pin row's recommendation (`records/author-calls.md:551`, `unreviewed`). The turn-on waits on `enforcement/N47` and `tool-authority/TA15` |
| 7 | The views' call sites | DEFERRED | `surface-syntax/SY3`, `surface-syntax/SY4`, `file-types/K4`, `file-types/K5`, `file-types/K6` |

## 6. The mint packet

- **Elements:** one. Both arms and the views' check are one judgment over a
  module's toplevel forms keyed by its kind, the carrier exists only for that
  judgment, and the data clause binds the `.port` arm to the forms it moves.
  They constrain each other.
- **Band:** none. `E184-E189` is spent and bands are advisory
  (`docs/decisions/decision-lane-split.md:39-49`); `--mint` takes the next free.
- **Catalog row:**
  `| E<NN> | **The raw layer's content rule, refused at load.** Each provider writes the extension it resolved into the module's \`end-module\` marker, and \`load-source\` judges every segment of the read blob before any form installs: a \`.port\` holds at least one \`extern\` or \`porttype\`, may hold \`import\` and a \`data\` its crossings name, and holds nothing else; a \`.chiral\`, and an unmarked root, holds no \`extern\` and no \`porttype\`. \`raw-judge\` is the function a higher view's parser calls on its own output | law | none | internal | \`docs/decisions/decision-program-kinds.md:124-157\` rules the raw layer as two shapes and nothing checks either (\`.planning/FORM-INVENTORY.md:840\`) | SH |`
- **Ledger row:**
  `| E<NN> | raw-shape | design | **The raw layer's two shapes, judged at load.** The \`.port\` arms refuse 4 \`data\` forms in 2 sheets today; the \`.chiral\` arm refuses 24 files and lands gated off until \`enforcement/N47\` and \`tool-authority/TA15\` bring it to zero. Modules: \`module/raw-shape\`, \`surface/parse\`, \`module/resolve\`, \`typing/diag\`. | \`enforcement/N46\`, EN-43 | SH |`
- **Gate:** `tools/test/raw-shape.sh` at the first free phase, 38 at
  `288c4f7` (34 and 35 are claimed by E201 and E202).

| row | asserts | arm |
|---|---|---|
| R1 | the nine `lib/ports/*.port` sheets load, each judged `port` | all `.port` arms, positive |
| R2 | a sample `.port` with no crossing is refused, `jg-port-no-crossing` | 1 |
| R3 | a sample `.port` holding a `def` is refused, `jg-port-foreign-form` | 2 |
| R4 | a sample `.port` holding a `data` no crossing names is refused, `jg-port-data-unnamed`; a `data` reached through another `data` loads | 3 |
| R5 | a sample `.chiral` holding `def`, `data` and `declare` and importing a port loads | 4, positive |
| R6 | a sample `.chiral` holding an `extern` is refused, `jg-raw-crossing`; before turn-on through the census root, after it through the loader | 4 |
| R7 | both providers write the same kind field over a blob holding a `.port`, a `.chiral` and a `.manifest` | the carrier |
| R8 | prints `raw-census chiral-refused=<files> forms=<n>` with its date; pinned only at zero, after turn-on | the `.chiral` count |

| mutant | change | reddens |
|---|---|---|
| M1 | `jg-port-no-crossing`'s refusal site returns none | R2 |
| M2 | `jg-port-foreign-form`'s refusal site returns none | R3 |
| M3 | the data clause admits every `data` | R4 |
| M4 | `jg-raw-crossing`'s refusal site returns none | R6 |
| M5 | the marker's kind ignored, every segment read as `chiral` | R1 |
| M6 | the native provider writes `chiral` for a `.port` | R7 |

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
  nothing, so an accepted program's bytes do not move.
- **Related:** [[decisions/decision-program-kinds]], [[arcs/parts/enforcement-N27]],
  [[banks/port]], [[banks/module]].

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
| how a file names its kind, extension or in-file statement, for the views and `.m.<facet>` | `docs/decisions/decision-program-kinds.md:183-184` leaves it open; no register row names it | an `author-calls` row, opened clerically |
| `tool-authority/TA15`'s *"or named exempt with its reason"* branch | the 2026-10-02 ruling admits no exempt crossing in a `.chiral` (`docs/decisions/decision-program-kinds.md:153`); TA15 opened 2026-10-01 | a `revisit` of `tool-authority/TA15` against the ruling |
| `file-types/K5`'s check half | it is this element's `.port` arm; the ruling homed the raw layer in enforcement (`:134-135`) | a `revisit` of `file-types/K5`, RESCOPE to the view and its translation |
| the two providers' differential | no gate pins `concat-mods` against the shell emit loop; the anchor `tools/test/samples/e170_fixed_digest.prog:55` names is absent | R7 covers the kind field alone; the whole-blob differential has no row |
| `cat-fenced`'s verdict as text | relayed through `sh-msg` at `lib/surface/parse.chiral:1218`, `:1252`, `:1465` | a row against goal condition 2, or one of the four text verdicts it counts unrostered |
| the ten fixtures that declare crossings locally | `prog/samples/e124_*`, `e204_reject_*` and four more (§2 Reading 5); E204's Phase 37 asserts a refusal one of them carries | `tool-authority/TA15`'s rest, each fixture's crossing moved into a fixture `.port` on a search root |
