---
row: tool-authority/TA1
arc: tool-authority
title: `openat` declared in `lib/ports/file.port` beside `open-rw` and `open-create`, and the six out-of-floor declarations become imports of it
kind: port
origin: bind
req: 1
status: draft
updated: 2026-10-04
---

# tool-authority/TA1: the read-only naming crossing declared in `lib/ports/file.port`, and the six out-of-floor declarations become imports of it

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the read-only open of a path is declared once, in
  `lib/ports/file.port` beside `open-rw` and `open-create`, and every module
  that opens a path read-only reaches it by import. No module outside
  `lib/ports/` declares it.
- **Serves:** requirement 1 of [[arcs/tool-authority-arc]], *"Every
  name-to-descriptor crossing is declared inside `lib/ports/`."*
  (`docs/arcs/tool-authority-arc.md:26`). This row discharges the `openat` half
  of its observation; `raw-proc-spawn` is `TA2`'s.
- **Goal:** [[goals/coding-agent]], condition 1.
- **First consumer:** `E208`'s judge floor. Its step 2 reads tree files through
  this crossing and waits on this row
  (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:316`,
  FLAG at `:351-361`). A judge declares no `extern`
  (`records/author-calls.md:698`), so the crossing has to come from a `.port`.

## 2. What the tree holds

Measured 2026-10-04 at `3d0a48b`, uid 0.

- **Banks:** [[banks/port]] Shard 2 places every extern in the `lib/ports/*.port`
  registries (`docs/banks/port.md:122`). [[banks/capability]] holds the grant
  operations; this row touches none of them, since the crossing still returns a
  raw `I64` and the mint is `TA13`'s. Neither bank names a read-only open.

### The crossing as it is

| what exists | where | rung | reached by |
|---|---|---|---|
| the registry's own rationale: a NAME becomes a descriptor only here, and naming `open-rw` is strictly more authority than naming `read` | `lib/ports/file.port:3-7` | IMPLEMENTED | text only |
| `open-rw`, `open-create`, the two in-floor naming opens | `lib/ports/file.port:14`, `:15` | ENFORCED | 27 call sites in 17 files under `lib/`, `prog/`, `tools/test/` |
| the façade re-exports `ports/file` | `lib/ports/ports.chiral:35`, listed at `:19` | IMPLEMENTED | every importer of `ports/ports` |
| the routing `"openat" -> "nb-sys-openat"` | `lib/lowering/tal/crossing-wraps.chiral:20` | ENFORCED | the erase pass |
| the TAL body: `openat(AT_FDCWD=-100, path, 0, 0)`, flags constant **0**, so `O_RDONLY` with no `O_CLOEXEC` | `lib/lowering/tal/sys.chiral:27-37`, constant at `:34` | ENFORCED | `crossing-wraps:20` |
| its siblings, each wrapper named for its mode: `nb-sys-open-rw` flags `524546`, `nb-sys-open-create` flags `525122` | `lib/lowering/tal/sys.chiral:654-661`, `:670-677` | ENFORCED | `crossing-wraps:34-35` |
| the syscall rows: all three wrappers issue syscall 257 | `lib/lowering/tal/target-linux.manifest:36`, `:37`, `:46` | ENFORCED | phase 5, `tools/test/syscall-manifest.sh` |
| the loader refuses a second declaration of one extern name | `lib/module/loader.chiral:472-475`, `r-redeclared` | ENFORCED | every load |
| `lib/sys-linkage.chiral`, named as the routing invariant's other half | `lib/lowering/tal/crossing-wraps.chiral:8-10` | absent | the file does not exist |

### The six declarations and their callers

Every declaration is `(extern openat (=> Bytes I64))`, one argument, a
NUL-terminated path, and every caller passes a path built with `bcat … nul-byte`.
No caller passes a flag, because the type has no place for one.

| declaration | callers | `ports/file` in its blob closure |
|---|---|---|
| `lib/module/resolve.chiral:49` | `:201` (`open-ext`) | yes, via `ports/ports` at `:44` |
| `prog/wield.prog:14` | `:37` | yes, via `lowering/compile-all` at `:12` |
| `prog/paren-audit.prog:36` | `:213` | yes, via `ports/ports` at `:33` |
| `prog/prose-lint.prog:45` | `:233` | yes, via `ports/ports` at `:41` |
| `prog/samples/e106_drain_control.prog:18` | `:34`, `:35`, `:36` | **no**: its one import is `prelude/prelude` at `:16` |
| `prog/shape-census.prog:58` | `:596` | yes, via `ports/ports` at `:54` |

Closure column measured by `chirality_blob_file lib:prog <root>`, counting
`(end-module "ports/file")` at line start. Three more call sites reach the
resolver's declaration by import: `lib/evidence/test-floor.chiral:359`, `:603`,
and `tools/test/samples/e170_resolve_observe.prog:41`. The floor's header records
why it cannot declare its own: *"a duplicate extern is `load: extern
redeclared: openat` (measured)"* (`lib/evidence/test-floor.chiral:184-186`).
None of the six files spawns a process (0 matches for `proc-spawn`, `run-elf`,
`raw-proc-spawn`, `spawn-in-pty`, `run-filter` in each).

### What the compiler's closure holds

`chirality_blob_file lib:prog prog/compiler.prog` holds 61 modules. `ports/file`
is among them (1 marker), and so are `lowering/tal/crossing-wraps`,
`lowering/tal/sys` and `lowering/tal/target-linux` (1 each). `module/resolve` is
outside (0). The blob holds 0 lines opening `(extern openat`, so the compiler
routes a crossing it never declares. Any edit to `lib/ports/file.port` is an
edit to compiler source and owes the build rule
(`docs/definitions/working-discipline.md:15-50`).

### Why `open-rw` cannot serve the readers

The E208 SPEC records the measurement at
`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:241`: as uid
65534, `O_RDONLY` opened four tree files and `O_RDWR` was refused `EACCES` on
all four; `O_RDWR` on the running `bin/chirality-bin` was refused `ETXTBSY`.
Re-measured here as uid 0: `O_RDONLY` on `/proc/self/exe` returned fd 3 and
`O_RDWR` was refused `ETXTBSY` (-26). Root bypasses the permission check and
does not bypass the text-busy one, so a running executable separates the two
opens under any uid.

### Conventions the shapes are read against

| convention | where |
|---|---|
| every `.port` crossing is a named extern with a fixed type; no registry takes a mode or flag word as an argument | `lib/ports/*.port`, 51 externs (`docs/arcs/enforcement-arc.md:600`) |
| a registry buys a naming boundary, what a module may name, at zero bytes | `lib/ports/fd.port:9-12`, `lib/ports/ports.chiral:26-29` |
| the narrowing is structural because the refinement language is integer intervals and cannot express "this flag word lacks `O_RDWR`" | `docs/decisions/decision-tool-capability.md` §3 (`:67`), `lib/typing/refine.chiral:13-18` |
| the registry boundary is a convention: a module reaches naming authority by writing one `extern` line | `docs/decisions/decision-tool-capability.md` §5 (`:132-150`) |
| regularity: things that behave differently look different | `docs/definitions/design-principles.md:19-27` |
| P4, the safe path is the cheap path | `PRINCIPLES.md:123-131` |

### Neighbouring rows

`TA3` states each naming crossing's flag word in `file.port`
(`docs/arcs/tool-authority-arc.md:201`). `TA4` decides whether the read-only open
gets `O_CLOEXEC` (`:202`). `TA9` adds a dirfd-relative open (`:207`). `TA12`
checks placement tree-wide (`:210`). `TA13` makes the opens return a linear `Fd`
(`:211`). `TA15` places the other crossings, the raw `close` among them
(`lib/module/resolve.chiral:50`, `prog/samples/e106_drain_control.prog:19`,
`lib/protocol/term.chiral:137`).

## 3. The delta

Subtracting §2:

1. **No `.port` declares the read-only open.** The routing, the body and the
   syscall row exist; the declaration lives in six modules outside the floor.
2. **The crossing's surface name is the syscall's name.** `openat` is the
   syscall all three wrappers issue (`target-linux.manifest:36`, `:37`, `:46`),
   and the two in-floor siblings name their mode (`open-rw`, `open-create`). The
   read-only one is the only crossing in the family whose name does not say what
   it opens for.
3. **`e106_drain_control.prog`'s closure lacks `ports/file`**, so it gains an
   import where the other five lose a line.
4. **No check observes that the crossing opens read-only.** Phase 5 checks the
   syscall number and Phase 7 checks that roots compile. Nothing runs an open
   and reads its result against `open-rw`'s.

The flag word (`TA3`, `TA4`), the dirfd (`TA9`), the linear result (`TA13`) and
tree-wide placement (`TA12`) stay outside the delta.

**Verdict:** a real delta. Small, and inside the compiler's closure.

## 4. The shapes

Prior art, learned by `web_search` 2026-10-04 and **pinned by no `FD` row**
(owed research, §5 Q6):

- Go's `os` package offers `Open` (read-only), `Create`, and `OpenFile(name,
  flag, perm)`, documented as the generalized call most users skip.
- Rust's `std::fs` offers `File::open` (read-only), `File::create`, and the
  `OpenOptions` builder whose booleans become the flag word.
- CPython's `os.open(path, flags, mode)` takes the raw integer; the builtin
  `open` takes a mode string.
- WASI preview 1's `path_open` takes `oflags` and a rights mask, and the rights
  granted are bounded by the rights of the directory descriptor it opens under.

Each of the three languages offers both a named read-only open and a general
flag-taking one. None of them ties authority to which open a module may name,
so the general form widens nothing there. WASI ties read against write to the
descriptor the caller holds, the attenuation chirality lacks until `TA9`.
`records/findings.md` FD-71 pins Capsicum's rights mask (`:2679`) and WASI's
component-model resources (`:2681`); no row pins `path_open`.

### Shape A: placement under the current name

- **Form:** `(extern openat (=> Bytes I64))` appended to `lib/ports/file.port`
  after `:15`. The six declarations are deleted; `e106` gains
  `(import "ports/file")`. Nothing under `lib/lowering/` moves, which is the
  row's text.
- **Costs:** one compiler generation cycle. The smallest edit.
- **Forbids:** nothing new. It keeps §3 item 2: three opens, two named by mode
  and one by syscall.

### Shape B: placement under a mode name, `open-ro`

- **Form:** `(extern open-ro (=> Bytes I64))` appended after `:15`, its comment
  stating the access mode. The flag word's sentence is `TA3`'s. The wrapper is
  renamed `nb-sys-open-ro` to match its siblings: `crossing-wraps.chiral:20`,
  `sys.chiral:30-31` and its list entry at `:1343`,
  `target-linux.manifest:46`. The flag constant at `sys.chiral:34` is untouched.
  The 12 call sites in 10 files are renamed.
- **Costs:** four lowering lines across three files beyond A, and 12 call-site
  renames. Docs that name the crossing `openat` then read the syscall's name,
  which stays true of the syscall.
- **Forbids:** reading `openat` in source as a crossing. The name is left to the
  syscall all three wrappers issue. `TA4`'s outcome cannot falsify `open-ro`,
  since either flag word it picks keeps the access mode read-only.

### Shape C: one general open taking a mode

- **Form:** a single `(extern open-at (=> Bytes OpenMode I64))`, with
  `OpenMode` a declared sum (`ro`, `rw`, `create`) or a raw flag `I64`, the
  `OpenOptions`, `OpenFile` and `os.open` form. One TAL body reads the mode.
  `open-rw` and `open-create` are retired into it.
- **Costs:** a new TAL body that branches or masks; the two in-floor crossings
  and their 27 call sites rewritten; `nb-spawn-in-pty`'s internal call to
  `nb-sys-open-rw` (`sys.chiral:705`) rewired; a sum type in a `.port`.
- **Forbids:** an import-level distinction between reading and writing. A
  module that may name the general open may write, create and truncate, the
  authority `file.port:5-7` argues is larger. The tree has no descriptor rights
  to bound it afterwards, so C hands every reader the writer's authority. With a
  raw flag `I64` it also admits `O_CREAT` or `O_PATH` combinations nobody named.

### Shape D: the read-only open in a registry of its own

- **Form:** `lib/ports/file-read.port` holding `open-ro`, with `ports/file`
  keeping the writers and the façade importing both.
- **Costs:** a tenth registry, a façade line and its comment.
- **Forbids:** nothing reachable today. Every consumer in §2 imports
  `ports/ports` or reaches it through `lowering/compile-all`, and E208's floor
  imports `ports/ports` (SPEC `:313`), so the façade hands each of them the
  writers anyway. The split stays available later without renaming anything.

**The tree does not settle the shape.** A and B differ on a name the arc row
fixed by default, and C is the published general form. The row runs the
pipeline.

## 5. The call

- **Chosen:** Shape B, `open-ro`, declared in `lib/ports/file.port`.
  - Over C: C dissolves the registry boundary that `file.port:3-7` and
    `decision-tool-capability` §2 rest on, and the refinement language cannot
    restore it (§3 of that decision). The published general forms are safe in
    their languages because nothing there gates which open is importable.
  - Over A: the three crossings issue one syscall and differ only by mode, and
    the regularity test asks that what behaves differently look different
    (`docs/definitions/design-principles.md:22-24`). A leaves one of the three
    named by the shared syscall.
  - Over D: D narrows nothing any consumer imports today.
- **The six sites become imports in place.** Each `(extern openat …)` line is
  replaced by `(import "ports/file")` on the same line, so each module names the
  registry its open comes from (the narrow-import convention of
  `lib/ports/ports.chiral:13-15`) and no citation past the declaration shifts.
  Five of the import lines repeat a closure the module already has, and the
  resolver dedups (`seen-insert`, `lib/module/resolve.chiral:139`). In `e106` the
  import is what brings the crossing in.
- **The cut lands as one commit.** Once `file.port` declares the crossing, the
  five modules whose closure holds `ports/file` are refused at load by
  `r-redeclared` (`lib/module/loader.chiral:475`) until their declaration is
  gone, so the declaration and the six removals cannot land apart.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | One general open with a mode, or a named crossing per mode | RESOLVED: named per mode | `lib/ports/file.port:3-7`; `docs/decisions/decision-tool-capability.md` §2, §3 |
| 2 | The read-only crossing's name | RESOLVED: `open-ro`, wrapper `nb-sys-open-ro` | regularity, `docs/definitions/design-principles.md:22-24`; the siblings' names at `crossing-wraps.chiral:34-35`. The arc row's *"nothing under `lib/lowering/` moves"* owes a revisit against this |
| 3 | Whether `open-ro` gains `O_CLOEXEC` | DEFERRED(`tool-authority/TA4`) | B keeps the constant at `sys.chiral:34` byte for byte |
| 4 | The comment stating each opener's flag word | DEFERRED(`tool-authority/TA3`) | B states the access mode only |
| 5 | The raw `close`, declared outside the floor at `resolve.chiral:50`, `e106:19`, `term.chiral:137` | DEFERRED(`tool-authority/TA15`) | `fd.port` declares only the linear `fd-close` (`:22`); placing the raw one is that row's |
| 6 | Pins for §4's prior art: Go `os.Open`/`OpenFile`, Rust `File::open`/`OpenOptions`, CPython `os.open`, WASI preview 1 `path_open` | owed research | one `research` run returning an `FD` row; nothing is quoted here until pinned |
| 7 | How the gate's ordering against E208 resolves | RESOLVED | `records/author-calls.md:546`: a gate that work needs before `E208` lands waits for `E208`. §6 states the order |
| 8 | Whether TA1 and E208 step 2 mint as a cross-arc pair | RESOLVED: separately | TA1 builds alone and has six consumers before E208, so `docs/decisions/decision-primitive-with-consumer.md:126-128` (PRB-85) stays out of reach |

NEEDS-AUTHOR: none.

## 6. The mint packet

- **Elements:** one. The declaration and the six removals constrain each other
  through `r-redeclared` and land in one commit; the gate is this element's.
- **Band:** `E240-E259` per [[decisions/decision-lane-split]]; none drawn yet.
- **Catalog row:**
  `| E<NN> | **The read-only open declared in the floor: open-ro beside open-rw and open-create in lib/ports/file.port, routed to nb-sys-open-ro, and the six out-of-floor openat declarations replaced by imports of ports/file.** Flag word unchanged (O_RDONLY, AT_FDCWD); placement and name only | port | Go os.Open, Rust File::open (owed pin) | external | tool-authority req 1; E208 step 2 reads through it; a judge declares no extern (author-calls :698) | SH |`
- **Ledger row:**
  `| E<NN> | port-placement | ports/file, lowering/tal/crossing-wraps, lowering/tal/sys, lowering/tal/target-linux, module/resolve | design | **open-ro in the floor.** One declaration, six sites import it. | tool-authority/TA1 | SH |`

### The build

1. `lib/ports/file.port`: `open-ro` appended after `:15`; the header at `:3`
   reads three crossings. `lib/ports/ports.chiral:19` lists `open-ro`.
2. `crossing-wraps.chiral:20`, `sys.chiral:30-31` and `:1343`,
   `target-linux.manifest:46`: `openat`/`nb-sys-openat` renamed
   `open-ro`/`nb-sys-open-ro`. `sys.chiral:34` untouched.
3. The six declaration lines replaced by `(import "ports/file")`; the comments
   at `resolve.chiral:47-48` and `test-floor.chiral:35`, `:184-190` restated.
4. The 12 call sites renamed: `resolve.chiral:201`, `test-floor.chiral:359`,
   `:603`, `e106_drain_control.prog:34-36`, `wield.prog:37`,
   `paren-audit.prog:213`, `prose-lint.prog:233`, `shape-census.prog:596`,
   `e170_resolve_observe.prog:41`.
5. The build rule: `C1` from `bin/chirality-bin`, `C2` from `C1`, `cmp`,
   promote. Emission is untouched, so the first agreement is expected at
   `C1 == C2`; stop at `C4` (`working-discipline.md:36-50`).
6. Docs repointed in the same commit: 37 citations in `docs/` name one of the
   six declaration lines (`module/resolve.chiral:49` 7, `shape-census.prog:58`
   6, each of the other four 6), plus the E208 SPEC's mentions of the read-only
   `openat` and the arc's requirement 1 observation.

**Check at land.** Phase 7 compiles every `compile-main` root
(`tools/test/run-tests.sh:175-196`), which refuses a missed call site as an
unbound name and a surviving declaration as `r-redeclared`. The five `prog/`
roots and `prog/resolve.prog` are each built by the promoted binary before and
after and the ELFs compared; whether wrapper names reach the ELF was not
measured, so a difference is named in the commit. Phase 5 green with the
renamed manifest row. The redeclaration is run once by hand,
`(extern open-ro (=> Bytes I64))` restored in `prog/wield.prog`, and its
refusal text recorded in the commit message.

### The gate, and its ordering against E208

Written natively on E208's floor, a fixture judge
`tools/test/samples/ta1_open_ro_judge.chiral` built by the promoted binary
(`records/author-calls.md:546`, `:698`). No shell gate is written.

| row | observes | expected |
|---|---|---|
| 1 | `open-ro` on `/proc/self/exe`, the judge's own running image | fd ≥ 0 |
| 2 | `open-rw` on the same path, the control that makes row 1 discriminate | -26, `ETXTBSY` |
| 3 | 4 bytes `read` from row 1's fd | `7f 45 4c 46` |
| 4 | a fixture importing `ports/file` and declaring `(extern open-ro (=> Bytes I64))`, built through the floor's builder | refused, `extern redeclared: open-ro` |

| mutant, run | tier | turns red |
|---|---|---|
| M1: `sys.chiral:34`'s constant `0` changed to `2` (`O_RDWR`), in a compiler built from the mutated blob | expensive, a compiler build (`records/author-calls.md:549`) | row 1 reads -26 |
| M2: `open-ro`'s line deleted from `file.port` in a mutated source tree, judge rebuilt by the promoted binary | cheap | the judge's own build fails unbound, and row 4's fixture compiles |

Rows 1 to 3 hold under any uid, since root does not bypass `ETXTBSY` (§2). The
gate holds no count, so `docs/decisions/decision-census-gates.md`'s residue rule
does not reach it. The tree-wide placement census is `TA12`'s.

**Ordering.** E208 step 2 imports `open-ro` and waits on this element (SPEC
`:351-361`). This gate needs E208's floor and builder, which land at E208 steps
2 and 3 (`:305`, `:413`). The order:

1. TA1 lands, checked by Phase 7, Phase 5, the compiler fixpoint and the
   redeclaration run. Each is a permanent mechanism that stays in force after
   the gate exists.
2. E208 step 2 reads through `open-ro`.
3. The gate lands with E208 step 3, one fixture on its phase.

Between 1 and 3 TA1 reads gated and unproven under
`records/author-calls.md:549`. Nothing stands in for the gate: no throwaway
judge and no shell check is written for the interval.

- **Size:** about 13 source files and 35 lines (1 declaration, 2 header lines,
  4 lowering lines, 6 replaced declarations, 12 renamed calls, about 10 comment
  lines), one compiler generation cycle and promotion, and a docs pass over
  about 15 files for 37 citations. The judge is about 60 lines. Basis: §2's
  per-site census; each declaration site and call was read.
- **Related:** [[arcs/tool-authority-arc]], [[banks/port]],
  [[decisions/decision-tool-capability]], `E208`, `tool-authority/TA3`, `TA4`,
  `TA9`, `TA12`, `TA13`, `TA15`.
