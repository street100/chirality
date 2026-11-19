---
node: decision-capability-model
layer: decision
related: [records/author-calls, banks/capability, decisions/decision-split-checker, decisions/decision-grade-factors, decisions/decision-graded-kernel, decisions/decision-brokers, decisions/decision-ceremony, arcs/enforcement-arc, arcs/syscall-custody-arc, arcs/unknown-program-arc, arcs/shrednet-arc, arcs/scriba-arc]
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
   authority per call for checked code. seL4 mediates every call at run time
   because it cannot see inside the code it runs. Chirality checks the code,
   so its kernel is the judgment.
2. **The component that owns a resource mints its capabilities.** shrednet
   mints route and socket capabilities, scriba canvas and document
   capabilities, and the spawn and runtime component the process rights
   (observe, signal, spawn; `enforcement/N87`). Each kind is a type that
   module owns. A holder narrows one by a facet that grants less. A capability
   minted revocable can be revoked by its minter. A capability that leaves the
   process becomes a cryptographic token.
3. **The user model grants them** (`records/author-calls.md:735`, `:614`), and
   the grade semiring carries the grant (`enforcement/N56`, `records/author-calls.md:603`).
4. **The capability and user model is a second, independent judgment**, under
   `PRINCIPLES.md` §5. These are the model's own engines (the user model, the
   mint registry, the witness recorder), cross-checked against the core. They
   are not the independent-judgment quorum, a second proof core in a different
   formulation (`independent-judgment/J2` to `J4`), which the author postponed. It reads the grants, the mints, and run-time witnesses
   of what was exercised. It never reads the types, so it cannot agree with
   the judgment core for the core's reasons. The two are required to agree.
   Each class of disagreement is named and gated: a reach the user never
   granted is refused; a grant never used is an over-grant; a witness on a
   grade-0 right is a checker defect or code below the judgment; an exercised
   capability its owner never minted is a forgery or a leak.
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

## Precedent, unpinned

Microsoft's Singularity (processes isolated by type safety), object-capability
languages (E, Joe-E), seL4's run-time mediation, the caretaker pattern for
revocation (Redell), and N-version programming's correlated faults (Knight and
Leveson, 1986). Owed to a `research` run.
