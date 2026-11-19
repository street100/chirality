---
node: banks/profile
layer: bank
tier: depth
related: [decision-profiles, glossary, vocabulary, joining-law, modules-core, category-typed, totality, memory-model, open-edges, status-ledger, banks/module, banks/runtime]
status: draft
updated: 2026-11-19
---

# Bank: profile

> **What a bank is.** This is the depth tier under the thin relational notes in
> `docs/`. It holds the *full refraction* of one concept — how a thing that is a
> single monolith in a conventional language is, in chirality, a **sum of shards**
> living in principled homes, most of them already built. Thin notes link *into*
> here. If you came here about to say "chirality is missing a config/manifest/DI
> system," read §4 first: the feature you are reaching for is almost certainly
> already refracted across homes you have not connected.

---

## 1. The concept in chirality

**A profile is a named set of modules required to achieve a target, rendered over
a fixed port set.** (glossary; [[decision-profiles]].) It is a **typed conformance
contract that stages a [[banks/runtime]]** — not a knob-set that configures one.

Sharpened, a profile is exactly four things bound together:

1. a **name**;
2. a **manifest** — the set of modules it composes (in the scaffold: the `import`
   lines above the declaration) plus the connectors that string them
   ([[joining-law]]);
3. a **frozen port set** — the finite list of typed crossings the composite may
   use, *and nothing else*; and
4. a **target** — a *requirement type* the staged runtime's composite type must
   **satisfy by subtyping**.

Optionally it carries a **memory-discipline** clause (`(memory linear)` /
`(memory region)`) and a **`(total)`** clause. Its validity is a *type-checking
question*, taken by the front end while the source is read: `chirality check FILE`
(`bin/chirality:166`) compiles and discards the ELF, and the profile judgments run
on that path.

**What it IS:**

- a **typed object**, valid for exactly the targets whose requirement type its
  composite satisfies (`decision-profiles` §"Consequence: profiles are testable");
- **additive toward a target**, never subtractive from a maximal language — there
  is no "full chirality" you strip down; `chirality-bare` is *the minimal module set that
  is a verified substrate*, which happens to be small (`decision-profiles` §"The
  decision");
- a **conformance check reusing three existing checks** — connectors preserve,
  every module routes through a port, and the composite subtypes the requirement.

**What it IS NOT:**

- **NOT a build config / `#ifdef` feature-flag set.** A flag *toggles code paths*
  in one artifact; a profile *selects modules* and never adds or removes a port.
  Where a permissive profile "allows" what a strict one forbids (e.g.
  partiality), that permission is *still a port in the type* — flipped from loud
  opt-in to quiet default. The cost gradient's zero point moves; **the port set
  does not** (`decision-profiles` §"Why this resolves it").
- **NOT a linker script / dependency manifest.** A dependency manifest lists
  *artifacts to fetch and order*; it carries no type and proves nothing. A
  profile's manifest is *typed* — its composite has a type, and conformance is a
  judgment against a spec, not a resolution of version constraints.
- **NOT a DI-container / service-wiring config.** DI wiring is runtime lookup by
  name/interface with no static guarantee that the graph is complete or safe. A
  profile's "wiring" is the **connectors** ([[joining-law]]), each of which
  *preserves an invariant*; the completeness question ("does this compose to the
  target?") is discharged at check time by subtyping, not deferred to a runtime
  resolver.

The one-line refutation of all three: **a profile conforms to a frozen port set
rather than configuring it away** (P3, P5; `decision-profiles` §"Principle
basis"). Configuration mutates the substrate; conformance is measured against it.

---

## 2. The refraction — the shards

A profile is not one mechanism. It is a *sum* of shards, each already homed:

### Shard A — the manifest (module set + connectors)
**What:** the roster of modules the profile composes, plus the typed connectors
that string them toward the target. The splitting law gives the alphabet, the
joining law the grammar (`decision-profiles` §"A profile is modules plus
connectors").
**Home:** [[banks/module]] (the modules), [[joining-law]] (bridge / lowering /
staging / port-composition — the four connectors). The manifest is the *set-of*;
the elements live in the module bank.
**Build-state:** CONFORMS. The manifest is the `import` lines
above the `(profile …)` form; the composite is the loaded globals, `sig-globals`
at `lib/typing/kernel.chiral:252`. Rosters "held loosely, derived
not asserted" (`decision-profiles`). Evidence:
`prog/demo/profile-tomodachi.chiral:30`.

### Shard B — the frozen port set
**What:** the finite, profile-invariant set of typed crossings the composite may
use — *the governance surface*. A profile *selects which of the frozen crossings
are in scope*; it never mints or removes a port.
**Home:** the `(ports …)` clause + P3 (the port set is closed; [[category-typed]],
[[vocabulary]] "port"). This is the capability/containment shard — see cross-cut
§3.
**Build-state:** both halves are built, and both run under `chirality check`. The
declaration half: `mf-check-ports` (`lib/surface/parse.chiral:1012`) rejects any
listed name that is **not a declared extern** (`mf-port-unknown`) and any name that
is **pure** (`mf-port-pure`). ⚑ The use-site half, built 2026-11-18 as `E261`
(`syscall-custody/SC6`, `SC7`): `port-gate` (`lib/typing/port-gate.chiral:114`),
called in `front-load` after `tot-gate` (`lib/lowering/compile-front.chiral:527`),
walks every def body the loader stored and refuses a def naming a crossing that
some profile's own port list lacks, naming the def, the crossing and that profile.
H8 stays the floor at emit: `manifest-offender` (`lib/lowering/compile-emit.chiral:332`)
compares per-crossing entry labels (`h8-key`, `:276`), so crossings sharing a wrapper
are told apart. Evidence: `prog/demo/profile-tomodachi.chiral:28-29` omits `time-mono`;
Phase 4 (`tools/test/profile-target.sh:126-146`) refuses PRB-135's three wrapper aliases
at check. The ledger row is GATED, UNPROVEN (`docs/definitions/status-ledger.md:223`).

### Shard C — the target as a requirement type
**What:** the target ("be an OS substrate," "host the broker," "be the
tomodachi") stated as a **typed spec**: the ports it must offer, the effects it
must support, the guarantees it must provide — expressed as a list of
`(require name ty)` rows.
**Home:** the `(target …)` top-form; the `types`/`effects` modules of
[[modules-core]] supply the types the rows are written in.
**Build-state:** CONFORMS (the slice of G9 that is parsed and judged).
`handle-target` (`lib/surface/parse.chiral:938`) with `mf-req` (`:888`) elaborates
each requirement's type in the empty local scope and refuses it unless it infers
to a universe (`mf-req-not-type`), so a target is a *well-typed* spec, not prose.
Evidence: `prog/demo/profile-tomodachi.chiral:15`'s `(target tomodachi (require main …)
(require draw (-> (0 n I64) (=> (1 p (Pool n)) Mood (Pool n)))) …)` — note the
requirement is a **dependent, linear, effectful** arrow: the spec can demand a
memory bound (`(Pool n)`) and a linearity (`1 p`) as *part of the type*.

### Shard D — conformance = the subtyping check
**What:** "the profile fits the target iff its composite type **satisfies** the
requirement type: at least those ports, at least those effects, the demanded
guarantees." Satisfaction is a **subtyping relation in the existing type system**
— which is why validity is checkable, not a slogan (`decision-profiles`
§"Conformance").
**Home:** the checker's `subtype` relation (`lib/typing/kernel.chiral:1026`).
Conformance is *not a
new analysis* — it is three reused checks (preserving connectors, port-routing,
subtyping). See cross-cut §3.
**Build-state:** ⚑ **the conformance check has no live referent, recorded
2026-09-04.** The mechanism it would reuse is real: `subtype`
(`lib/typing/kernel.chiral:1026`) is IMPLEMENTED, and a target's rows are parsed and
judged into the Sig by `handle-target` (`lib/surface/parse.chiral:938`). What is
missing is the step between them. The oracle's `_target_rows`, which looked each
requirement's provider up and called subtype on it, went with the Python and
nothing in `lib/` decides that a composite satisfies its target's rows. So the
row is mechanism IMPLEMENTED and application ABSENT, the same shape
[[banks/capability]] Shard C carries for grant-narrowing. Evidence:
`prog/demo/profile-headless.chiral` is a *second*
runtime — different port set, same behavior modules — declared against a distinct
target, and nothing checks that it meets it.

### Shard E — the memory-discipline clause
**What:** the optional `(memory linear)` / `(memory region)` clause naming the
composite's allocation discipline over the same `(Pool n)` substrate.
**Home:** the memory-discipline modules (`lib/memory/mem-linear.chiral`,
`lib/memory/mem-region.chiral`; [[memory-model]]). Discipline is a *profile choice*
because space is a port (P3).
**Build-state:** ⚑ corrected 2026-11-18: the clause is parsed, judged and pinned, and it selects
nothing. `mf-memory-of` (`lib/surface/parse.chiral:1044`) admits `linear` and `region` and refuses
anything else with `mf-memory-unknown`; Phase 4 pins the accepts and the refusal
(`tools/test/profile-target.sh:80-92`, `:182-183`). `memory-discipline/M5`'s probes Q1 to Q5
(`docs/arcs/parts/memory-discipline-M5.md:71-81`) emit the same bytes under either word, no clause and no profile. The
ledger row is SEEDED (`docs/definitions/status-ledger.md:248`): neither module has an importer on a shipping path, and `E22` and `E41` read `design`.
Settled 2026-11-18 and unbuilt: [[decisions/decision-memory-clause-words]] retires both words, the
clause naming the value heap's allocator (`growing`, `fixed`) under `E85`, whose build rewrites this
shard; [[decisions/decision-mem-region-retired]] retires `mem-region`. Evidence: `prog/demo/profile-tomodachi.chiral:38`.

### Shard F — the `(total)` clause
**What:** a flag demanding the composite be **a sub-category where every morphism
is total** — the `chirality-verify` requirement type.
**Home:** the totality modality ([[totality]]); the `(total)` clause is its one enforcement
handle, the oracle's `sig.require_total` being CUT (`docs/definitions/totality.md:139-141`).
**Build-state:** EXTEND (E11). ⚑ corrected 2026-11-18. Two pillars refuse at every
load with no profile clause: strict positivity (`E7`, built by `checker-core/CK14`)
and case coverage (`non-exhaustive case`). Termination is classified and refused
only where a profile carries `(total)`; the global flip stays gated on E47 sized types (E50 is built). No per-def ledger is kept.
`mf-has-total` (`lib/surface/parse.chiral:1061`) reads `(total)` as a bare flag
onto the profile record, and `tot-gate` (`lib/typing/totality-check.chiral:153`)
is the gate, called from `front-load` at `lib/lowering/compile-front.chiral:524`;
a source declaring no `(total)` profile pays nothing (`:502-503`). Phase 4 refuses an unproven def under the clause (`tools/test/profile-target.sh:108`), its mutant `total-clause-dead` (`:298`). Evidence:
`prog/demo/verify-total.chiral` — adding an unguarded `spin` loop turns the gate
against the source. ⚑ That demo's own header, measured 2026-09-04, still invokes
the cut oracle by module and names a subcommand the CLI does not have; the repoint
is an edit to `prog/` and is left to the owner of that tree.

### Shard G — the driver that runs the judgment
**What:** the command that renders all of the above into a pass/fail answer per
profile and per target.
**Home:** the CLI entrypoint (E2), `bin/chirality`.
**Build-state:** ⚑ **partly present, corrected 2026-09-04.** There is no
`chirality verify`: `bin/chirality` dispatches `compile`, `run`, `check` and
`test` (`:217-220`) and has never had a `verify` arm. What survives of this shard
is `chirality check FILE` (`:166`), which compiles and discards the ELF, so every
judgment the front end takes while reading a profile runs on that path: the port
list, the discipline, the target rows, the `(total)` gate and, since `E261`, the port gate.
What does not survive is the *report*, a per-profile and per-target pass/fail
rendering, and the use-site check of Shard D. The *testability* consequence
(`decision-profiles` §"Consequence: profiles are testable") is real for the
declaration half and the port set's use site, and absent for target conformance.

---

## 3. Cross-cuts — where a shard of "profile" IS another concept's shard

This is the highest-value section: the places where "you need a profile feature"
is really "that already lives in another home."

- **profile ↔ [[banks/module]] — a profile IS a set of them.** Shard A is not a
  new container type; it is *the set-of over modules*. Everything about
  individuation-by-type, versioning, replacement lives in the module bank; the
  profile only *names a roster*. Do not re-document module semantics here.

- **profile ↔ [[banks/runtime]] — a profile STAGES one.** This is the load-bearing
  cross-cut. "The composite type is *the type of the runtime the profile stages*"
  (`decision-profiles` §"Composite type"): a profile selects modules + connectors,
  **staging assembles them into a runtime**, a runtime is a process, a process is
  its type. So **"the system changes as configured" is not a profile feature — it
  is the runtime being staged differently**. `prog/demo/profile-headless.chiral` vs
  `prog/demo/profile-tomodachi.chiral` are *two runtimes from one module base* — that
  IS "configurable profiles" at this scale. The dynamic/lifecycle story belongs to
  [[banks/runtime]]; the profile is the *static contract* that says which runtime
  is legal.

- **conformance-as-subtyping ↔ the checker's subtype relation (Shard D).** There
  is **no profile-validation engine**. Conformance is meant to reuse `subtype`
  (`lib/typing/kernel.chiral:1026`) verbatim, and the call site that would do it is
  absent (Shard D). Any request for "a profile matcher / compatibility
  resolver" is answered by the *type system's existing subtyping* — the same
  relation that does universe cumulativity. If subtyping gets richer (grant
  narrowing; effect rows, which `subtype` reads since `E39`), conformance gets richer *for free*.

- **frozen-port-set ↔ capability / containment (Shard B).** The `(ports …)` clause
  is a **capability manifest**: authority is the set of ports you hold
  ([[vocabulary]] "capability"). Freezing the set is P3 governance applied to a
  whole runtime; omitting `time-mono` from the tomodachi profile is *capability
  attenuation expressed as a profile*. The confinement half doubles up:
  behavior-pack requirements are *pure arrows*, so "a conforming pack cannot
  perform a port operation" (`prog/demo/profile-tomodachi.chiral`) — the requirement
  type and the port set jointly confine.

- **`(total)` clause ↔ the totality modality (Shard F).** The clause does not
  *implement* totality; it *demands* the totality property the [[totality]] pillars
  already decide. The profile is a **customer of the totality checker**, exactly as
  revocation is a customer of the alarm system. `chirality-verify` is "the first
  concrete requirement type" written under the conformance mechanism
  ([[open-edges]] edge 18).

- **memory-discipline clause ↔ [[memory-model]] (Shard E).** The `(memory …)`
  choice is a *profile-level selection among discipline modules*; the disciplines
  themselves (linear bounds-checking, region cursors) are owned by the memory
  bank. Space-as-a-port (P3) is what makes discipline a profile choice at all.

---

## 4. Native → chirality translation (the anti-misfire table)

| Conventional monolith | The MISFIRE | The correction (built shards + genuinely-new residue) |
|---|---|---|
| **Build config / feature flags** (`#ifdef`, Cargo features, `-D`) | "chirality needs a feature-flag / build-variant system to configure builds." | **Already refracted.** Variants = *additive module selection* (Shard A) over an **invariant** port set (Shard B); a "flag" that grants a capability is *a port in the type* (`decision-profiles`). No flag system to build — the composite's type IS the variant. New residue: none. |
| **Dependency manifest / lockfile** (`package.json`, `Cargo.lock`) | "chirality needs a manifest + resolver to declare and pin deps." | **Already refracted.** The manifest is the module roster (Shard A); "does it fit together" is not version-resolution but **subtyping against the target** (Shard D, whose call site is unbuilt). New residue: none for the *typed* question. (Fetch/version pinning is out of the language's scope by design.) |
| **DI container / service wiring** (Spring, Guice) | "chirality needs a DI container to wire modules and inject implementations." | **Already refracted.** Wiring = the four **connectors** ([[joining-law]]), each preserving an invariant; "graph complete & safe" is discharged by conformance subtyping (Shard D, its call site unbuilt), not a runtime resolver. New residue: none — the resolver is a compile-time type check. |
| **Runtime/OS image spec** ("this is an OS build", "this is firmware") | "chirality needs a target-triple / image-builder for OS vs app vs firmware." | **Mostly refracted.** Each target is a **requirement type** (Shard C); "be an OS substrate / firmware" is a spec the composite subtypes. `chirality-bare` = minimal conforming module set, not app-minus-features. New residue: the **whole-assembly** requirement types (non-interference, tier-weight compositionality) — see §5. |
| **Conformance / cert test suite** ("does this runtime meet the spec?") | "chirality needs a conformance test harness." | **Refracted into type-checking.** The front end runs the *judgment*, not tests, and `chirality check FILE` is the command that runs it (`decision-profiles` §"Consequence"). Show-your-work, not a test-pass. New residue: only the properties that are *not compositional* need a dedicated global argument (§5). |

---

## 5. What's genuinely new / unbuilt (honest residue only)

The refraction is real, but not everything is done. Preserving the gradient:

- **Target conformance (Shard D): unbuilt.** A target's rows are parsed and
  judged as types, and nothing decides that a composite satisfies them. A
  structural demand ("offers port X") would be plain subtyping at the seam once
  the call site exists; today no profile is checked against its target.

- **Whole-assembly conformance (E44 / edge 18): shape settled, catalogue open.**
  A *whole-assembly* property (every morphism total for `chirality-verify`,
  **non-interference across the composite**, tier-weight compositionality) is
  subtyping-checkable *only if each module preserves it so the composite does*.
  `decision-profiles` §"Whole-assembly conformance: three classes" settled the
  shape 2026-07-27 (D4): signature-compositional properties go by subtyping at the
  seam, node-local ones at single-node stage time (the `(total)` clause is this
  class), and the rest are named gaps. What stays open is the per-property
  catalogue, which property lands in which class (`records/conformance-map.md:172`
  still reads DECISION; [[open-edges]] edge 18). **Tier-weight specifically
  was shaped 2026-07-25** (edge 18 edge-walk): it is *not* a fourth mechanism but
  lands inside the D4 three-class shape by leg: **containment** class 1 (the tier
  of the composite's effective port set, meet-composed by port-set subtyping, a
  narrowing wrapper *lifts* it); **independence** class 2 for the disjointness
  relation (checked node-local at the guarded combine) with the per-member tag
  class 1 at the seam; **verdict** rides independence. So the tier-weight part of
  this residue narrows to the per-axis tier *arithmetic* and the lifted-containment
  rule. What runs today is named crossings (`port-gate` at check, H8 at emit) and
  the `(total)` clause, which is the map row's "Named-crossings + (total) clause
  only". So a profile today is checked on its port set and on per-def termination
  under `(total)`, its target rows are judged as types only, and cross-composite
  non-interference and tier-weight are not covered.

- **`(total)` enforcement default: EXTEND, gated (E11 on E47).** The clause
  *works on demand*; flipping enforcement global-default-ON is deferred until sized
  types (E47) prove enough measures not to regress real code. Mutual and
  lexicographic termination (E50) is built.

- **The memory clause selects nothing (Shard E).** Both words emit the bytes no
  clause emits, and the modules they name are SEEDED. The settled direction, the
  clause naming the heap's allocator under `E85` and `mem-region` retired, is
  unbuilt.

- **The per-profile report (Shard G).** `chirality check` runs every judgment and
  renders no per-profile, per-target pass/fail.

- **A placement clause, minted as `E360` and unbuilt.** `lowering-and-emit/LE58`,
  re-audited and minted 2026-11-19 folding `LE66`, designs
  `(placement (secrets registers|memory) (observer sealed|open))`, where `sealed`
  alone may carry `(admit namespace-owner starting-party)`, one or both atoms, each
  naming a position and never an identity (`docs/arcs/parts/lowering-and-emit-LE58.md`
  §5a). It is judged at emit over the closed image (§5b). Several profiles meet at
  the strongest value per axis, and between `sealed` values the meet keeps only the
  admissions every one of them states, so a composing library cannot widen what the
  program's own profile admits. An axis no profile states takes `sealed` with no
  admission when the image holds a secret, and nothing when it holds none. Under the
  canonical requirement the seal refuses a non-initial user namespace
  (`records/author-calls.md:789`, settled by
  `docs/decisions/decision-seal-user-namespace.md` §6), and a sealed image is entered
  only through a root-installed set-group-id launcher, step 0 refusing an image the
  kernel entered dumpable (`:790`, ruled (f) with (g),
  `docs/decisions/decision-seal-entry-window.md` §8). `namespace-owner` admits the
  owner of the namespace the image runs in; `starting-party` admits the party that
  starts it, and so a readable install. Each admission, `memory` and `open` is a
  declaration, the loud opt-in of `decision-profiles` §"Why this resolves it": the
  permission stays in the type. `E360` reads `design` (`docs/elements/ledger.md:613`),
  `Profile` holds no placement field (`lib/typing/kernel.chiral:69-70`), and the
  parser refuses `placement` as an unknown profile clause (`mf-clause-unknown`,
  raised in `mf-check-clauses` at `lib/surface/parse.chiral:977`). It becomes a
  shard here once it builds.

- **The stage 2 stance on unknown programs, minted as `E359` and unbuilt.**
  `unknown-program/UP25`, re-audited and minted 2026-11-19, configures an admitted
  unchecked program's reach by profile (`docs/arcs/parts/unknown-program-UP25.md`
  §5a to §5e). `records/author-calls.md:797`, ruled: on the canonical profile stage 2
  runs the battery alone. Another profile admits use runs in stage 2 only while the
  run cell holds an early-use grant, minted by the `early-use` ceremony or by a guard
  the profile names over the battery record. Neither constructor takes a profile
  setting, so a bare flag admits nothing, and the canonical profile names no holder
  for either (UP25 §5a). On every profile stage 2 keeps the floor: no secret, process
  rights at grade 0, each output verified at the port and marked unvetted. The
  profile also names who may invoke `admit`, the effect kinds the ceremony may name
  into the floor, the term's limits and the answer to a broken record (§5b to §5e).
  ⚑ The guard is a predicate in the profile's composite type checked by conformance
  at load (UP25 §5a, `docs/decisions/decision-profiles.md:79-82`). That is Shard D's
  absent step, so the guard waits on target conformance, as `key-custody/KC82`'s ask
  floors do (`docs/arcs/parts/key-custody-KC82.md:226`). `E359` reads `design`
  (`docs/elements/ledger.md:612`), and `Profile` holds none of these fields.

- **Sequencing note (settled, not a gap):** conformance needs "at least that much
  subtyping machinery": [[modules-core]] deferred the subtype feature to a later
  slice, now IMPLEMENTED (status-ledger). This is an ordering constraint that has
  been discharged, recorded so no one re-files it as missing.

Shards A, B and C are built, and so is F's `(total)` gate; the residue is the list
above. **Do not name a phantom "profile system," "flag engine," or "conformance
harness": those are the refraction, already homed.**

---

## 6. Relational anchors — thin notes that should link INTO this bank

- [[decision-profiles]] — the settled decision; the canonical thin note. Its
  "Consequence: profiles are testable" and "The conformance mechanism" sections
  are *summaries of* Shards C/D/G here.
- [[glossary]] / [[vocabulary]] — "profile," "requirement type," "conformance"
  entries point here for depth.
- [[joining-law]] — the connectors (Shard A grammar).
- [[modules-core]] — `syntax` module ("surface forms and profile rendering"),
  `types`/`effects` (requirement-type vocabulary), the subtype-sequencing note.
- [[category-typed]] — the frozen port set / P3 (Shard B).
- [[totality]] — the `(total)` clause customer (Shard F).
- [[memory-model]] — the memory-discipline clause (Shard E).
- [[open-edges]] — edge 18 (whole-assembly conformance) and the G9 resolution.
- [[status-ledger]] — build-state rungs for the frozen-port-set / totality rows.
- [[banks/module]], [[banks/runtime]] — the two sibling banks the biggest
  cross-cuts point to (§3): a profile is a *set of modules* and *stages a runtime*.
