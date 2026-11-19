---
row: shrednet/SN41
arc: shrednet
title: the name check, every shrednet name against the names the tree already assigns
kind: tool
origin: new
req: 6
status: draft
updated: 2026-11-18
---

# shrednet/SN41: the name check

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes. The file
> was written by hand: the dispatch forbade an edit to the arc file, so
> `pack.py --start` was not run and the roster row still reads `open`.

## 1. The obligation

- **The row:** every shrednet type and part name is compared against the names
  the tree already assigns, and a collision fails the check. `SN1`'s names come
  first, since `E341` builds only after this row rules on `Sealing`, `clear` and
  `sealed` (`docs/elements/catalog.md:772`, `docs/elements/ledger.md:594`).
- **Serves:** requirement 6 of [[arcs/shrednet-arc]], *"One account of
  shrednet. The tree's statements of shrednet agree with the author's"*. The
  author's statement here is the naming ruling and the socket ruling's
  constraint that no name conflict with one the tree has assigned
  (`records/author-calls.md:785`, `:786`).
- **The rulings it applies, each scoped to naming:**
  1. a short bare word belongs to an important primitive; a program-level type
     takes a specific name, and that is a lean (`records/author-calls.md:786`);
  2. a collision may be a missing primitive (the dispatch, quoting the same
     session);
  3. name things for chirality and attach no old name
     (`.planning/SHREDNET-RECOVERY.md:111-123`, A6);
  4. route is a primitive beside mark and seal (`docs/arcs/shrednet-arc.md:208`);
  5. the settled part names: client, destination, node, route, socket,
     protocol, parcel, connection, with the media REACH-MODEL's bus and tether
     (`docs/arcs/shrednet-arc.md:208`; `.planning/DISPATCH-QUEUE.md:1764`).
- **The tree's own test for one spelling:** regularity, *"things that look the
  same behave the same"*, and a trade of regularity against concision goes to
  regularity (`docs/definitions/design-principles.md:21-27`, `:111-112`).

## 2. What the tree holds

Measured 2026-11-18 at `5ef2a4c5`, reading only.

**Bank.** No bank holds naming. [[banks/module]] §4 refracts "you need
namespaces" as a phantom, which `E154`'s row confirms
(`docs/elements/catalog.md:485`). The nearest settled work is two decision
notes on a spelling collision, `docs/decisions/decision-ord-verdict-names.md`
and `docs/decisions/decision-bits-op-names.md`. No bank shard is owed by this
row: the check is a gate over spellings, and the notes above are its
precedent.

**The census.** A scratch s-expression walk over every `.chiral`, `.prog` and
`.port` file under `lib/` and `prog/` collected every top-level name: 11,786
names, 7,195 `def`, 2,225 `declare`, 667 `data`, 1,531 constructors, 147
`extern`, 15 `porttype`, 6 `profile`. Two untracked files of another lane were
in the walk (`prog/demo/passman-min`, `prog/gate-peel-index.chiral`); no
collision below comes from them. Each shrednet name was matched exactly, and
then as a hyphen component.

| what exists | where | rung |
|---|---|---|
| name lookup is one flat search: local binder, atoms, constructors, data types, globals, prims, in that order | `resolve`, `lib/surface/surface.chiral:207-219` | IMPLEMENTED |
| a constructor shadows a global of the same spelling in any module holding both: `SN1`'s audit probe V5 | `docs/arcs/parts/shrednet-SN1.md:89` | measured 2026-11-18 |
| two defs of one name in one blob are refused, `duplicate label` | `lib/module/resolve.chiral:57` | ENFORCED |
| a name reaches every later extent of a blob, imported or not (PRB-112) | `records/lenses/gaps.md:391` | ENFORCED, as a defect |
| `E331` refuses a name whose owner is not visible, and a use that sees two owners; its evidence names one `Subject` per namespace (`subj-ctor`, `subj-def`, …), so a constructor against a global of one spelling is not shown closed by it | `docs/elements/catalog.md:762`; `docs/elements/specs/E331-import-scope-SPEC.md:64` | DESIGNED |
| the label collision in the flat emitted space, thirteen instances, hand-renamed | `docs/elements/catalog.md:485` (`E154`) | DESIGNED |
| a reserved spelling refused at load: an extern naming a `Bits` operation, a `seal` declared at any other type | `docs/decisions/decision-ord-verdict-names.md` §1; `lib/module/loader.chiral:637` (`jg-seal-type`) | ENFORCED |
| a walker that already emits one line per top-level `def`, `data` and constructor, with its path; it asserts nothing and bash judges | `prog/shape-census.prog:1-40`, rows `SC-def-name`, `SC-data-name`, `SC-ctor-head` at `:232-237`, `:412`; `docs/definitions/shape-census.md:68-70` | IMPLEMENTED, Phase 34 |
| no row of that walker emits `declare`, `extern`, `porttype` or `profile` names | `prog/shape-census.prog:468-472` | none |

**Exact collisions measured.** Every other shrednet name the arc writes is free
as an exact spelling; the full list is §5's table.

| shrednet name | row | the tree's holder | where |
|---|---|---|---|
| `clear` | `SN1` | grid's global, blanking a `(Grid n)` | `lib/protocol/grid.chiral:134`, `:181` |
| `put` | `SN7` | the stdio extern, write without a newline | `lib/ports/stdio.port:11` |
| `Frame` | the frame group, `SN10` | the pretty printer's worklist frame, in the prelude | `lib/prelude/doc.chiral:96` |
| `frame` | the same | an x64 def | `lib/lowering/x64/mach.chiral:53` |
| `Mark` | `SN16` | scriba's editor mark; its rename to `CursorAnchor` is ruled and open as `scriba/S16` | `prog/scriba/mark-region.chiral:20`; `docs/arcs/scriba-arc.md:124` |
| `seal` | REACH-MODEL's party address, `SN21`, `SN23` | `E258`'s sandboxed block, a known-key extern whose type the loader guards | `lib/memory/seal.chiral:18`; `lib/module/loader.chiral:637` |
| `Chunk`, `chunk` | `SN16`'s chunking | prapanca's `Chunk`; http's `chunk` constructor | `prog/prapanca/chatter/divide.chiral:49`; `lib/protocol/http.chiral:478` |
| `View` | `SN12`'s views | render's `View` and its constructor | `lib/protocol/render.chiral:61-62` |
| `pair` | `SN24`'s pairing, as a verb | the prelude's `Pair` constructor | `lib/prelude/prelude.chiral:20-21` |
| `emit`, `tick` | `SN9`'s schedule, as candidates | an x64 def; the supervisor's constructor | `lib/lowering/x64/emit.chiral:11`; `lib/runtime/supervisor.chiral:100` |
| `endpoint` | prose of `SN25`, `SN26` | three sample defs | `prog/samples/prapanca-chatter-live.prog:42`, `prapanca-deep-research-live.prog:35`, `prapanca-divide-live.prog:29` |

**Meaning collisions measured.** A gate over spellings cannot see these.

| word | shrednet's meaning | the tree's meaning | where |
|---|---|---|---|
| seal, sealed, sealing | `SN1`'s `sealed`, crypto applied; REACH-MODEL's seal as a party's address and as the act of encrypting; the kernel's file seals that `SN4`'s `pool-map` reads, `F_GET_SEALS`, `F_ADD_SEALS`, `F_SEAL_SHRINK`, `F_SEAL_SEAL`, and `SN5`'s pool "sealed against shrinking" | `E258`'s seal block and its arms `seal-arr`, `seal-bytes`, `seal-harr`; `aead-seal`; a sealed program, undumpable | `lib/memory/seal.chiral:1-18`, `lib/memory/buf.chiral:67-68`; `lib/crypto/poly1305.chiral:217`; `records/author-calls.md:789`, `:790`; `.planning/REACH-MODEL.md:123`, `:682`; `docs/arcs/parts/shrednet-SN4.md:4`, `:87`; `docs/arcs/shrednet-arc.md:172-173` |
| node | a member of a route (`SN40`) | a process-runtime seen as a participant in the communicating graph, a peer | `docs/definitions/vocabulary.md:55-60` |
| grant | bearer bytes the endpoint issued, checked at route formation (`SN25`, `canvas/G7`) | a capability in its active role, brought to a crossing to authorize the act | `docs/definitions/vocabulary.md:85-90`; `docs/arcs/canvas-arc.md:80` |
| protocol | the kind of sending, declared through `(profile …)` | port protocol, the state a port advances; `lib/protocol/` holds port-protocol data layers | `docs/definitions/vocabulary.md:70-74`; `MAP.md:127` |
| socket | an endpoint's address, ruled (`SN6`) | the kernel object at the crossing: `Sock`, "the socket registry", `socketpair` | `lib/ports/sock.port:1`, `:16`, `:63` |
| pointer | a party's signed record of its latest index mark (`SN21`) | a machine address, "a boxed value's pointer" | `docs/banks/memory.md:464`; 18 word hits under `docs/definitions/` and `docs/banks/` |
| ceremonial | a published, long-lived route (`SN22`) | a ceremony, the one handling every recombination, grant and dedication runs | `.planning/REACH-MODEL.md:195-211`; `docs/banks/ceremony.md:44-46` |
| index | `SN1`'s "security index"; `SN21`'s "index mark", a party's list of what it holds | a type's index, the data-term index | `docs/arcs/shrednet-arc.md:169`, `:189`; `docs/banks/erasure.md:78` |
| link | a link between two nodes, its id in a hop slot | the lowering's linkage | `lib/lowering/tal/sys-linkage.chiral:111` (`link-lib`) |
| rule | a served value's rule (`SN27`), the author's word (`docs/goals/own-web.md:114`) | the reflective floor's `Rules`; the prapanca gate's `gate-rule` family | `lib/typing/reflect-floor.chiral:22` |
| table | the router's `Table` (`SN18`) | 17 top-level names carry a `-table` component, `E70`'s routing table among them | census |
| splice | joins two half-routes (`SN22`) | `str-splice`, `qr-splice` | census |
| identity | a party's identity slot (`SN23`) | a cell's identity, the kernel's memo key | `records/author-calls.md:773` |
| slot, emission | `SN9`'s schedule slot and emission discipline | the lowering's slot emission; `SN10`'s header slots | `records/author-calls.md:788`; `docs/arcs/shrednet-arc.md:178` |
| port, host | no shrednet part may take either (the row) | a typed crossing in a membrane; canvas's surface placer | `docs/definitions/vocabulary.md:62-68`; `docs/arcs/canvas-arc.md:21-22` |

**Prior art.** FD-136 finds that five published languages keep a verdict and a
relation apart in unqualified spelling (`records/findings.md:4453`), the ground
`decision-ord-verdict-names.md` settled on. Haskell 2010 ch. 5, pinned as
`ENTH2010` (`records/findings.md:5311`), refuses an ambiguous unqualified name
at its use, which is `E331`'s two-owner refusal; Haskell needs no check at the
definition because its names are module-qualified, and this tree's lookup is
flat (`surface.chiral:207-219`). A grep of `records/findings.md` for `shadow`,
`name clash`, `ambiguous occurrence`, `package-lint`, `prefix convention`,
`flat namespace` and `coding conventions` pins nothing more. Owed research,
unpinned: Emacs Lisp's coding conventions, a package prefix on every global in
one flat namespace, and `package-lint`, which checks every definition carries
it, the nearest published gate of this shape; and C's single external-symbol
namespace, whose linker refusal is this tree's `duplicate label`.

## 3. The delta

1. **No check exists.** Nothing compares a module's names against the tree's.
   `duplicate label` fires only when two defs share a blob, and the
   constructor-over-global shadow fires on nothing (§2 V5).
2. **The walker lacks four namespaces.** `declare`, `extern`, `porttype` and
   `profile` names are not emitted, and `seal`, `put` and `Rules` live there.
3. **The meaning collisions are unruled.** Fifteen words in §2 carry a second
   meaning in the tree, and no tracked file says which side keeps each.
4. **`SN1`'s three names are unruled**, and `E341` is held on them.

**Verdict:** a real delta. Items 3 and 4 are ruled once, in §5. Items 1 and 2
are the element.

## 4. The shapes

### Shape A: a one-time ruling

- **Form:** §5's tables, carried into the decision `SN38` writes.
- **Costs:** nothing built.
- **Forbids:** nothing after today. About forty names land with `SN7` to `SN43`,
  each unchecked, and a ruling cannot fail.

### Shape B: a gate over exact spellings only

- **Form:** every top-level name a shrednet row defines, matched against every
  top-level name in `lib/` and `prog/` across all seven namespaces.
- **Costs:** about 300 lines on the walker that exists.
- **Forbids:** an exact collision, both directions. It passes `Sealing`,
  `sealed`, `Seal` and `Pointer`, every case §2's second table holds, so it
  cannot judge the question `E341` waits on.

### Shape C: a one-time ruling plus a gate

- **Form:** §5 rules each word once. The gate holds Shape B's exact match, plus
  a reserved-word file the ruling writes, one word per line with its owner and
  citation, failing a shrednet name whose hyphen or camel-case component is a
  reserved word.
- **Costs:** Shape B's, plus one data file. The ruling's meaning judgments are
  made once by a person reading, and a later word with a second meaning is
  caught only if it is reserved or collides exactly.
- **Forbids:** an exact collision both ways, a later shrednet name built on a
  ruled word, and a later lane's name taking a shrednet spelling.

### Shape D: tree-wide uniqueness of every top-level name

- **Form:** Shape B with every module as subject.
- **Costs:** red on landing over `E154`'s thirteen label collisions and `E331`'s
  forty two-owner roots (`docs/elements/specs/E331-import-scope-SPEC.md:71`).
- **Forbids:** every duplicate. That is `E154`'s and `enforcement/N53`'s ground,
  rostered, and two rows owning one check is the collision this stage exists to
  catch.

### Shape E: a load-time refusal of reserved names

- **Form:** the loader refuses a declaration naming a shrednet name, as it
  refuses a `seal` at another type and as `decision-ord-verdict-names.md` (b3)
  refuses a declaration naming a `Bits` operation.
- **Costs:** a loader change, a compiler generation, a promotion in the serial
  lock. The tree's load-time reservations guard prims and trust roots; a
  library's names in the trust base widen it for a spelling.
- **Forbids:** what Shape B forbids, at load. It judges no meaning either.

## 5. The call

- **Chosen:** Shape C, a one-time ruling plus a gate. Only a person reading can
  say that `sealed` means two things; only a gate keeps forty later names from
  colliding. A, B and E each miss one of the two. D is two other rows' check.

### SN1's three names, first

| # | Question | Disposition | Rationale |
|---|---|---|---|
| 1 | `sealed` and `Sealing` | RESOLVED: both fail | the bare word `seal` is held in code by `E258`'s block, a trust root whose type the loader guards (`lib/memory/seal.chiral:18`, `loader.chiral:637`), and by ruling 1 a short word stays with its important primitive. Inside this arc alone the word already has four meanings beside `SN1`'s: a party's address (`.planning/REACH-MODEL.md:682`), the act of encrypting (`:123`), the kernel's file seals `SN4`'s `pool-map` reads and `SN5` asserts (`F_SEAL_SHRINK`, `docs/arcs/parts/shrednet-SN4.md:4`, `:87`), and `E258`'s block; the tree adds `aead-seal` and the undumpable sealed program (§2's first meaning row). The kernel's seals are the kernel's names at a crossing, kept as `recvmsg` is, so `SN4` and `SN5` keep them; that leaves `SN1` as the meaning to move. Regularity decides it (`design-principles.md:21-27`). The word is also wrong for most parts: a mark's upgrade is a hash, a pointer's a signature, an identity's a key binding (`docs/arcs/shrednet-arc.md:200-202`) |
| 2 | `clear` | RESOLVED: fails, and the shrednet side renames | exact collision with grid's global (`grid.chiral:134`), measured shadowed by the constructor (§2 V5). Grid keeps its name: question 1 moves `clear`'s partner away regardless, the three spellings move together as `decision-ord-verdict-names.md` moved `Ord`'s three, and grid's `clear` is built and called in another lane where the rename buys nothing once shrednet leaves the word. Observed for grid's owner, not required: grid's siblings are `grid-new`, `grid-close` and `put-cell` (`grid.chiral:130-133`), and ruling 1's lean would give it a specific name |
| 3 | The new spellings | RESOLVED: the kind `CryptoForm`, the values `insecure` and `secure` | `insecure` and `secure` are the author's own words for exactly these two forms: *"we cant do the secure form. so we can do the insecure versions ready to be upgraded"* (`docs/goals/own-web.md:122-124`), and requirement 5 reads *"Insecure says so in its type"*. Neither occurs as an atom in any `.chiral`, `.prog` or `.port` file, measured. The kind's name ties the values to crypto: the arc already writes "the `clear` form" for a part's crypto form a dozen times (`SN10`, `SN12`, `SN22`, `SN23`), and the `Crypto` prefix keeps it apart from a syntactic form and from a security level, which in this tree means a classification. Values stay bare, as `Ord`'s `less`, `equal`, `greater`: a two-valued kind read in every signature, with no other holder, and the direction at `records/author-calls.md:773` makes it the first instance of a tree-wide pattern, built now and upgraded with crypto later |
| 4 | What `E341` changes | RESOLVED, clerical, for the session | the module `lib/protocol/shrednet/crypto-form.chiral`, ledger module `crypto-form`; index constants spelled `<part>-crypto-form`; the catalog and ledger rows at `docs/elements/catalog.md:772` and `docs/elements/ledger.md:594` re-spelled; the arc's `SN1` row (`docs/arcs/shrednet-arc.md:169`) re-spelled. `SN1` §5 question 9 deferred the names here, so its SPEC takes them with no revisit. One gain for `SN1` question 12: `insecure` has zero atoms tree-wide, so its literal count can walk all of `lib/` and `prog/` as question 5's does, which grid's 56 hits of `clear` forbade |

### Every other shrednet name

A constructor of a shrednet sum takes a short prefix of its type, as `Way`'s
arms do (`w-held`) and the tree's arms do (`sfd-ok`, `rfd-r`, `m-flat`); the
index values of question 3 are the one exception, for its reason. A protocol's
`(profile …)` name is `<kind>-protocol`, since the walker counts profile names
with the others and `parcel` is already a part. Where a row is undesigned, the
verdict is the constraint, and its design spells under the gate.

| name | row | verdict | spelling |
|---|---|---|---|
| `connection`, `Connection` | `SN7`, `SN40` | HOLDS, settled | free |
| `socket`, `Socket` | `SN6` | HOLDS, ruled. The kernel object keeps `Sock`, `sock-*` and `socketpair`: a crossing mirrors the kernel's names as `recvmsg` does, which A6 does not reach. Bare "socket" in prose means the address; the kernel's is "a `Sock`" | free |
| `client`, `destination` | `SN40` | HOLDS, settled. "Client" elsewhere is the initiating end, the same referent | free |
| `node`, `Node` | `SN40` | HOLDS, settled. The same referent as `vocabulary.md:55-60`, the peer-in-the-graph view. Canvas's `Node` is design only and retires (`docs/arcs/canvas-arc.md:74`) | free |
| `route`, `Route`, `router`, `Router` | `SN42`, `SN18` | HOLDS, ruled a primitive. Prapanca's `route-message` and `Routed` (`prog/prapanca/chatter/router.chiral:247`) are an instance `SN42` already names | free |
| `protocol`, `Protocol` | `SN13`, `SN14`, `SN40` | HOLDS, settled. A connection's protocol is that port's protocol, narrowed, the same family as `vocabulary.md:70-74`; shrednet defines no `Profile` (`lib/typing/kernel.chiral:69`) | profile names `stream-protocol`, `parcel-protocol`, `fd-handoff-protocol`, `pool-bus-protocol`, `ask-give-protocol`, `tether-protocol` |
| `parcel`, `Parcel` | `SN40`, `SN10` | HOLDS, settled | free |
| `bus`, `tether`, `medium` | `SN7`, `SN29`, `SN40` | HOLDS, settled media | free |
| `Hop`, `Way`, `w-held`, `w-bus`, `w-peer`, `w-tether`, `w-near` | `SN18` | HOLDS | free |
| `Table` | `SN18` | FAILS ruling 1's lean: a bare generic word on a program-level type, 17 tree names carry it | `HopTable` |
| `put`, `hear` | `SN7` | `put` FAILS, exact (`stdio.port:11`), and the arc already uses "put up" for a rule serving a value (requirement 4). `hear` moves with it, regularity | `connection-put`, `connection-hear`, on `bbuf-put`'s prefix pattern |
| `frame`, `Frame` | `SN10`, `SN11` | the type FAILS, exact, in the prelude (`doc.chiral:96`). Prose "frame" HOLDS for the parcel's byte layout, the sense `lib/protocol/apc.chiral:42`, `:62` already gives `enc-frame` and `dec-frame` | codec `enc-parcel`, `dec-parcel`; a layout type, if one is needed, `ParcelLayout` |
| `Mark`, `mark` | `SN16` | HOLDS by ruling 1, the author's own example. Collides exactly with scriba's `Mark` until `scriba/S16` lands, so `SN16` builds after `S16`. Whether party and socket are kinds of the mark is open to the author (`.planning/DISPATCH-QUEUE.md:1764`) | free once `S16` lands |
| `alg`, `digest`, `size`, `chunk` | `SN16` | HOLDS as field binders, which make no global | free |
| `fnv1a-64` | `SN16` | HOLDS. Apc's hash is `fnv1a` (`apc.chiral:43`), a different spelling | free |
| `Chunk`, `whole`, `chunked` | `SN16` | a type `Chunk` FAILS, exact (`divide.chiral:49`). The arms take its prefix | `Chunking`, arms spelled by `SN16` |
| `ask`, `give`, `have` | `SN17` | HOLD as words. As parcel kinds they are a sum's arms and take its prefix; prapanca writes ask for a model query (`ask-ok`, `oracle-ask`) | arms spelled by `SN17` |
| `View`, the three views | `SN12` | a bare `View` FAILS, exact (`render.chiral:61`) | `HopView`, `HolderView`, `AskerView` |
| `seal`, `Seal` | `SN21`, `SN23` | FAILS. In code `seal` is `E258`'s, loader-guarded; `Seal` is the same word. The party address's name is DEFERRED(`shrednet/SN23`), and the author is asked which primitive ruling 4 meant (below) | not `seal` |
| `identity`, `Identity` | `SN23` | HOLDS as the author's word for a party's identity. A bare `Identity` type FAILS by regularity against the kernel's cell identity (`records/author-calls.md:773`) | DEFERRED(`shrednet/SN23`), with the open mark question |
| `party`, `Party` | `SN21`, `SN23` | HOLDS | free |
| `pointer` | `SN21` | FAILS by regularity: the tree's pointer is a machine address | `Signpost` |
| index mark | `SN21` | FAILS by regularity against the type index; `SN20` already calls a party's held marks its holdings | `holdings`, the field binder; prose "the holdings mark" |
| `summary` | `SN20` | FAILS ruling 1's lean | `HoldingsSummary` |
| ceremonial route | `SN22` | FAILS by regularity against the ceremony bank | "standing route"; free as a word |
| `splice`, `introduction` | `SN22` | `Splice` takes a specific name (`str-splice` holds the word for strings); `Introduction` HOLDS (`apc-intro` is another spelling) | `RouteSplice`, `Introduction` |
| `link`, `Link` | `SN10`, `SN24` | FAILS ruling 1's lean, against the lowering's linkage | `NodeLink` |
| `pairing`, `Pairing` | `SN24` | HOLDS. No shrednet def `pair` (`prelude.chiral:21`) | `Pairing` |
| `grant`, `Grant` | `SN25`, `canvas/G7` | HOLDS. A collision that is one primitive: a grant across a route is the vocabulary's grant, a capability brought to a crossing to authorize the act (`vocabulary.md:85-90`). `SN25`'s design states it so, and `SN38`'s decision widens the vocabulary entry past "a held port" | `Grant` |
| revocation | `SN26` | HOLDS | free |
| `rule`, `Rule` | `SN27`, `SN28` | the word HOLDS, the author's. A type takes a specific name against `Rules` (`reflect-floor.chiral:22`) | `ReachRule` |
| `slot`, emission | `SN9` | FAILS by regularity: the lowering's slot emission, and `SN10`'s header slots, which keep "slot" | the schedule's unit `beat`; `emit` and `tick` are taken exactly |
| `endpoint` | `SN25`, `SN26` | HOLDS in prose as a connection's end. No shrednet def `endpoint` (three sample defs) | none |
| envelope, header, payload, tag, sequence, expiry, signature | `SN10`, `SN21` | HOLD as field binders. A tag's type is `E212`'s, never a second `Tag`; a `Signature` type waits on `SN33`, since "signature" is also a type's signature | free |
| `sock-recv-fd`, `RecvFdR`, `rfd-r`, `rfd-closed`, `rfd-err` | `SN3`, `E339` | HOLD | free |
| `pool-map`, `PoolMapR` | `SN4` | HOLD | free |
| `nb-sys-get-seals`, `nb-sys-add-seals`, their `-t` wrappers, `pool-create-sealed`, `pm-unsealed` | `SN4` | HOLD: the kernel's file seals named at their crossing, exempt from the component match by question 7 | free |
| the peer-credential crossing | `SN43` | spelled by its design, under the gate | `sock-` family |
| `port`, `host` | none | reserved. No shrednet part takes either | none |

### The gate

| # | Question | Disposition | Rationale |
|---|---|---|---|
| 5 | The subject set | RESOLVED: every top-level name defined under `lib/protocol/shrednet/`, plus each name a shrednet row defines elsewhere, listed in the gate's outside file by that row's SPEC | `SN3`, `SN4` and `SN43` land in `lib/ports/` and `lib/lowering/tal/`, which a directory cannot hold |
| 6 | The match | RESOLVED: exact, across the seven namespaces as one set, both directions, so a later lane taking a shrednet spelling also fails | V5 shows a constructor and a global collide across namespaces; Shape B |
| 7 | The reserved file | RESOLVED: `seal`, `sealed`, `sealing`, `port`, `host`, `pointer`, `ceremony`, `ceremonial`, `emit`, `emission`, each with its owner and citation from §2, matched against a shrednet name's hyphen and camel-case components | the words §5 failed by meaning. Its human home is `SN38`'s decision, which cites the file and restates nothing. One exemption, by question 1's reasoning: a name in the outside file marked `kernel-seal` mirrors the kernel's file seals at a crossing and skips the component match, keeping the exact match. `SN4`'s design proposes six such names, `nb-sys-get-seals`, `nb-sys-add-seals` and their `-t` wrappers, `pool-create-sealed` and the arm `pm-unsealed` (`docs/arcs/parts/shrednet-SN4.md:227`, `:275`, `:316`, `:418`, `:425`); each is exact-free today, measured, and each is listed with the mark |
| 8 | Its implementation | RESOLVED: three rows in `prog/shape-census.prog`, `SC-declare-name`, `SC-extern-name` (extern and porttype) and `SC-profile-name`, and a bash judge over its output | the walker is a leaf outside the compiler closure, owes no generation, and asserts nothing by design (`shape-census.prog:11-18`); the gate keeps the verdict in bash as that file requires |
| 9 | Which spelling yields when the gate fails | RESOLVED: by rulings 1 and 3 and regularity, never by which side named first | `decision-bits-op-names.md` refused first-named as a rule (cited at `decision-ord-verdict-names.md` §1) |
| 10 | Which primitive holds `seal` | DEFERRED(`shrednet/SN23`); the question goes to the author through the session, who opens the register row | below |

**Carried to the author, non-blocking for this row and for `E341`.** Ruling 4
put route beside mark and seal as primitives. In code, `seal` already names
`E258`'s sandboxed block (`lib/memory/seal.chiral:18`), a trust root whose type
the loader guards. REACH-MODEL uses seal for a party's address. If the ruling
meant the party's address, two primitives want one word; the queue's open
question on whether party and socket are kinds of the mark would retire the
address meaning (`.planning/DISPATCH-QUEUE.md:1764`). Until answered, no
shrednet name is `seal`.

**Position sweep.** Not applicable: the gate reads the walker's output over the
tree's own source and builds, formats, parses, frees, indexes and crosses
nothing exposed.

## 6. The mint packet

- **Elements:** one, the gate. The ruling is this artifact and `SN38`'s
  decision, and mints nothing.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Catalog row:**
  `| E<NN> | **The shrednet name check: every name a shrednet row defines is checked against every top-level name the tree assigns, and against the ruled reserved words.** prog/shape-census.prog gains three register rows, SC-declare-name, SC-extern-name (extern and porttype) and SC-profile-name, so all seven namespaces are emitted with their paths; a bash judge fails when a name defined under lib/protocol/shrednet/ or listed in its outside file matches any name defined elsewhere in lib/ or prog/, in either direction, or when one of its hyphen or camel-case components is a word in the reserved file, each reserved word carrying its owner and citation from shrednet/SN41 §2 | tool | none pinned; Emacs Lisp's package-prefix convention and package-lint, owed research | internal | requirement 6 of the shrednet arc and the author's 2026-11-18 constraint that no name conflict with one the tree has assigned (records/author-calls.md:785); a constructor shadows a global of the same spelling (shrednet/SN1 probe V5), duplicate label fires only inside one blob (lib/module/resolve.chiral:57), and E331 judges a use, never a definition | SH |`
- **Ledger row:**
  `| E<NN> | name-check | design | the shrednet name check: three shape-census rows for declare, extern and porttype, and profile names; tools/test/name-check.sh over its output; the reserved file and the outside file; fixtures N1 to N6 and P1 | shrednet/SN41, E201, shrednet/SN38 | SH |`
- **Size:** about eleven files and 330 lines. `prog/shape-census.prog`, about
  45 lines for three rows on `SC-def-name`'s pattern (`:412`), and three rows in
  `docs/definitions/shape-census.md`; Phase 34's expected row list if
  `tools/test/shape-census.sh` (379 lines) names its rows. `tools/test/name-check.sh`,
  about 150, on `tools/test/closure-linear.sh`'s 137. The reserved file, ten
  lines; the outside file, thirteen today (`SN3`'s five, `SN4`'s eight, six
  of them marked `kernel-seal`). Fixtures of
  10 to 20 lines each under `tools/test/samples/sn41/`: N1 a subject `clear`
  against grid's def, N2 a subject constructor `put` against stdio's extern, N3
  a subject `Frame` against the prelude, N4 a subject name with the component
  `seal`, N5 an outside-file name colliding, N6 a non-subject module defining a
  subject name, each red; P1 a clean subject module, green. One phase line in
  `tools/test/run-tests.sh`. The walker's path list must include `.port`
  files, which the SPEC confirms against `shape-census.sh`. On the live tree the
  subject set is empty until `E341` builds, and the fixtures carry the gate.
- **Order:** `E341` builds on question 3's names now and does not wait for this
  element. `SN16` builds after `scriba/S16`.
- **Related:** [[arcs/shrednet-arc]], `E201`, `E331`, `E154`, `E258`, `E341`,
  `scriba/S16`, `canvas/G1`, `shrednet/SN38`,
  `docs/decisions/decision-ord-verdict-names.md`.

Every `E#` named here is already minted. Every roster row named exists:
`scriba/S16` at `docs/arcs/scriba-arc.md:124`, `canvas/G1` at
`docs/arcs/canvas-arc.md:74`, `canvas/G7` at `:80`, and the `shrednet` rows in
[[arcs/shrednet-arc]].

**Next:** `pipeline-audit` DESIGN on this artifact. Clerical, for the session:
move the roster row `open` to `designed`; open the register row for question
10; re-spell `E341`'s catalog, ledger and arc rows per question 4.
