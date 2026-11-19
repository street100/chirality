---
row: shrednet/SN42
arc: shrednet
title: the route primitive, routing's one focal point; a router answers a route or refuses with no route, and a follower walks it step by step
kind: primitive
origin: new
req: 4
status: audited
updated: 2026-11-19
---

# shrednet/SN42: the route primitive

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes. The file
> was written by hand: the dispatch forbade an edit to the arc file, so
> `pack.py --start` was not run; the session has since moved the roster row to
> `designed` (`docs/arcs/shrednet-arc.md:210`). §7 records the design audit,
> which changed the call's refusal and cut its combinators.

## 1. The obligation

- **The row:** a router is a pure total function from a request to a route,
  the decision as one value. Refusal is a value and never a throw.
  Everything downstream follows the route and decides nothing, and a node reads
  only its own step. The row decides whether the primitive covers the one-step
  routers or only the many-step one, and where it lives outside `shrednet`.
- **The ruling it carries:** the author placed route beside `mark` and `seal`
  as a primitive, and ruled the route to be the ordered nodes from client to
  destination (2026-11-18, recorded in `SN40`'s row at
  `docs/arcs/shrednet-arc.md:208`; restated in the plain words of
  `records/author-calls.md:793`; scoped to naming at
  `docs/arcs/parts/shrednet-SN41.md:40-42`). The naming ruling of the same day
  gives a short bare word to an important primitive and a specific name to a
  program-level type (`records/author-calls.md:786`). "Beside" is standing: each
  of the three owns its bare word, and each lives in its own role's directory
  (§2, what a primitive here looks like).
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], *"Reach by identity,
  under rules. A party is reached by its identity through hops and by no global
  name"*, through `SN18`, which builds its router over this primitive, and
  `SN19`, whose hop reads its own step.

## 2. What the tree holds

Measured 2026-11-19 on the working tree at `bd99aa28`, reading only. The audit
re-took every citation at `f9719f04`.

**Bank.** [[banks/wire]] lists `route` absent (`docs/banks/wire.md:96`) and
calls the chatter's `route-*` defs an unrelated homonym
(`docs/banks/wire.md:97-99`). [[banks/unit]] holds the chatter's `Routed` and
`Plan` as shard M of the conversational layer (`docs/banks/unit.md:150`) and
the pipeline's `Order` (fan-out, chain, branch) as shard D (`:141`). No bank
holds routing as one concept. This design finds the homonym reading wrong
(below), and the correction is residue for a `doc-audit` of the wire bank; no
new bank is owed, since the primitive is one module and its consumers are each
in a bank already.

**Name census.** `grep -rnwE` over every `.chiral`, `.prog` and `.port` file
under `lib/` and `prog/` for `Route`, `route-of`, `route-next`, `RouteNext`,
`rn-last`, `rn-step` returns comment prose only (`prog/scriba/chat.chiral:57`,
`prog/scriba/command-loop.chiral:1906`, `prog/prapanca/core/match.chiral:2`),
and no def or constructor carries an `rn-` prefix. The defined `route*` names
are `route-message` (`prog/prapanca/chatter/router.chiral:107`), `Routed`
(`:247`), and `route-name`, `route-skill` local to
`prog/prapanca/chatter/router-test.prog:16-18`. `SN41` holds `route`,
`Route`, `router`, `Router` free for this row
(`docs/arcs/parts/shrednet-SN41.md:228`).

**The routers the tree holds.** Four, one more than the row names.

| router | request | answer | refusal | steps | where |
|---|---|---|---|---|---|
| `E70`'s crossing routing | a crossing name | the wrapper, and separately its entry label | `none` | two: the call goes to the crossing's entry, which tail-jumps to the shared wrapper | table `lib/lowering/tal/crossing-wraps.chiral:22`; `cw-lookup` `:71-76`; `cw-entry` `:85`; `cw-entry-of` `:86-97`; header `:12-19` |
| prapanca's chatter | a message | an `Intent`, then a skill name | `intent->skill` answers `none` for social, clarify and unknown | one per message; `Plan` adds `plan-chain`, a list of skills run in order | `route-message` `prog/prapanca/chatter/router.chiral:107`; `intent->skill` `:130`; `Routed` `:247`; `Plan` `prog/prapanca/chatter/orchestrate.chiral:39-43`; `intent->plan` `:61` |
| prapanca's pipeline match (`E136`) | a request | `match-found`, `match-none` or `match-tied` | two arms, each carrying the listing, `tied` also the tied ids | one | `prog/prapanca/core/match.chiral:1-8`, `:76`; `prog/prapanca/core/types.chiral:97-99`; its one consumer `prog/prapanca/pipeline/plan.chiral:99-101` |
| REACH-MODEL's `route` | a mark, the table, the way list | `(List Hop)` | an empty hop list, and *"the fold continues"* | many | `.planning/REACH-MODEL.md:286-296`; signatures `:108-109` |

Six facts the table rests on:

1. **E70 decides twice.** Erase looks up the wrapper and discards it, calling
   the entry instead (`lib/lowering/tal/erase.chiral:343-344`, `(some
   wrapper)` bound and unused). Emit then inverts the entry label and looks the
   wrapper up again (`lib/lowering/compile-emit.chiral:235`, `:289`, through
   `cw-entry-of`). The table is read eight times in four compiler modules: six
   lookups by name (`erase.chiral:239`, `:343`; `compile-emit.chiral:235`,
   `:271`, `:289`; `lib/module/loader.chiral:472`, where a pure-spined extern
   whose name has a route is refused) and two whole-table reads
   (`compile-emit.chiral:323`, `cw-wrappers`; `sys-linkage` deriving its
   bindings, `lib/lowering/tal/sys-linkage.chiral:93`).
2. **E70's table is a leaf on purpose.** The erase image imports `tal-ssa` and
   cannot import `sys-linkage`, so the table imports `prelude/prelude` alone
   (`lib/lowering/tal/crossing-wraps.chiral:4-6`, `:20`). Any primitive E70
   re-points onto must be importable under that constraint.
3. **REACH-MODEL's hop list reads as places to try.** `Hop` is *"one place to
   try"* (`.planning/REACH-MODEL.md:286`), and a way that cannot serve
   *"returns an empty hop list, so the fold continues"* (`:295`). The author's
   ruling makes the route the ordered nodes a parcel crosses
   (`docs/arcs/shrednet-arc.md:208`), and the forwarding of `:280-282` reads a
   path: a hop opens its own layer and sends what is left on the link it names.
   The two readings differ, and the arc's `SN40` row already equates the hop
   list with the ruled route.
4. **The gate yields no reason.** *"An unauthorized party meets no refusal. It
   holds no function that yields hops"* (`.planning/REACH-MODEL.md:111-113`).
   A refusal that said why would be information at the one gate the security
   model has.
5. **No party holds a whole route but its sender.** In the gated path each
   endpoint builds its own half-route and the splice joins them on the wire:
   *"either endpoint: its own half. Never the other's path"*
   (`.planning/REACH-MODEL.md:247`). A hop *"holds a value with no destination
   field"* (`:253-256`), and the hop's audience reads *"its next link, and the
   length"*, the length being the parcel's (`:493`, `:497`).
6. **A module cannot keep its constructors.** Every `def` and every `data`
   leaves its module with no visibility (`lib/module/loader.chiral:198-206`),
   GAP-28, owned by `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`),
   open. Until it lands, an importer can build any value of a type and case it
   open; `E253` names the same limit for ChaCha20's internals
   (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:297-300`).

**E136's refusal reason, read at its consumer.** `plan-run` maps `match-none`
and `match-tied` to one `plan-no-route listing` and drops the tied ids
(`prog/prapanca/pipeline/plan.chiral:100-101`); scriba's run view then prints
`"no-route"` (`prog/scriba/manas-runview.chiral:222`). No code downstream acts
on which refusal it was. The ids and the listing are for the person who has to
pick a pipeline, and they reach no person today.

**What a primitive here looks like.** A pure module under `lib/prelude/`
carries a checked coordinate, `(module prelude/maybe (cat A) (alt upper))`,
and binds no extern, so its crossing set is empty by derivation
(`lib/prelude/maybe.chiral:6-9`, `E161`); every module under `lib/prelude/`
carries one (`docs/banks/render.md:684`). `Maybe`, `List` and `Pair` are
declared once in `lib/prelude/prelude.chiral:20-27`. Polymorphic defs over
erased type parameters lower inside the compiler itself, for example
`(declare nlen (-> (0 A (type 0)) (List A) I64))` in erase
(`lib/lowering/tal/erase.chiral:38`). A data type parameterised over a kind is
written as `(data Step ((S (type 0)) (O (type 0))) …)`
(`prog/prapanca/fsm.chiral:15`). The directory is the role and `prelude/` is
the base shelf (`MAP.md:23`, `:113`). `seal` lives in `lib/memory/` because
its role is memory discipline, a region block the loader guards as a trust root
(`lib/memory/seal.chiral:1-18`); the mark's planned home is
`lib/crypto/mark.chiral` because its role is a cryptographic name
(`docs/arcs/parts/crypto-primitives-K5.md:327`, `E217`).

**Ledger rung.** None. No element, catalog or ledger row names a route
primitive; `E70` is `design` in the ledger with its table built
(`docs/elements/ledger.md:119`).

### Prior art

The fork is whether one route type serves a single-step lookup and a
many-step path, how refusal is carried, and whether a node reads the whole
route or its own step.

- **A node reads only its own layer.** `FD-53` (`records/findings.md:1323`)
  pins Sphinx, HORNET and TARANET each sealing per-hop state under a secret the
  hop holds and transforming it at every hop, and Tor's channel-local CircID
  (`:1366`). That is the opaque hop view `SN12` builds and `SN31` seals; no
  surveyed system hands a hop the whole route.
- **Sender-written ordered routes with a pointer.** IPv4's source-route
  options carry an ordered address list and a pointer each router advances
  (RFC 791 §3.1); Segment Routing steers a packet through an ordered segment
  list (RFC 8402); IPv6 deprecated its type 0 routing header because a route
  naming two nodes alternately amplifies traffic (RFC 5095). **Unpinned**, owed
  as one `research` row. The amplification class is held here by the frame's
  fixed `H` slots and is [[banks/wire]] W7 (`docs/banks/wire.md:761`).
- **A router whose refusal is absence.** Elm's URL parser answers a `Maybe`
  route and the view cases it; HTTP routers try routes in order, first match
  wins, and fall through to one refusal. **Unpinned**, the same owed row.
  Elm's shape is the call's: the route type holds served routes only, and
  refusal is the absent arm of the language's option type.

Query run: `grep -n` over `records/findings.md` for `rout`, `onion`,
`sphinx`, `mixnet`, `source rout`, `segment rout`; `FD-53` is the only row
that bears on the fork.

## 3. The delta

What §2 leaves missing:

1. **No route type exists.** Four routers answer four shapes: a `Maybe Str`
   plus a label function, a `Maybe Str` and a `Plan` sum, a three-arm match
   sum, and a designed `(List Hop)`. *"A collision may be a missing
   primitive"* (`docs/arcs/parts/shrednet-SN41.md:35-37`), and here it is.
2. **No single eliminator.** Nothing gives a follower its step and the onward
   route as one value, so E70's emit re-asks the router for a step erase already
   held (§2 fact 1).
3. **No home outside shrednet** that E70's leaf can import (§2 fact 2).
4. **REACH-MODEL's `route` is typed as places to try** against the ruled path
   (§2 fact 3); the primitive fixes which one a route is.

Built and kept: E70's table and lookup, the chatter's classifier, the pipeline
matcher, and the prelude's `Maybe`, which carries refusal. The delta is one
pure module and its gate, plus two re-points that are their own rows
(`lowering-and-emit/LE69`, `orchestration-engine/OE19`).

## 4. The shapes

### Shape A: a many-step route inside shrednet

`Route` in `lib/protocol/shrednet/route.chiral`, `CryptoForm`-first per `E341`,
built for `SN18` alone. The one-step routers keep `Maybe`.

- **Costs:** the ruling places route beside `mark` and `seal`, each the
  language's own; a shrednet-local type is a shrednet part. E70's leaf imports
  `prelude/prelude` alone by design (§2 fact 2), and a shrednet module would
  carry `E341`'s index into the compiler's closure, so the tree keeps four
  shapes and regularity fails (`docs/definitions/design-principles.md:21-27`).
- **Forbids:** nothing outside shrednet.

### Shape B: a served route of at least one step, refusal the absent route

`Route S` in `lib/prelude/route.chiral`, one constructor
`route-of (first S) (rest (List S))`, so every route has a first step. A router
answers `(Maybe (Route S))`: a served route, or `none`, which carries no
reason. A one-step router answers `(some (route-of s nil))`. The follower's one
eliminator, `route-next`, answers `rn-last` with the final step or `rn-step`
with a step and the onward route, which is itself a route.

- **Costs:** the two re-points are edits in other lanes: E70's is a compiler
  promotion over eight reads; the chatter's touches `Plan`. Until
  `enforcement/N54` an importer can case `route-of` open and read the rest as a
  list (§2 fact 6), so "the only eliminator" is a convention until then.
- **Forbids:** a router answering a sentinel or throwing; a served route with no
  step, since the constructor takes a first step; a follower dropping a
  refusal, since `none` is an arm of `Maybe` and a case omitting it is refused
  (`jg-nonexhaustive`, `docs/arcs/errors-as-values-arc.md:83`); a walk meeting
  an empty onward route, since `rn-step`'s onward is a `Route`.

### Shape B0: refusal as the empty route

The draft's call. `Route S` over a possibly empty step list, `route-none` the
empty route, and `route-next` answering `rn-end` or a step.

- **Costs:** under the ruling a route is the ordered nodes from client to
  destination, so it holds at least the destination; an empty route is no
  route. Refusal gets two spellings, `route-none` and `route-of nil`. Refusal
  becomes the identity of concatenation, so a refused half joined to a served
  half serves the half (the draft's gate row R3 asserted that identity).
  `rn-end` answers both a refused route and a walked-out route, one arm with
  two meanings: a value of the success type standing for failure, which
  errors-as-values' produced side refuses
  (`docs/arcs/errors-as-values-arc.md:81`, `:158-161`).
- **Forbids:** what B forbids, less the three refusal properties.

### Shape C: a route carrying a typed refusal

`Route S R`, with an arm `route-refused (why R)`.

- **Costs:** every router carries a second parameter that only one of the four
  fills (`match-tied`), and that one's reason is read by no code (§2, E136's
  refusal reason); at the gate the reason is the information
  `.planning/REACH-MODEL.md:111-113` withholds; downstream gains a second value
  to decide on, against the row.
- **Forbids:** nothing B does not, and it re-admits a decision downstream.

### Shape D: a route indexed by its length

`Route S n`, `n` the step count or a bound such as the medium's `H`, so a route
longer than the frame's slots does not construct.

- **Costs:** a router's length is computed from its request, so every answer
  packs an existential; no sized type in the tree is data-dependent in this way
  (`Pool n` and `Buf s A n` take their size from the caller,
  `lib/memory/buf.chiral:34-35`). The one-step routers carry an index that means
  nothing to them.
- **Forbids:** an over-long route at construction, which `SN8`'s per-medium
  `H` and `SN10`'s encoder hold where the bound lives.

The shapes differ in what they cost and forbid, and the tree settles none of
them, so the row takes a SPEC (`docs/definitions/working-discipline.md`, the
build rule).

## 5. The call

**Shape B.** It meets the ruling (a route holds at least one node), E70's
import constraint, and errors-as-values together, and the one-step routers
become one-step routes with no second form. B0 makes refusal a route value
standing for failure; C adds a reason no code reads and the gate withholds; D
adds an index three of four routers pay for.

### Decisions

| # | Question | Disposition | Rationale |
|---|---|---|---|
| 1 | Does the primitive cover the one-step routers | RESOLVED: yes. A one-step route is `route-of s nil`. No information is lost: E70's two labels are a two-step route, the chatter's skill a one-step route, and each `none` stays `none` | the ruling makes route a language primitive (`docs/arcs/shrednet-arc.md:208`); four shapes for one decision is the missing-primitive collision (`docs/arcs/parts/shrednet-SN41.md:35-37`); regularity (`docs/definitions/design-principles.md:21-27`) |
| 2 | What a route is | RESOLVED: one path, ordered steps from first to last, at least one step. Whether `SN18`'s router answers one route and re-routes on a failed give, or a ranked list of routes, and how it folds its ways, is DEFERRED(`shrednet/SN18`) | the author ruled the route to be the ordered nodes from client to destination (`docs/arcs/shrednet-arc.md:208`); a concatenation of alternative first hops is no path |
| 3 | Refusal | RESOLVED: no route. A router answers `(Maybe (Route S))`, and `none` is refusal, carrying no reason. Refusal composes by `Maybe`'s own combinators (`maybe-then`, `lib/prelude/maybe.chiral:15`), so a refused part refuses the whole | a served route holds at least the destination (decision 2), so an empty route has no meaning to carry; errors-as-values' produced side refuses a success value standing for failure and its consumed side makes the `none` arm unskippable (`docs/arcs/errors-as-values-arc.md:81`, `:83`); no reason, by §2 fact 4 and decision 13 |
| 4 | Home | RESOLVED: `lib/prelude/route.chiral`, `(module prelude/route (cat A) (alt upper))`, importing `prelude/prelude` alone and binding no extern | the route's role is a decision as a pure generic value, with no memory discipline (`seal`'s, `lib/memory/`) and no cryptography (the mark's, `lib/crypto/`); `prelude/` is the base shelf (`MAP.md:113`), and `Maybe`, which carries its refusal, is declared there; E70's leaf can import it (`lib/lowering/tal/crossing-wraps.chiral:4-6`); a role directory under any one consumer would put the compiler importing a domain module. A separate module keeps the names out of every closure that does not import it |
| 5 | The surface | RESOLVED: `Route` with one constructor `route-of (first S) (rest (List S))`; `route-next`, answering `RouteNext` with arms `rn-last (step S)` and `rn-step (step S) (onward (Route S))`. Nothing else: the module defines neither a combinator nor a length, and holds neither a table nor an indexed read | each name has a consumer: `route-of` every router; `route-next` every follower, E70's erase taking the entry and handing the onward route to emit (`LE69`), `SN10`'s encoder writing steps into slots. Combinators wait on a consumer whose shape is settled: the chatter's first-match cascade stops at social and clarify, which name no skill (`router.chiral:95-121`, `:130-140`), so it is no first-served fold; `SN22`'s halves are never joined by one party (§2 fact 5); `SN12`'s length is the parcel's. `SN18` or `SN10` adds one through `revisit` when its design needs it. A table router would put `docs/banks/attack-position.md` Shard 11 in the primitive; each router keeps its own lookup |
| 6 | A router's purity | RESOLVED as a named limit: the primitive holds no router type, so a router's arrow is its own declaration. `SN18`'s, `LE69`'s and `OE19`'s routers are declared at `->`, each row's gate checking its own | the kernel types `->` and `=>` apart; a combinator over routers would be the only place the primitive could see one, and decision 5 has none |
| 7 | A router's totality | RESOLVED for the module: `route-next` cases one level and recurses nowhere, checked by `E11`'s classifier under a `(total)` profile in the gate. A router's own totality is DEFERRED(`checker-core/CK22`), the enforce-by-default flip (`docs/arcs/checker-core-arc.md:222`) | |
| 8 | "Downstream decides nothing" | RESOLVED as far as a type reaches: a follower holds `route-next` and no other eliminator once `enforcement/N54` keeps `route-of` in its module (§2 fact 6). Tree-wide, nothing checks that a follower's code makes no other choice, a named limit; for shrednet `SN19`'s gate measures it (each hop's log shows only its next link) | |
| 9 | A node reads only its own step | RESOLVED by placement: a node never holds a `Route`. The sender walks the route with `route-next` and writes each step into its slot (`SN10`); a hop is handed `SN12`'s hop view, a value with its next link and no route, destination or payload field, so reading further is unavailable by type. This primitive does not enforce it: whoever holds a `Route` can walk every step, which is the sender's job. The view is DEFERRED(`shrednet/SN12`); an onward slot the hop cannot open is DEFERRED(`shrednet/SN31`) | `.planning/REACH-MODEL.md:253-256`, `:493-498`; `FD-53`'s systems each seal the onward state per hop |
| 10 | A length bound | RESOLVED: none in the type. The per-medium `H` is DEFERRED(`shrednet/SN8`) and the encoder's refusal of an over-long route `SN10`'s, counted as it walks | Shape D's cost; amplification by hop count is W7 (`docs/banks/wire.md:761`) |
| 11 | E70 re-points | RESOLVED: yes, as `lowering-and-emit/LE69`, after this element builds. One `crossing-route` answering `(some (route-of entry (cons wrapper nil)))` or `none` replaces `cw-lookup` and `cw-entry` at the six lookups; erase takes the entry by `route-next` and the onward route rides to emit, so emit stops re-asking (§2 fact 1). The two whole-table reads are that row's design. It is a promotion, so it serialises with every other compiler build | §2 facts 1 and 2 |
| 12 | The chatter re-points | RESOLVED: yes, as `orchestration-engine/OE19`. `intent->skill` answers `(Maybe (Route Str))`; `plan-single` and `plan-chain` become one arm over `(Route Str)`, which also makes an empty chain unconstructible; `plan-fan` and `plan-reply` stay, a fan being no path and a reply no route. `route-message` answers an `Intent`, so under regularity that row renames it | `orchestrate.chiral:39-43` |
| 13 | The pipeline match (`E136`) | RESOLVED: stays as it is, and the primitive needs no reason arm. `match-tied` is a router that could not decide, reporting to the person who must; no follower acts on its reason (§2, E136's refusal reason). A router whose refusal a person reads answers its own sum around the route, as `E136` does; its found arm could carry a one-step route and gains nothing. That `plan-run` drops the tie before any person sees it is a defect of that consumer, residue below | `types.chiral:97-99`; `plan.chiral:100-101` |
| 14 | Names | RESOLVED: the six names of decision 5 (`Route`, `route-of`, `RouteNext`, `rn-last`, `rn-step`, `route-next`) are listed in `E342`'s outside file by this element's SPEC, the rule for a shrednet row defining names outside `lib/protocol/shrednet/` (`docs/arcs/parts/shrednet-SN41.md:268`, question 5). None has a second definition site, none carries a reserved component, none equals a reserved bare word (`:270`, question 7). `RouteNext`'s arms take its prefix, the tree's arm convention (`:215-218`). The fields `first`, `rest`, `step`, `onward` make no global. The primitive defines no bare `route`; ruling `:786` gives bare words to primitives, so whether `SN18`'s fold keeps REACH-MODEL's spelling `route` is `SN18`'s under `SN41`'s gate | §2 name census |

No question is left for the author.

### What the call fixes for `SN18`

`SN18`'s router is `(-> Mark HopTable (List Way) (Maybe (Route Hop)))` open and
`(-> Mark Grant HopTable (List Way) (Maybe (Route Hop)))` gated, the two
signatures of `.planning/REACH-MODEL.md:108-109` with the route type replaced.
Each way's arm answers `(Maybe (Route Hop))`, a way that cannot serve answers
`none`, and the fold over ways is `SN18`'s (decision 2). The arc's `SN18` row
reads *"refusal as an empty hop list"*; under this call refusal is `none`.

## The position

Not swept, because the primitive holds none of the listed positions: it builds
no bytes, formats nothing, parses nothing, frees nothing, indexes no table and
crosses nothing ([[banks/attack-position]] Shards 1 to 11). Decision 5 keeps a
keyed table out of it so Shard 11 stays with each router: `SN18`'s `HopTable`
and E70's `cw-lookup`. Route amplification (RFC 5095, unpinned) is held by `H`
and is W7 in [[banks/wire]]; [[bug-classes]] holds no amplification class,
named for the register.

## 6. The mint packet

- **Elements:** one. The type and its eliminator constrain each other:
  `route-next`'s two arms exist because the constructor takes a first step, and
  `rn-step`'s onward is a route only because no route is empty. The two
  re-points are their own rows in their own arcs (`LE69`, `OE19`): each is
  complete without the other, and E70's is a promotion.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Category:** VAL, a pure value module, category A, empty port set.
- **Depends on:** nothing unbuilt. `E161`'s coordinate and `E11`'s classifier
  are built. `E342`'s outside file receives the names when `E342` builds.
  `enforcement/N54` is no build dependency; until it lands, decision 8's
  sole-eliminator guarantee is a named limit.
- **Catalog row:**
  `| E<NN> | **The route: a router's decision as one value, at least one step, refusal no route, and one eliminator a follower walks.** lib/prelude/route.chiral, (module prelude/route (cat A) (alt upper)), importing prelude/prelude alone so the erase image can import it: Route, generic in its step type, one constructor route-of over a first step and the rest; a router answers (Maybe (Route S)), none the refusal, carrying no reason; route-next, the only eliminator, answering rn-last with the final step or rn-step with a step and the onward route. No combinator, no length, no table, no index. A one-step router answers a one-step route. A node never holds a route: the sender walks it, and a hop reads shrednet/SN12's view. Until enforcement/N54 an importer can case route-of open, a named limit. Consumers: shrednet/SN18's router (Route Hop); E70's crossing routing (lowering-and-emit/LE69) and prapanca's chatter (orchestration-engine/OE19), each re-pointed by its own row | primitive | the tree's own routers: E70's crossing table (lib/lowering/tal/crossing-wraps.chiral), prapanca's chatter router (prog/prapanca/chatter/router.chiral:1-15), shrednet/SN18's route; FD-53 for a hop reading only its own layer (Sphinx, HORNET, TARANET); sender-written routes (RFC 791 §3.1, RFC 8402, RFC 5095) and refusal as an absent route (Elm's URL parser) owed research | OURS | the route primitive of shrednet/SN42, ruled beside mark and seal (docs/arcs/shrednet-arc.md:208): routing's one focal point, so a router decides once and everything downstream follows its route | SH |`
- **Ledger row,** appended at the end of the ledger's last table (`E349` its
  last row, measured 2026-11-19):
  `| E<NN> | route | design | the route primitive: Route (route-of first rest), route-next (rn-last, rn-step) in lib/prelude/route.chiral, category A, importing prelude/prelude alone; a router answers (Maybe (Route S)); a native judge prog/gate-route.chiral and tools/test/route.sh: next over one and two steps, the walk yielding each step once in order, an empty route refused at check, a consumer dropping none refused at check, the module total, its import and crossing census; four run mutants | shrednet/SN42, shrednet/SN18, shrednet/SN41, E342, E11, E161, enforcement/N54 | SH |`
- **Gate rows,** for the SPEC to fix: R1, `route-next (route-of a nil)` is
  `rn-last a`; R2, `route-next (route-of a (cons b nil))` is
  `rn-step a (route-of b nil)`; R3, walking `route-of a [b, c]` by
  `route-next` yields `a`, `b`, `c` in order, each once, the last by
  `rn-last`; R4, a fixture def at `(Route I64)` whose body is `(route-of nil)`
  is refused at check, so no route has zero steps; R5, a fixture consumer of a
  `(-> I64 (Maybe (Route I64)))` router whose case omits `none` is refused at
  check; R6, the module compiles under a `(total)` profile; R7, the module
  imports `prelude/prelude` alone and its datasheet's crossing set is empty.
  Mutants: M1, `route-next`'s onward dropping its head (R2, R3 red); M2,
  `route-next` answering `rn-last` at every route (R2, R3 red); M3,
  `route-next` reversing the rest (R3 red); M4, `Route`'s constructor taking
  the step list alone, B0's shape (R4 red: `(route-of nil)` constructs).
- **Size:** about six files and 300 lines. `route.chiral` about 30: two data
  (`Route`, `RouteNext`), one def and its declare. The judge about 150 and
  its shell about 90, under `E347`'s 320 and 120 for a seven-row judge
  (`docs/arcs/parts/shrednet-SN9.md`, §6 size); the R4 and R5 fixtures about
  15 each; one phase line in `tools/test/run-tests.sh`; six names in `E342`'s
  outside file. No compiler change and no promotion: nothing in the compiler
  closure imports the module until `LE69` lands.
- **Related:** [[arcs/shrednet-arc]], [[arcs/errors-as-values-arc]],
  [[banks/wire]], [[banks/unit]], [[banks/attack-position]], `E11`, `E70`,
  `E136`, `E161`, `E217`, `E253`, `E258`, `E342`, `shrednet/SN8`,
  `shrednet/SN10`, `shrednet/SN12`, `shrednet/SN18`, `shrednet/SN19`,
  `shrednet/SN22`, `shrednet/SN31`, `shrednet/SN38`, `shrednet/SN40`,
  `shrednet/SN41`, `checker-core/CK22`, `enforcement/N54`,
  `lowering-and-emit/LE69`, `orchestration-engine/OE19`.

Every `E#` named is minted. Every roster row named exists in its arc.

### Residue for the orchestrating session

This run writes only this file, so these are named for homing:

1. **Re-spell four roster rows to the audited call.** `shrednet/SN42`
   (`docs/arcs/shrednet-arc.md:210`) and `shrednet/SN18` (`:186`) read refusal
   as an empty route or hop list, and `orchestration-engine/OE19`
   (`docs/arcs/orchestration-engine-arc.md:181`) reads *"refusal the empty
   route"*; each becomes refusal as no route, `none` of
   `(Maybe (Route S))`. `lowering-and-emit/LE69`
   (`docs/arcs/lowering-and-emit-arc.md:710`) reads *"a Route of at most one
   step"*, where E70's route is two steps (decision 11), and cites
   `lib/lowering/upper/erase.chiral:343`, which is
   `lib/lowering/tal/erase.chiral:343`.
2. **A `doc-audit` of [[banks/wire]]:** `docs/banks/wire.md:96-99` lists
   `route` absent and calls the chatter's `route-*` defs an unrelated
   homonym; both lines move once this mints.
3. **`SN38`'s decision** carries a vocabulary entry for route, which
   `docs/definitions/vocabulary.md` lacks (grep for `route`, none), and the
   route ruling, which holds in `SN40`'s arc row and no `records/author-calls.md`
   row of its own.
4. **One `research` row** pinning RFC 791 §3.1, RFC 8402, RFC 5095 and Elm's
   URL parser, for §2's prior art.
5. **For the register:** route amplification, a route naming one node more
   than once, has no [[bug-classes]] row; [[banks/wire]] W7 holds it for
   shrednet.
6. **For the orchestration lane:** `plan-run` collapses `match-tied` into
   `plan-no-route` and drops the tied ids
   (`prog/prapanca/pipeline/plan.chiral:101`), and the run view prints
   `"no-route"` (`prog/scriba/manas-runview.chiral:222`), so the person never
   learns the request tied. That is a classification merged away under
   [[arcs/errors-as-values-arc]], owed a row in that lane.
7. **Tier, arc-wide:** this design, like the arc's requirement 3 and its
   `SN18`, `SN19` and `SN40` rows, cites `.planning/REACH-MODEL.md` as the
   design source for routing; no human-tier statement of the route model
   exists. The authority for every decision here is the ruling and the tree,
   and REACH-MODEL is cited for its own text. The arc owes a home for the
   model it builds from.

## 7. Design audit, 2026-11-19

**PASS.** No author-tier FLAG. Not minted, by the dispatch.

- **Citation truth.** FIX: the mark's planned home is
  `crypto-primitives-K5.md:327`, which `E217`'s catalog row does not state;
  `cw-lookup` is `:71-76`; the homonym sentence is `wire.md:97-99`; FD-53 names
  Sphinx, HORNET and TARANET, with Tor's CircID at `:1366`, and pins per-hop
  state sealed under the hop's secret, which the design had paraphrased as each
  hop learning its next hop; `MAP.md` is cited by line. FIX: "seven call sites"
  was eight reads, six lookups and two whole-table reads. FIX: the ledger's
  last row is `E349`. FIX: the header said the roster row reads `open`; it
  reads `designed`. The route ruling holds in `SN40`'s arc row and in `:793`'s
  plain words; `records/author-calls.md:786`, the naming row, carries the
  bare-word standing and is now cited for it. Every other citation was read in
  place and holds.
- **Phantom feature.** None. No route type exists; `Maybe` is reused for
  refusal.
- **Shape honesty.** FIX, the call's refusal. The draft's empty-route refusal
  is kept as Shape B0 with its cost: under the ruling a route holds at least the
  destination, refusal took two spellings, refusal was the identity of
  `route-then` so a refused half joined to a served half served (the draft's
  R3 asserted it), and `rn-end` meant both refused and walked out, a success
  value standing for failure (`errors-as-values-arc.md:81`). Shape B is now a
  route of at least one step with refusal `none` of `Maybe`, Elm's shape.
  Shape C stands rejected on new evidence: `E136`'s reason is read by no code.
- **Decision discipline.** FIX, decision 5: `route-first`, `route-then`,
  `route-one`, `route-length` and `route-none` were cut. `route-first`'s
  chatter consumer misread the cascade, whose social and clarify arms stop it
  with no skill; `route-then`'s `SN22` consumer contradicts REACH-MODEL's
  splice, where no party holds both halves; `SN12`'s length is the parcel's;
  `route-one` was a second spelling of the constructor. Decision 6 is now a
  named limit, since purity rode on `route-first`. FIX, decisions 8 and 9: the
  draft said a node reading only its own step was resolved for the primitive.
  The onward route is walkable by whoever holds it, and no module can keep its
  constructors until `enforcement/N54` (GAP-28). Decision 9 now places the
  guarantee where the type holds it, `SN12`'s hop view, and decision 8 names
  `N54`. FIX, decision 13: the listing survives a re-point and the tied ids
  are already dropped by `plan-run`; the reason is a person's diagnostic, and
  its loss is residue 6. FIX, decision 4: home judged against `seal`'s and the
  mark's roles. FIX, decision 14: names re-taken for the six-name surface
  against `SN41`'s second-site, component and bare-word rules.
- **Mint packet.** Band `UNASSIGNED`, correct. Catalog, ledger, gate rows,
  mutants and size re-stated for the audited surface; the catalog row no longer
  cites `.planning/`. Every `E#` named is minted.
- **Position sweep.** Not applicable, as §The position states.
- **Prior art.** FD-53 restated to what it pins. RFC 791, 8402, 5095 and Elm's
  URL parser remain owed research, unpinned.
