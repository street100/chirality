---
row: shrednet/SN8
arc: shrednet
title: "parcel size and `H` per medium: two erased `I64` indices `(n I64) (h I64)` after `CryptoForm` on every sized shrednet type, a payload of exactly `n` bytes made only at one of the three rows `(2048, 8)`, `(1024, 8)`, `(256, 3)`, closed by that maker as its one introduction and by every sized type holding its payload at its pair; a route runs at its narrowest row, carried padded inside wider frames"
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-22
---

# shrednet/SN8: parcel size and `H` per medium

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`; the orchestrating session moved the
> roster row (`docs/arcs/shrednet-arc.md:176`), which reads `designed`.
> Designed together with `SN10`; what `SN10` inherits is its own section after
> §5. The design audit of 2026-11-19 (§7) replaced the draft's census with
> closure by construction.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:176`): the payload size and the hop
  count `H` of each medium are erased indices, taken from the per-medium table
  (`.planning/REACH-MODEL.md:630-632`, refracted at `docs/banks/wire.md:249-253`:
  pool 2048 B at `H` 8, tether 1024 B at `H` 8, radio 256 B at `H` 3), so a parcel sized for one medium does not
  construct on another. It settles R4, whether one instance holds two parcel
  sizes (`:754`), and R18, whether `H` is per medium (`:768`).
- **Serves:** requirement 3, *"Every parcel is the fixed length of its medium"*
  (`docs/arcs/shrednet-arc.md:146-149`), whose observation is golden bytes for
  every medium. The edge at `:127` makes the connection's medium arms sized by
  the frame's payload and `H`, so this row and `SN10` are designed together.
- **Goal:** [[goals/own-web]] condition 3, Shrednet, the reach.

## 2. What the tree holds

Measured in the working tree 2026-11-19 at HEAD `bd99aa28`; probes on the
promoted `bin/chirality-bin` `efb42830` (2,150,776 B), each through
`bin/chirality run` or `check`, which run contained.

**Banks.** [[banks/wire]] Shard 6 holds the four profiles and the reason `H` is
per medium, marked DECISION with no gate (`docs/banks/wire.md:245-273`); its C3
records R4 and that `pool.port` already makes two sizes two types
(`:496-500`); `Parcel` is absent (`:96`). [[banks/memory]] carries `(Pool n)`
with its capacity in the type (`docs/banks/memory.md:45`). No bank names a
per-medium index; the concept is one index law on types the wire bank already
refracts, so no new bank is owed.

| what exists | where | rung |
|---|---|---|
| the per-medium rows: pool or LAN segment `H` 8, payload 2048 B; tether `H` 8, 1024 B; radio `H` 3, 256 B; and a ceremonial row, `H` 8, 2048 B, whose header differs and which names a route kind | `.planning/REACH-MODEL.md:630-633` | DESIGNED |
| the payload is a fixed size per medium; size classes are a lever at a stated leak | `:625`, `:648` | DESIGNED |
| the radio row binds, so `H` is per medium | `:635-636` | DESIGNED |
| a byte size in a type as an `I64` index: `(porttype Pool (n I64))`, its creator `(w n I64)` | `lib/ports/pool.port:13`, `:26` | IMPLEMENTED (`E122`) |
| the same carrier on data: `Buf`, `Bbuf`, `Harr`, each `(n I64)`, and an access bounded by `(refine I64 (>= 0) (< n))` | `lib/memory/buf.chiral:34-38`, `:43`, `:61` | BUILT, suite Phase 61 (`buf.chiral:30`) |
| the security index: `CryptoForm` the first parameter of every data under `lib/protocol/shrednet/`, one constructor `insecure`, one index constant per part spelled `<part>-crypto-form` | `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:28-40` | SPEC audited, unbuilt; `lib/protocol/shrednet/` does not exist |
| a constructor takes its type's indices from the expected type, unchecked against its fields | `lib/typing/kernel.chiral:1441-1449` (`con-with-targs`); the same hole held `SN1`'s first census open (`records/shrednet.md` SN-03) | BUILT |
| a constructor is a name and fields, so no constructor fixes its result index | `lib/surface/parse.chiral:621-636` | BUILT |
| a refinement is a conjunction of `(op operand)` atoms, so the set it admits is convex | `lib/surface/parse.chiral:389-417` | BUILT |
| globals never unfold in conversion | `lib/typing/kernel.chiral:785`; `checker-core/CK64` (`docs/arcs/checker-core-arc.md:682`) | open |
| the loader's order: porttypes first, then one data group per blob whose scope holds data names only | `lib/surface/parse.chiral:1551-1557`, `senv-add-datanames` at `:1457-1459`; `lib/module/load-batch.chiral:103-108` | BUILT |
| a data kind at a porttype index refused, an `I64` one admitted | `docs/arcs/parts/shrednet-SN4.md:861-864` (A1, A2, A4) | measured 2026-11-19 |
| the beat: per link a fixed schedule of full medium-length frames, idle ones marked by a reserved link id in the first slot; a local stream and a bus sized at the pool's frame | `docs/arcs/parts/shrednet-SN9.md:312`, `:317`, `:365-370`; `E347` | SPEC |
| the outbox generic in its parcel type; its round robin equals byte-fair DRR because one medium has one parcel size | `shrednet-SN9.md:310`, `:399-400` | SPEC (`E347`) |
| the constructor-privacy hold every shrednet introduction waits on | `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`) | open |
| a name with a `?` suffix | `fd-cloexec?`, `lib/protocol/term.chiral:188` | BUILT |
| the candidate names `Payload`, `payload`, `PayloadMade`, `payload-made`, `payload-wrong-length`, `payload-no-medium`, `payload-make`, `payload-crypto-form`, `medium-pair?` | a grep of `lib/` and `prog/` for each at a `data`, `def`, `declare`, `extern`, `porttype` or constructor site finds none; `payload` occurs as a field name (`lib/protocol/http.chiral:551`), a namespace the name check does not count (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:48`); no component is a reserved word (`docs/arcs/parts/shrednet-SN41.md:270`) | free |

### This run's probes

Source under `/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn8/`,
outside the repo. Each file declares `(data CryptoForm () (insecure))` and a
constant beside the types it probes. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| P1 | `(data Medium () (bus) (tether) (radio))`; `(data Parcel ((f CryptoForm) (m Medium)) (parcel (bs Bytes)))`; a holder at `(Parcel k bus)` handed a bus parcel, a radio parcel; a def generic in `(0 m Medium)` | exit 3; `load: type mismatch`; exit 3 |
| P2 | a maker `(-> (0 f CryptoForm) (w m Medium) Bytes (Made f m))` testing `blen` against a total `medium-payload`; 300 B at radio, at bus; a tether result handed to a radio holder | refused arm, exit 2; made, exit 1; `load: type mismatch` |
| P3 | `(the (Parcel k radio) (parcel <3000 B>))`, the constructor called directly | runs: the index is the expected type's (`kernel.chiral:1441-1449`) |
| P4 | `(data Sized ((f CryptoForm) (n I64) (h I64)) …)`: a `(2048 8)` holder handed `(2048 8)`, `(1024 8)`, `(2048 3)`, `(7 7)`, `((+ 1024 1024) 8)`; a `(2048 3)` holder handed `(2048 3)` | exit 3; mismatch; mismatch; mismatch; mismatch; exit 3. Any pair is a type, and conversion compares literals unevaluated |
| P5 | a closed sum whose arms fix `I64` pairs in their field types, `(mi-bus (l (Sized f 2048 8)))`, `(mi-radio (l (Sized f 256 3)))`; the radio arm's field handed to a `(2048 8)` holder; the same sum fixing a `Medium` constructor, `(m-bus (l (Link f bus)))`; a data generic in `(m Medium)` | exit 3; `load: type mismatch`; **`load: data-group: unknown name bus`**; exit 7 |
| P6 | `(porttype Lnk (m Medium))` | `load: unknown name Medium` |
| P7 | a slot index `(refine I64 (>= 0) (< h))` on a `(Sized f 256 3)`: 2, 5, an unguarded variable | exit 3; `load: cannot prove refinement`; the same |
| P8 | `(def bus-payload I64 2048)` named in a data field's index; named at a def's seat handed a literal-made value | `load: data-group: unknown name bus-payload`; `load: type mismatch` |
| P9 | `(porttype Lnk (n I64) (h I64))` with a linear extern over it; a `(256 3)` handle at a `(2048 8)` seat | loads; `load: type mismatch` |
| P10 | the shape §5 takes: `Payload`, `payload-make` over `(w n I64) (w h I64)`: 256 B at `(256 3)`; 255 B there; 2048 B at `(2048 3)`; 256 B at `(2048 8)`; a `(256 3)` result at a `(2048 8)` holder | made, exit 1; wrong length, exit 2; no medium, exit 3; wrong length, exit 2; `load: type mismatch` |

### The audit's probes: a pair outside the rows with no literal pair in a type

Run by the design audit 2026-11-19 on `efb42830`, source under
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn8a/`,
outside the repo, each through `bin/chirality run`. Each file holds
`(data CryptoForm () (insecure))`, `(def k CryptoForm insecure)`,
`(data Payload ((f CryptoForm) (n I64) (h I64)) (payload (bytes Bytes)))` and a
reader `plen` over `(0 n I64) (0 h I64) (Payload k n h)` answering the byte
count. Every type the census of the draft would have printed is
`(Payload k n h)` with both arguments bound variables, which it admitted, or
names a def. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| Q0 | the control: `(the (Payload k 2048 8) (payload <2 B>))` read by `plen` at `2048 8` | exit 2 |
| Q1 | a def `mk` over `(0 n I64) (0 h I64) Bytes` building `(payload b)` at `(Payload k n h)`, called `(mk 7 7 <3 B>)` and read at `7 7`: the literals are term arguments | runs, exit 3 |
| Q2 | the same with the indices `(+ a 6)` and `(* 7 1)`, the first from `compile-main`'s run-time argument | runs, exit 4 |
| Q3 | `(def seven I64 7)`; a holder at `(Payload k seven seven)` handed `(payload <5 B>)` | runs, exit 5 |
| Q4 | a higher-order position: a def taking `(-> (0 n I64) (0 h I64) Bytes (Payload k n h))` and calling it at `9 9`, handed `(lam (n h b) (payload b))` | runs, exit 6 |
| Q5 | the constructor bare at `plen 5 5`, no annotation: the expected type supplies the pair | runs, exit 7 |
| Q6 | a builder over `(w n I64) (w h I64)` called with the run-time value at both | runs, exit 8 |

A value at a pair outside the three rows is built at every position the brief
named, and no literal pair appears in any type. A census of literal pairs in
types sees none of it: the pair reaches the value's type through a term
argument, an erased argument, a def's name, arithmetic, a function argument or
the expected type. P4 still holds for each such value: it converts with no row
seat, since conversion compares the indices unevaluated.

### Prior art

Sphinx makes the maximum path length `r` a parameter of the format and keeps
the message length invariant at each hop by padding (`SPHINXOAK09:189-191`,
`:248-250`; FD-53). HORNET fixes `r = 7` (`HORNET15:438-440`, `:1907-1908`) and
pads header and payload to a fixed length against packet-size correlation
(`:1617-1619`; FD-117). Loopix pads every message to one length
(`LOOPIX:431-433`; FD-53). Each holds one geometry per network, the length a
constant of the format. No pinned source runs two geometries in one network or
says how a packet crosses between them. **Owed research, unpinned:** a mix or
mesh network with more than one packet geometry, and its crossing rule;
queries run over `records/findings.md`: `geometry`, `MTU`, `LoRa`, none
matching.

## 3. The delta

1. **No sized shrednet type.** Nothing under `lib/` holds a payload, a parcel or
   a frame, and the directory `lib/protocol/shrednet/` is `E341`'s to create
   (§2).
2. **No table in code.** The three rows live only in
   `.planning/REACH-MODEL.md:630-632`; nothing reads them and no gate holds them.
3. **No maker.** Nothing refuses a payload whose length departs from its
   medium's.
4. **No law.** No rule places the pair on shrednet types, and nothing keeps a
   value off a pair outside the table.
5. **R4 and R18 open** (`.planning/REACH-MODEL.md:754`, `:768`;
   `docs/banks/wire.md:272-273`).

**Verdict:** a real delta, one element wide.

## 4. The shapes

What every shape must carry, from §2: the pair on the parcel and the frame
(`SN10`'s), on the medium arm's field types (`SN7`'s), possibly on a porttype
handle, and the hop count usable as a bound on a header slot index.

### Shape A: a closed `Medium` kind as the one index

- **Form.** `(data Medium () (bus) (tether) (radio))`, size and `H` total
  functions of it; `(Payload f m)`.
- **Measured.** Loads and refuses at def signatures (P1, P2), but a data field
  cannot fix a constructor index (P5: the data group's scope holds data names
  only, `parse.chiral:1457-1459`, `:1557`), and a porttype cannot take a data
  kind (P6; SN4's A1, A2). `SN7`'s arms are data fields, so the arm the row
  names cannot carry it. The hop count is a function application at type level,
  which no refinement can bound and no global unfolds (`kernel.chiral:785`).
- **Costs.** Either one `Medium` parameter per arm on `SN7`'s sum, each always
  one constant, or a loader element resolving a kind's nullary constructors in
  the data group, outside this row.
- **Forbids.** A pair outside the set, by construction.

### Shape B: two `I64` indices, the pair

- **Form.** `(n I64) (h I64)` after `CryptoForm` on every sized data, and first
  on a sized porttype, spelled as literals: `(Payload f 2048 8)`.
- **Measured.** Loads at def signatures, in arm field types and on porttypes,
  and refuses a departing pair at each (P4, P5, P9, P10). `h` bounds a slot index
  (P7). It is the carrier the tree already uses for a size in a type
  (`pool.port:13`, `buf.chiral:34-38`).
- **Costs.** Any pair is a type (P4: `(2048 3)`, `(7 7)`), conversion compares
  literals unevaluated (P4), and an index constant converts only with itself
  until `CK64` and cannot appear in a data field at all (P8), so a fixed pair is
  spelled as literals. The type does not close the set: a value is built at an
  outside pair with no literal pair in any type (Q1 to Q6), and no refinement
  can close it, since a conjunction of comparisons admits a convex set and the
  three rows' hull holds other pairs, `(1536, 8)` among them
  (`parse.chiral:389-417`). The set is closed by the introduction: the maker is
  the one way to a value, it refuses a pair outside the rows, and every sized
  type holds its payload at its own pair, so a parcel or frame at an outside
  pair holds a payload nobody can make. The constructor itself stays callable
  until `enforcement/N54` keeps it (P3, Q1 to Q6), the hold `E341` rests on.
- **Forbids.** What A forbids, once `N54` keeps the constructor; before then, a
  chimera still reaches no row seat (P4), so no medium carries one.

### Shape C: one type per medium

- **Form.** `BusPayload`, `TetherPayload`, `RadioPayload`, and per-medium
  parcels and frames, no index.
- **Costs.** Every def over payloads, the codec's included, written three times;
  a fourth medium touches each.
- **Forbids.** What B forbids.

### Shape D: an unindexed payload, checked at `put`

- **Form.** `Payload` holds bytes, and each medium's `put` checks the length.
- **Forbids nothing at check.** A radio-sized payload reaches a bus seat and
  fails at run time, which is the row's failure.

The tree settles the carrier for a byte size (B's citations), but A is the
closed form a reader would expect, so the choice is measured, not given.

### Refused within B: a census of literal pairs

The draft closed B's open set with a native census: every literal pair at a
pair-indexed type a row, a pair half literal refused, both variables a generic
def. It held nothing. Q1 to Q6 build a value at an outside pair while every type
the census reads is `(Payload k n h)` over bound variables or names a def, the
case `SN1`'s first census lost to the same `con-with-targs` rule
(`records/shrednet.md` SN-03). A census also adds no refusal the introduction
lacks: a seat at an outside literal pair holds only a value nobody can make
once `N54` lands, and a medium arm at a wrong pair carries nothing, which
`SN7`'s own crossing rows and `SN10`'s golden bytes per medium read red.

### Refused within B: a constructorless `Payload` with a pinned extern maker

`Bbuf`'s pattern (`lib/memory/buf.chiral:26-38`): a data with no constructor
and an `extern` the loader pins. It closes introduction before `N54`, but the
maker and its table become a compiler trust root, a lowering primitive and a
loader pin in another lane, for one shrednet type, while `N54` closes every
shrednet type's introduction at once and `E341` already waits on it.

## 5. The call

**Chosen: Shape B.** The pair loads at every position the law needs, data
signatures, arm fields and porttypes, and refuses a departing pair at each;
`h` bounds a slot index by refinement as `n` bounds `buf-get`'s. A fails at
the arm the row names (P5) and at any porttype (P6). B's open set is closed by
construction: `payload-make` is the one introduction and makes a value only at
a row, and every sized type holds its payload at its own pair, so it forbids
what A would once `N54` keeps the constructor. C forbids nothing B does not
and triples the code; D forbids nothing at check.

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the carrier: `(n I64) (h I64)` | RESOLVED | P4, P5, P7, P9, P10; the tree's size carrier, `lib/ports/pool.port:13`, `lib/memory/buf.chiral:34-38` |
| 2 | the rows: `(2048, 8)`, `(1024, 8)`, `(256, 3)`; held once in code as `medium-pair?`, which the maker reads, so an arm spelling another pair holds nothing | RESOLVED | `docs/banks/wire.md:249-253`, from `.planning/REACH-MODEL.md:630-632` |
| 3 | the ceremonial row is no pair: it shares `(2048, 8)` and changes the header, which is a route kind's | DEFERRED(`shrednet/SN22`) | `:633`; `docs/arcs/shrednet-arc.md:190` |
| 4 | the index names a size profile: two media at one profile are one type. A local stream and a bus both take `(2048, 8)` | RESOLVED | `docs/arcs/parts/shrednet-SN9.md:317` sizes a local stream frame at the pool's; the guarantee the row asks for is size and `H`, so splitting one profile into two types adds no refusal |
| 5 | R4: one instance holds one type per pair it has links on | RESOLVED | `.planning/REACH-MODEL.md:754`; `pool.port`'s two sizes are two types (`docs/banks/wire.md:496-500`); P4 |
| 6 | R18: `H` is per medium, the second index | RESOLVED | `.planning/REACH-MODEL.md:635-636`, `:768` |
| 7 | a payload is exactly `n` bytes; a shorter content is padded by whoever fills it | RESOLVED | `:625`, *"a fixed size"*; requirement 3 (`docs/arcs/shrednet-arc.md:146`). How a content length is carried inside the payload is DEFERRED(`shrednet/SN17`) for the verbs and DEFERRED(`shrednet/SN47`) for the packer |
| 8 | a fixed pair is spelled as literals; a generic def binds both as variables | RESOLVED | P8; an index constant converts only with itself (`docs/arcs/parts/shrednet-SN1.md:88`, V3) until `checker-core/CK64` |
| 9 | the pair set is closed by construction, not by a census: `payload-make` is `Payload`'s one introduction and answers `payload-made` only at a row; every sized shrednet type holds its `Payload` at its own pair or is made only from one, a link's frame carrying a parcel at a row that fits inside the link's pair (decision 11) and encode refusing a link pair that is no row, so a type at an outside pair is uninhabited, and a sized porttype moves only frames at its pair (decision 13, `SN7`'s item 3); no census of literal pairs runs | RESOLVED | Q1 to Q6 build an outside pair with no literal pair in a type, so a census misses positions, as `SN1`'s did (`records/shrednet.md` SN-03, fixed there by making the forbidden value unconstructible); a refinement admits a convex set (`lib/surface/parse.chiral:389-417`); the `w` binder is the index, so testing `n` and `h` tests the type's pair (P10) |
| 10 | the constructor called directly, at any length and any pair (P3, Q1 to Q6) | DEFERRED(`enforcement/N54`) | the hold `E341` waits on for `secure` (`docs/arcs/parts/shrednet-SN1.md:257`); until then the maker is the module's one introduction by convention, `SN10`'s encode re-checks length and pair, and a value at an outside pair converts with no row seat (P4), so no medium carries one |
| 11 | a route runs at its narrowest pair. The three rows are a chain, `(256, 3)` below `(1024, 8)` below `(2048, 8)` in both `n` and `h`, so the narrowest pair along any route is a row no wider than any of its links in either index. The asker makes its payload there through `payload-make` (`SN18`'s `hop-route-pair`, `E381`); no hop re-makes it; a link at a wider pair carries the parcel padded inside its own frame, whose length stays a function of the link's pair alone. The frame names the parcel's pair in a field, the same value at every hop of the route, and decode admits it only as a row fitting inside the link's pair. A fourth row keeps the chain or revisits this decision | RESOLVED | the author's ruling, `records/author-calls.md:814`, option (b); `docs/arcs/parts/shrednet-SN18.md:340-347` and its decision 6 (`:373`); the rows `docs/banks/wire.md:249-253`; IPv6 sizes a packet to the path's smallest link at the source and no router re-fragments (RFC 8200, RFC 8201), unpinned; Sphinx and HORNET hold one length along a route (§2 prior art), which the parcel keeps end to end. The ⚑ at this file's end records the deferral this replaces |
| 12 | size classes inside one medium | DEFERRED(`shrednet/SN36`) | `.planning/REACH-MODEL.md:648`, `crypto-primitives/K70` |
| 13 | a sized porttype takes the pair first and no `CryptoForm` | RESOLVED | P9; a data kind at a porttype does not load (P6; `shrednet-SN4.md:861-862`) |
| 14 | names: `Payload`, constructor `payload`, `PayloadMade` with `payload-made`, `payload-wrong-length`, `payload-no-medium`, `payload-make`, `payload-crypto-form`, `medium-pair?` | RESOLVED | §2's grep, `E342`'s rule (`docs/arcs/parts/shrednet-SN41.md:269-270`) |

**The face**, in `lib/protocol/shrednet/payload.chiral`:

```
(data Payload ((f CryptoForm) (n I64) (h I64)) (payload (bytes Bytes)))
(def payload-crypto-form CryptoForm insecure)
(data PayloadMade ((f CryptoForm) (n I64) (h I64))
  (payload-made (p (Payload f n h)))   ; exactly n bytes at a row
  (payload-wrong-length (len I64))     ; blen other than n
  (payload-no-medium))                 ; (n, h) no row
(def medium-pair? (-> I64 I64 Bool) …)          ; the three rows, once
(def payload-make (-> (0 f CryptoForm) (w n I64) (w h I64) Bytes (PayloadMade f n h)) …)
```

The row test first, then the length: P10 runs this face. A holder takes
`(0 n I64) (0 h I64)`; only the maker and the codec take them at `w`.

**The gate**, native: the judge `prog/gate-payload.chiral`, entry
`gate-payload-main`, built by `tools/test/judge.sh`'s `judge_build` on `E208`'s
floor and run by the front end `tools/test/payload.sh`, which builds and judges
nothing itself; each fixture compiles as the judge's child under a deadline, on
`tools/test/dep-seat.sh:29-30`'s `cc` line (the form the `E341` SPEC takes).
Fixtures under `tools/test/samples/e<NN>/`. Rows:

- **L1** a `(256 3)` payload at a `(2048 8)` seat, `load: type mismatch` (P10).
- **L2** an arm fixing a pair loads, and its field at another pair's seat is
  refused (P5).
- **L3** an index constant at a seat handed a literal-made value, refused (P8).
- **L4** a slot index past `h`, `load: cannot prove refinement` (P7).
- **L5** a value built at `(7 7)` through a generic def, Q1's form, handed to
  a `(2048 8)` seat, `load: type mismatch`: an outside pair reaches no row seat.
- **M1 to M4** the maker: exact length at each row made; `n - 1` and `n + 1`
  wrong length; `(2048 3)` no medium; 256 B at `(2048 8)` wrong length (P10).
- **M5** the maker at a pair read at run time, `7` and `7` at `w`, Q6's path:
  no medium.
- **Run mutants:** K1 the maker's `=i` made `<=i` (M2's `n - 1` row red); K2
  the table admitting `(2048, 3)` (M3 red); K3 the maker skipping the row test
  (M3 and M5 red).

### What the call fixes for `SN10`

1. The parcel and the frame `SN10` defines carry `CryptoForm` then `(n I64)
   (h I64)`, and the parcel's payload slot holds `(Payload f n h)` at the same
   pair.
2. The frame's length is a total function of its link's pair: a parcel of `h`
   header slots, `n` payload bytes and the 16 B tag, at a row fitting inside
   that pair, then padding (decision 11). Golden bytes per row, and a narrower parcel in each.
3. Encode re-checks the payload's length against `n`, and the parcel's pair and
   its link's against `medium-pair?` and the fit, answering a refusal arm and
   never truncating, since the constructor is open until `N54` (decision 10, P3).
4. Decode takes the link's pair at `w` from the link and the parcel's pair from
   the frame's field, a row fitting inside the link's or a refusal arm, and is
   total over input of the link's frame length. It makes its payload through
   `payload-make` at the parcel's pair, so decoding is no second introduction.
5. A header slot index is `(refine I64 (>= 0) (< h))` (P7).
6. The idle frame of `SN9`'s decision 9 is a full frame at its link's pair
   (`docs/arcs/parts/shrednet-SN9.md:312`, `:365-370`).
7. Every sized type `SN10` defines holds its payload at its pair, the parcel a
   `(Payload f n h)`, or is made only from one; a frame carries a parcel at a
   row fitting inside its link's pair, so a parcel or frame at an outside pair
   is uninhabited (decisions 9, 11). A fixed pair is spelled as literals.
8. Decoding is [[banks/attack-position]] Shard 4, unswept
   (`docs/banks/attack-position.md:105-109`); `SN10`'s design stops for the
   sweep.
9. `SN11`'s line for the payload, *"a fixed size"* (`.planning/REACH-MODEL.md:625`),
   reads its numbers from `medium-pair?`.

### What the call fixes for `SN7`

1. Each medium arm fixes its pair as literals in its field types: the local
   stream and the bus `(2048 8)`, the tether `(1024 8)` (P5); a radio arm,
   when one exists, `(256 3)`.
2. `connection-put` on an arm takes a parcel at any row fitting inside the
   arm's pair (decision 11), and `connection-hear` yields at the pair its frame's field names.
3. A porttype handle, if `SN7` adds one, carries the pair first and no
   `CryptoForm` (decision 13), and its put and hear move only frames at its
   pair, never raw bytes, so a handle opened at an outside pair carries nothing.
4. The bus's `(Pool n)` holds frames at `(2048 8)`, its size a multiple of
   `SN10`'s frame length there.

## The position

Not an exposed position in [[banks/attack-position]]'s sense. The maker builds
no bytes: it holds the caller's `Bytes` and copies nothing. It parses nothing
(decoding is `SN10`'s, Shard 4), indexes nothing (it supplies `h` as a bound
`SN10`'s slot access uses), and adds no crossing. `SN10`'s decode hands it
wire bytes (inheritance 4); what it reads of them is `blen` alone, compared
with `n`, and that call sits inside the Shard 4 sweep `SN10` owes. No class
reaches it that the type does not.

## 6. The mint packet

- **Elements:** one. The type, the maker and the table constrain each other:
  the maker is the type's one introduction and reads the table, so the table's
  three rows are the only pairs a value takes.
- **Band:** `UNASSIGNED`. The arc holds no band, and the allocator takes the
  next free number ([[decisions/decision-lane-split]]).
- **Build order:** after `E341` (the directory and the kind) and `E342` (the
  name check reads the new names).
- **Catalog row:**
  `| E<NN> | **Parcel size and H per medium: every sized shrednet type carries its medium's payload bytes and hop count as two erased I64 indices, and a payload is made only at one of three pairs.** lib/protocol/shrednet/payload.chiral, CryptoForm first per E341: Payload, exactly n bytes at the pair (n I64) (h I64); payload-make over (w n I64) (w h I64), the type's one introduction, answering payload-made, payload-wrong-length or payload-no-medium; medium-pair?, the rows of docs/banks/wire.md:249-253 (2048 and 8 for a bus or a local stream, 1024 and 8 for a tether, 256 and 3 for radio); the payload-crypto-form constant. The law: every data under lib/protocol/shrednet/ sized by a medium takes (n I64) (h I64) after its CryptoForm and holds its payload at that pair or is made only from one, and a sized porttype takes the pair first, so a type at a pair outside the rows is uninhabited once enforcement/N54 keeps the constructor. No census: a value reaches an outside pair through a term argument, an erased argument, a def, arithmetic, a function argument or the expected type with no literal pair in any type. A Medium kind was refused: a data field cannot fix a constructor index and a porttype cannot take a data kind. Settles R4 and R18 | law | FD-53, FD-117: Sphinx's maximum path length r a parameter of the format, the length invariant at each hop (SPHINXOAK09:189-191, :248-250); HORNET's r = 7, header and payload padded to a fixed length (HORNET15:438-440, :1617-1619); Loopix's equal-length messages (LOOPIX:431-433); a network running two packet geometries, owed research | PAPER | requirement 3 of the shrednet arc and its edge making the medium arms sized by the frame's payload and H; the probes of shrednet/SN8 measure the I64 pair loading in signatures, arm fields and porttypes and refusing a departing pair, a Medium constructor refused in a data field and a data kind at a porttype, H bounding a slot index, and an outside pair built at six positions no census reads (records/shrednet.md SN-03, the same rule); a route runs at its narrowest row, a chain over the three, carried padded inside wider frames (records/author-calls.md:814, ruled (b)) | SH |`
- **Ledger row:**
  `| E<NN> | payload | design | parcel size and H per medium: Payload with (n I64) (h I64) after CryptoForm, payload-make as its one introduction, medium-pair? and payload-crypto-form in lib/protocol/shrednet/payload.chiral; the judge prog/gate-payload.chiral and front end tools/test/payload.sh; load rows L1 to L5, maker rows M1 to M5, run mutants K1 to K3 | shrednet/SN8, E341, E342, enforcement/N54, shrednet/SN7, shrednet/SN10 | SH |`
- **Size:** about eight files and 400 lines.
  `lib/protocol/shrednet/payload.chiral`, about 45 lines (P10's face is 14).
  The judge, about 200, and the front end, about 50, on `E341`'s pattern
  without its walker or residue. About ten fixtures of 10 to 20 lines. One
  phase line in `tools/test/run-tests.sh`, its number taken when the SPEC
  lands. No compiler generation: no `lib/` file the compiler imports changes.
- **Next step:** the design audit (`pipeline-audit`, DESIGN level).

## 7. Design audit, 2026-11-19

**PASS** after FIX. No author-tier FLAG. Not minted, by the dispatch.

- **Citation truth.** FIX: `SN4`'s A1, A2 and A4 moved to
  `shrednet-SN4.md:861-864` when that design was re-run (§2 and decision 13).
  FIX: the header said the roster row reads `open`; it reads `designed`. FIX:
  the rows now cite the human-tier refraction `docs/banks/wire.md:249-253`
  beside the reach model, and the catalog row cites the bank alone. Every
  other citation was read in place and holds, `SN9`'s `:317` sizing a local
  stream frame at the pool's among them.
- **Phantom feature.** None. No sized shrednet type, maker or table exists.
- **Shape honesty.** FIX, the call's closure. The draft held B's open pair set
  by a census of literal pairs in types. Q1 to Q6 build a `Payload` at `(7 7)`,
  `(5 5)`, `(9 9)`, a def's name and a run-time pair with no literal pair in any
  type, through a term argument, arithmetic, a def, a function argument, the
  expected type and a `w` argument: `con-with-targs` takes the index from the
  expected type (`kernel.chiral:1441-1449`), the hole `SN1`'s first census fell
  to (`records/shrednet.md` SN-03). A refinement cannot close the set either,
  being convex (`parse.chiral:389-417`). The closure is now by construction, as
  SN-03's fix was: `payload-make` is the one introduction and makes a value only
  at a row, every sized type holds its payload at its pair, and the
  constructor's privacy is `enforcement/N54`, the hold `E341` rests on and
  decision 10 already named for the length. The census, its walker section,
  judge, residue, rows C1 to C4 and mutants K3 and K4 are cut; the census and a
  constructorless extern maker are recorded as refused within B (§4).
- **Decision discipline.** FIX, decisions 9 and 10 restated to the
  construction; decision 2 says the maker reads the one table. R4 and R18 hold:
  the arc row assigns both to this row (`shrednet-arc.md:176`), neither is an
  author call, and the reach model states the answer each forces (`:754`,
  `:768`). Decision 11 holds as a deferral and is not a stand-in: the element
  builds nothing in the crossing's place, a hop between pairs re-makes through
  the maker, and `SN18`'s `Way` already mixes bus and tether arms
  (`shrednet-arc.md:186`). `SN18`'s arc row does not yet name the crossing
  rule; the arc is not this run's to edit.
- **`SN10`'s inheritance.** FIX: decode makes through `payload-make` at the
  link's pair (item 4); item 7 replaces the census with containment. `SN7`
  item 3 gains that a sized handle moves only frames at its pair.
- **Names.** Every name is free at a definition site in `lib/` and `prog/`,
  re-grepped: `payload` occurs only as a field, a binder and in comments, and no
  component is a reserved word or a bare reserved name under `SN41` question 7
  (`shrednet-SN41.md:270`).
- **Mint packet.** Band `UNASSIGNED`, correct. One element: the type, maker
  and table hold each other. Gate re-stated to L1 to L5, M1 to M5 and K1 to K3
  with L5 and M5 from the audit's probes; size about eight files and 400 lines.
  Every `E#` named is minted.
- **Position sweep.** Not an exposed position, as §The position states; the
  maker's one read of wire bytes sits in `SN10`'s Shard 4 sweep.
- **Prior art.** FD-53 and FD-117 as cited. A network with two packet
  geometries and its crossing rule remains owed research, unpinned.

## ⚑ Ruling (b), 2026-11-22

⚑ Decision 11 read *"a route's links carry one pair: a link's `put` takes its
own pair, so a hop between two pairs re-makes the payload through
`payload-make` at the outgoing pair, which refuses a length change"*, the
crossing DEFERRED(`shrednet/SN18`). The author ruled (b) at
`records/author-calls.md:814`: a route runs at its narrowest medium's parcel
size, padded inside wider frames. `SN18` applied it as `hop-route-pair`
(`docs/arcs/parts/shrednet-SN18.md:340-347`, decision 6 at `:373`). Decision
11 now reads RESOLVED; decision 9, the title, inheritances 2, 3, 4 and 7 for
`SN10`, item 2 for `SN7` and the catalog row's last clause follow it, each in
place (`records/shrednet.md` SN-13).

**What the payload law keeps.** Shape B, the face, the maker, the table and
the gate are unchanged. A payload is still made only at a row and holds
exactly `n` bytes at its own pair: under (b) the asker makes it at the
route's pair, which is a row, and nothing re-makes it on the way. The rows
form a chain in both indices, so the narrowest pair of a route is a row and
no wider than any link it rides, in payload bytes and in header slots alike;
`hop-route-pair`'s least payload length is that pair. The chain is a
property of decision 2's three literals, each pinned by the maker's rows; a
fourth row is a change to decision 2 and is checked against the chain there.

**What the frame says.** A link's frame stays its link's length, so an
observer of the link alone learns nothing new (`SN18` §The position). Inside
it sit a field naming the carried parcel's pair, the parcel at that pair,
and padding. The field states the route's pair: the asker's encode writes
it, and each hop, re-framing the parcel for its next link, writes the same
value, so every hop of a route reads one pair, the route's narrowest,
and never which link is narrow or how many are. It names both indices so that
decode tests it by `medium-pair?` and a payload is made through
`payload-make` at it, the table staying in one place. On a route of one width
it names the link's own pair and the padding is empty. Trial decoding at each
narrower row, with no field, was refused: the insecure form's zero key, check
and tag make every narrower reading of a padded frame equally valid.

**Residue for `SN10` (`E354`), the codec's revisit.** Its decision 9, *"no
length field"*, meets the field above; the field's width and offset, the
frame length at each row with it, and the golden bytes for a narrower parcel
inside each wider frame are that revisit's. Decode reads the field before
any parcel byte and refuses a pair that is no row or wider than the link's,
then judges the parcel at that pair by decision 10's order and requires the
padding zero; Shard 4's rows for a length field and for trailing data
(`docs/arcs/parts/shrednet-SN10.md:377`, `:382`) are reached again and re-swept.
`parcel-idle` at a link's pair names that pair. `parcel-make` already makes
at the pair it is handed, the route's.

**Residue for `SN7` (`E357`).** `connection-open` refuses an arm whose pair
the route's pair does not fit, in place of one not equal to it
(`docs/arcs/parts/shrednet-SN7.md:337-341`; E357 SPEC `:195`).
`connection-put` takes the parcel at the route's pair and does not re-make it
at the arm's literal pair (decision 4 at `:373`; E357 SPEC `:196`). A link's
outbox holds parcels at every row fitting inside its arm's pair, so
`OutboxParcel` and `LinkWire` stop sharing the arm's literal pair (E357 SPEC
`:184`); how the outbox holds several pairs is that revisit's.
`hop-table-forward` re-makes nothing: the onward keeps the pair its frame
named and is framed into the next link if it fits, and `pair-refused` counts
only an onward wider than that link, which a route read at its narrowest
never makes and a forged frame can (E357 SPEC `:199`); `SN12` (`E358`) joins
if `onward-make` changes. `connection-hear` yields at the pair the field
names. `SN9`'s beat (`E347`) keeps byte-fair rounds over frames, every frame
on a link being its full length, though a frame's useful bytes now vary with
the route's pair (`docs/arcs/parts/shrednet-SN9.md:399-400`).

**Residue for the session.** The catalog row (`docs/elements/catalog.md:782`)
ends *"a route keeps one pair, its crossing shrednet/SN18's"*; the packet's
row above now ends with the ruling, to be copied there.

**Prior art.** IPv6 sizes a packet to the smallest link MTU on its path at the
source, and no router fragments it (RFC 8200 §4.5, RFC 8201; FD-240): the narrowest size at the
source, as here, though IPv6 learns it over rounds of Packet Too Big and re-probes where the asker
here reads it from the route once; the RFCs say nothing of padding, whose links carry variable lengths. A fixed-length mix format carrying a narrower packet
padded inside a wider link's cell, with a field naming the inner size, is
Tor proposal 340's (SN10's prior art, SN-16); FD-53 and FD-117 hold one geometry per network. Queries over
`records/findings.md` for `8201`, `8200`, `path mtu`, `pmtu`, `geometry`
matched nothing. RFC 8201 is owed research, unpinned, `SN18`'s residue 7.
