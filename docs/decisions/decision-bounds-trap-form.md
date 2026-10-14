---
node: decision-bounds-trap-form
layer: decision
related: [records/author-calls, records/findings, arcs/crypto-primitives-arc, arcs/diagnostics-arc, crypto-primitives-K67, diagnostics-L5, design-principles]
status: draft
updated: 2026-10-14
---

# Decision: a `Bits` load past its buffer ends through the bounds class's one fail routine

Derived 2026-10-14 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:741`. The adversarial check is owed. The author
keeps a veto.

## 0. The fork

`crypto-primitives/K67` traps a load whose word leaves its buffer
(`docs/arcs/parts/crypto-primitives-K67.md:193`, decision 5). The question is
how the process ends.

| | option |
|---|---|
| (a) | the load's guard jumps out of line to the bounds class's one fail routine, the routine `E176` builds for `nb-bslice` (`docs/arcs/parts/diagnostics-L5.md:756-764`), so a load past its buffer ends as a slice past its buffer does. That ending is designed as one stderr line naming the operation and the failed bound, and an exit status of the class's own |
| (b) | an inline `ud2` after the compare, as the arena's alarm and the division guard end (`lib/lowering/x64/mach.chiral:461`, `:259`): SIGILL and no line |
| (c) | a fail of the load's own: an out-of-line call to `nb-arena-fail` with a code and no line. This is the shape `lib/lowering/tal/sys.chiral:1073-1076` states for a bounds violation, and `nb-pool-read-t` takes it with code −22 (`:1171`) |
| (d) | an inline `ud2` with a SIGILL handler that maps the faulting address through a site table and writes (a)'s line |
| (e) | the out-of-range load refused at compile time, as HACL\*'s length-indexed argument and Jasmin's safety checker refuse it |

The row listed (a) and (b), and cited `sys.chiral:1073-1076` as (a)'s shape.
That doctrine is (c): it ends by `exit_group(-EINVAL)` and writes no line. The
line is `E176`'s design. (c), (d) and (e) are added here. Each is a complete
answer, so none is refused as an improper split.

## 1. The ground

- **The class ruling**, `records/author-calls.md:96`, *"(c) Two properties"*.
  Its subject is the bounds class: *no access leaves its buffer* is ENFORCED
  once every access path traps and a gate with a run mutant shows it, and *no
  reachable call traps* is cell J, owed by `enforcement/N18` to `N22`. A `Bits`
  load is an access path, so the ruling reaches it.
- **The site ruling**, `records/author-calls.md:97`, *"E: trap"*. Its subject is
  the shape at `nb-bslice-t`, the row's title. It does not reach the load, and
  this note does not stretch it. The phrase *"with an error"* is the row's
  paraphrase. `docs/arcs/parts/diagnostics-L5.md:756` quotes it as the
  ruling's words, and the author's words are *"E: trap"* alone. Shape E as the
  author read it named both endings, `nb-arena-fail` *"under its own status, or
  `wrap-halt`"* with a message (`diagnostics-L5.md:324-327`). So the line at
  `nb-bslice` is `L5`'s design, and its routine and status are `E176`'s SPEC's
  to fix (`:762-764`).
- **Regularity** (`docs/definitions/design-principles.md:22-23`): things that
  look the same behave the same, and things that behave differently look
  different.
- **P1** (`PRINCIPLES.md:27-28`): build a substrate whose every action *"is
  named and therefore gateable"*.
- **P4's honest limit** (`PRINCIPLES.md:134-137`): the principle governs
  writer-side ceremony cleanly and runtime cost unevenly. Every option here has
  the same writer ceremony, none, so P4 leaves the runtime cost to measurement.
- **Floor agreement** (`docs/definitions/floor-agreement.md`, `status: draft`):
  every executor agrees on the observable, the returned value and the sequence
  of effects. A line and a status are effects the reference interpreter can
  produce. A death by SIGILL is a signal it would have to raise on itself. The
  note is a draft, so this is support and eliminates nothing.
- **Sources.** FD-137 (`records/findings.md:4473`), pinned for this call:
  Go, Rust, Swift, libc++, HACL\* and Jasmin at the bounds failure. FD-40
  (`:632`), the field divides on observability. FD-63 (`:1995`), a halting check
  is enforcement and a static proof adds that it never fires. FD-130 (`:4318`),
  no constant-time tool read treats diagnostic text as a sink.

P2, P3 and P5 do not separate the options. Each ends the process through the
substrate's exit, each costs no type a grade, and none is a region past proof.

## 2. Measured, 2026-10-14 at `1bf1cba0`

| what | measured | where |
|---|---|---|
| code per bound, (b) | `jbe +2; ud2`, 4 bytes | `lib/lowering/x64/mach.chiral:461` |
| code per bound, (a) | a rel32 conditional jump to a label, 6 bytes in its `jne` form (`0F 85 rel32`), or `jbe +5` and a 5-byte `call` by name, 7 bytes. The hot path is one untaken branch in both, and the fail routine is cold, shared and built once | `mach.chiral:397`, `:399` |
| emitted code reaches a runtime routine by name | the arena's slow path calls `nb-arena-grow`, in one flat label namespace | `mach.chiral:559`; `lib/lowering/compile-emit.chiral:169` |
| a gate observing a `ud2` | none. `grep -rnE 'SIGILL\|ud2\|\b132\b' tools/test/` matches one comment, a line range at `tools/test/pretty.sh:402` | |
| a symbol table in the image | none. The ELF header writes `e_shnum = 0` | `lib/lowering/x64/elf.chiral:56` |
| a signal handler | `nb-signal` installs `SIG_DFL` or `SIG_IGN` alone, with no handler entry and no restorer | `lib/lowering/tal/sys.chiral:631-634` |
| a trap instruction in TAL | none. The TAL instruction set ends a routine by `ti-call` and `ti-sys` | `lib/lowering/tal/ir.chiral:20-35` |
| code −22 | shared by `nb-pool-create-t`'s size check and `nb-pool-read-t`'s two bounds | `sys.chiral:1087`, `:1171` |

So (a) costs 2 or 3 bytes per bound more than (b), 4 to 6 per load.

## 3. Eliminations

| option | removed by |
|---|---|
| (b) | **Regularity, both halves.** A load past its buffer and a slice past its buffer are one event under `:96`, and (b) ends them differently. A bounds failure, a heap alarm and a zero divisor are three events, and (b) ends all three as SIGILL with no line (`mach.chiral:461`, `:259`). **P1.** A SIGILL names none of the three, so no gate can tell a bounds exit from the other two, and none under `tools/test/` tries (§2). **Precedent that does not transfer.** The published inline traps take the trap for code size and leave the cause to the stack trace: libc++, LIBCXXHARD:250 "the program. This is the safest approach that also minimizes the code size" and LIBCXXHARD:252 "that the failure provides no additional details other than the stack trace"; Swift in release mode, SWIFTASSERT:314 "an error message but just trap. In debug mode they print an error message"; Rust under `immediate-abort`, RUSTPANICKING:268. A stack trace is read through a symbol table, and this image has none (`elf.chiral:56`), so the faulting address names nothing. libc++ itself keeps the logging form where its messages are tested, LIBCXXHARD:259 "to debug. It also allows testing the error messages in our test suite." **Measured.** The saving is 2 or 3 bytes per bound (§2) |
| (c) | **Regularity.** It gives the class a second ending beside the one `E176` designs at `nb-bslice`, so one event looks two ways. Its code −22 is the code of `nb-pool-create-t`'s size check (`sys.chiral:1087`), so two events look one way. Whether the class's routine writes a line is `E176`'s SPEC's question for every site at once (`diagnostics-L5.md:762-764`); (c) answers it a second time at one site |
| (d) | **Regularity.** It reaches (a)'s observable through a second producer. The TAL sites, `nb-bslice` and `diagnostics/L8`'s five routines, cannot take a `ud2` (`ir.chiral:20-35`), so the class's line would come from `E176`'s routine at those and from a signal handler at the inline sites: two statements of one class's ending. **Measured.** Its parts, a handler entry, a restorer and an address table, are absent (`sys.chiral:631-634`, `elf.chiral:56`), and they buy 2 or 3 bytes per bound (§2) |
| (e) | **The class ruling.** `:96` reads the static refusal as the second property, cell J, owed by `enforcement/N18` to `N22`, beside the trap. FD-63 records that the proof adds that the check never fires and leaves the dynamic semantics as they were. HACL\*'s `uint_from_bytes_le` takes a buffer of exactly the word's length, DCHACLBS:135 "  -> b:lbytes_l l (numbytes t) -> uint_t t l", and Jasmin's checker proves JASMINSAFETY:13 "  - array accesses are in bounds;" before compilation (JASMINSAFETY:3). Both are cell J's precedents. Neither answers how a run-time trap ends |

## 4. The surviving option, (a)

- **The load's form.** The guard's two compares, a conditional jump out of line
  to the class's fail routine, then the `mov`, and `bswap` for the big-endian
  order (`docs/arcs/parts/crypto-primitives-K67.md:194`, decision 6). The
  encoding of the jump is `K67`'s SPEC's.
- **The observable is the class's.** `E176`'s SPEC fixes the routine, the status
  and the line once (`diagnostics-L5.md:762-764`), and the load passes the name
  of its operation, `load-le 64` and the rest, and which bound failed. If that
  SPEC changes what the routine writes, the load follows, because it is one
  decision for the class.
- **Secrecy.** The line names the operation and which bound failed, as
  `diagnostics-L5.md:757` states for `nb-bslice`, and carries no operand value.
  The trap's branch on the offset and the length is the same branch under every
  option, and `K67`'s security condition holds both public
  (`crypto-primitives-K67.md:200`, decision 12, and `KL1`). FD-130 found no
  constant-time tool read that treats diagnostic text as a sink
  (`records/findings.md:4318`). Go and Rust print the index and the length,
  GORTERR:148 and RUSTPANICKING:271; a value in the line waits on `K68` and
  `KL1`.
- **The precedent.** Go's and Rust's compilers emit the check and call an
  out-of-line runtime routine that names the failure. Go:
  GORTPANIC:54 "// pc should be the program counter of the compiler-generated code that"
  and GORTPANIC:112 "func goPanicIndex(x int, y int) {", the text
  GORTERR:148 "index out of range [%x] with length %y", and the exit status at
  GORTPANIC:1578 inside `fatalpanic` (`:1540`). Rust:
  RUSTPANICKING:265 "// needed by codegen for panic on OOB array/slice access",
  marked `cold` and `optimize(size)` at RUSTPANICKING:262, with the text at
  RUSTPANICKING:271. A cold shared routine behind an untaken branch is (a)'s
  placement.
- **The wait.** `K67`'s load needs the class's routine, so it builds after
  `E176`'s routine exists. A `ud2` in the meantime would be a stand-in that a
  later piece replaces, which `.planning/protocol/reconcile.md` §Proper or not
  at all refuses. The order of the two builds is the dispatching session's.

## 5. What it leaves open

- **`E176`'s SPEC**: the routine, the status, the line's format, and an argument
  carrying the operation's name, which the inline sites pass. Whether the line
  names the calling site, which an inline site knows and `nb-bslice`'s routine
  cannot (`diagnostics-L5.md:369`), is that SPEC's.
- **`K67`'s design**: decision 5 cites this note in place of F1; G7's rows read
  the class's status and line at both bounds
  (`crypto-primitives-K67.md:281-289`); the mint packet names the wait on
  `E176`'s routine; then the re-audit.
- **`diagnostics/L7`**: its design takes this answer for `bget`'s inline read,
  the same kind of site (`docs/arcs/diagnostics-arc.md:281`).
- **The pool.** `nb-pool-read-t` and `nb-pool-create-t` end by code −22 with no
  line (`sys.chiral:1087`, `:1148`, `:1155`, `:1171`), a third ending for the
  class today. `diagnostics/L8`'s row names five routines and not these
  (`docs/arcs/diagnostics-arc.md:282`). Owed to a revisit of that row.
- **`diagnostics-L5.md:756`** quotes the row's paraphrase as the ruling's
  words. Owed to a doc audit of that part.
- **The other `ud2` users.** The arena's alarm and the division guard are other
  classes and keep their form under this note. Whether each should name
  itself is a fork of its own and is unregistered.
- **Operand values in the line**: `K68` and `KL1`.
