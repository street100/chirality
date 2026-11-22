---
row: shrednet/SN16
arc: shrednet
title: the insecure mark: the record `alg`, `digest`, `size`, `chunk` of `.planning/REACH-MODEL.md:62-90`, `alg` a closed sum whose one arm today is `fnv1a-64` over `lib/protocol/apc.chiral:126-130`, the record indexed `insecure`; `give M bytes` is checked by recomputing the digest and comparing `size`; `chunk` is `whole` only. The boundary with `E217` is `SN39`. **Ruled 2026-11-22** (`records/author-calls.md:793`, option (a)): a party is the mark of its key and a socket is the mark of (party, service), so this row also builds `SN23`'s identity slot as the party mark, whose `insecure` key is self-asserted bytes the party chooses, and `.planning/REACH-MODEL.md`'s `Seal` as a party's address retires (the seal stays `E258`'s)
kind: primitive
origin: bind
req: 4, 5
status: draft
updated: 2026-11-22
---

# shrednet/SN16: the insecure mark, with the party and socket kinds over it

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** one shrednet module holds the mark record `(Mark l)`, its four
  fields `alg`, `digest`, `size` and `chunk` (`.planning/REACH-MODEL.md:62-72`),
  in the shape `shrednet/SN39` settled (`docs/arcs/parts/shrednet-SN39.md`,
  Shape D with K1, `:238-250`): `alg` a closed sum whose one arm is `fnv1a-64`,
  the digest 24 B (FNV-1a-64's 8 B, then 16 zero bytes), `chunk` whole only,
  the record indexed by `E341`'s `CryptoForm` at a constant whose body is
  `insecure`. A value's mark is made from its bytes; `give M bytes` is checked
  by comparing `size` and recomputing the digest. Under the ruling at
  `records/author-calls.md:793` (a), `(Party l)` is one field over `(Mark l)`,
  the mark of the party's key, whose insecure form is bytes the party chooses;
  `(Socket l)` is one field over `(Mark l)`, the mark of (party, service).
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], *"Reach by identity,
  under rules. A party is reached by its identity through hops and by no global
  name"* (`docs/arcs/shrednet-arc.md:151-155`): the party's identity is its
  mark, and a value is reached by its mark. Requirement 5, *"Insecure says so in
  its type, and the upgrade changes only the index"* (`:156-159`): `SN32`
  upgrades this record in place, so its consumers must not see the arm change.
- **Goal:** [[goals/own-web]], condition 3. The insecure-now table's mark row
  (`docs/goals/own-web.md:159`) and identity row (`:162`).

## 2. What the tree holds

Measured 2026-11-22 at `e9a87790`, reading, with two probes.

- **Bank:** [[banks/wire]]. The mark is a shard of the wire: §1 lists `Mark`
  absent (`docs/banks/wire.md:94-97`), cross-cut C7 takes `block-id` as the
  shape's precedent and rejects its width (`:524-528`), and Shard 6 prices the
  digest at 32 B (`:841`), which `records/author-calls.md:638`'s 24 B ruling
  overtook (`SN39` residue 8, `docs/arcs/parts/shrednet-SN39.md:350-351`). No
  bank holds the mark itself. `SN39` records it owed and shrednet's to open
  (`:352-354`); this run's write scope is this file, so the bank is reported
  and not built. [[banks/attack-position]] Shard 4 holds the parse and the
  check, swept below; Shard 11's lookup is `SN17`'s and `SN20`'s.

| what exists | where | rung | reached by |
|---|---|---|---|
| the four fields and their readers: `alg` the verifier, `digest` after the parcel lands, `size` the receiver before it accepts anything, `chunk` the asker's own router | `.planning/REACH-MODEL.md:62-72` | DESIGNED | `SN17`, `SN18` |
| a mark carries no location, party, time, name, transport or path; the four fields are what an asker holds, and the wire form is separate | `.planning/REACH-MODEL.md:84-90` | DESIGNED | `SN12`, `SN17` |
| the record's owner and shape: shrednet owns it; `(Party l)` and `(Socket l)` are one-field records over `(Mark l)`; no kind enters the digest; the name is 24 B, 8 FNV bytes then 16 zeros; only the mark module cases over `alg`; one `CryptoForm` parameter and one constant on each of the three | `docs/arcs/parts/shrednet-SN39.md:238-250`, questions 1, 3, 5, 8, 9, 10 at `:275`, `:277`, `:279`, `:282-284` | audited, closed | this row |
| what `SN16`'s design reads from `SN39`: a census that no other module cases over `alg`, refusal rows for a value's mark at a `Party` seat and a party at a `Socket` seat, a parse refusing every length but 24 | `docs/arcs/parts/shrednet-SN39.md:308-311` | audited | this row |
| the service's type and who builds `socket-of`: DEFERRED(`SN40`); the socket's shape fixed as a mark of the party's 24 B name followed by a length-delimited service | `docs/arcs/parts/shrednet-SN39.md:285` | audited | `SN40` |
| `SN40`, the connection skeleton holding the socket: `open`, no design file under `docs/arcs/parts/`, so the service's type is unsettled | `docs/arcs/shrednet-arc.md:208`; `ls docs/arcs/parts/ \| grep SN40` empty, 2026-11-22 | open | none |
| `SN39`'s probes Q1 to Q4: the three records generic in the index lower and run; a value's mark at a party seat, a party at a socket seat, and a party built over a mark at the mark's constant are each `load: type mismatch` | `docs/arcs/parts/shrednet-SN39.md:93-106` | probed | this row |
| `E217` keeps the names, their constructions, the parses at 24 and 16 B, the write bound at `size`, and the check over a name, a size and bytes returning `held`, `short`, `over` or `mismatch` | `docs/arcs/parts/shrednet-SN39.md:276`; `docs/arcs/parts/crypto-primitives-K5.md:219-224`, `:234-239` | DESIGNED, minted, no SPEC | `SN32` |
| `K5`'s probes: a refined `size` read out of a mark guards an index (P7); a mark built from an unguarded `I64` size is refused (P9); an end offset refined `(<= n)` under guards lowers (P10) | `docs/arcs/parts/crypto-primitives-K5.md:106`, `:108`, `:109` | probed | `SN17` |
| `CryptoForm` with one constructor `insecure`; one constant `(def <part>-crypto-form CryptoForm insecure)` per part; every data under `lib/protocol/shrednet/` takes it first; Phase 138's census | `docs/arcs/parts/shrednet-SN1.md:254`, `:257`, `:260`; `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-36`, `:149` | specced, not built; `lib/protocol/shrednet/` absent | every shrednet type |
| the names: `Mark`, `mark` hold once `scriba/S16` renames the editor's mark, so `SN16` builds after `S16`; `alg`, `digest`, `size`, `chunk` hold as field binders; `fnv1a-64` holds; a type `Chunk` fails and the type is `Chunking`, arms spelled here with its prefix; `party`, `Party` hold; `seal` fails | `docs/arcs/parts/shrednet-SN41.md:236-239`, `:242`, `:244`; the prefix rule at `:215-217`; `docs/arcs/scriba-arc.md:124` (`S16`, open) | specced (`E342`) | this row |
| FNV-1a-64 over `Bytes` to an `I64`, the offset basis and prime as decimal literals, `*` wrapping mod 2^64 | `lib/protocol/apc.chiral:122-130` | IMPLEMENTED | `block-id` (`:141-148`); importers `lib/protocol/vt-parser.chiral`, `prog/scriba/samples/t6_apc_roundtrip.prog` |
| `apc.chiral` imports `prelude/prelude` and `protocol/render` (919 lines), and names no crossing (pure `->` throughout, its header) | `lib/protocol/apc.chiral:12-16` | IMPLEMENTED | |
| the byte floor: `blen`, `bget`, `bcat`, `pack-u32` | `lib/prelude/prelude.chiral:96-101` | IMPLEMENTED | |
| the wire's byte order: little-endian, `pack-u16` and `unpack-u16` | `docs/arcs/parts/shrednet-SN10.md:242` (decision 2); `docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:69` | specced (`E354`) | `SN10` |
| the insecure decoder refuses a nonzero byte in a reserved crypto field, so a sealed value never reads as an insecure one | `docs/arcs/parts/shrednet-SN10.md:248` (decision 8), `:250` (decision 10) | specced (`E354`) | `SN10` |
| a fixed-width crypto field carried as `Bytes`, its width held by the one maker and the decoder | `docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:172-173` (`ParcelSlot`'s `key` and `check`) | specced | `SN10` |
| `Maybe` | `lib/prelude/prelude.chiral:23` | IMPLEMENTED | `E350`'s router |
| a bytes equality, `bytes=?` | `lib/evidence/ddc.chiral:54` | IMPLEMENTED, in the evidence tier | the DDC floor |
| the holder's view holds what the ask carries of the mark; what crosses the wire is settled by `SN17` and `SN16` | `docs/arcs/parts/shrednet-SN12.md:159-164`, `:248` (decision 2) | audited | `SN17` |
| the pointer `{key, index mark, sequence, expiry, signature}` (`SN41` spells it `Signpost`, its index mark `holdings`, `docs/arcs/parts/shrednet-SN41.md:245-246`); step 3 checks the key's mark against the party's mark, then the signature against the key | `records/shrednet.md` SN-11; `.planning/REACH-MODEL.md:682-689` | DESIGNED | `SN21` |

### This run's probes, 2026-11-22

Two scratch programs run through `tools/contain/contain.sh` with
`bin/chirality run --entry main`, under a 1536 MB cap: the VM measured 3,936 MB
total and about 2,600 MB available, so the 3072 MB cap plus the script's
1024 MB reserve was never admitted. Both import `protocol/apc` and declare the
face of §5: `CryptoForm` with the three constants, `(MarkAlg l)` with arm
`fnv1a-64`, `(Chunking l)` with arm `ch-whole`, `(MarkDigest l)` over `Bytes`
(its constructor spelled `mark-digest-of` in the probe), `(Mark l)` with `size`
refined `(>= 0)`, `(MarkChecked l)` with four arms, `(Party l)` and
`(Socket l)`; a generic `mark-make` building the 24 B digest from `fnv1a` by two
`pack-u32` (low word first) and 16 zero bytes, its `size` from `blen` under a
`(<i n 0)` guard; `mark-of`, `party-of`; and `mark-check` comparing the length
against `size` before the digest. A Python FNV-1a-64 written for this run gives
`0xaf63dc4c8601ec8c` for the one byte `a`, low byte 140.

| # | form | result |
|---|---|---|
| M1 | `mark-of "a"`: digest byte 0 is 140 and the digest is 24 B; `mark-check` of that mark against `a`, empty, `ab` and `b` scored 1, 2, 4, 8 by arm; plus 16 times byte 0 of `party-of "a"`'s digest | lowers and runs, exit 207 = (2255 mod 256): byte 0 agrees with the independent value little-endian, the four inputs land `mc-held`, `mc-short`, `mc-over`, `mc-mismatch`, and the party's digest equals the value's |
| M2 | the parse, `Bytes` to `(Maybe (MarkDigest mark-crypto-form))`: exactly 24 B with bytes 8 to 23 zero, else `none`; scored over a digest's own 24 B (1), its first 23 (2), it plus 2 B (4), and 23 B plus one nonzero byte (8) | lowers and runs, exit 1: only the digest's own bytes parse |

`SN39`'s Q2 to Q4 already measure the kind refusals (`docs/arcs/parts/shrednet-SN39.md:95-98`), so they are not repeated.

### Prior art

FD-52's table of deployed content addresses (`records/findings.md:1277-1287`)
holds the OCI content descriptor, `<alg>:<hex>` with a digest that names its
algorithm (`OCIDESC:139`, cited at `:1283`). Its pin also holds the field this
record carries beside the digest: *"`size` … specifies the size, in bytes, of
the raw content"*, which *"exists so that a client will have an expected size
for the content before processing"* (`.planning/sources/OCIDESC.txt:32-35`),
*"MUST NOT be negative"* (`:37`), and the order this design's check takes:
*"Before calculating the digest, the size of the content SHOULD be verified to
reduce hash collision space"* (`:110`). IPFS's CID carries the algorithm inside
the name as a multihash, and its README warns that non-cryptographic hashes do
not suit content addressing (`records/findings.md:1282`, `MULTIHASH:154`); the
insecure arm is exactly that case, carried as `insecure` in the type. FD-118
pins the self-certifying name the party's mark is (`records/findings.md:4091`,
SFS and IPNS). No pin holds the FNV specification: the draft that defines
FNV-1a-64, its test vectors and its byte order matched nothing in
`.planning/sources/` (grep `fnv`, `eastlake`, 2026-11-22). Research pinning it
is owed for the SPEC's golden values; this design leans on `apc.chiral`'s built
function and an independent re-computation, not on the draft.

## 3. The delta

`SN39` fixed the shape and left five things to this row, and the ruling at
`:793` adds the kinds:

1. **No mark module.** `lib/protocol/shrednet/` does not exist; no `(Mark l)`,
   `MarkAlg`, `Chunking`, producer or reader is built or specced.
2. **The digest's carrier and byte order** (`SN39` question 5 left both here),
   and the parse at exactly 24 B that `SN39`'s §6 hands on.
3. **The check.** No function compares `give`'s bytes against a mark, and its
   result has no type in shrednet; `E217`'s four arms are crypto's and unbuilt.
4. **The kinds.** `party-of`, its readers, and `(Socket l)` with its constant;
   `socket-of` waits on the service's type, which `SN40` has not designed.
5. **Where FNV comes from.** The function exists in `apc.chiral`; the mark
   module's access to it is unchosen.
6. **The census** over `alg` and `chunk` arms that keeps `SN32`'s arm change
   inside the module.

**Verdict:** a real delta, one element.

## 4. The shapes

The tree settles the record, the kinds, the width, the index and the check's
arms (§5 questions 1, 5, 9, 15). Three questions take shapes.

### The digest's carrier

#### Shape A: `(MarkDigest l)`, one field over 24 B of `Bytes`

- **Form:** `(data MarkDigest ((l CryptoForm)) (mark-digest (bytes Bytes)))`,
  the `digest` field of `(Mark l)`. Built only by `mark-make` and by the parse
  `mark-digest-of`, which takes `Bytes` and answers `none` for every length
  but 24 and for a nonzero byte in the last 16.
- **Costs:** one more data with its own index; a reader for its bytes.
- **Forbids:** a string that never passed the parse at a digest seat, at load
  (until `enforcement/N54`, the open constructor is `SN1`'s standing limit);
  a holder's lookup keyed by unparsed bytes.

#### Shape B: a bare `Bytes` field, the width held by the maker

- **Form:** `(digest Bytes)` in `(Mark l)`, as `ParcelSlot` carries `key`
  (`E354` SPEC `:172-173`). A received name is `Bytes`; each reader checks 24.
- **Costs:** every consumer that takes a name from the wire (`SN17`'s holder,
  `SN20`'s summary, `SN21`'s signpost) repeats the length check, and a
  forgotten one compares a 23 B string against a name.
- **Forbids:** nothing beyond the maker's own output.

#### Shape C: three `I64` words

- **Form:** the 8 FNV bytes as one `I64` and two zero words.
- **Costs:** every crossing to the wire re-packs; the secure name, SHAKE256 read
  to 24 B, is bytes, so the carrier changes at `SN32`, an edit in every holder
  that reads it.
- **Forbids:** nothing wanted.

### Where FNV-1a-64 comes from

#### Shape F1: import `protocol/apc` and call `fnv1a`

- **Costs:** every program holding a mark loads `apc.chiral` and
  `render.chiral`, about 1,230 lines and no crossing, so `E261` charges nothing
  (`lib/protocol/apc.chiral:12-13`). Their top-level names enter the composite:
  none collides with this module's spellings (grep of both files' heads for
  every name in §5, 2026-11-22). At `SN32` the arm and the import leave
  together, an edit inside the producing module.
- **Forbids:** a second FNV in the tree.

#### Shape F2: move `fnv1a` into `lib/prelude/` and repoint `apc.chiral`

- **Costs:** an edit to `apc.chiral` and a new prelude face for a hash that
  leaves shrednet at `SN32`, kept in the prelude for `block-id` alone.
- **Forbids:** the same as F1.

#### Shape F3: a local copy in the mark module

- **Costs:** two homes for one function, which drift.
- **Forbids:** nothing; it adds the duplicate F1 avoids.

### How much of the socket lands here

#### Shape S1: the type, its constant and its reader here; `socket-of` with `SN40`

- **Form:** `(Socket l)` over `(Mark l)`, `socket-crypto-form`, `socket-mark`,
  in the mark module. `SN40` adds `socket-of` to this module with the service's
  type, since `enforcement/N54` keeps a data's constructors in its producing
  module (`docs/arcs/parts/shrednet-SN1.md:257`).
- **Costs:** a type whose producer is owed; the refusal row builds its socket by
  the open constructor, as `SN39`'s Q3 did.
- **Forbids:** a party at a socket seat, at load, from this build on.

#### Shape S2: `socket-of` here, over the party and the service as bytes

- **Form:** `socket-of` taking `(Party l)` and an already length-delimited
  service as `Bytes`.
- **Costs:** it decides who builds `socket-of`, which `SN39` question 11
  deferred to `SN40` (`docs/arcs/parts/shrednet-SN39.md:285`), and it fixes the
  service's encoding before its type exists.
- **Forbids:** nothing S1 allows.

## 5. The call

- **Chosen: Shape A, Shape F1, Shape S1.** A is the one carrier whose parse is
  done once: Shape B repeats a width check at every consumer of a received
  name, and Shape C changes the carrier at `SN32`, an edit outside the module
  that requirement 5 counts (`docs/arcs/shrednet-arc.md:156-159`). F1 composes
  the built function the row names (`lib/protocol/apc.chiral:126-130`) with no
  edit outside this module, and its cost leaves with the arm. S1 follows
  `SN39` question 11 as written; S2 reopens it.

**The face.** In `lib/protocol/shrednet/mark.chiral`, every data taking
`CryptoForm` first:

```
(import "prelude/prelude")
(import "protocol/apc")
(import "protocol/shrednet/crypto-form")

(def mark-crypto-form   CryptoForm insecure)
(def party-crypto-form  CryptoForm insecure)
(def socket-crypto-form CryptoForm insecure)

(data MarkAlg     ((l CryptoForm)) (fnv1a-64))
(data Chunking    ((l CryptoForm)) (ch-whole))
(data MarkDigest  ((l CryptoForm)) (mark-digest (bytes Bytes)))
(data Mark        ((l CryptoForm))
  (mark (alg (MarkAlg l)) (digest (MarkDigest l))
        (size (refine I64 (>= 0))) (chunk (Chunking l))))
(data MarkChecked ((l CryptoForm))
  (mc-held (bytes Bytes)) (mc-short) (mc-over) (mc-mismatch))
(data Party       ((l CryptoForm)) (party (pm (Mark l))))
(data Socket      ((l CryptoForm)) (socket (sm (Mark l))))

mark-of        : Bytes -> (Mark mark-crypto-form)
party-of       : Bytes -> (Party party-crypto-form)   ; the key's bytes
mark-size      : (0 l) (Mark l) -> (refine I64 (>= 0))
mark-digest-get: (0 l) (Mark l) -> (MarkDigest l)
mark-digest-bytes : (0 l) (MarkDigest l) -> Bytes   ; exactly 24 B
mark-digest-of : Bytes -> (Maybe (MarkDigest mark-crypto-form))
mark-digest-same : (0 l) (MarkDigest l) (MarkDigest l) -> Bool
mark-check     : (0 l) (Mark l) Bytes -> (MarkChecked l)
party-mark     : (0 l) (Party l) -> (Mark l)
socket-mark    : (0 l) (Socket l) -> (Mark l)
```

`mark-make`, generic in the index, is the one introduction the three producers
share and is not called from outside. The spellings are checked by `E342`'s
name check when the SPEC lands.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The record and the kinds | RESOLVED: `(Mark l)` with four fields; `(Party l)` and `(Socket l)` one field over `(Mark l)`; no kind in the record or the digest | `SN39` Shape D with K1 and questions 8 and 9 (`docs/arcs/parts/shrednet-SN39.md:238-250`, `:282-283`) |
| 2 | The digest's carrier | RESOLVED: Shape A, `(MarkDigest l)` over 24 B | §4; `SN39` question 5 left the carrier here (`:279`) |
| 3 | The byte order of the 8 FNV bytes | RESOLVED: little-endian, the low `pack-u32` word first, then 16 zero bytes | the tree's wire order (`docs/arcs/parts/shrednet-SN10.md:242`, decision 2; `E354` SPEC `:69`); `SN39` question 5 left the order here. Limit, named: `block-id` prints the same `I64` most significant nibble first (`lib/protocol/apc.chiral:133-137`), so the digest's bytes in order are not `block-id`'s hex; the mark's printed form is `SN40`'s |
| 4 | Where FNV comes from | RESOLVED: Shape F1, `(import "protocol/apc")` | §4 |
| 5 | The check's result and order | RESOLVED: `(MarkChecked l)` with `mc-held` carrying the bytes, `mc-short`, `mc-over` and `mc-mismatch`; the byte count against `size` first, the digest only at equal length | the arms are `E217`'s check (`docs/arcs/parts/crypto-primitives-K5.md:219-224`), so `SN32` replaces the body with a call into `E217` and every caller keeps its arms (requirement 5). The order is `K5`'s exact end and OCI's (`.planning/sources/OCIDESC.txt:110`, FD-52); a stated size above the true one ends `mc-short`, one below it `mc-over`. Arms take the type's prefix (`docs/arcs/parts/shrednet-SN41.md:215-217`) |
| 6 | The parse of a received digest | RESOLVED: `mark-digest-of` answers `some` only for exactly 24 B whose last 16 are zero | `SN39`'s parse row (`:311`); `K5`'s floor, a parse reading exactly its arm's length (`docs/arcs/parts/crypto-primitives-K5.md:234-239`); the zero tail is `SN10` decision 8's rule (`docs/arcs/parts/shrednet-SN10.md:248`), so a secure name never reads as an insecure one |
| 7 | `chunk`'s arms | RESOLVED: one arm, `ch-whole`; `chunked n` joins at `SN32` with `K6`'s root | the row (`docs/arcs/shrednet-arc.md:184`) and `SN32`'s cell (`:200`). An arm no producer can build would be reachable through the open constructor until `N54` and verified by nothing, the reason `SN1` gave `secure` no constructor (`docs/arcs/parts/shrednet-SN1.md:257`) |
| 8 | Who cases over `alg` and `chunk` | RESOLVED: the mark module alone; a census row counts every `fnv1a-64` and `ch-whole` in `lib/` and `prog/` outside `mark.chiral` and the gate's fixtures, zero | `SN39` question 3 (`:277`) and its §6 census row (`:309-310`). A consumer needing what `chunk` decides asks the module for a function whose body `SN32` changes |
| 9 | The index on each part | RESOLVED: `mark-crypto-form`, `party-crypto-form`, `socket-crypto-form`, each `insecure`; `MarkAlg`, `Chunking`, `MarkDigest` and `MarkChecked` ride their record's index | `SN1` question 2 (`docs/arcs/parts/shrednet-SN1.md:254`), `SN39` question 10 (`:284`), `E341`'s census (every data takes `CryptoForm` first) |
| 10 | `party-of`'s key | RESOLVED: the key's bytes as `Bytes`, chosen by the party, self-asserted; the party's mark is `mark-make` over them, so asking for that mark by the value verb returns the key, checked as any value | the row (`docs/arcs/shrednet-arc.md:184`); the identity row (`docs/goals/own-web.md:162`); `SN39`'s self-certifying reading (`:252-262`). The typed key and its binding are `SN33`'s (`:201`) |
| 11 | `socket-of` and the service | DEFERRED(`shrednet/SN40`): Shape S1 | `SN39` question 11 (`:285`); `SN40` is open with no design. `socket-of` lands in this module, since `N54` keeps constructors in the producing module |
| 12 | The write bound across parcels | DEFERRED(`shrednet/SN17`) | a give longer than one payload is assembled by `SN17`'s verbs (`docs/arcs/shrednet-arc.md:185`). Its sink reads `mark-size` before accepting and bounds every write at it in `K5`'s measured form (P7, P10, `docs/arcs/parts/crypto-primitives-K5.md:106`, `:109`). The bound is the same in both forms, so `SN32` changes nothing there. `mark-check` judges bytes in hand |
| 13 | What of a mark crosses the wire | DEFERRED(`shrednet/SN17`) | the ask's grammar is `SN17`'s (`docs/arcs/parts/shrednet-SN12.md:248`). This row supplies the 24 B form (`mark-digest-bytes`), its parse (question 6) and the comparison a holder needs (`mark-digest-same`). Which arm a bare name is read under while two arms of one carrier live is `records/author-calls.md:716` (`K28` Q8), not reached while one arm lives (`SN39` question 4, `:278`) |
| 14 | Build order | RESOLVED: after `E341` (the directory and the kind), `E342` (the name check) and `scriba/S16` (the editor's `Mark` renamed) | `docs/arcs/parts/shrednet-SN41.md:236`; `SN39` question 12 (`:286`) |
| 15 | The width | RESOLVED: 24 B in both forms | `SN39` question 5 (`:279`) |
| 16 | The digest comparison's time | RESOLVED, limit: variable time | the insecure form holds nothing secret (`docs/goals/own-web.md:125`); the secure comparison is `E217`'s at `SN32` |
| 17 | The printed form of each part | DEFERRED(`shrednet/SN40`) | `SN40` gives each part one printed form through `lib/surface/pretty.chiral` (`docs/arcs/shrednet-arc.md:208`) |
| 18 | The mark bank | owed, not built here | `SN39` residue 9 (`:352-354`); this run writes one file. The orchestrating session opens it through `doc.py new-bank` |

No NEEDS-AUTHOR question opens. `:793` is applied at its subject: the party
and the socket are marks.

## The position: Shard 4, the parser and decoder, at the mark's parse and check

[[banks/attack-position]] Shard 4 is swept for `dec-parcel`
(`docs/banks/attack-position.md:322-350`). Its classes read here at two sites:
`mark-digest-of`, which parses 24 B from a neighbour, and `mark-check`, which
judges a give's bytes against a mark. CWE line numbers are `CVCWECSV`'s, as in
that table. `lib/protocol/shrednet/` does not exist, so today's state is
absent for every class.

| class | CWE | held by |
|---|---|---|
| input not validated before use | 20 (`:12`) | construction: `mark-digest-of` is the one way from `Bytes` to a `MarkDigest` besides `mark-make`; `mark-check` returns `mc-held` only after both tests |
| syntactically invalid input accepted | 1286 (`:874`) | construction: the parse's language is every 24 B string with a zero tail; anything else is `none`; gate P1 to P4 |
| fields inconsistent with each other | 1288 (`:876`) | construction: no byte of a digest depends on another; `size` and `chunk` never cross in the parse |
| validated before canonicalized | 180 (`:156`) | construction: one encoding per digest, the zero tail fixed, so two strings never parse to one digest |
| untrusted data deserialized into arbitrary objects | 502 (`:432`) | construction: no byte selects a type or an arm |
| uncontrolled recursion, amplification, entity expansion | 674 (`:575`), 409 (`:354`), 776 (`:628`) | construction: no nesting, no compression, no references |
| read past the input | 125 (`:108`), 126 (`:109`) | gate: the length test precedes every `bget`; `mark-check` reads the bytes only through `fnv1a`, which stops at `blen` (`lib/protocol/apc.chiral:127-129`) |
| a length inconsistent with the data | 130 (`:113`) | construction: `size` is the mark's, never the sender's; `mc-short` and `mc-over` answer a disagreement; gate C2, C3 |
| memory consumed by the sender | 400 (`:345`), 770 (`:622`) | construction for one parcel: a give's bytes arrive in fixed parcels (`SN10`); across parcels, `SN17`'s sink bounded at `mark-size` (question 12) |
| trailing data accepted with the value | 349 (`:307`) | construction: equality with `size`, never a minimum; gate C3 |
| a value read at a weaker form than written | 757 (`:610`) | construction: a nonzero tail is refused, so a secure digest never parses as an insecure one (question 6); the form is the type's index, never a byte |
| a weak digest accepted as integrity | 328 (`:286`), 354 (`:312`), 345 (`:303`) | limit, carried in the type: FNV-1a-64 is no collision-resistant hash, and the mark is `insecure`; requirement 5's seat fixture refuses an insecure mark where `secure` is named (`shrednet/SN44`, `docs/arcs/shrednet-arc.md:212`); `SN32` fills the arm |
| a comparison timed to reveal content | 208 (`:182`) | limit: question 16 |
| a malformed input crashing the reader | 617 (`:529`), 248 (`:216`) | construction: both functions are total, a value for every input; gate rows run every length from 0 to 25 |

The weak-digest class (CWE 328) is absent from [[bug-classes]] (grep
`weak hash`, `328`, 2026-11-22), named for the register.

## 6. The mint packet

- **Elements:** one. The record, the parse, the check and the kinds constrain
  each other: the check's arms are the upgrade's seam, the parse's zero tail is
  the width rule, and the kinds are the record's only wrappers.
- **Band:** `UNASSIGNED`. The arc holds no band, and the allocator takes the
  next free number ([[decisions/decision-lane-split]]).
- **Build order:** after `E341`, `E342` and `scriba/S16`.
- **Catalog row:**
  `| E<NN> | **The insecure mark: a value's address is a typed record of alg, digest, size and chunk, checked against the bytes it names, and a party and a socket are marks.** lib/protocol/shrednet/mark.chiral, CryptoForm first per E341: (Mark l) with alg a closed sum (MarkAlg l) whose one arm is fnv1a-64 over lib/protocol/apc.chiral's fnv1a, a 24 B (MarkDigest l) holding FNV-1a-64's 8 bytes little-endian then 16 zero bytes, size refined non-negative, chunk a (Chunking l) whose one arm is ch-whole; mark-of over a value's bytes; mark-check comparing the byte count against size before recomputing the digest and answering mc-held with the bytes, mc-short, mc-over or mc-mismatch, the arms of E217's check; mark-digest-of parsing exactly 24 B with a zero tail and answering none otherwise; (Party l) and (Socket l) one field over (Mark l), party-of over the key's self-asserted bytes, socket-of left to shrednet/SN40 with the service; one constant per part, mark-crypto-form, party-crypto-form, socket-crypto-form; no module outside this one names an alg or chunk arm, by census. shrednet/SN32 replaces the arm and the check's body in this module alone | primitive | none pinned; FNV's specification owed research | internal | requirements 4 and 5 of the shrednet arc; shrednet/SN39 fixed the shape (Shape D, K1); OCI's content descriptor carries size beside the digest and checks it first (FD-52); FD-118 pins the self-certifying name the party's mark is | SH |`
- **Ledger row:**
  `| E<NN> | mark | design | the insecure mark: MarkAlg (fnv1a-64), Chunking (ch-whole), MarkDigest (24 B), Mark, MarkChecked (mc-held, mc-short, mc-over, mc-mismatch), Party, Socket, mark-of, party-of, mark-size, mark-digest-get, mark-digest-bytes, mark-digest-of, mark-digest-same, mark-check, party-mark, socket-mark and three index constants in lib/protocol/shrednet/mark.chiral; the judge prog/gate-mark.chiral and front end tools/test/mark.sh; rows V1 to V3, C1 to C5, P1 to P4, R1 to R3, A1, the arm census N1; run mutants K1 to K5 | shrednet/SN16, E341, E342, scriba/S16, E112, shrednet/SN17, shrednet/SN32, shrednet/SN40, enforcement/N54 | SH |`
- **The gate's rows**, for the SPEC: V1 `mark-of` over three inputs (empty, one byte, six bytes) gives 24 B whose first 8 equal `fnv1a`'s `I64` little-endian and an independent re-computation, the rest zero; V2 `size` equals the input's length; V3 `party-of k`'s digest equals `mark-of k`'s. C1 the exact bytes are `mc-held`; C2 one byte short is `mc-short`; C3 one byte over is `mc-over`; C4 equal length, one byte changed, is `mc-mismatch`; C5 the party's mark checked against the key's bytes is `mc-held`. P1 a digest's own 24 B parse to a digest `mark-digest-same` to it; P2 every length 0 to 25 but 24 is `none`; P3 24 B with any one tail byte set is `none`; P4 totality over those inputs. R1 a value's mark at a `Party` seat, R2 a party at a `Socket` seat, R3 a party wrapped over a mark made at `mark-crypto-form`, each refused at load (`SN39`'s Q2 to Q4). A1 a def generic in the index reads all three kinds at their constants. N1 the arm census, zero. Mutants: K1 big-endian FNV bytes (V1 red), K2 the tail test dropped (P3 red), K3 the size test dropped (C2, C3 red), K4 the digest test dropped (C4 red), K5 a fixture outside the module casing `fnv1a-64` (N1 red).
- **Size:** about thirteen files and 550 lines, on `E354`'s gate pattern.
  `lib/protocol/shrednet/mark.chiral`, about 110: seven data, three constants
  and eleven defs, the probe's face being 90. The judge, about 250; the front
  end, about 50; about ten fixtures of 10 to 20 lines; one phase line in
  `tools/test/run-tests.sh`. The module uses no `bslice`, so Phase 116 gains no
  verdict (`records/bounds-census.md:3-11`). No compiler generation.
- **Opened rows:** none.
- **Residue for the orchestrating session:** the mark bank (question 18); the
  FNV specification pinned by a `research` run before the SPEC fixes V1's
  golden values; CWE 328 for [[bug-classes]]. `SN39`'s residue items 1 to 9
  stand as that design lists them.
- **Related:** [[arcs/shrednet-arc]] `SN1` (`E341`), `SN10` (`E354`), `SN12`,
  `SN17`, `SN21`, `SN32`, `SN33`, `SN39`, `SN40`, `SN41` (`E342`), `SN44`;
  [[arcs/crypto-primitives-arc]] `K5` (`E217`), `K28`; `scriba/S16`; `E112`.

Every `E#` named here is already minted.
