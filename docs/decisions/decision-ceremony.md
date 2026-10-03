---
node: decision-ceremony
layer: decision
related: [decisions/decision-profiles, decisions/decision-program-kinds, decisions/decision-split-checker, decisions/decision-grade-factors, decisions/decision-scope, records/author-calls, records/key-custody, arcs/key-custody-arc, goals/key-custody]
status: settled
updated: 2026-10-02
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
   seam checked by the others (`:610`). The canonical profile admits a
   successor only when every distinct check passes, and where a lighter
   instance meets a canonical one the seam carries the difference (`:609`).
   Other profiles set start and admission for their use (`:608`, `:609`).

Its uses:

| use | ruled at | row |
|---|---|---|
| every recombination | `records/author-calls.md:605` | `key-custody/KC82` |
| unlock | `:605` | `key-custody/KC20` |
| grant | `:610` | `key-custody/KC82`; the succession grant's issuer is `KC84` |
| succession start | `:608`, `:610` | `key-custody/KC84` for the dedication |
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
  (`docs/definitions/status-ledger.md:177`). Until it lands, the check that
  holds a profile's ceremony configuration is stated and unrun.
- **Nothing of the ceremony is built.** `KC82`, `KC83` and `KC84` are open and
  unminted (`docs/arcs/key-custody-arc.md:551-553`), as are the parts they
  compose.
