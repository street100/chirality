---
node: banks/ceremony
layer: bank
tier: depth
indexes: [decision-ceremony, key-custody-KC82, key-custody-arc, split-role, decision-reflective-floor, permission-model]
related: [decision-ceremony, key-custody-KC82, unknown-program-UP25, key-custody-arc, decision-profiles, decision-reflective-floor, split-role, permission-model, banks/capability, banks/custody, banks/evidence-and-split, banks/profile, banks/effect-and-alarm, banks/wire, status-ledger, open-edges, glossary]
status: draft
updated: 2026-11-19
---

# Bank: ceremony

> **What a bank is.** The depth tier under the thin relational notes in
> `docs/`. A bank holds the full *refraction* of ONE concept: what it is, the
> shards it decomposes into with their principled homes and honest build-state,
> the cross-cuts where one shard *is* a shard of another concept, and the
> native monoliths it gets mistaken for.
>
> **Why this bank exists.** Elsewhere the login flow, `sudo`, the HSM key
> ceremony, the admin console and the key-release runbook are each one trusted
> place a privileged act passes through. Here they are one handling, run by
> distinct pieces at distinct seams, entered by every recombination, grant,
> dedication and instance change, with what it asks of a person set by profile.
> The author, ruling on the canonical succession pick at
> `records/author-calls.md:610`, on the ceremony's weight: *"The ceremony and
> factors bit needs to be really fleshed out and secure because its going to be
> used everywhere quick"*. The recurring misfire is to reach for an admin role,
> a root key or a login session. **Nothing of the ceremony is built.**
> `docs/decisions/decision-ceremony.md:187-189` says so, and
> `records/conformance-map.md` holds no row naming a ceremony (grep,
> 2026-11-19). Build-state below is from that map, [[definitions/status-ledger]]
> and a grep of `lib/`.
>
> **Marks.** A ruling is cited to its row in `records/author-calls.md`, and a
> bare `:NN` continues the file named last before it. **(S)** marks a session's reading
> written for the author's veto, standing unvetoed and unruled. A built thing
> is cited to code. Every other claim names its row and its state: designed,
> open, unrostered.

---

## 1. The concept in chirality

**The one-sentence truth.** A ceremony is the one handling that every
recombination of a split secret, every grant and dedication, and the install of
a change to an OS instance (`records/author-calls.md:623`) runs: factors present, register custody, an atomic section, derive
only what the operation needs, shred the whole (`records/author-calls.md:605`),
carried by distinct pieces that each check one seam and none of which certifies
itself (`records/author-calls.md:606`, `records/author-calls.md:607`), with its ask set only by a named profile whose
canonical form asks the most (`records/author-calls.md:605`).

**What ceremony IS.**

- **The only place a whole exists.** No root survives (`records/author-calls.md:599`). Whatever must
  encrypt everything is split, made whole inside a ceremony for one derivation,
  and shredded before the ceremony ends (`records/author-calls.md:604`). Each working key it derives is
  a root of its own layer alone (`records/author-calls.md:604`).
- **One handling over a closed set of uses.** A use differs in the labels it
  derives, in what it asks, and in the one extra piece its use type fixes
  (`docs/arcs/parts/key-custody-KC82.md:246`, `:213-215`). Shard 2 lists the uses.
- **A composition of checked pieces.** `KC62` the section, `KC74` the record,
  `KC75` the prompt and input, `KC76` who may invoke, `KC83` the factor set, and
  `KC84` the dedication where a use needs one
  (`docs/decisions/decision-ceremony.md:134-144`).
- **Configured by profile alone.** The profile is the only configuration
  (`docs/decisions/decision-ceremony.md:57-63`), checked by conformance, its
  composite type satisfying the target's requirement type
  (`docs/decisions/decision-profiles.md:79-82`).
- **Factored always.** No configuration opens anything without factors (`records/author-calls.md:605`),
  and a held capability is a factor of every ceremony (`records/author-calls.md:611`).

**What it IS NOT.**

- **A login flow.** A login yields a session that acts later on the person's
  word. A ceremony yields one operation's derived labels and shreds the whole
  before it returns (`.planning/ROOT-AUDIT.md:212`, R20). Keeping the whole in
  registers for the session was Q1's option (a), and the author ruled (b)
  (`.planning/ROOT-AUDIT.md:141-146`; `records/author-calls.md:604`).
- **`sudo`.** Chirality has no mode to raise a process into. Privilege is a
  position held as capabilities (M-position, `.planning/ROOT-AUDIT.md:182`), and a
  ceremony's output is one operation's keys or one dedication's witness.
- **A trusted combiner.** Shape A, one process holding every piece, was set
  aside as *"the trusted combiner the ruling replaced"*
  (`docs/arcs/parts/key-custody-KC82.md:153-161`). Capturing one piece of the
  chosen shape yields that piece's seam, the section excepted (`:217-226`).
- **A quorum.** The author's ruling on the judgment root sets the structure
  apart from *"multiple instance of one thing"* (`records/author-calls.md:606`). The pieces check
  different seams.
- **A check run on every use.** A use of a dedicated capability checks the
  dedication's witness and runs no ceremony of its own unless the profile asks
  (S, `records/author-calls.md:614`, which the author let stand *"for now"*).

**Two senses of factor**, stated once from
`docs/decisions/decision-ceremony.md:99-107`.

| sense | is | settled at |
|---|---|---|
| ceremony factor | an input a ceremony requires present before it recombines: one of the person's factors (`key-custody/KC32`) or a capability the ceremony names (`KC83`) | `records/author-calls.md:605`, `records/author-calls.md:611` |
| grade factor | one algebra of the grade signature. "Authority as a factor" there is the set of capabilities a term needs, with union, intersection and the empty set (`docs/decisions/decision-grade-factors.md:55`) | superseded at `records/author-calls.md:603`; its replacement is `enforcement/N30`'s |

In this bank *factor* means a ceremony factor.

**How it is realized in code.** It has no realization. `grep -i ceremon` over
`lib/` and `prog/` on 2026-11-19 finds three comment lines in
`lib/crypto/shamir-refresh.chiral` (`:5`, `:10`, `:16`) and plain English in
`prog/prapanca/pipeline/log.chiral:13`. The nearest built code is primitives a
ceremony would call. E220's split and join are ENFORCED
(`docs/definitions/status-ledger.md:206`). E221's refresh guards on *"the
ceremony's current index"*, which arrives as an argument `cur`
(`lib/crypto/shamir-refresh.chiral:16`; `docs/definitions/status-ledger.md:207`).
The linear `Secret` porttype at `lib/capability/secret.chiral:21` is SEEDED,
type-level, and does not lower (`docs/definitions/status-ledger.md:253`).

---

## 2. The refraction: the shards, their homes, their build-state

Nine shards. Each claim carries its row; every row named here is open and
unminted unless the line says otherwise.

### Shard 1: the one handling · **BUILD (KC82, unminted)**

- **What.** Five parts, ruled at `records/author-calls.md:605`: factors present, register custody, an
  atomic section, derive what the operation needs, shred the whole. *Guarded*
  is defined at R20 (`.planning/ROOT-AUDIT.md:212`): inputs and output linear,
  the run an effect in the row, the output never crossing a port whole. The
  design chose Shape C, a witness-bound run in the split-role seam
  (`docs/arcs/parts/key-custody-KC82.md:174-197`, `:234-242`). Each piece mints
  one linear witness carrying the run id `n`, drawn from the record's head, and
  the combine refuses a product whose run ids differ (`:176-180`). One run is a
  load and six steps (`:201-209`):

  | step | piece | checks |
  |---|---|---|
  | 0 load | the profile | its composite satisfies the target's requirement type, `ask(u)` at or above the target's floor for each use |
  | 1 invoke | `KC76` | the caller holds the invoke capability for use `u` |
  | 2 open | `KC74` | the chain verifies from its head and the previous entry is closed |
  | 3 prompt | `KC75` | the prompt shows `u`, the caller and a short form of `n` on the trusted device, and each answer is sealed from the moment it is read |
  | 4 ask | `KC83` | the factors present cover `ask(u)`, the set never empty |
  | 5 section | `KC62` | every witness carries `n`, the custody rung meets the floor; then the atomic section recombines through `KC31`, checks the commitment, derives only `labels(u)` and shreds |
  | 6 close | `KC74` | the entry for `n` closes with the shred receipt or the refusal and its step |

  A refusal at any step closes the entry with that step named and raises the
  alarm as a crossing (`docs/arcs/parts/key-custody-KC82.md:211-212`).
- **Home.** Decision 1 of `docs/decisions/decision-ceremony.md:52-54`;
  `key-custody/KC82` (`docs/arcs/key-custody-arc.md:551`), designed in
  [[arcs/parts/key-custody-KC82]]. The seam is the guarded-combine leg of the
  split-role, E54 (`docs/arcs/parts/key-custody-KC82.md:110-116`;
  `docs/definitions/split-role.md:21-28`).
- **Build-state.** No code. `KC82` reads `designed`, `unminted`
  (`docs/arcs/key-custody-arc.md:551`), its band `UNASSIGNED`
  (`docs/arcs/parts/key-custody-KC82.md:286-287`). Step 5's register custody is on
  the deferred ownership-and-trust track (`docs/decisions/decision-scope.md:32-34`).
  E42's supervised loop is built and its register-root half is deferred
  (`docs/elements/catalog.md:172`). The Shamir arithmetic step 5 would call is
  built (E220, E221 above) and runs today outside any section.

### Shard 2: the uses, a closed set · **DECISION (KC82, the Use type unbuilt)**

- **What.** Every use runs the same handling
  (`docs/arcs/parts/key-custody-KC82.md:246`). Shape C costs a closed `Use` type,
  and `ask` is a total function over it (`:186`, `:249`). The one extra piece the
  design names is the dedication for a succession start, which no profile can
  drop (`:213-215`), and question 8 requires the dedication to enter as a use
  with its own labels and piece (`:253`). The uses named across the tree:

  | use | ruled or read at | row |
  |---|---|---|
  | every recombination | `records/author-calls.md:605` | `KC82` |
  | unlock | `records/author-calls.md:605` | `KC20` |
  | grant | `records/author-calls.md:610` | `KC82`, its issuer `KC84` |
  | a dedication: a user's allowance, a share, a service's | `records/author-calls.md:614`, `records/author-calls.md:635`, `records/author-calls.md:634` | `KC84` with `KC92`, `KC90`, `KC85` |
  | succession start | `records/author-calls.md:608`, `records/author-calls.md:610` | `KC84` |
  | successor admission | `records/author-calls.md:609` | unrostered (`docs/arcs/parts/key-custody-KC82.md:314`, U5) |
  | clock change | `records/author-calls.md:610` | `KC73` |
  | an autorun start, its factors all capabilities (S) | `records/author-calls.md:634` | `KC88` |
  | a start for the background | `records/author-calls.md:634` | `KC87` |
  | a revoke (S, `docs/decisions/decision-ceremony.md:267-268`) | `records/author-calls.md:636` | `KC91` |
  | re-genesis after a broken record (S) | `records/author-calls.md:612` | unrostered (U4) |
  | installing a capability change on an OS instance | `records/author-calls.md:623` | `tool-authority/TA14`'s revisit |
  | the key for a change to a test requirement | `records/author-calls.md:625` | `enforcement/N49` Q10 |
  | enrollment | `.planning/ROOT-AUDIT.md:129`, `:231` (R39) | `KC19` |
  | recovery by re-sharing | `.planning/ROOT-AUDIT.md:133`, `:232` (R40) | `KC55`, `KC9` |
  | `admit`: unchecked code entering the run cell, and each renewal | designed at `docs/arcs/parts/unknown-program-UP25.md:313-316`, under `records/author-calls.md:758` | `KC82`; `E359` |
  | `early-use`: use runs in stage 2, on a profile that admits them | `records/author-calls.md:797` | `KC82`, its ask order `KC98`; `E359` |
  | `release`: the move to checked grants | designed at `docs/arcs/parts/unknown-program-UP25.md:313-316`, `:501` | `KC82` with `KC84`; `E359` |

  The decision's two uses tables (`docs/decisions/decision-ceremony.md:90-97`,
  `:275-281`) hold the first eleven rows. The next four are named in other
  files, and the last three are `E359`'s, minted from the design
  `unknown-program/UP25` with its SPEC, both audited, so no single list
  encloses the set (§5).

  **The three uses `E359` adds.** Each runs the one handling. They differ in
  what they guard, their ask and factors, and what `KC74` records
  (`docs/arcs/parts/unknown-program-UP25.md:302-322`, `:405-421`; step 3 of
  `docs/elements/specs/E359-unchecked-code-runs-only-under-SPEC.md:296-339`).

  | use | guards | ask and factors | `KC74` records |
  |---|---|---|---|
  | `admit` | unchecked code entering the run cell, at entry and at each renewal. Its close mints the one linear admission value the cell runs those bytes under (`UP25.md:134-141`) | the canonical ask is the top of the order and requires a person present: the person's factors plus the capabilities the profile names, among them the invoke capability and the witness of a `KC92` allowance that covers admitting unchecked code and every grant named (`records/author-calls.md:735`). The canonical profile gives the invoke capability to the run cell's front end alone. A factor set of capabilities alone, the autorun form of `records/author-calls.md:634`, is a lighter profile's option and no default (`UP25.md:306-308`, `:315-319`) | the run id, digest, admitting user, invoking work, the kinds of the factors and never their values, floor and target grants, term and profile; and the digest of what the prompt showed: the digest, the declared needs, the grants, the term and any prior record for those bytes (`UP25.md:309`, `:408-420`) |
  | `early-use` | use runs on inputs the user hands in during stage 2, before the battery has finished. Its close mints an early-use grant bound to the admission's run id and digest, holding a use-run count and a deadline inside the admission's term (`UP25.md:207`, `:242-248`) | `ask(early-use)` at or above `ask(admit)` on every profile, since early use widens what an admission does. `KC82`'s conformance states each use's ask alone and has no form for an order between two, which `key-custody/KC98` holds (`docs/arcs/key-custody-arc.md:696`; `UP25.md:508`). The canonical profile names no holder of the invoke capability, so a call does not typecheck there. Candidate factors from FD-224 (`records/findings.md:6490`), now notes on `KC83` (`docs/arcs/key-custody-arc.md:552`): a fresh factor taken after every remote session to the trusted device is cut, and a cooling wait between the ask and the close, read from the instance clock with its trust state, failing closed. The note on `KC75` (`:499`): the prompt asks whether anyone is directing the person, and the seam's type excludes a remote-control session on the trusted device. Whether the wait holds one run open or splits a request from a later confirming run is `KC82`'s (`:551`) | the run, and the digest of what its prompt showed: the stage 1 verdicts, the classes passed and pending, the inputs the use will read, the grant's bound (`UP25.md:247`, `:416-420`) |
  | `release` | the end of unchecked time: the target grants named at admission are dedicated as types through `KC84`, and a target grant no type requires and no witness exercised is dropped unless the person names it again in the prompt (`UP25.md:209`, `:449`) | the canonical profile requires a person present, by the most-hardened rule (`UP25.md:315-316`, `:501`). A lighter profile may pre-dedicate the target at admission, released when the guard holds, a conditional dedication deferred to `KC84` (`:509`) | the release entry, a grant `enforcement/N88` reads beside `admit`'s (`UP25.md:440`) |

  **Early use, by ruling.** The author at `records/author-calls.md:797`,
  verbatim: *"not on canonical but like language should be able to be
  configured to allow through ceremony or other situation relevant means"*.
  The canonical stage 2 runs the battery alone. Another profile admits early
  use only through the `early-use` ceremony or a guard the profile names, a
  predicate over the battery record checked by conformance at load, each of
  whose evaluations is a `KC74` entry written before the run starts. Neither
  constructor of the early-use grant takes a setting, so a bare setting admits
  nothing (`UP25.md:230-248`). The guard runs no ceremony.

  **Bar entries.** A refusal bars the digest, and the cell reads the bar at
  every start of every admission (`UP25.md:361-372`). Each bar entry is a
  `KC74` entry carrying its writer and the digest it bars (`:421`). Who may
  write one is `records/author-calls.md:802`, unreviewed. The design and SPEC
  carry option (a): the cell alone writes a bar, on its own refusal, and the
  revisit that overturns the refusing verdict alone writes a lift
  (`E359-unchecked-code-runs-only-under-SPEC.md:318-326`). Option (b), a
  position the user model names writing bars as well, is open. A bar and a revoke of an admission run no ceremony, since
  each lowers authority (`UP25.md:320-322`).
- **Home.** `docs/decisions/decision-ceremony.md:88-97`, `:273-281`; `KC82`;
  for the last three, `docs/arcs/parts/unknown-program-UP25.md` §5a, §5b, §5e.
- **Build-state.** No `Use` type exists in `lib/`. `E359` reads `design`
  (`docs/elements/ledger.md:612`), and its step 3 stops on `KC82`.

### Shard 3: the factor set and the ask order · **DECISION (KC83, KC32)**

- **What.** Factors are always required (decision 2,
  `docs/decisions/decision-ceremony.md:55-56`). The ask is set only through a
  named profile (decision 3, `:57-63`), and the canonical profile is the most
  hardened, so a person who configures nothing gets the strongest handling
  (decision 4, `:64-66`). The design fixes the ask's shape:
  - one ask per use, a total function over `Use`, a constant function being the
    single-ask profile (`docs/arcs/parts/key-custody-KC82.md:249`);
  - it lives in the profile's guarantees (`:250`;
    `docs/decisions/decision-program-kinds.md:79`);
  - `a ≤ b` when, for every use, `b`'s factor set contains `a`'s and `b`'s custody
    floor is at or above `a`'s, and the canonical ask is the top over what the
    instance enrolled (`docs/arcs/parts/key-custody-KC82.md:251`);
  - the ask type has no empty inhabitant (`:195-196`);
  - the shape states each use's ask alone, with no form for an order between
    two uses, which `E359`'s `ask(early-use)` at or above `ask(admit)` needs
    (`key-custody/KC98`, `docs/arcs/key-custody-arc.md:696`).

  What the top holds is deferred to `KC83`, its threshold to `KC33` and `KC39`
  (`docs/arcs/parts/key-custody-KC82.md:251`). The person's half is `KC32` (`docs/arcs/key-custody-arc.md:313`), at
  `records/author-calls.md:597` unreviewed, where the lane recommends a per-profile set drawn from a
  memory password, a second password, a hardware token, a held capability and
  an anchor-checked code. A TPM or token is one factor among K and never the
  sole key level (`.planning/ROOT-AUDIT.md:226`, R34).
- **Home.** `KC83` (`docs/arcs/key-custody-arc.md:552`), `KC32` (`:313`), `KC31`
  challenge and mask (`:312`), `KC42` the factor pipeline (`:323`).
- **Build-state.** No code. The profile parser accepts four clause heads,
  `ports`, `target`, `memory`, `total` (`lib/surface/parse.chiral:961-962`), and
  names any other an `unknown profile clause` (`:870`), so the guarantees clause
  is absent (`docs/arcs/parts/key-custody-KC82.md:310`, U1). No file names a
  canonical profile (`:311`, U2).

### Shard 4: a held capability as a factor · **BUILD (KC83, KC76)**

- **What.** Ruled at `records/author-calls.md:611`: a held capability is a ceremony factor, for every
  ceremony, so a forger has to forge an unforgeable capability on top of the
  person's factors. The precedent is `records/author-calls.md:610`, where the (a) capability became a
  factor in configuring (c) (decision 5,
  `docs/decisions/decision-ceremony.md:67-71`). The invoke capability is itself
  one of the factors (`KC76`, `docs/arcs/key-custody-arc.md:500`). A capability
  factor is presented as a typed key match with nothing entered
  (`docs/arcs/key-custody-arc.md:323`; `records/author-calls.md:620`), so it never crosses `KC75`'s
  prompt, and a captured prompt yields the person's answers and no capability
  factor (`docs/arcs/parts/key-custody-KC82.md:223`). The design requires a
  capability factor to reach step 5 as its linear value, threaded through and
  returned; whether it also contributes key material is `KC83`'s (`:252`).
- **The bearer limit.** A capability is the yes a typed key match returns and
  names no holder (`records/author-calls.md:620`). The session's note there (S): such a key is a bearer
  key, so a stolen one matches, and what stops it is the other axes, the user's
  dedication, the ceremony's factors and the seal's bound context.
- **Home.** `KC83`, `KC76`; the capability itself is [[banks/capability]].
- **Build-state.** The capability is built: an opaque linear porttype with no
  constructor, `Fd` at `lib/ports/fd.port:16`, its linearity ENFORCED
  (`docs/definitions/status-ledger.md:199`). Its use as a ceremony factor has no
  code.

### Shard 5: the dedication and its four cases · **BUILD (KC84, unminted)**

- **What.** The act that issues an unforgeable grant under an unforgeable access
  manifest a ceremony configured, its own small core by position, a distinct
  piece at its own seam checked by the others (`records/author-calls.md:610`, `records/author-calls.md:607`). Generalized at
  `records/author-calls.md:614`: under the canonical profile a user needs a typed dedication to use a
  capability, made through a ceremony that requires a key and factors. Four
  cases, from `docs/decisions/decision-ceremony.md:228-233`:

  | dedication | allows | ruled at | row |
  |---|---|---|---|
  | a user's allowance | a user to use a capability; an access passes only when the holder's capability and the user's allowance both verify | `records/author-calls.md:614` | `KC92` |
  | a share | a second user to reach a thing of the first's across compartments; canonical requires a key and the dedication | `records/author-calls.md:635` | `KC90` |
  | a service's | a service on its own to open, and a service acting for a user to hold a view without the user's key | `records/author-calls.md:634` | `KC85` |
  | a succession start | a person to start a succession | `records/author-calls.md:610` | `KC84` |

  The reading the author let stand *"for now"* at `records/author-calls.md:614` (S): the key the
  ceremony requires is a held capability, and each use checks the dedication's
  witness and runs no ceremony of its own unless the profile asks. More nuanced
  logic for when a use runs a ceremony is owed a later planning pass (`records/author-calls.md:614`).
  A user holds nothing and is a typed verifier checked beside possession
  (`records/author-calls.md:614`; `KC92`, `docs/arcs/key-custody-arc.md:618`).
- **Home.** `KC84` (`docs/arcs/key-custody-arc.md:553`), waiting on `KC82` and
  `KC83` (`:561`).
- **Build-state.** No code.

### Shard 6: the pieces, none certifying itself · **BUILD (KC62, KC74, KC75, KC76)**

- **What.** The ruling on the judgment root replaces root logic with structural
  verification, distinct pieces each checking a different seam (`records/author-calls.md:606`). The
  ruling on where authority originates adds that no origin certifies itself and
  each is verified by the others, *"Judgement core all the way up"* (`records/author-calls.md:607`).
  Decision 6 carries both (`docs/decisions/decision-ceremony.md:72-75`). R20
  names four seams (`.planning/ROOT-AUDIT.md:212`), and `KC83` and `KC84` stand
  beside them. The pieces are disjoint holders, since a piece sharing a holder
  with another is verified by itself (`docs/arcs/parts/key-custody-KC82.md:248`).
  What a captured piece yields (`:219-226`):

  | captured | yields | stopped by |
  |---|---|---|
  | `KC76`, the invoker | runs started at will | the prompt, the factors, the record |
  | `KC74`, the record | an altered or dropped entry | the chain at the next run; tail truncation only by an anchor outside the record (RQ2) |
  | `KC75`, the prompt and input | the person's answers it sees, a forged prompt | the capability factors and the invoke capability |
  | `KC83`, the ask check | a false claim that factors are present | the commitment at step 5 |
  | `KC62`, the section | the whole, for every run it performs | nothing in the composition; the design keeps it the smallest piece |
  | the profile | a loosened ask | conformance at load and the reflective floor `E45`, both unbuilt |

- **Home.** `KC62` (`docs/arcs/key-custody-arc.md:343`), `KC74` (`:498`), `KC75`
  (`:499`), `KC76` (`:500`); M-structure (`.planning/ROOT-AUDIT.md:183`).
- **Build-state.** Every piece is a roster row, open and unminted, with no code
  (`docs/arcs/parts/key-custody-KC82.md:66`).

### Shard 7: the record · **BUILD (KC74, unminted)**

- **What.** An append-only record of every grant, revocation, ceremony and
  shred, each entry chained to the one before by a digest over the permutation
  (`docs/arcs/key-custody-arc.md:498`). Ruled at `records/author-calls.md:612`, on what a ceremony does
  when its record is broken: prevention first, so reaching a broken record is
  made very hard by handling its causes before it. Only `KC74`'s holder appends,
  and the record is append-only by type. It is a split truth and sealed: copies
  held by independent writers disagree when one is altered or truncated (T1,
  which one device's stall lacks, `records/key-custody.md` KS-60), and each
  entry is sealed under a working key, with a 16-byte tag in the session's
  application of `records/author-calls.md:637` (S). The response to a broken record is set by profile,
  the canonical one carrying the full handling, more than refusal (`records/author-calls.md:612`). The
  full handling as the session reads it (S): refuse the use, raise the alarm,
  record the break, and recover only through a re-genesis ceremony at the
  canonical top ask (`docs/decisions/decision-ceremony.md:253-256`). The run id
  is drawn from the record's head, and the next run's open refuses after an
  unclosed entry (`docs/arcs/parts/key-custody-KC82.md:178-179`, `:208`).
- **Home.** `KC74`; `docs/decisions/decision-ceremony.md:243-258`.
- **Build-state.** No code. Re-genesis is unrostered
  (`docs/arcs/parts/key-custody-KC82.md:313`, U4; `docs/arcs/key-custody-arc.md:644-645`).

### Shard 8: instance change as ceremony · **BUILD (E45)**

- **What.** A change to a running instance passes through a ceremony. What
  counts as one:

  | change | rule | state |
  |---|---|---|
  | its capability set | a capability is coded and recompiled; installing the change on an OS instance runs a ceremony that updates the instance's bits, creating and homing the keys it needs (`records/author-calls.md:623`) | ruled; the process design is owed to `tool-authority/TA14`'s revisit |
  | a guarantee's minimum, or its profile | on an OS instance it runs the instance ceremony; an instance a person configures for themself outside an OS is theirs to write (`docs/arcs/crypto-primitives-arc.md:1177-1180`) | (S), the session's writing at `:1160-1161` of the author's direction at `:1153-1157` |
  | its posture | compiled in and frozen at staging, so a running compromise cannot dial it down; lowering the floor is a higher operation and posture-down is an alarmed event (`.planning/RUNG2-SECURITY-MODEL.md:50-54`, `:170-178`) | planning text of 2026-08-10, seated and unscheduled (`:7`) |
  | its users | a user's allowance is a dedication made by ceremony (`records/author-calls.md:614`); add, change and remove a user are re-dedication and revoke ceremonies (`.planning/RUNG2-SECURITY-MODEL.md:154-159`) | ruled for the allowance; the rest planning text |
  | its judgment | `kernel-core` and `kernel-spec` are frozen at staging and change only by certified succession, whose initiation is a linear capability (`docs/decisions/decision-reflective-floor.md:27-32`, `:59-69`); who starts one and who is admitted is per profile (`records/author-calls.md:608`, `records/author-calls.md:609`) | settled and ruled |
  | a test requirement | a key minted by a ceremony with factors gates the change (`records/author-calls.md:625`) | ruled |

  **The four legitimacy conditions** (`.planning/RUNG2-SECURITY-MODEL.md:131-142`):
  a change is legitimate when it (1) presents the required K-of-N ceremony
  capabilities, (2) is measured, signed and monotonically versioned, so a
  replay or a rollback to a weaker manifest fails, (3) is applied atomically by
  re-staging, and (4) runs through an ephemeral ceremony capability that is
  consumed. The text was written 2026-08-10, before the rulings of 2026-10-02,
  and condition 1's quorum meets `records/author-calls.md:606`, which sets the structure apart from a
  quorum. The two are unreconciled (§5). **The base case:** genesis sets the first
  ceremony rules with no prior ceremony to gate it, and must drop its own
  authority or it is the permanent root (`.planning/RUNG2-SECURITY-MODEL.md:161-168`).
- **Home.** [[decisions/decision-reflective-floor]], conformance in
  [[decisions/decision-profiles]] (`docs/decisions/decision-profiles.md:68-85`), requirement 9 of
  [[arcs/crypto-primitives-arc]], `records/author-calls.md:623`.
- **Build-state.** `E45` is SEEDED at the type level: `freeze` is a linear consume
  of the builder (`lib/typing/reflect-floor.chiral:1-15`;
  `docs/elements/ledger.md:239`). The profile's port set is checked at emit and
  reads GATED, UNPROVEN, and the requirement-against-provided subtyping half is
  unbuilt (`docs/definitions/status-ledger.md:223`). The instance ceremony has no
  code.

### Shard 9: what runs no ceremony · **CONFORMS for possession (E40), BUILD for the allowance (KC92)**

- **What.** Three kinds of work sit outside a ceremony run, the second with its
  question open.
  1. **A use of a held capability.** Possession is checked by type at stage time
     ([[banks/capability]] Shard A). Under the canonical profile the user's
     allowance is checked beside it by its witness (S, `records/author-calls.md:614`).
  2. **A use of an open view.** `KC57` is a crossing that unseals one
     compartment for one operation, gated on a capability whose grade is view,
     write or neither (`docs/arcs/key-custody-arc.md:338`). Whether serving an
     operation recombines, and so runs a ceremony, is `KC22`'s
     (`docs/arcs/parts/key-custody-KC82.md:255`), open at `records/author-calls.md:589`.
  3. **Work under a layer's working key between ceremonies.** Each working key
     is a root of its layer alone (`records/author-calls.md:604`), and the layers share one ceremony and
     no standing key (`.planning/ROOT-AUDIT.md:204`, R12). How the outer layer,
     whose key is whole only in a ceremony, serves each operation between
     ceremonies is `KC86`'s design question (`docs/arcs/key-custody-arc.md:612`).

  A verified response is tagged, and signed when it travels
  (`records/author-calls.md:618`). No use in Shard 2 makes producing one a
  ceremony.
- **Home.** [[banks/capability]]; `KC57`, `KC86`, `KC92`.
- **Build-state.** Possession is built (Shard 4). The allowance check, the view
  and the outer layer have no code.

**Where the seeded map rows land.** The conformance map's rows that touch this
bank, refracted:

| map row | E# | lands in |
|---|---|---|
| Secret custody, `records/conformance-map.md:126` | E40, CONFORMS | the linear holder a derived key would ride; [[banks/custody]] |
| Custody redundancy and datum-policy, `records/conformance-map.md:127`, `:185` | E56, BUILD | the record's split truth (Shard 7) and the split itself; [[banks/custody]] |
| Grants, revocation, broker, `records/conformance-map.md:129`, `:138`, `:171` | E40, E43 | the grant and revoke uses (Shard 2). R5 splits the broker into lifecycle, grant, revoke and audit pieces, with revoke as expiry plus re-key (`.planning/ROOT-AUDIT.md:197`) |
| Runtime supervisor, `records/conformance-map.md:136`, `:170` | E42, BUILD | step 5's atomic section (Shard 1); the register-root half deferred |
| Capability and permission model, `records/conformance-map.md:168` | E40 | Shards 4 and 9 |
| Adhikara over the wire, `records/conformance-map.md:186` | E61, DECISION | a grant whose reach crosses runtimes revokes only by local expiry (R5); [[banks/wire]] |
| Inbound bridge verification, `records/conformance-map.md:124` | none | outside this bank; the row has no live referent (`docs/definitions/status-ledger.md:236`) |
| Reference interpreter, `records/conformance-map.md:135` | E15 | outside this bank |

---

## 3. Cross-cuts: where a shard of "ceremony" IS a shard of another concept

**C1 · A ceremony factor IS a held capability (Shards 4, 9 ↔ [[banks/capability]]).**
The factor `records/author-calls.md:611` adds is the same linear port the capability bank refracts.
Non-forgeability's four mechanisms (`docs/banks/capability.md:131-165`) are what
make the second axis cost a forger something. The fourth mechanism, the
reflective floor, is unbuilt, and it is also what stops a running instance from
loosening its own ask (`docs/arcs/parts/key-custody-KC82.md:226`). The broker's
grant and revoke lifecycle (`docs/banks/capability.md:263-275`) is what R5 splits
into pieces.

**C2 · The ceremony IS where a layer key is made (Shards 1, 5 ↔ [[banks/custody]]).**
Custody holds what is sealed under which layer key. The ceremony is the only
place a layer key is made from its split (`records/author-calls.md:604`), and the outer layer's key is
recombined only there (`KC86`, `docs/arcs/key-custody-arc.md:612`). Sharing and
revocation are dedication and ceremony uses whose key mechanics are custody's
(`KC90`, `KC91`).

**C3 · The ceremony IS the guarded combine of the split-role (Shards 1, 6, 7 ↔ [[banks/evidence-and-split]]).**
The split-role's provider holds share, guarded combine, agree, alarm and
provenance check in one place (`docs/definitions/split-role.md:21-28`), and the
ceremony is its guarded-combine leg specialised to key custody
(`docs/arcs/parts/key-custody-KC82.md:110-116`). The record is a split truth at T1
(`PRINCIPLES.md:173`), honest only while its writers are independent. That bank's
Shard 7 still names a master secret in registers
(`docs/banks/evidence-and-split.md:216-218`), an amendment R21 owes
(`.planning/ROOT-AUDIT.md:213`, `:260`).

**C4 · The ask IS a profile guarantee (Shards 3, 8 ↔ [[banks/profile]]).** A
target is a requirement type the staged runtime's composite must satisfy
(`docs/banks/profile.md:36`). The ask per use, the broken-record response, the
capabilities a user may use, whether a share needs a key and lazy re-sealing all
ride the profile's guarantees (`docs/decisions/decision-ceremony.md:324-327`), as
does each guarantee's minimum (`docs/arcs/crypto-primitives-arc.md:1168-1176`).

**C5 · A refusal IS an alarm crossing (Shards 1, 7 ↔ [[banks/effect-and-alarm]]).**
A refused step closes its entry and raises the alarm as a crossing
(`docs/arcs/parts/key-custody-KC82.md:211-212`;
`docs/decisions/decision-effect-facets.md:72-76`). A broken record and a
posture-down are alarm events too (`records/author-calls.md:612`;
`.planning/RUNG2-SECURITY-MODEL.md:178`).

**C6 · What leaves the instance IS signed (Shard 9 ↔ [[banks/wire]]).** An answer
that travels to another runtime, a copy of the record or the wire is signed
(`records/author-calls.md:618`), and the rung grade keeps a tagged answer from meeting a requirement
that names a signature (`records/author-calls.md:616`). A key match across the wire is proved without
revealing the key (`records/author-calls.md:620`, `crypto-primitives/K31`).

---

## 4. Cases: an action in hand, and what the rule says

Each case gives the situation, the rule and where it lives, whether a ceremony
runs with which factors and which dedication, and the state.

**Case 1. Unlocking a vault.** A person opens their password vault after boot.
- *Rule.* Every unlock is a ceremony (`records/author-calls.md:605`). The vault key is recombined from K
  factor answers inside it, the person's secret one factor among K, and shredded
  after the derivation (`.planning/ROOT-AUDIT.md:209`, R17).
- *Ceremony.* Yes, use unlock (`KC20`, `docs/arcs/key-custody-arc.md:301`).
  Factors: `ask(unlock)` from the profile, the person's factors plus the named
  capabilities, the invoke capability among them. Dedication: none issued; under
  the canonical profile the user's allowance is checked beside (`records/author-calls.md:614`, `KC92`).
- *State.* Ruled. `KC82` designed; `KC20`, `KC32`, `KC83` open; no code. At rung 1
  with no anchor a memorable password faces an offline oracle until `KC35` is
  ruled (`.planning/ROOT-AUDIT.md:209`).

**Case 2. Opening a compartment the user already unlocked.**
- *Rule.* `records/author-calls.md:605` binds every recombination. Whether each serve recombines is
  deferred to `KC22` (`docs/arcs/parts/key-custody-KC82.md:255`). The view is a
  capability-gated crossing (`KC57`, `docs/arcs/key-custody-arc.md:338`).
- *Ceremony.* Open.
- *State.* Open at `records/author-calls.md:589` (unreviewed, `KC22`). The session's proposal, awaiting
  the author: the open compartment's key in the register vault, each operation
  unwrapping in registers and shredding at its end
  (`docs/arcs/key-custody-arc.md:303`; `KC89`, `records/author-calls.md:662` unreviewed).

**Case 3. A service autostarts at boot.**
- *Rule.* Autorun is set per service, an autorun service is truly verified before
  it runs, and every service is sealed in full (`records/author-calls.md:634`).
- *Ceremony.* Yes (S). Its factors are all capabilities: the stack's
  measurements, the service's mark, its certificate, its dedication, and its key
  derives down the measured chain (`docs/decisions/decision-ceremony.md:200-215`;
  `KC88`, `docs/arcs/key-custody-arc.md:614`). Dedication: the service's own
  (`KC85`).
- *State.* Ruled in direction, its mechanism (S). `KC88` open, waiting on
  `crypto-primitives/K35`, `KC34`, `KC87`, `KC93`. Without a hardware anchor,
  autorun buys tamper resistance and no theft resistance, typed at a lower rung.

**Case 4. A person starts a background service, then locks.**
- *Rule.* A person starts the service by ceremony; its key is unwrapped once and
  held until the service stops, its dedication expires, or power-off; the person
  locking does not end it (`records/author-calls.md:634`, refined). The whole is still shredded before
  the ceremony ends (`docs/decisions/decision-ceremony.md:217-222`).
- *Ceremony.* Yes at the start (`KC87`). The lock runs none. The views dedicated
  to it at start stay open (`records/author-calls.md:634`).
- *State.* Ruled for a service on its own. For a service inside the user's
  compartment, open at `records/author-calls.md:640` (unreviewed). The four availability classes as a
  set await the author at `records/author-calls.md:663`.

**Case 5. Sharing a document with a second user.**
- *Rule.* Anything crossing a compartment needs a dedication, a profile sets
  whether the other also needs a key, and the canonical profile requires both
  (`records/author-calls.md:635`). A dedication is made through a ceremony that requires a key and
  factors (`records/author-calls.md:614`).
- *Ceremony.* Yes, a dedication use. Dedication: a share (`KC90`).
- *State.* Ruled. The two modes, with a key or by dedication alone, are (S)
  (`docs/decisions/decision-ceremony.md:238-241`). `KC90` open, waiting on `KC84`,
  `KC85`.

**Case 6. Revoking that user.**
- *Rule.* The per-item keys are re-wrapped under a fresh compartment key at once
  and the old one shredded; the data is re-sealed in the background,
  high-value first; lazy re-sealing is a lighter profile's option (`records/author-calls.md:636`).
- *Ceremony.* Yes (S): the re-wrap holds the old and the fresh key and ends in a
  shred, so it runs inside the handling
  (`docs/decisions/decision-ceremony.md:265-268`). A share by dedication alone
  is revoked by dropping the dedication (S, `docs/decisions/decision-ceremony.md:268-269`). Whether dropping a
  dedication runs a ceremony is unstated.
- *State.* Ruled; the revoke as a use is (S). `KC91` open, waiting on `KC49`,
  `KC90`. What was already opened or copied, no scheme undoes
  (`.planning/ROOT-AUDIT.md:199`, R7).

**Case 7. Lowering a constant-time minimum on an OS instance.**
- *Rule.* A changed minimum on an OS instance is a change to the instance and
  runs the instance ceremony (`docs/arcs/crypto-primitives-arc.md:1177-1179`,
  citing `records/author-calls.md:623`).
- *Ceremony.* Yes, the instance ceremony. Its factors are unstated.
- *State.* (S), the session's writing of the author's direction
  (`docs/arcs/crypto-primitives-arc.md:1153-1161`). The instance ceremony's
  design is owed under `records/author-calls.md:623`.

**Case 8. The same change on an instance a person configures for themself.**
- *Rule.* Outside an OS the instance is theirs to write
  (`docs/arcs/crypto-primitives-arc.md:1179-1180`). A value made under the lower
  minimum carries the lower grade, so a strict consumer refuses it by type
  (`:1174-1176`; `records/author-calls.md:616`).
- *Ceremony.* None.
- *State.* (S). The grade carrier and the guarantees clause it rests on are
  unbuilt (`docs/arcs/crypto-primitives-arc.md:1186-1189`).

**Case 9. Adding a new capability.**
- *Rule.* The capability is coded and compiled like any port, and the change
  ships as a recompile. On an OS instance, installing it runs a ceremony that
  updates the instance's bits, creating and homing the keys it needs (`records/author-calls.md:623`).
- *Ceremony.* The recompile runs none; the install on an OS instance runs one.
  Its factors are unstated.
- *State.* Ruled. The process design is owed to `tool-authority/TA14`'s revisit,
  with the key-custody arc and the ceremony decision as its seams (`records/author-calls.md:623`).
  `Env`, `Backend` and `Secret` take that route.

**Case 10. Starting a succession.**
- *Rule.* Who may start one is set per instance by its profile (`records/author-calls.md:608`). The
  canonical OS-substrate profile takes (a) with (c), each narrowed: a person
  starts one only through an unforgeable grant issued under an unforgeable
  access manifest a ceremony configured (`records/author-calls.md:610`). Initiation is a linear
  capability (`docs/decisions/decision-reflective-floor.md:68-69`). Admission is
  per profile, the canonical one admitting only when every distinct check passes
  (`records/author-calls.md:609`).
- *Ceremony.* Yes; the start runs inside it. Factors include the (a) capability.
  Dedication: a succession start (`KC84`).
- *State.* Ruled for the canonical profile. `KC84` open. Non-canonical starts,
  admission and state handover are unrostered while the ownership-and-trust
  track is deferred (`docs/decisions/decision-ceremony.md:161-164`).

**Case 11. Changing the clock.**
- *Rule.* A clock change is a use (`records/author-calls.md:610`). Setting time is a crossing that
  requires factors and the handling, so neither a rolled-back nor a
  forward-moved clock reaches expiry (`KC73`, `docs/arcs/key-custody-arc.md:497`).
- *Ceremony.* Yes, use clock change.
- *State.* Ruled as a use; `KC73` open. How the stall answers a jump it did not
  see changed through a ceremony is at `records/author-calls.md:590` (unreviewed, `KC46`), where the
  lane recommends refusal past a profile-set bound with nothing shredded.

**Case 12. A ceremony finds its record broken.**
- *Rule.* `records/author-calls.md:612`: prevention first; the response is set by profile; the canonical
  profile carries the full handling, more than refusal.
- *Ceremony.* The attempted run meets the profile's response. Under the
  canonical profile (S): refuse, alarm, record the break, recover only by a
  re-genesis ceremony at the canonical top ask.
- *State.* Ruled; the full handling is (S). Re-genesis unrostered (U4); `KC74`
  open.

**Case 13. A plain read on a held descriptor.**
- *Rule.* The descriptor is a linear port, `Fd` (`lib/ports/fd.port:16`), and
  possession is a type check ([[banks/capability]] Shard A). A use checks the
  dedication's witness and runs no ceremony unless the profile asks (S, `records/author-calls.md:614`).
- *Ceremony.* None. Factors: none. Dedication: under the canonical profile the
  user's allowance is checked beside possession (`KC92`).
- *State.* Possession built, its linearity ENFORCED
  (`docs/definitions/status-ledger.md:199`). The allowance check has no code.

**Case 14. A verdict travels to another runtime.**
- *Rule.* The canonical baseline tags every answer, signs every answer that
  travels, and signs actions under a scheme of their own owed a design (`records/author-calls.md:618`).
  A tagged answer cannot meet a requirement that names a signature (`records/author-calls.md:616`).
- *Ceremony.* No use in Shard 2 names producing an answer. The planning report's proposal: the
  witness binds `KC82`'s run id when produced inside a run and a fresh nonce
  otherwise, keyed by a working key the ceremony derives per answering piece
  (`.planning/CAPABILITY-USER-MODEL.md:272-286`).
- *State.* Baseline ruled. Which operations count as actions is owed; the cost
  of a signature against a tag is a measurement owed (`records/author-calls.md:618`). No code.

**Case 15. Enrolling a stall.**
- *Rule.* Enrollment is the ceremony: the key is drawn inside register custody
  and split, each share masked by its factor's answer before anything leaves,
  and the whole shredded (`.planning/ROOT-AUDIT.md:231`, R39).
- *Ceremony.* Yes. It sets up the factors later ceremonies ask.
- *State.* Resolution text. `KC19` open, waiting on `KC32`, `KC38`
  (`docs/arcs/key-custody-arc.md:300`). The dealer moment remains inside the
  ceremony, and a distributed generation needs several parties one device lacks.

**Case 16. Recovering after a lost share.**
- *Rule.* Recovery is a re-sharing ceremony from K of the remaining factors,
  with no recovery key whole between ceremonies (`.planning/ROOT-AUDIT.md:232`,
  R40).
- *Ceremony.* Yes.
- *State.* Marked serious there: no path exists yet. `KC55`, `KC9` open. The
  refresh and re-issue arithmetic is built as E221
  (`docs/definitions/status-ledger.md:207`).

**Case 17. Writing an `equivalent` entry in a mutant residue.**
- *Rule.* A change to a test requirement is gated by a capability key minted by a
  ceremony with factors, by the capability-change route; which changes need a
  key, and which factors, is set per profile, canonical the most hardened
  (`records/author-calls.md:625`).
- *Ceremony.* Yes, to mint the key; each entry then presents it.
- *State.* Ruled. Until the ceremony exists no entry counts (`records/author-calls.md:625`).

### The conventional misfires

- **"You need an admin role."** → Privilege is a position held as capabilities
  (`.planning/ROOT-AUDIT.md:182`). The device owner deletes and moves structure
  and reads no other user's contents (`KC81`, `docs/arcs/key-custody-arc.md:528`).
  A posture-change capability held unsplit is the new root
  (`.planning/RUNG2-SECURITY-MODEL.md:173-174`).
- **"You need a root key."** → No root (`records/author-calls.md:599`). What encrypts everything is
  split and whole only inside a ceremony for one derivation (`records/author-calls.md:604`).
- **"A login session is the unlock."** → Every unlock is a ceremony run (`records/author-calls.md:605`),
  and a session-wide whole was Q1's option (a), ruled out (`records/author-calls.md:604`). What is held
  between operations is `KC22`'s, open at `records/author-calls.md:589`.
- **"Elevate for this one command."** → There is no mode. The ceremony's output is
  one operation's labels, and a use is allowed by the dedication's witness
  (`records/author-calls.md:614`).
- **"Put the key in an HSM run by a ceremony officer."** → One holder of every
  piece is Shape A, set aside (`docs/arcs/parts/key-custody-KC82.md:153-161`).
  Published key-ceremony practice is research owed as RQ1 (`:320`).
- **"Require N admins to agree."** → Distinct pieces at distinct seams, which the
  author set apart from a quorum (`records/author-calls.md:606`).
- **"A user is an account with permissions."** → A user holds nothing and is a
  typed verifier beside possession (`records/author-calls.md:614`), and a capability names no holder
  (`records/author-calls.md:620`).
- **"Make the hardening a runtime flag."** → Posture is compiled in and frozen at
  staging (`.planning/RUNG2-SECURITY-MODEL.md:50-54`), and on an OS instance a
  change runs the instance ceremony (`records/author-calls.md:623`).

---

## 5. What's genuinely new / unbuilt: the honest residue

Every item is open. None is resolved here.

1. **The person's factor set, `KC32`.** Open at `records/author-calls.md:597`, unreviewed
   (`docs/arcs/key-custody-arc.md:313`).
2. **The ask per use, `KC82` and `KC83`.** `KC82` is designed and held by the
   author (`docs/arcs/key-custody-arc.md:670`). Its frontmatter still reads
   `status: blocked` on `N1` (`docs/arcs/parts/key-custody-KC82.md:8-9`), which
   `records/author-calls.md:612` ruled, and its question 2 (`docs/arcs/parts/key-custody-KC82.md:247`) holds the handling fixed where `records/author-calls.md:612`
   made the broken-record response profile-set. What the top ask holds is
   `KC83`'s, waiting on `KC32` (`docs/arcs/key-custody-arc.md:552`, `:560`).
3. **The dedication's design, `KC84`.** Open, after `KC82` and `KC83`
   (`docs/arcs/key-custody-arc.md:553`, `:561`).
4. **When a use runs a ceremony of its own.** Owed a later planning pass, the
   author at `records/author-calls.md:614` (`docs/decisions/decision-ceremony.md:310-312`).
5. **A background service inside a user when the user locks.** Unreviewed at
   `records/author-calls.md:640` (`KC85`, `KC87`).
6. **The `Use` type's enumeration.** No list encloses it. The decision's tables
   omit enrollment, recovery, the capability install of `records/author-calls.md:623` and the
   test-requirement key of `records/author-calls.md:625`, and `E359`'s `admit`, `early-use` and
   `release` (Shard 2); successor admission and re-genesis are
   unrostered (`docs/arcs/parts/key-custody-KC82.md:313-314`, U4, U5).
7. **The profile's guarantees clause.** Unrostered
   (`docs/arcs/key-custody-arc.md:575-577`; U1), and it now also carries the
   broken-record response, a user's capabilities, a share's key and lazy
   re-sealing (`docs/decisions/decision-ceremony.md:324-327`).
8. **Conformance's unbuilt half.** Requirement-against-provided subtyping is
   unbuilt (`docs/definitions/status-ledger.md:223`; U3), so every ask a profile
   states is unchecked. No canonical profile exists (U2).
9. **Register custody at rung 1.** `KC61`, unreviewed at `records/author-calls.md:600`. At rung 1 ring 0
   reads the ceremony's window, the outer key and the navigation key
   (`.planning/ROOT-AUDIT.md:230`, R38), converted at rung 2 by `KC65`. The track
   is deferred (`docs/decisions/decision-scope.md:32-34`).
10. **Coercion, `KC80`.** Scheduled later by the author
    (`docs/arcs/key-custody-arc.md:504`). A person coerced into all K answers
    yields every bundle (`.planning/ROOT-AUDIT.md:227`, R35).
11. **The instance ceremony.** Its process design is owed under `records/author-calls.md:623`, and who
    may change a guarantee's minimum is the session's writing
    (`docs/arcs/crypto-primitives-arc.md:1177-1180`).
12. **The legitimacy conditions against the rulings.**
    `.planning/RUNG2-SECURITY-MODEL.md:135-136` makes a K-of-N quorum condition 1,
    and `records/author-calls.md:606` sets the structure apart from a quorum. Its reading of a user as an
    unlock-secret with dedicated capabilities (`.planning/RUNG2-SECURITY-MODEL.md:156`) predates `records/author-calls.md:614` and `records/author-calls.md:620`.
13. **Re-genesis.** Unrostered (`docs/arcs/key-custody-arc.md:644-645`).
14. **Succession beyond the dedication.** A non-canonical start, admission, state
    handover and the seam between a lighter and a canonical instance are
    unrostered with R9 and R30 (`docs/decisions/decision-ceremony.md:161-168`).
15. **Between ceremonies, and the chain's seed.** How the outer layer serves
    operations between ceremonies is `KC86`'s; what seeds the measured chain
    under no root is `KC88`'s (`docs/decisions/decision-ceremony.md:313-318`).
16. **The action-signing scheme.** Which operations count as actions and what
    their signature binds is owed a design (`records/author-calls.md:618`).
17. **Research owed.** RQ1 to RQ6: published key ceremonies, tamper-evident logs,
    register-only key handling, trusted path, separation of duty, and binding a
    capability into a threshold recombination
    (`docs/arcs/parts/key-custody-KC82.md:318-325`).
18. **The section's capture yields the whole.** Irreducible under Q1 (b); Shape C
    confines it to the smallest piece
    (`docs/arcs/parts/key-custody-KC82.md:329-331`).
19. **The admission uses' open seams.** `ask(early-use)` at or above
    `ask(admit)` has no form in `KC82`'s conformance (`key-custody/KC98`,
    `docs/arcs/key-custody-arc.md:696`). Whether `early-use`'s cooling wait
    holds one run open or splits a request from a later confirming run is
    `KC82`'s (`:551`). Who besides the cell writes a bar entry is
    `records/author-calls.md:802`, unreviewed, with (a) the cell alone carried
    by the design and SPEC and (b) a named position open.

---

## 6. Relational anchors: thin notes that should link INTO this bank

- [[decisions/decision-ceremony]]: the settled note, decisions 1 to 7, the uses,
  the 2026-10-03 amendment (Shards 1 to 7).
- [[arcs/parts/key-custody-KC82]]: the design, Shape C, the run, the captured-piece
  yields (Shards 1, 2, 3, 6).
- [[arcs/key-custody-arc]] and [[goals/key-custody]]: the rows `KC73` to `KC94`,
  and `KC98` (every shard).
- [[definitions/split-role]]: the seam the ceremony's pieces sit in (Shard 1, C3).
- [[decisions/decision-profiles]]: conformance, the only configuration (Shards 3, 8).
- [[decisions/decision-reflective-floor]]: the succession wall (Shard 8, Case 10).
- [[arcs/crypto-primitives-arc]]: requirement 9, who may change a guarantee
  (Shard 8, Cases 7 and 8).
- [[definitions/permission-model]]: grants and revocation as ceremony uses
  (Shard 2).
- [[definitions/glossary]] and [[definitions/vocabulary]]: neither holds a
  *ceremony* entry (grep, 2026-11-19); both owe one pointing here.
- [[banks/capability]], [[banks/custody]], [[banks/evidence-and-split]],
  [[banks/profile]], [[banks/effect-and-alarm]], [[banks/wire]]: §3.
- [[definitions/status-ledger]] and `records/conformance-map.md`: the authority
  for every build-state above.
- [[arcs/parts/unknown-program-UP25]]: the `admit`, `early-use` and `release`
  uses, their asks and their `KC74` entries (Shard 2).
