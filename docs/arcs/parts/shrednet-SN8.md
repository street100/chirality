---
row: shrednet/SN8
arc: shrednet
title: "parcel size and `H` per medium: two erased `I64` indices `(n I64) (h I64)` after `CryptoForm` on every sized shrednet type, a payload of exactly `n` bytes made only at one of the three rows `(2048, 8)`, `(1024, 8)`, `(256, 3)`, the literal pairs held closed by a census"
kind: law
origin: new
req: 3
status: draft
updated: 2026-11-19
---

# shrednet/SN8: parcel size and `H` per medium

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`, which would move the roster row in
> `docs/arcs/shrednet-arc.md:176`; the row still reads `open` and the
> orchestrating session moves it. Designed together with `SN10`; what `SN10`
> inherits is its own section after §5.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:176`): the payload size and the hop
  count `H` of each medium are erased indices, taken from the per-medium table
  (`.planning/REACH-MODEL.md:630-632`: pool 2048 B at `H` 8, tether 1024 B at
  `H` 8, radio 256 B at `H` 3), so a parcel sized for one medium does not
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
| a constructor takes its type's indices from the expected type, unchecked against its fields | `lib/typing/kernel.chiral:1441-1449` (`con-with-targs`) | BUILT |
| a constructor is a name and fields, so no constructor fixes its result index | `lib/surface/parse.chiral:621-636` | BUILT |
| globals never unfold in conversion | `lib/typing/kernel.chiral:785`; `checker-core/CK64` (`docs/arcs/checker-core-arc.md:682`) | open |
| the loader's order: porttypes first, then one data group per blob whose scope holds data names only | `lib/surface/parse.chiral:1551-1557`, `senv-add-datanames` at `:1457-1459`; `lib/module/load-batch.chiral:103-108` | BUILT |
| a data kind at a porttype index refused, an `I64` one admitted | `docs/arcs/parts/shrednet-SN4.md:844-847` (A1, A2, A4) | measured 2026-11-19 |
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
4. **No law and no census.** No rule places the pair on shrednet types, and no
   gate refuses a pair outside the table.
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
  until `CK64` and cannot appear in a data field at all (P8), so index positions
  spell literals. The open set is closed by a census of literal pairs, and the
  maker refuses a pair outside the rows at run time.
- **Forbids.** What A forbids, once the census runs; a chimera reaches no arm.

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

## 5. The call

**Chosen: Shape B.** The pair loads at every position the law needs, data
signatures, arm fields and porttypes, and refuses a departing pair at each;
`h` bounds a slot index by refinement as `n` bounds `buf-get`'s. A fails at
the arm the row names (P5) and at any porttype (P6). B's open set is closed by
the census and the maker, so it forbids what A would. C forbids nothing B does
not and triples the code; D forbids nothing at check.

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the carrier: `(n I64) (h I64)` | RESOLVED | P4, P5, P7, P9, P10; the tree's size carrier, `lib/ports/pool.port:13`, `lib/memory/buf.chiral:34-38` |
| 2 | the rows: `(2048, 8)`, `(1024, 8)`, `(256, 3)`; held once in code as `medium-pair?` | RESOLVED | `.planning/REACH-MODEL.md:630-632` |
| 3 | the ceremonial row is no pair: it shares `(2048, 8)` and changes the header, which is a route kind's | DEFERRED(`shrednet/SN22`) | `:633`; `docs/arcs/shrednet-arc.md:190` |
| 4 | the index names a size profile: two media at one profile are one type. A local stream and a bus both take `(2048, 8)` | RESOLVED | `docs/arcs/parts/shrednet-SN9.md:317` sizes a local stream frame at the pool's; the guarantee the row asks for is size and `H`, so splitting one profile into two types adds no refusal |
| 5 | R4: one instance holds one type per pair it has links on | RESOLVED | `.planning/REACH-MODEL.md:754`; `pool.port`'s two sizes are two types (`docs/banks/wire.md:496-500`); P4 |
| 6 | R18: `H` is per medium, the second index | RESOLVED | `.planning/REACH-MODEL.md:635-636`, `:768` |
| 7 | a payload is exactly `n` bytes; a shorter content is padded by whoever fills it | RESOLVED | `:625`, *"a fixed size"*; requirement 3 (`docs/arcs/shrednet-arc.md:146`). How a content length is carried inside the payload is DEFERRED(`shrednet/SN17`) for the verbs and DEFERRED(`shrednet/SN47`) for the packer |
| 8 | index positions spell literal pairs | RESOLVED | P8; an index constant converts only with itself (`docs/arcs/parts/shrednet-SN1.md:88`, V3) until `checker-core/CK64` |
| 9 | the pair set is closed by a census: every literal pair at a pair-indexed type is a row; a pair half literal, half variable is refused; both variables is a generic def | RESOLVED | Shape B's cost, closed in the substrate; the census form is `E341`'s (its SPEC `:63-67`) |
| 10 | the constructor called directly at any pair (P3) | DEFERRED(`enforcement/N54`) | the hold `E341` waits on for `secure` (`docs/arcs/parts/shrednet-SN1.md:257`); until then the maker is the module's one introduction by convention, and `SN10`'s encode re-checks the length (below) |
| 11 | a route's links carry one pair: forwarding keeps a frame's pair, since a link's `put` takes its own pair, so a route crossing two pairs has no typed hop. Whether a narrower pair rides a wider link padded, telling each hop the route's narrowest capacity, or the asker splits a value per route as a chunked mark does (`.planning/REACH-MODEL.md:314-316`) | DEFERRED(`shrednet/SN18`), which forms routes | forced by this law, extended there; Sphinx and HORNET hold one length along a route (§2 prior art) |
| 12 | size classes inside one medium | DEFERRED(`shrednet/SN36`) | `.planning/REACH-MODEL.md:648`, `crypto-primitives/K70` |
| 13 | a sized porttype takes the pair first and no `CryptoForm` | RESOLVED | P9; a data kind at a porttype does not load (P6; `shrednet-SN4.md:844-845`) |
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

**The gate**, native, on `E341`'s form (its SPEC `:63-67`): a walker section in
`prog/shape-census.prog` printing every application of a pair-indexed type
with its two arguments and every pair-indexed declaration's parameter kinds,
the judge `prog/gate-medium-pair.chiral`, the front end
`tools/test/medium-pair.sh`, the residue `tools/test/census/medium-pair.chiral`,
empty. A pair-indexed type is a data under `lib/protocol/shrednet/` whose
first three parameters are `CryptoForm`, `I64`, `I64`, or a porttype there
whose first two are `I64`, `I64`. Rows:

- **L1** a `(256 3)` payload at a `(2048 8)` seat, `load: type mismatch` (P10).
- **L2** an arm fixing a pair loads, and its field at another pair's seat is
  refused (P5).
- **L3** an index constant at a seat handed a literal-made value, refused (P8).
- **L4** a slot index past `h`, `load: cannot prove refinement` (P7).
- **M1 to M4** the maker: exact length at each row made; `n - 1` and `n + 1`
  wrong length; `(2048 3)` no medium; 256 B at `(2048 8)` wrong length (P10).
- **C1** a fixture tree holding `(Payload k 2048 3)` red; **C2** one holding
  `(Payload k 2048 h)` red; **C3** the three rows green; **C4** a pair-indexed
  data whose `I64` pair does not follow `CryptoForm` red.
- **Run mutants:** K1 the maker's `=i` made `<=i` (M2's `n - 1` row red); K2
  the table admitting `(2048, 3)` (M3 red); K3 the judge accepting any literal
  pair (C1 red); K4 the walker skipping data fields (a C1 variant with the
  chimera in a field red).

### What the call fixes for `SN10`

1. The parcel and the frame `SN10` defines carry `CryptoForm` then `(n I64)
   (h I64)`, and the parcel's payload slot holds `(Payload f n h)` at the same
   pair.
2. The frame's length is a total function of the pair: `h` header slots of
   link id, key material and check, then `n` payload bytes, then the 16 B tag,
   padded. Golden bytes for each of the three rows.
3. Encode re-checks the payload's length against `n` and the pair against
   `medium-pair?`, answering a refusal arm and never truncating, since the
   constructor is open until `N54` (decision 10, P3).
4. Decode takes the pair at `w` from the link it reads, never from the bytes,
   and is total: input of the pair's frame length or a refusal arm.
5. A header slot index is `(refine I64 (>= 0) (< h))` (P7).
6. The idle frame of `SN9`'s decision 9 is a full frame at its link's pair
   (`docs/arcs/parts/shrednet-SN9.md:312`, `:365-370`).
7. Index positions spell literal pairs, and the census reads `SN10`'s types
   from their declarations with no edit to it.
8. Decoding is [[banks/attack-position]] Shard 4, unswept
   (`docs/banks/attack-position.md:105-109`); `SN10`'s design stops for the
   sweep.
9. `SN11`'s line for the payload, *"a fixed size"* (`.planning/REACH-MODEL.md:625`),
   reads its numbers from `medium-pair?`.

### What the call fixes for `SN7`

1. Each medium arm fixes its pair as literals in its field types: the local
   stream and the bus `(2048 8)`, the tether `(1024 8)` (P5); a radio arm,
   when one exists, `(256 3)`.
2. `connection-put` on an arm takes the parcel at the arm's pair, and
   `connection-hear` yields at it.
3. A porttype handle, if `SN7` adds one, carries the pair first and no
   `CryptoForm` (decision 13).
4. The bus's `(Pool n)` holds frames at `(2048 8)`, its size a multiple of
   `SN10`'s frame length there.

## The position

Not an exposed position in [[banks/attack-position]]'s sense. The maker builds
no bytes: it holds the caller's `Bytes` and copies nothing. It parses nothing
(decoding is `SN10`'s, Shard 4), indexes nothing (it supplies `h` as a bound
`SN10`'s slot access uses), and adds no crossing. No class reaches it that the
type does not.

## 6. The mint packet

- **Elements:** one. The type, the maker, the table and the census constrain
  each other: the census is what makes the open `I64` pair a closed set, and
  the maker and the table share the three rows.
- **Band:** `UNASSIGNED`. The arc holds no band, and the allocator takes the
  next free number ([[decisions/decision-lane-split]]).
- **Build order:** after `E341` (the directory, the kind, the census section's
  neighbour in `prog/shape-census.prog`) and `E342` (the name check reads the
  new names).
- **Catalog row:**
  `| E<NN> | **Parcel size and H per medium: every sized shrednet type carries its medium's payload bytes and hop count as two erased I64 indices, and a payload is made only at one of three pairs.** lib/protocol/shrednet/payload.chiral, CryptoForm first per E341: Payload, exactly n bytes at the pair (n I64) (h I64); payload-make over (w n I64) (w h I64), answering payload-made, payload-wrong-length or payload-no-medium; medium-pair?, the rows of .planning/REACH-MODEL.md:630-632 (2048 and 8 for a bus or a local stream, 1024 and 8 for a tether, 256 and 3 for radio); the payload-crypto-form constant. The law: every data under lib/protocol/shrednet/ sized by a medium takes (n I64) (h I64) after its CryptoForm, a sized porttype takes them first, and every index position spells a literal pair that is a row, judged by a native census with an empty residue. A Medium kind was refused: a data field cannot fix a constructor index and a porttype cannot take a data kind. Settles R4 and R18 | law | FD-53, FD-117: Sphinx's maximum path length r a parameter of the format, the length invariant at each hop (SPHINXOAK09:189-191, :248-250); HORNET's r = 7, header and payload padded to a fixed length (HORNET15:438-440, :1617-1619); Loopix's equal-length messages (LOOPIX:431-433); a network running two packet geometries, owed research | PAPER | requirement 3 of the shrednet arc and its edge making the medium arms sized by the frame's payload and H; the probes of shrednet/SN8 measure the I64 pair loading in signatures, arm fields and porttypes and refusing a departing pair, a Medium constructor refused in a data field and a data kind at a porttype, and H bounding a slot index; a route keeps one pair, its extension shrednet/SN18's | SH |`
- **Ledger row:**
  `| E<NN> | payload | design | parcel size and H per medium: Payload with (n I64) (h I64) after CryptoForm, payload-make, medium-pair? and payload-crypto-form in lib/protocol/shrednet/payload.chiral; the census of pair-indexed types and literal pairs (a walker section in prog/shape-census.prog, the judge prog/gate-medium-pair.chiral, the front end tools/test/medium-pair.sh, the empty residue tools/test/census/medium-pair.chiral); load rows L1 to L4, maker rows M1 to M4, census rows C1 to C4, run mutants K1 to K4 | shrednet/SN8, E341, E342, shrednet/SN7, shrednet/SN10 | SH |`
- **Size:** about eighteen files and 650 lines, by `E341`'s packet
  (`docs/arcs/parts/shrednet-SN1.md`, its §6 size) for the census half.
  `lib/protocol/shrednet/payload.chiral`, about 45 lines (P10's face is 14).
  The walker section, about 60, beside `E341`'s. The judge, about 250, and the
  front end, about 80, on `E341`'s pattern. The residue file, about 10. About
  twelve fixtures of 10 to 20 lines. One phase line in
  `tools/test/run-tests.sh`, its number taken when the SPEC lands. No compiler
  generation: the walker is outside the compiler's closure, and no `lib/` file
  the compiler imports changes.
- **Next step:** the design audit (`pipeline-audit`, DESIGN level).
