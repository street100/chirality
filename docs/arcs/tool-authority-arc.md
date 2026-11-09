---
node: arc-tool-authority
layer: navigation
related: [arcs/README, goals/coding-agent, arcs/coding-turn-arc, banks/capability, banks/port, permission-model, status-ledger, decisions/decision-tool-capability, decisions/decision-orchestration-boundary, decisions/decision-syscall-governance, decisions/decision-work-ids, decisions/decision-design-before-mint, elements/catalog, records/author-calls, index]
status: current
updated: 2026-10-05
---

# Arc: tool-authority

- goals: [[goals/coding-agent]], condition 1: "A coding turn is decomposed
  across the engine rather than run as one loop, and each step holds only the
  tools it was granted."
  [[goals/enforcement]], condition 1: "Every class in [[bug-classes]] and every
  capability in [[status-ledger]] sits at ENFORCED, or its row says why it does
  not," through the [[bug-classes]] rows whose `owner` cell names this arc
  (`:56`, `:58`, `:66`, `:393`, `:394`). `TA13` to `TA16` and `TA12`'s widening
  serve it.
- reserved element block: **`E240-E259`**, [[decisions/decision-lane-split]], reserved 2026-09-10 for the coding agent and the tools under it. Rows keep their arc-local ids per [[decisions/decision-work-ids]], which survive the mint
  [[decisions/decision-work-ids]]. This arc spells the letters `TA`, for tool
  authority: `tool-authority/TA1` upward. `TA` is free tree-wide, verified
  2026-09-09. Author call B was ruled 2026-09-06, "let overlap exist", so a band
  is advisory and an arc without one mints the next number free tree-wide. The
  two-letter form follows `baseline-alignment`'s `BA`.
- build-state authority: [[status-ledger]]
- checklist: [[records/tool-authority]], prefix `TA`, opened 2026-10-01 by
  TA-01.
- sibling: [[arcs/coding-turn-arc]], same goal, same condition, the other half.

## Why this arc exists

Condition 1 has two halves and one arc. [[arcs/coding-turn-arc]] opened
2026-09-08 against the first half, the decomposition: a turn that is a tree of
engine nodes rather than the single recursion at
`prog/shilpa/turn.chiral:410-438`. **This arc takes the second half, the
grant**: what "holds only the tools it was granted" means when the holder is a
process and the thing held is a descriptor. Two arcs on one condition is
established practice; [[goals/local-ai]] condition 1 is served by both
[[arcs/transport-arc]] and [[arcs/unit-lane-arc]].

Two decisions committed 2026-09-09 are why it opens now.
[[decisions/decision-orchestration-boundary]] puts the tool layer on the consumer
side and runs the dependency consumer to prapañca and never back.
[[decisions/decision-tool-capability]] finds the one thing every tool is
represented through: the name-to-descriptor transition that
`lib/ports/file.port:3-7` already isolates, with narrowing structural because
`lib/typing/refine.chiral:13-18` is an integer-interval language and a path is
not decidable by `entails`. That decision's §5 measures the boundary as
unenforced and reads as though the substrate forbids the layer. **The reading is
wrong and this arc carries the correction.** The critique in §5 is about the type
system, which cannot make an integer unforgeable inside one process. If the
enforcement is a process boundary with a constructed child, the kernel enforces
and the type system only accounts; in-process forgery does not cross into a child
that was handed nothing.

The real defect is that spawn shares identity. A child inherits the parent's
principal, so holding a terminal is holding everything reachable from that
principal, and no fd discipline inside the parent fixes it. The requirement this
arc serves is therefore **one session can ask for another session with its own
allow set**, which is `E43`'s spawn and teardown half at
`docs/elements/catalog.md:170`, reached from [[goals/coding-agent]] rather than
from the deferred `OT` track.

## What the tree already holds

Measured 2026-09-09. [[banks/INDEX]] holds thirteen and two own this territory.
Neither is re-derived below.

- [[banks/capability]] holds the four grant operations. Of them only **Move** is
  ENFORCED, by linearity. **Attenuate** is present-but-unapplied: the `subtype`
  mechanism is IMPLEMENTED at `lib/typing/kernel.chiral:799` and unwired to grant
  narrowing (`docs/banks/capability.md:193-201`). **Delegate** is built at the
  local linear-Move floor and DESIGNED at the node boundary
  (`docs/banks/capability.md:219-227`). **Revoke** is DESIGNED with no code,
  riding the broker's grant/revoke/audit, `E43`
  (`docs/banks/capability.md:242-246`).
- [[banks/port]] holds the typed crossing. [[permission-model]] is the thin note
  over both, and its thesis at `docs/definitions/permission-model.md:44-47` is
  what this arc's requirements answer to: a guard on a command must lower into
  constraints on the access it entails, or the guard is theater.

⚑ **The naming boundary the whole layer rests on is not whole.** Five crossings
in this tree turn a name into a descriptor or into a running program. Three are
declared inside `lib/ports/`. Two are not, and one of those two is the widest
authority the tree has.

| group | what exists today | where | rung |
|---|---|---|---|
| G1 the boundary | the seam stated in prose, and why the registry is its own file | `lib/ports/file.port:3-7` | IMPLEMENTED |
| G1 | what a registry buys, stated: a naming boundary, not a smaller binary, since `native-lib ++ link-lib` is appended unconditionally | `lib/ports/fd.port:9-12` | IMPLEMENTED |
| G1 | `open-rw` and `open-create`, the two naming crossings that are in the floor, both taking an absolute NUL-terminated path | `lib/ports/file.port:14`, `:15` | ENFORCED |
| G1 | `spawn-in-pty`, the third in-floor naming crossing, taking ELF bytes and a slave path | `lib/ports/pty.port:47` | IMPLEMENTED |
| G1 | `openat`, the O_RDONLY naming crossing. **Declared in no `.port` file at all**, and declared in six files outside the floor. `E240` places it in `lib/ports/file.port` as `open-ro` | `lib/module/resolve.chiral:49`, `prog/wield.prog:14`, `prog/paren-audit.prog:36`, `prog/prose-lint.prog:45`, `prog/samples/e106_drain_control.prog:18`, `prog/shape-census.prog:58` | SEEDED |
| G1 | `raw-proc-spawn`, argv resolution, the widest authority reached from a tool schema. Declared under `lib/runtime/`, not under `lib/ports/`, and re-declared once in the agent | `lib/runtime/proc.chiral:110`, re-declared at `prog/shilpa/turn.chiral:46` | IMPLEMENTED |
| G1 | the placement rule itself, and the flag that nothing checks it | `MAP.md:64-67`, `MAP.md:86` | SEEDED |
| G1 | 21 files outside `lib/ports/` declare an `extern`; 12 of them declare one of the five naming crossings | measured 2026-09-09 | SEEDED |
| G2 inheritance | `open-rw` lowers to `openat` with `O_RDWR｜O_NOCTTY｜O_CLOEXEC = 0x80102 = 524546` | `lib/lowering/tal/sys.chiral:646-647`, body at `:654` | ENFORCED |
| G2 | `open-create` lowers with `O_RDWR｜O_CREAT｜O_TRUNC｜O_NOCTTY｜O_CLOEXEC = 0x80342 = 525122` | `lib/lowering/tal/sys.chiral:663-664`, body at `:670` | ENFORCED |
| G2 | `openat` lowers through `nb-sys-openat` with flags hardcoded to **0**, so O_RDONLY with **no `O_CLOEXEC`**, and `AT_FDCWD` hardcoded at `ti-const 2 -100`. `E240` renames the wrapper `nb-sys-open-ro` and keeps both constants | `lib/lowering/tal/sys.chiral:27`, `:30-31`, `:33`, `:34` | ENFORCED |
| G2 | the port floor's own text disagrees with that lowering in two places: `lib/ports/file.port:14` omits the `O_CLOEXEC` `open-rw` has, and the agent's header repeats the omission | `lib/ports/file.port:14`, `prog/shilpa/tools-fs.chiral:11` | SEEDED |
| G3 hand-off | `sock-send-fd`, SCM_RIGHTS with linear give-up: the `Fd` is consumed on success because the kernel moved it to the peer, and on error the `Sock` and the `Fd` both come back | `lib/ports/sock.port:68`, discipline stated at `:47-52` | IMPLEMENTED |
| G3 | its TAL body, built, and registered in the function list | `lib/lowering/tal/sys.chiral:366-367`, listed at `:1338` | IMPLEMENTED |
| G3 | ⚑ **it does not lower.** `grep -c 'sock-send-fd' lib/lowering/tal/crossing-wraps.chiral` returns **0**, so the one consumer, `prog/demo/wl-client.chiral:201`, reaches nothing. `docs/elements/catalog.md:142` files `E30` as BUILT | `lib/lowering/tal/crossing-wraps.chiral` | SEEDED |
| G3 | `sock-listen` and `sock-accept` are declared and absent from the same table | `lib/ports/sock.port:64`, `:65` | SEEDED |
| G3 | there is **no receive half**. `recvmsg` with SCM_RIGHTS is declared nowhere and lowered nowhere | measured 2026-09-09 | absent |
| G4 the child | `proc-spawn` returns a linear `Reap`, so child custody is already structural: dropping it is a type error, consuming it twice is a type error | `lib/runtime/proc.chiral:27-28`, `:33`, `:124` | ENFORCED |
| G4 | the two spawn shapes are opposite. `raw-proc-spawn` takes a NUL-framed argv packet and resolves by name; `spawn-in-pty` takes ELF bytes, so a caller can spawn only what it already holds | `lib/runtime/proc.chiral:110`, `lib/ports/pty.port:47` | IMPLEMENTED |
| G4 | what the argv shape costs, live: the model's string and `/bin/sh -c` reach the argv spawn from `ag-bash` | `prog/shilpa/turn.chiral:61`, `:63` | IMPLEMENTED |
| G4 | the `Fd` cap governs closing, not reaching. `adopt-fd` mints a linear `Fd` from any `I64` and calls itself trusted; `read`, `write-fd` and `fcntl` take a raw `I64` and never see the cap | `lib/ports/fd.port:32`, `:34-36` | IMPLEMENTED |
| G5 the ask | the grant as it exists: `Expert.tools`, a `(List Str)` declared least-privilege, bound at seven destructuring sites and read at zero | `prog/prapanca/core/types.chiral:64-65` | SEEDED |
| G5 | `E43`, the component broker: AUTH/AUDIT, grant/revoke/audit, spawn/teardown/link-at-load only, edge 8, track **OT**. Minted, design-only | `docs/elements/catalog.md:170` | DESIGNED |
| G5 | the narrowing algebra that would account it: narrow freely, forget freely, reach only ever shrinks | `lib/typing/kernel.chiral:796-799` | IMPLEMENTED |
| G5 | the built precedent for deriving a narrower handle without losing the wider one, in a pure arrow through a `case` accounting both binders | `prog/prapanca/backend.chiral:56-57` | IMPLEMENTED |
| G5 | why the refinement engine is the wrong instrument: `Constraint` is `lo`/`hi`/`ex`/`sym` over `I64`, and `entails` decides integer intervals and holes | `lib/typing/refine.chiral:13-18`, `:93` | ENFORCED |

Two facts from that table govern the roster. **`open-rw` is not the leak**: the
lowering sets `O_CLOEXEC` on it and on `open-create`, and only the port floor's
prose says otherwise. **`openat` is the leak**, it has no home in the registry
that exists to be the boundary, and it is the crossing the module resolver and
three shipping programs actually use.

## What is missing, and its structure

| group | owns |
|---|---|
| G1 the boundary is whole | every name-to-descriptor crossing declared inside `lib/ports/`, and a check that keeps it there. Two of five sit outside it today and `MAP.md:86` records that nothing notices |
| G2 the inheritance default | what a descriptor does at the child's `exec`, stated where the crossing is declared and true of every one of them. This is the half the type system can never hold: a flag word belongs to the kernel, and a comment that misstates it is the only failure mode available |
| G3 the hand-off | the constructed give and its receive. `sock-send-fd` is how a parent hands a child a descriptor the child can never name, and it is declared, bodied, registered and unrouted |
| G4 the constructed child | a spawn whose child holds what it was handed and can name nothing else. `Reap` already makes custody structural; the descriptor set is what is missing, and `AT_FDCWD` hardcoded at `lib/lowering/tal/sys.chiral:33` is why "rooted at this subtree" is inexpressible even to a child that holds a directory descriptor |
| G5 the ask | one session asking for another with its own allow set, as a value the grantor cases, plus what the type system still accounts once the kernel does the enforcing |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| G5 to G1 | against | the ask decides whose boundary G1 draws. **Author call 2 is open**: if the coding agent is always handed its descriptors, `prog/shilpa/` should declare no naming crossing at all and the floor G1 completes is a supervisor's. If the agent is ever a holder, G1 is the agent's own port set. `prog/shilpa/turn.chiral:46` re-declares `raw-proc-spawn` today, which answers the call in code without answering it |
| G4 to G3 | against | **author call 3 is open** and it decides whether G3 is on the path. The ELF-bytes shape at `lib/ports/pty.port:47` hands the child nothing, so every descriptor it gets arrives through `sock-send-fd`. The argv shape at `lib/runtime/proc.chiral:110` resolves a name and inherits the parent's table, so what governs is G2's flag word and G3 is optional. Ordering G3 before G4 reads as a schedule and is not one |
| G4 to G2 | against | nothing observes an inheritance default until a child exists to leak into. G2 sits second and is unfalsifiable until G4 lands: the tree has one `exec` path with a chirality parent, `nb-spawn-in-pty` (`lib/lowering/tal/sys.chiral:670` and after), and no gate runs it. Built bottom-up, G2 is a comment audit |
| G1 to G5 | against, and the loudest | **author call 1 is open.** While `bash` is in the goal toolset, `ag-bash` (`prog/shilpa/turn.chiral:61-63`) hands `/bin/sh -c` a model string, and a shell resolves every name the principal can reach. Every row in G1 through G4 is decorative until that call is ruled, which is why the call is carried on the rows it governs rather than treated as a blocker |

**What this arc does not gate on.** Specifying an ask against an auth layer that
does not exist yet is allowed, and the gap is recorded rather than called
blocked: [[working-discipline]] rules that a capability the substrate lacks is a
finding with the workload that discovered it, and that "blocked" is the wrong
word for it. Attestation and revocation-with-audit are post-crypto and wait. The
shape of the ask, the inheritance defaults and the hand-off mechanism do not.

## REQUIREMENTS

1. **Every name-to-descriptor crossing is declared inside `lib/ports/`.**
   Observed as `grep -rn 'extern openat\|extern open-ro\|extern raw-proc-spawn'`
   outside `lib/ports/` returning zero. Today it returns eight files:
   `lib/module/resolve.chiral:49`, `prog/wield.prog:14`,
   `prog/paren-audit.prog:36`, `prog/prose-lint.prog:45`,
   `prog/samples/e106_drain_control.prog:18`, `prog/shape-census.prog:58`,
   `lib/runtime/proc.chiral:110` and `prog/shilpa/turn.chiral:46`, and neither
   crossing is declared in any `.port` file. `E240` declares the read-only one
   as `open-ro` in `lib/ports/file.port`. ⚑ *This read six files, missed
   `prog/shape-census.prog:58` and `raw-proc-spawn`'s own declaration, and
   grepped the syscall's name alone; measured 2026-10-05 against the `E240`
   mint.*

2. **Each naming crossing states its inheritance default where it is declared,
   and the statement matches the lowering.** Observed as `lib/ports/file.port`
   naming `O_CLOEXEC` on `open-rw`, which the lowering sets
   (`lib/lowering/tal/sys.chiral:647`), and naming the absent flag on the
   read-only open, `openat` today and `open-ro` from `E240`
   (`lib/lowering/tal/sys.chiral:34`, `ti-const 3 0`). Today `lib/ports/file.port:14` omits
   the flag it has, `prog/shilpa/tools-fs.chiral:11` repeats the omission, and no
   line anywhere states the flag the read-only open lacks.

3. **A descriptor can be given to a peer, not only named.** Observed as
   `grep -c 'sock-send-fd' lib/lowering/tal/crossing-wraps.chiral` returning
   nonzero. It returns 0 today, against a declaration at
   `lib/ports/sock.port:68`, a body at `lib/lowering/tal/sys.chiral:366` and a
   registration at `:1338`.

4. **A child is constructed rather than inherited.** Observed as a spawn site
   whose child's descriptor set is a value the caller supplies, so what the child
   can reach is stated at the call rather than derived from the parent's table.
   Today `raw-proc-spawn` (`lib/runtime/proc.chiral:110`) resolves a name from an
   argv packet and the caller states nothing about what the child inherits.

5. **The ask is a value.** Observed as a declared sum whose arms are the
   authorities one session may request for another, constructed at one site and
   cased at the other, replacing the `(List Str)` at
   `prog/prapanca/core/types.chiral:64-65` that is read at zero sites. `E43`
   (`docs/elements/catalog.md:170`) is the element this eventually meets.

6. **A check fails when a module outside `lib/ports/` declares a naming
   crossing.** Observed as a `ledger-lint` check or a `tools/test/` phase naming
   the five crossings and failing on a declaration outside the floor. `MAP.md:86`
   records that nothing checks the placement rule today, and twelve files are the
   live instances.

The shape condition in [[goals/coding-agent]] governs every row below: no route,
rank or selection may assume a float. No row here introduces a score. The only
arithmetic this arc reaches is a flag word, an integer constant in the lowering
and stated as one.

## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `tool-authority/TA1` | the read-only open declared in `lib/ports/file.port` beside `open-rw` and `open-create` under the name `open-ro`, and the six out-of-floor `openat` declarations (`lib/module/resolve.chiral:49`, `prog/wield.prog:14`, `prog/paren-audit.prog:36`, `prog/prose-lint.prog:45`, `prog/samples/e106_drain_control.prog:18`, `prog/shape-census.prog:58`) become imports of it. The routing at `lib/lowering/tal/crossing-wraps.chiral:20`, the wrapper's name at `lib/lowering/tal/sys.chiral:30-31` and its list entry at `:1343`, the sibling comment at `:648`, and the manifest row at `lib/lowering/tal/target-linux.manifest:46` move to `nb-sys-open-ro`, and the flag constant at `sys.chiral:34` stays (`docs/elements/specs/E240-read-only-open-declared-floor-SPEC.md` step 1). Placement and name only: the crossing still returns a raw `I64`, which `TA13` takes. ⚑ *This row read five declarations, measured 2026-09-09. `prog/shape-census.prog` landed 2026-09-29 (`4e9649f`) with a sixth, measured 2026-10-01.* ⚑ *This row read `openat` placed under its syscall's name with nothing under `lib/lowering/` moving, an inference from the routing that holds for that name only. The design chose `open-ro` (`docs/arcs/parts/tool-authority-TA1.md` §5 Q2), minted `c03033c`; corrected 2026-10-05 ([[records/tool-authority]] TA-02).* ⚑ *Built: steps 1 to 3 2026-10-05 (`89133aa`, `7c7686e`), the gate 2026-11-08 as Phase 95 (`tools/test/open-ro.sh` over `prog/gate-open-ro.chiral`): `open-ro` on the probe's running image returned a descriptor, `open-rw` was refused -26, the descriptor read `7f 45 4c 46`, a second `open-ro` declaration was refused, and both mutants ran red (M1, the flag word made `O_RDWR`: rows 1 and 3; M2, the declaration deleted: rows 1 to 4). The line citations above describe the tree before the 2026-10-05 cut.* | G1 | port | bind | 1 | built | `E240` |
| `tool-authority/TA2` | `raw-proc-spawn`'s declaration placed against `MAP.md:64-67`. It declares a crossing and lives at `lib/runtime/proc.chiral:110`, which the rule puts under `lib/ports/`, while `lib/runtime/proc.chiral:3-7` argues the surface must never see fork. The row settles which reading wins for the tree's widest authority and retires the re-declaration at `prog/shilpa/turn.chiral:46`. **Turns on author call 2**: if the agent never holds naming authority, that re-declaration is a defect rather than a workaround | G1 | decision | bind | 1 | open | `unminted` |
| `tool-authority/TA3` | the flag word each naming crossing opens with, stated in `lib/ports/file.port` against the lowering it actually has: `open-rw` `0x80102` (`lib/lowering/tal/sys.chiral:646-647`), `open-create` `0x80342` (`:663-664`), the read-only open `0` (`:34`), `openat` today and `open-ro` from `E240`. Corrects `lib/ports/file.port:14` and `prog/shilpa/tools-fs.chiral:11`, which both omit the `O_CLOEXEC` `open-rw` carries | G2 | port | bind | 2 | open | `unminted` |
| `tool-authority/TA4` | the read-only open's inheritance default settled (`openat` today, `open-ro` from `E240`): whether the O_RDONLY crossing gets `O_CLOEXEC` like its two siblings, or a second crossing carries the leaking form for the callers that want it. Eleven call sites in eight files, one of them the module resolver at `lib/module/resolve.chiral:201` (`docs/elements/specs/E240-read-only-open-declared-floor-SPEC.md:70`). `E240` keeps the flag word byte for byte, so either outcome keeps the name true. ⚑ *This read five call sites, counted 2026-09-09; recounted 2026-10-05.* | G2 | decision | new | 2, 4 | open | `unminted` |
| `tool-authority/TA5` | `sock-send-fd` routed in `lib/lowering/tal/crossing-wraps.chiral`, so the linear give-up declared at `lib/ports/sock.port:47-52` reaches the `nb-sys-send-fd` body at `lib/lowering/tal/sys.chiral:366`, already registered at `:1338`. One table entry, against a crossing `docs/elements/catalog.md:142` files as BUILT and which does not lower | G3 | port | connect | 3 | open | `unminted` |
| `tool-authority/TA6` | the receive half: a `recvmsg` with SCM_RIGHTS crossing that takes a descriptor off a socket and mints an `Fd`, so a constructed child can hold what it was given. Declared nowhere and lowered nowhere today. `adopt-fd` (`lib/ports/fd.port:32`) is the mint it displaces on this path, since minting from any `I64` is exactly what a received descriptor must not need | G3 | port | new | 3, 4 | open | `unminted` |
| `tool-authority/TA7` | the spawn shape settled: `raw-proc-spawn` (`lib/runtime/proc.chiral:110`) resolves argv by name, `spawn-in-pty` (`lib/ports/pty.port:47`) takes ELF bytes and can spawn only what the caller holds. Which one a constructed child is spawned through, and what the other becomes. **Turns on author call 3** | G4 | decision | new | 4 | open | `unminted` |
| `tool-authority/TA8` | a spawn whose child descriptor set is a value the caller supplies, over the `Reap` custody already threaded at `lib/runtime/proc.chiral:27-28` and `:33`. **Turns on author call 1**: while `bash` is in the toolset the child holds a shell (`prog/shilpa/turn.chiral:63`) and the supplied set is decorative | G4 | primitive | new | 4 | open | `unminted` |
| `tool-authority/TA9` | a dirfd-relative naming crossing, so a child handed a directory descriptor can open beneath it. `nb-sys-openat`, `nb-sys-open-ro` from `E240`, hardcodes `AT_FDCWD` at `lib/lowering/tal/sys.chiral:33` (`ti-const 2 -100`), which is why `decision-tool-capability` §6 records "rooted at this subtree" as inexpressible even structurally. This is the one shape that decision's §3 leaves standing | G4 | port | new | 4 | open | `unminted` |
| `tool-authority/TA10` | the ask as a value: a closed sum over the authorities one session may request for another, constructed by the asker and cased by the grantor, replacing the `(List Str)` at `prog/prapanca/core/types.chiral:64-65`. `E43` (`docs/elements/catalog.md:170`) is the element this eventually meets, scoped there to spawn, teardown and link-at-load. This row mints nothing into **OT** and writes no row into `docs/arcs/ownership-and-trust-arc.md` | G5 | primitive | new | 5 | open | `unminted` |
| `tool-authority/TA11` | what the type system accounts once the kernel enforces: the narrowing recorded through `subtype` (`lib/typing/kernel.chiral:796-799`) on the `prog/prapanca/backend.chiral:56-57` pattern, where a holder derives a narrower handle in a pure arrow while threading its own onward. The accounting must not read as the enforcement, which is the misreading `decision-tool-capability` §5 invites | G5 | law | connect | 5 | open | `unminted` |
| `tool-authority/TA12` | a check failing when a module outside `lib/ports/` declares a crossing, the rule `MAP.md:86` records as unchecked. **Every `extern`, the five naming crossings first.** [[bug-classes]] `:394` states it as a refusal: a module outside `lib/ports/` that declares a crossing is refused. Measured 2026-10-01: 24 files outside the floor declare an `extern`, 23 under `lib/` and `prog/` and one under `tools/test/samples/`, and 13 declare a naming crossing. Where the check lives is part of the row: `ledger-lint` as the mechanical home, or a load-time refusal beside `cat-fenced` (`lib/module/loader.chiral:295`), which already refuses a `(cat A)` module that binds a crossing. The exemption set, the fixtures under `prog/samples/` among it, is `TA15`'s to name and this check reads it. ⚑ *This row read the five naming crossings only, over 21 and 12 files, measured 2026-09-09. Widened 2026-10-01 to every crossing under [[goals/enforcement]] condition 1.* | G1 | tool | new | 6, 1 | open | `unminted` |
| `tool-authority/TA13` | the naming crossings mint the capability at the open. `open-rw`, `open-create` and the read-only open (`open-ro` from `E240`) return a linear `Fd` or an error arm, and `read`, `write-fd` and `fcntl` take the `Fd` and hand it back on the `be-peek` shape (`prog/prapanca/backend.chiral:56-57`). Today `lib/ports/file.port:9-10` states that both opens return a raw fd with the mint `adopt-fd` one seam away on purpose, and `lib/ports/fd.port:34-36` take a raw `I64` that never sees the cap. [[bug-classes]] `:66` names raw descriptors as the leak class's open R cell, `:58` names the raw-`I64` descriptor crossings as ambient, and `:393` states this half of the rule: a linear capability mints at an open. The adopting callers are `prog/shilpa/tools-fs.chiral:32` and `prog/scriba/file-io.chiral:37`. **Design question**: whether the seam `file.port:9-10` argues for survives as a type distinction once the raw word is gone. **Blocking condition**: none measured | G1 | port | connect | 1 | open | `unminted` |
| `tool-authority/TA14` | no linear capability minted from a raw word outside an open or a receive. `adopt-fd` (`lib/ports/fd.port:32`) mints an `Fd` from any `I64`, and two mints over one descriptor check. Re-run 2026-10-01: two `adopt-fd` over one `open-rw` result, each consumed by `fd-close`, passes `bin/chirality check`, a double close of one descriptor and the aliasing [[bug-classes]] `:45` names. `load-extern-linear` (`lib/module/loader.chiral:484-491`) asks only that a linear result enter through a `=>` crossing, which `adopt-fd` meets by construction (`fd.port:25-31`); the boxed-result hole is `checker-core/CK18`'s. **Wanted**: the mint rule as a refusal with a judgment arm and an assertion, the double mint as its case, and `adopt-fd` retired once `TA13` and `TA6` carry the two mints the rule admits. The four `prog/samples/e124_*` fixtures mint through `adopt-fd` and move with it. **Design question**: how the loader tells an open or a receive from any other `=>` crossing, a mint class declared in the port or a closed name list. **Blocking condition**: retirement waits on `TA13` and `TA6`; the refusal does not | G1 | law | new | 1, 3 | designed | `unminted` |
| `tool-authority/TA15` | every crossing outside `lib/ports/` beyond the naming ones placed in the `.port` file that owns it, or named exempt with its reason. [[bug-classes]] `:394`, beyond `TA1` and `TA2`. Measured 2026-10-01: 20 files outside the floor declare 67 crossings that name nothing, 35 of them in `lib/prelude/prelude.chiral`; the rest sit in `lib/capability/secret.chiral`, `lib/evidence/test-floor.chiral`, `lib/module/resolve.chiral`, `lib/protocol/term.chiral`, `lib/runtime/proc.chiral`, `lib/runtime/supervisor.chiral`, `prog/prapanca/backend.chiral`, `prog/scriba/puffer.chiral`, `prog/shilpa/turn.chiral`, nine fixtures under `prog/samples/` and one under `tools/test/samples/`. **Design question**: whether the prelude's externs are crossings or primitives, which decides most of the count. The exemption set is what `TA12`'s check reads. **Blocking condition**: none measured | G1 | port | bind | 1, 6 | open | `unminted` |
| `tool-authority/TA16` | `run-filter` (`lib/runtime/proc.chiral:133-148`) takes `input` and never reads it. Declared `(=> (List Str) Bytes (Maybe Bytes))` and commented "send it input" at `:133`, it spawns through `proc-spawn`, whose `child` carries a `Reap` and captured stdout and no stdin (`:32-33`). Nothing in `lib/`, `prog/` or `tools/` calls it, measured 2026-10-01. `enforcement/N10`'s design needs it fed for a native harness that pipes a blob into a compiler (`docs/arcs/parts/enforcement-N10.md:353`, `tools/test/mutant.sh:144`). **Wanted**: the child's stdin a descriptor the caller supplies, written and closed, or the parameter dropped and the comment corrected. Stdin is the first member of `TA8`'s supplied set; a filter child holds no shell, so call 1 does not reach it, and call 3 decides which spawn shape carries it. **Blocking condition**: none measured | G4 | primitive | connect | 4 | open | `unminted` |
| `tool-authority/TA17` | containment carried by chirality: a child's process tree held as a linear resource the runner owns, so a descendant's escape is refused by type and the kernel mechanism sits beneath a named primitive. Owed by the author's second clause at `records/author-calls.md:731`, *"we need to make sure we give real chirality proper handling when we can later"*, under `docs/definitions/working-discipline.md` §A capability the substrate lacks is a finding. Today `Reap` makes custody of one pid linear (`lib/runtime/proc.chiral:25-28`) and nothing holds its descendants: `nb-spawn-in-pty` calls `setsid` in the child (`lib/lowering/tal/sys.chiral:700`), and a group kill misses a descendant that leaves the group (FD-114). **Consumer**: `enforcement/N52`'s `cgroup.kill` (`docs/arcs/enforcement-arc.md:606`), the kernel mechanism this row names beneath a primitive. **Design question**: what the owned value is, a cgroup, a pidfd or a process descriptor, and how a spawn that hands the child no tree is refused. **Owed research**: FreeBSD `pdfork(2)` and the Windows job object with kill-on-close, unpinned ([[records/enforcement-arc]] EN-56). **Blocking condition**: none measured. `N52` lands the cgroup kill first, and this row types what it kills ⚑ **2026-11-06, from `E257` (`enforcement/N68`):** a runner killed by SIGKILL mid-run leaves its run's cgroup and its child behind with no deadline, which `E257` defers here (`docs/arcs/parts/enforcement-N68.md` row 6). It is live today: the mutant matrix's `timeout 600` (`tools/test/mutant.sh:169`) signals top-level judges when it expires. Owning the child's process tree with kill-on-close covers it. | G4 | primitive | new | 4 | open | `unminted` |
| `tool-authority/TA18` | a program under test runs without root: the judge's child gets no capability to act on the machine outside its own run, so it cannot lower its runner's limits, mount over its runner, or migrate processes into another run. Found 2026-11-07 by `enforcement/N68`'s blame revisit ([[records/enforcement-arc]] EN-71): a root child can act on the host outside its run, for example by lowering its runner's file limit with `prlimit`, and its real failure then reads "not run for a host reason" where it should read red. It can never read green. Today every judge child inherits the runner's uid. **Design question**: a dropped uid, a user namespace, or capabilities cleared at exec (`PR_SET_NO_NEW_PRIVS` with an empty bounding set), and what the root-needing gate rows of `E257` (`cgroup.procs`, `cgroup.max.descendants`, a tmpfs mount) then run as. **Owed research**: how runc and bubblewrap drop privilege for a contained child, unpinned. **Blocking condition**: none measured | G4 | primitive | new | 4 | open | `unminted` |

### Coverage

Run 2026-09-09 against the table above, and re-run 2026-10-01 when `TA13` to
`TA16` opened and `TA12` widened.

- **Every requirement is served.** 1 by `TA1`, `TA2`, `TA12`, `TA13`, `TA14`
  and `TA15`; 2 by `TA3` and `TA4`; 3 by `TA5`, `TA6` and `TA14`; 4 by `TA4`,
  `TA6`, `TA7`, `TA8`, `TA9`, `TA16`, `TA17` and `TA18`; 5 by `TA10` and `TA11`; 6 by `TA12` and
  `TA15`. No requirement is unscheduled.
- **Every row serves a requirement.** All seventeen name at least one. No row is
  out of scope.
- **Three of the new rows reach past their requirement's text.** Requirements 1
  and 6 name the naming crossings, and `TA12` and `TA15` take every crossing
  ([[bug-classes]] `:394`). Requirements 1 and 3 name where a descriptor is
  declared and given, and `TA13` and `TA14` take where its capability is minted
  (`:393`). [[goals/enforcement]] condition 1 is the warrant, and the
  requirement text that states it is owed to §REQUIREMENTS. Requirement 1's own
  count of six files reads seven since `prog/shape-census.prog:58`.
- **Every `origin` is defensible from the section above.** Eight rows are `bind`
  or `connect`, which is what the measurement supports: the mechanisms here are
  largely declared and unreached rather than absent. The rows marked `new` carry
  the burden.
  - `TA6` is `new` because a grep for `recvmsg` or a receive-side SCM_RIGHTS
    returns nothing anywhere in the tree. The send half is built and unrouted;
    the receive half does not exist.
  - `TA8` is `new` because no spawn in this tree takes a descriptor set.
    `raw-proc-spawn` takes a NUL-framed argv packet and `spawn-in-pty` takes ELF
    bytes and a path.
  - `TA9` is `new` because `AT_FDCWD` is a hardcoded constant in the only
    `openat` body, `lib/lowering/tal/sys.chiral:33`, and no crossing in the tree
    takes a dirfd.
  - `TA10` is `new` because the tree's one grant carrier is a `(List Str)`
    (`prog/prapanca/core/types.chiral:64-65`) read at zero sites, and `E43` is
    DESIGNED with no code (`docs/banks/capability.md:242-246`).
  - `TA12` is `new` because `MAP.md:86` states in the tree's own words that
    nothing checks the rule.
  - `TA14` is `new` because no rule in the tree restricts which `=>` crossing
    may mint a linear result (`lib/module/loader.chiral:484-491`).
  - `TA17` is `new` because no type in the tree names a process tree. `Reap`
    holds one pid (`lib/runtime/proc.chiral:25-28`) and `grep -rln cgroup lib
    prog` finds no code that places a child. It reaches past requirement 4's
    descriptor set to the child's lifetime, which is what the child can reach
    after its parent stops watching.
  - `TA4` and `TA7` are `new` as decisions. Both settle a shape between built
    alternatives rather than build one, which is the `coding-turn/A6` precedent.
  - `TA1`, `TA2`, `TA3`, `TA5` and `TA11` are `bind` or `connect` and each names
    the built thing it surfaces: a routed lowering with no port declaration, a
    declaration in the wrong directory, a flag word set in one file and misstated
    in two others, a registered TAL body missing one routing-table line, and a
    `subtype` mechanism that is IMPLEMENTED and unapplied to grants.
  - `TA13`, `TA15` and `TA16` are `bind` or `connect`: a linear `Fd` built and
    adopted one seam away from the opens that should mint it, crossings declared
    in the wrong directory, and a spawn whose child takes no stdin under a
    function that promises one.

### What this arc does not take

- **The decomposition half of condition 1.** [[arcs/coding-turn-arc]] owns it:
  the tool as a closed sum, a `Flow` node that fires one, the `RunManifest`, and
  `overflow-guard`'s first caller. This arc adds no engine node and widens no
  `Flow` constructor.
- **Three rows of that arc overlap this one, and the boundary is not settled
  here.** That arc is to be revisited against the two 2026-09-09 decisions and
  its rows may move or die. **No row of it is edited by this run**, and the
  revisit resolves each overlap.
  - `coding-turn/A4`, the grant checked at the one dispatch point with an
    ungranted call yielding a typed refusal, overlaps `tool-authority/TA10`. `A4`
    checks a `(List Str)` inside one process; `TA10` asks what the grant is when
    the enforcement is a process boundary. Whether `A4` survives as an in-process
    accounting beside `TA10`, or is subsumed by it, is the revisit's to rule.
  - `coding-turn/A2`, the four built tools reached through the tool sum,
    overlaps `tool-authority/TA8` at `ag-bash`. Both turn on author call 1: if
    `bash` leaves the goal toolset, `A2`'s fourth arm dies and `TA8`'s child gets
    a set worth stating.
  - `coding-turn/A3`, `assemble-prompt` rendering the granted tool names,
    overlaps `TA10` at the carrier. `A3` renders a `(List Str)`; `TA10` replaces
    it. The revisit decides whether `A3` is rewritten or held.
- **[[goals/ownership-and-trust]] and the `OT` track.**
  `docs/goals/README.md:57` records that goal deferred out of scope 2026-08-31,
  with every row in its arc deferred. This arc takes its rows under
  [[goals/coding-agent]] and cites `E43` as the element the work eventually
  meets, which keeps the deferral honest: `E43` is minted at
  `docs/elements/catalog.md:170`, so citing it satisfies the deferral rule. **No
  row here mints into `OT`, and no row is written into
  `docs/arcs/ownership-and-trust-arc.md`.**
- **Attestation, and revocation with audit.** `E43`'s AUTH/AUDIT half and the
  revocation chain at `docs/banks/capability.md:242-246` are post-crypto and wait
  on [[arcs/crypto-primitives-arc]]. The shape of the ask does not.
- **Enumeration.** `E148` and `E149` (`docs/elements/catalog.md:463-464`) are
  [[goals/coding-agent]] condition 3. `ls` and `find` are the two goal tools that
  need naming authority for a reason this arc does not address.
- **Parameterizing a porttype with a path.** `decision-tool-capability` §3
  disposes of it and this arc does not reopen it.
  `lib/typing/refine.chiral:13-18` is integer-only and `(porttype Pool (n I64))`
  at `lib/ports/pool.port:13` works because its parameter is an `I64`.
- **Gating on content.** Inspecting what is written to a terminal or handed to a
  shell loses to quoting, `$()` and `eval`, and is what capability systems exist
  to avoid.
- **[[arcs/native-window-arc]]'s claim on `sock-send-fd`.**
  `records/author-calls.md` carries an `unreviewed` row asking which arc owns the
  fd-passing crossing, routed 2026-09-06 to `native-window/W5` with the routing
  recorded as not a ruling. `TA5` takes the one routing-table line requirement 3
  needs and takes neither `sock-listen` nor `sock-accept`, which that row also
  names and which serve a screen rather than a grant. **The call stays open and
  this run writes no row to `records/author-calls.md`.**

## Resume state

⚑ **2026-10-05: AMEND against the `E240` mint (`c03033c`), and `TA17` opens.**
The design's Q2 chose `open-ro` (`docs/arcs/parts/tool-authority-TA1.md` §5),
which moves six lines in three files under `lib/lowering/`. `TA1`, requirements 1 and 2,
`TA3`, `TA4`, `TA9`, `TA13` and the G1 and G2 rows now name the read-only open
by its post-mint name. `TA17` seats the containment row
[[records/enforcement-arc]] EN-56 left owed here. [[records/tool-authority]]
TA-02 carries the run. **Next**: `E240`'s implement, Step 0 being met.

⚑ **2026-10-01: RESCOPE. The full-enforcement cascade folds in: `TA13` to `TA16`
open, `TA12` widens to every crossing, `TA1` counts six out-of-floor `openat`
declarations, and [[goals/enforcement]] condition 1 joins the goal line.**
Trigger: queue row FE6, its tool-authority half
(`.planning/DISPATCH-QUEUE.md:118`); the [[bug-classes]] rows whose `owner` cell
names this arc (`:56`, `:58`, `:66`, `:104`, `:105`, `:393`, `:394`); item 27 of
[[arcs/enforcement-arc]]'s 2026-10-01 resume entry (`c150aa6`); items 12 and 14
of [[arcs/checker-core-arc]]'s 2026-10-01 resume entry (`114ca90`). Each item is
settled one way: (a) a row here holds it, (a′) it widens one, (b) a new row
here, (c) another arc or stage owns it, (d) an author call.

| # | item | source | way | where |
|---|---|---|---|---|
| 1 | no capability minted from a raw value beyond `TA6` | FE6 | b | `TA13` the open mints, `TA14` the rule and its refusal |
| 2 | crossings declared outside `lib/ports/` beyond `TA12`'s five | FE6 | a′, b | `TA12` checks every crossing; `TA15` places them or names them exempt |
| 3 | a dependency exceeding its grant | `bug-classes:56` | a, c | `TA11` for its J share; Phase 8 is `sys-face`'s beside `SF20`, `E161`'s homing FE10's |
| 4 | ambient authority through globals or environment | `bug-classes:58` | a, b, c | `TA9`, `TA12`; the raw-`I64` descriptor crossings (`fd.port:34-36`) `TA13`; `print`, `trace` and the clock `enforcement` beside `N25` |
| 5 | handle and fd leaks, raw descriptors and inheritance | `bug-classes:66` | a, b | inheritance `TA4`; raw descriptors `TA13`. `TA1` places `openat` and makes no descriptor linear |
| 6 | deadlock, time-of-check to time-of-use | `bug-classes:104`, `:105` | c | queue row FE9, the concurrency `arc-open`; `TA7`, `TA8`, `TA9` stay nearest and widen for neither |
| 7 | a capability forged from a raw value | `bug-classes:393` | a, b | `TA6` the receive; `TA13` the open; `TA14` the rule |
| 8 | a crossing declared outside its registry | `bug-classes:394` | a′, b | `TA12`, `TA15` |
| 9 | a crossing outside the port set passes the check | `bug-classes:395` | c | `syscall-custody` requirement 3, FE6's second half |
| 10 | `run-filter` feeds its input | `enforcement-arc` item 27, `enforcement-N10.md:353` | b | `TA16`, beside `TA8` |
| 11 | `adopt-fd` mints two `Fd`s for one descriptor | `checker-core-arc` item 12 | a, b | `TA6` displaces it on the receive path; `TA14` refuses it, re-run 2026-10-01 |
| 12 | raw descriptors | `checker-core-arc` item 14 | a, b | `TA4` for inheritance; `TA13` for linearity |
| 13 | a sixth `openat` declared outside the floor | measured under item 2 | a′ | `TA1`, `prog/shape-census.prog:58` |

**Owed outside this run's write surface.** §REQUIREMENTS 1, 3 and 6 name the
naming crossings and the receive path, and `TA12` to `TA15` reach past them;
requirement 1 counts six files where seven declare. [[bug-classes]] `:66` names
`TA1` for raw descriptors and `:393` reads the general rule unrostered; both now
read `TA13` and `TA14`. `:394` reads the rest unrostered and `TA15` holds it.
The frontmatter's `related:` names neither [[goals/enforcement]] nor
[[bug-classes]]. The open call at *What this arc does not take*, which arc owns
the fd-passing crossing, is untouched. [[records/tool-authority]] TA-01 carries
the run. **Next**: `element-design` on `TA14`, the mint refusal, which a probe
already convicts and nothing blocks. `TA5` stays the first row on the
[[goals/coding-agent]] side.

Opened 2026-09-09 against [[goals/coding-agent]] condition 1, second half, on
the day [[decisions/decision-orchestration-boundary]] and
[[decisions/decision-tool-capability]] were committed. Twelve rows at opening
sixteen from 2026-10-01 and seventeen from 2026-10-05, six requirements, none started and none designed.
Rows spell `TA`.

**Three author calls are open and none blocks this arc.** They are
`decision-tool-capability`'s own three, and each is carried on the rows it
governs rather than treated as a gate. [[arcs/tuning-arc]] is the precedent for
drawing a roster while a call is out. This run answers none of them and writes no
row to `records/author-calls.md`.

1. Does `bash` exist in the goal toolset at all. Governs `TA8`, and through the
   G1-to-G5 back-edge it governs the value of every row in G1 through G4.
2. Is the coding agent ever the holder of naming authority, or is it always
   handed its descriptors. Governs `TA2`, and decides whose port floor `TA1` and
   `TA12` complete.
3. Which spawn shape is the model, the argv one or the ELF-bytes one. Governs
   `TA7`, and decides whether G3 is on the path at all.

**The row to design first is `TA5`.** It is one table entry against a body that
is already built and registered, it makes requirement 3 observable by a single
grep, and it turns on no open call. `TA1` and `TA3` are the next two for the same
reason: each is a placement or a comment against a lowering that already decided
the question.

⚑ **One measurement this arc was opened on was wrong, and is corrected here.**
The brief read `open-create` sets `O_CLOEXEC` and `open-rw` does not, taken from
the comment at `lib/ports/file.port:14`. The lowering sets `O_CLOEXEC` on both:
`lib/lowering/tal/sys.chiral:647` gives `open-rw` flags `0x80102 = 524546`, which
is `O_RDWR｜O_NOCTTY｜O_CLOEXEC`, and `:653` records the `MFD_CLOEXEC` precedent
it was copied from. **The leak is `openat`**, whose body hardcodes flags to `0`
at `lib/lowering/tal/sys.chiral:34`, which has no declaration in `lib/ports/` at
all, and which the module resolver and three shipping programs use. That
correction is why `TA1` exists and why `TA3` is a documentation repair rather
than a flag change.

⚑ **`docs/goals/coding-agent.md`'s Arcs table lists one arc and
`docs/goals/README.md:56` reads "one arc opened, three conditions unopened".**
Both are stale as of this file. Neither is in this run's write scope, which is
this file and the `docs/arcs/README.md` row.

Every measurement above was taken against the working tree on 2026-09-09 and
each cites its own `file:line`. Four counts hold this arc's premise and each was
re-verified: `sock-send-fd` occurrences in
`lib/lowering/tal/crossing-wraps.chiral` (0), `.port` declarations of `openat`
(0), `.port` declarations of `raw-proc-spawn` (0), and reads of `Expert.tools`
(0).
