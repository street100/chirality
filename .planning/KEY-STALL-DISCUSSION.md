# Key stalls: the discussion

The relay for the key-stall design, opened 2026-09-30 from a session with the
author. It holds the author's rulings verbatim, what was proposed and rejected
with the reason, and the adversary list the piece designs are checked against.
The pieces are designed one file each, in order: the lock, then the key, then
the stall. Each is worked through with the author in session and written as it
settles. The session does not dispatch a piece design.

| piece | file | state |
|---|---|---|
| lock | `.planning/KEY-STALL-LOCK.md` | in discussion with the author |
| key | `.planning/KEY-STALL-KEY.md` | after the lock |
| stall | `.planning/KEY-STALL-STALL.md` | after the key |

## Where it came from

The crypto pre-wave (`records/findings.md` FD-58 to FD-61) found that a keyless
digest's collision resistance cannot be guaranteed, only bounded, and that the
public mark's length is set by that bound. The author asked whether a
per-instance map changes that, and the model below grew from the answer.

## The author's rulings, verbatim

| # | ruling |
|---|---|
| A1 | *"cant we mathmatically guarantee no collision attacks work and shrink? p sure 1 of the 3 main failures is something we can solve in chirality"* |
| A2 | *"what if the intermediary for larger to smaller were a per instance thing"* |
| A3 | *"if we make the key managing systen the key generating system and keys are per person per lock and many locks are per instance in general. it just begs for a key bundle right?"* |
| A4 | *"new bundle member = new per instance tool? we also have code to sync and syncing codes before that planned already so im not sure how collision immunity isnt achievable here"* |
| A5 | *"flesh this out with storage custody, external verification (confirming with other "key stalls" as in instances of this key maker and storer program), and under the hood shamir and crypto used internally to strengthen model"* |
| A6 | *"nothing should be bound to stall"* |
| A7 | *"we can view this literally as per key contracts with differebt stalls with a way to rehome and a way to revoke stall and drop keys"* |
| A8 | *"each stall instance is per keyring on device, no root"*, corrected at once: *"not per keyring i meant per person"*. A stall is one person's instance on one device, and there is no root secret |
| A9 | *"you wrote out expectations of connectivity guarentee in core security protocol. massively backwards"*. No security property may depend on reaching another party |
| A10 | *"we also control the locks too btw. and how they work"* |
| A11 | *"lets design each individual piece to its own file starting with lock, so we can do key, so we can do stall"* |
| A12 | *"the idea is no sides have to actually send anything fundamentallly exploitable over wire ever"*. The wire carries only what symmetric keys established in person protect, so nothing sent can be harvested now and broken later |
| A13 | The crypto layer supplies Shamir and the crypto to the language as primitives, usable for lower-level memory handling too, and the full guarantee is crypto off the device in hardware the person carries. The author, 2026-10-01: *"crypto will be used to supply shamir and crypto to the language as primitives we can also use for memory handling at a lower level and etc.. I do think full guarantee is off device crypto stuff but there's not a good tool to our standards for that yet. things like nitrokeys are a little below a lot of our ideals. We will always need the full foundation though because if im understanding correctly, if i could get a fully open chirality crypto custom "stall" usb with lots of features, we could totally put storage and operations for full memory crypto on that and then there's and entire new layer of guarantee there that wasnt present before?"*. The goal it serves, from the same exchange: *"even if owner of machine running chirality is attacker, someone's stuff is still just as guarded"* |
| A14 | ⚑ Corrects the session's reading of A13. Encrypt as much as possible from an attacker host at every layer, and guard the factor through a separate pipeline before access. The author, 2026-10-01: *"a goal is still to encrypt as much as we possibly can from an attacker host. Also we need to guard the factor obviously there's no issue with a separate pipeline for access there beforehand. We just need to remember to document that actual interaction processes so we can optimize experience (but we cant sacrifice security)"*. The session had written G1 as holding nothing against X9 |
| A15 | In chirality, with the capability and user model, viewing memory is itself a fully guarded process, and memory is encrypted far more modularly than anything does today, read from an IOMMU's perspective. The author, 2026-10-01: *"we are working in chirality. So like, with capability and user model, it would be a goal to set a pattern of doing things like fully guarding the process of viewing memory. We can also handle memory quite differently and encrypt things much more modularly than what anything currently does. Think like iommu perspective"* |
| A16 | Memory's unit is a compartment, and its state is sealed. The author, 2026-10-01: *"compartments with sealed for state is golden"*. Chosen over lock, which stays the key-stall model's word for sealed data, so the two never collide |
| A17 | Memory is unreadable without going through every crypto step, DMA included. Keys and the work over them stay in CPU registers where the platform allows it, shredding is immediate everywhere else, alteration is caught by the tags, Shamir and the types and is responded to, and memory's structure is hidden beyond its contents. The author, 2026-10-01: *"We want memory unreadible without going through all the crypto steps (if memory encryption is done on device are we able to use cpu debug registers and guard access for a chirality system with the rest of system? otherwise general discipline of immediate shred and letting it remain that there is a point at some time where the first key required is visible. Also, is there not a process for derivation and use without actual thing being in memory if we can use debug registers? i think DMA cant access them) and we need everything in the system to conveniently structurally enforce and handle. So like, something directly altered to something it shouldnt? shamir and types captures and can respond. The gap would be good crypto and effective shamir and doing further things than just encrypting to obfuscate memory structure to the disallowed throughout"* |
| A18 | An all-chirality device is the target, and until chirality is its own OS, the register work is a small piece in a readily available language behind a typed bridge, with the full spec ready for self-hosting. The author, 2026-10-01: *"we need an all-chirality device right? how's a sige7 work for a first device to target for nothing except chirality? there is a wide gap still. For now, if we can make something in another readily available language like C that is literally just debug register stuff, we should roadmap doing that with a typed bridge and when its needed pre-full selfhost os, and making sure that the full real spec is ready to be developed when it's time comes for full selfhost"* |

## Rejected, and why

| proposal | rejected because |
|---|---|
| a public mark shortened by keyed hashing alone | the publisher picks the instance after crafting two contents, FD-52 |
| names carrying the issuing stall, `(stall, lock, counter)` | breaks A6: a lost stall orphans its names, rehoming renames content, the name leaks which device made it |
| a per-person root, with lock keys derived from it | breaks A8 |
| names issued from counter blocks leased from a quorum | breaks A9: issuing waits on reaching the quorum |
| a stall trusting a quorum's high-water mark after a restore | breaks A9 |
| opening content by gathering K of N shares in daily use | breaks A9: a person offline cannot use their own key |
| a lock allocating the names for what it holds | binds every name to one lock, the A6 defect with a new owner |
| the lock as the one place equivocation is decided | a single point of trust, which A5's splitting exists to remove |
| a symmetric challenge-response in which the lock holds each person's key | concentrates custody in the lock and away from the stalls A5 puts it in |
| "no public-key crypto on the lock path", stated without checking enrollment and strangers | a claim with nothing under it |

The last four were one reply, and the author called it *"shoddier"*. The
lesson for every piece design: each mechanism is checked against every ruling
and every adversary below before it is written, and a mechanism that breaks one
is recorded here as rejected.

## Adversaries, draft

Drafted by the session and open to the author's correction. A piece design
tests itself against each row and may add a row, which it states.

| # | adversary | controls |
|---|---|---|
| X1 | an outsider | the network: reads, drops, delays, replays and injects any message |
| X2 | a thief | one device, with every stall on it, at rest or running |
| X3 | a compromised stall | one person's instance on one device, its state and its code |
| X4 | a compromised lock | one lock's state and code |
| X5 | a dishonest co-holder | a person legitimately holding a key to a shared lock |
| X6 | a restorer | rolls a device, a stall or a lock back to an earlier state |
| X7 | a coercer | one person, made to act |
| X8 | a stranger | a party with no key and no pairing, verifying something shown to them |
| X9 | the machine owner | the operating system, memory, storage, clock and the device's own secure element, while another person uses the machine. Added 2026-10-01 from the author's goal in A13 |

## The layers of guarantee, from A13

The same model runs at every layer. A person-carried device is one more device
with one more stall on it, and the person owns it, so X9 holds nothing there.

| layer | where the person's secrets and operations sit | holds against | does not hold against |
|---|---|---|---|
| G1 the host, software | the stall on the shared machine, rung 1. Per A14, everything in host memory stays sealed under the language's own crypto primitives except the one operation's plaintext, in the smallest buffer, for the shortest window, on pages never swapped | X1, X8, X2 without the person's factors, and from X9: a memory dump taken before or after an open, swap, crash dumps, cold boot, other processes, and other people's stalls on the machine | X9 instrumenting the stall live at the moment of an open, which sees that one operation's plaintext and keys |
| G2 the host's secure element | rung 2 on the shared machine | X2, X6 for the element's counter, and everything G1 holds | X9 using the element as a factor, because it belongs to the machine's owner. It counts toward K for the owner's own stall only |
| G3 a token the person carries | the anchor answers inside the token, which keeps per-bundle freshness | X9 forging or replaying the person's factor | X9 reading what is opened in host memory |
| G4 a chirality stall device the person carries | storage, the factors, and every seal and open run inside the device. The host sees handles, ciphertext and the results the person releases | X9 at rest, in use, and at replay, for everything that stays on the device | X9 reading whatever plaintext the person releases to the host, and the device's own supply chain and firmware |

**What G4 needs to be the full guarantee.**
- Open hardware, and firmware built by the tree's own reproducible build, so the device's trust traces to the bootstrap and to no vendor.
- Its own input and display, so a person confirms and reads on the device and nothing passes through the host.
- A monotonic counter, so X6 rolling back the device is refused.

The author's assessment is that no current device meets this. Nitrokey sits a little below these ideals. G1 to G3 are the foundation G4 runs on, and every layer runs the same lock, key and stall.

## The factor pipeline, from A14

A factor reaches the stall through a pipeline of its own, set up before access
and separate from everything the stall serves. The pipeline's job is that the
host never holds a factor's input or answer in plaintext any longer, or in any
more places, than the factor itself forces.

| factor | where its input is entered | what the host can see |
|---|---|---|
| token | on the token: its touch, its PIN pad if it has one | the challenge, and the answer sealed for the stall |
| a G4 stall device | on the device, with its own input and display | the challenge and sealed results |
| memory password, second password | on the host's keyboard, which is the weakest point at G1 | keystrokes to a live X9. The pipeline holds them sealed from the moment they are read and derives at once |

The interaction processes are documented in `.planning/KEY-STALL-INTERACTION.md`,
so the experience can be optimized without giving up security.

## Memory as compartments, from A15 and A16

An IOMMU sits between a device and memory and lets the device reach only the
pages mapped to it, with the permission mapped. `PRINCIPLES.md:160` already
names it as what actually prevents a DMA write. A15 applies that position to
every reader of memory, the program's own code included.

| an IOMMU | the pattern in chirality |
|---|---|
| a device | a process holding a capability |
| a mapping from the device to pages | a capability naming a compartment |
| read or write permission per mapping | the capability's grade: view, write, or neither |
| a page no mapping names is unreachable | a compartment no capability names is unreachable, and its bytes stay sealed |
| the mapping table, set by the kernel | the capability table, set through typed code (`docs/decisions/decision-deployment-custody.md`, "auth = linear ports") |

**The pattern, stated in the model's own terms.**

| model term | in memory |
|---|---|
| compartment | a region of memory. Its state is sealed whenever no view is open on it. Compartments nest, as a hull holds decks and a deck holds compartments |
| key | the compartment's key, held by the model: K8 nesting, expiry by the stall, dropping a key shreds the compartment |
| stall | what holds the compartment keys for one person's processes |
| a view | unseals one compartment for one operation. It is a crossing with an effect in the type, so code that reads memory says so and is gated on a capability |

**What modular means here.** Encryption granularity follows the type, so each
compartment, down to each linear secret value, is sealed under a key of its own.
That differs from whole-disk or whole-memory encryption, where one key covers
everything and any reader inside the boundary sees it all. A view unseals one
compartment for one operation (K3), and the rest of memory stays sealed through it.

| it holds against | it does not hold against |
|---|---|
| code in the program that holds no capability for a compartment, because the read does not typecheck | X9 reading the compartment's key out of registers or memory at the moment of a view, at G1 |
| another process, another person's stall, a dump, swap, cold boot: they find sealed compartments | a fully malicious owner at G1, who sits outside the language and its types |
| reaching more than one compartment through one view | |

**Where it goes deeper.** Hardware that encrypts memory per key and keeps the
keys from the host is the same position in silicon. Intel's multi-key total
memory encryption assigns a key per page, and AMD's SEV-SNP keeps a guest's
memory encrypted against its own host. Both are unpinned. Those are G2 for
memory, and G4 is the same pattern on a device the person carries.

**Where it lands in the tree.** It is memory-discipline work as much as crypto:
`docs/arcs/memory-discipline-arc.md` holds the region rows (`M2`, `M6`, `M8`)
and the sandboxed seal (`M9`), `E40` holds the linear `Secret`, and the view
as a crossing is `PRINCIPLES.md` §3's port. No row there holds a sealed compartment
or a view capability yet.

## Registers, DMA and memory structure, from A17

Every outside claim in this section is unpinned and owes a research run.

**Keys that never touch memory.** TRESOR is the precedent: it holds a key in
the x86 debug registers and runs the cipher entirely in registers, with
interrupts off, and DMA cannot read a register. The same fits this model:

| piece | where it sits |
|---|---|
| the first key of an unlock, the one the factor answers recombine into | debug registers `DR0` to `DR3`, 256 bits on x86-64 |
| the permutation's state during a seal or a view | vector registers. Keccak-f[800] is 100 bytes and Keccak-f[1600] is 200, both inside sixteen 256-bit registers |
| the derivation of every compartment key below it | in registers, one at a time, used and overwritten before the next |
| an atomic section around each of these | interrupts off, so no context switch spills a register to memory |

| what it holds against | what it needs | what it leaves |
|---|---|---|
| DMA, cold boot, swap, a dump, another process | ring 0: a kernel module at rung 1 on Linux, or chirality's own kernel on metal | X9 at ring 0 reads the debug registers. Hardware breakpoints are lost while they hold a key. Below this level, the discipline is immediate shredding, with the first key visible in memory for its one moment |

**DMA, by direction.**

| DMA | prevented by | detected by | answered by |
|---|---|---|---|
| a device reads memory | the IOMMU mapping no compartment to any device | | nothing to answer: it reads sealed compartments, and the keys sit in registers |
| a device writes memory | the IOMMU denying the write | the compartment's tag failing at its next view | refusal of the view, an alarm crossing, the compartment quarantined, and Shamir's robust decoding where the compartment is held in shares |

`PRINCIPLES.md` §5's verb honesty applies: the IOMMU prevents, and the tags and
the shares detect.

**Hiding the structure as well as the contents.** Encryption alone leaves the
layout, the sizes and which compartment is touched when.

| leak | the move |
|---|---|
| a rewritten compartment can be told apart from one left alone | every reseal draws a fresh nonce, so each write changes every byte |
| sizes | compartments padded to size classes |
| layout | compartments placed at random and reshuffled on reseal |
| which compartment is touched when | oblivious access in the ORAM family, at a cost per access that grows with the logarithm of the compartment count |

**Response to alteration.** A tag that fails, a share that robust decoding
names, and a type the run-time witness contradicts (the semiring discussion's
M3) are each one event with one handling: refuse, raise the alarm as a
crossing, quarantine what failed, and rebuild it from shares where shares exist.

## The register root, from A18

The tree already seats this: `.planning/RUNG-2-MAP.md:19` names *"the register
root (TRESOR-style, derive-not-store)"* as a rung-2 guarantee, and `E42` holds
critical sections and register-root custody. ⚑ Corrected 2026-10-01 by the
key-custody `goal-open` run: this read "at PAPER", which is `E42`'s
reference-class column. `docs/elements/catalog.md:172` files `E42` built, its
supervisor reached only from fixtures, and `docs/definitions/status-ledger.md:210`
holds register-root custody at DESIGNED. A18 brings a bridged form of it forward
to rung 1, against `docs/definitions/trust-boundary.md:127-129`, which says rung 1
has no register custody.

**One spec, two implementations.** This follows the global rule that
modularity is conformance. It keeps the C piece from being a stand-in for
something deferred, because the spec is written once and complete, and each
implementation is a full implementation of it.

| piece | what it is | when |
|---|---|---|
| RR-spec | the register root's obligations: the first key and the permutation state in registers only, an atomic section with interrupts off around every use, immediate overwrite, the operations it offers (load from factor answers, seal, view, derive, shred) and what each guarantees. Written from A17 and `E42` | first, and complete before either implementation |
| RR-C | a Linux kernel module in C on x86-64, implementing RR-spec: `DR0` to `DR3` for the key, vector registers for the state, a section with preemption and interrupts disabled | rung 1, before chirality runs as its own OS |
| the bridge | each RR operation as its own typed crossing, in the per-request-family form `E99` settled for `ioctl`, with the module as a named category B hole | with RR-C |
| RR-native | chirality's own kernel implementing RR-spec on metal, after which RR-C retires | rung 2 |
| the conformance gate | one differential gate run against both implementations: every RR operation's output equal to the permutation module's (`crypto-primitives/K2`, `K15`) on the same inputs | with each implementation |

**What RR-C cannot do under Linux.** Linux uses the debug registers itself for
hardware breakpoints, ptrace and perf. TRESOR patched the kernel to keep them
from being read, and a module alone may not. Any code at ring 0, X9 included,
can still read them. RR-C converts cold boot, DMA, swap and dumps, and leaves
ring 0. Both are unpinned.

**⚑ A tension to settle.** `.planning/RUNG-2-MAP.md` puts *"master secret
established in registers at boot"* on the boot path, and A8 rules out a root.
Read against A8, the register root holds the first key of one unlock at a time
and holds no master secret.

## A first device: the Sige7, assessed

The Sige7 is ArmSoM's board on the Rockchip RK3588. Every claim below is from
memory and unpinned.

| question | assessment |
|---|---|
| does chirality run on it | not yet. The only backend is x86-64 (`lib/lowering/x64/`). An aarch64 `Mach` instance is the wide gap, and the `Mach` seam is where it plugs in |
| the register root | ARM has no `DR0` to `DR3`. Its candidates are the debug breakpoint and watchpoint value registers, or a secure world through TrustZone at a higher exception level. RR-spec is written so either can implement it |
| openness | RK3588 boot needs a closed DRAM-training blob, and parts of the trusted firmware are vendor-supplied. That sits below the fully open ideal G4 sets |
| IOMMU | the RK3588 carries IOMMUs for its devices, which the prevention half of A17's DMA table needs |
| fit as a first target | good on memory, IOMMU and availability. Short on openness. A RISC-V board is the openness-leaning alternative, and it has its own backend gap |
