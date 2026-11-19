---
node: decision-capability-model
layer: decision
related: [records/author-calls, records/findings, banks/capability, decisions/decision-split-checker, decisions/decision-grade-factors, decisions/decision-graded-kernel, decisions/decision-brokers, decisions/decision-ceremony, arcs/enforcement-arc, arcs/syscall-custody-arc, arcs/unknown-program-arc, arcs/shrednet-arc, arcs/scriba-arc]
status: settled
updated: 2026-11-19
---

# Decision: capabilities are types, minted by the components that own the resource, and the capability and user model is a second judgment

Stated with the author in session, 2026-11-18 and 2026-11-19. The session
proposed a restatement and the author confirmed it ("ok cool"). The author's
words that produced it, verbatim:

- *"Oh shit wait we need capability and user model in phase 1 we're dumb as shit lol"*
- *"we should have a model that cuts out a lot of what a capability model has to do in a normal scenario and we probably need to think more about making program level able to fit how primitive capabilities work. Like, correct me if im wrong but i think that a lot of what things like sel4 uses for capabilities plugged into everything are already structural? so we should make it so that things like shrednet and scriba have means of providing capabilities under that model because that would be the relevant attack layer? ... Basically we forgot to apply the thinking we applied to types..."*
- *"just to confirm the capability and user models would be effective layers for a 2nd type of programmatic judgement as well as a 2nd way to manage? like if the judgement core that manages security at the primitive level that is blind to some things, and this thing that is blind to different things agree, we probably end up more accurate, and if we dont we have more axis to figure out whats wrong and improve"*

## The model

1. **A capability is a type.** For code the judgment checked, unforgeability,
   confinement and the absence of ambient authority are structural: the
   capability is a typed value with no untyped level to forge it at
   ([[banks/capability]] "the TYPE is the authority"). No kernel table checks
   authority per call for checked code. seL4 keeps capabilities in kernel
   memory and checks every invocation (`SEL4MAN:564-565`, `SEL4WP:1046-1049`).
   This tree reads that as a kernel that cannot see inside the code it runs.
   Chirality checks the code, so its kernel is the judgment. The structure
   reaches as far as the judgment does: the lowering and the hand library sit
   below it as trusted code, as Singularity's compiler and unsafe collector
   sat below its type system (`SINGOSR07:1467-1469`, `:1526`), and what the
   judgment does not cover is item 5's boundary.
   ⚑ *2026-11-19: the item gave "it cannot see inside the code it runs" as
   seL4's reason. Neither seL4 pin states a reason for run-time mediation
   ([[records/findings]] FD-221 §3); the reason is this tree's inference.*
2. **The component that owns a resource mints its capabilities.** shrednet
   mints route and socket capabilities, scriba canvas and document
   capabilities, and the spawn and runtime component the process rights
   (observe, signal, spawn; `enforcement/N87`). Each kind is a type that
   module owns. A holder narrows one by a facet that grants less. A capability
   minted revocable can be revoked by its minter. A capability that leaves the
   process becomes a cryptographic token.
   A capability passed as a plain value gives its holder "unconditional, full,
   and perpetual access" (`MILLERRC:2766-2767`), so revocability is built in at
   the mint: the holder gets a forwarder whose cut the minter's revoker holds
   (`enforcement/N89`). Three conditions bind that forwarder.
   - **It is a membrane.** Every capability a crossing through it returns is
     wrapped under the same revoker (`MILLERRC:2829-2833`, `:2903-2906`). A
     forwarder over the target alone holds only while the target never hands
     out itself or another capability, and this tree's crossings do:
     `sock-accept` answers a new `Sock` beside its listener
     (`lib/ports/sock.port:33-34`, `:70`), so a forwarder over a listener
     leaves every accepted connection live after the cut.
   - **The holder cannot reach past it.** The forwarder's type keeps its
     constructors in the minter's module (`enforcement/N54`, open), and the
     target inside it is linear, so no holder copies the capability out of the
     chain, which is how Redell's indirection lost revocation
     (`REDELL74:3580-3581`). Each facet narrowed from a revocable capability
     is then built over its forwarder, so the forwarder graph is the
     derivation record, and no kernel keeps one of seL4's kind
     (`SEL4MAN:772-773`, `:783`).
   - **Only revocable capabilities pay.** Each use costs one forwarded call
     (`REDELL74:2643`), paid in the minter's typed forwarder. Item 1's absence
     of a per-call kernel table stands.
3. **The user model grants them** (`records/author-calls.md:735`, `:614`), and
   the grade semiring carries the grant (`enforcement/N56`, `records/author-calls.md:603`).
4. **The capability and user model is a second, independent judgment**, under
   `PRINCIPLES.md` §5. These are the model's own engines (the user model, the
   mint registry, the witness recorder), cross-checked against the core. They
   are not the independent-judgment quorum, a second proof core in a different
   formulation (`independent-judgment/J2` to `J4`), which the author postponed. It reads the grants, the mints, and run-time witnesses
   of what was exercised. It never reads the types, so its derivation shares
   nothing with the core's. Its inputs are shared: the mints are item 2's
   types and the grants are item 3's grades, which the core reads too. The
   two are required to agree.
   Each class of disagreement is named and gated: a reach the user never
   granted is refused; a grant never used is an over-grant; a witness on a
   grade-0 right is a checker defect or code below the judgment; an exercised
   capability its owner never minted is a forgery or a leak.
   Three conditions bound what agreement is worth.
   - **Independence is measured.** Separately built versions were measured
     failing together far beyond independence, about half of all faults
     shared (`KL86NVER:749-751`, `:1011-1012`). Agreement counts as evidence
     only as far as the two judgments' coincident failures are measured, by
     mutants each half must catch. Separate construction does not establish
     it.
   - **A shared input passes both.** A wrong grant or a wrong mint
     declaration reaches both halves, in the place where Knight and Leveson's
     shared problem sat (`KL86NVER:1014-1016`), and the two agree on it.
     Comparison finds only what the halves read differently.
   - **The model's half is a permission analysis.** A witness binds the use,
     the capability kind, the principal and the holder that exercised it
     (`.planning/CAPABILITY-USER-MODEL.md:185`, `:272-282`). Authority a
     holder carries for another, by acting on its requests, shows as the
     holder's own granted exercise (`MILLERRC:2840-2843`, `:2852-2854`), so
     the first and fourth classes do not fire for it. FD-71 finds the same
     reach untouched by a language that holds possession as a linear type, so
     the core's types miss it as well, and the blind spot is shared. Which
     engine comes to see forwarded authority is `enforcement/N88`'s to settle.
   ⚑ *2026-11-19: the item read "it cannot agree with the judgment core for
   the core's reasons" and claimed independence by construction. FD-221
   measured the precedent against it: independence holds of the derivation,
   the inputs are shared, and its degree is a measurement.*
5. **Run-time enforcement stays at the unchecked boundary**: unknown programs
   (`records/author-calls.md:758`), category B code, the hand library, and
   whatever runs below the trusted drop. On rung 1 that is seccomp (`SC3`),
   Landlock and `no_new_privs` (`SC9`), and the seal (`lowering-and-emit/LE58`).
   On rung 2 it is chirality's own kernel, in phase 2.

## Where it sits

Phase 1, step 1, the gates and assurance features (`.planning/DISPATCH-QUEUE.md`,
the phase-1 order). Phase 2 builds the native kernel that enforces item 5 on
metal.

## What it changes

- `enforcement/N87` (process rights) reads as rights minted by the spawn and
  runtime component, with the Linux seal as the floor at the unchecked boundary.
- Rows owed and opened 2026-11-19: the second judgment and its witnesses
  (`enforcement/N88`), the revocable capability primitive (`enforcement/N89`),
  the admission ceremony that forces unchecked code toward checked and secures
  its unchecked time (`unknown-program/UP25`), and the mints in
  `shrednet/SN48` and `scriba/S17`.

## Precedent

⚑ *2026-11-19: this section was "Precedent, unpinned" and named five
precedents owed to a `research` run. [[records/findings]] FD-221 pins them.*

| item | precedent | bears | pin |
|---|---|---|---|
| 1 | Singularity: processes isolated by type and memory safety, no MMU | supports, with run-time bounds checks kept (under 5%) and a trusted compiler and unsafe collector below the types | `SINGOSR07:199-201`, `:1300-1301`, `:1467-1469`, `:518`, `:1526` |
| 1 | Joe-E: an ocap language is sound only over memory safety, with no ambient authority; an untamed library primitive is its weak point, and E's taming database leaked | supports; its Figure 4 is the list of what the language must forbid | `JOEE10:443`, `:595`, `:510-545`, `:657`, `:660` |
| 1, 5 | seL4: capabilities kept by the kernel, every invocation checked | the contrast item 1 draws, and rung 2's kernel; no stated reason | `SEL4MAN:559-565`, `SEL4WP:1046-1049` |
| 2 | seL4 Mint narrows and never widens; Singularity's owning SIP enforces access to its resource | supports owner minting and narrowing facets | `SEL4MAN:575`, `SINGOSR07:877-878` |
| 2 | Redell's caretaker; Miller's caretaker and membrane | revocation needs a forwarder, a membrane once the target can hand itself out, one extra call per use; chains lose revocation | `REDELL74:2643`, `:3217-3221`, `:3580-3581`, `MILLERRC:2766-2767`, `:2829-2833`, `:2903-2906` |
| 3 | Singularity: users are roles over applications, the owning component decides | partial; no source carries grants in a grade semiring | `SINGOSR07:840`, `:877-878` |
| 4 | Knight and Leveson 1986 and their reply | disagreement finds faults; agreement is evidence only to the measured degree of independence | `KL86NVER:749-751`, `:1006-1007`, `:1011-1016`, `KL90REPLY:52-53`, `:65` |
| 4 | Miller: permission against authority analysis | a grants-and-witnesses judgment misses forwarded authority | `MILLERRC:2840-2843`, `:2852-2854` |
| 5 | Singularity's aim that only unsafe programs pay hardware isolation, left unbuilt; Joe-E leaves compute outside the model | supports the boundary; compute falls to `records/author-calls.md:758`'s fuel | `SINGOSR07:1261-1264`, `:1335`, `JOEE10:456` |

Earlier rows agree on revocation: FD-65 finds it a run-time forwarder in every
surveyed source and in no static grade system, and FD-71 finds it a run-time
search or a forwarder in nine capability models. Not read, so owed: Eckhardt
and Lee 1985 and the counter-experiments Knight and Leveson's reply answers
(`KL90REPLY:78`), Singularity's "Sealing OS Processes" and Aiken et al.'s
isolation study, and any measure of independence between two judgments that
differ in input.
