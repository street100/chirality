---
row: unknown-program/UP25
arc: unknown-program
title: the admission ceremony for unchecked code, folding `UP22`'s admission rule. Unchecked code enters only through a ceremony use, `admit`, that records who admitted which bytes under which grants and for how long. It then passes four stages (unchecked, under battery, accepted with a bound form, checked), each admitting less than the next, inside the secured envelope (`UP2`, `UP1`, `syscall-custody/SC3` and `SC9`, the seal floor of `lowering-and-emit/LE58`) until it is checked. Unchecked time ends when the program is checked, refused, expired or revoked, and the ceremony's record is where `enforcement/N88`'s witnesses start for the program. **Blocking condition**: none to design
kind: decision
origin: new
req: 5, 4
status: draft
updated: 2026-11-19
---

# unknown-program/UP25: the admission ceremony for unchecked code

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** code whose source nobody trusted runs only after a ceremony has
  admitted it. The ceremony records who admitted it, the bytes by digest, the
  grants and the term. Until the program is checked it runs only inside the
  secured envelope, with its grants held at the floor the ceremony set, and every
  route out of that time is a recorded event: checked, refused, expired or
  revoked. The cheap route out is the checked one. The author, 2026-11-19,
  scoped to this row: *"unchecked ceremony to force checked and secure that
  unchecked time"*.
- **Serves:** requirement 5 of [[arcs/unknown-program-arc]], "Only a program
  that shows itself legitimate runs" (`docs/arcs/unknown-program-arc.md:135-139`),
  and requirement 4's rule that "no evidence verdict admits a program alone"
  (`:131-134`), which the admission rule carries.
- **Goal:** [[goals/enforcement]], by the ruling at `records/author-calls.md:772`
  that the adversarial aim is an amendment to that goal. The amendment is queue
  MO192 and unwritten: `docs/goals/enforcement.md:196-200` still places an
  adversary who controls the source out of reach, and a grep for "untrusted",
  "not trusted" and "unknown program" over the goal file returned nothing on
  2026-11-19. The row's goal condition reads `UNWRITTEN` until MO192 lands.
- **Settled model:** `docs/decisions/decision-capability-model.md:104-108`, item 5:
  run-time enforcement stays at the unchecked boundary, which on rung 1 is
  seccomp (`SC3`), Landlock and `no_new_privs` (`SC9`), and the seal (`LE58`).

## 2. What the tree holds

Measured 2026-11-19.

- **Banks.** Three banks name the concept, and none holds admission of a
  program as a shard.
  - [[banks/attack-position]] Shard 8, "a program nobody trusted, run against
    gates" (`docs/banks/attack-position.md:142-173`), is the position. It lists
    26 rows with a holder each, and none of them is the act of admitting.
  - [[banks/ceremony]] holds the one handling and its closed set of uses
    (`docs/banks/ceremony.md:158-228`). Admitting a program is absent from that
    set. The pieces and what a captured one yields are Shard 6 (`:271-296`), and
    the record is Shard 7 (`:297-318`).
  - [[banks/capability]] holds the type as the authority, which the capability
    model's item 1 cites (`docs/decisions/decision-capability-model.md:21-24`).
- **Rulings that bind the shape.**
  - `records/author-calls.md:758`, ruled (c): every def carries one of four
    bound forms (constant, over sizes `checker-core/CK29`, per step
    `enforcement/N73`, over fuel `enforcement/N74`), no unbounded mark exists,
    and code run on fuel also passes the battery (`enforcement/N75`). The
    author's words there include *"arbitrary code can be ran under sandbox
    sectioned off from everything with watchdog and just do gates until it
    isn't arbitrary anymonre"*.
  - `records/author-calls.md:735`: a program declares the tags it needs and
    grants itself none, and a grant only narrows what the granter holds (the
    session's constraints 2 and 3, open to the author's veto).
  - `records/author-calls.md:614`: a user holds nothing and is a typed verifier
    beside possession, and under the canonical profile a user needs a typed
    dedication, made through a ceremony, to use a capability.
  - `docs/decisions/decision-ceremony.md`: one handling (`:52-54`), factors
    always required (`:55-56`), the profile the only configuration (`:57-63`),
    the canonical profile the most hardened (`:64-66`), a held capability a
    factor of every ceremony (`:67-71`), checked pieces with none certifying
    itself (`:72-75`), a broken record answered by profile (`:243-258`).

| what exists | where | rung | reached by |
|---|---|---|---|
| the admission rule: a program runs on the canonical profile when accepted with a bound form, or when its battery record covers every class with no failing verdict and no evidence verdict alone | `unknown-program/UP22`, `docs/arcs/unknown-program-arc.md:173` | open, undesigned | nothing |
| fuel-run code holds an empty effect row; once it passes the checker with its own bound it runs at that bound with no fuel | `enforcement/N74`, `docs/arcs/enforcement-arc.md:1665` | open | nothing |
| the battery: run under fuel and an empty or named effect row, a recorded verdict per question | `enforcement/N75`, `docs/arcs/enforcement-arc.md:1666`; realized by `UP3` to `UP20`, `UP23` (`docs/arcs/unknown-program-arc.md:154-174`) | open | nothing |
| the run cell: memory, step and time caps, own pid namespace, empty environment, no inherited descriptor past the declared ones, a fixed clock, a default-deny filter "in log mode" | `UP2`, `docs/arcs/unknown-program-arc.md:153` | open | nothing |
| the metered evaluator, fuel returned to the caller, each crossing logged allowed or denied | `UP1`, `docs/arcs/unknown-program-arc.md:152`; today's tal evaluator bounds depth only (`lib/lowering/tal/eval.chiral:143-175`) | SEEDED | nothing imports it |
| the host watchdog | `tools/contain/contain.sh:1-30` | tooling, shell | the suite |
| seccomp default-deny from the permitted set | `syscall-custody/SC3`, `docs/arcs/syscall-custody-arc.md:178`; `E77` at `design` (`docs/elements/ledger.md:200`) | DESIGNED | nothing |
| Landlock and `no_new_privs`, derived from held capabilities | `syscall-custody/SC9`, `docs/arcs/syscall-custody-arc.md:184` | open | nothing |
| process rights (observe, signal, spawn) as graded capabilities, grade 0 the right erased | `enforcement/N87`, `docs/arcs/enforcement-arc.md:1694` | open | nothing |
| the second judgment: grants, mints and run-time witnesses, never the types, with four named disagreement classes | `enforcement/N88`, `docs/arcs/enforcement-arc.md:1695`; `docs/decisions/decision-capability-model.md:67-79` | open | nothing |
| the revocable capability, a forwarder its minter's revoker cuts | `enforcement/N89`, `docs/arcs/enforcement-arc.md:1696` | open | nothing |
| the seal: a program's observer stance stated at the entry; for a program nobody trusted the canonical requirement applies as to any program, and the battery's register-reading instruments run under `open` | `lowering-and-emit/LE58`, `docs/arcs/lowering-and-emit-arc.md:699`; `docs/arcs/parts/lowering-and-emit-LE58.md:508` (§5e row 13) | designed, blocked on `records/author-calls.md:789`, `:790` | nothing |
| a cell that sets `no_new_privs` refuses a sealed build unless its filter is installed with privilege | `docs/decisions/decision-seal-entry-window.md:216`; `docs/decisions/decision-seal-pid-namespace.md:230` | settled and narrowed decisions | nothing |
| the sealed-build battery gate | `UP24`, `docs/arcs/unknown-program-arc.md:175` | open, blocked on `LE58` minted | nothing |
| the ceremony as one witness-bound run, Shape C: invoke (`KC76`), open (`KC74`), prompt (`KC75`), ask (`KC83`), section (`KC62`), close (`KC74`), over a closed `Use` type, one ask per use, a use's own piece fixed by its type | `docs/arcs/parts/key-custody-KC82.md:174-215`, `:249`, `:253`; row `docs/arcs/key-custody-arc.md:551` | designed, `status: blocked` on its N1 | nothing |
| the audit trail: append-only, chained, only its holder appends | `key-custody/KC74`, `docs/arcs/key-custody-arc.md:498` | open | nothing |
| who may invoke a ceremony: a capability only the profile's named works hold | `key-custody/KC76`, `docs/arcs/key-custody-arc.md:500` | open | nothing |
| the factor set per ceremony; the dedication; the user as a verifier | `KC83` `:552`, `KC84` `:553`, `KC92` `:618` | open | nothing |
| the port's inbound verify: untyped substrate to checkable evidence to a typed value | `docs/definitions/category-bridge.md:40-44`; inbound verification CUT in code (`docs/definitions/status-ledger.md:236`) | doctrine; no code | nothing |
| a replayed message or stale state accepted | `docs/definitions/bug-classes.md:496`, owners `crypto-primitives/K30` and `key-custody/KC69` | register row; no code outside `lib/crypto/` | nothing |

No ceremony code exists (`docs/banks/ceremony.md` §1, "It has no
realization"), no gate runs a program it did not check
(`docs/arcs/unknown-program-arc.md:87-89`), and no row
names who admits a program, under which grants, or for how long.

## 3. The delta

Subtracting §2 leaves five things no row holds.

1. **The act.** No ceremony use admits a program. [[banks/ceremony]]'s use set
   has no member for it, and `KC82`'s closed `Use` type needs one, with its ask,
   its labels and any piece its type fixes.
2. **The stages and their guards.** `UP22` states one predicate for running.
   Nothing states what a program may do before the predicate holds, which is
   the time the author's direction names, or what ends that time. `UP22`'s
   "refused before its first step" (requirement 5) also collides with `N75`
   running the program to build the record the predicate reads, and with
   `:758`'s *"ran under sandbox sectioned off from everything with watchdog and
   just do gates until it isn't arbitrary anymonre"*. The stages resolve the
   collision.
3. **The grant floor of the envelope.** `N74` fixes the row at empty, `N75`
   allows a named one, and nobody says who names it, what may never be named,
   or how the names reach `SC3`'s filter and `SC9`'s Landlock rules.
4. **The term.** Nothing bounds unchecked time. Without a term an admission is
   permanent, and `:758`'s "until it isn't arbitrary anymore" has no clock.
5. **The record and the agreement.** No row says which events go to `KC74`,
   or how the envelope's log becomes `N88`'s witness stream, or what the two
   judgments must agree on before a program leaves for its checked grants.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: a linear admission held by the run cell, minted by an `admit` ceremony, its stage in its type

- **Form:** the `admit` use of `KC82`'s run mints one linear admission value
  per program, held by the run cell (the spawn and runtime component of
  `decision-capability-model.md:36-39`) and minted revocable (`N89`). It
  carries the digest, the stage, the grant floor, the term and the record's
  run id. Each stage change consumes it and mints the next, guarded by
  `UP22`'s predicate over `UP3`'s verdict records, and each change appends to
  `KC74`. The cell runs only bytes it holds under that digest, at that stage's
  grants. `UP22` folds in, since its predicate is the guard of two of these
  transitions and has no other consumer.
- **Costs:** a new member of `KC82`'s `Use` set with its ask; a stage-indexed
  linear type in the cell; a `KC74` entry kind per transition; the cell's
  reach into `SC3` and `SC9` at each start; one element covering two rows.
- **Forbids:** a run without an admission, since the cell has no constructor
  for the value outside the ceremony's close; a skipped stage, since each
  transition takes the previous stage's value; a run of other bytes than were
  admitted; a stage held in a file anyone edits; an admission outliving its
  term or its revoke.

### Shape B: a ceremony-signed manifest entry the cell reads

- **Form:** the ceremony writes a signed entry (digest, grants, term, stage)
  to a manifest; the cell reads it at each start, and a stage change rewrites
  the entry under a second signature.
- **Costs:** less type work; a signature check per start.
- **Forbids:** an unsigned entry. It leaves the stage as state outside the
  type (CWE 642, External Control of Critical State Data, `CVCWECSV:547`): a
  rollback to an older signed entry with a wider stage verifies, unless a
  monotone version is added, which rebuilds Shape A's chain by hand. It also
  puts a second authority, the manifest signer, beside the ceremony's record.

### Shape C: no entry ceremony; admission is mechanical, the person enters at the release

- **Form:** `UP22`'s predicate alone moves a program through the stages, and
  the only ceremony is the `KC84` dedication of its checked grants.
- **Costs:** the least. No new use.
- **Forbids:** nothing the author asked to secure. Nobody is recorded as
  having brought the bytes in, unchecked time has no owner to revoke it, and
  a checker bomb on bytes nobody admitted (`checker-core/CK49`) has no one
  accountable. It contradicts the row's "enters only through a ceremony" and
  the author's direction.

### The fold, two sub-shapes under A

- **A1, one element:** `UP22`'s predicate is stated inside this element as the
  guard of the moves to accepted and to checked. `UP3` then depends on this
  element for which verdict kinds admit (`docs/arcs/unknown-program-arc.md:111`,
  the GX to G0 edge).
- **A2, two elements:** `UP22` mints alone as a law over the verdict record,
  and this element consumes it. The predicate's meaning ("runs") depends on the
  stage this element defines, so the two would be specced against each other.

The tree does not settle the shape. `KC82`'s Shape C fixes how a use runs and
leaves which uses exist open; `UP22` fixes a predicate and no stages.

## 5. The call

- **Chosen:** Shape A with A1. It is the one shape that records an admitter
  (Shape C does not), keeps the stage in a type with no rollback (Shape B does
  not), and composes from pieces the tree already designed: `KC82`'s run for
  the act, `N89` for the revoke, `UP2` and `SC3` and `SC9` for the floor, `UP3`
  for the verdicts, `KC74` for the record. A1 because the predicate and the
  stages constrain each other (the skill's rule, two parts that constrain each
  other are one element), and A2 would mint a law whose word "runs" is
  defined in a second element.

### 5a. The stages, what each admits

"Unchecked time" is every stage before checked. The term runs from the admit
ceremony's close.

| stage | entered by | admits | grants held | leaves by |
|---|---|---|---|---|
| 1 unchecked | the `admit` ceremony's close | the bytes as data under their digest, copied into the cell's store at the close. Only judges that execute nothing run, each inside `UP2`'s caps: the display detector `UP12`, the per-hole detectors `UP11`, checking under fuel `UP13`, and the static image scans of `UP15`, `UP17` and `UP18`. Nothing of the program executes | none | refused (a detector fires, a checker bomb answers `v-fuel`, an escape shape is found); checked, when the checker accepts every def with a bound form other than fuel and no detector fires; otherwise under battery |
| 2 under battery | stage 1 completing with no refusal, mechanical and recorded | execution inside the envelope only. On the canonical profile, only the battery's own runs (`UP23`'s corpora), each observed and recorded, with outputs leaving only as verdicts: `records/author-calls.md:797`, ruled 2026-11-19, beside `:758`'s *"just do gates until it isn't arbitrary anymonre"* and requirement 5. A profile may also admit use runs on inputs the user hands in, each only while the cell holds an early-use grant minted by the `early-use` ceremony or by a checked guard the profile names (below the table); such a run keeps every battery instrument on, and its outputs leave verified at the port and marked unvetted | the floor of §5c on every profile, with no secret and process rights at grade 0 even where a profile admits early use; an early-use grant adds use runs and no reach | refused, expired, revoked; accepted; checked. An early-use grant is consumed at the move to stage 3 and otherwise ends with the admission |
| 3 accepted with a bound form | `UP22`'s battery route: the record covers every Shard 8 class with no failing verdict and no evidence verdict standing alone (requirement 4), and the program's bound is the metered runner's fuel (`N74`, one of `:758`'s four forms) | runs at its fuel bound inside the envelope with the battery's per-run instruments off, use runs included, its outputs leaving only verified at their declared types at the cell's port (`docs/definitions/category-bridge.md:40-44`). Requirement 5's battery route and `:758`'s fuel with the battery settle these runs. The attempt log and the witness recorder stay on, since run-time enforcement stays at this boundary (`decision-capability-model.md:104-108`) | the same floor as stage 2 (`N74`: fuel-run code holds the empty or named row) | refused, expired (renewed only by a fresh `admit` run), revoked; checked |
| 4 checked | `UP22`'s checker route: the checker accepts every def with one of the four bound forms, a def at the fuel form also holding a clean battery record (`:758`); no open-hole detector fires (`UP11`, the GE to GX edge at `docs/arcs/unknown-program-arc.md:109`); and `N88` agrees over every witness gathered since admission (§5e). On the canonical profile a `release` ceremony then dedicates the checked grants | runs as checked code at its proven bound, needing no fuel (`N74`) for defs outside the fuel form | the target grants named at admission, as types, through the release dedication (`KC84`), narrowed by §5e's over-grant rule | unchecked time ends; afterwards a revoke works as for any revocable capability (`N89`) |

Requirement 5's "refused before its first step" reads, under these stages, as
refused before any step that is not a gate: a program with no admission is
refused before stage 1, and a program with an admission and neither route
holding runs only the battery, inside the envelope. The reading rests on
`:758`'s *"ran under sandbox sectioned off from everything with watchdog and
just do gates until it isn't arbitrary anymonre"*: the program runs during
unchecked time, and before a route holds it runs for gates. The author's
2026-11-19 direction to secure unchecked time needs no use run to have
something to secure, since the battery's runs and stage 3's runs are both
inside it. ⚑ **Audit 2026-11-19:** the draft let stage 2 run the user's work
before either route held, citing `:758` with the words *"sectioned off from
everything with watchdog and just do gates"* elided. Those words, and
requirement 5's "a program runs when ... or when its battery record covers
every class", read against use runs before the battery completes, so the
extension is question 3's, for the author. The arc's requirement text owes a
revisit to say "before any step that is not a gate" (§7). ⚑ **Re-audit
2026-11-19:** the author ruled question 3b at `records/author-calls.md:797`,
and the subsection below gives the configurable half its shape.

#### Earlier use in stage 2, on a profile that admits it

The ruling, verbatim: *"not on canonical but like language should be able to
be configured to allow through ceremony or other situation relevant means"*.
The canonical stage 2 runs the battery alone. The language gives a profile two
means to admit use runs earlier, and each is checked. The cell starts a use run
in stage 2 only while it holds an **early-use grant**, a linear value with two
constructors. Neither constructor takes a profile setting as its argument: one
takes the closed `early-use` ceremony run, the other a recorded guard verdict.
A profile names which constructors its works may reach and sets their bounds.
A setting alone reaches neither, so a bare flag admits nothing.

| | the `early-use` ceremony | a guard the profile names |
|---|---|---|
| fits | a person present, who decides with the stage 1 verdicts in front of them | no person present: a build gate or test harness running unchecked tooling over its own inputs, the autorun case of question 10 |
| starts it | a work holding `KC76`'s invoke capability for `early-use`, named by the profile. The canonical profile names none, so a call does not typecheck there (`docs/arcs/parts/key-custody-KC82.md:203`) | a work holding the guard's invoke capability, named by the profile, a held capability as `docs/decisions/decision-ceremony.md:67-71` makes one a factor. The canonical profile names no guard and no holder |
| when | after stage 1 completes, once per admission and once per renewal | at each use run's start |
| checks | `KC92`'s allowance includes early use of unchecked code and covers the inputs named (`records/author-calls.md:735`); `KC83`'s factors cover `ask(early-use)`, which on the same profile sits at or above `ask(admit)`, since early use widens what an admission does; `KC75`'s prompt shows the digest, the stage 1 verdicts, the Shard 8 classes passed so far and those pending, the inputs the use will read, the grant's bound, and that results leave marked; `KC74` opens and closes the run | the guard is a predicate in the profile's composite type, over the battery record so far and the use's declared input and output types, checked by conformance at load (`docs/decisions/decision-profiles.md:79-82`). Conformance refuses a guard that reads no record: its required class set is non-empty and includes the output bomb (`docs/banks/attack-position.md:163`), whose harm lands past the port at a well-formed type. At each start the cell evaluates it against the `UP3` verdict records, and the evaluation (the verdict digests read, the classes required, the answer) is a `KC74` entry written before the run starts; an evaluation that cannot be recorded refuses the run |
| mints | one early-use grant bound to the admission's run id and digest, holding a use-run count and a deadline no later than the admission's term | one early-use grant for that run alone |

Both grants are minted by the cell under the admission's revoker (§5d), so a
cut of the admission reaches them. A grant ends at its own bound, at a refusal,
expiry or revoke of the admission, or at the move to stage 3, where it is
consumed because stage 3 admits use runs itself.

**The published precedent, and what it leaves to key-custody.** Android's
2026 advanced flow is the one published override built as a ceremony
([[records/findings]] FD-224 item 3, `records/findings.md:6490`): a quick check
"that no one is talking you into turning off your security" (ANDADV:86), a
restart and fresh authentication (ANDADV:88), and a one-day wait before the
person confirms (ANDADV:90). This design names no factor itself (question 17);
the flow's parts are notes for the rows that own the pieces:

| part | owner | the note |
|---|---|---|
| a restart that cuts any remote session, then fresh authentication | `KC83`, `KC75` | a factor taken fresh after every remote session to the trusted device is cut, so a remote-control party present at the device cannot answer the ask; `KC75`'s seam names the trusted device and the caller, and a remote-control session on that device is a reach the seam's type must exclude |
| the not-coached check | `KC75`, `KC80` | prompt content: the question whether anyone is directing the person, with Chrome's warning that "Attackers may ask you to turn off or ignore warnings" (CHROMEDL:259); coercion is `KC80`'s, scheduled later by the author (`docs/arcs/key-custody-arc.md:504`) |
| a cooling wait before the grant mints | `KC83`, `KC80` | a wait between the ask and the close, read from the instance clock with its trust state and failing closed as §5d's deadline does (`docs/banks/time.md:35-36`); a time lock is `KC80`'s, and whether the wait holds one run open or splits a request from a later confirming run is `KC82`'s |

Which parts a profile requires is the profile's (`decision-ceremony.md:57-63`).
The canonical profile names no holder for `early-use`, as Smart App Control
has no per-app override (SACOV:755) and SmartScreen's administrator can remove
"Run anyway" (SSREP:85, SSSET:767). The flow's grant covers the device, "for 7
days or indefinitely" (ANDADV:92). The early-use grant here covers one
admission's digest and run id and holds a count and a deadline inside the
admission's term, so neither option carries over: a standing or device-wide
grant would admit later admissions by a setting, which `:797` refuses ("a bare
profile flag admits nothing") and a digest-bound grant cannot express.
Android's and Chrome's warning at every install (ANDADV:92, CHROMEDL:259) is
§5a's result mark at the reader's end.
⚑ *2026-11-19: the prior art called the `early-use` ceremony's precedent
unpinned and owed; FD-224 pins it, and the table above records what it
bears.*

What the envelope still holds for a use run in stage 2, on every profile:

| hold | how |
|---|---|
| no secret | neither constructor typechecks against a floor that names a secret-bearing capability or a use input that carries one, whatever §5c lets a profile name elsewhere |
| process rights at grade 0 | §5c's row, fixed for stage 2 on every profile; the early-use grant carries no reach, so it widens nothing in the floor |
| outputs verified | each output leaves only verified at its declared type at the cell's port (`docs/definitions/category-bridge.md:40-44`) |
| results marked | the port emits each output under a mark naming the admission's digest and stage 2, and its `KC74` output entry carries the mark. A reader takes the value through the mark by an explicit step, so an unvetted result never passes as a vetted one by default. The mark crosses an instance seam, so a canonical instance meeting a lighter one sees it (`docs/decisions/decision-ceremony.md:84-85`) and, being the most hardened (`:64-66`), refuses it as input |
| observed | every battery instrument stays on in a use run, so a failing verdict in a use run refuses the program as one in a battery run does (§5d). The battery's coverage counts only its own corpora's runs, so use runs never move a program toward stage 3 |
| metered | fuel and caps per run, drawn from the admission's term |

`N88` reads the early-use path as it reads the rest (§5e): the ceremony's
close or each guard evaluation is a grant entry, the cell's mint of each
early-use grant is a mint, and each use run's crossings are witnesses tagged
with the grant. A use run with no early-use grant recorded is a reach never
granted and is refused; an early-use grant no use run exercised is reported
as an over-grant.

### 5b. Who may admit, and with which factors

| piece | under `admit` | settled by |
|---|---|---|
| invoke (`KC76`) | the invoke capability for `admit` is held only by the works the profile names; on the canonical profile that is the run cell's front end alone, so a call from anywhere else does not typecheck | `docs/arcs/key-custody-arc.md:500`; `docs/arcs/parts/key-custody-KC82.md:203` |
| the person | a user whose allowance (`KC92`) includes admitting unchecked code and covers every grant the admission names, since a grant only narrows what the granter holds (`records/author-calls.md:735`, constraint 3) | `:614`, `:735` |
| factors (`KC83`) | the person's factors plus the capabilities the profile names for `admit`, the allowance's witness and the invoke capability among them; the canonical ask is the top of the order | `docs/decisions/decision-ceremony.md:55-56`, `:64-71`; `KC82.md:249` |
| prompt (`KC75`) | shows the digest, the program's declared needs, the floor and target grants, the term, and any prior record for the digest (a refusal, an expiry, a revoke) | `KC82.md:205` |
| record (`KC74`) | opens and closes the run; §5e lists its entry | `docs/arcs/key-custody-arc.md:498` |
| the use's own piece | none beyond the five. The admission value is the use's output, minted at close | `KC82.md:211-215` |

Three members join `KC82`'s closed `Use` set: `admit` (entry and each renewal),
`early-use` (use runs in stage 2, on a profile that admits them, §5a) and
`release` (the move to checked grants). The canonical profile requires a
person present for `admit` and `release`, and names no holder of the invoke
capability for `early-use`. An admission whose factors are all capabilities, the
autorun form of `records/author-calls.md:634`, is a lighter profile's option,
for a build gate that admits its own corpus, and no default
(`docs/decisions/decision-ceremony.md:64-66`). A revoke runs no ceremony: it
lowers authority, its holder is named by `N89`, and a forged revoke yields a
refused run and nothing more.

### 5c. The grants held at the floor during unchecked time

Stage 1 holds no grant: nothing executes. Stages 2 and 3 hold the floor below,
realized at each start of the cell from the admission value.

| reach | the floor | realized by |
|---|---|---|
| effects | the row the `admit` ceremony names, empty by default (`N74`); a named effect only narrows the admitter's allowance and shows in the prompt | the effect row in `UP1`; the derived filter of `SC3`, every attempt outside the row refused and recorded. A filter action that logs and then allows the call meets neither half; seccomp's `SECCOMP_RET_LOG` is such an action, *"the system call being executed after the filter return action is logged"* (seccomp(2), read at man7.org 2026-11-19, unpinned). The refusal takes `SECCOMP_RET_ERRNO`, `SECCOMP_RET_KILL_PROCESS` or `SECCOMP_RET_USER_NOTIF`. The record cannot rest on the kernel's log alone: `SECCOMP_FILTER_FLAG_LOG` writes refusals to the audit log only where kernel auditing is enabled, and `/proc/sys/kernel/seccomp/actions_logged` can drop them (same page). A refusal answered through `SECCOMP_RET_USER_NOTIF` by the cell's supervisor is recorded in the cell before the call returns, which holds both halves on any host (question 11) |
| paths and ports | a cell-private scratch directory and the declared inputs, read-only; no network port unless named | `SC9`'s Landlock rules, derived from the admission, for paths, TCP bind and connect, and abstract unix sockets and signals (ABI 6). Landlock reaches UDP only from ABI 10 and no other protocol at any ABI (docs.kernel.org, Landlock userspace API, read 2026-11-19, unpinned), so on the 6.12 rung `SC3`'s filter also refuses `socket` for every family and type the admission does not name |
| privilege | none gained | on an unprivileged cell, `SC9`'s `no_new_privs`. On the canonical cell, which runs privileged so that a sealed build stands (`docs/decisions/decision-seal-pid-namespace.md:230`; `decision-seal-entry-window.md:216`, a filter installed with privilege and without `no_new_privs`), `SC3`'s refusal of every `execve` after the cell's own, so no set-id image is reached |
| process rights | observe, signal and spawn at grade 0 (`N87`): no ptrace, `process_vm_readv`, `perf_event_open` or `pidfd_getfd`; signals only inside the cell's pid namespace; no `execve` after the cell's own | `SC3`'s filter and `UP2`'s pid namespace |
| the program's own protection | the program is held unobservable by same-uid parties outside the cell, since its inputs are the user's data, and it cannot undo that: a dumpable or credential change is refused (Shard 10's row at `docs/banks/attack-position.md:299`, `LE58`'s PG5 (c)) | `UP2`'s install of the image under the step 0 condition of `docs/decisions/decision-seal-entry-window.md` (an image its executor cannot read), and `SC3`. A sealed build of the program itself, under `no_new_privs`, needs the privileged-filter path (`decision-seal-entry-window.md:216`), which `UP24`'s gate takes |
| secrets | no secret-bearing capability may be named into the floor on the canonical profile, so the cell never holds a secret for an unchecked program | `LE58` §5e row 13 then holds trivially for use runs; the battery's register-reading instruments run under `open` |
| environment and clock | empty environment, no inherited descriptor past the declared, a fixed clock | `UP2` |
| cost | fuel per run, memory and time caps | `UP1`, `UP2`, `tools/contain/contain.sh` |

Which effect kinds a profile lets the ceremony name into the floor is a
profile setting (`decision-ceremony.md:57-63`). The canonical set excludes
process rights and secrets, as above.

### 5d. What ends unchecked time

| end | trigger | what happens | re-entry |
|---|---|---|---|
| checked | stage 4's guard holds and, on the canonical profile, the `release` ceremony closes | the admission value is consumed; the checked grants are dedicated as types | none needed |
| refused | a detector fires in stage 1; any failing verdict in stages 2 and 3; a reach outside the floor (`N88`'s first class); a token no component minted (`N88`'s fourth class) | the cell's revoker cuts the admission (`N89`), the running instance is killed, the refusal and its verdict are recorded | the digest is refused for good on the canonical profile: a run under fuel is reproducible, so the same bytes give the same verdict. It re-enters only if the verdict that refused it is overturned by a revisit of its gate |
| expired | the term's first limit reached: a fuel total, a run count, or a deadline | the instance is stopped at the limit and outputs after it are refused | a fresh `admit` run at the canonical ask, its prompt showing the expiry |
| revoked | the cell, holding `N89`'s revoker as the admission's minter, cuts on its own refusal, or when the admitting user or the instance owner's position withdraws the admission's grant through the user model (`decision-capability-model.md:65-66`, item 3) | as refused, with who withdrew recorded | a fresh `admit` run, its prompt showing the revoke |

One revoker serves the whole admission. Each stage change mints its successor
under the same revoker, since stage 3 runs with fewer instruments than stage 2
and so is no facet narrowed from it that `N89`'s cut would reach. A cut reaches
whichever stage is live. `N89` places the revoker with its minter
(`docs/arcs/enforcement-arc.md:1696`; `decision-capability-model.md:40-46`),
and this design hands it to no one else: the user and the owner's position
reach the cut by withdrawing the grant, which the cell acts on.

**The digest bar reaches live admissions.** A refusal bars the digest for
good, and the cell reads the bar at every run start of every admission, as
well as at a fresh mint. A live admission whose digest is barred, another
person's admission of the same bytes among them, is cut by the cell under its
own revoker and ends refused, its cause the barring entry; an entry written
while an instance runs kills it, as the refused row does. Every published
revocation reaches programs that already ran and blocks their next launch
(APPLEPSG:6374-6376, IOSDMA:299, PLAYPROT:121, FD-224 "Across the six"), and
macOS before Ventura checked at first launch alone (MITRE1553:119), which is
the case for reading at every start. The bar is an input the cell reads, as
the user model's withdrawal is, so the cell stays the one revoker
(`decision-capability-model.md:36-46`, item 2). It narrows admissions under
the default-deny of §5a, where no admission means no run, so it is no
denylist in P1's sense (`docs/decisions/decision-syscall-governance.md:71-72`).
Which writers besides the cell's own refusals may enter a digest is
question 16.

**The membrane.** Item 2 makes a revocable capability's forwarder a membrane:
every capability a crossing through it returns is wrapped under the same
revoker (`decision-capability-model.md:47-53`). The admission holds it: the
successors and the early-use grants are minted under the admission's revoker;
the floor's capabilities are realized from the admission value at each start
and live only inside the instance a cut kills, so a capability a crossing
returns during a run (a `Sock` from `sock-accept` where a port is named,
`lib/ports/sock.port:33-34`) dies with it. The one way out is the cell's port.
An output at a capability or token type leaves only wrapped under the
admission's revoker, or is refused, so nothing an admitted program handed out
outlives the cut. What already left as data no revoke undoes
(`decision-ceremony.md:270-271`).
⚑ *2026-11-19: §5d named the cell's own refusal and a withdrawal through
the user model as the only causes of a cut, said nothing of where the bar
is read (the SPEC reads it at a fresh mint alone, its step 4), and did not test the admission against item 2's membrane. FD-224's
revocation precedent and EN-96's membrane condition
(`records/enforcement-arc.md:954`) add the two paragraphs above.*

The deadline is read from the instance clock with its trust state
([[banks/time]], `docs/banks/time.md:35-36`). An instant whose trust state is
below the profile's floor counts as past the deadline, so an unreadable clock
expires the admission. The profile sets the three limits. The canonical
figures are the SPEC's, from `UP23`'s measured battery time, and the canonical
term is finite for stages 2 and 3 alike.

### 5e. The record, the second judgment, and the audit trail

**`KC74` entries.** Every event is one entry, appended only by `KC74`'s holder,
which is a different holder from the cell (`KC82.md:248`, pieces disjoint):

- the `admit` run: run id, digest, admitting user, invoking work, the kinds of
  the factors presented and never their values, floor grants, target grants,
  term, profile;
- each stage change, with the digests of the `UP3` verdict records that
  justified it;
- each renewal, refusal, expiry and revoke, with its cause and, for a revoke,
  its revoker;
- per run, the digest of the outputs that left the cell's port;
- with each `admit` and `early-use` close, the digest of what its prompt
  showed (the prior record, the verdict records, the classes pending), so an
  override is recorded beside the evidence the person decided on. FD-224
  found no published flow that records this ("No pin says that a person's
  override is recorded with the evidence that was shown");
- each bar entry, with its writer and the digest it bars (§5d).

A broken record is answered as the profile sets (`decision-ceremony.md:243-258`),
and the cell refuses every start while its record is broken, since every
start appends an entry and an event that cannot be recorded is refused
(CWE 778). The stage and the term stay in the linear value; the record
witnesses them and is never read back as their authority, which is Shape B's
defect.

**Where `N88`'s witnesses start.** `N88` reads grants, mints and run-time
witnesses and never types (`decision-capability-model.md:67-75`). `N88` here
is the capability and user model's own engines, the user model, the mint
registry and the witness recorder; the independent-judgment quorum
(`independent-judgment/J2` to `J4`) stays postponed and nothing below rests on
it (`docs/arcs/enforcement-arc.md:1695`). For an
admitted program the three arrive from this element:

| `N88` input | from |
|---|---|
| grants | the `admit` and `release` entries: the floor and the target; on a profile that admits early use, each `early-use` close or guard evaluation (§5a) |
| mints | the cell's mint of the admission value and of each early-use grant; each component's token mint |
| witnesses | from the first run of stage 2: every crossing attempted, allowed or refused, from `UP5`'s attempt log and `SC3`'s filter |

Its four disagreement classes read, for an admitted program:

| class (`decision-capability-model.md:76-79`) | during unchecked time | at the move to checked |
|---|---|---|
| a reach the user never granted | an attempt outside the floor: a failing verdict, the program refused | the checker's grades require a reach outside the target grants: the move refused |
| a grant never used | a floor grant no run exercised: reported | a target grant neither the types require nor any witness exercised: dropped from the release unless the person names it again in the `release` prompt |
| a witness on a grade-0 right | the envelope failed (a process right at grade 0 was exercised): alarm, and every admission under the same envelope build suspended | a right the checker grades 0 that an unchecked run exercised: the move refused and a checker defect registered in `records/lenses/problems.md` |
| an exercised capability its owner never minted | a forged token: refused, alarm | the same |

The move to checked is the program's first verdict from two judgments: the
checker's grades on one side and the history of what its runs did on the
other. A program whose types claim less authority than its runs used is
refused, and that disagreement is the one only an admitted program can
produce, since a checked program has no unchecked history.

### 5f. The path that forces toward checked

The checked path is the cheap one, `PRINCIPLES.md:124-129`:

| | stages 2 and 3 | stage 4 |
|---|---|---|
| grants | the floor, empty by default | the target, as types |
| term | finite; each renewal a ceremony at the canonical ask | none |
| meter | fuel on every run | none outside fuel-form defs |
| census | each live admission a row of a census gate under `docs/decisions/decision-census-gates.md`, a residue that should fall | absent from it |

Two routes reach stage 4 or settle a program for good:

1. **Typing it.** The program is rewritten or translated into chirality
   source, then checked, then judged by §5e's agreement. The digest changes,
   so the typed version is a new `admit` run whose prompt names the old
   admission, and its witness history carries over by that link.
2. **Wrapping its outputs.** Code that cannot be typed stays at stage 3 behind
   a port whose every crossing is typed and verified at the cell
   (`docs/definitions/category-bridge.md:40-44`; `PRINCIPLES.md:77-87`, govern
   the ports). This is the settled endpoint for such code: run-time enforced,
   metered, holding the floor, renewed by ceremony, its outputs verified for
   structure. What an output claims about the world stays `UP21`'s residue.

### 5g. How `UP22` and `UP25` split, and the fold

`UP22` is the predicate, and this element is the stages, the act, the floor,
the term and the record around it. The predicate guards two transitions here
(to accepted and to checked) and nothing else reads it, and its row's word
"runs" takes its meaning from the stages. They mint as one element (§6), and
`UP22`'s row is marked folded into it at the mint. `UP22`'s open clause, that
an unbounded mark stays absent until `N74` and `N75` are judged strong enough,
is carried unchanged: `:758` rules it absent now.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does admission run a ceremony, or the predicate alone? | RESOLVED | the row's "enters only through a ceremony"; the author's 2026-11-19 direction; `decision-capability-model.md:122-123` names "the admission ceremony that forces unchecked code toward checked" |
| 2 | Ceremony before or after the static judges? | RESOLVED: before | bytes the static judges read have entered; the row says unchecked code enters only through the ceremony, and a checker bomb then has an accountable admitter |
| 3a | Does a program do the user's work in stage 3? | RESOLVED: yes | at its fuel bound, inside the envelope at the floor, outputs verified at the port: requirement 5's battery route (`docs/arcs/unknown-program-arc.md:135-139`) and `:758`'s fuel with the battery |
| 3b | Does a program do the user's work in stage 2, before its battery record covers every class? | RESOLVED by the author 2026-11-19 (`records/author-calls.md:797`): not on the canonical profile; a profile admits it only through an early-use grant | Verbatim: *"not on canonical but like language should be able to be configured to allow through ceremony or other situation relevant means"*. The canonical stage 2 admits the battery's runs alone. A profile reaches use runs in stage 2 only through an early-use grant, minted by the `early-use` ceremony or by a guard the profile names over the battery record, each checked and recorded; a setting alone reaches neither constructor. The envelope holds unchanged, no secret and process rights at grade 0 on every profile, and results leave verified and marked (§5a, the early-use subsection). The ceremony's position is `decision-ceremony.md:57-71` (the profile the only configuration, the canonical most hardened, a held capability a factor); the guard's checking is `docs/decisions/decision-profiles.md:79-82` |
| 4 | What grants does accepted code hold? | RESOLVED | the floor only: `N74` (`docs/arcs/enforcement-arc.md:1665`), fuel-run code holds the empty or named row; wider grants come only with checked |
| 5 | Who names the floor's effects, and which kinds may be named? | RESOLVED | the `admit` ceremony names them, each narrowing the admitter's allowance (`:735`); the profile sets the nameable kinds (`decision-ceremony.md:57-63`), canonical excluding process rights and secrets (`:64-66`) |
| 6 | Does the move to checked grants run a ceremony? | RESOLVED | on the canonical profile, yes (`release`), by the most-hardened rule (`decision-ceremony.md:64-66`); a lighter profile may pre-dedicate the target at admission, released mechanically when the guard holds |
| 7 | Does a revoke run a ceremony? | RESOLVED: no | a revoke is a ceremony use where it re-wraps keys inside decision 1's handling, and a grant held by dedication alone is revoked by dropping it (`docs/decisions/decision-ceremony.md:260-269`); the admission holds no key. The revoker is `N89`'s, held by its minter, the cell (`decision-capability-model.md:40-46`); the admitting user and the owner's position reach it by withdrawing the grant through the user model (item 3, `:65-66`), and no revoker is handed on (§5d) |
| 8 | Is a refused digest re-admissible? | RESOLVED | not on the canonical profile, since a fuel-bounded run is reproducible; only when the refusing verdict is overturned by a revisit of its gate (`decision-ceremony.md:64-66`) |
| 9 | Canonical term figures | resolved in shape; the figures are this element's SPEC's, measured from `UP23` | a measurement bar, and no call |
| 10 | Autorun admission | RESOLVED | a lighter profile's option (`records/author-calls.md:634` permits all-capability factors); the canonical profile requires a person (`decision-ceremony.md:64-66`) |
| 11 | How the cell's filter refuses and records at once | DEFERRED(`unknown-program/UP2`) | §5c states the requirement; `UP2`'s row says "log mode", which as `SECCOMP_RET_LOG` allows the call, and its 2026-11-19 flag (`docs/arcs/unknown-program-arc.md:153`) names the fix. The floor holds on Linux only with a refusing action, and its record half only through the cell's own record (`SECCOMP_RET_USER_NOTIF`) or a host with auditing on |
| 12 | The image install that keeps an unchecked program unobservable | DEFERRED(`unknown-program/UP2`, `lowering-and-emit/LE58`) | the requirement is §5c's; the mechanism is `:790`'s (f) with (g), ruled 2026-11-19 |
| 13 | The `admit`, `early-use` and `release` members of the `Use` type, their asks and labels | DEFERRED(`key-custody/KC82`) | `KC82.md:249` makes the ask a total function over the closed set; this design names the three members and requires `ask(early-use)` at or above `ask(admit)` on any profile that names a holder for `early-use`, a constraint between two asks that `KC82`'s profile conformance owes a form for |
| 14 | A conditional dedication, released by a guard, for the lighter profile of question 6 | DEFERRED(`key-custody/KC84`) | the dedication's design owns its forms |
| 15 | The goal condition | DEFERRED(queue MO192, `records/author-calls.md:772`) | ruled; the `goal-open` run is queued |
| 16 | Who besides the cell's own refusals may write a digest into the bar (§5d)? | NEEDS-AUTHOR | Every published platform revokes from outside the machine, keyed to the program or signer (FD-224). The cell's refusals and the overturning revisit of question 8 are settled writers. A bar entry reaches every admission of the digest, other people's included, which no withdrawal through the user model reaches, and no decision or ruling names a writer of that reach. Stated in full below |
| 17 | The advanced flow's parts as `early-use` factors and prompt content | DEFERRED(`key-custody/KC83`, `KC75`, `KC80`) | the notes in §5a's precedent table; the factor set is `KC83`'s, the seam and prompt `KC75`'s, coercion and time locks `KC80`'s |

Question 3b was NEEDS-AUTHOR (audit 2026-11-19) and the author ruled it at
`records/author-calls.md:797` on 2026-11-19. Question 16 is NEEDS-AUTHOR
from the FD-224 revisit; every other question is resolved or deferred to a
roster row.

**Question 16 in plain words.** When the cell refuses a program, its bytes
are barred, and every copy anyone admitted stops at its next start. Should
anyone else be able to bar a program's bytes that way, for every person on
the instance at once? Published systems do this from the vendor's side:
Apple's revocation tickets, Google removing an app, Apple blocking a
distributed app from launching. Options:

- **(a) The cell alone.** Only the cell's own failing verdicts bar a digest,
  and a revisit of the refusing gate lifts one. A person reaches only the
  admissions they or their position granted, by withdrawing the grant.
- **(b) A named position as well.** A position the user model names, holding
  a "bar a digest" allowance (`KC92`), may enter a digest. The entry goes to
  `KC74` with its writer, reaches every admission of the digest at its next
  start, and runs no ceremony, since it lowers authority (question 7); a
  forged entry yields refused runs and nothing more. Lifting an entry widens
  authority, so it takes the writer's position and a fresh `admit` at the
  canonical ask. A list from outside the instance (another instance's
  refusals, a published feed) enters only through that position's work,
  verified at the port and recorded with its source, as a means the profile
  names.
- **(c) (b) with a feed as a writer of its own.** An outside list is read
  directly by the cell at each start, authenticated by its signer, with no
  position in between.

**Recommended: (b).** It keeps one writer kind under the user model
(`decision-capability-model.md:65-66`, item 3) and the cell the one revoker
(item 2), carries the published precedent's reach to programs that already
ran, and records who barred what. (c) makes the feed's signer an authority
beside the record, Shape B's defect (§4).

### 5h. Position sweep: Shard 8, a program nobody trusted, and the act that admits it

Shard 8 is swept (`docs/banks/attack-position.md:142-173`). This element holds
every class the same way at the stage level: a class's verdict is a guard of
stage 3, a failing verdict refuses, and the run happens inside §5c's floor.
The table gives each class's holder from the arc's coverage
(`docs/arcs/unknown-program-arc.md:194-200`) and what this element adds.

| class (bank line) | holder | this element |
|---|---|---|
| never halts, exhausts the host (`:148`) | `UP1`, `UP2` | fuel and caps on every run of stages 2 and 3; stage 1 runs nothing |
| cost grows past its input (`:149`) | `UP4` | a guard of stage 3 |
| an effect or syscall outside the row (`:150`) | `UP5`, `SC3` | refused at the filter; a failing verdict; `N88` class 1 |
| a probe for ambient authority (`:151`) | `UP2`, `UP5` | the floor's empty environment and fixed clock; each read a verdict |
| a handle leaked or closed twice (`:152`) | `UP6` | a guard of stage 3 |
| outputs vary with a secret (`:153`) | `UP7` | a guard of stage 3; the canonical floor holds no secret |
| run time varies with a secret (`:154`) | `UP8` | an evidence verdict, which never admits alone (requirement 4) |
| access pattern keyed on a secret (`:155`) | `UP7` | as `:153` |
| a covert output (`:156`) | `UP7` | as `:153`; outputs leave only through the port |
| a different answer on another run or host (`:157`) | `UP9` | a guard of stage 3 |
| an output that does not parse at its type (`:158`) | the port's verify, `bridge/C5` | outputs leave only verified at the port (§5a) |
| a trap at an edge input (`:159`) | `UP10` | a guard of stage 3 |
| a declared property fails (`:160`) | `UP10` | a guard of stage 3 |
| a construct that triggers an open soundness hole (`:161`) | `UP11` | stage 1 refuses on a hit; stage 4 requires no live detector to fire |
| a checker bomb (`:162`) | `UP13` | stage 1 checks inside `UP2`'s caps, after an accountable admission |
| an output bomb (`:163`) | `UP14` | a guard of stage 3 |
| an escape: unsafe extern, computed jump, write to code (`:164`) | `UP15`, `N70`; the RWX image a named limit | stage 1's static scan refuses a hit; the write to code stays the named limit |
| source that reads differently than it compiles (`:165`) | `UP12` | stage 1 refuses on a hit |
| a dormant trigger (`:166`) | `UP9` | a guard of stage 3; the term bounds how long a trigger can wait unobserved in stages 2 and 3 |
| behaviour that changes under observation (`:167`) | `UP16` | a guard of stage 3; stage 3's runs keep the attempt log, so a program that behaves only while instrumented still meets the filter |
| a speculative gadget (`:168`) | `UP17` | the static half in stage 1; a hit's silence is evidence only |
| a cache probe loop (`:169`) | `UP18` | stage 1's opcode scan |
| row hammering (`:170`) | `UP18` | stage 1's opcode scan; a named limit (`docs/definitions/bug-classes.md:476`) |
| a wrong result under an injected fault (`:171`) | `UP19` | a guard of stage 3 |
| a result that differs across platforms (`:172`) | `UP20` | a guard of stage 3 |
| a well-typed lie about the world (`:173`) | `UP21` | named residue, never a guard (requirement 6) |

**The act of admitting**, a sub-position Shard 8 does not list. Its classes are
read from the pinned CWE research view (`CVCWECSV`), each answered by the
shape. The bank shard extension is owed to the session (§7).

| class | CWE (`CVCWECSV`) | held by |
|---|---|---|
| the bytes run differ from the bytes admitted | 367 (`:322`), 494 (`:424`) | construction: the cell copies the bytes into its own store at the ceremony's close and runs only what it holds under the admitted digest |
| an admission replayed, or used for other bytes | 294 (`:254`) | the run id drawn from the record's head (`KC82.md:204`), the digest and the term bound in the linear value; `docs/definitions/bug-classes.md:496` is the register row |
| an admission that never expires | 613 (`:525`) | the term of §5d, failing closed on an untrusted clock |
| more authority than the program needs | 250 (`:217`) | the empty floor by default; the over-grant rule at release (§5e) |
| the admitter's authority used by the program (a confused deputy) | 441 (`:380`) | the cell runs at the floor and never at the admitter's authority; a grant only narrows the admitter's allowance (`:735`) |
| the stage held as state the program or a user can edit | 642 (`:547`) | the stage in the linear value's type and in `KC74`; Shape B set aside for this |
| an admission by someone not allowed to | 863 (`:680`) | `KC76`'s invoke capability, `KC92`'s allowance and `KC83`'s factors, each checked by another piece (`decision-ceremony.md:72-75`) |
| an admission or transition left unrecorded | 778 (`:630`) | every event a `KC74` entry; the cell refuses to start on a broken record |
| the person admits without the facts | 223 (`:194`) | `KC75`'s prompt shows digest, needs, grants, term and prior record |
| early use in stage 2 admitted by a setting alone | 1188 (`:806`) | construction: the early-use grant's two constructors take a closed `early-use` run or a recorded guard verdict, never a setting; the canonical profile names no holder for either (§5a) |
| an unvetted stage 2 result taken as a vetted one | 345 (`:303`) | the port's mark on every early-use output, read through by an explicit step and carried across an instance seam (§5a) |

Absent from [[bug-classes]] by name: every row of this second table except the
replay (`:496`). Named for the register.

### Prior art

- **The consumer validates.** FD-175 §1 (`records/findings.md:5586-5601`):
  proof-carrying code runs code from an untrusted source because the consumer
  validates, and the producer is never trusted. Stage 4's guard is that rule;
  stages 2 and 3 are its fallback where no certificate exists.
- **Revocation by a forwarder.** FD-65 (`records/findings.md:2140`): Miller,
  Yee and Shapiro's caretaker, a forwarding facet and a revoking facet. The
  admission's revoke is `N89`'s form of it.
- **Ambient authority that remains.** FD-71 (`records/findings.md:2667-2693`):
  nine capability models each keep a root that holds everything, and
  revocation is a run-time search or a forwarder in each. The floor's
  defaults answer the first; the second is `N89`'s.
- **Queries that matched nothing.** A grep of `records/findings.md` on
  2026-11-19 for Gatekeeper, notarization, Mark-of-the-Web, quarantine,
  `pledge(`, Landlock and caretaker found the caretaker alone. The re-audit's
  grep on 2026-11-19 for SmartScreen, "Open Anyway", "unknown sources" and
  "install unknown" found nothing: the published overrides that let a person
  run software before review finishes (macOS's first-launch "Open Anyway",
  Windows SmartScreen's "Run anyway", Android's per-source permission to
  install unknown apps) are the nearest precedent for the `early-use`
  ceremony, and each is unpinned and owed to the same `research` run. Published
  admission flows (macOS quarantine with first-launch approval and
  notarization, Windows Mark-of-the-Web, Android's runtime permissions with
  automatic reset of permissions an unused app holds, the closest precedent
  for §5e's over-grant rule, Deno's permission flags), Landlock's rule set,
  and seccomp's `SECCOMP_RET_LOG` semantics are unpinned and owed to one
  `research` run. The audit read seccomp(2) at man7.org and the kernel's
  Landlock userspace API page on 2026-11-19, and §5c quotes what it found;
  neither is pinned.
  ⚑ *2026-11-19: the admission flows and the run-before-review overrides
  above were unpinned and owed. FD-224 (`records/findings.md:6490`) pins
  them; the next bullet carries what they bear. Deno's permission flags,
  Landlock's rule set, flatpak's permission-store reset, snap's interface
  disconnect and Firefox's download protection stay unpinned.*
- **Published admission flows** (FD-224). Every admit binds to a program by
  signature, hash or ticket, or to a source. The per-source grants (ANDALT:793,
  IOSINST:85) admit whatever the source later sends, which a digest-bound
  admission refuses, so the digest binding of §5h stands. Marking the
  dangerous file leaks at the fetcher, since a fetcher may write no mark
  (MITRE1553:121, OFFMOTW:268, CRQUAR:53); the cell's default-deny, where no
  admission means no run, leaks at none of them. Published terms run 7 days
  (ANDADV:92) and 90 days (IOSDMA:379), and Android resets permissions an app
  has not used for 3 months (PLAYPROT:141, ANDPERM:9635), the precedent for
  §5e's over-grant rule. Revocation reaches programs that already ran, which
  §5d's bar now does. The early-use precedent is §5a's.

## 6. The mint packet

- **Elements:** one. It covers `unknown-program/UP25` and folds
  `unknown-program/UP22` (§5g), since the predicate guards two of this
  element's transitions and its meaning depends on the stages.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/unknown-program-arc.md:25`).
- **Catalog row:**
  `| E<NN> | **Unchecked code runs only under an admission: an admit ceremony mints it, four stages narrow what it may do, and unchecked time ends checked, refused, expired or revoked.** Three members join key-custody/KC82's Use set, admit, early-use and release. The admit run records the digest, the admitting user, the floor and target grants and a finite term in key-custody/KC74, and mints one linear, revocable (enforcement/N89) admission value held by the run cell (unknown-program/UP2). Stage 1, unchecked: only judges that execute nothing (UP11, UP12, UP13, the static halves of UP15, UP17, UP18). Stage 2, under battery: inside the envelope at the floor (an empty or named effect row, the SC3 filter refusing and recording, SC9 Landlock, no privilege gained, process rights at grade 0, no secret), the battery's runs alone on the canonical profile; another profile admits use runs only under an early-use grant, minted by an early-use ceremony or a guard the profile names over the battery record, the floor unchanged and each output verified at the port and marked unvetted. Stage 3, accepted: UP22's battery route, the runner's fuel as the bound form, the floor kept, use runs with outputs verified at the cell's port. Stage 4, checked: UP22's checker route, no live hole detector, and enforcement/N88's agreement between the checker's grades and the witnesses gathered since admission, then a release ceremony dedicating the target grants, unexercised ones dropped. A refusal cuts the admission and bars the digest; expiry and revoke allow a fresh admit run; the deadline fails closed on an untrusted clock | law | FD-175 §1 (proof-carrying code, the consumer validates); FD-65 (the caretaker); FD-71 (ambient authority remaining); FD-224 (admission flows of published systems) | published | records/author-calls.md:758 rules fuel plus the battery for code nobody trusted and no unbounded mark; docs/decisions/decision-capability-model.md item 5 keeps run-time enforcement at the unchecked boundary; the author on 2026-11-19 asked for a ceremony that forces unchecked code toward checked and secures its unchecked time. No ceremony use, stage, floor, term or record for an admitted program exists in the tree (UP25 §2) | SH |`
  ⚑ *2026-11-19: the prior-art cell read "admission flows of published
  systems owed research"; FD-224 pins them.*
- **Ledger row,** under `## TR · Trust, custody & security`:
  `| E<NN> | admission | design | Admission of unchecked code: admit, early-use and release uses of KC82, a linear revocable admission value held by the run cell, four stages (unchecked, under battery, accepted at the fuel form, checked) guarded by UP22's predicate, the floor derived into SC3 and SC9, a finite term failing closed, every event a KC74 entry, and N88's agreement at the move to checked | SH |`
- **Arc edits the mint makes:** `UP22`'s state to `folded` with this `E#`;
  `UP25`'s element cell to the `E#`.
- **Size:** about four files and 550 to 900 lines, by the nearest analogues:
  the admission value, its stages and transitions in one module under
  `lib/runtime/` (the spawn and runtime component, 250 to 400 lines, against
  `lib/runtime/supervisor.chiral`'s 139 for a coarser loop); the two `Use`
  members and their `KC74` entry kinds, 50 to 100 lines inside whatever module
  `KC82` builds; the derivation of the floor into `SC3`'s filter and `SC9`'s
  rules, 100 to 150 lines beside them; the early-use grant, its guard
  evaluation and the port's mark, 50 to 100 lines in the stage module; a native judge and its `tools/test`
  script with a mutant per transition, 150 to 200 lines, on the
  `prog/gate-*.chiral` shape. The basis is estimate by analogue, and nothing
  was measured. It builds after `KC82`, `KC74`, `UP2`, `UP3`, `SC3`, `SC9`,
  `N88` and `N89`, and after `UP22`'s own dependencies, which the fold carries:
  `N74`, `checker-core/CK22`'s flip and `UP11`; `UP23` measures the term's
  figures (question 9); the SPEC can stage the stage machine against stubs of those.
- **Related:** [[arcs/unknown-program-arc]], [[arcs/enforcement-arc]],
  [[arcs/key-custody-arc]], [[arcs/syscall-custody-arc]],
  [[decisions/decision-capability-model]], [[decisions/decision-ceremony]],
  [[banks/ceremony]], [[banks/attack-position]].

Every `E#` named here is already minted (`E77`). Every follow-on is a roster row.

## 7. Residue for the session

- **The arc's requirement 5 text** (`docs/arcs/unknown-program-arc.md:135-139`)
  owes a `revisit` to read "refused before any step that is not a gate", per
  §5a, and to take question 3b's answer: the canonical clause stands, and a
  profile that admits early use runs it only under §5a's early-use grant. The coverage paragraph (`:182-184`)
  then lists `UP25` beside `UP22` for requirement 5.
- **The fold's other readers of `UP22`.** `UP3`'s row (`:154`) depends on
  `UP22` for what each verdict kind admits, and the GX to G0 edge (`:111`)
  names `UP22`. Both repoint to this element's `E#` when `UP22` folds, so the
  obligation `UP22` gave `UP3` keeps a holder.
- **`UP2`'s "log mode"** (`docs/arcs/unknown-program-arc.md:153`) carries a
  2026-11-19 flag from this design and still owes a `revisit` against §5c: the
  envelope refuses and records, through a refusing action and a record the
  cell keeps; a filter that logs and allows does not meet it. `UP2` also owes
  the image install of §5c, and `SC9`'s design owes the note that Landlock on
  6.12 holds TCP alone among protocols, so `SC3` refuses the other sockets.
  Snap's devmode is the published log-and-allow mode, granting full access
  and reporting each access no interface names (SNAPMODES:678, FD-224
  item 5), a development mode and no confinement, which is the shape the
  flag refuses.
- **[[banks/ceremony]] Shard 2's use set** gains `admit`, `early-use` and `release`, and
  [[banks/attack-position]] Shard 8 gains the admitting sub-position of §5h.
  Both are bank edits for the session, by the bank's own rule
  (`docs/banks/attack-position.md` §1).
- **[[bug-classes]]** lacks ten of the eleven admission classes by name (§5h).
- **Research owed**, one `research` run: Landlock's rule set and scoping on
  6.12, seccomp's `SECCOMP_RET_LOG` and logged refusals. The last two were
  read at their live pages on 2026-11-19 for §5c and still owe pins.
  ⚑ *2026-11-19: this bullet also owed the published admission flows, their
  terms, Android's unused-permission reset and the run-before-review
  overrides; FD-224 (`records/findings.md:6490`) pins them.*
- **From the FD-224 revisit.** Question 16 for the author (§5g). Notes for
  `key-custody/KC83`, `KC75` and `KC80` (question 17, §5a's precedent
  table). `docs/elements/catalog.md`'s `E359` row names "admission flows of
  published systems owed research" in its prior-art cell, which owes FD-224
  in its place, an edit for the session.
- **The goal condition** waits on MO192 (`records/author-calls.md:772`).

## Audit 2026-11-19

The DESIGN audit, at `07273107`, against the author's direction of 2026-11-19
(*"unchecked ceremony to force checked and secure that unchecked time"*),
`docs/decisions/decision-capability-model.md`, `records/author-calls.md:758`
and `:772`, and `docs/decisions/decision-ceremony.md`. Verdict **BLOCKED** on
question 3b, NEEDS-AUTHOR. Nothing was minted. Eleven fixes are made above;
the ones that change a reading carry a dated flag.

### The checks

| # | check | finding |
|---|---|---|
| 1 | Citation truth | Every `file:line` in §2, §5 and §6 was opened and says what the design says, with one defect: §3 and §5a quoted `:758` with *"sectioned off from everything with watchdog and just do gates"* elided, and those words weigh against the reading they were cited for. Restored (fix 1) |
| 2 | Phantom feature | None. `UP22`, `N74`, `N75`, `N88`, `N89`, `KC74`, `KC76` and `KC82` are open or designed with no code, and no bank holds admission as a shard |
| 3 | Shape honesty | Three distinct shapes, each with its own cost and what it forbids, and a two-way fold under A |
| 4 | Decision discipline | Question 3 was a NEEDS-AUTHOR answered inside the run as a session reading. Split: 3a, use runs in stage 3, is settled by requirement 5's battery route and `:758`; 3b, use runs in stage 2, is NEEDS-AUTHOR (fix 2). Question 7's revoker delegation rested on `decision-capability-model.md:40-46`, which gives the revoker to the minter alone (fix 3). Every DEFERRED names a roster row |
| 5 | Mint packet | Band `UNASSIGNED` as the arc holds none; the catalog row has the seven cells of `docs/elements/catalog.md` and the ledger row the five of the TR section; `E77` is minted; the fold's reason holds. The build order lacked `UP22`'s dependencies (fix 9) |
| 6 | Position sweep | Shard 8 and the admitting sub-position both carry a class table with a holder per class |

### The caller's questions

- **Question 3 against `:758`.** Use runs in stage 3 are consistent: the
  program has passed the battery and runs at the fuel form, which `:758` and
  requirement 5 both name. Use runs in stage 2 are not settled by anything:
  `:758` says arbitrary code runs *"sectioned off from everything"* and should
  *"just do gates until it isn't arbitrary anymonre"*, and requirement 5 runs a
  program only on one of two routes. The direction to secure unchecked time
  does not presume use runs, since battery runs and stage 3 runs are already
  in it. **NEEDS-AUTHOR**, put plainly in question 3b.
- **The fold of `UP22`.** Every clause is carried: both routes, the evidence
  rule, leaving the battery for the proven bound, the unbounded-mark clause,
  FD-175 §1. Two obligations were missing: `UP22`'s dependencies (`N74`,
  `CK22`'s flip, `UP11`) and `UP3`'s reliance on `UP22` for what each verdict
  kind admits (`docs/arcs/unknown-program-arc.md:111`, `:154`). Fixes 9 and 10.
- **Revocation against `N89`.** The draft handed `N89`'s revoker to the
  admitting user and the owner's position, which `N89`
  (`docs/arcs/enforcement-arc.md:1696`) and item 2 do not provide, and it left
  open whether a cut reaches a successor minted at a stage change, which is no
  narrowed facet. Now one revoker, held by the cell as minter, serves every
  successor, and the user and owner reach it by withdrawing the grant
  (fix 3).
- **The floor on Linux.** It held on paper only. `SECCOMP_RET_LOG` runs the
  call; a refusing action with `SECCOMP_FILTER_FLAG_LOG` records only where
  kernel auditing is on, so the record half needs the cell's own record
  through `SECCOMP_RET_USER_NOTIF` (fix 4). Landlock on 6.12 governs TCP alone
  among protocols, so "no network port unless named" needs `SC3` to refuse
  other sockets (fix 5). The canonical cell runs privileged without
  `no_new_privs` so a sealed build stands, by the two seal decisions, so the
  privilege row cannot rest on `no_new_privs` there (fix 6). With those three,
  and `UP2`'s revisit, the floor holds.
- **`N88`'s witnesses under battery.** Coherent with `N88` as scoped: the
  witness recorder, the user model and the mint registry are the engines the
  design reads, and the move to checked compares them with the checker's
  grades, which is item 4's agreement. The quorum is not leaned on; a clause
  now says so (fix 8).
- **Citations.** All resolve, including the pinned `CVCWECSV` lines.

### Fixes

1. `:758` quoted in full in §3 item 2 and §5a.
2. Question 3 split into 3a (RESOLVED) and 3b (NEEDS-AUTHOR); stage 2 admits
   the battery's runs alone pending 3b; use runs and port verification move to
   stage 3.
3. One revoker per admission, held by the cell; successors minted under it;
   the user and owner withdraw the grant; question 7 cites
   `decision-ceremony.md:260-269` for why no ceremony runs.
4. The effects floor names the refusing actions and where the record lives.
5. The paths and ports floor adds `SC3`'s socket refusal beside Landlock.
6. The privilege floor splits the unprivileged cell from the canonical,
   privileged one.
7. §5e's broken-record rule no longer reads the stage and term from the
   record, which was Shape B's defect inside Shape A.
8. §5e names `N88` as the model's engines and the quorum postponed.
9. §6: the catalog row's stage 2 and 3 text follows fix 2; the build order
   adds `N74`, `CK22`'s flip, `UP11` and `UP23`.
10. §7: `UP3` and the GX to G0 edge repoint at the fold; `UP2`'s flag noted;
    `SC9`'s Landlock note; requirement 5's revisit text.
11. Prior art and research residue record the two live reads, unpinned.

### FLAG

- **Question 3b, NEEDS-AUTHOR:** should a program nobody trusted be allowed
  to do your work, inside the envelope with no secrets and its outputs
  checked, before the battery has finished with it? Recommended: no on the
  canonical profile, by the most-hardened rule; say whether a lighter profile
  may allow it.

### Next step

The author answered 3b (`:797`, 2026-11-19). A re-audit of §5a's stage 2 row
and question 3b alone follows, then `python3 tools/pack/pack.py unknown-program/UP25 --mint`.

## Re-audit 2026-11-19: stage 2 and question 3b

The DESIGN re-audit, at `4287de2d`, scoped to §5a's stage 2 row and question
3b, against the author's ruling at `records/author-calls.md:797`, verbatim:
*"not on canonical but like language should be able to be configured to allow
through ceremony or other situation relevant means"*. Its subject is only
whether a program nobody trusted may do the user's real work in stage 2,
before the battery has finished with it. Verdict **PASS** for the scope.

### The checks, on the scope

| # | check | finding |
|---|---|---|
| 1 | Citation truth | Each new citation opened: `KC82.md:203` (invoke by named works), `decision-ceremony.md:57-71` and `:84-85`, `decision-profiles.md:79-82`, `category-bridge.md:40-44`, `attack-position.md:163` (the output bomb), and the pinned `CVCWECSV:806` (1188) and `:303` (345) |
| 2 | Phantom feature | None. No doc holds an early-use admission or a mark on an unvetted result; a grep of `docs/definitions`, `docs/banks` and `docs/decisions` for an unvetted or provenance mark found none |
| 3 | Shape honesty | The two means are distinct: one has a person deciding once per admission, the other a recorded predicate per run with no person. Both reach one grant type, so they are constructors of one value and not two shapes of the element |
| 4 | Decision discipline | 3b is the author's (`:797`) and the design adds no extension past its subject. The canonical answer is kept; the configurable half is shaped from `decision-ceremony.md` items 3 to 5 and `decision-profiles.md:79-82`. The `early-use` member and its ask constraint defer to `KC82` (question 13) |
| 5 | Mint packet | The catalog and ledger rows carry the stage 2 change and the third `Use` member; the size grows by the grant, guard and mark |
| 6 | Position sweep | The early-use act adds two classes to §5h's admitting sub-position, each held: a setting alone (CWE 1188) by construction, an unvetted result taken as vetted (CWE 345) by the mark |

### What the ruling asked, and where it sits

- **Which means.** The `early-use` ceremony, a new `KC82` member run after
  stage 1, where a person is present; a guard the profile names over the
  battery record, run per use, where none is. Both require a held invoke
  capability the profile names, and the canonical profile names none.
- **What each checks.** The ceremony: `KC92`'s allowance, `KC83`'s factors at
  an ask at or above `admit`'s, `KC75`'s prompt with the stage 1 verdicts and
  the pending classes. The guard: conformance at load refuses one that reads
  no record or omits the output bomb; each evaluation is a `KC74` entry before
  the run.
- **The envelope.** No secret and process rights at grade 0 on every profile,
  outputs verified at the port, results marked and refused by a canonical
  instance, every instrument on, use runs never counted toward stage 3.
- **`N88`.** Grant entries, mints of each grant, and witnesses tagged with the
  grant; a use run without a recorded grant is refused, an unexercised grant
  is an over-grant.
- **`KC82`.** One new member, `early-use`, deferred with its ask constraint.
- **Capability model.** The grant is minted revocable by the cell, its minter,
  under the admission's revoker (item 2); the user model grants early use
  through the allowance (item 3); `N88` reads it (item 4); run-time
  enforcement stays the envelope (item 5).

### Fixes

1. §5a's stage 2 row and the early-use subsection.
2. §5b: three `Use` members; the canonical profile names no `early-use`
   holder.
3. §5e: the grant and mint rows take the early-use path.
4. Questions 3b and 13.
5. §5h: two classes on the admitting sub-position.
6. §6: the catalog and ledger rows and the size.
7. §7 and the prior art: requirement 5's revisit text, the ceremony bank's use
   set, the bug-class count, and the owed overrides research.

### Next step

`python3 tools/pack/pack.py unknown-program/UP25 --mint`.

⚑ *2026-11-22: question 16 ruled by the author, (b) (`records/author-calls.md:802`).*
