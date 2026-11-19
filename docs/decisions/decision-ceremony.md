---
node: decision-ceremony
layer: decision
related: [decisions/decision-profiles, decisions/decision-program-kinds, decisions/decision-split-checker, decisions/decision-grade-factors, decisions/decision-scope, records/author-calls, records/key-custody, arcs/key-custody-arc, goals/key-custody]
status: settled
updated: 2026-10-03
---

# Decision: one ceremony carries every recombination, factors always required, its asks set by profile

## The fork

No root survives (`records/author-calls.md:599`). Whatever must encrypt
everything is split, and the whole exists only inside a ceremony, for one
derivation, shredded before the ceremony ends (`:604`). Three things stayed
unsaid after that.

1. Whether every recombination runs the ceremony. Question Q2 offered three
   answers: every open recombines inside it, a bundle key is used on its shares
   and never recombined, or a scheduled ceremony issues short-lived keys for the
   opens between (`.planning/ROOT-AUDIT.md:147`).
2. Who sets what the ceremony asks of a person, and through what.
3. What counts as a factor. The tree named only what a person answers or holds
   (`docs/arcs/key-custody-arc.md:312-313`), and the ceremony stood as parts
   with no whole (`records/key-custody.md` KS-61).

The author ruled each on 2026-10-02. On the weight of it, at
`records/author-calls.md:610`: *"The ceremony and factors bit needs to be
really fleshed out and secure because its going to be used everywhere quick"*.

## The ruling

| row | ruled | what this note takes from it |
|---|---|---|
| `records/author-calls.md:599` | no root | a whole exists only inside the ceremony |
| `:604` | Q1 (b) | whole for one derivation, shredded before the ceremony ends |
| `:605` | Q2 (a), with conditions | the handling, factors always required, asks set by legitimate means only, canonical most hardened |
| `:606` | root logic replaced by structural verification | the ceremony is distinct pieces checking distinct seams |
| `:607` | Q4 (b) | no piece certifies itself, and each is verified by the others |
| `:608`, `:609` | per instance | succession start and successor admission are set by the instance's profile |
| `:610` | canonical takes (a) with (c), narrowed | succession starts only by a ceremony-configured grant, and the dedication is its own core |
| `:611` | precedent | a held capability is a ceremony factor, for every ceremony |

The author at `:605`: *"(a) but the bit here is that we want factors required
and ceremony asks to be easily legitimately configurable and canonical is going
to go most hardened basically"*. At `:611`: *"Immediately gives a full entire
new axis of check to have to forge for very little cost ontop of the capability
system being directly used under things"*.

## The decision

1. **One handling.** Every recombination runs it: factors present, register
   custody, an atomic section, derive what the operation needs, shred the whole
   (`records/author-calls.md:605`).
2. **Factors are always required.** No configuration opens anything without
   them (`:605`).
3. **A profile is the only configuration.** What a ceremony asks of a person is
   set through legitimate means alone, and in this tree that is a named profile
   (`:605`). The profile is checked by conformance, its composite type
   satisfying the target's requirement type
   (`docs/decisions/decision-profiles.md:79-82`). The choice rides the
   profile's guarantees (`docs/decisions/decision-program-kinds.md:79`), so it
   is typed and visible (`records/author-calls.md:608`).
4. **The canonical profile is the most hardened.** A person who configures
   nothing gets the strongest handling, which is `PRINCIPLES.md` §4's safe path
   as the cheap path (`records/author-calls.md:605`).
5. **A held capability is a factor of every ceremony.** A ceremony's factor set
   is the person's factors plus the capabilities it names, set by the profile
   (`:611`). A forger then has to forge an unforgeable capability on top of the
   person's factors. The precedent is `:610`, where the (a) capability became a
   factor in configuring (c).
6. **The ceremony is checked pieces.** It is composed of distinct pieces, each
   checking its own seam, the structure `:606` puts everywhere a root was. No
   piece certifies itself. Each is verified by the others, *"Judgement core all
   the way up"* (`:607`).
7. **Canonical succession.** On an OS-substrate instance the canonical profile
   takes (a) with (c), each narrowed (`:610`). Holding (a) starts nothing
   alone. It is a factor in configuring (c), and (c) is configured wholly
   through the ceremony, with each start run inside it. A person starts a
   succession only through an unforgeable grant issued under an unforgeable
   access manifest a ceremony configured. The dedication, the act that issues
   such a grant, is its own small core by position, a distinct piece at its own
   seam checked by the others (`:610`). ⚑ Generalized 2026-10-03, where this point held the dedication as succession's alone: `records/author-calls.md:614` makes a typed dedication what a user needs to use any capability it is allowed, made through a ceremony that requires a key and factors under the canonical profile, and a share (`:635`) and a service's own open (`:634`) are dedications too, so the succession grant is one case (`key-custody/KC84`). The canonical profile admits a
   successor only when every distinct check passes, and where a lighter
   instance meets a canonical one the seam carries the difference (`:609`).
   Other profiles set start and admission for their use (`:608`, `:609`).

Its uses:

| use | ruled at | row |
|---|---|---|
| every recombination | `records/author-calls.md:605` | `key-custody/KC82` |
| unlock | `:605` | `key-custody/KC20` |
| grant | `:610` | `key-custody/KC82`; the succession grant's issuer is `KC84`. ⚑ 2026-10-03: the row named the succession grant alone, and the dedication also issues a user's allowance to use a capability (`:614`, `KC92`) and a share (`:635`, `KC90`) |
| succession start | `:608`, `:610` | `key-custody/KC84` for the dedication. ⚑ 2026-10-03: the row read `KC84` as succession's dedication, and under `:614` it is the dedication for every capability a user is allowed, a succession start one case |
| successor admission | `:609` | unrostered |
| clock change | `:610` | `key-custody/KC73` |

## Two senses of factor

| sense | what it is | where it is settled |
|---|---|---|
| ceremony factor | an input a ceremony requires present before it recombines: one of the person's factors (`key-custody/KC32`) or a capability the ceremony names (`key-custody/KC83`) | this note, from `records/author-calls.md:605` and `:611` |
| grade factor | one algebra of the grade signature. "Authority as a factor" there is the set of capabilities a term needs, with union, intersection and the empty set | `docs/decisions/decision-grade-factors.md:55`, superseded by `records/author-calls.md:603`. Its replacement is `enforcement/N30`'s |

*Factor* in this note means a ceremony factor throughout. The replacement for
the grade decision states both senses (`docs/arcs/key-custody-arc.md:578-582`).

## Why

- **No root needs a guarded place for the whole.** The author asked for *"a
  very secure handling around ceremony"* (`records/author-calls.md:599`). One
  handling for every recombination leaves the whole one place to exist
  (`:604`, `:605`).
- **Configuration goes where the tree already checks.** A profile is typed and
  conformance-checked (`docs/decisions/decision-profiles.md:79-82`), so a
  loosened ceremony shows in the profile that loosened it
  (`records/author-calls.md:608`).
- **The default is the strongest.** `PRINCIPLES.md` §4 makes the safe path the
  cheap one, and the canonical profile is what a person gets by configuring
  nothing (`records/author-calls.md:605`).
- **A capability factor costs little and adds an axis.** The capability system
  already sits under every crossing, so naming a capability as a factor adds a
  second thing to forge at small cost (`:611`).
- **Structure replaces a trusted combiner.** Distinct pieces over distinct
  seams mean one captured piece does not yield the ceremony, the reading `:606`
  applies everywhere a root was, and no piece stands on its own word (`:607`).
- **It is used everywhere.** Every recombination, unlock, grant, succession and
  clock change runs it, so its design is owed in full before the uses multiply
  (`:610`).

## Where it lands

| row | holds | at |
|---|---|---|
| `key-custody/KC82` | the ceremony as one profile-configured whole | `docs/arcs/key-custody-arc.md:551` |
| `key-custody/KC83` | the factor set of each ceremony | `docs/arcs/key-custody-arc.md:552` |
| `key-custody/KC84` | the dedication | `docs/arcs/key-custody-arc.md:553` |
| `key-custody/KC62` | the section, the derive and the shred | `docs/arcs/key-custody-arc.md:343` |
| `key-custody/KC74` | the chained record of each run | `docs/arcs/key-custody-arc.md:498` |
| `key-custody/KC75` | the trusted input and prompt | `docs/arcs/key-custody-arc.md:499` |
| `key-custody/KC76` | who may invoke | `docs/arcs/key-custody-arc.md:500` |
| `key-custody/KC31`, `KC32` | challenge and mask; the person's factors | `docs/arcs/key-custody-arc.md:312-313` |
| `key-custody/KC42` | the factor pipeline | `docs/arcs/key-custody-arc.md:323` |

The record is `records/key-custody.md` KS-61, RESCOPE.

## Left open

Each item names the row that settles it. This note fixes none of them.

- **How a held capability counts beside the masked answers** of `KC31` and the
  pipeline of `KC42`: `key-custody/KC83`'s
  (`docs/arcs/key-custody-arc.md:552`).
- **Which person factors make the set**: `key-custody/KC32`'s, waiting on the
  author (`records/author-calls.md:597`).
- **How the pieces compose into one whole**, and what each seam checks:
  `key-custody/KC82`'s (`docs/arcs/key-custody-arc.md:551`).
- **The dedication's design**: `key-custody/KC84`'s
  (`docs/arcs/key-custody-arc.md:553`).
- **Succession beyond the dedication**: who starts one under a non-canonical
  profile, how a successor is admitted, and state handover. Unrostered while
  the ownership-and-trust track is deferred (`docs/decisions/decision-scope.md:32-34`;
  `.planning/ROOT-AUDIT.md:201` R9, `:222` R30).
- **What the seam between a lighter and a canonical instance does.** The
  session read it at `records/author-calls.md:609` as the canonical side taking
  the other's verdicts at the grade its admission earned, held for the author's
  veto. It is unrostered with R9 and R30.
- **The profile's guarantees field** carrying the ceremony's ask and the
  succession pick is unrostered (`docs/arcs/key-custody-arc.md:575-577`).

## Honest limits

- **Ring 0 at rung 1 reads the ceremony's window.** At rung 1 any ring-0 code
  reads the debug registers, so it reads the outer key and the navigation key
  and watches every view (`.planning/ROOT-AUDIT.md:105`, `:230`, R38). Rung 2 converts
  it through `key-custody/KC65`. Whether register custody reaches rung 1 at all
  is `key-custody/KC61` (`docs/arcs/key-custody-arc.md:342`), waiting on the
  author (`records/author-calls.md:600`).
- **Register custody sits on a deferred track.** The register root is in the
  ownership-and-trust track (`docs/decisions/decision-scope.md:32-34`), and
  the handling's second step needs it.
- **Conformance is half built.** The profile's port set is checked at emit, and
  the requirement-against-provided subtyping half is unbuilt
  (`docs/definitions/status-ledger.md:223`). Until it lands, the check that
  holds a profile's ceremony configuration is stated and unrun.
- **Nothing of the ceremony is built.** `KC82`, `KC83` and `KC84` are open and
  unminted (`docs/arcs/key-custody-arc.md:551-553`), as are the parts they
  compose.

## Amended 2026-10-03

Five rulings of 2026-10-03 reach this note: what a ceremony does on a broken
record (`records/author-calls.md:612`), the user (`:614`), the service
compartment (`:634`), sharing (`:635`) and revocation (`:636`). Decisions 1 to
7 stand. The dedication of decision 7 widens to every capability a user is
allowed, the uses grow, and the profile also sets the response to a broken
record.

**A ceremony whose factors are all capabilities.** A service is a kind of
compartment, on its own under the outer layer or inside a user (`:634`).
Autorun is set per service: an autorun service is truly verified before it
runs, one that does not autorun requires credentials, and every service is
sealed in full under either. No person is present at an autorun start, and
decision 2 still requires factors, so that ceremony's factors are all
capabilities: the stack's measurements, the service's mark, its certificate,
its dedication (`key-custody/KC88`, under `:611`). Its key is derived down the
measured chain, each stage's secret from its own and the next stage's
measurement, so a changed service derives a different key. The limit: a
measured chain protects a powered-off device only from a secret a thief cannot
read, a hardware anchor. Without one, autorun buys tamper resistance and no
theft resistance, the key recomputable from the disk and the genuine
measurements, and it is typed at a lower rung. The measured chain as `:634`'s
*"true verification"*, and its factors as all capabilities, are the session's
reading, for the author to veto.

**A start for the background.** A person starts a service by ceremony, its key
is unwrapped once and held in custody until the service stops, its dedication
expires, or power-off, and the person locking does not end it (`:634`,
refined). The whole is still shredded before the ceremony ends (`:604`), and
what stays in custody is the service's unwrapped key, what the operation
needed (decision 1).

**The dedication is the general act.** It is made through a ceremony, which
under the canonical profile requires a key and factors (`:614`), and
`key-custody/KC84` holds every case.

| dedication | allows | ruled at | row |
|---|---|---|---|
| a user's allowance | a user to use a capability. The user holds nothing, an access passes only when the holder's capability and the user's allowance both verify, and which capabilities is set per profile | `:614` | `key-custody/KC92` |
| a share | a second user to reach a thing of the first's across compartments. Nothing crosses by coincidence, a profile sets whether the second also needs a key, and the canonical profile requires both | `:635` | `key-custody/KC90` |
| a service's | a service on its own to open, and a service acting for a user from outside to hold a view without the user's key | `:634` | `key-custody/KC85` |
| a succession start | a person to start a succession, through an unforgeable grant under an unforgeable access manifest a ceremony configured | `:610` | `key-custody/KC84` |

The session's reading of `:614`, which the author let stand for now: the key
the ceremony requires is a held capability (`:611`), and each use checks the
dedication's witness and runs no ceremony of its own unless the profile asks.
The session's reading of `:635`'s two modes, for the author to veto: with a
key, the content key is wrapped for the second user, who opens the thing
unaided; with a dedication alone, the second user holds no key and reads
through something of the sharer's that is running.

**A broken record.** Prevention comes first (`:612`). Reaching a broken record
is made very hard because its causes are handled before it: only
`key-custody/KC74`'s holder appends, and the record is append-only by type. It
is a split truth and sealed (`PRINCIPLES.md` §5). Copies held by independent
writers disagree when one is altered or truncated, the anchor outside the
record that `KC82`'s design asks for in its RQ2, and each entry is sealed under
a working key, so a captured holder neither reads the chain nor writes an entry
that verifies. The split holds only while the writers are independent, which
one device's stall lacks (`records/key-custody.md` KS-60). The response to a
broken record is set by profile beside the ask, and the canonical profile
carries the full handling, more than refusal. The session's reading of the
full handling, for the author to veto: refuse the use, raise the alarm, record
the break, and recover only through a re-genesis ceremony at the canonical top
ask. Under `records/author-calls.md:612` the response is profile-set where
`KC82`'s design held the handling fixed
(`docs/arcs/parts/key-custody-KC82.md:247`).

**A revoke.** A revoke of a user who held a key re-wraps the per-item keys
under a fresh compartment key at once and shreds the old one, so the revoked
key opens nothing, at one small call per item with no data rewritten. The data
is then re-sealed under fresh per-item keys in the background, high-value
first, and the most sensitive things are shared by dedication alone
(`records/author-calls.md:636`). The re-wrap holds the old compartment key
beside a fresh one and ends in a shred, so it runs inside decision 1's
handling. That a revoke is a ceremony use is this note's reading, for the
author to veto. A share by dedication alone is revoked by dropping the
dedication (`:635`, the session's reading). Lazy re-sealing, new writes only,
is a lighter profile's option and no default. What was already opened or
copied no scheme undoes (`.planning/ROOT-AUDIT.md` R7).

Its uses, added:

| use | ruled at | row |
|---|---|---|
| a dedication: a user's allowance, a share, a service's | `records/author-calls.md:614`, `:635`, `:634` | `key-custody/KC84`, with `KC92`, `KC90`, `KC85` |
| an autorun start, its factors all capabilities, the session's reading | `:634` | `key-custody/KC88` |
| a start for the background | `:634` | `key-custody/KC87` |
| a revoke, this note's reading | `:636` | `key-custody/KC91` |
| recovery from a broken record by re-genesis, the session's reading | `:612` | unrostered |

Where it lands, added:

| row | holds | at |
|---|---|---|
| `key-custody/KC85` | the service compartment, opened under its own dedication or only while its user is open | `docs/arcs/key-custody-arc.md:611` |
| `key-custody/KC86` | the outer layer, its key recombined only in the ceremony | `docs/arcs/key-custody-arc.md:612` |
| `key-custody/KC87` | how a compartment starts and how long its key stays; the four classes as a set are the session's proposal | `docs/arcs/key-custody-arc.md:613` |
| `key-custody/KC88` | the measured key chain, a ceremony whose factors are all capabilities | `docs/arcs/key-custody-arc.md:614` |
| `key-custody/KC89` | the register vault and the masked window, the session's proposal for where an operation computes | `docs/arcs/key-custody-arc.md:615` |
| `key-custody/KC90` | sharing by dedication | `docs/arcs/key-custody-arc.md:616` |
| `key-custody/KC91` | revocation | `docs/arcs/key-custody-arc.md:617` |
| `key-custody/KC92` | the user as a typed verifier, its allowance a dedication | `docs/arcs/key-custody-arc.md:618` |

`KC74` is restated under `records/author-calls.md:612`
(`docs/arcs/key-custody-arc.md:498`), and `KC84` is generalized under
`records/author-calls.md:614` (`docs/arcs/key-custody-arc.md:553`). The record
is `records/key-custody.md` KS-63, AMEND.

Still open, each where it is held:

- **A background service inside a user.** `records/author-calls.md:634` seals
  a service inside a user when the user locks, and its refinement keeps a
  background start's key past the person's lock, so which governs is unruled.
  The session told the author (b): the service keeps the one key it was handed
  at start and runs on while its user seals, and re-derives nothing after a
  stop without the user. The author has not ruled
  (`records/author-calls.md:640`; `KC85`, `KC87`).
- **When a use runs a ceremony of its own**, beyond checking the dedication's
  witness, is owed a later planning pass (the author, at
  `records/author-calls.md:614`).
- **The outer layer between ceremonies.** Its key is whole only in the
  ceremony, so how it serves each operation between ceremonies is `KC86`'s
  design question, with `KC22`.
- **The measured chain's seed.** `crypto-primitives/K35` descends from one
  seed, and what seeds the chain under no root is `KC88`'s to settle, after the
  research `KC93`.
- **The session's proposals**, each a `reconcile` before its design: the four
  availability classes as a set (`KC87`) and the register vault with the masked
  window (`KC89`).
- **Re-genesis**, the recovery read into `records/author-calls.md:612`'s full
  handling, unrostered (`KC82`'s design, U4).
- **The profile's guarantees field** now also carries the broken-record
  response (`:612`), which capabilities a user may use (`:614`), whether a
  share needs a key (`:635`) and lazy re-sealing (`:636`), each set per
  profile. It stays unrostered (`docs/arcs/key-custody-arc.md:575-577`).
