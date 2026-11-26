---
node: goals
layer: navigation
related: [index, arcs/README, records/README, status-ledger, open-edges]
status: current
updated: 2026-10-01
---

# Goals

Three tiers organise the work.

| tier | what it is | where it lives |
|---|---|---|
| goal | a broad thing this project claims it is doing | `docs/goals/` |
| arc | the work that serves one goal, with its requirements and roster | `docs/arcs/` |
| roster row | one unit of work, cited as `<arc>/<id>` before it has a number | the arc's roster, worked up in `docs/arcs/parts/` |
| element | one catalog item, an `E#` | `docs/elements/`, `docs/elements/catalog.md` |

A goal file says what the goal claims, cites where the project claims it, names
the arcs that serve it, and states what `done` means. An arc file names every
goal it serves.

**A goal states done as NUMBERED conditions, each checkable, each naming its arc
or saying it is unopened.** `ledger-lint` check AF fails a goal that does not.

**An element belongs to at least one arc, or the unspoken lens says nobody has
ruled on it.** That invariant was unsatisfiable while 48 unbuilt elements sat
orphaned; [[decisions/decision-four-lenses]] gave territory with no ruling a
home, and check AE now refuses only silence.

**An element whose components serve two goals sits in both arcs.** The author
ruled it on 2026-09-10 and `E44` is the case: totality belongs to
[[goals/enforcement]], and non-interference and tier weight belong to
[[goals/ownership-and-trust]]. Nothing here forces such an element to pick one.

**Minting is the last step of the design stage**, per
[[decisions/decision-design-before-mint]].

Every goal below is derived from text already in the repo. The citation is in
the goal file. A goal nobody has written down does not go here: it goes in the
arc's `goal` field as `UNWRITTEN`, and it is an author call.

## The goals

| goal | state | arcs |
|---|---|---|
| [[goals/self-hosting]] | held since 2026-08-05, maintained by the BUILD RULE | none open, and see Rules |
| [[goals/self-tooling]] | in flight | [[arcs/zero-python-arc]], [[arcs/text-tools-arc]] |
| [[goals/readable-surface]] | in flight | [[arcs/diagnostics-arc]], [[arcs/file-types-arc]], [[arcs/surface-syntax-arc]] |
| [[goals/presentability]] | in flight | [[arcs/baseline-alignment-arc]], [[arcs/presentability-arc]], [[arcs/binary-split-arc]] |
| [[goals/enforcement]] | in flight; claim widened 2026-10-01 to every obligation the principles imply, [[decisions/decision-full-enforcement]] | [[arcs/enforcement-arc]], [[arcs/syscall-custody-arc]], [[arcs/unknown-program-arc]] (condition 6, 2026-11-19) |
| [[goals/independent-judgment]] | stated, unbuilt | [[arcs/independent-judgment-arc]] |
| [[goals/bridge]] | stated 2026-09-02, unbuilt | [[arcs/bridge-arc]] |
| [[goals/module-split]] | in flight, one measured miss | [[arcs/module-split-arc]], [[arcs/part-split-arc]] |
| [[goals/local-ai]] | stated 2026-09-01, unbuilt in this tree | [[arcs/transport-arc]], [[arcs/scriba-arc]], [[arcs/tuning-arc]], [[arcs/unit-lane-arc]], [[arcs/orchestration-engine-arc]], [[arcs/memory-discipline-arc]], [[arcs/runtime-loading-arc]] |
| [[goals/native-stack]] | in flight: all four conditions hold an arc | [[arcs/native-protocol-arc]], [[arcs/native-window-arc]], [[arcs/native-document-arc]] |
| [[goals/display]] | stated 2026-09-04, unbuilt: three arcs opened, two conditions unopened | [[arcs/display-calculus-arc]], [[arcs/terminal-arc]], [[arcs/geometry-arc]] |
| [[goals/own-web]] | stated 2026-09-05, unbuilt: four arcs opened, one condition unopened; condition 3 named shrednet 2026-11-18 | [[arcs/vocabulary-arc]], [[arcs/canvas-arc]], [[arcs/shrednet-arc]], [[arcs/crypto-primitives-arc]] |
| [[goals/emitted-speed]] | stated 2026-09-08, unbuilt: one arc opened, four conditions unopened | [[arcs/emitted-speed-arc]] |
| [[goals/coding-agent]] | stated 2026-09-08, half built: two arcs opened, three conditions unopened | [[arcs/coding-turn-arc]], [[arcs/tool-authority-arc]] |
| [[goals/ownership-and-trust]] | deferred out of scope 2026-08-31 | [[arcs/ownership-and-trust-arc]], deferred with the track |
| [[goals/password-manager]] | stated 2026-09-23, unbuilt: one arc opened, four conditions unopened | [[arcs/custody-executes-arc]] |
| [[goals/chirality-machine]] | stated 2026-10-01, unbuilt: no arc names it, two conditions sit on other goals' arcs, two with one half on the ownership track's arc, eight unopened | [[arcs/enforcement-arc]] and [[arcs/independent-judgment-arc]] for conditions 1 and 2, [[arcs/ownership-and-trust-arc]] for halves of 8 and 12 |
| [[goals/ambient-primitives]] | stated 2026-11-08, unbuilt: one arc opened, eight conditions unopened | [[arcs/clock-arc]] |
| [[goals/key-custody]] | stated 2026-09-30 and 2026-10-01, unbuilt: no arc names it, twelve conditions unopened, five leaning on rows of other goals' arcs | rows on [[arcs/crypto-primitives-arc]], [[arcs/native-protocol-arc]], [[arcs/memory-discipline-arc]] and [[arcs/custody-executes-arc]], and a collision with [[arcs/ownership-and-trust-arc]] `O14` |
| [[goals/robo-synth]] | stated 2026-11-21, unbuilt and paused the same day: three arcs opened, condition 6 a row on [[arcs/file-types-arc]] | [[arcs/audio-dsp-arc]], [[arcs/voice-arc]], [[arcs/synth-tui-arc]] |
| [[goals/memopts]] | stated 2026-11-22, a derivation: nine conditions, each a part of a condition of self-hosting (4, 5), emitted-speed (1, 2, 4, 6), local-ai (1) or enforcement (1, 2), and three of its own ruled at [[records/author-calls]] `:824` (checker-core requirement 3, lowering-and-emit requirement 4, emitted-speed requirements 2, 4 and 7); 20 of 77 elements built | [[arcs/memory-discipline-arc]], [[arcs/emitted-speed-arc]], [[arcs/checker-core-arc]], [[arcs/lowering-and-emit-arc]] |
| [[goals/alarm-response]] | ruled 2026-11-22, unbuilt: one arc opened, holding all three conditions, each a part of a parent goal's condition | [[arcs/alarm-response-arc]] |
| [[goals/chirality-os]] | stated 2026-11-19 as phase 2, opened 2026-11-22 by `records/author-calls.md:835`, unbuilt and not dispatched while phase 1's order stands: no arc names it, six conditions unopened, four citing rows on other goals' arcs for a part | [[arcs/syscall-custody-arc]] and [[arcs/lowering-and-emit-arc]] for conditions 2 and 6, [[arcs/ownership-and-trust-arc]] for halves of 1 and 4, [[arcs/key-custody-arc]] for halves of 3 and 4, [[arcs/display-calculus-arc]] for 5's calculus |

`independent-judgment` carries an arc as of 2026-09-01 and still has no element.
`README.md` lists it under Honest limits, and
`docs/decisions/decision-self-verification.md` records the call. Its four rows
carry arc-local ids per [[decisions/decision-work-ids]], because the arc has no
reserved element block.

[[goals/presentability]] and [[goals/readable-surface]] are author calls rather
than derivations from existing text, and say so in their own first section.

[[goals/local-ai]] is an author call too, stated verbatim on 2026-09-01 and
says so in its own first section. Three of its arcs opened 2026-09-02 from
`.planning/LOCAL-AI-ARC-REALIGNMENT.md`, which also says which existing arcs
supply pieces without being re-pointed. Two rows in [[records/author-calls]]
still block work inside them: [[arcs/tuning-arc]] is blocked whole and
[[arcs/transport-arc]] can be worked as far as its first row. A fourth,
[[arcs/unit-lane-arc]], opened 2026-09-05 for condition 3, carrying the
roster `.planning/AI-LANE-GAP.md` drew from [[banks/unit]].

[[goals/bridge]] was opened 2026-09-02 and is a derivation rather than a new
ambition: [[thesis]] and [[category-bridge]] both call C "the part of Chirality
that is new work rather than borrowed", and no goal, arc or row stood against
it. Its arc has no reserved block, so its rows take arc-local ids.

[[goals/display]] was stated 2026-09-04 and is an author call, the fourth
after [[goals/presentability]], [[goals/readable-surface]] and
[[goals/local-ai]]. It says so in its own first section. Three of its five
done-conditions hold no arc file and stay conditions in the goal, so this
table lists the two arcs that exist. [[goals/native-stack]] condition 3 becomes
a consumer of it, and whether [[arcs/native-document-arc]] survives the overlap
is a row in [[records/author-calls]].

[[goals/module-split]] was opened 2026-09-02, also a derivation:
[[splitting-law]] and [[joining-law]] are standing rules with a decidable test
and nothing was scheduled against either. It is separate from
[[goals/readable-surface]] because that goal is the *surface*, its own done
clauses naming syntax, diagnostics and file kinds, and separate from
[[goals/presentability]] because that one is truth and outside-reader
orientation. This is how the source itself is cut.

[[goals/emitted-speed]] was opened 2026-09-08 and is a derivation:
[[benchmarks/OPTIMIZATIONS-TODO]] calls itself the resumption contract for a
campaign the author closed on 2026-08-02, [[benchmarks/language-performance]]
publishes its band as a standing claim, and [[goals/own-web]] condition 4
depends on a crypto floor that [[benchmarks/crypto-kernel-allocation]] measured
as violated on 2026-09-07. It is separate from [[goals/self-hosting]] because
that goal claims a fixpoint, which its conditions 1 to 3 hold by a standing
gate with no arc, and separate from [[goals/enforcement]] because that one
claims a check runs rather than what a compiled program costs.
[[arcs/emitted-speed-arc]] takes conditions 1 and 2, and four of the six stand
unopened. [[arcs/memory-discipline-arc]] holds the nearest
scheduled work, under [[goals/local-ai]] and against peak RSS, and the goal file
states the overlap.

[[goals/coding-agent]] was stated 2026-09-08 and is an author call, the fifth
after [[goals/presentability]], [[goals/readable-surface]], [[goals/local-ai]]
and [[goals/display]]. It says so in its own first section. It is separate from
[[goals/local-ai]] because that goal claims an orchestration engine and a
cockpit to drive it, and none of its four criteria names a codebase; this one
claims the thing that acts on one, which is tool use inside the type system,
filesystem reach, least-privilege over what a step may touch, and the routes and
keybinds that make it usable. The tree cuts them apart in code:
`prog/shilpa/turn.chiral` runs a tool-call turn and uses none of the engine, and
no file under `prog/prapanca/` reads the `tools` field it declares. Its arcs column
carries [[arcs/coding-turn-arc]], opened the same day against condition 1, and
[[arcs/tool-authority-arc]], opened 2026-09-09 against the same condition.
Conditions 2, 3 and 4 hold no arc, which is **not** the standing-gate shape
[[goals/self-hosting]] conditions 1 to 3 carry: no rule maintains them on every
change, and the goal's own first honest limit says the absence is scheduling
owed.

[[goals/password-manager]] was stated 2026-09-23 and is a derivation rather
than a new ambition: `docs/examples/E40-secret-custody.md:48` already gives
`E40` its reason for existing as *"a password manager that cannot leak its
vault"*, `prog/demo/passman-min.chiral` ships 32 lines of it, and
`docs/decisions/decision-deployment-custody.md:29` rules the architecture as
per-instance custody with `derive-not-store`. Four standing goals were tested
against it and none reaches it. [[goals/ownership-and-trust]] holds the
re-bootstrap climb, DDC, the secure datum model, the register root and the
cascade, and its four conditions name quorum legs, the golden object, the
reference semantics and a shipped artifact's re-derivation. [[goals/self-tooling]]
claims the replacement of `tools/`, and a vault replaces no Python tool.
[[goals/own-web]] claims one design language and one native surface, and its
condition 4 supplies the crypto this goal consumes without claiming the consumer.
[[goals/native-stack]] comes closest, and its condition 4 store splits a value
t of n by Shamir so nothing authoritative sits whole in one place, which is the
opposite shape to one holder with a derived key. Its arcs column reads
[[arcs/custody-executes-arc]], opened 2026-09-23 against condition 5 and the
first of that goal's five conditions to take one. The other four are the
scheduling hole rather than the standing-gate shape: no rule maintains any of
them, and the goal's own Arcs section says so.

[[goals/chirality-machine]] was stated by the author 2026-10-01 and is also a
derivation. The author's words are MC1 and MC2 in
`.planning/CHIRALITY-MACHINE-DISCUSSION.md:11-12`, and the goal's first section
cites the tracked text first: `PRINCIPLES.md:200-204` names zeroing on drop as a
promise the machine can break, with the typed-assembly floor as the intended
answer, and `docs/definitions/trust-boundary.md:108-111` moves the physical
guarantees onto silicon. Five standing goals sit close and none claims it.
[[goals/self-hosting]] claims a compiler that rebuilds itself to a fixpoint,
held by a standing gate, and names no machine for the output to run on.
[[goals/enforcement]] claims every obligation the principles imply at ENFORCED
on the ledger. Its condition 3, the typed-assembly floor on the shipping path,
is this goal's condition 1, held on [[arcs/enforcement-arc]], and that goal
leaves the ownership track's obligations with [[goals/ownership-and-trust]]
(`docs/goals/enforcement.md:58-60`). [[goals/independent-judgment]] claims
distinct judgment cores that agree, and the two share row `J9`, the tal floor's
cross-check. [[goals/native-stack]] claims wire, screen, document and store in
chirality on a host processor. [[goals/ownership-and-trust]] comes closest. Its
condition 8 claims the B mark enforced by CHERI silicon and its condition 7 the
register root, and [[glossary]] calls the CHERI floor optional and additive
(`docs/definitions/glossary.md:94-95`). This goal claims a machine of the tree's
own whose instruction set is the typed assembly and which carries every rule,
the B mark among them. The two overlap in this goal's conditions 8 and 12, and
the overlap sits on a build-deferred track. No arc names this goal yet, so
`ledger-lint` check V reads it as a goal with no arc until the first one opens.

[[goals/key-custody]] was stated by the author 2026-09-30 and 2026-10-01 and
is also a derivation. The author's words are A1 to A18 in
`.planning/KEY-STALL-DISCUSSION.md:23-44`, and the goal's first section cites the
tracked text first: `PRINCIPLES.md:184-189` promises a split value whose only
exit is a guarded combine, with shares move-only and zeroed on drop, and
`docs/decisions/decision-deployment-custody.md:55-66` rules per-instance custody
on two rungs. Five standing goals sit close and none claims it.
[[goals/password-manager]] claims one tool, tiny and straightforward, whose
vault cannot leak, and it consumes custody without claiming the custody model.
Two of its conditions collide with the author's rulings: condition 3 derives the
vault key from the person's secret through `crypto-primitives/K35`, where A8
rules out a root (`docs/goals/password-manager.md:77-83`), and condition 2 allows
`crypto-primitives/K26`, a cipher with no tag, where L3 makes access successful
decryption (`docs/goals/password-manager.md:71-76`). [[goals/own-web]] condition
4 claims the crypto primitives every layer uses, and the seal, the index and the
derivation this goal needs are rows on its arc. One of them, `K35`, is a
single-seed hierarchy A8 refuses for a stall's keys
(`docs/arcs/crypto-primitives-arc.md:236`). [[goals/native-stack]] condition 4
claims a store split t of n and reconstructed only by quorum
(`docs/goals/native-stack.md:42-45`), and this goal holds K shares on the
person's own device so that opening waits on nobody, the shape
`.planning/KEY-STALL-DISCUSSION.md:55` records as the reason quorum opening in
daily use was rejected. The two share Shamir at `native-protocol/N7`.
[[goals/chirality-machine]] claims the silicon, and its condition 12 asks that a
sealed compartment read only through its key
(`docs/goals/chirality-machine.md:258-268`). This goal claims the custody that
runs on every layer up to a person-carried device and stops where the hardware
stops, so the machine is where its top layer would end. [[goals/ownership-and-trust]]
comes closest. Its condition 6 claims the split as one type and its condition 7
the register root, and it holds the secure datum model. This goal claims a
person's keys under no root, and its register root holds the first key of one
unlock at a time (`.planning/KEY-STALL-DISCUSSION.md:236-239`), where that
goal's condition 7 and its row `O14` hold one master secret in registers with
every per-datum key derived from it (`docs/goals/ownership-and-trust.md:60`,
`docs/arcs/ownership-and-trust-arc.md:67`). That collision is stated in both
the goal's honest limits and here, and nothing on the other side is edited. No
arc names this goal yet, so `ledger-lint` check V reads it as a goal with no
arc until the first one opens.

[[goals/ownership-and-trust]] carries an arc as of 2026-09-02 and every row in
it is deferred. The arc holds three minted elements, `E53`, `E71` and `E72`,
that were sitting in the goal file. A deferred goal keeps its arc unscheduled,
and the arc says so in its own resume state.

[[goals/ambient-primitives]] was stated by the author 2026-11-08 and is an author
call: the clock in session, widened the same day to the class it opens, with
the words and targets carried in `.planning/AMBIENT-PRIMITIVES-ASK.md`. It says
so in its own first section. Tree text already points at it:
`lib/ports/clock.port:10-13` names its registry as the one to rename when a
fourth ambient reader lands, and [[decisions/decision-effect-facets]] reifies
the clock and the environment as porttypes. It is separate from
[[arcs/sys-face-arc]]'s `SF4`, which lowers the crossings under
[[goals/self-hosting]] and is the floor this goal stands on, and from
[[goals/enforcement]], whose P1.e checks that authority arrives as a parameter
and claims nothing about what the value is or whether a consumer can use it
without a wrapper.

[[goals/robo-synth]] was stated by the author 2026-11-21 and is an author call:
a robot synth where any synth the person builds becomes a voice, by formant
synthesis, driven from a TUI. It says so in its own first section. No tracked
text claimed audio before it; [[target-tomodachi]] excludes audio for that one
target only. Three standing goals sit close and none claims it.
[[goals/display]] claims every surface drawn from one typed value, and its
condition 5, a frame as a function of state and time, names pictures and no
sound. [[goals/ambient-primitives]] claims a typed home for every fact read from
outside, the clock first, and a sample clock would consume it. [[goals/local-ai]] claims the cockpit scriba is, and this
goal reuses scriba's terminal floor for a different program. Its three arcs
opened the same day, and the author widened condition 3 to recordings before
any of them existed.

[[goals/memopts]] was opened 2026-11-22 at the author's request and is a
derivation. Conditions 1 to 9 are each a part of a standing goal's condition,
cited at file and line, and their observation is the parent's scoped to the
memopts track's rows, so they claim nothing [[goals/self-hosting]],
[[goals/emitted-speed]], [[goals/local-ai]] and [[goals/enforcement]] do not.
Conditions 10 to 12 are the goal's own, ruled (a) by the author at
[[records/author-calls]] `:824`: each scopes one arc requirement no parent
condition carries to the track's rows, with that requirement's own observable.
It stands apart from those four goals as the track's share, read in one place.
Its four arcs serve it through the parent conditions their own goals lines name,
and three of them through the requirements conditions 10 to 12 cite.

[[goals/alarm-response]] was opened 2026-11-22 on the author's ruling at
[[records/author-calls]] `:823`, and says so in its own first section. Its
three conditions are parts of other goals' conditions, [[goals/own-web]] 3,
[[goals/key-custody]] 9 and [[goals/enforcement]] 1, each citing its parent by
line and leaving the parent's observation as the authority. It is separate from
those three because each states one side of the response to bad input and none
states the whole, which is what `:823` weighed and ruled.

[[goals/chirality-os]] was stated by the author 2026-11-19 as phase 2 and is
also a derivation. The author's words are at `.planning/DISPATCH-QUEUE.md:1790`,
and the ruling that opened it is `records/author-calls.md:835`. The goal's first
section cites the tracked text first: `docs/definitions/trust-boundary.md:131-136`
names rung 2 as chirality running as the OS on metal, and
`docs/decisions/decision-capability-model.md:105-108` hands the unchecked
boundary to chirality's own kernel in phase 2. Five standing goals sit close and
none claims it. [[goals/native-stack]] claims wire and screen on Linux.
[[goals/chirality-machine]] claims silicon whose instruction set is the typed
assembly; this goal runs on a machine that exists. [[goals/ownership-and-trust]]
and [[goals/key-custody]] claim the register root and its spec; this goal is the
OS that hosts the root's real implementation. [[goals/display]] claims every
surface drawn from one typed value; this goal adds the surface the OS owns.

## Rules

- A goal file carries a dated summary of where its goal stands, in `## State`,
  and of what still falls short, in `## Honest limits`. It carries no element or arc
  rows. [[status-ledger]] is the authority for what is built on the four rungs
  and [[records/README]] for a claim beside its measurement, so a summary that
  disagrees with either is a defect in the summary.
- Adding a goal means citing where the project already claims it. Authoring a
  new ambition is an author call.
- Changing what a goal claims changes what its arcs are for, so it is a decision
  and belongs in `docs/decisions/` first.
- **A condition held by a standing gate carries no arc, and that is its
  finished shape.** An arc schedules work toward a condition that is open. Where
  a rule that already runs maintains it on every change, there is no work to
  schedule and an arc would be an empty file. [[goals/self-hosting]] conditions
  1 to 3 are the case: the BUILD RULE in [[working-discipline]] holds them on
  every change whose deliverable enters the compiler's import closure. That
  goal's conditions 4 and 5 are open and both name [[arcs/sys-face-arc]]. Its
  goal file names the gates, its first condition records that no suite phase
  runs the fixpoint compare, and its honest limits say what a fixpoint does not
  prove. A goal carrying such a condition says `none open` in the table above:
  `ledger-lint` check V reads that as the recorded reason for a goal no arc
  serves, and check AF reads it as the reason a condition there names no arc. A
  goal with neither an arc nor a gate is a hole and check V fails it.
