---
row: lowering-and-emit/LE43
arc: lowering-and-emit
title: an erase refusal reaches the user, naming the def and erase's own reason; a refusal erase makes over code the lowering produced fails the compile
kind: law
origin: new
req: 8, 1
status: draft
updated: 2026-11-09
---

# lowering-and-emit/LE43: an erase refusal reaches the user

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-08 and 2026-11-09 on the working tree at `HEAD` `85f84fe4`, compiler
`bin/chirality-bin` sha256 `ff0f419d6e1920a4…`. Probes `a0`, `a1`, `a2`, `b1`, `b2`, `c1`,
`c2`, `d1` to `d3`, `e1` and the census instrument `eprobe.prog` with its two drivers sit in
the session scratchpad's `le43/`. Every compile ran through `bin/chirality` under its
1024 MB containment; the census ran the probe ELF `bin/chirality compile` built, one root at
a time under `tools/contain/contain.sh -m 1024` with a 60 s timeout, peak 601 MB, none
timed out. No compiler was built and no suite ran.

## 1. The obligation

- **The row:** a def erase refuses never leaves the compile without a message the user
  reads. The message names the def and the reason erase gave, escaped by `E295`'s rule, and
  a refusal erase makes over code the lowering produced fails the compile.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]] (`docs/arcs/lowering-and-emit-arc.md:245`),
  "Every def that loads lowers, or the refusal names why", taken by the author at
  `records/author-calls.md:708`; and requirement 1, since the gate is a phase that runs the
  row's roots.
- **Goal:** [[goals/enforcement]], condition 2, through requirement 8; [[goals/self-hosting]]
  condition 4 through requirement 1.

## 2. What the tree holds

- **Bank:** [[banks/erasure]] Shard H (`docs/banks/erasure.md:85`) places `filter-erasable`
  as the type-level def removal and corrects it at `:88-93`: the pass runs `erase-fn` as a
  dry run, a def outside the native subset *"earns a skip record only when
  `first-nonlowering-op` names an offending extern; everything else is dropped silently"*.
  [[decisions/decision-def-partition]] measured the named arm at 5 refusals over 69 roots
  (`docs/decisions/decision-def-partition.md:145`: `time-mono` 2, `notify` 2, `sock-connect`
  1). [[banks/attack-position]] Shard 3, the terminal (`docs/banks/attack-position.md:175-190`),
  is swept and holds a refusal's text, which this row writes.

### 2.1 Where a def or a refusal leaves the back half

| site | what it drops | the record it leaves | owner |
|---|---|---|---|
| `filter-erasable`, silent arm, `lib/lowering/compile-back.chiral:192-193` | a TFn whose `erase-fn` answers `xf-err` and whose `first-nonlowering-op` answers `none`; erase's reason `m` is discarded | none | this row (PRB-191) |
| `filter-erasable`, named arm, `:194-195` | the same TFn when `first-nonlowering-op` finds an op | `(sk-extern op)` with an op read by a second walk, and erase's `m` discarded | this row |
| `lowerable-prim?`, `:290-298`, the second walk's test | it reads `op-parse`, `prim2lib`, `bget`, `blen` and `str-len`, and omits the crossing table `erase-instr-onto` consults first (`lib/lowering/tal/erase.chiral:235`), so a crossing such as `put` reads as non-lowering | misattribution, probe `b2` below | this row |
| `first-nonlowering-term`, `:311-314` | the `tt-case` arm walks the branches and skips the default block | `none`, so a refusal inside a default is silent, probe `b1` | this row |
| `probe-arms`, `:395-397` | an arm whose probe fails erase reads `"its arm does not erase"`, the reason discarded | the fixed text | this row |
| `compile-all`'s `elf-ok` arm, `lib/lowering/compile-all.chiral:51-52` | every skip record of every kind once the image emits; records print only in the `elf-err` arm, `:58-64` | none on success | `E184` R4 (`docs/arcs/enforcement-arc.md:1288`), roster `enforcement/N1`, `open` |
| `lower-pool`, `compile-back.chiral:273-274` | a `le-skip` sentence filed as `(sk-extern er)` | text kept, tag wrong | `E184` R2 (PRB at `records/lenses/problems.md:1147`) |
| `datas->n-k`, `lib/lowering/compile-front.chiral:390-397` | a data type with a field that does not peel, whole | none; its users then skip as `case on unknown data` (probe `d2`) naming the def and neither the type nor the field | no owner found (§6, needed) |
| `prims->n`, `compile-front.chiral:472-475` | an extern whose type does not peel | none at the extern; its callers skip at the peel (probe `e1`, `front-skip helper peel body`) | the peel record `E243` built (`compile-front.chiral:359-368`) |
| `prune-pass`, `compile-back.chiral:214` | the `none` arm of `first-missing` drops a TFn with no record | unreachable: `cb-all-in` false at `:210` implies a missing callee, so `first-missing` answers `some` | none needed |

The assembler halts on a label nothing defines, `"asm: unknown label "` at
`lib/lowering/mach/asm-reloc.chiral:83-88`, and `prune-fix` (`compile-back.chiral:217-223`)
drops every TFn whose `i-call` names a missing function, transitively. An `i-call` is the one
instruction naming another def (`lib/lowering/tal/ssa.chiral:30`), and closures reach their
targets through the `$applyn` dispatchers' `i-call`s.

### 2.2 What the user sees today

| case | source, beside `(import "prelude/prelude")` | outcome |
|---|---|---|
| `a1`, a refused def nothing calls | `(extern zork (-> I64 I64))`, `helper` calling `zork`, `compile-main` answering 7 | compiles, exits 7, prints nothing. The ELF is 70,008 bytes and `cmp`-equal to `a0`, the same source with `helper` deleted: the def vanished from the image |
| `a2`, the same def reached | `compile-main` calls `(helper 7)` | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main <- helper: extern does not lower: zork` |
| `b1`, the refusal inside a case default | `(data Ab () (aa) (bb) (cc))`, `helper` casing `(aa)` to 1 and `_` to `(zork x)`, reached | `skip chain for compile-main: compile-main <- helper`, the def named with no reason; the census probe reads erase's text as `prim not in native subset: zork` |
| `b2`, a crossing in another arm | `b1` at `=>` importing `ports/stdio`, the `aa` arm doing `(put "a\n")` | `compile-main <- helper: extern does not lower: put`. `put` lowers through `nb-` wrappers; the refusal is `zork` |
| `e42_supervisor_accept`, in the tree | `prog/samples/e42_supervisor_accept.prog` | `compile-main: extern does not lower: sock-connect`. Erase's own text is `prim not in native subset: clock-close`, the extern the sample declares at `:28` and calls at `:44`; `sock-connect` has its wrapper at `lib/lowering/tal/crossing-wraps.chiral:40` |

So a refused def the entry does not reach leaves the image with no message, and a reached
one fails the compile with the def named and its reason missing (`b1`) or wrong (`b2`). No
wrong result was found: a dropped def's callers fall with it at the prune, and a label that
escaped the prune would halt the assembler. The misattribution has already reached the tree's
own record: `tools/test/run-tests.sh:172-175` keeps `e42_supervisor_accept` on Phase 7's
`KNOWN_FAIL` list (`:182`) because it *"binds `sock-connect` … the extern does not lower"*.

### 2.3 The census: which programs carry an erase refusal

`eprobe.prog` runs, for one blob on stdin, `compile-front` at round one, `lower-pool`'s per-def
loop replicated as `prog/optimizer-census.prog:150-163` replicates it, `erase-fn` over every
TFn `opt-tfns` answers, and `back-program` for whether `compile-main` survives. It prints
`eskip <tfn> <erase's text> | op=<first-nonlowering-op>` per refusal. Subjects: the 504 files
under `lib/`, `prog/` and `tools/test/samples/` holding `^(def compile-main`, each resolved by
`chirality_blob_file` over `lib:prog`, and the 22 judges `prog/gate-*.chiral`, resolved as
`judge_blob` resolves them (`tools/test/judge.sh:45-49`) with `<name>-main` appended.

| reading | count |
|---|---|
| roots resolved and run | 495 (9 `e257_*` roots refuse at the resolver, `no module 'e257-show'`) |
| front refused (load, totality, entry does not peel) | 156 |
| `compile-main` survives the back half | 305 roots and 22 judges |
| `compile-main` pruned | 34 |
| erase refusals | **8, in 5 roots, every one `prim not in native subset`** |
| erase refusals of any other text | **0** |
| `le-skip` records, beside them | 429; 52 roots that compile today carry one |

| root | refused TFn and erase's text | `op=` | compiles today |
|---|---|---|---|
| `prog/samples/e42_supervisor_control.prog` | `supervise-step`, `time-mono`; `fire-earliest`, `notify` | the same | yes, both defs unreached |
| `prog/scriba/scriba-main.prog` | `puffer-close`, `port-close` | the same | yes, unreached |
| `prog/scriba/scriba-test-b1.prog` | `puffer-close`, `port-close` | the same | yes, unreached |
| `prog/samples/e42_supervisor_accept.prog` | `compile-main`, `clock-close`; `supervise-step`, `time-mono`; `fire-earliest`, `notify` | `sock-connect` on the first | no, `KNOWN_FAIL` |
| `tools/test/samples/e258/v_variable_block.prog` | `run`, `seal` | the same | no, Phase 60 row V expects `compile-main: extern does not lower: lambda stays upper` (`prog/gate-seal.chiral:173`) |

The externs live at `lib/ports/clock.port:32` (`time-mono`), `lib/runtime/supervisor.chiral:78`
(`notify`) and `prog/scriba/puffer.chiral:20` (`port-close`). Three roots that Phase 7 compiles
rely on the silent drop of an unreached def, all of one class: a def naming an extern this
target implements by no wrapper, library call or inline op. No program in the tree carries an
erase refusal of any other kind. The census ran round one; a later round of `ca-round`
(`compile-all.chiral:34-64`) only excludes dispatcher arms, so it removes code and adds no
refusal.

### 2.4 Erase's refusals, by origin

`erase-fn` answers `(xf-err (reason Str))` (`lib/lowering/tal/erase.chiral:30`), and every
reason starts at one of eight sites: `erase-prim`'s five (`:175`, `:179`, `:181`, `:183`,
`:186`), the data-typed constant (`:207`), the constructor (`:212`) and the branch (`:270`).
`:186`, `prim not in native subset: <op>`, is the one a program reaches: the program declared
an extern and the target implements none of it. The other seven fire only when the lowering
hands erase a TFn erase cannot read: a prim at the wrong operand count, a constant of a data
type the lowering never emits (comment at `:204-205`), a constructor absent from the data list.
`E294` replaces `:212` and `:270` and adds `case: unknown data <dn>`, `con: unknown data <dn>`
and `<cn> is not a constructor of <dn>` (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:61`,
rows E5 to E9 at `:335-339`) and finds no source route to any of them (`:383-386`).
`E295` escapes the operand each site joins (`docs/elements/specs/E295-refusals-text-carries-no-control-SPEC.md:99`)
and records that the text *"print[s] nowhere today"*.

### 2.5 The renderers

`SkReason` has four arms (`lib/lowering/skip-diag.chiral:15`). `leaf-label` renders an
`sk-extern` leaf as `<name>: extern does not lower: <op>` (`:92-94`), `blame-chain` walks from
the entry (`:98-114`) and `format-blame` prefixes it (`:127-130`); `compile-all` joins them
with `format-causes` on emit failure (`compile-all.chiral:62-64`), and `prog/compiler.prog:18-20`
traces `ca-err` and exits 1. `E295`'s R4 (`E295` SPEC `:97`) escapes every name field a
renderer joins and relays built detail fields as built.

### 2.6 Ledger rungs

`E184` is `design` (`docs/elements/ledger.md:328`), its SPEC `draft` at
`docs/elements/specs/E184-def-fate-sum-SPEC.md`, read at `95e52e3` on 2026-09-11. Its step 5
keeps `filter-erasable`'s named arm and files the silent arm as `(skr-erase m)`
(`:329-331`, observable at `:333-335`). `E294` and `E295` are `design` with audited SPECs
(`docs/elements/ledger.md:547-548`).

## 3. The delta

1. Erase's reason never reaches a record: the silent arm discards it and the named arm
   replaces it with an op found by a second walk that disagrees with erase on crossings
   (`b2`, `e42_supervisor_accept`) and on case defaults (`b1`).
2. Nothing separates the one refusal a program reaches (`:186`) from the seven that mean the
   lowering and erase disagree about a TFn the lowering produced. The second kind is dropped
   like the first, so a compiler defect reads as a missing def, and `E294` adds four more
   texts of that kind.
3. `probe-arms` discards the reason the same way.
4. Every skip record of every kind is discarded when the image emits. That half is `E184`
   R4's and stays there.

**Verdict:** a real delta, items 1 to 3.

## 4. The shapes

### Shape A: every refusal a record carrying erase's text
- **Form:** `filter-erasable` files `(mk-skrec <def> (sk-extern <erase's text>))` for every
  `xf-err` and the second walk is deleted. A refused def the entry reaches fails as today with
  the true reason; an unreached one still emits nothing on success until `E184` R4.
- **Costs:** about 60 lines deleted and 10 written in one file.
- **Forbids:** misattribution. It leaves a lowering and erase disagreement hidden whenever the
  def is unreached, and files an internal disagreement under the tag `extern`.

### Shape B: every erase refusal fails the compile
- **Form:** any `xf-err` in the pool answers `br-err` naming every refused def and its reason.
- **Costs:** three roots Phase 7 compiles stop compiling (§2.3): `e42_supervisor_control`,
  `scriba-main`, `scriba-test-b1`, over four unreached defs in two other lanes' code
  (`lib/ports/clock.port`, `lib/runtime/supervisor.chiral`, `prog/scriba/puffer.chiral`).
- **Forbids:** every silent erase drop. It refuses a program for a def no path from its entry
  reaches, a def that requirement 7 (`docs/arcs/lowering-and-emit-arc.md:228`) and `LE30`
  (`:307`) keep out of the lowering altogether.

### Shape C: the refusal typed at its origin, the internal kind fatal
- **Form:** erase's refusal is a two-arm sum at the eight sites of §2.4: `(xr-extern (op Str))`
  at `:186`, the extern this target implements none of, and `(xr-internal (why Str))` at the
  other seven and at each refusal `E294` adds. `filter-erasable` files `xr-extern` as
  `(sk-extern op)` with erase's own op, so the reached case fails naming the true extern and
  the unreached case is a record `E184` R4 surfaces. Any `xr-internal` in the pool, reached or
  unreached, answers `br-err` naming each refused def and erase's reason, and
  `compile-all`'s existing `br-err` arm (`compile-all.chiral:41`) prints it. The second walk
  (`compile-back.chiral:187`, `:283-332`) is deleted. `probe-arms` carries the reason.
- **Costs:** the erase carriers `XI` to `XFS` (`erase.chiral:26-31`) change their payload type,
  about 20 lines; `compile-back.chiral` about 25 written and 50 deleted; one more case arm
  in `lower-pool`, `lower-defs` and `back-program-x`.
- **Forbids:** misattribution, and a lowering and erase disagreement leaving the compile
  silently. Census: no program relies on the fatal arm (0 internal refusals over 495 roots and
  22 judges).

### Shape D: Shape B, landing after `LE30`
- **Form:** one rule, every erase refusal fatal, once the reachability prune keeps unreached
  defs out of the lowering, at which point §2.3's three roots carry no refusal.
- **Costs:** waits on `LE30`, `open` with no design; `E294`'s four internal texts stay silent
  until then.
- **Forbids:** the same as B, with nothing relying on the drop.

Prior art: a backend that cannot select an instruction stops the compile as an internal
error, and a linker refuses an undefined symbol only in a section it keeps, which is the
Shape C split. Queries of `records/findings.md` for `report_fatal_error`, `Cannot select`,
`gc-sections`, `undefined reference`, `instruction select` and `backend error` match nothing;
LLVM's instruction-selection failure and the linker's treatment of an undefined symbol in a
section `--gc-sections` removes are owed to `research`.

## 5. The call

- **Chosen:** Shape C. The census decides it. The row's preference, a compile failing on any
  erase refusal, holds for every refusal except the extern kind, and three Phase 7 roots rely
  on that kind's silent drop. The internal kind is relied on by nothing, means the compiler
  disagrees with itself, and is the kind `E294` adds. The extern kind fails when reached, as
  `a2` already does, now naming the true extern, and once `LE30` keeps unreached defs out of
  the lowering, every erase refusal left is fatal or reached, so C becomes B on its own.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does a compile with any erase refusal fail outright? | RESOLVED: the internal kind fails always; the extern kind fails when reached | §2.3's census; requirement 7 (`docs/arcs/lowering-and-emit-arc.md:228`) puts an unreached def outside the lowering once `LE30` lands |
| 2 | How is the kind known? | RESOLVED: typed where the refusal starts | `lowerable-prim?` is a second authority over the native subset and drifted from erase on crossings (§2.1, `b2`); `docs/definitions/design-principles.md` names a second statement of one rule as the worst defect class |
| 3 | What does the fatal message name? | RESOLVED: the source def the refused TFn came from, the TFn's label when it differs (an outlined `<def>$0`), and erase's reason, every refusal in one message | requirement 8's own observable, a refusal naming why |
| 4 | How is the text escaped? | RESOLVED: the def name through `str-shown` at the join; erase's reason relayed, already escaped at its site by `E295` R5; the `sk-extern` leaf through `leaf-label`, escaped by `E295` R4 | `E295` SPEC `:97`, `:99`: escape once where source text joins the message |
| 5 | Do unreached extern-kind records print on success? | DEFERRED(`E184`) | R4, `docs/arcs/enforcement-arc.md:1288`; 52 roots that compile today carry a lowering skip besides, so that surfacing is a question over every skip kind |
| 6 | Order against `E294` | RESOLVED: either order, one build at a time; this row lands after it by preference | shared text: erase's refusal sites (`E294` rewrites `:212`, `:270` and adds three) and the `lower-pool`, `lower-defs`, `back-program-x` signatures (`E294` step 2 adds `drops`). Landing second, this row wraps `E294`'s texts in `xr-internal` and re-takes the signatures; `E294`'s census then has already shown zero internal refusals. Landing first, `E294` writes its refusals into `xr-internal` and its `ctor-probe` prints them through the sum's text |
| 7 | Order against `E295` | RESOLVED: `E295` first by preference, either order | landing second, this row's join calls `str-shown`. Landing first, `E295`'s R5 row (`:99`) re-takes its "prints nowhere today" and adds this row's join, named unreached like the four erase sites since no source reaches an internal refusal |
| 8 | `E184`'s SPEC step 5 | DEFERRED(`E184`) | once this lands, `filter-erasable` has no silent arm and no second walk; `E184`'s `skr-erase` and its observable (`E184` SPEC `:329-335`) are re-taken by a `revisit` of that SPEC |

## 5a. The position sweep: [[banks/attack-position]] Shard 3, the terminal

The row joins source text into a message a terminal reads, so [[banks/attack-position]]
Shard 3, the terminal (`docs/banks/attack-position.md:175-190`), applies. Each class it lists,
for the two strings this row joins (a def name, erase's reason):

| class | CWE | today | held by |
|---|---|---|---|
| a control sequence the terminal executes, or one that answers back | 150 | a def name prints raw in `leaf-label` and `blame-chain` (§2.5) | `E295` R4 at the renderers; this row's fatal join calls `str-shown` |
| a forged line from a newline or carriage return in a name | 117 | as above | the same escape |
| OSC 52 and OSC 8 | 150 | as above | the same escape |
| a fake prompt from stripped escapes | 150 | none stripped | escaping keeps the bytes visible |
| bidi controls in a name | 150 | printed raw | the same escape until the reader refuses them (PRB-102) |
| an echoed literal of unbounded length | 400 | a def name is bounded by its source; erase's reasons join one name each | named limit: the fatal message lists every internal refusal, linear in their count, each name at most four bytes per source byte under `str-shown`. Every line is evidence of one compiler defect, and the census counts 0 |
| a source name spelling a printer marker | 150 | the message prints no marker | nothing to hold |

## 6. The mint packet

- **Elements:** one. The typed refusal, the fatal arm, the record carrying erase's op and the
  deleted second walk constrain each other: the fatal arm needs the kind, and the record's op
  is the kind's payload.
- **Band:** `UNASSIGNED`. The arc reserves no block (`docs/arcs/lowering-and-emit-arc.md`
  preamble, *reserved element block: none*).
- **Catalog row:**
  `| E<NN> | **An erase refusal reaches the user**: erase's refusal is typed where it starts, xr-extern (op) for a prim the target implements by no wrapper, library call or inline op, xr-internal (why) for every other refusal; filter-erasable files xr-extern as sk-extern with erase's own op and answers every xr-internal as a refusal of the compile naming each refused def and erase's reason, the def name through str-shown; first-nonlowering-op, its walks and lowerable-prim? are deleted; probe-arms keeps the reason. Refuses PRB-191: a1 compiles silently with helper gone, b1 names helper with no reason, b2 and e42_supervisor_accept name an extern that lowers | law | a backend's selection failure is an internal error and an undefined symbol fails only in a kept section; research owed (§4) | PAPER | PRB-191: a def erase refuses leaves the compile with no message, and the named arm's op is read by a second walk that disagrees with erase | SH |`
- **Ledger row:**
  `| E<NN> | erase | design | **An erase refusal reaches the user.** erase.chiral's XI, XC, XBR, XD, XF and XFS carry XR, (xr-extern (op Str)) at erase-prim's native-subset refusal and (xr-internal (why Str)) at the other seven sites and every E294 refusal; compile-back's filter-erasable files xr-extern as (sk-extern op) and collects xr-internal, lower-pool, lower-defs and back-program-x answer br-err naming each refused def, the TFn label where it differs, and the reason, the def name through str-shown; first-nonlowering-op and its walks and lowerable-prim? deleted; probe-arms appends the reason; run-tests.sh:172-175's KNOWN_FAIL reason corrected to clock-close. Check: a phase, R1 b1 reached refused naming helper and zork, R2 b2 naming zork and not put, R3 e42_supervisor_accept naming clock-close, R4 an in-process judge over hand TFns, a TFn with an unknown constructor beside a well-formed entry answering the refusal naming its def and reason, R5 the same with a def name holding byte 27 printing \x1b, C1 a1 compiles and exits 7, C2 the three census roots that compile today still compile, C3 Phase 60 row V unchanged; mutants MA (attribution by the second walk restored, R2 R3 red), MI (xr-internal filed as a skip, R4 red), ME (the join without str-shown, R5 red); BUILD RULE C1 == C2 | lowering-and-emit/LE43, PRB-191 | SH |`
- **Size:** 2 files in `lib/` and the phase. `erase.chiral` about 20 lines (the sum, the six
  carriers, eight sites); `compile-back.chiral` about 25 written and 50 deleted
  (`:187`, `:283-332`), with the three re-signed functions; `tools/test/run-tests.sh` the
  comment and one `run_phase` line. The judge and its script about 180 lines on `E294`'s
  pattern of an in-process erase judge (`E294` SPEC, `erase-rows.prog`), and five fixtures of
  three to six lines. No emitted byte moves for a program with no internal refusal, which the
  census found to be every program, so `C1 == C2` is the expectation.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE30`, `lowering-and-emit/LE40`
  (`E294`), `checker-core/CK53` (`E295`), `enforcement/N1` (`E184`), [[banks/erasure]] Shard H,
  [[decisions/decision-def-partition]], `records/lenses/problems.md` PRB-191.

### Needed and unrostered

| what | why | where it would go |
|---|---|---|
| a data type `datas->n-k` drops reaches a message | `compile-front.chiral:390-397` drops a data type whole with no record, and its users skip as `case on unknown data` (probe `d2`: `(data Px () (px (t (type 0)) (v I64)))` with an unreached `get`, compiles and exits 7) naming the def and neither the type nor its field | a roster row in this arc, under requirement 8; `E294` carries the dropped list into the recovery and prints nothing from it |
| `run-tests.sh:172-175`'s reason for `e42_supervisor_accept` | it names `sock-connect`, whose wrapper exists; the refusal is `clock-close` | this element's build, in the ledger row above |
| `E184`'s SPEC re-taken | step 5 plans `skr-erase` over a silent arm this element deletes | a `revisit` of `docs/elements/specs/E184-def-fate-sum-SPEC.md` when this element lands |
| prior art pinned | §4's two queries matched nothing | `research`: LLVM's instruction-selection failure; the linker's undefined symbol under `--gc-sections` |
