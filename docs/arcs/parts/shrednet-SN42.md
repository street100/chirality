---
row: shrednet/SN42
arc: shrednet
title: the route primitive, routing's one focal point; a router answers a route, refusal is the empty route, and a node follows its own step
kind: primitive
origin: new
req: 4
status: draft
updated: 2026-11-19
---

# shrednet/SN42: the route primitive

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes. The file
> was written by hand: the dispatch forbade an edit to the arc file, so
> `pack.py --start` was not run and the roster row still reads `open`
> (`docs/arcs/shrednet-arc.md`, row `SN42`). The session moves it to
> `designed`.

## 1. The obligation

- **The row:** a router is a pure total function from a request to a route,
  the decision as one value. Refusal is an empty route and never a throw.
  Everything downstream follows the route and decides nothing, and a node reads
  only its own step. The row decides whether the primitive covers the one-step
  routers or only the many-step one, and where it lives outside `shrednet`.
- **The ruling it carries:** the author placed route beside `mark` and `seal`
  as a primitive, and ruled the route to be the ordered nodes from client to
  destination (2026-11-18, recorded at `docs/arcs/shrednet-arc.md:208`; scoped
  to naming at `docs/arcs/parts/shrednet-SN41.md:40-42`). A primitive in that
  sense is the language's, as `seal` is `E258`'s (`lib/memory/seal.chiral:1-18`).
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], *"Reach by identity,
  under rules. A party is reached by its identity through hops and by no global
  name"*, through `SN18`, which builds its router over this primitive, and
  `SN19`, whose hop reads its own step.

## 2. What the tree holds

Measured 2026-11-19 on the working tree at `bd99aa28`, reading only.

**Bank.** [[banks/wire]] lists `route` absent (`docs/banks/wire.md:96`) and
calls the chatter's `route-*` defs an unrelated homonym
(`docs/banks/wire.md:98-99`). [[banks/unit]] holds the chatter's `Routed` and
`Plan` as shard M of the conversational layer (`docs/banks/unit.md:150`) and
the pipeline's `Order` (fan-out, chain, branch) as shard D (`:141`). No bank
holds routing as one concept. This design finds the homonym reading wrong
(below), and the correction is residue for a `doc-audit` of the wire bank; no
new bank is owed, since the primitive is one module and its consumers are each
in a bank already.

**Name census.** `grep -rnwE` over every `.chiral`, `.prog` and `.port` file
for `Route`, `route-of`, `route-none`, `route-one`, `route-then`,
`route-first`, `route-next`, `route-length`, `RouteNext`, `rn-end`, `rn-step`
returns comment prose only (`prog/scriba/chat.chiral:57`,
`prog/scriba/command-loop.chiral:1906`, `prog/prapanca/core/match.chiral:2`).
The defined `route*` names are `route-message` (`prog/prapanca/chatter/router.chiral:107`),
`Routed` (`:247`), and `route-name`, `route-skill` local to
`prog/prapanca/chatter/router-test.prog:16-18`. `SN41` holds `route`,
`Route`, `router`, `Router` free for this row (`docs/arcs/parts/shrednet-SN41.md:228`).

**The routers the tree holds.** Four, one more than the row names.

| router | request | answer | refusal | steps | where |
|---|---|---|---|---|---|
| `E70`'s crossing routing | a crossing name | the wrapper, and separately its entry label | `none` | two: the call goes to the crossing's entry, which tail-jumps to the shared wrapper | table `lib/lowering/tal/crossing-wraps.chiral:22`; `cw-lookup` `:71-77`; `cw-entry` `:85`; `cw-entry-of` `:86-97`; header `:12-19` |
| prapanca's chatter | a message | an `Intent`, then a skill name | `intent->skill` answers `none` for social, clarify and unknown | one per message; `Plan` adds `plan-chain`, a list of skills run in order | `route-message` `prog/prapanca/chatter/router.chiral:107`; `intent->skill` `:130`; `Routed` `:247`; `Plan` `prog/prapanca/chatter/orchestrate.chiral:39-43`; `intent->plan` `:61` |
| prapanca's pipeline match (`E136`) | a request | `match-found`, `match-none` or `match-tied` | two arms, each carrying the listing, `tied` also the tied ids | one | `prog/prapanca/core/match.chiral:1-8`, `:76`; `prog/prapanca/core/types.chiral:97-99` |
| REACH-MODEL's `route` | a mark, the table, the way list | `(List Hop)` | an empty hop list, and *"the fold continues"* | many | `.planning/REACH-MODEL.md:286-296`; signatures `:108-109` |

Four facts the table rests on:

1. **E70 decides twice.** Erase looks up the wrapper and discards it, calling
   the entry instead (`lib/lowering/tal/erase.chiral:343-344`, `(some
   wrapper)` bound and unused). Emit then inverts the entry label and looks the
   wrapper up again (`lib/lowering/compile-emit.chiral:235`, `:289`, through
   `cw-entry-of`). The loader reads the same table as membership: a
   pure-spined extern whose name has a route is refused
   (`lib/module/loader.chiral:472`). `sys-linkage` derives its bindings from
   the table (`lib/lowering/tal/sys-linkage.chiral:93`). Seven call sites in
   four compiler modules, each consulting the router.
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

**What a primitive here looks like.** A pure module under `lib/prelude/`
carries a checked coordinate, `(module prelude/maybe (cat A) (alt upper))`,
and binds no extern, so its crossing set is empty by derivation
(`lib/prelude/maybe.chiral:6-9`, `E161`). Polymorphic defs over erased type
parameters lower inside the compiler itself, for example
`(declare nlen (-> (0 A (type 0)) (List A) I64))` in erase
(`lib/lowering/tal/erase.chiral:38`). A data type parameterised over a kind is
written as `(data Step ((S (type 0)) (O (type 0))) …)`
(`prog/prapanca/fsm.chiral:15`). The directory is the role and `prelude/` is
the base shelf (`MAP.md`, the tree; *"Extension is the type, directory is the
role"*). `seal` lives in `lib/memory/` because its role is memory discipline;
the mark's planned home is `lib/crypto/mark.chiral` because its role is a
cryptographic name (`E217`, `docs/elements/catalog.md:666`).

**Ledger rung.** None. No element, catalog or ledger row names a route
primitive; `E70` is `design` in the ledger with its table built
(`docs/elements/ledger.md:119`).

### Prior art

The fork is whether one route type serves a single-step lookup and a
many-step path, whether refusal carries a reason, and whether a node reads the
whole route or its own step.

- **A node reads only its own next hop.** `FD-53`
  (`records/findings.md:1323`) pins Sphinx, HORNET and Tor: each hop learns its
  next hop and keeps per-hop state under a secret it alone holds. That is the
  opaque form of `route-next`, which `SN31` upgrades to.
- **Sender-written ordered routes with a pointer.** IPv4's source-route
  options carry an ordered address list and a pointer each router advances
  (RFC 791 §3.1); Segment Routing steers a packet through an ordered segment
  list (RFC 8402); IPv6 deprecated its type 0 routing header because a route
  naming two nodes alternately amplifies traffic (RFC 5095). **Unpinned**, owed
  as one `research` row. The amplification class is held here by the frame's
  fixed `H` slots and is [[banks/wire]] W7 (`docs/banks/wire.md:761`).
- **A one-step router whose refusal is absence.** Elm's URL parser answers a
  `Maybe` route and the view cases it; HTTP routers try routes in order, first
  match wins, and fall through to one refusal. **Unpinned**, the same owed row.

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
matcher. The delta is one pure module and its gate, plus two re-points that
are their own rows (§5 decisions 11, 12).

## 4. The shapes

### Shape A: a many-step route inside shrednet

`Route` in `lib/protocol/shrednet/route.chiral`, `CryptoForm`-first per `E341`,
built for `SN18` alone. The one-step routers keep `Maybe`.

- **Costs:** the ruling places route beside `mark` and `seal`, which are the
  language's; a shrednet-local type is a shrednet part. E70 cannot import it
  (its leaf takes prelude only, §2 fact 2), so the tree keeps four shapes and
  regularity fails (`docs/definitions/design-principles.md:21-27`).
- **Forbids:** nothing outside shrednet.

### Shape B: one path type for every router, in the prelude

`Route S`, an ordered list of steps of any type, in `lib/prelude/route.chiral`
with no crypto index. A one-step router answers a route of at most one step.
The follower's one eliminator, `route-next`, answers the end or the step with
the onward route. Refusal is the empty route and carries no reason.

- **Costs:** the two one-step re-points are edits in other lanes: E70's is a
  compiler promotion over seven sites; the chatter's touches `Plan`. An empty
  route means refusal and nothing else, so a consumer whose served route could
  otherwise be empty counts an endpoint as a step.
- **Forbids:** a router answering a sentinel or throwing; a follower indexing
  past its own step, since no indexed read exists; composing an effectful
  router through `route-first`, whose argument arrows are `->`.

### Shape C: a route carrying a typed refusal

`Route S R`, with an arm `route-refused (why R)`.

- **Costs:** every router carries a second parameter that only one of the four
  uses (`match-tied`); at the gate the reason is the information
  `.planning/REACH-MODEL.md:111-113` withholds; and downstream gains a second
  value to decide on, against the row.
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
  `H` and `SN10`'s encoder already refuse where the bound lives.

The shapes differ in what they cost and forbid, and the tree settles none of
them, so the row takes a SPEC (`docs/definitions/working-discipline.md`, the
build rule).

## 5. The call

**Shape B.** It is the only shape that meets the ruling and E70's import
constraint together, and the one-step routers become routes of at most one step
with no second form. C and D each add a parameter that one consumer needs and
three pay for, and C reopens the gate's silence.

### Decisions

| # | Question | Disposition | Rationale |
|---|---|---|---|
| 1 | Does the primitive cover the one-step routers | RESOLVED: yes. A one-step route is a route of at most one step | the ruling makes route a language primitive (`docs/arcs/shrednet-arc.md:208`); four shapes for one decision is the missing-primitive collision (`docs/arcs/parts/shrednet-SN41.md:35-37`); regularity (`docs/definitions/design-principles.md:21-27`) |
| 2 | What a route is | RESOLVED: one path, ordered steps from first to last. `route-first` reads REACH-MODEL's *"the fold continues"* (`:295`) as the first way that serves. Whether `SN18`'s router answers one route and re-routes on a failed give, or a ranked list of routes, is DEFERRED(`shrednet/SN18`) | the author ruled the route to be the ordered nodes from client to destination (`docs/arcs/shrednet-arc.md:208`); a concatenation of alternative first hops is no path |
| 3 | Refusal | RESOLVED: the empty route, carrying no reason. A consumer whose served route could be empty counts an endpoint as a step; `SN40`'s nodes include the client and the destination (`docs/arcs/shrednet-arc.md:208`), so a held value's route is one node and the empty route is refusal alone | `.planning/REACH-MODEL.md:111-113`; a reason is a second decision a follower would act on |
| 4 | Home | RESOLVED: `lib/prelude/route.chiral`, `(module prelude/route (cat A) (alt upper))`, importing `prelude/prelude` alone and binding no extern | `prelude/` is the base shelf (`MAP.md`); E70's leaf can import it (`lib/lowering/tal/crossing-wraps.chiral:4-6`); the coordinate as `lib/prelude/maybe.chiral:9`. A separate module keeps the names out of every closure that does not import it |
| 5 | The surface | RESOLVED: `Route` with one constructor `route-of (steps (List S))`; `route-none`; `route-one`; `route-then`, a route followed by another; `route-first`, over an ordered list of `->` routers on one request, the first non-empty answer or `route-none`; `route-next`, answering `RouteNext` with arms `rn-end` and `rn-step (step S) (onward (Route S))`; `route-length`. No table, no map, no indexed read | each def has a consumer in §2: `route-then` for E70's entry then wrapper and `SN22`'s two half-routes, `route-first` for the chatter's first-match priority order (`router.chiral:95-121`) and the way fold, `route-length` for `SN12`'s hop view and `SN10`'s slot count. A table router would put `docs/banks/attack-position.md` Shard 11 in the primitive; each router keeps its own lookup |
| 6 | A router's purity | RESOLVED: `route-first` takes `(List (-> Q (Route S)))`, so a `=>` router is refused at check where it is composed. A router declared at `=>` and never composed is outside the primitive's reach, a named limit | the kernel types `->` and `=>` apart |
| 7 | A router's totality | RESOLVED for the module: every def recurses structurally over `List`, proven by `E11`'s classifier under a `(total)` profile in the gate. A router's own totality is DEFERRED(`checker-core/CK22`), the enforce-by-default flip (`docs/arcs/checker-core-arc.md:222`) | |
| 8 | "Downstream decides nothing" | RESOLVED as far as a type reaches: a follower holds `route-next` and no other eliminator. That a follower's code makes no other choice is not checked tree-wide, a named limit; for shrednet `SN19`'s gate measures it (each hop's log shows only its next link) | |
| 9 | A node reads only its own step | RESOLVED for the primitive: `route-next` hands one step and the onward route as one value. The hop view that drops the payload is DEFERRED(`shrednet/SN12`); an onward route the hop cannot open is DEFERRED(`shrednet/SN31`) | `FD-53`'s systems each seal the onward state per hop |
| 10 | A length bound | RESOLVED: none in the type. The per-medium `H` is DEFERRED(`shrednet/SN8`) and the encoder's refusal of an over-long route `SN10`'s | Shape D's cost; amplification by hop count is W7 (`docs/banks/wire.md:761`) |
| 11 | E70 re-points | RESOLVED: yes, as its own row in [[arcs/lowering-and-emit-arc]], after this element builds. One `crossing-route` answering `route-of [entry, wrapper]` or `route-none` replaces `cw-lookup` and `cw-entry` at the seven sites. Whether the wrapper rides into the object program so emit stops re-asking (§2 fact 1) is that row's design. It is a promotion, so it serialises with every other compiler build | §2 facts 1 and 2. The row is owed and listed in the residue below |
| 12 | The chatter re-points | RESOLVED: yes, as its own row in [[arcs/orchestration-engine-arc]]. `intent->skill` answers `(Route Str)`; `plan-single` and `plan-chain` become one arm over `(Route Str)`; `plan-fan` and `plan-reply` stay, a fan being no path and a reply no route. `route-message` answers an `Intent`, so under regularity that row renames it | `orchestrate.chiral:39-43`; the row is owed and listed below |
| 13 | The pipeline match (`E136`) | RESOLVED: stays as it is. `match-tied` carries the tied ids and the listing for the person (`types.chiral:97-99`), which decision 3's empty route drops | decision 3 |
| 14 | Names | RESOLVED: every name in decision 5 is listed in `E342`'s outside file by this element's SPEC, the rule for a shrednet row defining names outside `lib/protocol/shrednet/` (`docs/arcs/parts/shrednet-SN41.md`, question 5). None carries a reserved component or bare word (question 7) | §2 name census |

No question is left for the author.

### What the call fixes for `SN18`

`SN18`'s router is `(-> Mark HopTable (List Way) (Route Hop))` open and
`(-> Mark Grant HopTable (List Way) (Route Hop))` gated, the two signatures of
`.planning/REACH-MODEL.md:108-109` with the route type replaced. Each way's arm
answers a `Route Hop`, a way that cannot serve answers `route-none`, and the
fold is `route-first` or `SN18`'s own (decision 2).

## The position

Not swept, because the primitive holds none of the listed positions: it builds
no bytes, formats nothing, parses nothing, frees nothing, indexes no table and
crosses nothing ([[banks/attack-position]] Shards 1 to 11). Decision 5 keeps a
keyed table out of it so Shard 11 stays with each router: `SN18`'s `HopTable`
and E70's `cw-lookup`. Route amplification (RFC 5095, unpinned) is held by `H`
and is W7 in [[banks/wire]]; [[bug-classes]] holds no amplification class,
named for the register.

## 6. The mint packet

- **Elements:** one. The type, its eliminator and its combinators constrain
  each other: refusal is the empty route only because `route-next`'s end arm is
  the only way to see it, and `route-first`'s order is defined by it. The two
  re-points are their own rows in their own arcs: each is complete without the
  other, and E70's is a promotion.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Category:** VAL, a pure value module, category A, empty port set.
- **Depends on:** nothing unbuilt. `E161`'s coordinate and `E11`'s classifier
  are built. `E342`'s outside file receives the names when `E342` builds.
- **Catalog row:**
  `| E<NN> | **The route: a router's decision as one value, refusal the empty route, and one eliminator a node follows.** lib/prelude/route.chiral, (module prelude/route (cat A) (alt upper)), importing prelude/prelude alone so the erase image can import it: Route, generic in its step type, one constructor route-of over an ordered step list; route-none, the refusal, carrying no reason; route-one; route-then, a route followed by another; route-first, the first non-empty answer of an ordered list of pure -> routers on one request, route-none when none serves; route-next, the only eliminator, answering rn-end or rn-step with the step and the onward route; route-length. No table, no index, no map. A one-step router answers a route of at most one step. Consumers: shrednet/SN18's router (Route Hop); E70's crossing routing and prapanca's chatter, each re-pointed by its own row | primitive | the tree's own routers: E70's crossing table (lib/lowering/tal/crossing-wraps.chiral), prapanca's chatter router (prog/prapanca/chatter/router.chiral:1-15), REACH-MODEL's route (.planning/REACH-MODEL.md:286-296); FD-53 for a hop reading only its own next hop (Sphinx, HORNET, Tor); sender-written routes (RFC 791 §3.1, RFC 8402, RFC 5095) and refusal as an absent route (Elm's URL parser) owed research | OURS | the route primitive of shrednet/SN42, ruled beside mark and seal (docs/arcs/shrednet-arc.md:208): routing's one focal point, so a router decides once and everything downstream follows its route | SH |`
- **Ledger row,** appended at the end of the table holding `E341` to `E348`:
  `| E<NN> | route | design | the route primitive: Route (route-of), route-none, route-one, route-then, route-first over pure routers, route-next (rn-end, rn-step), route-length in lib/prelude/route.chiral, category A, importing prelude/prelude alone; a native judge prog/gate-route.chiral and tools/test/route.sh: next over none and one, then's identity and associativity, first's order and refusal, the walk popping each step once in order, length over then, a => router refused at route-first, the module's import and crossing census; five run mutants | shrednet/SN42, shrednet/SN18, shrednet/SN41, E342, E11, E161 | SH |`
- **Gate rows,** for the SPEC to fix: R1, `route-next route-none` is `rn-end`;
  R2, `route-next (route-one s)` is `rn-step s route-none`; R3, `route-then`
  with `route-none` on either side is the other route, and `route-then` is
  associative over three sample routes; R4, `route-first` over refuse, refuse,
  serve `a`, serve `b` answers `a`'s route, over refusers alone answers
  `route-none`, over the empty list answers `route-none`; R5, `route-length`
  of `route-then p q` is the sum; R6, walking `route-of [a, b, c]` by
  `route-next` yields `a`, `b`, `c`, then `rn-end`; R7, the module compiles
  under a `(total)` profile; R8, a fixture passing a `=>` router to
  `route-first` is refused at check; R9, the module imports `prelude/prelude`
  alone and its datasheet's crossing set is empty.
  Mutants: M1, `route-first` answering the last non-empty (R4 red); M2,
  `route-then` swapping its operands (R3, R6 red); M3, `route-next` dropping
  the onward route's head (R6 red); M4, `route-length` counting from one (R5
  red); M5, `route-first` taking an empty answer as served (R4 red).
- **Size:** about five files and 420 lines. `route.chiral` about 70: two data
  (`Route`, `RouteNext`), six defs and their declares. The judge about 220 and
  its shell about 100, under `E347`'s 320 and 120 for a seven-row judge
  (`docs/arcs/parts/shrednet-SN9.md`, §6 size); the `=>` fixture about 15;
  one phase line in `tools/test/run-tests.sh`; eleven names in `E342`'s
  outside file. No compiler change and no promotion: nothing in the compiler
  closure imports the module until the E70 row lands.
- **Related:** [[arcs/shrednet-arc]], [[banks/wire]], [[banks/unit]],
  [[banks/attack-position]], `E11`, `E70`, `E136`, `E161`, `E217`, `E258`,
  `E342`, `shrednet/SN8`, `shrednet/SN10`, `shrednet/SN12`, `shrednet/SN18`,
  `shrednet/SN19`, `shrednet/SN22`, `shrednet/SN31`, `shrednet/SN38`,
  `shrednet/SN40`, `shrednet/SN41`, `checker-core/CK22`.

Every `E#` named is minted. Every roster row named exists in its arc.

### Residue for the orchestrating session

This run writes only this file, so these are named for homing:

1. **Open a row in [[arcs/lowering-and-emit-arc]]:** E70's crossing routing
   re-pointed onto the route (decision 11). Its gate: the compiler's fixpoint,
   C2 equal to C3, and the emitted bytes unchanged.
2. **Open a row in [[arcs/orchestration-engine-arc]]:** the chatter re-pointed
   onto the route, `plan-single` and `plan-chain` merged, `route-message`
   renamed (decision 12).
3. **A `doc-audit` of [[banks/wire]]:** `docs/banks/wire.md:96-99` lists
   `route` absent and calls the chatter's `route-*` defs an unrelated
   homonym; both lines move once this mints.
4. **`SN38`'s decision** carries a vocabulary entry for route, which
   `docs/definitions/vocabulary.md` lacks (grep for `route`, none).
5. **One `research` row** pinning RFC 791 §3.1, RFC 8402, RFC 5095 and Elm's
   URL parser, for §2's prior art.
6. **For the register:** route amplification, a route naming one node more
   than once, has no [[bug-classes]] row; [[banks/wire]] W7 holds it for
   shrednet.
