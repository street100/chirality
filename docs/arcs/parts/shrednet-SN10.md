---
row: shrednet/SN10
arc: shrednet
title: "the parcel codec: `Parcel` at `CryptoForm` then the pair `(n I64) (h I64)`, its header an `(Arr (ParcelSlot f) h)` of 42 B slots (a 2 B little-endian link id, 32 B of per-hop key material, an 8 B per-hop check), its body `E351`'s `(Payload f n h)`, a 16 B end-to-end tag; a frame at its link's pair holds a 4 B field naming the parcel's pair, the parcel and zero padding, 2404, 1380 and 402 B at the three rows; `enc-parcel` and `dec-parcel` at `parcel-crypto-form`, the insecure form's key, check, tag and padding zero on both sides; idle and pad id 0, delivery 65535"
kind: primitive
origin: new
req: 3
status: audited
updated: 2026-11-22
---

# shrednet/SN10: the parcel codec

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`, by the dispatch: the arc is not this run's
> to edit, and the orchestrating session moved the roster row
> (`docs/arcs/shrednet-arc.md:178`) to `designed`. `SN8`'s inheritance
> (`docs/arcs/parts/shrednet-SN8.md:296-322`) and `SN9`'s
> (`docs/arcs/parts/shrednet-SN9.md:365-370`) are inputs. The decoder's
> position, [[banks/attack-position]] Shard 4, was unswept; the dispatch asked
> for the sweep in this run, so it is §The position, written for the bank and
> not into it.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:178`): the frame codec. A header of
  `H` fixed slots, each a link id, per-hop key material and a per-hop check at
  the widths `.planning/REACH-MODEL.md:620-622` and `records/author-calls.md:696`
  give; the payload at the medium's fixed size; a 16 B end-to-end tag slot;
  padded to constant length. The insecure form writes the key and tag slots as
  zeros and the frame carries `insecure`. Decode is total and round-trips.
  Golden bytes per medium.
- **Serves:** requirement 3, *"Every parcel is the fixed length of its medium,
  and the seal slot and the per-hop envelope are present in the first build,
  carried in the clear"*, observed by golden bytes for every medium and by
  `SN11`'s budget check (`docs/arcs/shrednet-arc.md:146-149`). It also carries
  requirement 5's shape for this part: the upgrade to `secure` changes the
  producer and its index constant and no consumer (`:156`).
- **Goal:** [[goals/own-web]] condition 3, Shrednet, the reach.

## 2. What the tree holds

Measured in the working tree 2026-11-19 at HEAD `1a819f87`; probes on the
promoted `bin/chirality-bin` (sha256 prefix `efb42830`, 2,150,776 B), each
through `bin/chirality run`, which runs contained.

**Banks.** [[banks/wire]] lists `Parcel` absent (`docs/banks/wire.md:96`) and
holds the budget per medium in Shard 6, a DECISION with no gate
(`docs/banks/wire.md:245-273`); its build-state line notes the budget table holds
no line for several fields (`:270-272`). [[banks/attack-position]] lists Shard 4,
the parser and decoder, with eight CWE classes and the mark **unswept**
(`docs/banks/attack-position.md:105-108`; residue `:212-213`). [[banks/memory]]
carries the region buffer whose frozen `Arr` this design takes. No bank owes
creating: the parcel is a shard of the wire bank.

| what exists | where | rung |
|---|---|---|
| the field widths: link id 1 to 2 B, key material 16 to 32 B (16 B if the hop expands a seed), per-hop MAC 16 B or 8 B truncated, the blinding element 32 B classical or ~1.1 KB under PQ, the payload a fixed size then the end-to-end tag at 16 B; the human-tier refraction is the wire bank's Shard 6 (`docs/banks/wire.md:245-247`), which points at these lines | `.planning/REACH-MODEL.md:620-625` | DESIGNED |
| the per-medium totals: header ~304 B at `H` 8, ~134 B at `H` 3, radio total ~390 B under a 500 B MTU, the ceremonial row with no blinding element | `:630-633`; `docs/banks/wire.md:249-254` | DESIGNED |
| the header arithmetic behind those figures: `8 × (2 + 16 + 16) + 32 = 304`, `3 × 34 + 32 = 134`, and `256 + 134 = 390`, so the figures take a 2 B link id, 16 B key, 16 B MAC, a 32 B element, and leave the end-to-end tag out of the totals; the tag's own line was added at `:625` on 2026-11-19 | computed from `:620-632` | measured here |
| the per-hop check: the duplex's 8 B check at every 8-byte site, the per-hop check on a packet among them; the ChaCha20-Poly1305 pair at a parcel's payload end to end, 16 B | `records/author-calls.md:696`, `:637` | ruled |
| the AEAD's 16 B tag | `.planning/REACH-MODEL.md:519`; `aead-seal` returns `Bytes` (`lib/crypto/poly1305.chiral:217`) | ENFORCED, unreached |
| a derived key at 256 bits, goal condition 4's post-quantum key | `docs/goals/own-web.md:46`; the site table of `docs/arcs/parts/crypto-primitives-K27.md:152` (draft) | goal; design |
| the canonical profile goes most hardened | `records/author-calls.md:605` | ruled |
| the payload: `(Payload f n h)`, `payload-make` its one introduction, `medium-pair?` over `(2048 8)`, `(1024 8)`, `(256 3)` | `docs/arcs/parts/shrednet-SN8.md:258-269`; `E351` | minted, unbuilt |
| what `SN8` fixes here: the parcel carries `CryptoForm` then the pair; encode re-checks length and pair and never truncates; decode takes the link's pair at `w` from the link and the parcel's pair from the frame's field, a row fitting inside the link's, and makes its payload through `payload-make` at the parcel's pair; a slot index `(refine I64 (>= 0) (< h))`; the idle frame full length; Shard 4 owed. ⚑ *Read until SN-16 as decode taking the pair from the link alone, `SN8`'s text before SN-13* | `shrednet-SN8.md:298-320` | audited |
| what `SN9` fixes here: one reserved id in the first slot meaning idle, distinct from every link id and the delivery value; the rest zero filler in the insecure form; after `SN30` the idle frame carries a valid check | `shrednet-SN9.md:312`, `:365-370`; `E347` | SPEC |
| every data under `lib/protocol/shrednet/` takes `CryptoForm` first; a producer returns its constant, spelled `<part>-crypto-form`; `SN1`'s own sketch names `parcel-crypto-form` | `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:28-40`, `:37-40`; `docs/arcs/parts/shrednet-SN1.md:177-179` | SPEC audited, unbuilt |
| an index constant converts only with itself until `checker-core/CK64` | `shrednet-SN1.md:88` (V3) | open |
| a constructor is callable from any importer until `enforcement/N54` keeps it | `docs/arcs/enforcement-arc.md:608` | open |
| a constructor takes its type's indices from the expected type, then checks every argument against its field type at those indices; with no expected type it solves the indices from the fields and checks again | `lib/typing/kernel.chiral:1441-1456` (`con-with-targs`), `:1457-1466` (`con-check`); the hole that held `SN1`'s first census open (`records/shrednet.md:35`, SN-03) and `SN8`'s audit probes Q1 to Q6 (`shrednet-SN8.md:59`, `:90-118`) | BUILT |
| the label-indexed tag type, so a tag at 8 B cannot pass where 16 B is required | `E212`, ledger rung `design`; `records/author-calls.md:637` | unbuilt |
| the frozen array with its length in the type, no constructor, a loader-pinned trust root; `arr-get` at `(refine I64 (>= 0) (< n))`; `seal-arr` and `seal-bytes` the only exits from a block | `lib/memory/buf.chiral:9-10`, `:26-30`, `:37`, `:47`, `:67-68` | BUILT, suite Phase 61 (`E259`) |
| bytes: `bget` and `unpack-u16` unrefined, `pack-u16` two bytes; `bget`, `bslice` and `str-sub` read past their buffers, registered | `lib/prelude/prelude.chiral:97`, `:103-104`; `docs/definitions/bug-classes.md:54` | BUILT, the overread open |
| every `str-sub` and `bslice` call carries a committed bounds verdict, read by Phase 116 | `records/bounds-census.md:3-11` | BUILT |
| the names: `Frame` and `frame` taken (prelude, x64); the codec spelled `enc-parcel`, `dec-parcel`; header slots keep "slot"; header, payload, tag hold as field binders; a tag's type is `E212`'s and no second `Tag` | `docs/arcs/parts/shrednet-SN41.md:235`, `:255`, `:257` | audited (`E342`) |
| the candidate names `Parcel`, `parcel`, `ParcelSlot`, `parcel-slot`, `SlotId`, `slot-idle`, `slot-deliver`, `slot-next`, `ParcelField`, `pf-link-id`, `pf-key`, `pf-check`, `pf-payload`, `pf-tag`, `ParcelMade`, `parcel-made`, `parcel-route-long`, `parcel-no-medium`, `ParcelDecoded`, `parcel-decoded`, `parcel-dec-no-medium`, `parcel-dec-length`, `parcel-dec-form`, `ParcelEncoded`, `parcel-encoded`, `parcel-enc-no-medium`, `parcel-enc-width`, `parcel-enc-form`, `parcel-crypto-form`, `parcel-field-width`, `parcel-length`, `parcel-make`, `parcel-idle`, `enc-parcel`, `dec-parcel` | a grep of `lib/` and `prog/` (`.chiral`, `.prog`, `.port`) for each finds none; no component is a reserved component word and no whole name a bare word of `E342`'s file (`shrednet-SN41.md:270`) | free |
| two codec precedents, each decoding bytes into a structured value | `lib/protocol/apc.chiral:42`, `:62` (`enc-frame`, `dec-frame`); `lib/protocol/wire.chiral:29-33` (`WMsg`, `wsplit1`) | IMPLEMENTED |

### This run's probes

Source under
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn10/`,
outside the repo. Every file opens with `head.inc`: the kind, the constant
`parcel-crypto-form`, `SlotId` with `slot-next (id (refine I64 (>= 1) (<= 65534)))`,
`ParcelSlot`, `E351`'s `Payload`, and
`(data Parcel ((f CryptoForm) (n I64) (h I64)) (parcel (slots (Arr (ParcelSlot f) h)) (body (Payload f n h)) (tag Bytes)))`.
**Measured, unpinned.**

| # | form | result |
|---|---|---|
| R1 | the slots built by `seal-arr` over `buf-new` at `(w h)` 8, the parcel handed to a `(Parcel k 2048 8)` holder reading the tag's length | loads, exit 16 |
| R2 | the same with the slots built at 3, handed to the `(2048 8)` holder | `load: type mismatch`: the slot count is the pair's `h` |
| R3 | a def generic in `(0 h I64)` reading slot 0 by `arr-get` at the literal 0 | `load: cannot prove refinement` |
| R4 | the same at `(w h)` behind `(<i 0 h)` with the literal 0 | `load: cannot prove refinement` |
| R4b | the index bound to a variable `i`, behind `(<i i 0)` false and `(<i i h)` true, the tree's two-guard form (`tools/test/samples/e259/fo1_twice.prog:9-10`); slots of `slot-deliver` | loads, exit 5, the delivery arm |
| R5 | `(slot-next 0)`, `(slot-next 65535)`, `(slot-next 7)`, `(slot-next x)` unguarded | refused, refused, exit 7, refused (`cannot prove refinement`) |
| R5e | a total `mk-id` over `I64`: below 1 idle, above 65534 delivery, else `slot-next`; called at 300 | loads, exit 44 (300 mod 256), the `slot-next` arm |
| R6 | a def over `(List (refine I64 (>= 1) (<= 65534)))` handed `[1, 258]`; `[1, 65535]`; `[1, x]` | exit 3 (259 mod 256); refused; refused |
| B1 | `pack-u16 513`: `10 × byte0 + byte1 + 100 × blen` | exit 212: bytes `01 02`, length 2, little-endian |
| B3 | `unpack-u16` of `"ab"` at 0 | exit 97, the low byte `0x61`: little-endian |
| B2 | `bget` of a 2-byte value at offset 5000 | exit 0, no trap: a read past the end answers a byte |

### The audit's probes: a header at the wrong `h` through the expected type

Run by the design audit 2026-11-19 on `efb42830`, source under
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn10a/`,
outside the repo, each through `bin/chirality run`. Each file holds the types of
`head.inc` above, `mk-slots` over `(w h …)` building the array by `seal-arr`
over `buf-new` at `h`, a holder at `(Parcel k 2048 8)` and a body
`(Payload k 2048 8)`. Every position at which `SN8`'s audit built a payload at
an outside pair (Q1 to Q6) is tried for the header. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| H0 | the control: `(parcel (mk-slots 8) body tag)` bare at the holder | exit 8 |
| H1 | a def over `(0 n I64) (0 h I64)` building `(parcel (mk-slots 3) b tag)` at `(Parcel k n h)`, called at `2048 8` | `load: type mismatch` |
| H2 | no expected type: `(let (p (parcel (mk-slots 3) body tag)) …)`; the same with 8 slots | `load: cannot infer type parameters of parcel`, both |
| H3 | `(seal-arr … 8 …)` over a `buf-new` of 3, at `(Arr … 8)` | `load: type mismatch` |
| H4 | a def over `(0 h I64) (w m …)` returning `buf-new` at `m` as `(Arr … h)`, called at `8 3` | `load: type mismatch` |
| H6 | a function argument at `(-> (0 h I64) (Arr … h))` handed `(lam (h) (mk-slots 3))` | `load: type mismatch` |
| H7 | `arr-get` at slot 7 of an 8-slot header | exit 8 |
| H8 | a maker over `(w h …)` building `(Parcel k 7 h)` with `(mk-slots h)`, called at 9, held at `(Parcel k 7 9)` | runs, exit 8: a parcel at a pair outside the rows, its header 9 slots long |

The expected type supplies `h`, and `con-check` then holds the header to it
(H1, H6); no path builds an array whose index differs from its length (H3,
H4), since `buf-new`'s `w` binder makes its length argument the index. What
stays open is `SN8`'s: the pair set (H8), held by `payload-make`, by
`enc-parcel`'s pair re-check (decision 11) and by `enforcement/N54`
(decision 20). H8's header is 9 slots at `h` 9, so the count still equals the
index.

### Prior art

Every pinned onion or mix format holds one fixed geometry and re-pads at each
hop. HORNET pads its forwarding-segment payload to a fixed length kept constant
by dropping trailing bits as each hop prepends its block (`HORNET15:664-668`),
each basic block an FS and a MAC (`:681-683`), and pads header and payload
against size correlation (`:1617-1619`; FD-117). Sphinx embeds at most `r`
identifiers, and its proof notes `r + 1` fit when the last is short
(`SPHINXOAK09:924-929`; FD-53), a slot bound held by convention. Loopix pads
every message to one length (`LOOPIX:431-433`). WireGuard stores no length
field, letting the tag decide legitimacy (`WGWHITEPAPER:734-735`), and writes
three reserved zero bytes after its type byte so the first four read as one
little-endian integer (`:510-512`, `:742-743`), so a nonzero reserved byte reads
as an unknown type. For the decoder, FD-67 (`records/findings.md:2308`) pins
LangSec's rules: recognize the whole input before acting on it
(`LSCHAMPRIMER:18-21`), parse into a structured value at the boundary
(`LSCPDV:177-179`, `:209`), refuse faulty input (`LSCRFC9413:197-198`), and the
parser differential (`LSCALI23:11`). **Owed research, unpinned:** a
measurement of strict reserved-zero checking in a deployed fixed-frame protocol
(WireGuard's receiver, Nym's Sphinx packet reader); queries over
`records/findings.md` for `reserved`, `strict decode`, `canonical encoding`
matched nothing on point. `WGWHITEPAPER` is pinned and its quotes hold, but no
`FD` row reads it; a row for it is owed with that measurement.

## 3. The delta

1. **No parcel type.** Nothing under `lib/` holds a header, a slot or a tag,
   and `Parcel` is absent (§2).
2. **No widths chosen.** The reach model gives ranges for the link id and the
   key material, and its totals omit the end-to-end tag (§2's arithmetic).
3. **No id space.** Nothing names idle, delivery or a pad slot, and `SN9`
   leaves the idle value to this row.
4. **No codec, no maker, no idle parcel.** Nothing encodes or decodes a
   parcel, pads a route to `h` slots, or builds the idle frame.
5. **No golden bytes and no gate.**
6. **Shard 4 unswept**, for this decoder (§The position).

**Verdict:** a real delta, one element wide.

## 4. The shapes

Every shape holds what §2 forces: the parcel's body is `(Payload f n h)` at
the parcel's pair (`SN8` item 1), so a shape holding the whole parcel as its
wire bytes, one `Bytes` with accessors, is excluded before it is listed. The
shapes differ in how the header holds `h` slots.

### Shape A: the header an `(Arr (ParcelSlot f) h)`

- **Form.** Each slot a record `parcel-slot (id (SlotId f)) (key Bytes) (check Bytes)`;
  the header the frozen array whose length index is the pair's `h`.
- **Measured.** The field loads at the parent's index (R1), and an array of 3
  slots in a parcel at `h` 8 is refused (R2). A slot index is `arr-get`'s
  refinement, exactly `SN8`'s item 5 (R3 refuses an unproved index; R4b reads
  with the tree's two-guard form).
- **Costs.** Building the header runs inside a `seal-arr` block. Reading slot 0
  in code generic in `h` takes the two guards (R4, R4b). `SN31`'s layer pass
  works over the header as bytes, so it encodes the slots, transforms, and
  decodes, inside the producer.
- **Forbids.** A header of the wrong slot count at every position, by
  construction: `Arr` has no constructor and the loader pins its operations
  (`buf.chiral:9-10`, `:26-30`), so the count is not a maker's convention.
  The expected type cannot build one either: it supplies `h`, and `con-check`
  holds the header field to it (`kernel.chiral:1457-1466`; H1 to H6).

### Shape B: the header a `(List (ParcelSlot f))`

- **Form.** The same slot record in a list, `h` slots by the maker.
- **Costs.** The count is held by `parcel-make` and re-checked at encode; the
  constructor is open until `enforcement/N54` (`enforcement-arc.md:608`), so a
  parcel of 7 slots at `h` 8 reaches encode and is refused there at run time.
  A slot index is a list walk with no refinement.
- **Forbids.** A wrong count at encode, at run time.

### Shape C: the header one `Bytes` region of `42 × h` bytes

- **Form.** Accessors at a refined slot index read the id, key and check out of
  the region; forwarding shifts bytes; `SN31`'s layer pass is a byte transform
  in place.
- **Costs.** The region's length is a `Bytes` length, which no type carries, so
  the count is a maker's convention as in B, and every read is a `bget` at a
  computed offset, the unrefined read B2 shows answering past the end. The
  slot's fields have no type until an accessor runs.
- **Forbids.** What B forbids.

### Within every shape: the insecure value holds its crypto fields

The key, check and tag fields are in the value, and the insecure maker fills
them with zeros. Requirement 3 puts the seal slot and the per-hop envelope in
the first build (`docs/arcs/shrednet-arc.md:146-149`), and a value that left
them out would carry them only in encode's output. Leaving them out saves
42 h + 16 bytes of zeros per value and makes `SN30` add fields to `ParcelSlot`
and `Parcel` where it should only fill them, a layout change requirement 5
keeps out of the upgrade (`:156`).

## 5. The call

**Chosen: Shape A.** It is the only shape in which the slot count is the type's:
R2 refuses a header of 3 slots at `h` 8 with no maker in the path, and the
carrier is the tree's own sized array, built and gated (`E259`, Phase 61).
B and C hold the count by convention until `N54` and pay it at run time; C
also moves every read onto the unrefined `bget` (B2). A's cost, the layer pass
as an encode, transform and decode, falls inside the producer, which is where
requirement 5 puts the upgrade.

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the header carrier: `(Arr (ParcelSlot f) h)` | RESOLVED | R1, R2, R4b; H1 to H6, no expected type builds a header at another `h` (`lib/typing/kernel.chiral:1457-1466`); `lib/memory/buf.chiral:9-10`, `:37`, `:47` |
| 2 | the link id: 2 B, little-endian, every value 0 to 65535 | RESOLVED | the range at `.planning/REACH-MODEL.md:620`; the reach model's own totals take 2 B (`8 × 34 + 32 = 304`, `:630`); little-endian is the tree's `pack-u16` and `unpack-u16` (`prelude.chiral:103-104`, B1, B3), and WireGuard's header (`WGWHITEPAPER:742-743`) |
| 3 | the id space, `SlotId`: 0 is `slot-idle`, 65535 is `slot-deliver`, 1 to 65534 is `slot-next` with the id refined to that range; a bijection over 16 bits, so every two bytes decode and re-encode exactly | RESOLVED | `SN9`'s constraint (`shrednet-SN9.md:367-370`); the refinement holds the range (R5, R5e). Idle at 0 makes `SN9`'s zero filler (`:312`) the idle frame itself and makes a pad slot read idle: a pad reaches the first slot only on a route that names no delivery, and dropping it is that parcel's correct end, the drop Loopix's flag gives (`LOOPIX:484-485`, via `SN9`) |
| 4 | per-hop key material: 32 B | RESOLVED | the range at `:621`; goal condition 4's post-quantum key (`docs/goals/own-web.md:46`) and the canonical profile most hardened (`records/author-calls.md:605`): a 16 B seed caps the hop key's entropy at 128 bits, which Grover's search halves; `K27`'s draft site table reads a derived key at 256 (`crypto-primitives-K27.md:152`). The 16 B lever's saving is `K47`'s by erasure, `SN36`'s revisit (`docs/arcs/shrednet-arc.md:204`) |
| 5 | the per-hop check: 8 B | RESOLVED | `records/author-calls.md:696` (the duplex at every 8-byte site), `:637`'s application (the per-hop check on a packet), `.planning/REACH-MODEL.md:622`'s 8 B line |
| 6 | the end-to-end tag: 16 B | RESOLVED | `records/author-calls.md:637` and `:696` (the pair at a parcel's payload end to end), `.planning/REACH-MODEL.md:519` |
| 7 | the order: a slot is id, key, check; the parcel is header, payload, tag; a frame is the parcel's pair (decision 9), the parcel, then zero padding. In a frame at its link's pair `(m g)` carrying a parcel at `(n h)`: slot `i` at `4 + 42 i`, the payload at `4 + 42 h`, the tag at `4 + 42 h + n`, the padding from `4 + 42 h + n + 16` to the frame's length `4 + 42 g + m + 16`: **2404 B** at `(2048 8)`, **1380 B** at `(1024 8)`, **402 B** at `(256 3)`, under radio's 500 B MTU. ⚑ *Until SN-16 the frame was the parcel alone, slot `i` at `42 i`, 2400, 1376 and 398 B* | RESOLVED | the row's order (`docs/arcs/shrednet-arc.md:178`); HORNET's basic block, an FS then its MAC (`HORNET15:681-683`); `SN8` decision 11 (`docs/arcs/parts/shrednet-SN8.md:253`) |
| 8 | the insecure form: the maker writes key, check and tag as zeros; decode refuses any nonzero byte in them with its offset, and any nonzero padding byte, by its own arm, since the padding stays zero after `SN30`; encode refuses one too, so a value built by the open constructor never round-trips differently | RESOLVED | the row; requirement 5 (`:156`); `SN8` item 3, never a silent rewrite (`shrednet-SN8.md:304-306`); WireGuard's reserved zeros (`WGWHITEPAPER:742-743`) |
| 9 | one field beside the slots, payload and tag: the parcel's pair, `n` then `h`, each a 2 B little-endian word by `pack-u16`, at offset 0, `pf-pair` at 4 B; the same value at every hop of a route, the route's narrowest row; no length, no form byte, no version, no count. Two words and not a row number, so decode tests the field by `medium-pair?` and the table stays in one place; 2 B each, decision 2's encoding, covering any `n` to 65535. ⚑ *Until SN-16 this read "nothing else on the wire: no length field, no form byte, no version, no count", the pair being the link's alone* | RESOLVED | the author's ruling, `records/author-calls.md:814`, option (b), as `SN8` decision 11 settles it (`shrednet-SN8.md:253`, its ⚑ at `:419-494`); `SN11` fails a field with no line (`docs/arcs/shrednet-arc.md:179`), so the field's line is owed (§⚑ residue); the form is the link's type; WireGuard stores no length (`WGWHITEPAPER:734-735`); Tor's proposal 340 a `length u16` inside a fixed cell (`WPDTORP340:82`, `:86`; FD-94) |
| 10 | `dec-parcel` takes `(w m) (w g)`, the link's pair, and `(w n) (w h)`, the pair it is asked to decode at, and judges in order: the link's pair a row, else `parcel-dec-no-medium`; the input exactly `parcel-length m g` bytes, else `parcel-dec-length`; the field a row, else `parcel-dec-no-medium`, no wider than the link's in either index, else `parcel-dec-wide`, equal to `(n h)`, else `parcel-dec-pair` naming it, so the caller decodes again at that pair; every key, check and tag byte zero, else `parcel-dec-form` at the first offset; the padding zero, else `parcel-dec-pad`; then the slots, and the payload through `payload-make` at `(n h)`, its two refusals mapped to the no-medium and length arms. No byte is read before the length test passes. ⚑ *Until SN-16 it took one pair, the link's, and read no field* | RESOLVED | `shrednet-SN8.md:307-310`; LangSec's full recognition before acting (`LSCHAMPRIMER:18-21`); the order closes the arithmetic and overread classes (§The position) |
| 11 | `enc-parcel` takes the link's pair `(w m) (w g)` and the parcel's `(w n) (w h)`: both rows, else `parcel-enc-no-medium`; `n <= m` and `h <= g`, else `parcel-enc-wide`; then it re-checks the payload's length against `n`, each key, check and tag width, and the zeros, answering `parcel-encoded` with exactly `parcel-length m g` bytes, the field, the parcel and the padding, or a refusal naming the field, never truncating; the slot count needs no check (decision 1) | RESOLVED | `shrednet-SN8.md:252`, `:304-306`, decision 11 (`:253`); the constructors open until `N54` |
| 12 | `parcel-make` takes the route's link ids, `(List (refine I64 (>= 1) (<= 65534)))`, at most `h - 1` of them, appends `slot-deliver`, pads with zero slots to `h`, and writes zero key, check and tag; a longer route is `parcel-route-long`, and a pair outside the rows `parcel-no-medium`, which is why it takes `n` and `h` at `w`. A parcel names at most `h` nodes after its sender, the last the destination; the sender's own first link is its outbox's (`E347`) | RESOLVED | the row's *"padded to constant length"*; HORNET's constant FS payload (`HORNET15:664-668`); R6 measures the refined list; Sphinx's `r + 1` (`SPHINXOAK09:924-929`) is the bound a convention leaves open, and the array holds it |
| 13 | `parcel-idle` at `(w n) (w h)`: the all-zero parcel at the pair, its payload `n` zero bytes through `payload-make`; the idle frame on a link is `enc-parcel` of it at the link's pair, so its field names that pair and the rest is zero | RESOLVED | `SN9` decision 9 (`shrednet-SN9.md:312`); `SN8` item 6 |
| 14 | the blinding element is no field of this frame | DEFERRED(`shrednet/SN31`) | the row lists none and requirement 3 names the seal slot and the per-hop envelope (`docs/arcs/shrednet-arc.md:146-149`); at 32 B classical it contradicts goal condition 4, at ~1.1 KB it takes radio out of one frame (`.planning/REACH-MODEL.md:638-640`), and the ceremonial row carries none (`:633`). `SN31` owns *"the header's asymmetric element where a route needs one"* (`docs/arcs/shrednet-arc.md:199`), and `K32`, which sets the element, is live only if open stranger relays hold against paired relays' *"symmetric hop keys and no KEM on any route"* (`docs/arcs/crypto-primitives-arc.md:233`, `K43`, research `KS1`; `records/author-calls.md:627` reads toward the paired side). Every stranger-admitting design pays the element and the paired ones set hop keys out of band (FD-117). **A true dependency, not a stand-in:** whether any route carries the element, and at what width, is `K32`'s and open; the frame built here is complete for a route with symmetric hop keys, the only kind whose header fits radio under goal condition 4, and nothing is built in the element's place. **The cost, named:** a route kind that carries one has a longer header, so one medium would carry two lengths unless both pad to the longer; that is `SN31`'s and `SN36`'s to settle, and this element builds nothing in the element's place |
| 15 | the codec is typed at `parcel-crypto-form`, never generic in the form: its bodies are the form's (zeros now, seals after `SN30`) and an erased index cannot be cased | RESOLVED | `E341`'s producer constant (`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:37-40`; `shrednet-SN1.md:177-179`); a holder names the constant (V3, `shrednet-SN1.md:88`) |
| 16 | the widths are stated once: `ParcelField`, a closed sum `pf-link-id`, `pf-key`, `pf-check`, `pf-payload`, `pf-tag`, `pf-pair` (decision 9), and `parcel-field-width` total over it, the payload arm answering `n`; `enc-parcel`, `dec-parcel` and `parcel-length` read it, and `SN11` compares each arm with its line | RESOLVED for the declaration; the comparison DEFERRED(`shrednet/SN11`) | requirement 3 (`:146-149`); a new field is one arm the compiler makes every reader face |
| 17 | the end-to-end tag's budget line: `.planning/REACH-MODEL.md:625` carries it at 16 B, added 2026-11-19 on the payload's line so no cited line moved, so `SN11` compares `pf-tag` against a line and does not fail it as a field with none | RESOLVED | `records/author-calls.md:637` (decision 6); `docs/arcs/shrednet-arc.md:179` |
| 18 | reading the first slot, the audience views, forwarding and re-padding | DEFERRED(`shrednet/SN12`), DEFERRED(`shrednet/SN19`) | `docs/arcs/shrednet-arc.md:180`, `:187`; each reads slot 0 by the two-guard form (R4b), or by a refinement `h ≥ 1` if its own design measures one. Once `N54` keeps the constructors in this module, a reader elsewhere cannot case a `ParcelSlot` open, so the slot's id reaches it through a def this module exports, which that design names |
| 19 | the replay cache | DEFERRED(`shrednet/SN19`) | `:187` |
| 20 | `Parcel`, `ParcelSlot` and `SlotId` built by their constructors from outside the module | DEFERRED(`enforcement/N54`) | the hold `E341` and `E351` wait on; until then encode re-checks (decision 11), `SlotId`'s range is the refinement's (R5), and the slot count the array's (R2, H1 to H6). The pair set stays open as `SN8` left it: H8 builds a parcel at `(7 9)` through the constructor, and encode's pair test refuses it |
| 21 | names: §2's list, `parcel-crypto-form` as `SN1` sketched it; no layout type, since `ParcelField` and `parcel-length` carry what `SN41`'s `ParcelLayout` would | RESOLVED | §2's grep; `shrednet-SN41.md:235`, `:255`, `:257`, `:270` |
| 22 | the check and tag fields are `Bytes`, holding zero filler and no tag: `E212`'s label-indexed tag type, which keeps an 8 B tag from a 16 B site, is unbuilt, and the insecure form computes no tag to type. Their widths are held by `parcel-field-width` and encode's re-check (decision 11). `SN30`, which seals, gives the two fields `E212`'s type when both are built; it runs after `N54` (`SN44` waits on `N54` and precedes `SN30`), so the retyping stays inside this module | RESOLVED | `records/author-calls.md:637` (the length carried in the type), `E212` at ledger rung `design`; `docs/arcs/shrednet-arc.md:212`; `shrednet-SN41.md:257` (no second `Tag`) |

**The face**, in `lib/protocol/shrednet/parcel.chiral`, importing
`memory/buf` and `E351`'s `payload`:

```
(def parcel-crypto-form CryptoForm insecure)
(data SlotId ((f CryptoForm))
  (slot-idle) (slot-deliver) (slot-next (id (refine I64 (>= 1) (<= 65534)))))
(data ParcelSlot ((f CryptoForm)) (parcel-slot (id (SlotId f)) (key Bytes) (check Bytes)))
(data Parcel ((f CryptoForm) (n I64) (h I64))
  (parcel (slots (Arr (ParcelSlot f) h)) (body (Payload f n h)) (tag Bytes)))
(data ParcelField ((f CryptoForm)) (pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag) (pf-pair))
(data ParcelMade ((f CryptoForm) (n I64) (h I64))
  (parcel-made (p (Parcel f n h))) (parcel-route-long (len I64)) (parcel-no-medium))
(data ParcelDecoded ((f CryptoForm) (n I64) (h I64))
  (parcel-decoded (p (Parcel f n h))) (parcel-dec-wide) (parcel-dec-pair (n I64) (h I64)) (parcel-dec-pad (at I64))
  (parcel-dec-no-medium) (parcel-dec-length (len I64)) (parcel-dec-form (at I64)))
(data ParcelEncoded ((f CryptoForm))
  (parcel-encoded (bytes Bytes))
  (parcel-enc-no-medium) (parcel-enc-wide) (parcel-enc-width (field (ParcelField f)) (len I64)) (parcel-enc-form (at I64)))
(def parcel-field-width (-> (0 f CryptoForm) I64 (ParcelField f) I64) …)  ; 2, 32, 8, n, 16, 4
(def parcel-length (-> I64 I64 I64) …)                                       ; 4 + 42 h + n + 16, a frame at (n h)
(def parcel-make (-> (w n I64) (w h I64) (List (refine I64 (>= 1) (<= 65534)))
                     (Payload parcel-crypto-form n h) (ParcelMade parcel-crypto-form n h)) …)
(def parcel-idle (-> (w n I64) (w h I64) (ParcelMade parcel-crypto-form n h)) …)
(def enc-parcel (-> (w m I64) (w g I64) (w n I64) (w h I64) (Parcel parcel-crypto-form n h) (ParcelEncoded parcel-crypto-form)) …)
(def dec-parcel (-> (w m I64) (w g I64) (w n I64) (w h I64) Bytes (ParcelDecoded parcel-crypto-form n h)) …)
```

**Round trip, stated.** RT1: for every parcel `enc-parcel` accepts at `(m g n h)`,
`dec-parcel` at `(m g n h)` answers `parcel-decoded` of a parcel equal to it field by field.
RT2: for every input `dec-parcel` accepts, `enc-parcel` of its parcel at the same pairs answers
exactly those bytes. Totality: `dec-parcel` answers one arm for every input of
every length, at every pair, and reads no byte at or past the input's length.

**Golden bytes.** Nine committed files under the element's sample directory, three
per row, written from decision 7's offset table and not by the codec under
test: the idle frame, the field then zero bytes; a routed parcel over the link ids `[1, 258]`
in a frame at its own pair: the field, slot 0 `01 00` then 40 zero bytes, slot 1 `02 01` then 40
zero bytes, slot 2 `FF FF` then 40 zero bytes, every further slot zero, the
payload byte `i` equal to `i mod 251`, the tag 16 zero bytes; and the routed parcels at `(1024 8)` and `(256 3)` inside `(2048 8)`,
and at `(256 3)` inside `(1024 8)`, padded. 258 is chosen so a byte-order swap changes the file.

**The gate**, native: the judge `prog/gate-parcel.chiral`, entry
`gate-parcel-main`, built by `tools/test/judge.sh`'s `judge_build` and run by the
front end `tools/test/parcel.sh`, on `E351`'s pattern
(`shrednet-SN8.md:274-279`). Rows:

- **G1 to G3** per row, `enc-parcel` of `parcel-idle` and of the routed parcel
  equals its golden file byte for byte; **G4** each golden file decoded and
  re-encoded is byte-equal (RT2). The narrower frames, the field's and padding's rows and their mutants are E354's SPEC §7.
- **T1** RT1 at each row over the idle parcel, the routed parcel, an empty
  route (delivery in slot 0) and a route of `h - 1` links.
- **D1** inputs of `L - 1`, `L + 1` and 0 bytes: `parcel-dec-length`.
- **D2** the pairs `(7 7)` and `(2048 3)`, and `(2^40, 8)` on a 0-byte input:
  `parcel-dec-no-medium`, with no allocation sized by the pair.
- **D3** one nonzero byte in slot 0's key, in slot `h - 1`'s check, in the tag:
  `parcel-dec-form` at that offset.
- **D4** all 65536 id values decoded and re-encoded exactly; 0 idle, 65535
  delivery, 1, 258 and 65534 `slot-next`.
- **M1 to M3** `parcel-make`: `h - 1` links made; `h` links `parcel-route-long`;
  the pair `(7 7)` `parcel-no-medium`.
- **E1** `enc-parcel` over values built by the open constructors: a 31 B key
  (`parcel-enc-width pf-key`), a 255 B payload at `(256 3)`
  (`pf-payload`), a nonzero tag byte (`parcel-enc-form`), a payload at `(7 7)`
  (`parcel-enc-no-medium`).
- **Load rows:** L1 a `(256 3)` parcel at a `(2048 8)` seat, mismatch; L2 a
  header of 3 slots at `h` 8, at a seat and built by a def generic in `h`,
  mismatch (R2, H1); L3 `(slot-next 0)` and
  `(slot-next 65535)`, refused (R5); L4 `arr-get` at an unproved slot index,
  refused (R3).
- **Run mutants:** K1 decode without the length test (D1's 0-byte row decodes
  as no length refusal, the field read past the input, B2); K2 the zero test
  removed (D3 red); K3 the id's bytes swapped (G1 to G3's routed rows red); K4
  idle moved to 1 (G1's idle row and D4 red); K5 the length test as `>=` (D1's
  `L + 1` red); K6 encode without the width re-check (E1 red).

### What the call fixes for `SN7`, `SN11`, `SN12`, `SN19` and `SN30`

1. `SN7`: the bus's `(Pool n)` holds frames of 2404 B at `(2048 8)`, and a
   tether link reads and writes 1380 B frames. The medium arm decodes at its
   own pair as the link's, and at the pair the field names on `parcel-dec-pair`.
2. `SN11`: the widths are `parcel-field-width`'s arms; the tag's line is
   `.planning/REACH-MODEL.md:625` (decision 17).
3. `SN12` and `SN19`: the first slot is read through `arr-get` by the two-guard
   form; a pad and an idle frame both read `slot-idle` and drop; forwarding
   shifts the array by one slot and appends a zero slot, keeping `h`.
4. `SN30`: the key, check and tag fields and every consumer's case over them
   stay; `parcel-make`, `parcel-idle`, `enc-parcel`, `dec-parcel` and
   `parcel-crypto-form` change in this module. The idle frame gains a valid
   check (`shrednet-SN9.md:369-370`). The keys `parcel-make` then needs reach it
   through its route argument, which `SN30` and `SN34` shape.

## The position: Shard 4, the parser and decoder, swept for `dec-parcel`

The input is a byte string from a neighbour on a link: untrusted, fixed in
length by the link's pair, and read by one decoder. Shard 4's eight classes
(`docs/banks/attack-position.md:107-108`) come first, then the classes a
binary fixed-layout decoder draws beyond them. Each CWE number is cited into
`CVCWECSV` (`.planning/sources/CVCWECSV.txt`, pinned 2026-10-03). Today's
state is the same for every row, `lib/protocol/shrednet/` does not exist, so
the column is omitted.

| class | CWE (`CVCWECSV`) | held by, in this design |
|---|---|---|
| input not validated before use | 20 (`:12`) | construction: `dec-parcel` is the one way from `Bytes` to a `Parcel`, and every byte, the field and padding included, is judged before the value exists (decision 10); gate D1 to D6 |
| syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | construction: the language is every string of exactly `L` bytes with zero crypto fields, no delimiters, no optional parts; anything else is a named refusal arm, never a trap (errors as values); gate D1, D3 |
| fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | construction: one field, the parcel's pair, on which only the parcel's end and the padding's start depend; it is admitted only as a row no wider than the link's (decision 10, gate D5). Route consistency, a delivery followed by links, is no judgment the secure decoder could make over later slots, so it stays a reader's: a pad at slot 0 reads idle and drops (decision 3, `SN19`) |
| validated before canonicalized | 180 (`:156`) | construction: no canonicalization step exists. Each field has one encoding (decision 3's bijection, decision 8's zeros, decision 9's two words) and the padding is zero, so RT2 holds and two byte strings never decode to one parcel on one link; gate G4, D4, D6, mutants K2, K14 |
| untrusted data deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | construction: no byte selects a type or a constructor beyond `SlotId`'s three arms; the parcel's type is fixed by the link's pair and the module's form |
| uncontrolled recursion | 674 (`:575`) | construction: no nesting; the slot walk is bounded by `h`, which is 8 or 3 after the row test |
| data amplification | 409 (`:354`) | construction: no compression and no expansion; the value holds the input's bytes and nothing more. Compression is `K48`'s, inside the seal (`SN36`) |
| recursive entity expansion | 776 (`:628`) | construction: no references or entities in the format |
| read past the input | 125 (`:108`), 126 (`:109`), 805 (`:653`) | gate: `bget` and `unpack-u16` answer past the end with no trap (B2; `docs/definitions/bug-classes.md:54`), so the order in decision 10 carries it: the exact length is tested before any read, the field included, and every offset is below `parcel-length m g`. Rows D1, mutant K1 (an unchecked short input reads its field past the end). The trap that would make the order a second line is `bug-classes.md:54`'s owner's |
| a length field inconsistent with the data | 130 (`:113`) | construction: the one field names a pair, never a length, admitted only as a row fitting inside the link's pair; the frame's length is the link's and the rest must be zero (decisions 9, 10; gate D5, D6). The content length inside the payload is `SN17`'s and `SN47`'s, which inherit this row |
| a quantity or count read from the input | 1284 (`:872`) | construction: the link's `m` and `g` come from the link at `w`; the parcel's `n` and `h` are read from the field and size nothing until they are a row no wider than the link's (decision 10, gate D5) |
| an index or offset read from the input | 1285 (`:873`) | type: the slot-0 id indexes the hop's links and is refined to 1 to 65534 (R5); the lookup and an unknown id are `SN19`'s. A slot index in code is `arr-get`'s refinement (R3). The field sets where the padding starts, among at most three offsets (gate D6) |
| offset arithmetic overflow | 190 (`:165`) | construction by order: the link's pair and then the field are tested rows before `parcel-length` is computed, so no offset exceeds 2404; gate D2 at `(2^40, 8)`, D5 |
| wrong byte order | 198 (`:173`) | gate: little-endian by decision 2, fixed by the golden files with the asymmetric id 258; mutant K3 |
| trailing data accepted with the frame | 349 (`:307`) | construction: length equality, never a minimum, and the padding inside the frame zero; gate D1 at `L + 1`, D6, mutants K5, K14 |
| two readers of one frame disagree | 436 (`:376`), 115 (`:98`) | construction: one decoder; the narrower pair reaches a caller as its `parcel-dec-pair` arm, never from a second reader of the field; the views, forwarding and the outbox read the decoded `Parcel` and never the bytes (decision 18). The accepted set is finite, so the agreement LangSec asks of two parsers (`LSCALI23:11`) is decidable by enumeration had a second existed |
| authenticity not verified | 345 (`:303`), 347 (`:305`) | limit, carried in the type: the `insecure` form verifies nothing, and requirement 5's seat fixture refuses an insecure parcel where `secure` is named (`shrednet/SN44`, `docs/arcs/shrednet-arc.md:212`); `SN30` fills the checks |
| a frame read at a weaker form than written | 757 (`:610`) | construction: the form is the link's type and never a byte (decision 9); the insecure decoder refuses a nonzero check or tag (decision 8), so a sealed frame never reads as an insecure one, and `SN30`'s decoder fails a zero tag; gate D3 |
| a replayed frame accepted | 294 (`:254`) | limit until `SN19`'s replay cache (decision 19); in the insecure form the cache keys a readable slot |
| decode cost driven by the sender | 400 (`:345`) | construction: decode is linear in a length fixed by the link's pair, at most 2404 B, with no allocation chosen by content beyond a row the field names, and a narrower frame costs one more call; the rate of frames is `SN7`'s read budget per link per wake (`shrednet-SN9.md` §What the call fixes for `SN7`, item 5) |
| an idle, pad or delivery slot read as a link | 843 (`:678`) | type: `SlotId`'s three arms; a parcel at one pair cannot sit at another's seat (L1, R2), and the decoder refuses to read one at a pair other than its field's (gate D5, mutant K13) |
| a decode branch timed to reveal content | 208 (`:182`) | limit: the insecure decode exits at the first nonzero byte, and the insecure form holds no secret; the secure tag comparison in constant time is `SN30`'s, inside `K58`'s `aead-open` |
| a malformed frame crashing the reader | 617 (`:529`), 248 (`:216`) | construction: `dec-parcel` is total, an arm per refusal; the totality row of the gate feeds every length from 0 to `L + 1` |

**For the register.** A grep of `docs/definitions/bug-classes.md` for each
CWE number and its name finds no row for three classes: a parser differential
between two readers of one format (436), a frame read at a weaker form than it
was written (757), and trailing data accepted with a fixed frame (349). The
bank's Shard 4 can take this table as its sweep, with the decoder named; the
bank is the orchestrating session's to write.

## 6. The mint packet

- **Elements:** one. The id space, the widths, the maker, the idle parcel and
  the two directions of the codec hold each other: decode's refusals are
  encode's, the idle id is the pad, and every reader takes its widths from
  `parcel-field-width`.
- **Band:** `UNASSIGNED`. The arc holds no band, and the allocator takes the
  next free number ([[decisions/decision-lane-split]]).
- **Build order:** after `E341` (the directory and the kind), `E342` (the name
  check reads the new names) and `E351` (`payload.chiral`). `E259` is built.
- **Catalog row:**
  `| E<NN> | **The parcel codec: every parcel is header, payload and tag at its medium's fixed length, encoded and decoded by one pair of total functions, with the insecure form's crypto fields zero on both sides.** lib/protocol/shrednet/parcel.chiral, CryptoForm first per E341: Parcel at (n I64) (h I64), its header an (Arr (ParcelSlot f) h) so the slot count is the type's, each slot a 2 B little-endian link id, 32 B of per-hop key material and an 8 B per-hop check, its body E351's (Payload f n h), a 16 B end-to-end tag; 2400 B at (2048 8), 1376 B at (1024 8), 398 B at (256 3); SlotId a bijection over 16 bits, 0 idle and pad, 65535 delivery, 1 to 65534 a link refined to that range; ParcelField and parcel-field-width the one statement of each width, read by the codec, parcel-length and shrednet/SN11; parcel-make padding a route of at most h - 1 links and its delivery slot to h; parcel-idle the all-zero parcel; enc-parcel and dec-parcel at parcel-crypto-form, dec-parcel taking the pair from the link and judging the row, the exact length, then the zeros before reading a slot, making its payload through payload-make, refusing as values. The blinding element is shrednet/SN31's; the replay cache and the slot views are shrednet/SN19's and SN12's | primitive | FD-117, FD-53: HORNET's fixed-length FS payload of FS and MAC blocks re-padded per hop (HORNET15:664-668, :681-683) and its padded header and payload (:1617-1619); Sphinx's identifier bound with r + 1 embeddable (SPHINXOAK09:924-929); Loopix's equal lengths (LOOPIX:431-433); WireGuard's reserved zeros read as one little-endian integer and no length field (WGWHITEPAPER:510-512, :734-743); FD-67's LangSec rules (LSCHAMPRIMER:18-21, LSCPDV:177-179, LSCRFC9413:197-198, LSCALI23:11); strict reserved-zero checking in deployed receivers, owed | PAPER | requirement 3 of the shrednet arc: every parcel the fixed length of its medium with the seal slot and the per-hop envelope present in the first build; widths from records/author-calls.md:637 and :696 and the wire bank's Shard 6 (docs/banks/wire.md:245-254), the key at 32 B by own-web condition 4; Shard 4 of the attack-position bank swept for this decoder in shrednet/SN10, three classes for the register | SH |`
- **Ledger row:**
  `| E<NN> | parcel | design | the parcel codec: SlotId, ParcelSlot, Parcel (header an Arr of h slots), ParcelField, parcel-field-width, parcel-length, parcel-make, parcel-idle, enc-parcel, dec-parcel and parcel-crypto-form in lib/protocol/shrednet/parcel.chiral; six golden files, two per medium; the judge prog/gate-parcel.chiral and front end tools/test/parcel.sh; rows G1 to G4, T1, D1 to D4, M1 to M3, E1, L1 to L4; run mutants K1 to K6 | shrednet/SN10, E341, E342, E351, E259, enforcement/N54, shrednet/SN7, shrednet/SN11, shrednet/SN12, shrednet/SN19, shrednet/SN30, shrednet/SN31 | SH |`
- **Size:** about fifteen files and 750 lines, on `E351`'s gate pattern and
  P10's and R1's measured faces. `lib/protocol/shrednet/parcel.chiral`, about
  200 lines: the face above is 30, and the codec's loops over `h` slots, the
  `seal-arr` and `seal-bytes` blocks and the two-guard reads make the rest. The
  judge, about 300, and the front end, about 50. About twelve fixtures of 10
  to 20 lines, and six golden files (2400, 1376 and 398 B, twice). One phase
  line in `tools/test/run-tests.sh`, its number taken when the SPEC lands. No
  compiler generation: no file the compiler imports changes. Each `bslice`
  the codec adds carries a bounds verdict for Phase 116
  (`records/bounds-census.md:3-11`), or the SPEC copies through a `Bbuf` loop
  and adds none.
- **Opened rows:** none. The tag's budget line (decision 17) landed at
  `.planning/REACH-MODEL.md:625` on 2026-11-19.
- **Next step:** the mint (`pack.py shrednet/SN10 --mint`), held for the
  orchestrating session.

## 7. Design audit, 2026-11-19

**PASS** after FIX. No author-tier FLAG. Not minted, by the dispatch.

- **Citation truth.** FIX: the header said the roster row reads `open`; it
  reads `designed`. FIX: `.planning/REACH-MODEL.md:625` now carries the
  end-to-end tag at 16 B, so decision 17 is RESOLVED against a line, §2's
  arithmetic row says the tag is out of the totals and has its own line, and
  the return's clerical line is gone. FIX: `SPHINXOAK09:922-925` to `:924-929`,
  where the `r + 1` note sits; `WGWHITEPAPER:735-736` to `:734-735`. FIX: §2
  cites the wire bank's Shard 6 (`docs/banks/wire.md:245-254`) beside the reach
  model, and the catalog row cites the bank in its place, as `SN8`'s audit did.
  Every other citation was read in place and holds, the 31 CWE line numbers
  into `CVCWECSV` among them.
- **Widths.** Each holds against its authority. Link id 2 B: the top of
  `:620`'s range and the width the reach model's own totals take. Key 32 B:
  the top of `:621`, forced by goal condition 4 (`own-web.md:46`) and the
  canonical-most-hardened rule (`records/author-calls.md:605`). Check 8 B:
  `:637`'s application names the per-hop check on a packet at 8 B, and `:696`
  puts every 8-byte site on the duplex, so no shortened Poly1305 tag. Tag 16 B:
  `:637` and `:696`, the pair at a parcel's payload. FIX, decision 22: the
  check and tag are `Bytes`, since `E212`'s label-indexed tag is unbuilt and the
  insecure form computes no tag; `SN30` retypes them after `N54`, inside the
  module.
- **Decode.** Total, and judges row, then exact length, then the zero fields,
  before reading a slot; no byte is read before the length test (decision 10,
  gate D1 to D4, mutants K1 and K5). Every two id bytes decode, so the id read
  cannot fail.
- **The id space.** 0 idle and pad, 65535 delivery, links 1 to 65534: the idle
  id is distinct from every link id and the delivery value, as `E347`'s design
  asks (`shrednet-SN9.md:367-370`).
- **The header's index.** The draft never named `con-with-targs`. The audit's
  probes H0 to H8 try every position `SN8`'s audit used against the payload:
  the expected type supplies `h` and `con-check` holds the header to it, no
  path builds an array whose index differs from its length, and with no
  expected type the constructor refuses to infer. The pair set stays `SN8`'s
  open set (H8), held by encode and `N54`. FIX: §2 row, the probe table, Shape
  A's forbids, decisions 1 and 20, gate row L2.
- **Phantom feature.** None. No parcel type, id space or codec exists, and the
  names are free at every definition site (re-grepped).
- **Shape honesty.** Three distinct carriers. FIX: the within-every-shape
  paragraph rested on consumers casing a slot open at `SN30`, but `SN30` runs
  after `N54`, when none can; its basis is now requirement 3 and requirement
  5's fill-only upgrade.
- **Decision discipline.** FIX, decision 14: the blinding element's deferral is
  a true dependency and not a stand-in. `K32` is live only if open stranger
  relays hold against paired relays (`crypto-primitives-arc.md:233`, `K43`),
  `:627` reads toward the paired side, and FD-117 finds the paired designs set
  hop keys out of band; the frame is complete for symmetric hop keys, the only
  kind that fits radio under condition 4, and nothing is built in the
  element's place. FIX: `parcel-make` takes `n` at `w`, since it answers
  `parcel-no-medium` and an erased `n` cannot be tested. FIX, decision 18:
  after `N54` a reader elsewhere takes the slot id through a def this module
  exports.
- **Position sweep.** Shard 4's eight classes and fifteen more, 23 rows, each
  answered by construction, type, gate or a named limit (`SN19`'s replay
  cache, `SN30`'s checks and constant-time compare).
- **Mint packet.** Band `UNASSIGNED`, correct. One element; the split reason
  holds. Every `E#` named is minted (`E259`, `E341`, `E342`, `E347`, `E351`).
- **Prior art.** FD-53, FD-67 and FD-117 as cited. Strict reserved-zero
  checking in a deployed receiver stays owed, and `WGWHITEPAPER` has no `FD`
  row.

## ⚑ Ruling (b), 2026-11-22: the frame's pair field

⚑ Decision 9 read *"nothing else on the wire: no length field, no form byte,
no version, no count"*, so a frame was the parcel alone at its link's pair,
2400, 1376 and 398 B, and decode took its pair from the link. The author ruled
(b) at `records/author-calls.md:814`: a route runs at its narrowest medium's
parcel size, padded inside wider frames. `SN8`'s revisit settled the shape
(`records/shrednet.md` SN-13; `docs/arcs/parts/shrednet-SN8.md` decision 11 at
`:253`, its residue for this row at `:419-494`): no hop re-makes the payload;
a wider link carries the parcel padded inside a frame of its own length; the
frame holds a field naming the parcel's pair, the same value at every hop,
which decode admits only as a row fitting inside the link's pair. Decisions
7 to 11, 13 and 16, the title, §2's `SN8` row, the face, the round trip, the
golden bytes, gate row G4's note and mutant K1's reading, item 1 for `SN7`
and twelve rows of §The position follow, each in place with line counts held;
this section is appended (`records/shrednet.md` SN-16). Shape A, the widths of
a slot and the tag, the id space, `parcel-make` and `parcel-idle` hold.

**The field.** At offset 0, `n` then `h`, two 2 B little-endian words by
`pack-u16`, decision 2's encoding: 4 B, `pf-pair` in `ParcelField`. Both
indices, so decode tests the field by `medium-pair?` and makes its payload
through `payload-make`, the table staying in one place, as `SN8` asked. 2 B for
`h` where 1 B would hold it: one encoding for every integer on the wire, no
second writer, and any later row with `n` up to 65535 fits. A 1-byte row
number was refused with `SN8`'s reason, and a 3 B field for one byte's saving.
A frame at its link's pair `(m g)` is `parcel-length m g`, `4 + 42 g + m + 16`
bytes: 2404, 1380 and 402 B, radio still under its 500 B MTU. The parcel sits
at `[4, parcel-length n h)` and the padding after it is zero; on a route of
one width the padding is empty.

**Decode, one reader.** `dec-parcel` takes the link's pair and the pair it is
asked for, and answers `parcel-dec-pair` naming the field when the two differ;
the caller decodes again at that pair, passed at `w`, and holds a parcel typed
at it. Measured: the second call loads and runs with the pair read at run
time (E354 SPEC §7, probe `pcf-redo`), and every golden frame decodes and
re-encodes byte-equal. A separate reader of the field was refused: it would be
a second parser of the frame (CWE 436), where the arm keeps one. A result
holding a parcel at a pair it carries in a field would need a constructor
whose field types name an earlier field, and the loader refuses one (probe
Q1, `(any-pl (n I64) (p (Payload f n 8)))`: `load: data-group: unknown name n`). A forged field costs the reader at most one more call, each linear
in the link's frame.

**What the measurement fixed.** On `bin/chirality-bin` `7aa1941e` at
`5075377b`, over a scratch overlay, every text row and all nine golden files,
under the base text and seventeen module mutants: the readings and red sets
are E354 SPEC §4 and §7. The amended module keeps Step 1's 270 lines and every
line other files cite in it.

**The position, re-swept for the field.** Twelve rows of §The position now
carry it (20, 1288, 180, 125, 130, 1284, 1285, 190, 349, 436, 400, 843). Two
classes are new to this decoder, added to the bank's table at its end
(`docs/banks/attack-position.md`, "Shard 4, the parcel decoder, continued"):

| class | CWE (`CVCWECSV`) | held by, in this design |
|---|---|---|
| padding filled from memory not cleared, leaking it onto the link | 212 (`:186`), 226 (`:196`) | construction: encode writes the padding from `parcel-zeros`, fresh zero bytes, and the golden files fix it; decode refuses nonzero padding from a peer (gate G5, D6; mutants K17, K14). FD-78's stale-data class (`records/findings.md:3223`) |
| the padding or the field used as a storage channel along a route | 515 (`:441`) | construction: the padding must be zero and the field a row no wider than the link's, at most three values; each hop writes the field from the parcel's type, so it is the same at every hop (gate D5, D6; mutants K11, K12, K14, K15). Limit, ruled: the field tells every hop the route's narrowest row (`records/author-calls.md:814`, `SN18` §The position) |

Authenticity (345) gains a case the limit already names: in the insecure
form a link can rewrite the field to a narrower row and zero what follows,
cutting the parcel. `SN30`'s per-hop check must cover the field, and its tag
the payload's bytes at the parcel's pair.

**Prior art.** Tor's proposal 340 puts a `length u16` before
`data u8[length]` inside a cell whose body is exactly 493 bytes, and
receivers destroy the circuit on an invalid length (`WPDTORP340:71`, `:82`,
`:86`, `:120-122`; FD-94, `records/findings.md:3600`): a fixed cell carrying
shorter content with a field naming it. Tor's cell is one size network-wide
and its field a free length; here the frame is the link's and the field one of
the rows. Queries of `records/findings.md` for `etherleak`, `RELAY_EARLY` and
`8201` matched nothing; RFC 8201 stays owed, `SN18`'s residue 7.

**Residue for `SN7` (`E357`).** Every `enc-parcel` and `dec-parcel` call takes
the link's pair first; the stored idle frame names the arm's pair;
`node-link-hear` decodes at the arm's pair and again at the pair
`parcel-dec-pair` names, and then holds a parcel at a pair read at run time,
which `Heard`'s arms at literal pairs cannot hold without a re-make: how the
heard queue and the outbox hold every fitting row is that revisit's, beside
`SN8`'s residue. `node-link-tail` cuts frames of 2404 and 1380 B. The bus's
`(Pool 79200)`, 33 slots of 2400 B (`docs/arcs/parts/shrednet-SN7.md:381`),
becomes 33 slots of 2404 B, 79,332 B, wherever it is named.

**Residue for `SN12` (`E358`).** `enc-onward` takes the link's pair and
frames the onward as `enc-parcel` does; its mutant M6's needle, its
fixtures' calls and lengths, and its needle count over `parcel.chiral`
(eighteen now) move with it. Whether `onward-make` stays once no hop re-makes
is that revisit's, with `SN7`'s.

**Residue for the session.** `SN11` (`E355`) meets `pf-pair` and the new
lengths (`docs/arcs/parts/shrednet-SN11.md:53`, `:214`, `:320-322`;
`docs/banks/wire.md:845-847`), and fails a field with no budget line, so
`.planning/REACH-MODEL.md` takes the pair field's line at 4 B, appended as the
tag's was (decision 17). The catalog row (`docs/elements/catalog.md:785`) and
the ledger row (`docs/elements/ledger.md:607`) carry 2400, 1376 and 398 B and
six golden files. `SN9` decision 9 (`docs/arcs/parts/shrednet-SN9.md:312`)
reads the idle frame as a reserved id and zero filler; the field now precedes
them. Neither amendment has been read by a `pipeline-audit`.
