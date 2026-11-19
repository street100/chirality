---
row: enforcement/N60
arc: enforcement
title: an effect's definition and the user model's tag are one name at the kind; the minted tag is an instance of it; the allowance keys off the kind and is checked beside possession of the instance
kind: law
origin: new
req: 1
status: blocked
updated: 2026-11-19
---

# enforcement/N60: one name for the kind, the instance apart

> One roster row worked up by the `element-design` run. Measured at `7cb56e38`,
> 2026-11-19. The dispatch allowed this one file, so `pack.py --start` was not
> run; the orchestrator moved the roster row to `designed` in `3326a3cf`.
> `docs/arcs/parts/enforcement-N57.md` did not exist when this was written, so
> this design read `N57` from its row and FD-217; the audit read its draft (§6,
> ⚑ 2026-11-19). No probe was run: the
> question is a naming rule over declarations that do not exist yet, and no
> single `bin/chirality` call measures it.

## 1. The obligation

The row (`docs/arcs/enforcement-arc.md:614`) asks whether an effect's
definition, as `N57` would give one (`:611`), and the user model's tag are one
name, so the effect row and the user model share one thing. It allows the
answer no.

What must become true: one rule, written in a settled document, that says

1. which name a user's allowance keys off, and that it is the same name an
   effect definition carries and a module declares it needs;
2. where the line between that name (the kind) and the minted value holding
   authority (the instance) is enforced;
3. what checks the allowance beside possession, statically and at run time,
   so an access passes only when both verify (`records/author-calls.md:614`).

It serves requirement 1, a capability at ENFORCED or its ledger row saying why
not (`docs/arcs/enforcement-arc.md:43`; the row is listed under requirement 1
at `:629`). The user model is half of the capability's second judgment
(`docs/decisions/decision-capability-model.md:65-75`), so a capability kind the
model cannot name cannot reach ENFORCED through it.

## 2. What the tree holds

**The bank.** [[banks/capability]] holds the reading this row leans on: "The
TYPE is the authority", and two ports over one substrate with different types
are different authorities (`docs/banks/capability.md:61-66`). Shard A, the
authority is a linear port whose type is the power, is CONFORMS across nine
port registries (`docs/banks/capability.md:120-129`). The bank names no user
model shard and no tag; the user layer is the residue the rows below own.

**The settled decision.** `docs/decisions/decision-capability-model.md`:

- item 1, a capability is a type, and no kernel table checks authority per
  call for checked code (`:21-28`);
- item 2, the component owning a resource mints its capabilities, "Each kind
  is a type that module owns", a holder narrows by a facet, a revocable mint
  hands the holder a forwarder whose cut the minter's revoker holds (`:36-46`),
  and only revocable capabilities pay the forwarded call (`:62-64`);
- item 3, the user model grants them and the grade semiring carries the grant
  (`:65-66`);
- item 4, the model's engines read grants, mints and witnesses, never the
  types, and are required to agree with the core (`:67-75`).

**The rulings.**

- `records/author-calls.md:614` (ruled 2026-10-03): a user holds nothing; a
  user is a typed verifier checked beside possession; an access passes only
  when the holder's capability and the user's allowance both verify; which
  capabilities a user may use is configurable per profile; the canonical
  profile requires a typed dedication made through a ceremony; the session's
  reading, which stands, has each use check the dedication's witness and run no
  ceremony of its own.
- `records/author-calls.md:735` (direction 2026-10-14): modules and programs
  provide tags that access keys off. The session's reading carries two senses
  of "tag": (2) a module declares the tags it needs and grants itself none, and
  (4) a tag is a typed capability value minted at its declaring crossing (A9)
  carrying an epoch (A8) that revoke advances, never a string; a module
  reaching past its own declaration is refused.
- `records/author-calls.md:607`: authority originates at every part that
  requires verification, each verifying the others; A9 reads it as each
  porttype minted only at its declaring crossing.
- Pending: `:799` (authority as the effect row's set of capability kinds,
  recommended (a)), `:800`, `:801` (observe and control as two kinds,
  recommended (a)), all from `docs/arcs/parts/enforcement-N56.md`.

**The rows that own the pieces.**

| row | owns | state |
|---|---|---|
| `enforcement/N57` (`docs/arcs/enforcement-arc.md:611`) | a definition per effect: name, a kind from a closed set, what must be held, bare-arrow inclusion and discharge | open; design in flight |
| `enforcement/N62` (`:616`) | crossing entries in the row, resolved against K4's label table; what an entry names, crossing or capability, is `N56`'s | open |
| `enforcement/N56` (`:610`) | the grade signature; its §4 puts "the user's allowance as a verifier checked beside possession" outside the signature (`docs/arcs/parts/enforcement-N56.md:310-311`) and its §5 row 8 resolves no principal axis, "the allowance keys off the kind (FD-218)" (`:463`) | designed, blocked |
| `enforcement/N54` (`:608`) | a module exports a type and keeps its constructors: an importer names the type, only the defining module builds or opens a value | open |
| `enforcement/N88` (`:1695`) | the user model holding grants, the mint registry "where each component registers the capability kinds it owns", the witness recorder | open |
| `enforcement/N89` (`:1696`) | the revocable capability: forwarder, revoker, membrane; joins user revocation (`key-custody/KC91`) | open |
| `key-custody/KC92` (`docs/arcs/key-custody-arc.md:618`) | the user as a typed access verifier, both axes verify, canonical requires `KC84`'s dedication | open |
| `key-custody/KC84` (`:553`), `KC91` (`:617`) | the dedication; revocation of a user | open |
| `shrednet/SN48`, `scriba/S17` (`docs/arcs/shrednet-arc.md:217`, `docs/arcs/scriba-arc.md:125`) | the first owning components to mint kinds; both blocked on `N57` | open |

**The live code.** Every authority key in `lib/` today is a crossing name held
as a string.

- `Profile` stores `(ports (List Str))` (`lib/typing/kernel.chiral:69`).
- A profile "freezes a PORT SET", several meet at their intersection, and "A
  profile is an ATTENUATION of that closed set, never a grant"
  (`lib/lowering/compile-front.chiral:409-423`; the intersection at `:433-439`).
- `E261` judges a profile's port set against the crossings the composite's defs
  name, at check time (`lib/typing/port-gate.chiral:1-9`).
- A porttype is opaque and linear and its constructor is the extern at its
  declaring registry (`docs/banks/capability.md:124-128`), so the instance side
  of the split already exists for crossings; the kind side, a declaration a
  user's allowance can name, does not.

**Prior art.** FD-218 (`records/findings.md:6370`), run for this row: at the
kind, Hack, typed Java stack inspection, DCC and Pony make a permission's name
the effect's or the type's (§1); every capability system read keeps authority
in an instance the definition types, Effekt splitting "an effect is an open
demand; a capture is a fixed capability" (§2); one merged name cannot tell two
instances apart (§3), has nothing to revoke (§4), and delegates the whole kind
(§5); a kind the user model allows is sound beside possession and the confused
deputy in place of it (§6); an allowance changed after staging needs a run-time
check, with static groups and dynamic membership the closest precedent
(SACPSS:1498-1500, §4). FD-217 (`:6343`), run for `N57`: two of the five
fields sit on the kind in every precedent (§5, §6), and where an effect names
a resource its instances are generative (§1). Neither row found a source
joining an effect definition's name to a per-user grant with revocation in one
construct (FD-218, NOT FOUND); no further query was run.

**The ledger rung.** `docs/definitions/status-ledger.md` carries no rung for a
user model, a tag or an effect definition; the bundle's rung section lists
none for this row.

**No position sweep.** The row designs a naming rule and the placement of two
checks. It builds, formats, parses, frees, indexes and crosses nothing of its
own, so [[banks/attack-position]] does not apply.

## 3. The delta

The answer is close to a consequence and falls short of one in two places, so
the delta is small and holds no code.

1. **Two names for one kind.** Decision item 2 makes a kind a type the owning
   module owns (`docs/decisions/decision-capability-model.md:39-40`). FD-217
   §4 gives `N57`'s definition a field naming "what must be held", the
   porttype for a crossing effect. Read together they allow two declarations,
   a definition and the type it names, each a candidate for what an allowance
   keys off. Nothing settled says they are one. FD-218 §1 says they can be.
2. **Which "tag".** `:735`'s reading uses one word for the kind a module
   declares (2) and the value it mints (4). No settled document separates
   them, and the manifest (`:735` (1)) needs to know which one a person
   writes.
3. **The run-time half of the allowance.** `:614` requires the allowance to
   verify at each use; decision item 1 forbids a per-call kernel table for
   checked code. The piece that reconciles them, the dedication carried as the
   revoker of the instances minted under it, sits in no row's text: `N89`
   joins user revocation and `KC92` checks the allowance, and neither names the
   other's mechanism as its own.

Everything else has an owner in §2's table: the definition form (`N57`),
crossing entries naming kinds (`N62` after `:799`), constructors kept to the
owner (`N54`), the registry and the user model (`N88`), the forwarder (`N89`),
the dedication (`KC84`, `KC92`). So the delta is one rule in three clauses, and
building it is theirs.

## 4. The shapes

**Naming: what the allowance keys off.**

| shape | form | costs | forbids |
|---|---|---|---|
| N1, one declaration | the effect definition of a crossing kind is the owning module's capability type; its name is the kind's name; a module declares the kinds it needs by that name, the row lists it, the manifest writes it, the registry holds it | `N57`'s "what must be held" field degenerates to the definition itself for a crossing kind and keeps its role for the region kind (a binder) and facets; a finer grant needs a facet type the owner declares | a second namespace; a kind named apart from its type; a grant naming an instance |
| N2, two declarations, keyed on the type | the definition names its held type, the allowance keys off the type | two declarations to keep in step; a definition whose held type serves several definitions is granted as a block | per-definition grants within one type |
| N3, two declarations, keyed on the definition | as N2, the allowance keys off the definition | the user model's names and the decision's kinds differ, and item 2's "each kind is a type" no longer names what is granted | nothing N1 allows |
| N4, a tag namespace | the manifest holds tag strings mapped to kinds | a mapping table to keep current; `:735` (4) "never a string" | nothing; it adds a forgeable layer |

Hack and typed Java are the source of N1 at the kind (FD-218 §1, one line each:
the permission is the effect's name); Effekt is its source for the split (the
effect names the interface, the capture names the instance, FD-218 §2).

**Kind identity.** Under any shape, a kind is the pair of its owning module and
its type name, resolved by the loader, so two modules declaring a type of the
same name declare two kinds. The alternative, a bare name matched as a string
as `Profile` does today (`lib/typing/kernel.chiral:69`), lets any module
declare a kind that aliases shrednet's.

**Run-time half of the allowance.**

| shape | form | costs | forbids |
|---|---|---|---|
| R1, the dedication revokes | an instance minted to a holder under a user's dedication carries a second forwarder built over the minter's, as item 2 builds a facet over its forwarder (`:58-61`), itself a membrane (`:47-53`), its revoker placed with the dedication (`KC84`) and never with the user, who holds nothing (`:614`); the minter's own revoker stands; withdrawing the allowance cuts the second forwarder, and the next use fails | one forwarded call per forwarder per use, the price item 2 names (`:62-64`), so two on an instance its minter also minted revocable | a withdrawn allowance acting at a running program's next use |
| R2, a per-use table | each use consults the user model | a kernel table per call | excluded by decision item 1 (`:21-28`) |
| R3, frozen per staging | the allowance is checked once at staging and a withdrawal waits for the next start | none at run time | a withdrawal reaching a running program |

**Where the rule lands.**

| shape | form | costs |
|---|---|---|
| L1, a decision amendment | a dated item in `docs/decisions/decision-capability-model.md`, cited by `N57`, `N62`, `N88`, `N89`, `KC92` | about 25 lines in one settled note |
| L2, folded into `N57` | `N57`'s design carries the rule | the user model's half then lives in an effect row's design, and `KC92` and `N88` cite a design part for a decision |

## 5. The call

| # | decision | disposition | from |
|---|---|---|---|
| 1 | naming | **RESOLVED: N1.** Decision item 2 already makes the kind a type the owner owns (`docs/decisions/decision-capability-model.md:39-40`); the bank already makes the type the authority (`docs/banks/capability.md:61-66`); a second declaration naming the same kind is two statements of one fact. FD-218 §1 finds the identity in every static permission system read. | item 2, FD-218 §1 |
| 2 | the two senses of "tag" | **RESOLVED.** `:735` (2) is the kind: a module declares the kinds it needs, and the manifest writes kinds. `:735` (4) is the instance: a minted, typed, epoch-bearing value. A grant names a kind and never mints; possession is of an instance. | `:735` (2) and (4), FD-218 §2 |
| 3 | kind identity | **RESOLVED: owning module plus type name, resolved by the loader.** `:735`'s refusal of a module reaching past its own declaration, and A9's one origin per porttype (`:607`), both fail if a name can alias across modules. | `:735` (4), `:607` |
| 4 | where the split is enforced | **RESOLVED, with no new mechanism.** The kind side: the type is exported and its constructors kept (`N54`), so an importer can name a kind and cannot build an instance. The instance side: minted only at the declaring crossing (`:607`), linear (Shard A), revocable through the forwarder where minted so (`N89`). The user model's grant lowers into a bound, the way a profile does (`lib/lowering/compile-front.chiral:423`, "an ATTENUATION ... never a grant"), and holds no constructor. | `N54`, `N89`, `:607`, Shard A |
| 5 | static half of the allowance | **RESOLVED.** At staging, the kinds a program's row names must lie inside the kinds the user is allowed, met by intersection like several profiles (`lib/lowering/compile-front.chiral:413-418`), beside the type check that the instance is held. Both verify or the program does not stage. **DEFERRED** in its exact reading to `enforcement/N56`: under `:799` (a) the comparison is over the row's kinds; under (b) over the binder's authority set. The rule holds either way. | `:614`, `:799`, `N56` |
| 6 | run-time half of the allowance | **RESOLVED: R1 in the canonical profile, R3 available to others.** `:614`'s standing reading has each use check the dedication's witness; decision item 1 forbids a kernel table; item 2's forwarder is the per-use check it allows. So every instance minted to a holder under a user's dedication (`KC84`, generalized by `:614`) carries a second forwarder over the minter's, its revoker placed with the dedication and never with the user, and withdrawal is a cut (`N89`, joined with `KC91`). Where `KC84` places that revoker is `KC84`'s. `:614` makes which capabilities a user may use configurable per profile, and a profile with no dedication has the static half alone. | `:614`, items 1 and 2, `N89`, `KC92` |
| 7 | where the rule lands | **NEEDS-AUTHOR. Recommended: L1.** Settled direction goes to `docs/decisions/`; five rows cite it, and one of them, `KC92`, is in another arc. L1 writes into a note the author confirmed as a whole, so it needs the author's yes. L3, its own decision note citing the model, needs none and puts one model in two notes. | `docs/decisions/decision-ai-tier.md` (the human tier holds settled doctrine); `docs/decisions/decision-capability-model.md:11-13` (the author confirmed the restatement) |

⚑ *2026-11-19 audit: row 7 read RESOLVED and the line below said no question
goes to the author. `docs/decisions/decision-capability-model.md:11-13` records
the five items as a restatement the author confirmed ("ok cool"); a sixth item
appended under that heading reads as confirmed when the author never saw it.
Its revisits so far (EN-96) corrected items against pinned precedent and
added none. L3, a separate note, was a missing option in §4's landing table.*

⚑ *2026-11-19 audit: row 1 also stands on `records/enforcement-arc.md:655`
(EN-61, item 4), "A crossing effect's definition is its porttype", the tree's
prior statement of N1, which §2 did not cite.*

⚑ *2026-11-19 audit: row 6 and R1 had the dedication hold the revoker of
instances "minted to the user". A user holds nothing (`records/author-calls.md:614`),
and item 2 gives the cut of a revocable instance to its minter's revoker
(`docs/decisions/decision-capability-model.md:43-46`). Read together, the
dedication's cut is a second forwarder over the minter's, built the way item 2
builds a facet (`:58-61`), each revoker cutting alone; the cost line counts one
call per forwarder.*

One question goes to the author, row 7. The one dependency on an open call is
row 5's reading under `:799`, and the rule is written to hold under either
answer.

**The question, plainly.** The capability model you confirmed on 2026-11-19
has five items. This design adds a sixth: a capability kind has one name, the
type its owning module declares, and a user's allowance names that kind; the
value that opens a resource is a minted instance of it, held apart; the
allowance is checked once at staging and, in the canonical profile, withdrawing
a dedication cuts every instance minted under it at its next use. May that go
in as item 6 of the note you confirmed, or as a separate decision note that
cites it? **Recommended: item 6.** `N57`, `N62`, `N88`, `N89` and `KC92` read
the capability model in one place, and a second note for one model is a second
statement that drifts from the first. (`docs/decisions/decision-capability-model.md`;
§6 below holds the text.)

**Plainly, for the author's review.** The effect's definition and the user
model's tag are one name for the kind of capability, and two different things
at run time. A module declares the kinds it needs by the type name its owner
gave them; a person allows a user those kinds in the manifest; the value that
actually opens the resource is a minted instance of that type, and holding it
is checked separately. When the canonical profile's dedication is withdrawn,
every instance minted under it stops working at its next use.

## 6. The mint packet

**Elements: none.** The delta is a rule, and every piece it places has a row
that builds it (§3). An element here would build what `N57`, `N54`, `N88`,
`N89` and `KC92` already own.

**What lands instead.** A dated item 6 in
`docs/decisions/decision-capability-model.md`, after item 5, text to write:

> 6. **The kind is one name, and authority is in the instance.** A capability
>    kind is the type its owning module declares, identified by that module and
>    the type's name. An effect's definition for a crossing kind is that
>    declaration (`enforcement/N57`); a module declares the kinds it needs by
>    it; the effect row lists it; the manifest writes it; the mint registry
>    holds it (`enforcement/N88`). The value a crossing mints, carrying its
>    epoch, is an instance of the kind, and authority is the instance's alone
>    ([[records/findings]] FD-218 §2 to §5). A grant names kinds and mints
>    nothing. An access passes when both verify (`records/author-calls.md:614`):
>    at staging, the kinds the program's row names lie inside the user's
>    allowance, beside the type check that the instance is held; at run time,
>    in the canonical profile, every instance minted to a holder under a
>    user's dedication carries a second forwarder over its minter's, its
>    revoker placed with the dedication and never with the user, so a
>    withdrawn allowance is a cut while the minter's own revoker stands
>    (`enforcement/N89`, `key-custody/KC84`, `KC91`, `KC92`). A
>    profile without a dedication has the static half alone. The word "tag" in
>    `records/author-calls.md:735` names the kind in its reading (2) and the
>    instance in its reading (4).

⚑ *2026-11-19 audit: the text gave the dedication the revoker of instances
"minted to a user"; corrected with §5 row 6. It lands only on the author's yes
to §5 row 7. Under L3 the same text opens its own note and cites items 1 to 4.*

**Constraints to register on other rows** (the orchestrator's, one line each):

- `enforcement/N57`: a crossing kind's definition is its owner's type
  declaration, one declaration; "what must be held" names itself for a crossing
  kind. If `N57`'s design returns a definition separate from its type, the
  conflict goes to `reconcile` before either mints.
- `enforcement/N62`: a crossing entry resolves to its kind (module, type) under
  `:799` (a).
- `enforcement/N88`: the mint registry's kinds are the definitions, keyed by
  module and type name; the user model's grants name the same keys.
- `enforcement/N89`: an instance minted under a user's dedication carries a
  second forwarder over its minter's, its revoker placed with the dedication;
  both revokers cut alone.
- `key-custody/KC84`: places the revoker that instances minted under a
  dedication carry; the user holds nothing.
- `key-custody/KC92`: the allowance's static half is the staging comparison,
  its run-time half the dedication's cut through `N89`.

**Row state.** `closed` once item 6 lands, with the constraint lines above
registered. **Size:** one settled note, about 25 lines added and an `updated:`
line; no `lib/` or `prog/` file. Basis: the text above is 22 lines.

⚑ *2026-11-19 audit, `N57`'s draft: `docs/arcs/parts/enforcement-N57.md`
(uncommitted, `status: blocked`) takes N1 as its Shape C, a module's
`porttype` as its capability kind's definition (`:219-255`), and refuses the
separate head as N2, so the `N57` constraint above holds against the draft. It
cites this file at `:174`, `:175` and `:210`; the audit kept those three lines
where they were. It also gives the region kind no definition and the handled
kind nothing held, so the N1 row's "keeps its role for the region kind" is
`N57`'s to settle.*

⚑ *2026-11-19 audit, how this row closes: §3's delta is a rule, not empty, so
the audit's CLOSED verdict (an empty delta the shards already cover) does not
fit, and §6 mints nothing, so a PASS must not run `pack.py --mint`: its guard
refuses only a §3 `**Verdict:** closed` line, which this design does not
carry. On the author's yes and a re-audit PASS, `status: audited`; the roster
row goes `designed` to `closed` by hand once the decision text lands and the
constraint lines are registered (`tools/pack/pack.py:388`, `closed` is set by
hand), its note citing the item.*

⚑ *2026-11-19 audit, edits above line 210 kept their line counts so `N57`'s
citations hold: the preamble (row state and `N57`'s draft), §2's
`port-gate.chiral` cite (`:31-36` carried no claim), and §4's R1 row (the
second forwarder, the user holding nothing, the cost per forwarder).*
