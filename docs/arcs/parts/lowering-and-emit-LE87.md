---
row: lowering-and-emit/LE87
arc: lowering-and-emit
title: every skip and every silent drop files a record that every compile prints, every skip reason that means a compiler fault fails the compile as an internal error, and the compiler's own report is the ledger-1 reader
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE87: every skip is seen and every compiler fault is an error

Read at HEAD `862b4348`, 2026-11-22. `git log 8e65fe1e..HEAD -- lib
prog/compiler.prog bin/chirality-bin` is empty and `bin/chirality-bin` hashes
`7aa1941e622d7ab1…`, so the 2026-11-22 lowering inventory (`records/lowering-and-emit.md`
LE-33, taken at `8e65fe1e` with that binary) stands at this commit unchanged. `lib/` holds
no uncommitted edit. The inventory archive was extracted into this run's scratch folder and
its probe re-run on ten roots (§2.6); nothing in the tree was built or edited.

## 1. The obligation

Three things become true.

1. **Visibility.** Every def, data type and extern the lowering does not lower leaves a
   record, at every site that drops one, and every compile that leaves a record says so on
   every run, emitted or refused. Today a record reaches the user only when emit fails
   (`lib/lowering/compile-all.chiral:58-64`), and four sites drop with no record at all.
2. **Compiler faults.** A skip reason that can only mean the compiler is wrong (a variable
   past its frame, a literal missing from the table it built, a constructor missing from a
   data type it resolved) fails the compile as an internal error, reached or not, and is
   never filed as a skip a later pass reads as a decision.
3. **The ledger-1 reader.** One committed tool lists, per root, every skipped def the
   compiler records, in the form `E367`'s first ledger keeps
   (`docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:464-475`).

It serves requirement 8, *"Every def that loads lowers, or the refusal names why"*
(`docs/arcs/lowering-and-emit-arc.md:245`), under the direction at the end of the arc:
*"Make everything lower properly dont leave it for more enforcement work"*, with `E367`
holding the count of skipped defs to shrink only until `SkReason` is deleted
(`docs/arcs/lowering-and-emit-arc.md:731-735`). This row makes nothing lower. It makes the
debt the other rows pay countable and keeps a compiler defect out of it.

## 2. What the tree holds

### 2.1 The bank

No bank holds the skip as a concept. [[banks/erasure]] shard H is the def-removal exits,
*"built, at two exits that record differently"*, the peel filing `sk-peel` and
`filter-erasable` dropping what erase refuses, with *"every other refusal ... dropped
silently"* (`docs/banks/erasure.md:85`, `:87-96`). [[banks/verification]] holds instruments
*"each blind above its own branch point"* (`docs/banks/verification.md:51-52`); the reader
is one. A bank is not built here: the direction deletes the concept with `SkReason`
(`LE88`, `docs/arcs/lowering-and-emit-arc.md:729`), and the shard census is the inventory.

### 2.2 The shard census: the inventory, by site

`records/lowering-and-emit.md` LE-33 and its archive measured two populations at
`8e65fe1e`: P, 484 program roots, 1,247 records; M, 498 modules as their own roots, 2,100
records; 289 distinct (cause, def) pairs, 131 at a leaf cause and 158 in cascades.
**172 of the 322 roots that emit carry at least one record nobody sees** (archive
`INVENTORY.md`, "How it was measured"). By site, read against the live code:

| site | record today | inventory |
|---|---|---|
| `peel-globals`, `lib/lowering/compile-front.chiral:368` | `sk-peel`, text `peel-why` `:345-357` | C1 peel 4, C2, C3, C4, S7 |
| `datas->n-k`, `:391-397`, drop at `:396` | **none** | C1 313 data drops in P |
| `prims->n`, `:473-476`, drop at `:475` | **none** | C1 471 extern drops in P, C3 3 |
| closure poison, `closconv.chiral:798` (`st-add-pois`), dropped by `keep-fams`, `closconv-driver.chiral:99-108` | **none** | S2, 0 families |
| `u-dsk-fam`, `closconv-driver.chiral:208` | `sk-defunc` | C5, C6b |
| `lower-pool`, `lib/lowering/compile-back.chiral:273-274` | `sk-extern` carrying lowering's text | C5, C6a, C7, C9, C10, K, K1 |
| `filter-erasable`, `:188-195`, silent arm `:192` | `sk-extern op` at `:193-195`; **none** at `:192` | C8, C10, C8x; S1 0 |
| `prune-pass`, `:208-215`, `first-missing` none at `:214` | **none** at `:214`; `sk-callee` at `:215` | S4 unreachable; K |

The record list `lower-defs` and `back-program-x` build (`compile-back.chiral:276-281`,
`:433-450`) reaches `ca-round`, whose `elf-ok` arm drops it (`compile-all.chiral:51-52`)
and whose `elf-err` arm prints it only after the round loop settles
(`:58-64`). `prog/compiler.prog:15-20` writes the ELF and exits 0 on `ca-ok`, and traces the
message and exits 1 on `ca-err`. `bin/chirality`'s `compile` deletes the compiler's stderr
on success (`bin/chirality:130-136`) and so does `check` (`:179-181`), so even a record the
compiler printed would not reach the person who ran it.

### 2.3 The originating reasons in lowering

Twenty-one producer sites in `lib/lowering/upper/lower.chiral` build an `er-skip`,
`ea-skip`, `bo-skip`, `tr-skip`, `tb-skip` or `le-skip` from a literal or a `str-cat`
(`grep -n '(er-skip \|(ea-skip \|(bo-skip \|(tr-skip \|(le-skip \|(tb-skip '`, keeping
literal and `str-cat` arguments). The seven sums carry `(reason Str)`
(`:125-131`). Seventeen relay arms pass `r` through unchanged (`:312`, `:323`, `:325`,
`:340`, `:353`, `:362`, `:372`, `:383`, `:385`, `:397`, `:400`, `:405`, `:410`, `:412`,
`:423`, `:431`, `:475`). Outside the file the payload is read at `compile-back.chiral:273`
and `:399`, `prog/optimizer-census.prog:161` and `prog/e259-region-buffer.prog:127`.
Each producer, classed by what its evidence can mean:

| line | text | class at HEAD | who owns it, and when it becomes a fault |
|---|---|---|---|
| `:290` | unbound var | **fault** | `E283`'s back-entry walk refuses an open `NCore` body (`docs/elements/specs/E283-closed-frame-SPEC.md:18-26`); its audit residue R3 leaves a frame lowering builds short itself as this skip (`:40`) |
| `:293` | string literal not in the literal table | **fault** | the table is `program-lits` over the same defs (`compile-back.chiral:130-131`, `:434`) |
| `:299`, `:339` | call returns several words | **fault** | every `TalSig` lowering builds has one result: `def-sigs` (`compile-back.chiral:84-87`) and `prim-table` (`:61-70`); `E263` kept the lowering at one result (`docs/elements/ledger.md:516`) |
| `:351` | con: unknown ctor | **fault** | the data type was found at `:349`; the kernel checked the constructor |
| `:365`, `:414` | case on non-data | **fault** | the kernel types a case scrutinee as data |
| `:420` | branch not a ctor | **fault** | the one source route, a user name spelling a lowering label (PRB-196), closed with `E310` built (`docs/elements/ledger.md:563`) |
| `:297`, `:302`, `:334` | reference stays upper; call target not lowered | cascade | the callee was dropped at the peel or its site excluded by the closure pass; a fault once the peel and site drops are paid (`LE80`, `LE85`, `LE81`, `LE79`, `LE82`) |
| `:331` | extern does not lower: `<n>` | cascade | of a `prims->n` drop; a fault once `LE80` and `LE85` are built |
| `:349`, `:381`, `:408` | con / outline / case on unknown data | cascade | of a `datas->n-k` drop; a fault once `LE80` and `LE85` are built. The inventory filed `:381` under S5; it carries `:408`'s evidence in a non-tail position |
| `:303` | prim stays upper | debt C10 | `LE86` |
| `:304` | lambda stays upper | debt C7 | `LE82`; a fault once `E327` and `E323` are built and neither the census nor `LE82`'s fixtures reach it (`docs/arcs/parts/lowering-and-emit-LE82.md:519-523`) |
| `:319`, `:321` | partial application; over-application | debt C9 | `LE81` |
| `:336` | higher-order application | debt C6a, C6b | `LE79`, `LE83`; a fault once `LE79`, `LE83` and `E327` are built (`docs/arcs/parts/lowering-and-emit-LE79.md:409-416`) |
| `:473` | body is not a lambda chain | debt C5 | `LE81`; a fault once it is built (`docs/arcs/parts/lowering-and-emit-LE81.md:322-328`) |

Erase's structural reasons (`lib/lowering/tal/erase.chiral`) are the same class one pass
down. `E303` (`lowering-and-emit/LE43`, minted, no SPEC) types them `xr-internal` and fails
the compile on each, reached or not (`docs/elements/ledger.md:556`). `prune-pass`'s
`first-missing` none arm (`compile-back.chiral:214`) drops a def with no record and cannot
be reached: `cb-all-in` answered false, so some callee is missing.

### 2.4 What names the same records elsewhere

- `E184` (`enforcement/N1`, design): a fate per def, and *"`compile-all.chiral:34-38` stops
  discarding `skips` on the `elf-ok` arm"* (`docs/elements/ledger.md:328`). Cited; this row
  places nothing on it.
- `E332` (`enforcement/N14`, design): a census program re-deriving the peel and
  `datas->n-k` (`docs/elements/ledger.md:585`). Cited.
- `E315` (`baseline-alignment/AL12`, design): refuses a root def that cannot lower under
  any use (`docs/elements/ledger.md:568`).
- `LE48` (designed, unminted): Shape B, *"a drop record, fatal when reached"*, one walk in
  `datas->n-k` answering lowered types and drops, closed under reference, `term->ntalty`
  refusing a dropped name, the reason `why-ty`'s, escaped once by `str-shown`
  (`docs/arcs/parts/lowering-and-emit-LE48.md:151-169`, `:187-196`). Its unreached drop is
  *"a record discarded on success, as `E303`'s extern kind"* (`:165`), and its question 8,
  *"Do unreached drops print on success?"*, is deferred to `E184`, *"surfacing unreached skips is a
  question over every skip kind"* (`:196`). Its question 7 orders it after `E294`, which adds
  `drops` to `FR` and `CEnv` (`:195`); its question 2 says `E294`'s `datas-drops` *"is never
  written, or goes if built first"* (`:190`).
- `LE7` (`E97`, built): its row still wants *"the expression-level reason typed"*
  (`docs/arcs/lowering-and-emit-arc.md:284`).
- `E295` (`checker-core/CK53`, SPEC written, unbuilt): the one escaper, `str-shown` in
  `lib/prelude/string.chiral`, at every join of source text into a message
  (`docs/elements/ledger.md:548`). `grep -rn '(def str-shown' lib` is empty.
- `E367` §6: ledger 1 holds *"every `SkRec` a root's compile produces, reached or not,
  keyed by root and def"*; *"The roots it covers and how it reads them, in process or from a
  compiler output, are the design's, with the cost slice-measured first"*
  (`docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:464-475`). Its order:
  *"Ledger 1 lands before the first lowering row that makes a skipped def lower"* and *"No
  lowering row waits on either ledger"* (`:508-516`). `LE70` is `open` for the re-run
  (`docs/arcs/lowering-and-emit-arc.md:711`).

### 2.5 The inventory's probe

`skip-census.prog` (139 lines, archive `probe/`) runs `compile-all`'s round loop to find the
round that stands (`skc-round`, its `:113-129`, a copy of `ca-round`,
`compile-all.chiral:34-64`) and then re-runs that round's front and back piecewise
(`skc-census`, `:88-111`: `collect`, `closconv-sig-x`, `peel-globals`, `datas->n-k`,
`prims->n`, the `lower-pool` loop, `erase-fn`, `prune-fix`). It sees the silent drops by
diffing `sig-datas` against the `NData` list and `sig-prims` against the `NPrim` list
(`:39-55`). Every lowering row that changes the pipeline (`LE79`'s `M`, `LE81`'s arity
pass, `E323`'s eta pass) changes what the copy must mirror.

### 2.6 Measured here: the slice

Ten roots, each resolved as the archive's `run.sh` does, then compiled by
`bin/chirality-bin` and run through the archived probe, under
`tools/contain/contain.sh -m 1536`, peak 811 MB, 2026-11-22:

| root | compile | probe | records | compiler stderr |
|---|---|---|---|---|
| `prog/compiler.prog` | 1.87 s, exit 0 | 2.62 s | 11 | 0 bytes |
| `prog/e196-encoding-sweep.prog` | 0.02 s, exit 0 | 0.03 s | 11 | 0 bytes |
| `prog/scriba/samples/t7_pty_cap.prog` | 0.08 s, exit 0 | 0.10 s | 11 | 0 bytes |
| `tools/test/samples/e170_port_twin.prog` | 0.02 s, exit 0 | 0.02 s | 10 | 0 bytes |
| `tools/test/samples/e310/p2_lift.prog` | 0.02 s, exit 0 | 0.02 s | 1 | 0 bytes |
| `tools/test/samples/e256_short_chain.prog` | 0.02 s, exit 1 | 0.02 s | 3 | 200 bytes |
| `tools/test/samples/e256_erased_arg.prog` | 0.02 s, exit 1 | 0.02 s | 2 | 171 bytes |
| `prog/samples/e108_shift.prog`, `e109_bput_u16_le.prog` | 0.02, 0.05 s | 0.02, 0.07 s | 0 | 0 bytes |

`prog/samples/e42/supervisor_accept.prog` did not resolve under that path list. The
compiler's own compile emits and prints nothing, over these eleven records:

```
REC defunc mach-galo | lambda chain shorter than its type
REC defunc mach-gbnw | lambda chain shorter than its type
DATADROP PtyReadR
DATADROP PtyAcqR
PRIMDROP pty-close
PRIMDROP pty-read
PRIMDROP adopt-pty
LOWER alloc-growing | reference stays upper: mach-galo
LOWER x64 | lambda stays upper
LOWER mach-gbnw | body is not a lambda chain
LOWER mach-galo | body is not a lambda chain
```

Five of the eleven have no record in the compiler. `e256_short_chain`'s stderr, on a
refused compile, renders a lowering reason under the extern label:
*"compile-main: extern does not lower: partial application"*. That text is pinned by nine
gate files (`grep -rlF 'extern does not lower: ' tools/test prog`), among them
`tools/test/defunc-blame.sh:146` and `prog/gate-seal.chiral:173-174`.

### 2.7 The cascades

The inventory's K row lists the leaves of P's 136 cascade records as C6a 92, C5 30, C6b 4,
C7 3, C8 2, C4 2, C6c 1, which sum to 134; two P cascade records resolve to no recorded
leaf in its table. M's 408 resolve in full. Its leaf resolution (`scripts/leaf.py`) parses
the callee out of lowering's text, `why.split(': ',1)[1]`, because the record carries it
only as text.

### Prior art

- **Report and continue, an opt-in to fail.** GCC reports a warning and continues, and turns
  them into errors only on request: `.planning/sources/GCCWARN.txt:6679-6683` *"Turn all
  warnings into errors."* (pin cited by FD-40).
- **The compiler as the producer of its own drop log.** GCC writes one line per call-graph
  clone and per removal for a named consumer:
  `.planning/sources/GCCDEVOPTS.txt:520-523`, FD-22 §7.
- **A compiler fault is its own outcome.** rustc stops at a structural impossibility with
  `bug!`, as at `.planning/sources/RUSTTYSTY.txt:662` *"not an adt"*; GCC names the class
  *"internal compiler error (ICE)"* (`.planning/sources/GCCDEVOPTS.txt:446-447`); Csmith
  counted distinct ICEs in GCC as defects found (`.planning/sources/CSMITH.txt:827-830`,
  pin cited by FD-73).
- **A shrink-only list read from the producer.** rustc's tidy errors on an exempted code that
  has gained its test, under a header saying the list *"will eventually be removed"*
  (`.planning/sources/RUSTTIDYEC.txt:35`, `:258-262`, FD-28 §6). FD-25 §7 and §9: every
  surveyed system has the producer attach the evidence and the reader only read it, and
  *"No surveyed system leaves a re-walking classifier as the sole account of a refusal"*.
- **Unpinned, owed research.** ESLint's bulk suppressions and the type checkers' baseline
  files (the queries `ratchet`, `only shrink`, `allowlist`, `burn.down`, `baseline file`
  over `records/findings.md` found FD-93 alone, LE-32). `rustc`'s ICE exit status was not
  searched for a pin. No conclusion here rests on either.

## 3. The delta

1. **Four silent sites.** `datas->n-k` `:396`, `prims->n` `:475`, the closure poison, and
   `prune-pass` `:214` drop with no record. The compiler's own compile carries five of these.
2. **No compile prints its records unless emit fails.** `ca-round`'s `elf-ok` arm drops the
   list, the driver has nothing to print on `ca-ok`, and `bin/chirality` deletes stderr on
   success.
3. **Faults ride the skip channel.** Eight producer sites at `:290`, `:293`, `:299`, `:339`,
   `:351`, `:365`, `:414`, `:420` and the `:214` arm are compiler defects filed as skips,
   which `prune-fix` and `probe-disps` read as decisions; the sums cannot tell them from a
   debt, since every reason is a string.
4. **A cascade's next name is text.** The ledger's owner map must give a cascade entry the
   owner of its leaf (`E367` SPEC `:479-484`), and only a parse of lowering's text finds it.
   Two P cascade records resolve to no leaf.
5. **No committed reader.** The one count over the compiler's pool,
   `prog/optimizer-census.prog`, counts `compile-fn`'s refusals alone and is dispatched by no
   phase (LE-32). The inventory's probe is a scratch copy of the pipeline.

`LE48`'s record covers the first of the four silent sites and is designed, unminted, with its
extern counterpart in no row.

## 4. The shapes

The three parts each have a fork. Shapes are listed per part.

### Part 1, visibility

**V-A. Print in the compiler, report and continue.** Every silent site files a record;
`compile-all` returns the standing round's records on both arms; the driver prints one line
per record to stderr and a count, and exits 0 when the program emits; `bin/chirality`
forwards stderr on success.
- *Costs:* `CAllR`'s `ca-ok` gains a field and its five readers a pattern
  (`grep -rln 'ca-ok' lib prog tools`: `test-floor.chiral`, `compile-all.chiral`,
  `compiler.prog`, `wield.prog`, `e265-self-heap.prog`); a program importing `prelude/list`
  prints eight lines until `LE79` lands (§2.6, `e196`).
- *Forbids:* a skip that no run shows.

**V-B. Fail the compile on any skip.**
- *Costs:* 172 emitting roots and the compiler itself stop compiling (§2.2, §2.6) until every
  debt row is built.
- *Forbids:* everything V-A forbids, and every program the direction has not yet paid for.

**V-C. V-A, plus a declared strict profile under which any skip fails that program.** On
GCC's `-Werror` pattern.
- *Costs:* a profile knob and its gate, read by programs whose closure is skip-free; it dies
  with `SkReason` at `LE88`.
- *Forbids:* a declared-strict program compiling with a skip.

**V-D. Fail on a skip the tree's ledger does not list.** The compiler reads the ledger.
- *Costs:* the compiler's verdict depends on a file in the test tree; a program outside the
  tree has no entry and fails.
- *Forbids:* a new skip in any compile.

### Part 2, compiler faults

**F-A. A fault arm in each of the seven sums** (`LE37`'s rejected Shape B,
`docs/arcs/parts/lowering-and-emit-LE37.md:158-166`).
- *Costs:* seven declarations and a new pass-through at each of the seventeen relays.
- *Forbids:* a fault filed as a skip.

**F-B. A pre-check per fault class at the back entry** (`E283`'s Shape C, generalised).
- *Costs:* a second walk per class mirroring what lowering resolves (literals, constructors,
  scrutinee types, result counts); FD-25's re-walking classifier, which drifts from the
  producer it mirrors.
- *Forbids:* the classes walked, and nothing a walk misses.

**F-C. Type the reason at the producer.** The seven sums carry a closed `LWhy` in place of
`Str`: a form-debt arm over a closed code, a cascade arm over a closed code and the next
name, a fault arm over a closed code (`E157`'s rule, one constructor per evidence shape,
`lib/typing/diag.chiral:12-18`). One renderer gives today's text byte for byte.
`lower-pool` answers `br-err` on a fault, reached or not, by the route `E283` and `E303`
already design, and files every other `LWhy` in a typed record arm.
- *Costs:* the twenty-one producer sites rewritten, the seven payload types, a renderer of
  about 25 lines, four readers outside the file. The relays are unchanged: they pass `r`
  whole between sums of one payload type.
- *Forbids:* a fault filed as a skip; a cascade whose next name is text; a new reason with no
  arm, since the renderer and `lower-pool` case on `LWhy` with no `_`.

**F-D. Classify the reason string at `lower-pool`.** A list of fault texts matched there.
- *Costs:* about 10 lines.
- *Forbids:* nothing structurally: a renamed text leaves the list silently.

### Part 3, the ledger-1 reader

**R-A. The compiler emits the records; a thin tool collects them.** The report of part 1 is
the ledger's row form. A committed script resolves each root, adds the trivial entry
`bin/chirality check` adds to an entry-less module (`bin/chirality:177-178`), runs the
compiler named by `CHIRALITY_COMPILE` or `bin/chirality-bin`, and prints each report line
keyed by the root.
- *Costs:* about 40 lines of shell; one shipping compile per root, cheaper than the probe on
  every slice root (1.87 s against 2.62 s on the compiler, §2.6).
- *Forbids:* a reader that sees what the compiler does not record; a second copy of the
  pipeline.

**R-B. Commit the probe as a census program.** `skip-census.prog` under `prog/`, as
`optimizer-census.prog` and `E332`'s census are shaped.
- *Costs:* the probe's 139 lines and a copy of the round loop and the back half to keep in
  step with every lowering row (§2.5); a 2.2 MB build per change to the pipeline.
- *Forbids:* nothing the compiler forbids; it sees silent drops without a compiler change,
  which part 1 removes the need for.

**R-C. An in-process reader over `compile-all`.** A root importing `lowering/compile-all`
that calls the real entry and prints `ca-ok`'s records.
- *Costs:* a second binary embedding the whole compiler (requirement 7's last limb,
  `docs/arcs/lowering-and-emit-arc.md:237-239`); what it measures is its own build of the
  compiler, and the shipped binary goes unread.
- *Forbids:* a copy of the pipeline.

## 5. The call

**Part 1: V-A, report and continue. Part 2: F-C. Part 3: R-A.** One element.

**Why report and continue.** V-B fails the compiler's own build (§2.6). V-D puts a test-tree
file inside the compiler's verdict. V-C is a knob whose only life is the interval before
`LE88`, and the strict outcome arrives there as structure: with both ledgers empty `LE88`
deletes `SkReason` and the skip arms, so `compile-fn` has no skip to return and no compile
can skip at all (`docs/arcs/lowering-and-emit-arc.md:729`, `E367` SPEC `:491-495`). Between
now and then, the tree's ratchet is what fails: a new entry reddens `E367`'s gate, a paid
entry left in reddens it as stale. No window opens between an empty ledger and the deletion,
since `LE88` lands at zero in one commit.

**Why F-C.** The fault split is decided where the evidence is, by the producer
(FD-25 §7 option (a)), and the relays cost nothing. F-A pays seventeen pass-throughs for what
a typed payload carries free; F-B walks twice; F-D keeps the class in a string. F-C also
discharges `LE7`'s wanted typing (`docs/arcs/lowering-and-emit-arc.md:284`) and gives part 3
the cascade's next name as a field.

**Why R-A.** The ledger reads what the compiler that ships records, and nothing else. A
census that re-runs the pipeline is a second account that must be kept equal to the first
(FD-25 §9), and the probe is exactly that (§2.5). Part 1 closes the silent sites the probe
existed to see, so the probe retires as an instrument and stays in its archive as evidence.

### What the element builds

1. **Records at the four silent sites.**
   - `datas->n-k` and `prims->n` answer their drops in one walk, iterated until no new drop,
     so the drop set is closed under reference, each drop `(name, why)` with `why-ty`'s text for the first
     refusing field or domain; an extern whose signature names a dropped data type drops with
     that type's reason. `term->ntalty`'s `t-tcon` arm refuses a dropped name, so a def whose
     kept signature names one files `sk-peel` with the type's reason. This is `LE48`'s
     Shape B whole (its questions 1 to 6, `lowering-and-emit-LE48.md:189-194`) with the
     extern half added, and its question 8 answered by item 2 below. **`LE48` folds into this row**: its data record and its extern
     counterpart constrain each other through the drop set, so one element covers both.
   - Each drop files a `SkRec` in a new arm, one for a data type and one for an extern, and
     `bridge-sig` (`compile-front.chiral:482-491`) appends them to the records it already
     passes on.
   - A poisoned family files, at `keep-fams`'s call in `closconv-sig-x`
     (`closconv-driver.chiral:316-321`), one `sk-defunc` per site global through
     `u-dsk-fam`'s existing form (`:204-208`), why *"family poisoned"*. `E375` moves `dsk`
     out of `CState` into the driver; this record is a driver record and survives it.
   - `prune-pass`'s `:214` arm becomes a fault (part 2).
   - `filter-erasable`'s silent arm `:192` is `E303`'s, which files it; this element reports
     whatever it files.
2. **The report.**
   - `CAllR`'s `ca-ok` carries the standing round's records and `ca-err` carries them beside
     its message; `ca-round` stops dropping them on `elf-ok`.
   - `prog/compiler.prog` prints, on both arms, one line per record to stderr, then one count
     line; nothing when there is none. A line carries the def, the record's kind, and its
     detail; a cascade carries its next name as a field. Every source name passes
     `str-shown` once. The order is the record list's, so two compiles of one blob print
     the same bytes. Exact bytes are the SPEC's.
   - `bin/chirality`'s `compile`, `check` and `run` forward the compiler's stderr on success.
   - `format-blame` and `format-causes` render every record that exists today to the same
     bytes: the pinned *"extern does not lower: <reason>"* text (§2.6) stays until the rows
     that make those programs lower delete their pins.
3. **The faults.**
   - `LWhy`, closed: a debt arm over the codes of `:303`, `:304`, `:319`, `:321`, `:336`,
     `:473`; a cascade arm over the codes of `:297`, `:302`, `:331`, `:334`, `:349`, `:381`,
     `:408` and the next name; a fault arm over the codes of `:290`, `:293`, `:299`/`:339`,
     `:351`, `:365`/`:414`, `:420`.
   - `lower-pool` answers `br-err "internal error: lowering: <def>: <reason>"` on a fault arm,
     reached or not, before the prune reads anything; `prune-pass`'s `:214` arm the same.
     `lower-pool` files a debt or cascade in a typed record arm in place of
     `(sk-extern er)` at `:274`, rendered as today.
   - A site whose owning row hands it over (`:304`, `:336`, `:473`, `:319`, `:321`, the
     cascade codes once their drops are paid) moves its code from the debt or cascade arm to
     the fault arm. If this element builds after the handing row, its build moves every
     site the census reads at zero; if before, the handing row's commit moves its own.
4. **The reader.** `tools/skip-ledger/skip-ledger.sh` (`MAP.md:131`, one folder per tool):
   given a root list, prints `<root>\t<report line>` for every report line of every root,
   sorted, with the compiler named by `CHIRALITY_COMPILE`. A root that fails to resolve or
   load prints one line saying so. The populations, the ledger file, and the new and stale
   rules are `E367`'s.

### Decisions

| # | question | disposition | ground |
|---|---|---|---|
| 1 | Does a skip fail the compile once `E367`'s ledgers allow it? | RESOLVED: no; report and continue, the ratchet fails on a new or stale entry, and `LE88`'s deletion makes a skip unrepresentable | §5 above; `docs/arcs/lowering-and-emit-arc.md:729`, `:735`; PRINCIPLES' push invariants into the substrate |
| 2 | Which reasons are faults? | RESOLVED: the eight producer sites and `:214` in §2.3's fault class; the cascade and debt codes pass as their rows hand them over | §2.3, each with its ground |
| 3 | Is a fault fatal when unreached? | RESOLVED: yes | `E283` (`E283 SPEC:18-26`) and `E303` (`docs/elements/ledger.md:556`) settled the same for their faults |
| 4 | Does the compiler emit the ledger or does a census read it? | RESOLVED: the compiler emits; a thin tool collects | §5 above; FD-25 §9; §2.6's cost |
| 5 | Is an unreached library skip in a user program printed? | RESOLVED: yes | the row: *"every skip is seen"* (`docs/arcs/lowering-and-emit-arc.md:728`); `LE48` question 8 and `LE43` §5 question 5 asked it over every skip kind, and the direction homes every skip in this arc (`:735`) |
| 6 | A distinct exit status for an internal error? | RESOLVED: no; `br-err` and exit 1, the text naming it | `E283` and `E303` route their faults through `br-err`; no gate reads more than exit and text |
| 7 | Does `LE48` stand beside this row? | RESOLVED: it folds in; the arc's precedent folds a row whose obligation is an instance of another's (`LE35` into `LE60`, `LE61` into `LE57`, `docs/arcs/lowering-and-emit-arc.md:312`, `:702`) | §5 item 1 |
| 8 | Is the record retyped from `sk-extern` at `:274`? | RESOLVED: yes, to a typed arm rendering today's text | `LE7`'s wanted (`:284`); the text is pinned, the label is not |

No question needs the author.

### Order

- **`E367` (`LE70`).** `LE70`'s re-run design reads this design: ledger 1's row is this
  element's report line keyed by root. This element builds before ledger 1 binds; ledger 1
  then baselines on the reader. No lowering row waits on either (`E367` SPEC `:516`).
- **`LE79` (`E384`).** Independent. It clears the C6a records; `:336` moves to the fault arm
  once `LE79`, `LE83` and `E327` are all built (`LE79.md:409-416`). Shared file
  `lower.chiral`: serial builds, the second rebased.
- **`LE80` (`E383`).** Independent. It removes C1, 788 records, among them the compiler's
  five silent drops; after it the drop arms carry C3 and `LE48`'s sizing shapes. Shared
  region `datas->n-k` and the kind map (`E383`'s `datas->n takes the Sig`,
  `docs/elements/ledger.md:636`): serial, the second rebased.
- **`LE81`.** Independent. `:473`, `:319` and `:321` move to the fault arm when it is built
  (`LE81.md:322-328`); its retirement of `u-site-why`'s first arm (`closconv-driver.chiral:190-193`)
  shares the file with the poison record.
- **`LE82`.** Independent. `:304` moves to the fault arm once `LE82`, `E327` and `E323`
  are built (`LE82.md:519-523`).
- **`E327`.** A condition for `:304`, with `E323`, and one of three for `:336`.
- **`E294`.** Either order. The first to build adds the drop set to `FR`; built after this,
  `E294` writes no `datas-drops` (`LE48.md:190`, `:195`).
- **`E283`.** Its judge rows R3 and R5 pin `skip unbound var` (`E283 SPEC:379-380`); this
  element makes `:290` a fault, and whichever builds second re-pins them. Its audit residue
  R3 closes here.
- **`E303`.** Independent. Erase's faults are its; both use `lower-pool`'s and
  `back-program-x`'s `br-err` route, and the second to build reuses the first's. Its design
  text, *"an unreached ... record discarded on success"*, stops holding when this builds.
- **`E295`.** Built first: the report's join calls `str-shown`.
- **`LE88`.** After this and both empty ledgers. It deletes the record channel, the report
  printer and `tools/skip-ledger/`; `LWhy`'s fault arm outlives it as lowering's one failure,
  and the drop arms of `datas->n-k` and `prims->n` become faults then.

## 5a. The position sweep: [[banks/attack-position]] Shard 3, the terminal

The report joins def names, type names, extern names and reasons into lines a terminal
reads, and the ledger file is read in a terminal and a diff. Shard 3
(`docs/banks/attack-position.md:175-190`) applies, held as `LE43` §5a and `LE48` §5a hold it:

| class | CWE | today | held by |
|---|---|---|---|
| a control sequence the terminal executes, or one that answers back | 150 | names print raw in `format-blame` on a refused compile (§2.6) | `str-shown` once per name at the report's join (`E295`) |
| a forged line from a newline or carriage return in a name | 117 | as above | the same escape; one record is one line, which the ledger's line form needs |
| OSC 52 and OSC 8 | 150 | as above | the same escape |
| a fake prompt from stripped escapes | 150 | none stripped | escaping keeps the bytes visible |
| bidi controls in a name | 150 | printed raw | the same escape until the reader refuses them (PRB-102) |
| an echoed literal of unbounded length | 400 | names bounded by their source | named limit: the report is linear in the record count, each name at most four bytes per source byte under `str-shown`; 11 lines on the compiler today |
| a source name spelling a printer marker | 150 | the report prints no marker | nothing to hold |

## 6. The mint packet

- **Elements:** one. The typed reason gives the report its kinds and the cascade its next
  name; the report is the reader's row form; the drop records and the closure under
  reference share one drop set. Each part alone leaves another unmeasurable.
- **Band:** `UNASSIGNED`. The arc reserves no block.
- **Catalog row:**
  `| E<NN> | **Every skip is seen and every compiler fault is an error**: datas->n-k and prims->n answer their drops in one walk closed under reference, each a record with why-ty's reason, term->ntalty refusing a dropped name (LE48's Shape B with its extern half); a poisoned closure family files a record per site; lowering's seven result sums carry a closed LWhy (debt, cascade with its next name, fault) in place of Str, and lower-pool fails the compile on a fault, reached or not, as prune-pass's unreachable arm does; compile-all returns the standing round's records on both arms, the compiler prints one line per record and a count on every run through str-shown, and bin/chirality forwards it; tools/skip-ledger lists every root's report lines as E367's ledger 1 | law | GCC's warning report with -Werror opt-in (GCCWARN:6679-6683, FD-40); GCC's clone and removal dump for a named consumer (GCCDEVOPTS:520-523, FD-22); rustc's bug! at a structural impossibility (RUSTTYSTY:662); rustc tidy's shrink-only exemption list (RUSTTIDYEC:35, :258-262, FD-28) | IMPL | requirement 8 under the 2026-11-22 direction: 172 of 322 emitting roots carry skips no run shows, four sites drop with no record, compiler faults ride the skip channel; LE-33. Designed by lowering-and-emit/LE87, folding LE48 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Every skip is seen and every compiler fault is an error: drop records at datas->n-k and prims->n closed under reference (LE48's Shape B and its extern half), poison records at keep-fams, LWhy in lower.chiral's seven sums with lower-pool's br-err on a fault and prune-pass :214 a fault, CAllR carrying records on both arms, prog/compiler.prog printing them with a count, bin/chirality forwarding stderr on success, tools/skip-ledger/skip-ledger.sh. Check: a phase, R1 prog/compiler.prog's compile printing its records with exit 0, the five drops among them while LE80 is unbuilt; R2 t7_pty_cap naming PtyReadR's drop and its reason on one-vec, acquire-then-read and open-pty-cap; R3 an extern naming a dropped type recorded with the type's reason; R4 e196 printing foldl and list-sort's cascade with its next name while LE79 is unbuilt; R5 an in-process judge over hand LCore, one def per fault code failing the compile naming the def, unreached beside a clean entry; R6 a name holding byte 27 printing \x1b once; R7 skip-ledger.sh over three roots byte-identical across two runs; U1 every root's ELF byte-identical to the base binary's; U2 every refusal text a gate pins unchanged; mutants MS (a drop with no record, R1 R2 red), MF (a fault filed as a debt, R5 red), MP (ca-ok's records dropped, R1 R4 red), MC (no closure under reference, R3 red), ME (no str-shown, R6 red), MW (bin/chirality deleting stderr on success, R1 red); BUILD RULE C1 == C2. Waits on E295 built. | lowering-and-emit/LE87, LE48, PRB-205 | SH |`
- **Size:** about 11 files and 450 lines with the gate. `compile-front.chiral` about 50
  (`LE48`'s 30, the extern half 15, `bridge-sig` 5); `lower.chiral` about 70 (the `LWhy`
  family 15, five payload lines, twenty-one producers, the renderer 25); `compile-back.chiral`
  about 25 (`lower-pool`'s fault and record arms, `:214`, `probe-arms`' render, `back-program-x`);
  `skip-diag.chiral` about 25 (three arms through five accessors and `blame-chain`);
  `closconv-driver.chiral` about 10; `compile-all.chiral` about 10; `prog/compiler.prog` about
  15; four `ca-ok` or `le-skip` readers one line each; `bin/chirality` about 6;
  `tools/skip-ledger/skip-ledger.sh` about 40; the phase script and judge about 150. Basis:
  the spans in §2 read in full, `LE48`'s size, and `E283`'s judge at about 60 lines
  (`lowering-and-emit-LE37.md:228-233`).
- **Blocking condition:** `E295` built.
- **Related:** [[arcs/parts/lowering-and-emit-LE48]], [[arcs/parts/lowering-and-emit-LE70]],
  [[arcs/parts/lowering-and-emit-LE43]], [[arcs/parts/lowering-and-emit-LE37]],
  [[banks/erasure]], [[banks/verification]], [[banks/attack-position]].

### Residue for the orchestrating session

1. The roster row's state moves `open` to `designed` by hand; this run did not call
   `pack.py --start`, since the arc file is held.
2. `LE48` folds into this row: its roster row takes the fold, and its design a pointer here.
3. `LE70`'s re-run design takes ledger 1's row form from §5 item 4; the populations P and M
   are its choice.
4. Two of P's 136 cascade records resolve to no leaf in the inventory's table (§2.7); the
   per-root output was not archived. The SPEC's step 0 re-runs the probe over P (183 s at
   814 MB peak, LE-33) to name them.
5. Stale on build: [[banks/erasure]] shard H's *"dropped silently"* (`docs/banks/erasure.md:92-94`),
   `LE48`'s and `E303`'s *"discarded on success"*, and `E367` SPEC §6's mention of an in-process
   reader as open.
6. Prior art owed to a `research` run: ESLint's bulk suppressions, the type checkers'
   baseline files, rustc's ICE exit status.
7. `prog/optimizer-census.prog`'s `skipped=10` pin (`tools/test/opt-census.sh:58`, `:144`)
   counts `compile-fn`'s refusals alone and changes meaning when the payload is typed; its
   reader takes one line here, and its count is superseded by the reader for skips.
