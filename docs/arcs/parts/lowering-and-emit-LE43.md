---
row: lowering-and-emit/LE43
arc: lowering-and-emit
title: an erase refusal reaches the user, naming the def and erase's own reason; a refusal erase makes over code the lowering produced fails the compile
kind: law
origin: new
req: 8, 1
status: audited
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
| `lowerable-prim?`, `:290-298`, the second walk's test | it reads `op-parse`, `prim2lib`, `bget`, `blen` and `str-len`, and omits the crossing table `erase-instr-onto` consults first (`lib/lowering/tal/erase.chiral:335`), so a crossing such as `put` reads as non-lowering | misattribution, probe `b2` below | this row |
| `first-nonlowering-term`, `:311-314` | the `tt-case` arm walks the branches and skips the default block | `none`, so a refusal inside a default is silent, probe `b1` | this row |
| `probe-arms`, `:395-397` | an arm whose probe fails erase reads `"its arm does not erase"`, the reason discarded | the fixed text | this row |
| `compile-all`'s `elf-ok` arm, `lib/lowering/compile-all.chiral:51-52` | every skip record of every kind once the image emits; records print only in the `elf-err` arm, `:58-64` | none on success | `E184` R4 (`docs/arcs/enforcement-arc.md:1288`), roster `enforcement/N1`, `open` |
| `lower-pool`, `compile-back.chiral:273-274` | a `le-skip` sentence filed as `(sk-extern er)` | text kept, tag wrong | `E184` R2 (PRB at `records/lenses/problems.md:1147`) |
| `datas->n-k`, `lib/lowering/compile-front.chiral:390-397` | a data type with a field that does not peel, whole | none; its users then skip as `case on unknown data` (probe `d2`) naming the def and neither the type nor the field | `lowering-and-emit/LE48` (PRB-205), rostered at `docs/arcs/lowering-and-emit-arc.md:682` |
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
| `le-skip` records, beside them | 429; 46 of the 305 roots that compile today and 21 of the 22 judges carry one |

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

The census ran on `ff0f419d…`, before `E265` added eight internal sites (§2.4). The probe rebuilt
on `cc854a79`, compiler `c455d4ad…`, reads the same eight refusals in the five roots above, and
none in `prog/compiler.prog`, `prog/e265-self-heap.prog` or the eight roots under `tools/test/samples/e265/`, peak 550 MB. The whole census on the binary this
element builds against is the SPEC's step 0, and an internal refusal it finds in a root that
compiles is a lowering defect, fixed before this element builds.

### 2.4 Erase's refusals, by origin

`erase-fn` answers `(xf-err (reason Str))` (`lib/lowering/tal/erase.chiral:34`), and at
`cc854a79`, after `E265` step 1 (`c3c88e3b`), every reason starts at one of sixteen sites:
`erase-prim`'s five (`:271`, `:275`, `:277`, `:279`, `:282`), the data-typed constant (`:303`),
the constructor (`:310`), the branch (`:383`), and `E265`'s eight over a transparent type: a
transparent or carrier constructor reaching `erase-instr` (`:314`, `:315`), a transparent case
with no branch (`:370`), a transparent constructor not taking one register (`:431`, `:434`), a
transparent case binding more than one register or holding a second branch (`:461`, `:462`), and
a register defined twice under the renaming (`:506`). `:282`, `prim not in native subset: <op>`,
is the one a program reaches: the program declared an extern and the target implements none of
it. The other fifteen fire only when the lowering hands erase a TFn erase cannot read: a prim at
the wrong operand count, a constant of a data type the lowering never emits
(`lib/lowering/upper/lower.chiral` builds an `i-const` only at `tt-i64`, `tt-str` and `tt-word`,
at `:240`, `:287`, `:291`, `:304`, `:389` and `:455`, and `fold` keeps an instruction's type or
writes `tt-i64`, `lib/lowering/upper/optimize.chiral:90`, `:206`, `:249`), a constructor absent
from the data list, or a transparent form `erase-instr-onto` was to have removed (the comment at
`erase.chiral:306-308`). `E294` replaces the constructor and branch sites and adds
`case: unknown data <dn>`, `con: unknown data <dn>` and `<cn> is not a constructor of <dn>`
(`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:61`, rows E5 to E9 at
`:335-339`) and finds no source route to any of them (`:383-386`); its SPEC cites erase's lines
as they stood before `E265`. `E295` escapes the operand four of them join, then `:175`, `:186`,
`:212`, `:270` (`docs/elements/specs/E295-refusals-text-carries-no-control-SPEC.md:361`), today
`:271`, `:282`, `:310`, `:383`, and its R5 row (`:99`) says those sites *"print nowhere today"*.
`:282`'s operand is the op this row carries to `leaf-label`, which `E295`'s R4 escapes as well
(`:97`), so the two land with one escape between them (§5, questions 4 and 7).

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
2. Nothing separates the one refusal a program reaches (`:282`) from the fifteen that mean the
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
- **Landing after `LE30`:** the same rule, built once the reachability prune keeps unreached
  defs out of the lowering, refuses none of §2.3's three roots. It waits on `LE30`, `open` with
  no design, and the internal texts, `E265`'s and the four `E294` adds, stay silent until then.

### Shape C: the refusal typed at its origin, the internal kind fatal
- **Form:** erase's refusal is a two-arm sum at the sixteen sites of §2.4: `(xr-extern (op Str))`
  at `:282`, the extern this target implements none of, and `(xr-internal (why Str))` at the
  other fifteen and at each refusal `E294` adds. `xr-extern`'s op is the extern's name as the
  source spells it, unescaped, since `leaf-label` escapes it where it joins the message.
  `filter-erasable` files `xr-extern` as
  `(sk-extern op)` with erase's own op, so the reached case fails naming the true extern and
  the unreached case is a record `E184` R4 surfaces. Any `xr-internal` in the pool, reached or
  unreached, answers `br-err` naming each refused def and erase's reason, and
  `compile-all`'s existing `br-err` arm (`compile-all.chiral:41`) prints it. The second walk
  (`compile-back.chiral:187`, `:283-332`) is deleted. `probe-arms` appends erase's text to
  `its arm does not erase` for either kind. A probe is one dispatcher arm compiled alone
  (`:389`), and probes run only after `lower-pool` answers (`:442-448`), so an internal refusal
  in an arm has already stopped the compile through the dispatcher's own TFn wherever the arm
  compiles alone as it compiles inside its dispatcher.
- **Costs:** the erase carriers `XI` to `XFS` (`erase.chiral:30-35`) and `E265`'s `TpR`
  (`:412`) change their payload type, about 30 lines; `compile-back.chiral` about 25 written and 50 deleted; one more case arm
  in `lower-pool`, `lower-defs` and `back-program-x`.
- **Forbids:** misattribution, and a lowering and erase disagreement leaving the compile
  silently. Census: no program relies on the fatal arm (0 internal refusals over 495 roots and
  22 judges before `E265`, and none in the roots re-read after it, §2.3).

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

What each root of §2.3 does under the call. A record is discarded when the image emits
(`compile-all.chiral:51-52`), so an unreached refusal changes no emitted byte.

| root | today | under Shape C |
|---|---|---|
| `e42_supervisor_control` | compiles, `supervise-step` and `fire-earliest` dropped silently | compiles to the same ELF; two `sk-extern` records, `time-mono` and `notify`, discarded on success |
| `scriba-main` | compiles, `puffer-close` dropped silently | compiles to the same ELF; one record, `port-close` |
| `scriba-test-b1` | compiles, `puffer-close` dropped silently | the same as `scriba-main` |
| `e42_supervisor_accept` | fails naming `sock-connect`; on Phase 7's `KNOWN_FAIL` (`tools/test/run-tests.sh:182`) | fails naming `clock-close`; stays on the list, and the reason at `:172-175` is rewritten to the extern the sample declares at `:28` with no wrapper |
| `e258/v_variable_block` | fails at `compile-main`'s own `le-skip`, `lambda stays upper` | the same message, Phase 60 row V (`prog/gate-seal.chiral:173`); `run`'s `seal` record changes no text |

No root enters or leaves `KNOWN_FAIL`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does a compile with any erase refusal fail outright? | RESOLVED: the internal kind fails always; the extern kind fails when reached | §2.3's census; requirement 7 (`docs/arcs/lowering-and-emit-arc.md:228`) puts an unreached def outside the lowering once `LE30` lands |
| 2 | How is the kind known? | RESOLVED: typed where the refusal starts | `lowerable-prim?` is a second authority over the native subset and drifted from erase on crossings (§2.1, `b2`); `docs/definitions/design-principles.md` names a second statement of one rule as the worst defect class |
| 3 | What does the fatal message name? | RESOLVED: the source def the refused TFn came from, the TFn's label when it differs (an outlined `<def>$0`), and erase's reason, every refusal in one message | requirement 8's own observable, a refusal naming why |
| 4 | How is the text escaped? | RESOLVED: the def name through `str-shown` at the fatal join; `xr-internal`'s text relayed, built escaped at its site by `E295` R5; `xr-extern`'s op carried raw and escaped once by `leaf-label` under `E295` R4, so `:282`'s operand takes no `str-shown` at erase | `E295` SPEC `:97` (`leaf-label` escapes both operands, `sk-extern`'s op a raw key), `:99`, `:361`: escape once where source text joins the message. Escaped at `:282` and again in `leaf-label`, an extern named with byte 27 would print `\\x1b` |
| 5 | Do unreached extern-kind records print on success? | DEFERRED(`E184`) | R4, `docs/arcs/enforcement-arc.md:1288`; 46 roots and 21 judges that compile today carry a lowering skip besides, so that surfacing is a question over every skip kind |
| 6 | Order against `E294` | RESOLVED: either order, one build at a time; this row lands after it by preference | shared text: erase's refusal sites (`E294` rewrites the constructor and branch sites, `:310` and `:383` today, and adds three) and the `lower-pool`, `lower-defs`, `back-program-x` signatures (`E294` step 2 adds `drops`). Landing second, this row wraps `E294`'s texts in `xr-internal` and re-takes the signatures; `E294`'s census then has already shown zero internal refusals. Landing first, `E294` writes its refusals into `xr-internal` and its `ctor-probe` prints them through the sum's text |
| 7 | Order against `E295` | RESOLVED: `E295` first by preference, either order | landing second, this row's fatal join calls `str-shown` and this row removes the `str-shown` `E295` put at `:282`, since the op now reaches `leaf-label`. Landing first, `E295` re-takes its R5 row (`:99`, `:361`): `:282`'s op is reached (probe `a2`) and escaped by `leaf-label`, so `:282` takes no `str-shown`; the other three sites and this row's fatal join take it, named unreached since no source reaches an internal refusal. Rows R7, R8 and mutants ME, MD read `str-shown` and run with whichever of the two lands second |
| 9 | Is the silent drop of an unreached extern-kind def sound? | RESOLVED: sound; the missing message is `E184` R4's | probe `a1`'s ELF is `cmp`-equal to `a0`, the source without `helper`: no run of it differs from the program its entry states. A dropped def's callers fall with it at the prune (`compile-back.chiral:217-223`) and a label that escaped would halt the assembler (`asm-reloc.chiral:83-88`), so no image holds half a def. Requirement 7 (`docs/arcs/lowering-and-emit-arc.md:228`) asks that no unreached def be lowered at all, and requirement 8's observation (`:245-247`) compiles a def and reads its label or its refusal, which a root reaching it does (`a2`, R1). The belief that `helper` builds for this target is what this element's record answers, `(sk-extern zork)`, discarded on success until `E184` R4 |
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
  `| E<NN> | erase | design | **An erase refusal reaches the user.** erase.chiral's XI, XC, XBR, XD, XF, XFS and TpR carry XR, (xr-extern (op Str)) at erase-prim's native-subset refusal and (xr-internal (why Str)) at the other fifteen sites, E265's eight among them, and every E294 refusal, xr-extern's op raw and :282 taking no str-shown; compile-back's filter-erasable files xr-extern as (sk-extern op) and collects xr-internal, lower-pool, lower-defs and back-program-x answer br-err naming each refused def, the TFn label where it differs, and the reason, the def name through str-shown; first-nonlowering-op and its walks and lowerable-prim? deleted; probe-arms appends erase's text for either kind; run-tests.sh:172-175's KNOWN_FAIL reason rewritten to clock-close; span-over.sh:105-111's note on the discarded xf-err text rewritten. Check: a phase, R1 a2 reached naming helper and zork, R2 b1 the refusal in a case default naming helper and zork, R3 b2 naming zork and not put, R4 e42_supervisor_accept naming clock-close, R5 an in-process judge over hand TFns beside a well-formed entry, one TFn per internal site (operand count at a native prim, bget, blen, str-len; a data-typed constant; E294's unknown data at a case and at a constructor and its constructor outside its data; E265's transparent and carrier constructor at erase-instr, transparent case with no branch, transparent constructor off one register, transparent case binding two registers or holding a second branch, register defined twice), each failing the compile naming its def and erase's text, one TFn labelled h$0 naming h and h$0, and one internal TFn the entry reaches failing the same way, R6 probe-arms over a hand arm whose erase refuses answering its arm does not erase with erase's text, R7 an internal TFn whose def name holds byte 27 printing \x1b, R8 a reached extern whose name holds byte 27 printing \x1b once, U1 a1 compiles and exits 7, U2 e42_supervisor_control, scriba-main and scriba-test-b1 compile to ELFs byte-identical to the base binary's, U3 Phase 60 row V unchanged; mutants MA (the second walk's op restored, R2 R3 R4 red), MS (xr-extern dropped with no record, R1 to R4 red), MB (xr-extern fatal when unreached, U1 U2 red), MI (xr-internal filed as a skip, R5 red), MK (the operand-count site typed xr-extern, its R5 row red), MP (probe-arms' fixed text restored, R6 red), ME (the fatal join without str-shown, R7 red), MD (:282 escaping its op again, R8 red); BUILD RULE C1 == C2 | lowering-and-emit/LE43, PRB-191 | SH |`
- **Size:** 2 files in `lib/` and the phase. `erase.chiral` about 30 lines (the sum, the seven
  carriers, sixteen sites); `compile-back.chiral` about 25 written and 50 deleted
  (`:187`, `:283-332`), with the three re-signed functions; `tools/test/run-tests.sh` the
  comment and one `run_phase` line; `tools/test/span-over.sh:105-111`, a comment. The judge
  and its script about 250 lines on `E294`'s planned in-process erase judge (`E294` SPEC,
  `erase-rows.prog`), and six fixtures of three to six lines (`a1`, `a2`, `b1`, `b2`, an
  extern named with byte 27, and `e42_supervisor_accept` read in place). No emitted byte moves for a program with no internal refusal, which the
  census found to be every program, so `C1 == C2` is the expectation.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE30`, `lowering-and-emit/LE48`, `lowering-and-emit/LE40`
  (`E294`), `checker-core/CK53` (`E295`), `enforcement/N1` (`E184`), [[banks/erasure]] Shard H,
  [[decisions/decision-def-partition]], `records/lenses/problems.md` PRB-191.

### Needed and unrostered

| what | why | where it would go |
|---|---|---|
| a data type `datas->n-k` drops reaches a message | `compile-front.chiral:390-397` drops a data type whole with no record, and its users skip as `case on unknown data` (probe `d2`: `(data Px () (px (t (type 0)) (v I64)))` with an unreached `get`, compiles and exits 7) naming the def and neither the type nor its field | rostered as `lowering-and-emit/LE48` for PRB-205 (`docs/arcs/lowering-and-emit-arc.md:682`), under requirement 8, and claimed by no row of this element; `E294` carries the dropped list into the recovery and prints nothing from it |
| `run-tests.sh:172-175`'s reason for `e42_supervisor_accept` | it names `sock-connect`, whose wrapper exists; the refusal is `clock-close` | this element's build, in the ledger row above |
| `E184`'s SPEC re-taken | step 5 plans `skr-erase` over a silent arm this element deletes | a `revisit` of `docs/elements/specs/E184-def-fate-sum-SPEC.md` when this element lands |
| the docs naming the second walk | [[banks/erasure]] Shard H (`docs/banks/erasure.md:85-93`) and `docs/decisions/decision-def-partition.md:145` describe `first-nonlowering-op`, which this element deletes | a `doc-audit` of each when this element lands |
| prior art pinned | §4's two queries matched nothing | `research`: LLVM's instruction-selection failure; the linker's undefined symbol under `--gc-sections` |

## 7. Design audit, 2026-11-09

`pipeline-audit` at DESIGN level. The design was written at `85f84fe4`; the audit read the tree
at `cc854a79`, compiler sha256 `c455d4ad46b4…`, after `E265` step 1 (`c3c88e3b`) rewrote
`erase.chiral` and added the seam check to `back-program` and `back-program-x`.
**Verdict: PASS.** No blocking FLAG.

**What holds.** Every §2 citation was re-opened against the live tree: `compile-back.chiral:187`,
`:189-197`, `:192-195`, `:210`, `:214`, `:217-223`, `:273-274`, `:283-332`, `:290-298`, `:311-314`,
`:389`, `:395-397`; `compile-all.chiral:34-64`, `:41`, `:51-52`, `:58-64`; `skip-diag.chiral:15`,
`:92-94`, `:98-114`, `:127-130`; `prog/compiler.prog:18-20`; `ssa.chiral:30`;
`asm-reloc.chiral:83-88`; `compile-front.chiral:359-368`, `:390-397`, `:472-475`;
`crossing-wraps.chiral:40`; `e42_supervisor_accept.prog:28`, `:32`, `:44`;
`run-tests.sh:172-175`, `:182`; `clock.port:32`; `supervisor.chiral:78`; `puffer.chiral:20`;
`gate-seal.chiral:173`; `optimizer-census.prog:150-163`; `judge.sh:45-49`; the arc's `:228`, `:245`,
`:307`, `:682`; `author-calls.md:708`; `erasure.md:85-93`; `decision-def-partition.md:145`;
`attack-position.md:175-190`; `enforcement-arc.md:1288`; `ledger.md:328`, `:547-548`; `E184` SPEC
`:327-336`; `E294` SPEC `:61`, `:335-339`, `:383-386`; `E295` SPEC `:97`, `:99`, `:361`. Probes `a2`,
`b1`, `b2` re-ran on `c455d4ad` with the recorded messages, and `a0`, `a1` compiled again to one
70,008-byte ELF exiting 7. The census files re-count 8 refusals in 5 roots, 305 roots and 22
judges with `compile-main` surviving, 34 pruned, 156 refused at the front, 429 `le-skip` records.
Check 2: no element types erase's refusal or deletes the second walk; `E184`'s step 5 keeps the
named arm (Q8). Check 4: `E184`, `E294`, `E295` are minted, and Q1 to Q9 each cite a settled doc or
a measurement. Check 5: the band reads `UNASSIGNED`, the catalog row carries `E301`'s seven cells
and the ledger row six, and every `E#` named is minted. Check 6: §5a sweeps Shard 3 class by class.

**The hardest tests.**

| test | reading |
|---|---|
| `a1`, an unreached extern-kind def gone with no message: sound or a lie | sound, Q9: the image is byte-identical to the source without the def, no image holds half a def, requirement 7 asks for exactly this drop, and requirement 8's observation is met by a root that reaches the def (`a2`, R1). What the user lacks is a message on success, which this element's record supplies to `E184` R4, a named limit until then |
| the misattributions | `b2` (`put` for `zork`) R3, `e42_supervisor_accept` (`sock-connect` for `clock-close`) R4 with the `KNOWN_FAIL` reason rewritten, `b1` (the default skipped) R2, all under MA; the straight-line reach `a2` R1 under MS |
| the three roots relying on the drop | §5's table: `e42_supervisor_control`, `scriba-main`, `scriba-test-b1` compile to the same ELF (U2 under MB); `e42_supervisor_accept` stays on `KNOWN_FAIL` with its reason corrected; no root enters or leaves the list |
| every refusal route a row and a mutant | reached extern R1 to R4 (MA, MS); unreached extern U1, U2 (MB); internal at each site, reached and unreached, R5 (MI, MK); the probe route R6 (MP); the escape of a def name R7 (ME) and of an extern's op R8 (MD); the `le-skip` neighbour U3 |
| order, and PRB-205 | `E294` and `E295` first by preference, either order, with the rows each order moves named in Q6 and Q7; PRB-205 is `LE48`'s and §6 claims no row of it |

**FIX, applied in place.**

1. `E265` landed under the design: erase's refusal sites moved and grew from eight to sixteen.
   §2.4, §3, Shape C, Q4, Q6, Q7, the ledger row and the size re-cited to `cc854a79`, `TpR` added
   to the carriers, `E265`'s eight sites added to R5, and §2.3 records the probe rebuilt on the new
   compiler over the five roots, the compiler root and the `E265` roots, with the whole census
   named as the SPEC's step 0.
2. Double escape: `E295` puts `str-shown` at the native-subset site, and this element carries that
   op to `leaf-label`, which `E295`'s R4 escapes too, so an extern named with byte 27 would print
   `\\x1b`. Shape C, Q4 and Q7 now carry the op raw with one escape at `leaf-label`; R8 and MD added.
3. The gate missed routes: the straight-line reach (R1, MS), the unreached extern under a fatal
   mutant (MB), each internal site (R5, MK), the outlined label Q3 names (R5), the probe text (R6,
   MP). The controls were named `C1` to `C3` beside the BUILD RULE's `C1 == C2`; renamed `U1` to
   `U3`, and U2 compares bytes against the base binary.
4. §2.1 and the unrostered table read "no owner found" for `datas->n-k`; `LE48` (PRB-205) was
   rostered at `docs/arcs/lowering-and-emit-arc.md:682` with the design. Re-pointed, and `LE48`
   added to Related.
5. §2.3 and Q5 counted 52 roots that compile carrying an `le-skip`; the census files give 46 roots
   and 21 judges.
6. §2.4 cited a comment at `erase.chiral:204-205` for the data-typed constant; no comment there says
   it. Re-cited to the `i-const` sites in `lower.chiral` and `optimize.chiral`. The quotation from
   `E295`'s `:99` carried an inserted `[s]` and now reads as the SPEC does.
7. Shape D was Shape B landing later. Folded into B as its timing.
8. §5 gained the census roots' outcomes and Q9; Shape C states what `probe-arms` does with each kind;
   the unrostered table gained the doc re-take for [[banks/erasure]] Shard H and
   [[decisions/decision-def-partition]], and the size names `span-over.sh:105-111`, whose comment
   says `filter-erasable` discards erase's text.

**Residue.** Prior art for the split stays owed to `research` (§6). `E184`'s SPEC step 5 is re-taken
by a `revisit` when this element lands (Q8).

⚑ *2026-11-19, from `lowering-and-emit/LE70`'s design: once `LE70` lands, `SkReason`'s arms and sites carry a refusal profile (`tools/test/census/refusal-skip.chiral`); a build here that adds, removes or moves a `SkReason` arm or site moves the profile in its own commit.*
