---
row: shrednet/SN12
arc: shrednet
title: "the audience views: `parcel-audience` reads slot 0 of a decoded `Parcel` once and answers `ParcelAudience`: `pa-hop` with a `HopView` (its next link, its own layer's key and check, and an `OnwardParcel` whose one eliminator is its encode, the pair in the type and no payload field), `pa-destination` with the `Payload` alone and no header field, `pa-idle`, or `pa-unopened`; the holder's and asker's views are `SN17`'s decode of the destination's payload; R12 one slice per header slot a node reads plus one end to end, at most h + 1, R13 the claim is a source property that lowering erases"
kind: primitive
origin: new
req: 3, 4
status: audited
updated: 2026-11-22
---

# shrednet/SN12: the audience views

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`, by the dispatch: the arc is not this run's
> to edit, and `--start` moves the roster row (`docs/arcs/shrednet-arc.md:180`).
> The row reads `designed` (moved by the session in `0fc67eab`).

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:180`): the audience views of
  `.planning/REACH-MODEL.md:488-499`. A hop view holding its next link and the
  length and no payload field, a holder view holding which value is wanted, an
  asker view holding the value. In the `insecure` form the bytes are readable
  on the wire and the hop's code still has no field to name the payload. R12
  and R13 (`.planning/REACH-MODEL.md:762-763`) are settled here.
- **The placement it inherits.** `SN42`'s audited design put the guarantee that
  a node reads only its own step on this row: a node never holds a `Route`, the
  sender walks it, and a hop is handed a value with its next link and no route,
  destination or payload field (`docs/arcs/parts/shrednet-SN42.md:292`, decision
  9). `SN10` deferred the first-slot read and the views here
  (`docs/arcs/parts/shrednet-SN10.md:258`, decision 18) and fixed that views read
  the decoded `Parcel`, never the bytes (`:383`, the CWE 436 row).
- **Serves:** requirement 3, *"the seal slot and the per-hop envelope are present
  in the first build, carried in the clear"* (`docs/arcs/shrednet-arc.md:146-150`),
  whose envelope is these slices; requirement 4, reach through hops by no global
  name (`:151-155`), whose hop must be dumb in the four ways of
  `.planning/REACH-MODEL.md:322-325`; and requirement 5's shape for this part, an
  upgrade that edits the producing module alone (`docs/arcs/shrednet-arc.md:156-159`).
- **Goal:** [[goals/own-web]] condition 3, Shrednet, the reach.

## 2. What the tree holds

Measured 2026-11-19, citations re-taken at HEAD `8ce1ccc9`; probes on the
promoted `bin/chirality-bin` (sha256 prefix `efb42830`, 2,150,776 B, unmoved by
`E350`'s build, `c1005f2e`), each through `bin/chirality run`, which runs
contained.

**Bank.** [[banks/wire]] Shard 4, *the envelope and its audiences*, a DECISION
with nothing built (`docs/banks/wire.md:200-216`): one parcel, several
audiences, each reading its own slice; a hop handed a value with no field
holding the payload; a mark's four fields are what an asker holds and what
crosses the wire is separate, since a hop reading `size` and `chunk` is level
four of the observer ladder; how many slices is R12, and the domain separator
`crypto-primitives/K23` (`E207`) is sized by them
(`docs/arcs/crypto-primitives-arc.md:224`); the key-and-context index that would
carry "who may open" is `E214`. No bank is owed: the views are a shard of the
wire bank.

| what exists | where | rung |
|---|---|---|
| the audience table: the hop reads its next link and the length, the holder which value is wanted, the asker the value; a hop's value has no field containing the payload, *"unavailable instead of forbidden"* | `.planning/REACH-MODEL.md:488-499` | DESIGNED |
| the four smartnesses a hop lacks: it does not choose where to send, holds no destination field, cannot count its position, and reads "next link L" or "this is yours" without knowing whether L leads to the recipient | `.planning/REACH-MODEL.md:320-325` | DESIGNED |
| forwarding: open its own layer, send what is left on the link that layer named; the hop's processes per packet: open its layer, peel the payload, re-pad the header, check replay | `:280-282`; `:593-596` | DESIGNED |
| the idiom three times: a splice with two link fields and no key field, a hop with no destination field, a router with no payload field | `:253-256` | DESIGNED |
| a recipient replies on a return route the sender built and never learns whom it answers | `:327-329`, `:614` | DESIGNED, no roster row (§3) |
| a mark's four fields are what an asker holds; what crosses the wire is separate | `:88-90` | DESIGNED |
| per message creation one symmetric derivation per layer; per hop one symmetric open | `:511-512` | DESIGNED |
| the parcel: `Parcel` at `CryptoForm` then `(n I64) (h I64)`, header `(Arr (ParcelSlot f) h)`, body `(Payload f n h)`, a 16 B tag; `SlotId` 0 idle and pad, 65535 delivery, 1 to 65534 `slot-next` refined; the insecure form's key, check and tag zero; the codec typed at `parcel-crypto-form`; forwarding shifts the array one slot and appends a zero slot, keeping `h` | `docs/arcs/parts/shrednet-SN10.md:264-290`, decisions 3, 8, 15 (`:243`, `:248`, `:255`), item 3 (`:347-349`); `E354` | minted, unbuilt |
| the payload: `(Payload f n h)`, one `Bytes` field, `payload-make` its one introduction | `docs/arcs/parts/shrednet-SN8.md:258-269`; `E351` | minted, unbuilt |
| the route: `Route S` with one constructor `route-of (first S) (rest (List S))`, `route-next` the one eliminator; the constructor open until `enforcement/N54` | `lib/prelude/route.chiral:12`, `:21-34`; `E350` | BUILT, Phase 147 (`docs/elements/ledger.md:603`) |
| the hop table: `hop-table-step` splits each decoded parcel on slot 0, idle and pad dropping, `slot-deliver` and `slot-next` joining the heard queue; `connection-hear` answers the oldest heard parcel split into delivered here and onward for `SN19`; a link's closing discards a forwarder's parcels | `docs/arcs/parts/shrednet-SN7.md:331-332`, `:352-354`, `:358`, decision 10 (`:379`); `E357` | audited, minted, unbuilt |
| the module order: `hop-table.chiral` consumes `E354`'s `Parcel`, `enc-parcel` and `dec-parcel`, and each link's outbox holds `(Parcel parcel-crypto-form n h)`, so `parcel.chiral` cannot import the hop table and no def in it can reach a link; the beat writer encodes each built frame and writes its bytes | `docs/arcs/parts/shrednet-SN7.md:135`, `:316`, decision 10 (`:379`) | audited, minted, unbuilt |
| every shrednet data takes `CryptoForm` first; a producer returns its constant | `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:28-40`; `E341` | SPEC audited, unbuilt |
| a constructor takes its type's indices from the expected type, then checks each field at them; with no expected type it infers them from the fields or refuses | `lib/typing/kernel.chiral:1441-1466` (`con-with-targs`, `con-check`) | BUILT |
| every def and every constructor leaves its module; a module keeping its constructors, and refusing a case on them from outside, is `enforcement/N54`, open, its form undecided | `lib/module/loader.chiral:201-212`; `docs/arcs/enforcement-arc.md:608` | open |
| a case omitting a constructor is refused, `non-exhaustive case` | `lib/typing/kernel.chiral:1756`; `lib/typing/diag.chiral:487` | ENFORCED |
| a one-constructor one-field type is its field's word at run time | `lib/lowering/tal/erase.chiral:94-98` (`data-class`, `dc-transparent`); `E265` (`docs/elements/ledger.md:518`) | BUILT |
| the AEAD's open has one failure arm, `op-bad`, for every way a sealed blob fails | `lib/crypto/poly1305.chiral:228`, `:244-247` | ENFORCED, unreached |
| the region buffer: `buf-new` at `(w n)`, `buf-put`, `arr-get` at `(refine I64 (>= 0) (< n))`, `seal-arr` the block's exit; nothing frees | `lib/memory/buf.chiral:15`, `:41-47`, `:67` | BUILT, Phase 61 (`E259`) |
| the names `HopView`, `HolderView`, `AskerView` for the three views; a bare `View` fails (`render.chiral:61`); "slot" kept for header slots | `docs/arcs/parts/shrednet-SN41.md:241`, `:255` | audited (`E342`) |
| the candidate names `ParcelAudience`, `parcel-audience`, `pa-idle`, `pa-unopened`, `pa-hop`, `pa-destination`, `HopView`, `hop-view`, `hop-view-next`, `hop-view-key`, `hop-view-check`, `hop-view-onward` (added by revisit SN-06, free 2026-11-19), `onward-make` and `onward-make-fill` (added by revisit SN-08, free 2026-11-19), `OnwardParcel`, `onward-parcel`, `enc-onward`, `HolderView`, `AskerView` | `git grep -w` over tracked `.chiral`, `.prog` and `.port` files finds none; no component is a reserved component word and no whole name a reserved bare word (`docs/arcs/parts/shrednet-SN41.md:270`); the `pa-` prefix is used once, by `prog/paren-audit.prog` (`pa-st`, `pa-min`, `pa-scan`, `pa-scan-lines`), none of them one of the four arms, and `E342`'s exact rule judges names under the shrednet subject root alone (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:205-213`) | free |

### This run's probes

Source under
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn12/`,
outside the repo. Every file opens with `head.inc`: the kind, a constant `k`,
`SN10`'s `SlotId`, `ParcelSlot`, `Payload` and `Parcel`, then Shape A's
`OnwardParcel`, `HopView` and `ParcelAudience` (§5, the face), a
`parcel-audience` at `(0 n) (w h)` with the two-guard read of slot 0, a peel
that seals a fresh `h`-slot array of idle slots and copies slot `j + 1` into
slot `j`, and two routed parcels: `bus-parcel` at `(2048 8)` over
`[next 5, next 258, deliver]` and `rad-parcel` at `(256 3)`. **Measured,
unpinned.**

| # | form | result |
|---|---|---|
| Q1 | `parcel-audience` of `bus-parcel`, the hop arm's `next` | exit 5 |
| Q2 | a walker that cases each onward open and re-reads it until the destination, answering `100 + blen` of the payload | exit 100: 2148 mod 256, the 2048 B payload reached at step three |
| Q2b | one peel, then the onward's own audience | exit 2: the next hop's 258, slot 1 moved to slot 0 |
| Q2c | one peel, slot 7 of the onward | exit 40: `slot-idle`, the header kept at 8 and re-padded |
| Q3 | an all-idle parcel | exit 1, `pa-idle` |
| Q4 | slot 0's check nonzero, built by the open constructor | exit 2, `pa-unopened` |
| Q4b | a delivery parcel whose tag is nonzero | exit 2, `pa-unopened` |
| Q5, Q5b | a hop function `(-> (HopView k 2048 8) (Payload k 2048 8))` returning the view's `onward`, then its `key` | `load: type mismatch`, both |
| Q6 | the same function casing the onward open, then the parcel, returning its body | loads, exit 7 (`7 + 2048` mod 256): the payload two constructors down |
| Q7, Q7b | `(hop-view 0 …)`, `(hop-view 65535 …)` | `load: cannot prove refinement`, both |
| Q8 | a `(HopView k 2048 8)` holding an onward at `(256 3)` | `load: type mismatch` |
| Q8b | the same view built with no expected type, then held at `(2048 8)` | `load: cannot infer type parameters of hop-view` |
| Q8c | `(pa-destination p)` at `(2048 8)` with `p` held at `(256 3)` | `load: type mismatch` |
| Q8d | `(pa-destination (payload z8))` at `(2048 8)`, an 8 B payload | loads, exit 4: the payload's length is `SN8`'s open hold, `payload-make` and `N54` |
| Q9 | a function rebuilding a received view with `next` 77 and its onward | loads, exit 77: a forged view choosing where to send |
| Q10 | a consumer of `ParcelAudience` omitting `pa-unopened` | `load: non-exhaustive case` |
| Q11 | an `enc-onward` beside a stub `enc-parcel` answering the payload's bytes, applied to the hop arm's onward | loads, exit 3 (`3 + 2048` mod 256): the onward leaves through its encode with no case outside the module |

Q1 to Q4b measure the projection; Q5 to Q8c and Q10 what a type refuses now;
Q6, Q8d and Q9 what waits on `N54`; Q11 the onward's exit. Q1 to Q10 re-run
by the DESIGN audit on `efb42830`, every result reproduced.

### Prior art

- **A hop determines only its next hop.** HORNET requires that *"the routing
  state of a node allows it to determine only the next hop"*, and reveals the
  destination to the last node (`HORNET15:136-138`; pinned under FD-117,
  `records/findings.md:4072`). Sphinx asks that a dishonest mix infer neither the
  path length nor its own position, and concedes first and last to traffic
  analysis (`SPHINXOAK09:89-94`; pinned under FD-53, `records/findings.md:1323`).
  The reach model goes one further than HORNET: the last hop reads "next link L"
  like any other (`.planning/REACH-MODEL.md:325`), and only the destination reads
  "this is yours". This design takes the reach model's line.
- **What is left is made by the hop.** FD-53 finds every surveyed system that
  keeps per-hop state uncorrelated does it by a transformation the hop performs
  under a secret the hop alone holds (`records/findings.md:1323`, Sphinx's
  blinding at `SPHINXOAK09:164-169`). The onward value here is that
  transformation's output, made in the producer.
- **Owed research, unpinned.** A type-level abstraction is broken by
  target-level code unless the translation is fully abstract (Abadi 1998,
  *Protection in programming-language translations*, the Java inner-class
  case); it bears on R13 and has no `FD` row. Haskell's export of a type
  without its constructors is `N54`'s own owed pin. Queries over
  `records/findings.md` for `audience`, `envelope`, `abstract type`, `opaque
  type`, `sealed type` matched nothing on point.

## 3. The delta

1. **No view exists.** Nothing reads slot 0 of a `Parcel` into an audience;
   `E357`'s step reads it inline and queues whole parcels (§2).
2. **No onward value.** Nothing holds "what is left" after a hop opens its
   layer, so a hop handed the onward is handed a `Parcel`, every slot and the
   payload with it.
3. **No refusal for a layer that does not open.** `SN10`'s codec refuses a
   nonzero crypto byte at decode; nothing refuses one on a parcel built by the
   open constructor at the point a hop reads it, and `SN30`'s failed check has
   no arm to land in.
4. **R12 and R13 open** in the reach model (`.planning/REACH-MODEL.md:762-763`).
5. **The holder and the asker.** "Which value is wanted" is a mark
   (`SN16`) inside an ask, and "the value" is the bytes of a give checked
   against it (`SN17`, `docs/arcs/shrednet-arc.md:185`); neither payload grammar
   is designed. The way a give returns, the reach model's return route
   (`.planning/REACH-MODEL.md:327-329`), has no roster row: a grep of the arc
   for `Surb`, `reply` and `return route` finds none.

**Verdict:** a real delta, one element wide for the parcel-level views; the
holder's and asker's views are `SN17`'s (§5 decision 2).

## 4. The shapes

Every shape holds what §2 forces: the views read the decoded `Parcel`, never
bytes (`SN10` decision 18), they carry `CryptoForm` first (`E341`), and the
destination's slice is the payload. They differ in what the hop's value holds
so that it can still send what is left.

### Shape A: the onward an opaque one-field type

- **Form.** `HopView` holds the next link, its own layer's key and check, and an
  `OnwardParcel`, a one-constructor type over the peeled parcel; `ParcelAudience`
  answers `pa-hop`, `pa-destination` with the `Payload`, `pa-idle` or
  `pa-unopened`. All of it lives in the module that keeps `Parcel`'s
  constructors.
- **Measured.** The view's own fields name no payload (Q5, Q5b); the onward's
  pair is the view's (Q8); the projection walks a route to its destination
  (Q2). The payload is two constructors down until `N54` (Q6).
- **Costs.** One more type, and one more def: after `N54` nothing outside the
  module cases `OnwardParcel`, and the module cannot reach a link (the hop
  table imports it, §2), so the onward's one eliminator is its encode,
  `enc-onward`, answering the frame bytes the beat writer writes (Q11).
- **Forbids.** A field of the view naming the payload, the destination or
  another hop's slot, now. After `N54`, every case on the onward: no exported
  def answers its parcel or its slots. Its bytes stay readable by
  `enc-onward` then `dec-parcel`, two calls by name, as the row allows: in the
  `insecure` form the bytes are the wire's (`docs/arcs/shrednet-arc.md:180`),
  and after `SN31` they are sealed under keys the hop lacks.

### Shape B: the view holds the peeled `Parcel`

- **Form.** `(hop-view next key check (onward (Parcel f n h)))`.
- **Costs.** The view's own field is a value with the payload in it: one case
  reaches it now, and after `N54` every def `E354` exports over `Parcel` reaches
  it, `enc-parcel` first, whose bytes are readable in the insecure form, and
  the slot reader `SN10` decision 18 expects. A's onward holds the same parcel,
  but no exported def answers it as a `Parcel`; B's field is one, so
  `.planning/REACH-MODEL.md:497`'s *"no field containing the payload"* fails
  at the view itself.
- **Forbids.** A wrong pair (con-check), and nothing more than A forbids.

### Shape C: the view holds the onward as encoded bytes

- **Form.** `(onward Bytes)`, exactly `parcel-length n h` bytes.
- **Costs.** `dec-parcel` is public, so one call answers the payload, now and
  after `N54`; the length leaves the type; the outbox holds parcels (`E357`),
  so forwarding decodes again.
- **Forbids.** Nothing the bytes do not already show.

### Shape D: the view holds a handle into the hop table

- **Form.** The heard parcel stays in `HopTable`; the view holds its next link
  and a linear handle, and forwarding is a hop-table operation.
- **Costs.** A store inside `E357`'s `HopTable` with a lifecycle: a dropped
  handle holds its parcel for the table's life unless the handle is linear, and
  a linear generic element is unchecked (`checker-core/CK35`). The confinement
  moves to `HopTable`, whose constructor is open until `N54` like every other.
- **Forbids.** What A forbids after `N54`, and the onward's presence in the
  view at all.

The shapes differ in cost and in what they forbid, and the tree settles none,
so the row takes a SPEC (`docs/definitions/working-discipline.md`, the build
rule).

## 5. The call

**Chosen: Shape A.** It is the one shape where no field of the hop's value
names the payload and where `N54` closes every case on the onward, leaving its
encode the one way out: B keeps a `Parcel` the codec's exports read, C hands
the bytes to a public decoder from the view's own field, and D buys A's
property with a store and a lifecycle in another element's table. A's cost,
the onward leaving only through a def in its own module, is the placement the
reach model already gives forwarding: what is left is the hop's own
transformation (FD-53).

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the audiences of one parcel are two: the hop whose slot is slot 0 when it reads `slot-next`, and the destination when it reads `slot-deliver`. An idle or pad slot is no audience, and a layer that does not open is no audience. One def, `parcel-audience`, reads slot 0 and answers one arm of `ParcelAudience`; nothing else reads slot 0, by placement until `N54` and by type after it, when no case on `Parcel` runs outside its module; `E357`'s inline read moves to this def by residue 1 | RESOLVED | `.planning/REACH-MODEL.md:325`, "next link L" or "this is yours"; `SN10` decision 3 (`shrednet-SN10.md:243`); one reader of the first slot, the parser-differential row (`:383`); Q1, Q3, Q10 |
| 2 | the holder's and the asker's views: `HolderView` and `AskerView` are the two readings of `pa-destination`'s payload by verb, an ask's for the holder and a give's for the asker, built by `SN17`'s decode of that `Payload` and never from bytes or a `Parcel`. Constraints carried to it: the holder's view holds what the ask carries of the mark and no field naming the asker or its route; the asker's holds the bytes and the verdict of the check against the mark it asked; names as `SN41` spells them | DEFERRED(`shrednet/SN17`) | the wanted value is a mark (`SN16`, `docs/arcs/shrednet-arc.md:184`) inside the ask's payload grammar, and the value is the give's bytes checked against it (`SN17`, `:185`; `.planning/REACH-MODEL.md:35`); defining either here designs `SN17`'s grammar in this row. What crosses the wire of the mark is separate from what the asker holds (`:88-90`), which `SN17` and `SN16` settle. A true dependency: the destination's slice at the parcel level is the whole `Payload`, built here complete, and nothing stands in for the two views |
| 3 | `HopView`: `next`, the link id refined to 1 to 65534; `key` and `check`, its own layer's two crypto fields; `onward`, an `OnwardParcel`. No field is a `Payload`, a `Parcel`, a slot of another node, a `Route` or a count | RESOLVED | `:493`; the layer is the hop's own slice, opened per packet (`:593`); `SN19` keys its replay cache over the slot (`docs/arcs/shrednet-arc.md:187`); requirement 5 keeps the crypto fields from the first build so `SN30` and `SN31` fill them and add none (`:156-159`), as `SN10`'s parcel does (`shrednet-SN10.md:219-227`); `SN42` decision 9 (`shrednet-SN42.md:292`); Q5, Q5b, Q7 |
| 4 | the length: the view's pair `(n h)`, in its type and no field of the view. The pair is the route's narrowest row, which the frame's field names with the same value at every hop of the route, inside a frame of its link's length; so the hop learns the route's pair and nothing of which link is narrow or how many are, and nothing counts its position. ⚑ *Until SN-18 this read "Every parcel on a link has the one length its medium fixes, so the hop learns nothing from it its link did not tell it"* | RESOLVED | `:493` with `SN42` §2 fact 5, the length being the parcel's (`shrednet-SN42.md:110-111`); `:324`; `SN8` decision 11, ruling (b) (`shrednet-SN8.md:253`, its ⚑ on what the frame says); `SN10` decision 9, the pair field and no length (`shrednet-SN10.md:249`); Q8 |
| 5 | `OnwardParcel`: one constructor over the peeled parcel, what is left: the header shifted one slot, an idle slot appended so it keeps `h`, the body and the tag unchanged. The peel is made inside `parcel-audience`, so the onward never carries the hop's own slot | RESOLVED; its put on the link `E357`'s `hop-table-forward` (decision 17); whether to forward and the replay cache DEFERRED(`shrednet/SN19`) | `.planning/REACH-MODEL.md:280-282`, open its own layer and send what is left; `:593-595`, open, peel and re-pad are one hop's per-packet step, all in the producer once `SN31` seals; `SN10` item 3 (`shrednet-SN10.md:347-349`); Q2, Q2b, Q2c |
| 6 | `pa-destination` holds the `Payload` alone: no header field and no tag, so the destination reads no slot of the route and no hop reads the payload | RESOLVED | `:494-495`; the destination is last, and the route behind it is the sender's (`shrednet-SN42.md:292`); `Payload`'s one field is `Bytes` (`shrednet-SN8.md:258-269`); Q8c |
| 7 | `pa-unopened`: slot 0's key or check holding a nonzero byte, or, at `slot-deliver`, the tag holding one; and a pair outside the medium rows. It carries no reason. A hop arm never reads the tag. After `SN30` and `SN31` it is a check that fails or a layer that does not open, in the same arm | RESOLVED | the insecure decoder refuses the same bytes (`shrednet-SN10.md:248`), so this arm fires on a parcel built by the open constructor, the encode re-check's reason (`:251`); requirement 5 forbids `SN30` adding an arm every consumer must face (`docs/arcs/shrednet-arc.md:156-159`); the AEAD's open answers one failure arm (`lib/crypto/poly1305.chiral:228`), so malformed and not-for-me read alike, this design's answer to the open question at `.planning/REACH-MODEL.md:814-815`; a hop cannot verify the end-to-end tag in the sealed form, so the insecure form does not either; Q4, Q4b |
| 8 | `parcel-audience` takes `(w n) (w h)`, typed at `parcel-crypto-form`, and is total: the pair tested a medium row, then slot 0 read by the two-guard form | RESOLVED | `SN10` decisions 10 and 15 (`shrednet-SN10.md:250`, `:255`); `buf-new` takes its length at `w` (`lib/memory/buf.chiral:41`); `SN10` probe R4b |
| 9 | what the type enforces now, at load: no field of `HopView` is the payload (Q5, Q5b); `next` within 1 to 65534 (Q7); a view's onward, and a destination arm's payload, at the parcel's pair (Q8, Q8c); `pa-destination` reaches no header by any path, since `Payload` holds one `Bytes`; a consumer facing every arm (Q10); `parcel-audience` takes a `Parcel` and no `Bytes`, so it is no second reader of the frame (`SN10`'s CWE 436 row, `shrednet-SN10.md:383`). A `Parcel` or a view built by its constructor is decision 10's (Q4, Q9) | RESOLVED | `con-with-targs` and `con-check` (`lib/typing/kernel.chiral:1441-1466`); the refinement; `jg-nonexhaustive` (`:1756`) |
| 10 | what waits on `enforcement/N54`: any importer can case `OnwardParcel` and `Parcel` open and read the payload and the onward slots (Q6: destination, position and lastness all learnable), and can build a `HopView` naming a link the parcel did not (Q9: choosing where to send). After `N54`: `HopView` and `OnwardParcel` keep their constructors in the codec's module; a hop reads `next`, `key` and `check` by `hop-view-next`, `hop-view-key` and `hop-view-check`, and takes the view's `onward` by `hop-view-onward` (decision 17); `OnwardParcel` has no exported eliminator but `enc-onward` (decision 17), so a hop's code reads the onward only by its bytes, as decision 17 names; `ParcelAudience` exports its constructors, since a forged `pa-hop` needs a kept `HopView` and a forged `pa-destination` hands its maker nothing it lacked | named limit, the hold `N54`'s | `docs/arcs/enforcement-arc.md:608`; the same limit `E350` names (`lib/prelude/route.chiral:12`) and `E357` names for `Connection` (`shrednet-SN7.md:372`, decision 3) |
| 11 | the home: `lib/protocol/shrednet/parcel.chiral`, `E354`'s module | RESOLVED | after `N54`, a view module elsewhere would need `parcel.chiral` to export a slot reader and a `Parcel` builder for the peel, and an exported builder undoes `N54` for `E354`'s parcel (its pair, its zeros); `SN10` decision 18 already expects the slot's id to leave through a def that module exports, *"which that design names"* (`shrednet-SN10.md:258`). **`E354`'s audited design is not reopened and owes no revisit:** no `SN10` decision changes; the face is added after `E354`'s and its imports stay `memory/buf` and `payload` (`shrednet-SN10.md:264-265`); the re-pad moves from `SN19`'s share of decision 18 to this row's, both unminted; `E355` reads `ParcelField`'s arms alone (`shrednet-SN11.md:196-197`), and this element adds no wire field; `E354`'s SPEC was in draft during this audit and builds `E354`'s face alone; this element builds after it, so any count `E354`'s gate pins over `parcel.chiral`'s names is this element's SPEC to move |
| 12 | R12, how many envelope slices: **two kinds, and per parcel one slice per header slot a node reads plus one end to end: r + 1 for a route filling r of the h slots, at most h + 1.** Each forwarding hop reads its `slot-next` slot and the destination its `slot-deliver` slot, each slot's key and check its own slice; the payload and tag are the end-to-end slice, read by the destination. A pad slot is read by no node. The holder and the asker are each the destination of its own parcel, the ask going out and the give coming back, so neither needs a slice of its own. At the sender that is r + 1 derivations a message; at a node, one open of its slot. Whether a pad slot's bytes are derived too, so that it reads like a keyed one, is `SN31`'s, and it raises the sender's count toward h + 1 and no hop's | RESOLVED | `SN10`'s layout, `h` slots each with key material and a check plus one tag (`shrednet-SN10.md:247`); `.planning/REACH-MODEL.md:35`, `:511-512`, `:579` (*"n symmetric seals, padded to `H`"*); decision 1. `K23` (`E207`) reads its kinds and the bound from here (`docs/banks/wire.md:209-211`) |
| 13 | R13, whether the type-level opening claim survives lowering: **as a claim about which code runs, as far as lowering preserves the checked program; as a claim about what the process can read, it never held.** The kernel refuses a hop program naming the payload by a field (decision 9) and, after `N54`, by a case (decision 10); reading the onward's bytes by `enc-onward` and `dec-parcel` stays open to it (decision 17), and lowering adds no read the checked program lacks unless it miscompiles, which the preservation rungs `E343` and `E348` are to gate and do not yet (`docs/elements/ledger.md:596`, `:601`, both `design`). At run time `OnwardParcel` is its parcel's word (`E265`, `lib/lowering/tal/erase.chiral:94-98`), and the bytes are in the hop's memory and, in the insecure form, on the wire, readable by any reader below the language ([[banks/attack-position]] Shard 10). What survives lowering whole is the sealed form's: the hop does not hold the key its onward is sealed under (`SN31`), and erasure cannot hand it one | RESOLVED | measured and cited; Abadi's full-abstraction result is the prior art, owed (§2) |
| 14 | `HopView`, `OnwardParcel` and `ParcelAudience` take `CryptoForm` first and are typed at `parcel-crypto-form`; `SN30` and `SN31` change `parcel-audience`'s body in this module (verify the check, open the layer, peel the payload, verify the tag at the destination) and no consumer | RESOLVED | `E341` (`E341-…-SPEC.md:28-40`); `SN10` decision 15; requirement 5 |
| 15 | names: §2's list; the views keep `SN41`'s `HopView`, `HolderView`, `AskerView`; the sum's arms take the `pa-` prefix of `ParcelAudience`, the tree's arm convention (`shrednet-SN41.md:215-218`); `destination` is the settled end node (`docs/arcs/shrednet-arc.md:208`); "onward" is `E357`'s word for a parcel to forward (`shrednet-SN7.md:353-354`); "audience" is the reach model's (`.planning/REACH-MODEL.md:488`, `:491`); `pa-idle` keeps `SlotId`'s `slot-idle` (`shrednet-SN10.md:243`); "unopened" is the reach model's slice a hop *"cannot open"* (`:814-815`) and `SN31`'s *"opened one"* (`docs/arcs/shrednet-arc.md:199`); `enc-onward` takes `enc-parcel`'s prefix (`shrednet-SN10.md:264-290`). No coined part: every word is the reach model's or a settled part's, and none names a part the vocabulary already holds under another word (`records/author-calls.md:798`, ruled 2026-11-18) | RESOLVED | `git grep -w`, §2; `shrednet-SN41.md:270` |
| 16 | the way a give returns: the reach model's return route, which the recipient holds and cannot read (`.planning/REACH-MODEL.md:327-329`, `:614`), is the same idiom as `OnwardParcel` | DEFERRED(`shrednet/SN49`), opened by the session in `0fc67eab` at `docs/arcs/shrednet-arc.md:216` | §3 item 5. `SN17`'s holder view needs it to answer, so it is designed before `SN17`. The id collides with the capability row at `:217`, `SN48` since `5bc8a50c`; residue 2 |
| 17 | `enc-onward`, `OnwardParcel`'s one eliminator: it encodes the onward's parcel exactly as `enc-parcel` does, at the link's pair `(w m) (w g)` then the onward's `(w n) (w h)`, answering `ParcelEncoded`, a frame of the link's length. `hop-view-onward`, the fourth accessor, is `HopView`'s eliminator for its `onward` field: it answers the `OnwardParcel` and nothing more, so the onward leaves the view as a value whose one eliminator is still `enc-onward`. The module order forces both: after `N54` no def outside `parcel.chiral` cases the view or the onward, and `parcel.chiral` cannot import the hop table that holds the links (§2), so `E357`'s `hop-table-forward` takes the onward by `hop-view-onward` and its link by `hop-view-next` from one view and puts it on that link's outbox as an `OutboxParcel`, and the beat writer encodes it by `enc-onward` (`shrednet-SN7.md:354`, decision 21 at `:390`). Reading the onward does not consume the view: `HopView` holds no quantity-1 field, so it is unrestricted (`shrednet-SN7.md:152`, P2), and `hop-view-onward` takes it at ω like the other three accessors, since a quantity-1 parameter on an unrestricted type binds no caller (Q12b). A linear `HopView` was weighed and refused: `pa-hop` and every `Heard` arm holding it turn linear (Q12c's first load: `linear field declared non-1`), a generic list refuses it at its constructor seat (Q12c), a generic function's seat drops it unchecked (`checker-core/CK35`), and a parcel replayed on the wire arrives as a fresh view, so linearity would not spare `SN19` its replay cache, the receiver-side answer to a duplicate (FD-115, `RFC4120:1708`), which sees an in-process duplicate as well. Whether to forward and the replay cache stay `SN19`'s. Named limits: a forwarder that calls `hop-table-forward` twice on one view sends its onward twice, held by `SN19`'s placement and not by type; and a hop's code can read the onward by `hop-view-onward`, `enc-onward` then `dec-parcel`, three calls by name, which the row accepts, since in the `insecure` form the bytes are the wire's, and after `SN31` they are sealed under keys the hop lacks (decision 13). Answering the onward as a `Parcel` instead is Shape B. **The re-make at a literal row.** Each outbox arm is typed at one row's literals (`shrednet-SN7.md:661`, decision 28), and the forward holds a view at a pair it reads at run time, so the onward must reach its own row's literals, never the next link's pair, and a run-time test of `n` and `h` does not retype it (`E357`'s SPEC §2 row F, probe Q2, `load: type mismatch`; Q13b here). `onward-make`, `(-> (w n I64) (w h I64) (w m I64) (w g I64) (OnwardParcel parcel-crypto-form n h) (Maybe (OnwardParcel parcel-crypto-form m g)))`, re-makes it there, as `E351`'s `payload-make` retypes a payload at its own row for `connection-put` (`shrednet-SN7.md:373`, decision 4). It checks, at run time: `n = m` and `h = g`; then `0 <= g < 2^59`, `buf-new`'s refinement; then the body re-made by `payload-make` at `(m g)`, which tests that pair a medium row and the body's bytes `m` long. Any failure answers `none`. Else it answers `some` of a new onward at `(m g)`: a fresh `g`-slot header whose slot `i` is the source's slot `i` for every `i < g`, the body `payload-make` answered, and the source's tag. **Why that is sound:** the pair is erased (`E265`), so no test retypes the source; the result claims at `(m g)` only what its construction makes there: a header array of `g` slots from `buf-new` at `g`, and a body from `E351`'s one introduction at `(m g)`. What it shares with the source carries no pair in its type: each `ParcelSlot`, the tag, the payload's `Bytes`. A source whose indices lie, possible until `N54` through the open constructors, therefore passes no lie through. The pair test makes it the same onward and not a cut or re-padded one: with `h = g` every slot is copied in order, with `n = m` the body is the source's bytes. It tests the indices themselves, passed at `w`, and does not lean on the rows' shape: today's rows differ in `n`, so an honest source at another row fails `payload-make`'s length test anyway, which a later row sharing an `n` would not. The widths of a slot's key and check and of the tag are not tested here, as `parcel-audience` does not test them (the SPEC's §5 item 2); `enc-onward` re-checks them. The re-make adds no reader: it lives in `parcel.chiral`, cases the onward and the parcel there, and answers an `OnwardParcel`, so after `N54` `enc-onward` stays the onward's one eliminator. `Maybe` and not a sum of reasons, since the forward's one answer to every refusal is the view back with another pair (`shrednet-SN7.md:354`); no name is coined: `make` is `payload-make`'s and `parcel-make`'s, `onward` this design's, and the loop takes the `-fill` suffix of `parcel-peel-fill` and `E354`'s fills. ⚑ *2026-11-19: named no eliminator for the view's `onward`, so after `N54` no def outside `parcel.chiral` could take it and forwarding could not be written, and left the frame's put on a link and the outbox's element type to `SN19`; revisit SN-06 against SN-05.* ⚑ *2026-11-19: held the onward at the view's pair alone, so `E357`'s `hop-table-forward` could not put it on an outbox typed at the arm's literal pair (`E357`'s SPEC, probe Q2); revisit SN-08 adds `onward-make`.* ⚑ *2026-11-22: `enc-onward` took the onward's pair alone, and the re-make answered the outbox's literal pair, the link's; revisit SN-18 against ruling (b), SN-16 and SN-17.* | RESOLVED | `docs/arcs/shrednet-arc.md:180`, *"the bytes are readable on the wire and the hop's code still has no field to name the payload"*; `shrednet-SN7.md:135`, `:316`, `:354`, decisions 10 and 21 (`:379`, `:390`); `SN10` decision 11 (`shrednet-SN10.md:251`); Q11, Q12, Q12b, Q12c; Q13, Q13b; `E357`'s SPEC §2 row F; FD-17 (`records/findings.md:172`) |

No question is left for the author.

### The face

Added to `lib/protocol/shrednet/parcel.chiral` after `E354`'s face. Sketch,
for the SPEC to fix:

```
(data OnwardParcel ((f CryptoForm) (n I64) (h I64)) (onward-parcel (p (Parcel f n h))))
(data HopView ((f CryptoForm) (n I64) (h I64))
  (hop-view (next (refine I64 (>= 1) (<= 65534))) (key Bytes) (check Bytes)
            (onward (OnwardParcel f n h))))
(data ParcelAudience ((f CryptoForm) (n I64) (h I64))
  (pa-idle) (pa-unopened) (pa-hop (view (HopView f n h))) (pa-destination (body (Payload f n h))))
(def parcel-audience (-> (w n I64) (w h I64) (Parcel parcel-crypto-form n h)
                         (ParcelAudience parcel-crypto-form n h)) …)
(def hop-view-next  (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) (refine I64 (>= 1) (<= 65534))) …)
(def hop-view-key   (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) Bytes) …)
(def hop-view-check (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) Bytes) …)
(def hop-view-onward (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) (OnwardParcel f n h)) …)   ; at ω, the view not consumed
(def enc-onward (-> (w m I64) (w g I64) (w n I64) (w h I64) (OnwardParcel parcel-crypto-form n h) (ParcelEncoded parcel-crypto-form)) …) ; enc-parcel m g n h of its parcel
```

`parcel-audience`: a pair outside the rows is `pa-unopened`; else slot 0 by
the two-guard form; a nonzero byte in its key or check is `pa-unopened`;
`slot-idle` is `pa-idle`; `slot-deliver` with a zero tag is `pa-destination`
of the body, with a nonzero tag `pa-unopened`; `slot-next v` is `pa-hop` of
`(hop-view v key check (onward-parcel p'))`, `p'` the parcel with its header
peeled and re-padded. The probes' 25-line implementation is the existence
proof; `enc-onward` is one case and one call (Q11), `hop-view-onward` one case (Q12); `onward-make`'s face line is in the second ⚑ at the end, its implementation 34 lines (Q13).

### What the call fixes for other rows

1. **`SN7` (`E357`):** `hop-table-step` calls `parcel-audience` on each decoded
   parcel in place of its own slot-0 split (`shrednet-SN7.md:379`); `pa-idle`
   drops, `pa-unopened` drops and is counted beside the link's refused, lapped
   and dropped counts; the heard queue holds `pa-hop` and `pa-destination` arms
   and no `Parcel`; `connection-hear`'s delivered arm carries the `Payload` and
   its onward arm the `HopView`, each with the arrival. A node then holds no
   heard `Parcel` past one step, the parcel-side twin of `SN42` decision 9.
   Its outbox holds `OutboxParcel` (`shrednet-SN7.md:316`); `ob-onward` takes
   the onward by `hop-view-onward`, re-made at its own row's literals by `onward-make`, never at the link's pair, and leaves by `enc-onward` at the link's pair then its own (decision 17).
   `E357`'s design is audited and minted, so this reaches it
   by `revisit` (residue 1). Build order: `E354`, then this element, then
   `E357`.
2. **`SN19`:** the put is `E357`'s `hop-table-forward`, which takes the
   onward by `hop-view-onward` and the link by `hop-view-next` from one view
   (decision 17); it lives on the hop table's side, since `parcel.chiral`
   cannot reach a link (§2). It runs under a source no `Connection` holds, so
   no drain answers a forwarded parcel to a caller (`E357` discards a
   forwarder's parcels at a link's close, `shrednet-SN7.md:358`). `SN19` reads
   `key` and `check` through their accessors, and its replay cache keys over
   them. The re-pad, the onward's encode and its put are done (decisions 5,
   17), so `SN19`'s row narrows to whether to forward and the cache (residue 3).
3. **`SN17`:** builds `HolderView` and `AskerView` from `pa-destination`'s
   payload under decision 2's constraints.
4. **`SN30`, `SN31`:** fill `pa-unopened` with a failed check or open, and
   `OnwardParcel` with the sealed remainder, inside `parcel-audience`
   (decisions 7, 14); R13's surviving claim is theirs.
5. **`SN18`:** its router holds a `Mark`, a `HopTable` and ways, no payload
   field (`.planning/REACH-MODEL.md:253-256`), and the sender alone holds the
   `Route` (`SN42` decision 9); no view is the router's.
6. **`K23` (`E207`):** two kinds of slice, per header slot and end to end; r + 1
   per parcel, at most h + 1 (decision 12).

## The position

The projection indexes a table, the header array, so [[banks/attack-position]]
Shard 6 applies (`docs/banks/attack-position.md:131-134`); it parses no bytes,
since its input left `dec-parcel`, whose Shard 4 sweep is `SN10`'s
(`:105-108`, table at `:321`). `enc-onward` formats nothing of its own: it is
`enc-parcel` on the onward's parcel, whose re-checks are `SN10` decision 11's
(`shrednet-SN10.md:251`). One class beyond Shard 6 is the row's own
subject. Each CWE is cited into `CVCWECSV`
(`.planning/sources/CVCWECSV.txt`, pinned 2026-10-03), by the line numbers the
bank gives. `lib/protocol/shrednet/` does not exist, so today's state is the
same for every row and the column is omitted.

| class | CWE (`CVCWECSV`) | held by, in this design |
|---|---|---|
| an index not validated before use | 129 (`:112`) | type: every read is `arr-get` at `(refine I64 (>= 0) (< h))`, proved by the two-guard form (`SN10` R3, R4b); Q2c reads slot 7 at `h` 8; `onward-make-fill` reads slot `i` at `h` and writes it at `g` behind both bounds |
| a range checked at one end | 839 (`:675`) | type: the refinement carries both bounds; `next` is refined 1 to 65534 (Q7) |
| an index read under speculation | 1342 (`:922`) | construction: the indices are 0 to `h - 1`, the same for every parcel and no secret; `h` is 8 or 3 after the row test |
| a secret index used as an address | 208 (`:182`) | construction: no index depends on the parcel's content; the slot-0 id indexes the hop table's links in `SN19`, the lookup and an unknown id `SN19`'s, as `SN10`'s CWE 1285 row says (`docs/arcs/parts/shrednet-SN10.md:379`) |
| an offset plus a length wrapping before the bounds test | 190 (`:165`), 680 (`:578`) | construction: the one sum is `i + 1` under `h ≤ 8`, after the row test (decision 8) |
| a hop's code reading what its audience may not | 200 (`:174`) | type now for the view's own fields (decision 9); `N54` for a case on the onward and for a forged view (decision 10, Q6, Q9, named); the onward's bytes by `enc-onward` and `dec-parcel`, the row's accepted limit (decision 17); `SN31`'s keys at run time (decision 13) |
| one allocation per forwarded parcel, never freed | 400 (`:345`) | limit: the peel seals a fresh `h`-slot array and two cells per hop arm beside the decode's own, `onward-make` one more `h`-slot array per forward, and nothing frees (`lib/memory/buf.chiral:15`); reclaiming is `memory-discipline`'s, `E82`. The rate is bounded by `E357`'s read budget per link per wake (`shrednet-SN7.md`, decision 8) |

**For the register.** A grep of `docs/definitions/bug-classes.md` finds no row
for a value handed to one audience carrying a field another audience owns
(CWE 200 by placement); the bank's Shard 6 holds no audience class either.
Named for the session, which writes the bank.

## 6. The mint packet

- **Elements:** one. The views, the onward and the refusal arm constrain each
  other: `pa-hop` exists because a slot reads `slot-next`, `OnwardParcel` is
  what that arm must carry to be forwarded without a payload field, and
  `pa-unopened` is the arm `SN30` fills; `enc-onward` is the one way the
  onward leaves the module once `N54` lands. The holder's and asker's views
  are `SN17`'s (decision 2); whether to forward is `SN19`'s, the put `E357`'s.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Build order:** after `E354` (the module and `Parcel`), `E351` (`Payload`),
  `E341` and `E342`; before `E357`, whose step calls `parcel-audience` once
  residue 1's revisit lands. `E259` and `E350` are built.
- **Catalog row:**
  `| E<NN> | **The audience views: one reader of a parcel's first slot answers which audience this node is, and a hop's value holds its next link and its own layer with no field naming the payload.** lib/protocol/shrednet/parcel.chiral, beside E354's codec, CryptoForm first per E341: ParcelAudience (pa-idle, pa-unopened, pa-hop, pa-destination) answered by parcel-audience at (w n) (w h), typed at parcel-crypto-form, total; HopView holds next (a link id refined 1 to 65534), its own layer's key and check, and an OnwardParcel, the parcel peeled one slot and re-padded to h, the pair in the type and no length field; pa-destination holds the Payload alone, no header and no tag; pa-unopened for a nonzero key or check in slot 0, a nonzero tag at delivery, or a pair outside the rows, one arm with no reason as the AEAD's op-bad; hop-view-next, hop-view-key, hop-view-check, and hop-view-onward answering the view's OnwardParcel at ω, the view unrestricted and not consumed, so E357's hop-table-forward takes the onward and its link from one view; enc-onward the onward's one eliminator, taking the link's pair then the onward's and answering its frame bytes, since the hop table imports this module and it reaches no link; onward-make re-making an onward at a pair its caller names, the two pairs tested equal at run time and the header and body rebuilt at the target, none otherwise, so E357's hop-table-forward puts it on its next link's outbox as the arm of its own row, never re-made at the link's pair. R12: per parcel one slice per header slot a node reads plus one end to end, at most h + 1. R13: the claim holds of the checked program and lowering erases it (E265), the sealed form's keys being what survives. Until enforcement/N54 an importer can case the onward open and forge a view, named limits; after it the onward's bytes stay readable through enc-onward and dec-parcel, as the row allows in the insecure form. The holder's and asker's views are shrednet/SN17's; whether to forward and the replay cache are shrednet/SN19's | primitive | FD-53 (a hop's per-hop state sealed under its own secret, Sphinx's blinding, SPHINXOAK09:89-94 on position and path length), FD-117 (HORNET15:136-138, a node determines only its next hop); full abstraction of a translation (Abadi 1998) and Haskell's abstract export, owed | PAPER | requirements 3 and 4 of the shrednet arc: the per-hop envelope present in the first build, and a dumb hop that does not choose, cannot name the destination or count its position (the reach model's four smartnesses); shrednet/SN42 decision 9 places a node's own-step reading here; probes Q1 to Q12c | SH |`
- **Ledger row,** appended at the end of the ledger's last table (`E357` its
  last row, measured 2026-11-19):
  `| E<NN> | parcel | design | the audience views: ParcelAudience, HopView, OnwardParcel, parcel-audience, hop-view-next, hop-view-key, hop-view-check, hop-view-onward, enc-onward, onward-make in lib/protocol/shrednet/parcel.chiral; the judge prog/gate-parcel-audience.chiral and front end tools/test/parcel-audience.sh: rows V1 to V6, the re-make's V8, L1 to L5, C1, C2, the N54 rows K-A and K-B known-accept, mutants M1 to M7 and the re-make's M14 to M16 | shrednet/SN12, E354, E351, E341, E342, E357, enforcement/N54, shrednet/SN17, shrednet/SN19, shrednet/SN30, shrednet/SN31 | SH |`
- **Gate rows,** for the SPEC to fix, on `E354`'s pattern:
  - **V1** per medium row, a parcel routed over `h - 1` links walks: each
    `pa-hop`'s `next` by `hop-view-next` is the route's next link in order, its
    onward taken by `hop-view-onward` through `enc-onward` and `dec-parcel` at
    the pair as link and parcel and read by `parcel-audience` again, and step `h` is
    `pa-destination` with the payload byte-equal to the original (Q1, Q2, Q2b,
    Q11, Q12). The walk cases neither `HopView` nor `OnwardParcel`, so it stays
    green when `N54` lands; Q2's walker cased the onward open and is K-A's.
  - **V2** the onward's frame by `enc-onward` is the original's frame with the
    header moved down one 42 B slot and a zero slot at `4 + 42 (h - 1)`, the
    pair field, payload and tag bytes equal (`SN10` decision 7's offsets; Q2c). Read over
    bytes, it needs no case on `Parcel` and survives `N54`.
  - **V3** an all-idle parcel and a pad at slot 0 answer `pa-idle` (Q3).
  - **V4** a nonzero byte in slot 0's key, in its check, in the tag of a
    delivery parcel: `pa-unopened` (Q4, Q4b). **V4b** a nonzero tag on a hop parcel: `pa-hop`.
  - **V5** a parcel at `(7 7)` built by the constructor: `pa-unopened`.
  - **V6** per medium row, `hop-view-onward` of one `pa-hop` view taken twice,
    `hop-view-next` read between: both onwards' frames by `enc-onward` equal V2's,
    and `next` is the same, so the read consumes nothing (Q12). **V8** (the SPEC's numbering, V7 being its own) per medium row, the walk's first onward re-made by `onward-make` at its own pair answers it, its frame by `enc-onward` equal to the source's, and at either other row's pair `none`; a def generic in `(w n) (w h)`, E357's forward at its `(2048 8)` row (the forward's shape before SN-17), re-makes a view's onward at `(2048 8)` into a `List` typed at that pair: queued at `(2048 8)`, refused at the other two; an onward at `(2048 3)` and one at `(1024 8)` holding 2048 B, both by the open constructors, re-made at `(2048 8)`: `none` (Q13).
  - **L1** a hop function returning a view field as the `Payload`, refused
    (Q5, Q5b); **L2** `next` 0 and 65535 refused (Q7); **L3** a `(2048 8)` view
    holding a `(256 3)` onward refused (Q8); **L4** a consumer omitting an arm
    refused (Q10); **L5** a destination arm at another pair refused (Q8c).
  - **C1** a census of `HopView`'s declaration: no field type names `Payload`,
    `Parcel`, `ParcelSlot` or `Route`; **C2** `pa-destination`'s one field is a `Payload`.
  - **K-A** casing the onward open to the payload (Q6) and **K-B** a forged view
    (Q9), each loading today and pinned known-accept against `N54`, going red
    the day `N54` refuses them, as Phase 12's punch rows do.
  - **Run mutants:** M1 the peel copying slot `j` to `j` (V1 red at step two);
    M2 the peel's fill taken from slot 0 (V2 red); M3 the tag tested at a hop
    (V4b red); M4 the zero test removed (V4 red); M5 `slot-idle` answered
    `pa-unopened` (V3 red); M6 `enc-onward` encoding the idle parcel in place
    of its own (V1 red at step two); M7 `hop-view-onward` answering an onward over the idle parcel (V6 red, V1 at step two); M14 the `h` test cut, M15 the `n` test cut (each one open line of V8 `some`); M16 the header copy starting at slot 1 (V8's equal-pair lines `differs`).
- **Size:** about thirteen files and 480 lines. `parcel.chiral` gains about
  70: three data, `parcel-audience` and its peel (the probes' version is 25),
  four accessors, `enc-onward`, and `onward-make` with its fill. The judge about 225, the front end about 50, on `E354`'s 300
  and 50 for a larger row set. About nine fixtures of 10 to 20 lines. One phase
  line in `tools/test/run-tests.sh`, its number taken when the SPEC lands. No
  compiler generation: no file the compiler imports changes. Seventeen names in
  `E342`'s subject set by directory (three data, six constructors, eight defs;
  constructors are a namespace it walks, `E342-…-SPEC.md:120-121`), none in its outside file.
- **Opened rows:** none by this run, which edits no arc. Residue 2's row was
  opened by the session as `shrednet/SN49` (`docs/arcs/shrednet-arc.md:216`).
- **Next step:** the mint; the DESIGN audit passed (§7).

### Residue for the orchestrating session

This run writes only this file, so these are named for homing:

1. **Revisit `shrednet/SN7` (`E357`)** against this call: the step's slot-0
   split becomes `parcel-audience`, the heard queue holds audience arms and no
   `Parcel`, `connection-hear`'s two arms carry the `Payload` and the
   `HopView`, `pa-unopened` gains a count, and the outbox takes the onward's
   frame by `enc-onward` (§5, what the call fixes, item 1). Before `E357`'s
   SPEC.
2. **The give's way back, opened.** The session opened it as
   `shrednet/SN49` in `0fc67eab` (`docs/arcs/shrednet-arc.md:216`), covering
   the reach model's return route (`.planning/REACH-MODEL.md:327-329`, `:580`,
   `:614`). The id collides with the capability row at `:217`, `SN48` since
   `5bc8a50c`, so one of the two is renumbered by the session; it is designed
   before `SN17`.
3. **Re-spell three roster rows.** `shrednet/SN12` (`docs/arcs/shrednet-arc.md:180`)
   to the parcel-level views with the holder's and asker's moved to `SN17`;
   `shrednet/SN17` (`:185`) to carry `HolderView` and `AskerView` under decision
   2; `shrednet/SN19` (`:187`) to whether to forward and the replay cache, its slot read,
   re-pad and the onward's encode now this element's, its put `E357`'s.
4. **[[banks/wire]] Shard 4** (`docs/banks/wire.md:200-216`): R12 and R13 settled
   here; a `doc-audit` moves its home and build-state lines once this mints.
5. **`.planning/REACH-MODEL.md:762-763`:** R12 and R13 move to closed with this
   design's answers.
6. **One `research` row** pinning Abadi 1998 on full abstraction, for R13's
   prior art; `N54` already owes Haskell's export.
7. **For the register:** the audience-placement class (§The position).

## 7. Design audit, 2026-11-19

**PASS** after FIX. No author-tier FLAG. Not minted, by the dispatch.

- **Citation truth.** Every citation was read in place. FIX: the header said
  the roster row reads `open`; it reads `designed`. FIX: the row's reach-model
  span is `:488-499`, as the row cites it. FIX: §2 said no tracked code uses a
  `pa-` prefix; `prog/paren-audit.prog` uses four `pa-` names, none an arm
  here, outside `E342`'s subject root. FIX: decision 7 read
  `.planning/REACH-MODEL.md:815` as stating that malformed and not-for-me
  read alike; it asks, and the design answers. FIX: `E357`'s `Connection`
  limit is cited at `shrednet-SN7.md:372`; the ruling against a coined part at
  `records/author-calls.md:798`. Tier, arc-wide and not this design's to
  close: like `SN42` (its residue 7), it cites `.planning/REACH-MODEL.md` as
  the reach model's only statement.
- **Phantom feature.** None. No view, onward value or slot-0 reader exists;
  `E357`'s inline split is a design, unbuilt, and residue 1 replaces it.
- **Shape honesty.** FIX, Shape A's forbids and the call. The draft said `N54`
  closes every read of the onward and that `SN19`'s send, a def in
  `parcel.chiral`, puts it on a link. The hop table imports `parcel.chiral`
  (`shrednet-SN7.md:135`, `:316`), so no def there can reach a link, and after
  `N54` the onward needs an eliminator in its own module or it cannot be
  forwarded at all. That eliminator answers bytes or a `Parcel`, and a
  `Parcel` is Shape B, so decision 17 adds `enc-onward` (Q11) and names its
  limit: `enc-onward` then `dec-parcel` reads the onward's bytes, which the row
  accepts in the `insecure` form. A still forbids more than B, C and D: no
  field names the payload, and after `N54` no case reaches it. Shape B's cost
  now says why A's onward, which holds the same parcel, does not fail `:497`.
- **Decision discipline.** FIX, decision 9: *"the views built from a decoded
  `Parcel` only"* was not enforced (Q4 and Q9 build both by constructor); it
  now says what holds, that `parcel-audience` is no second reader of the
  frame. FIX, decision 12 (R12): the count was h + 1 at the sender while the
  pad slots' keying was left to `SN31`, and the reach model costs the header
  at *"n symmetric seals, padded to `H`"* (`:579`); R12 is now two kinds and
  r + 1 per parcel, at most h + 1, the destination reading its own
  `slot-deliver` slice. R13 holds against `:763`, narrowed for decision 17.
  FIX, decision 16: the give's way back is now a row, `shrednet/SN49` at
  `docs/arcs/shrednet-arc.md:216`, whose id collides with the capability row at
  `:217`; renumbering is the session's. Decision 2 holds as a true dependency:
  the holder's view holds a mark (`SN16`, open) inside the ask's grammar
  (`SN17`, open), and this row builds the destination's whole `Payload` with
  nothing standing in. Decision 11 now states why `E354`'s audited design is
  not reopened: `SN10` decision 18 names this placement, no `SN10` decision
  changes, the imports stay, `E355` reads `ParcelField` alone, and `E354`'s
  SPEC, in draft during the audit, builds first and is moved by this
  element's SPEC if it pins a name count.
- **Mint packet.** Band `UNASSIGNED`, correct. One element; the split reason
  holds. FIX: `enc-onward` in the face, the catalog and ledger rows and M6;
  V1 walks through `enc-onward` and `dec-parcel` and V2 reads the onward's
  frame bytes, so both stay green when `N54` lands, where the draft's rows
  cased the onward open and would stop loading;
  `E342`'s subject set is fourteen names, constructors included. Build order
  after `E354`, `E351`, `E341`, `E342`, before `E357` behind residue 1's
  revisit, holds. Every `E#` named is minted.
- **Position sweep.** Shard 6's classes each answered; `enc-onward` adds no
  format of its own.
- **Probes.** Q1 to Q10 re-run on `efb42830` through `bin/chirality run`,
  every result reproduced; Q11 added.
- **Prior art.** FD-53 and FD-117 pinned; Abadi 1998 owed (residue 6).
- **Next step:** the mint (`pack.py shrednet/SN12 --mint`), held for the
  orchestrating session.

⚑ *2026-11-19: amended in place against `shrednet/SN7`'s revisit SN-05
(`records/shrednet.md`; `docs/arcs/parts/shrednet-SN7.md:354`, decision 21 at
`:390`), revisit SN-06; lines 1 to 510 keep their count, so citations into
them by line still hold, though `:251`, `:256`, `:263`, `:281-285`, `:305-318`
and the §6 packet now read the amended text. The design exported
`hop-view-next`, `hop-view-key` and `hop-view-check` and no eliminator for the
view's `onward`, so after `N54` no def outside `parcel.chiral` could take it and
`E357`'s `hop-table-forward` could not be written. Now `hop-view-onward`
answers the view's `OnwardParcel` at ω, the view unrestricted and not consumed,
`enc-onward` still the onward's one eliminator (decision 17; decisions 5 and 10,
the face, §5 items 1 and 2, the catalog and ledger rows, V1, V6, M7, the size
and residue 3 follow). §2 stays as measured before `E358` minted, its name list
apart. Probes on the promoted `bin/chirality-bin` (sha256 prefix `8f612321`),
source beside Q1 to Q11, each on `head.inc`:*

| # | form | result |
|---|---|---|
| Q12 | `hop-view-onward` at ω taken twice from one `pa-hop` view of `bus-parcel`, each onward read again by `parcel-audience`, plus `hop-view-next` | exit 9: 5 + 258 + 258 mod 256, both onwards the peeled parcel |
| Q12b | the same with the accessor's view parameter at quantity 1 | loads, exit 9: a quantity-1 parameter on an unrestricted type binds no caller |
| Q12c | `HopView` made linear by a `(1 live Unit)` field; then `pa-hop`'s field at 1 and the view put in a `List` | `load: linear field declared non-1: view`; then `load: linear field hd` |
| Q12d | the linear view dropped | `load: field binder usage mismatch` |

⚑ *2026-11-19: amended in place against `E357`'s SPEC run (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md`, status blocked; §2 row F at `:80`, probe Q2 at `:71`), revisit SN-08; lines 1 to 532 keep their count, though `:84`, `:263`, `:294`, `:306`, `:345`, `:351`, `:372`, `:375`, `:394`, `:408`, `:411` and `:414-415` now read the amended text. The design held the onward at the view's pair alone, and `hop-table-forward`, generic in the view's pair, could not put it on an outbox typed at the arm's literal pair. Now `onward-make` re-makes it at its own row's literals, the outbox's arm for that row since SN-17 (decision 17), the face's last line:*

```
(def onward-make (-> (w n I64) (w h I64) (w m I64) (w g I64) (OnwardParcel parcel-crypto-form n h)
                    (Maybe (OnwardParcel parcel-crypto-form m g))) …)   ; n = m and h = g, then the header copied and the body re-made at (m g)
```

*Probes on `bin/chirality-bin` sha256 prefix `8f612321`, over `E354`'s, `E358`'s and the re-make's Step 1 text, under `tools/contain/contain.sh`:*

| # | form | result |
|---|---|---|
| Q13 | per medium row, the routed parcel over `[1, 258]` read by `parcel-audience`, its onward by `hop-view-onward`, re-made by `onward-make` at each of the three row pairs; a def generic in `(w n) (w h)` re-making a view's onward at `(2048 8)` into a `(List (OnwardParcel parcel-crypto-form 2048 8))`; an open-built onward at `(2048 3)`, and one at `(1024 8)` holding 2048 B, re-made at `(2048 8)` | loads, exit 0: at its own pair each frame equal to the source's, `none` at the other two; the generic def queued at `(2048 8)` with the source's frame and refused at `(1024 8)` and `(256 3)`; both open-built onwards `none`. Peak 31 MB |
| Q13b | the same generic def putting the view's onward in that list after the test `(and (=i n 2048) (=i h 8))`, no re-make | `load: type mismatch`, `E357`'s Q2 |

⚑ *2026-11-22: amended in place against the author's ruling at `records/author-calls.md:814`, option (b), as SN-13 settled it (`docs/arcs/parts/shrednet-SN8.md:253`), SN-16 framed it (`docs/arcs/parts/shrednet-SN10.md`, decisions 7, 9 and 11 at `:247`, `:249`, `:251`) and SN-17 placed the forward (`docs/arcs/parts/shrednet-SN7.md`, decision 28 at `:661`, `:683-689`), revisit SN-18; lines 1 to 546 keep their count, though `:9`, `:250`, `:263`, `:285`, `:306`, `:372`, `:380`, `:385-386` and `:534` now read the amended text. The design held every parcel on a link at the length its medium fixes (decision 4), `enc-onward` at the onward's pair alone (decision 17, the face, the catalog row), the re-make at the outbox's literal pair, the link's (decision 17, §5 item 1, the catalog row, the second ⚑), and V2's zero slot at `42 (h - 1)`. Now a frame names its parcel's pair, the route's narrowest row, the same at every hop, inside a frame of its link's length; `enc-onward` takes the link's pair then the onward's and calls `enc-parcel m g n h`; `onward-make` keeps its face and body and is called at the onward's own row, the outbox's arm for that row, never at a link's pair; V2's zero slot sits at `4 + 42 (h - 1)`. Shape A, decisions 1 to 3 and 5 to 16, `parcel-audience`, the accessors and the gate's rows but V2's offset are unchanged. Measured over SN-16's module with the amended face, on `bin/chirality-bin` sha256 prefix `7aa1941e`, contained: the walk's onward frames are 2404, 1380 and 402 B, byte-equal to files written from `SN10` decision 7's offsets; the walks, the twice-taken onward and the re-make lines read as before, the nonzero-tag line refused at `form 2402` (E358 SPEC §8). §2 and the probes Q1 to Q13b stay as measured.*
