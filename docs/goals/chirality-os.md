---
node: goal-chirality-os
layer: navigation
related: [goals/README, goals/native-stack, goals/chirality-machine, goals/ownership-and-trust, goals/key-custody, goals/display, goals/enforcement, arcs/display-calculus-arc, arcs/lowering-and-emit-arc, arcs/ownership-and-trust-arc, arcs/key-custody-arc, arcs/crypto-primitives-arc, arcs/syscall-custody-arc, arcs/chirality-machine-arc, decisions/decision-capability-model, decisions/decision-seal-entry-window, decisions/decision-scope, trust-boundary, secure-datum-model, bootstrap-sequence, modules-substrate, records/author-calls, status-ledger, index]
status: current
updated: 2026-11-22
---

# Goal: a basic chirality OS, the rest of the ladder to rung 2

Stated by the author 2026-11-19, in session, as phase 2, and recorded verbatim
at `.planning/DISPATCH-QUEUE.md:1790`: *"I never specified to you but my intent
was phase 2 is the rest of the ladder for rung 2 which would basically be
drivers and using display arc and crypto to build a basic os (basic for us i
guess)"*. Opened 2026-11-22 by the author's ruling at
`records/author-calls.md:835`, *"Open it"*. It is an author-stated ambition and
a derivation at once: the tracked documents below already name rung 2 as
chirality running as the OS on metal, and already defer to it the enforcement
and custody that Linux cannot give.

## The claim, and where the project makes it

**The ladder.**

- [[trust-boundary]] names the two rungs. Rung 2 is *"chirality-as-OS on
  metal"*, where the register root, critical sections and CHERI bounds move the
  secret root and the physical guarantees *"off "the OS will not let it" onto
  silicon"* (`docs/definitions/trust-boundary.md:131-136`). Rung 1 keeps secret
  custody OS-trusted because *"under a preemptive kernel we do not control there
  is no register custody"* (`:123-130`).
- `.planning/SELF-HOST-PLAN.md:15-18` states rung 2 the same way and says rung 2
  items are *"seated, not scheduled"*. This goal is where they are scheduled
  from.
- `.planning/RUNG-2-MAP.md:15-24` reads rung 2 as converting the secret root and
  the physical guarantees, and its cluster 1 (`:28-50`) lists the OS substance:
  the runtime supervisor `E42`, the boot path on metal, the interrupt to alarm
  translation, memory at metal, IOMMU configuration, the hardware time anchor,
  device bridges per class (NIC, storage, display, input), SMP and the boot
  image. It is session-written and supporting.
- [[modules-substrate]]: the runtime is built with no port to unwrapped foreign,
  *"so an unwrapped driver is not expressible"*
  (`docs/modules/modules-substrate.md:34-35`). Each driver is a wrapped B bridge
  to write.

**What already defers to phase 2.**

- [[decisions/decision-capability-model]] item 5: run-time enforcement stays at
  the unchecked boundary, which on rung 1 is seccomp (`SC3`), Landlock and
  `no_new_privs` (`SC9`) and the seal (`lowering-and-emit/LE58`), and *"On rung
  2 it is chirality's own kernel, in phase 2"*
  (`docs/decisions/decision-capability-model.md:105-108`). `:113-114`: *"Phase 2
  builds the native kernel that enforces item 5 on metal."*
- [[decisions/decision-seal-entry-window]] §8 places its ruling at the Linux
  floor: *"For now"* is that floor, and *"phase 2's native kernel enforces that
  boundary itself"* (`docs/decisions/decision-seal-entry-window.md:254-256`).
- `records/author-calls.md:803`, ruled 2026-11-22: the host's power handling is
  a seam, *"be ready for the linux os power discussion to be swapped to a
  chirality os one when we get there"*. Row `lowering-and-emit/LE98` carries the
  port with its Linux side and names the chirality-OS side
  (`docs/arcs/lowering-and-emit-arc.md:750`).
- `records/author-calls.md:600`, ruled 2026-11-22: *"Real register keys are rung
  2 only"*, and Linux carries a fake of the same spec that the real one swaps
  into, in the form `:826` settles. [[goals/key-custody]] condition 10 carries
  the ruling (`docs/goals/key-custody.md:236`).
- `docs/arcs/crypto-primitives-arc.md:219`, row `crypto-primitives/K18`: the
  generator sits below the cap on both rungs, *"the host kernel at rung 1 and
  chirality's OS at rung 2"*.
- `docs/arcs/ownership-and-trust-arc.md:69`, row `ownership-and-trust/O16`: a
  measured and signed boot or load stage at rung 2.

## What this goal does not restate

Five standing goals sit close, and each keeps what it claims.

- [[goals/native-stack]] claims wire, screen, document and store on Linux: a
  Wayland client through the tree's own codec. This goal is the OS underneath,
  where no Wayland compositor and no Linux exist.
- [[goals/chirality-machine]] claims silicon whose instruction set is the typed
  assembly, and its arc's row group G5 states boot, interrupts and privilege in
  that model (`docs/arcs/chirality-machine-arc.md:99-101`). This goal runs on a
  machine that exists, under the emitter the tree has.
- [[goals/ownership-and-trust]] claims the register root (condition 7, row
  `ownership-and-trust/O14`) and the CHERI floor (condition 8). This goal's
  condition 4 is the OS that hosts the root and cites that condition for its
  observation.
- [[goals/key-custody]] claims the register root as one spec with two
  implementations (condition 10). This goal is where the second implementation
  has a host.
- [[goals/display]] claims every surface drawn from one typed value. This goal
  adds a surface the OS owns, drawn through that goal's calculus.

`.planning/RUNG-2-MAP.md` clusters 3 to 5 (the hardware type floor, the trust
mesh at full strength, reflection and staging, `:62-91`) are rung 2 as well and
stay with [[goals/ownership-and-trust]], [[goals/chirality-machine]] and
[[goals/enforcement]]. The author scoped phase 2 to *"a basic os (basic for us
i guess)"*, and this goal reads that as cluster 1 plus the custody cluster 2
needs.

## What done means

Six conditions. Two cite rows on other goals' arcs for a part. All six hold no
arc file of their own.

1. **A chirality image boots on metal and is what runs.** Observed by an image
   the tree builds booting on a named machine or an emulator of one to a first
   chirality instruction with no Linux below it: page tables the OS writes, a
   hardware interrupt arriving only as an `E26` alarm crossing through `E39`'s
   row, the `E42` supervisor scheduling, and the time anchor answering under
   the `E32` clock cap where `CLOCK_MONOTONIC` answers today. A boot gate reads
   a known output from the image, and a mutant that skips one bring-up step
   fails it. Observed also by the entry stub being the one artifact that reads
   the entry protocol (`.planning/RUNG-2-MAP.md` WATCH-3, `:120-123`). The
   measured boot stage is `ownership-and-trust/O16`
   (`docs/arcs/ownership-and-trust-arc.md:69`). **Unopened, and it holds no arc
   file.**
2. **Our own kernel enforces the unchecked boundary.** Item 5's four members
   (unknown programs under `records/author-calls.md:758`, category B code, the
   hand library, what runs below the trusted drop) run on the OS, and its
   kernel refuses every crossing outside a program's granted capabilities.
   Observed by the fixtures that `SC3`, `SC9` and `LE58`'s gates refuse on
   Linux each refused by the OS kernel, with no seccomp filter, no Landlock
   ruleset and no set-group-id launcher in the OS build, and by a mutant kernel
   that admits one ungranted crossing being convicted.
   **Unopened, and it holds no arc file.** The Linux floor it replaces is
   [[arcs/syscall-custody-arc]] rows `SC3` and `SC9` and
   [[arcs/lowering-and-emit-arc]] row `LE58`.
3. **Drivers, one wrapped bridge per device class.** NIC, storage, display and
   input, each a typed port over B substrate, with the IOMMU configured where
   present. Observed by each class's driver reached only through its port, a
   device access outside a driver's granted port failing to check, an
   unwrapped foreign driver failing to compile (`modules-substrate`'s rule), and
   on IOMMU hardware a device write to a compartment refused by the IOMMU. The
   DMA law is `key-custody/KC60` (`docs/arcs/key-custody-arc.md:341`), which
   states the mapping and configures nothing. **Unopened, and it holds no arc
   file.**
4. **Crypto custody at rung 2.** The register root's real implementation runs
   on the OS and swaps in for the Linux fake with no caller rewritten
   (`records/author-calls.md:600`, `:826`), its critical sections run
   preemption-disabled under the OS's own scheduler, and the entropy source
   under `K18`'s cap is the OS's. Observed by [[goals/key-custody]] condition
   10's differential gate passing with the OS implementation in place of the
   fake and a diff of its callers at zero lines, and by
   [[goals/ownership-and-trust]] condition 7's RAM-image scan observed on this
   OS. The root itself is `ownership-and-trust/O14` on
   [[arcs/ownership-and-trust-arc]], build-deferred; the rung call is
   `key-custody/KC61` on [[arcs/key-custody-arc]]. The OS's half is **unopened,
   and it holds no arc file.**
5. **The OS surface is drawn by the display arc.** The OS's console and windows
   are typed documents resolved by [[arcs/display-calculus-arc]]'s calculus and
   drawn through condition 3's display driver, with no compositor below.
   Observed by a gate comparing the OS framebuffer's output against the
   reference render of the same document, and by a mutant style that changes
   one rendering being convicted by it. [[goals/display]] condition 4, the
   pixel, is unopened and this gate's reference needs it. The calculus is
   [[arcs/display-calculus-arc]]; the OS surface is **unopened, and it holds no
   arc file.**
6. **The power seam's chirality-OS side.** A power transition (suspend,
   hibernate, power-off) reaches a sealed program on the OS through the same
   port `LE98` gives it on Linux. The program wipes, discharges and
   acknowledges, and the OS waits for the acknowledgement. Observed by the same
   program source passing on both hosts, by a fixture that withholds its
   acknowledgement holding the transition to its deadline, by a mutant OS that
   powers down before the acknowledgement being convicted, and by a
   hibernation image the OS writes holding no sealed page in the clear. The
   port is `lowering-and-emit/LE98` on [[arcs/lowering-and-emit-arc]]; the OS
   implementation is **unopened, and it holds no arc file.**

## Arcs

No arc names this goal in its goal field, so `ledger-lint` check V reads it as
a goal with no arc until one does. The conditions cite rows on five standing
arcs:

- [[arcs/syscall-custody-arc]] and [[arcs/lowering-and-emit-arc]], the Linux
  floor condition 2 replaces, and `LE98`'s port for condition 6.
- [[arcs/ownership-and-trust-arc]], `O14` for condition 4 and `O16` for
  condition 1. [[decisions/decision-scope]] defers its build.
- [[arcs/key-custody-arc]], `KC60` for condition 3 and `KC61` for condition 4.
- [[arcs/display-calculus-arc]], the calculus condition 5 draws through.

The OS halves of all six conditions hold no arc file.

This section carries no element rows and no roster.

## State

Dated 2026-11-22.

- **Nothing is dispatched from this goal while phase 1's order stands.** The
  author's order runs six steps on rung 1 and ends with `RE1`, and *"then phase
  2 can be fleshed out"* (`.planning/DISPATCH-QUEUE.md:256-260`). This file
  gives phase-2 limits something to cite. It opens no arc.
- **No part of the OS exists.** Outside `docs/` and pinned sources, `git
  ls-files` finds no file named for a driver, a boot path, a framebuffer or a
  kernel, measured 2026-11-22.
- **The supervisor is a rung-1 loop.** `lib/runtime/supervisor.chiral` is 139
  lines, reached only from `prog/samples/e42_*` fixtures
  (`docs/elements/catalog.md:172`), and [[status-ledger]] files
  critical sections, register-root custody and the scheduler under DESIGNED,
  with *"The rung-2 halves have no rung-1 referent"*
  (`docs/definitions/status-ledger.md:256`, `:267-270`).
- **The rung-1 floor condition 2 replaces is unbuilt too.** `SC3`, `SC9` and
  `LE98` are open rows. `LE58` is designed and minted as `E360`.
- **The display calculus is under way on Linux.** [[goals/display]] holds an
  arc for its conditions 1 to 3; conditions 4 and 5 are unopened.

## Honest limits

- **Every condition is unbuilt and five of six cite no row for their OS
  half.** Condition 4's root and condition 6's port are rows; the OS work
  under them has none. `.planning/RUNG-2-MAP.md:42-47` lists six of cluster 1's
  rows with no catalog element (boot, interrupt to alarm, memory, IOMMU, time
  anchor, device bridges), and SMP sits inside `E42` with its decomposition
  unspecified (`:48`).
- **No machine is named.** No tracked document says which hardware the OS
  boots on, and condition 1's observation needs one. Which machine is the
  author's.
- **This sandbox cannot run condition 1.** `qemu-system-x86_64` is not
  installed and `/dev/kvm` is absent, measured 2026-11-22. A boot gate needs an
  emulator or metal, and neither is here.
- **The Linux surface the kernel answers is large.** `lib/` names 107 distinct
  `nb-sys-` crossings, measured 2026-11-22. Each one the OS kernel answers or
  retires, and no count says which.
- **Condition 4 sits on a build-deferred track.** The register root is
  [[goals/ownership-and-trust]]'s, and [[decisions/decision-scope]] defers that
  build (`docs/decisions/decision-scope.md:32-37`). `:600` puts the real root at
  rung 2. This file reads the author's two statements together, a session
  reading and not a ruling: phase 2 is the rest of the ladder to rung 2 with
  crypto used to build the OS (`.planning/DISPATCH-QUEUE.md:1790`), and real
  register keys are rung 2 only (`:600`), so the deferral lifts for the real
  root when phase 2 opens for build. Until then the Linux fake of `:600` and
  `:826` stands.
- **"Basic" is this file's reading.** The author's words name drivers, the
  display arc and crypto. The four device classes come from
  `.planning/RUNG-2-MAP.md:47`, a session document dated 2026-07-28, and
  leaving clusters 3 to 5 to other goals is this file's reading.
- **Condition 5's gate has no reference yet.** It compares pixels, and a pixel
  has no correct value by type until [[goals/display]] condition 4 opens.
