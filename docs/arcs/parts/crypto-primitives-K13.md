---
row: crypto-primitives/K13
arc: crypto-primitives
title: the target declaration: what a target states beyond width, and the cost model that gives `best` a meaning ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:78`.** The declaration states the target's word width, which the cost model reads, and a target whose word is narrower than the language's 64-bit integer is `K53`.
kind: decision
origin: new
req: 5, 4
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K13: the target declaration and the cost model

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a target states, in one declaration a build reads, every fact
  about the machine that a crypto row rests on, each fact held at the strongest
  point the tree can check it; and "best" names an objective, so selecting a
  representation for a target is a computation over declared facts and measured
  costs.
- **Serves:** requirement 5 of [[arcs/crypto-primitives-arc]], "A primitive
  runs at the floor its target declared" (`docs/arcs/crypto-primitives-arc.md:141`),
  whose amendment names this row: "A target's declaration (`K13`) states its
  RAM at 4 KB or more". It serves requirement 4, "Randomness enters through one
  discipline", through the kernel conditions `E215`'s law 4 sends here
  (`docs/arcs/parts/crypto-primitives-K18.md:294`).
- **Goal:** [[goals/own-web]], condition 4, "with the configuration derived from
  the target".

What other designs hand this row, each naming it the owner:

| from | what it hands | at |
|---|---|---|
| `E215` law 4 | the canonical kernel's boot conditions for a 256-bit root: `random.trust_cpu=0`, `random.trust_bootloader=0`, `rng_core.default_quality=0`, a high-resolution timestamp, and a draw that waits for readiness | `docs/arcs/parts/crypto-primitives-K18.md:294`; CP-30 (`records/crypto-primitives.md:283`) |
| `E215` Q9 | the post-restore draw, which repeats on a kernel before 5.18, under a hypervisor without VM Generation ID, or before its notification is handled | `docs/arcs/parts/crypto-primitives-K18.md:316`; CP-24 (`records/crypto-primitives.md:229`) |
| `E215` Q8 | whether the target has a kernel generator at all, and what a target without one draws from | `docs/arcs/parts/crypto-primitives-K18.md:315` |
| `E216` C1 | the root's 256 bits rest on law 4's conditions | `docs/arcs/parts/crypto-primitives-K35.md:207`; CP-31 (`records/crypto-primitives.md:292`, `:299`) |
| `K30` R2 | a VM image restored before the open repeats the epoch where the kernel has not reseeded | `docs/arcs/parts/crypto-primitives-K30.md:216-228`, `:291`; CP-25 |
| LIM-26 | another process's early read lowers every root to 136 bits; declaration or refusal is open | `records/lenses/limits.md:355-366` |
| the floor | 4 KB of RAM runs the whole stack | `records/author-calls.md:628` |
| the width | Keccak-f[1600] on every target, an 8-bit device a goal | `records/author-calls.md:78` |
| `K14` | a target that states its instruction set | `docs/arcs/crypto-primitives-arc.md:215` |

## 2. What the tree holds

Measured 2026-10-04 against the working tree at `8b90178` and against the
sandbox this run executes in.

- **Bank:** [[banks/profile]] holds the concept. A target is "a *requirement
  type* the staged runtime's composite type must" satisfy, and a profile is
  "valid for exactly the targets whose requirement type its" composite
  satisfies (bundle §7, `docs/banks/profile.md`). No bank names a machine fact
  such as word width, RAM or a kernel's boot state. The shards are in the table.

| what exists | where | rung | reached by |
|---|---|---|---|
| the `target` form: a name and a list of `(require dname ty)` clauses, at least one | `lib/surface/parse.chiral:783`, `:833-848`; the datum `TargetDef` at `lib/typing/kernel.chiral:59` | IMPLEMENTED | `prog/demo/profile-*.chiral`, e.g. `prog/demo/profile-node-sensor.chiral:7-11` |
| the `profile` form: clauses `ports`, `target`, `memory`, `total`, looked up by head | `lib/surface/parse.chiral:855-857` | IMPLEMENTED | the same demos |
| a machine-dependent axis as a profile clause naming a library home: `(memory d)` admits `linear` or `region` | `lib/surface/parse.chiral:938-955` | IMPLEMENTED | `:980` |
| a node-local property demanded by the profile: `(total)` | `lib/surface/parse.chiral:956` | IMPLEMENTED | `chirality verify` |
| the three classes a target property lands in: signature-compositional by subtyping at the seam, node-local at stage time, and a named gap | `docs/decisions/decision-profiles.md:95-113` | settled (D4, 2026-07-27) | no machine fact uses it |
| word width as a moduleset-configured `NumProfile`, `I64` its default | `docs/decisions/decision-numeric-width-pluggable.md:17-22`, `:40-47`; ledger `docs/elements/ledger.md:73` "decided, unslotted" | DESIGNED | nothing |
| one backend, Linux x86-64 | `lib/lowering/tal/sys.chiral:9`; `lib/lowering/x64/mach.chiral` | IMPLEMENTED | every compile |
| the only path opener in the port floor, `open-rw`, `O_RDWR` | `lib/ports/file.port:14-15` | IMPLEMENTED | `prog/scriba/file-io.chiral`, samples |
| "the canonical profile is the most hardened" | `docs/decisions/decision-ceremony.md:64-66`, from `records/author-calls.md:605` | settled | `E215` law 4 applies it to the kernel |
| the canonical profile's requirement on its target's kernel, and what a relaxing profile trusts | `docs/arcs/parts/crypto-primitives-K18.md:294` | DESIGNED (`E215`) | `E216` C1 |
| the cost model's candidate terms: permutation calls per byte, ops per permutation, resident state bytes, code bytes, whether energy is a term | `.planning/CRYPTO-TRANSLATION.md:254` | unwritten, listed | `T2` at `:583` points here |
| "the target's declaration": widening multiply, vector lanes, resident memory, admissible secret-indexed lookup | `.planning/CRYPTO-TRANSLATION.md:255` | listed | nothing |
| which instruction set emitted code may assume, Q4, recommended (b): each target profile states its level | `.planning/CRYPTO-OPTIMIZATION.md:424-439`; `docs/arcs/emitted-speed-arc.md:541-548`, which says a row in `records/author-calls.md` is owed and none exists | unruled | nothing |

**What the tree can read today.** Each line was measured by running it.

1. A scratch program compiled by `bin/chirality compile`, opening
   `/proc/cmdline` through `open-rw` and reading it, exits with the bytes read
   as uid 0, and exits 13, `EACCES`, as uid 65534. The same holds for
   `/sys/module/rng_core/parameters/default_quality`. A run-time witness can
   read a boot parameter only by holding a read-write path opener, and only
   when privileged. The probe was deleted.
2. This sandbox's kernel is 6.12.109 (`/proc/sys/kernel/osrelease`), under
   libkrun. Its `/proc/cmdline` carries none of `random.trust_cpu`,
   `random.trust_bootloader` or `rng_core.default_quality`, so each takes its
   default, `true`, `true` and 1024 (KERANDOMC:813-814; KEHWRNGC:46). The sysfs
   value reads 1024. The CPU flags carry `rdrand` and `rdseed`, and the kernel
   log reads `random: crng init done` at 0.0108 s.
3. `trust_cpu` and `trust_bootloader` are `__initdata` and set by
   `early_param` (KERANDOMC:813-824), so after boot no file holds them and
   `/proc/cmdline` is their only witness. `default_quality` is a module
   parameter at mode 0644 (KEHWRNGC:51), so root can change it after boot, and
   its sysfs value shows the present setting. After seeding the kernel counts
   nothing (KEBSIRNG:3698, :3704), so the boot-time value is the one a root's
   bits rest on, and the cmdline is again the witness.
4. The `vmgenid` platform driver is built into this kernel
   (`/sys/bus/platform/drivers/vmgenid` exists) and has no device bound: libkrun
   exposes no VM Generation ID here. A restore of this sandbox would repeat the
   first run's draws (FD-97 §3, as `E215` Q9 states it).
5. The clocksource reads `tsc`. No pin ties a clocksource to BSI's
   high-resolution condition, and FD-98 names no architecture
   (`docs/arcs/parts/crypto-primitives-K18.md:294`, last sentence).

So the development host meets none of the canonical conditions: it boots with
the CPU and the hardware generator trusted and has no reseed on restore.

## 3. The delta

The tree holds a `target` that is a requirement type over the program's own
definitions, a profile clause pattern for a machine-dependent axis, D4's three
classes for target properties, and `E215`'s statement of what the canonical
profile requires of a kernel. Missing:

1. **A declaration of machine facts.** No form states word width, RAM, the
   instruction set, the entropy source, the kernel's boot conditions or the
   restore behaviour. `NumProfile` is unslotted (`docs/elements/ledger.md:73`),
   and the existing `target` carries only `(require dname ty)`.
2. **A hold class per fact.** D4 sorts target properties into three classes,
   and no machine fact is placed in one, so a trusted fact and a checked fact
   read alike.
3. **The build check.** Nothing compares a declared word width against the
   emitting backend, or a declared RAM against the resident costs the linked
   rows state, or the target's declared kernel conditions against the profile's
   requirement.
4. **The stage-time witness.** Nothing reads the boot parameters before the
   first draw, and the port floor cannot without a read-write path opener and
   root (§2, line 1).
5. **The objective.** "Best" has no stated terms, so no selection among `K14`'s
   representations or `K21`'s materialization choices is computable.
6. **Q8's answer.** What a target with no kernel generator draws from.

**Verdict:** a real delta, items 1 to 6.

## 4. The shapes

Two layers, the carrier of the facts and the cost model. The hold classes are
settled by the tree: D4's three classes (`docs/decisions/decision-profiles.md:95-113`)
map one to one onto checked at build, checked at stage time on the node, and
trusted as a named gap. Every shape below uses them.

### The carrier

#### Shape A: property clauses on the existing `target`
- **Form:** `(target node-sensor (require ...) (word 64) (ram 4096) (entropy kernel ...))`.
- **Costs:** every program restates its machine. Targets in the tree are per
  program (`prog/demo/profile-node-sensor.chiral:7-11` names `main`,
  `on-event`, `mood-name`), so two programs on one machine carry two copies of
  its facts, and a copy drifts.
- **Forbids:** nothing beyond what B forbids, and it mixes what a program
  supplies with what a machine is.

#### Shape B: a machine declaration named by a profile clause
- **Form:** a declaration that states a machine's facts once, named by the
  profile beside its target, `(profile p (ports ...) (target t) (machine m))`,
  on the `(memory d)` precedent (`lib/surface/parse.chiral:938-955`) and the
  direction `NumProfile` already holds (`docs/decisions/decision-numeric-width-pluggable.md:17-19`).
  Each fact is a clause whose head fixes its hold class, so the grammar, and
  no author, decides how a fact is held. The profile states which requirement
  it takes: canonical by default, and a relaxing profile names each condition
  it relaxes, so the trust is typed and visible
  (`docs/decisions/decision-ceremony.md:60-63`). Conformance at build compares
  the machine's declared facts against the profile's requirement.
- **Costs:** a new top-level form, a registry beside `sig-target`
  (`lib/module/loader.chiral:103-106`), and one profile clause head at
  `lib/surface/parse.chiral:855-857`.
- **Forbids:** a fact stated without its hold class; a machine fact restated
  per program; a relaxation that does not name itself.

#### Shape C: a module of constants selected by import
- **Form:** `lib/machine/x64-linux.chiral` exports `word`, `ram` and the rest
  as plain values, and crypto rows import it.
- **Costs:** the least code.
- **Forbids:** nothing. A trusted fact and a checked one are both an `I64`, so
  the hold class is a convention, and a missing witness compiles.

### The facts, each with its hold under B

| fact | held | how |
|---|---|---|
| word width | at build | the declared width equals the emitting backend's word, and the build refuses a mismatch. Today 64 alone has a backend (`lib/lowering/tal/sys.chiral:9`), so a narrower width is refused until `K53` and its lowering land |
| RAM, at 4096 B or more | at build, for the bound; trusted, for the device | the build refuses a declaration below 4096 (`records/author-calls.md:628`) and refuses a link whose stated resident costs exceed it (requirement 5). That the device has the RAM is the declaration's word |
| instruction set level | at build | emitted code uses no instruction above the declared level. The level's values are Q4's, unruled (`.planning/CRYPTO-OPTIMIZATION.md:424-439`), and today the one value is the baseline the backend emits |
| entropy source: `kernel` or `none` | at build | a `none` machine links no draw, which is `E215` Q8's own rule (`docs/arcs/parts/crypto-primitives-K18.md:315`). What a `none` machine's keys come from is §5 question 3 |
| `random.trust_cpu=0`, `random.trust_bootloader=0`, `rng_core.default_quality=0` | at build against the profile, then at stage time | the canonical profile refuses a machine that declares any of them relaxed. On the node, before the first draw, the witness reads `/proc/cmdline` and refuses unless each appears with the exact spelling `=0` and no later occurrence of the name, which spares the witness any reading of the kernel's boolean parser. A relaxing profile skips the conditions it names |
| a draw that waits for readiness | at build | `E215` law 1's `not-ready` arm (`docs/arcs/parts/crypto-primitives-K18.md:283`) |
| a high-resolution timestamp | trusted | no pin ties a clocksource to BSI's condition (§2, line 5). The declaration states it and the record names it a gap |
| kernel at 5.18 or later, and a VM Generation ID device bound | at stage time | the witness reads the release and the bound device (§2, lines 2 and 4). Whether canonical refuses a VM without the device is §5 question 4 |
| the window before the vmgenid notification is handled | trusted | no reading reaches it. It stays the named limit `E215` Q9 and `K30` R2 already carry |
| no early reader of the generator | trusted today | no reading reaches it (LIM-26). §5 question 2 |

**The witness mints the cap.** `E215`'s entropy cap is a linear porttype whose
crossing reaches the generator (`docs/arcs/parts/crypto-primitives-K18.md:294`,
law 1). Under B the stage-time witness is the one crossing that mints it, so a
program that has not passed the witness holds no cap and has no spelling for a
draw. The check is the cap's provenance, and no caller can forget it.

**The witness's carrier.** §2 line 1 measured that the only path opener is
`O_RDWR` and fails unprivileged. Two forms: a read-only path opener, which hands
any path to its holder; or three narrow crossings, the kernel command line, the
release, and whether a VM Generation ID device is bound, each returning bytes or
a flag and naming no path. The port floor already separates a path opener from
descriptor work for authority's sake (`lib/ports/file.port:3-7`), and the
narrow crossings follow it.

### The cost model

#### Shape M1: a fixed table from facts to representation
- **Form:** word 64 selects the lane-sliced form, 32 the bit-interleaved form,
  8 the byte-wide form `K51`.
- **Costs:** nothing to measure.
- **Forbids:** nothing measured. Each rank is a claim, and the one figure the
  tree holds for such a rank, ~1.7x at `.planning/CRYPTO-TRANSLATION.md:442`,
  names no measurement.

#### Shape M2: a declared objective over measured costs
- **Form:** the objective is lexicographic. Resident bytes are a bound, the
  sum of the linked rows' stated residents at or under the declared RAM; among
  what fits, the least time per permutation call at each round count in use,
  12 and 24 (`records/author-calls.md:639`). Wire bytes are no term, since every
  admitted representation produces the same bytes (`.planning/CRYPTO-TRANSLATION.md:258`,
  item 5). Each cost is a measured row carrying the machine it was measured on,
  and selection runs at build over the representations `K14` admits for the
  declared facts and the choices `K21`'s dial offers.
- **Costs:** a bench gate per machine, which needs the machine; a row of
  measurements per admitted representation.
- **Forbids:** selecting on an unmeasured claim. A candidate with no measured
  cost on the declared machine is never ranked above one with a measurement.

#### Shape M3: a weighted sum, weights per profile
- **Costs:** weights with no source.
- **Forbids:** nothing; any ranking is reachable by a weight.

## 5. The call

- **Chosen:** Shape B for the carrier, with the hold table above and the
  witness minting `E215`'s cap; Shape M2 for the cost model.
- **Why B.** The tree's precedent for a machine-dependent axis is a profile
  clause naming a declaration (`lib/surface/parse.chiral:938-955`;
  `docs/decisions/decision-numeric-width-pluggable.md:17-19`); D4's three
  classes settle the holds (`docs/decisions/decision-profiles.md:95-113`); and
  A restates a machine per program, which is the drift a second statement
  carries. C leaves the hold class a convention.
- **Why M2.** `records/author-calls.md:628` gives the order: fitting 4 KB is the
  minimum, and being "generally runtime optimized" is the objective. M1 ranks on
  claims, and M3 has no source for its weights.
- **What M2 selects today.** Nothing. `K14` has admitted no representation, the
  backend emits 64-bit x86-64 alone and no vector lane (`B17`,
  `docs/benchmarks/OPT-CANDIDATES-2026-09.md:286`), so each declared machine
  has one candidate and the selection is forced. The objective is stated now so
  that a second admitted representation is ranked mechanically.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which profile refuses a machine that declares it cannot meet the canonical conditions? | RESOLVED | the canonical profile, at build, and at stage time when the witness disagrees with the declaration. A relaxing profile accepts each condition it names, on trust in the CPU, the bootloader or the hardware generator (`docs/arcs/parts/crypto-primitives-K18.md:294`; `docs/decisions/decision-ceremony.md:64-66`) |
| 2 | LIM-26: does the canonical machine state that no early reader runs, as a trusted fact, or refuse until a reading shows none ran? | NEEDS-AUTHOR | no reading reaches another process's early read today (`records/lenses/limits.md:355-366`). A refusal needs a kernel record of an uninitialized read that a process can read, which the session holds from memory and unpinned. Research owed before a refusal can be spelled; until then the fact is trusted and LIM-26 stands |
| 3 | `E215` Q8: what does a machine with no kernel generator draw from? | NEEDS-AUTHOR | options: (a) it links no draw and receives its device seed at provisioning, derives everything below it (`E216`), and takes `K30`'s R1 for nonces, since R2 draws an epoch per open (`docs/arcs/parts/crypto-primitives-K30.md:287`); (b) it declares a hardware generator, which `E215` law 4 counts only when assessed (KEBSIRNG:4394-4396), and no row in the tree holds one; (c) both, by profile. `none` itself is RESOLVED at build by Q8's rule |
| 4 | Does the canonical profile refuse a VM whose hypervisor exposes no VM Generation ID? | NEEDS-AUTHOR | the most hardened reading refuses it, and that refuses this development host, libkrun with no device bound (§2, line 4). The alternative is a machine that declares it is never restored, on trust, with the post-restore repeat a named limit |
| 5 | Does the cost model count code bytes or energy beside resident bytes and time? | NEEDS-AUTHOR | `.planning/CRYPTO-TRANSLATION.md:254` lists both as open, and `records/author-calls.md:628` names neither. A code-bytes term needs a declared flash size, a fact no row holds; the published 8-bit code is 868 B to about 1 KB (`records/findings.md` FD-83) |
| 6 | The instruction set's levels, and whether a binary refuses a machine below its level at start | DEFERRED(`.planning/CRYPTO-OPTIMIZATION.md` Q4) | unruled, and `docs/arcs/emitted-speed-arc.md:546-547` owes it an author-call row that does not exist. The clause holds the baseline alone until it lands |
| 7 | Which clocksource counts as BSI's high-resolution timestamp | DEFERRED(research, row owed) | FD-98 names no architecture. Trusted and named until a pin says otherwise |
| 8 | Word widths below 64 | DEFERRED(`crypto-primitives/K53`) | `docs/arcs/crypto-primitives-arc.md:938`. The clause states the width and the build refuses one with no backend |
| 9 | The representations the cost model ranks | DEFERRED(`crypto-primitives/K14`, `K21`) | `docs/arcs/crypto-primitives-arc.md:215`; the registry and the materialization dial supply the candidates |
| 10 | The crossings' lowering beside `E215`'s draw | DEFERRED(`native-protocol/N2`) | the crossing table is that row's (`docs/arcs/native-protocol-arc.md:61`); the three narrow crossings join it |

## 6. The mint packet

- **Elements:** one. The declaration, its witness and the objective constrain
  each other: the objective reads the declared RAM and word width, and the
  witness mints the cap the declaration's entropy clause governs. The objective
  ranks nothing until `K14` admits a second representation, so its gate row runs
  on the declared bound alone until then.
- **Band:** `UNASSIGNED`. The arc holds no reserved block, so the mint takes the
  next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The machine declaration: a machine states its facts once and each fact is held at build, at stage time or on trust.** A profile names a machine beside its target. Word width, RAM at 4096 B or more, the instruction set level and the entropy source are checked at build against the backend, the linked residents and the profile's requirement. The kernel's boot conditions, its release and a bound VM Generation ID are read on the node before the first draw by a witness that alone mints the entropy cap. A high-resolution timestamp, the vmgenid notification window and the absence of an early reader are trusted and named. The cost model bounds resident bytes by the declared RAM and ranks what fits by measured time per permutation call. | Not built | FD-97, FD-98 (KERANDOMC, KEHWRNGC, KEBSIRNG) | (\`SPEC\`) | SH |`
- **Ledger row:**
  `| E<NN> | machine-decl | design | the machine form and profile clause, the hold class per fact, the build conformance, the stage-time witness minting the entropy cap, the lexicographic cost objective | E215, N2, K14, K21, K53 | SH |`
- **Size:** about 600 lines over 8 to 10 files, `unmeasured`, on these bases:
  the form and clause in `lib/surface/parse.chiral`, about 80 lines on the
  basis of `handle-target` and `mf-memory-of` at 17 lines each (`:833-848`,
  `:939-955`) times four fact families; the datum beside `TargetDef`
  (`lib/typing/kernel.chiral:59`) and the registry beside `sig-add-target`
  (`lib/module/loader.chiral:106`), about 40; the build conformance, about 100;
  three crossings in a new port and their rows, about 50; the witness, about
  120; one native gate on `E208`'s floor (`records/author-calls.md:546`), 150 to
  200 lines with six to eight fixtures. The gate carries: a width the backend
  does not emit, refused; RAM at 4095, refused; a link whose residents exceed
  the declared RAM, refused; a canonical profile over a machine declaring
  `trust-cpu` relaxed, refused at build; a command line missing one condition,
  or carrying it with a later contrary occurrence, refused at stage time; a draw
  with no witness, refused at load because no cap exists. Mutants: a witness
  that accepts a missing condition, a conformance that skips the profile's
  requirement, and a resident sum that drops one row.
- **Waits on:** the four author calls at §5 rows 2 to 5; `native-protocol/N2`
  for the crossings; `E215`'s cap.
- **Related:** [[arcs/crypto-primitives-arc]], `docs/arcs/parts/crypto-primitives-K18.md`,
  `docs/arcs/parts/crypto-primitives-K35.md`, `docs/arcs/parts/crypto-primitives-K30.md`,
  `docs/decisions/decision-profiles.md`, `docs/decisions/decision-numeric-width-pluggable.md`.

Every `E#` named here is already minted.
