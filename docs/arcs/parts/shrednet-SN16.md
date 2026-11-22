---
row: shrednet/SN16
arc: shrednet
title: the insecure mark: the record `alg`, `digest`, `size`, `chunk` of `.planning/REACH-MODEL.md:62-90`, `alg` a closed sum whose one arm today is `fnv1a-64` over `lib/protocol/apc.chiral:126-130`, the record indexed `insecure`; `give M bytes` is checked by recomputing the digest and comparing `size`; `chunk` is `whole` only. The boundary with `E217` is `SN39`. **Ruled 2026-11-22** (`records/author-calls.md:793`, option (a)): a party is the mark of its key and a socket is the mark of (party, service), so this row also builds `SN23`'s identity slot as the party mark, whose `insecure` key is self-asserted bytes the party chooses, and `.planning/REACH-MODEL.md`'s `Seal` as a party's address retires (the seal stays `E258`'s)
kind: primitive
origin: bind
req: 4, 5
status: audited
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
| `E217` keeps the names, their constructions, the parses at 24 and 16 B, the write bound at `size`, and the check over a name, a size and bytes returning `held`, `short`, `over` or `mismatch` | `docs/arcs/parts/shrednet-SN39.md:276`; `docs/arcs/parts/crypto-primitives-K5.md:220-224`, `:234-239` | DESIGNED, minted, no SPEC | `SN32` |
| `K5`'s probes: a refined `size` read out of a mark guards an index (P7); a mark built from an unguarded `I64` size is refused (P9); an end offset refined `(<= n)` under guards lowers (P10) | `docs/arcs/parts/crypto-primitives-K5.md:106`, `:108`, `:109` | probed | `SN17` |
| `CryptoForm` with one constructor `insecure`; one constant `(def <part>-crypto-form CryptoForm insecure)` per part; every data under `lib/protocol/shrednet/` takes it first; Phase 138's census | `docs/arcs/parts/shrednet-SN1.md:254`, `:257`, `:260`; `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-36`, `:149` | specced, not built; `lib/protocol/shrednet/` absent | every shrednet type |
| the names: `Mark`, `mark` hold once `scriba/S16` renames the editor's mark, so `SN16` builds after `S16`; `alg`, `digest`, `size`, `chunk` hold as field binders; `fnv1a-64` holds; a type `Chunk` fails and the type is `Chunking`, arms spelled here with its prefix; `party`, `Party` hold; `seal` fails | `docs/arcs/parts/shrednet-SN41.md:236-239`, `:242`, `:244`; the prefix rule at `:215-217`; `docs/arcs/scriba-arc.md:124` (`S16`, open) | specced (`E342`) | this row |
| FNV-1a-64 over `Bytes` to an `I64`, the offset basis and prime as decimal literals, `*` wrapping mod 2^64 | `lib/protocol/apc.chiral:122-130` | IMPLEMENTED | `block-id` (`:141-147`), its one caller; importers of `protocol/apc` `lib/protocol/vt-parser.chiral:4`, `prog/scriba/samples/t6_apc_roundtrip.prog:10`, `tools/test/samples/e174_row.prog:29`, `tools/test/samples/e314/e314_apc.prog:7`, and the bare root written by `tools/test/row.sh:331`, none naming `fnv1a` (grep of `fnv` over `lib`, `prog`, `tools`, 2026-11-22) |
| `apc.chiral` imports `prelude/prelude` and `protocol/render` (919 lines); its own defs are pure `->`, and its header names the Terminal write as the one `=>` | `lib/protocol/apc.chiral:12-16` | IMPLEMENTED | |
| `render.chiral` imports `ports/ports`, the façade loading all nine port registries, and calls `put`, a `ports/stdio` crossing, from its defs | `lib/protocol/render.chiral:2`, `:506`; `lib/ports/ports.chiral:10-14`, `:32-40` | IMPLEMENTED | `apc.chiral` |
| `E261` judges every crossing named by any def the loader stored in the whole composite, before the peel | `lib/typing/port-gate.chiral:1-2`, `:17-20` | IMPLEMENTED | every `(profile …)` |
| the hash seat keeps its own FNV-1a-64 under its own stem, `kh-fnv-go` and `kh-fnv-str`, since two co-blobbed modules cannot define one emitted label and `apc.chiral` already defines `fnv1a-go`; the bank reads the seat's copy and the mark's as fixed by different things | `docs/elements/specs/E340-hashed-keyed-map-with-seat-SPEC.md:105`, `:203-204`; `docs/banks/map-and-hash.md:127` | specced (`E340`, audited SPEC) | `lib/prelude/hash-seat.chiral`, new |
| the reason `E340`'s design gave for its own copy: *"sharing one def would tie a replaceable hash to a fixed one"*; the bank's translation row repeats it | `docs/arcs/parts/lowering-and-emit-LE53.md:334` (§5 row 3); `docs/banks/map-and-hash.md:238` | designed | `E340` |
| `lib/prelude/` is the base shelf over the extern floor; beside `prelude/prelude` it holds modules a program loads only by importing them, each binding no extern and declaring `(module prelude/<name> (cat A) (alt upper))` | `MAP.md:113`; `lib/prelude/ord.chiral:7-12`, `lib/prelude/string.chiral:6-12` | IMPLEMENTED | `prelude/ord`, `prelude/string`, `prelude/map` |
| the resolver loads a module once however many importers name it, so two importers of one module put one copy of each label in the blob | `bin/chirality-resolve.sh:217` | IMPLEMENTED | every compile |
| several agreeing copies are the device for what no type can hold; where the type holds, one source of truth is right, and a copy in the unprovable region only notices a drift after it happens. A pure `->` hash in the typed region is not that region's case | `PRINCIPLES.md:152-158`, `:160-163` (§5) | principle | |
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

The audit's probes, 2026-11-22, compiled with `bin/chirality compile` through
`tools/contain/contain.sh` under a 1536 MB cap, peak 38 MB. Each declares
`(target Svc (require run (-> I64 I64)))` and a profile over it. M1 and M2
imported `protocol/apc` and hold for the arithmetic, which `prelude/fnv1a`
(§5) carries byte for byte.

| # | form | result |
|---|---|---|
| G0 | control: `ports/stdio` imported, profile `(ports print)`, `run` pure | emits, 74,111 B |
| G1 | G0 plus `(import "protocol/apc")` and `run` calling `fnv1a` | refused: `profile (ports): def render-to-ansi-full-faces names crossing put outside the port set of profile P` |
| G2 | G1 with the profile widened until it emits | emits at `(ports print put)`, 139,647 B: `put` is the one crossing the import charges |
| G3 | `prelude/prelude` alone, profile `(ports)`, empty; FNV-1a-64 copied as `mark-fnv-go` and `mark-fnv` with their `declare` lines; `run` answers byte 0 of `pack-u32` of the hash of `a` | emits, 74,111 B, and exits 140, the independent value's low byte |

The revisit's probes, 2026-11-22, one at a time through
`tools/contain/contain.sh` under a 1536 MB cap, each blob resolved by
`bin/chirality-resolve.sh` over a scratch root placed before `lib` and `prog`
and compiled by `bin/chirality-bin`. The scratch root holds
`prelude/fnv1a.chiral`, sixteen lines: `apc.chiral`'s constants comment
(`:123-125`), `(import "prelude/prelude")`,
`(module prelude/fnv1a (cat A) (alt upper))`, the two `declare` lines of
`:43-44` and the two defs of `:126-130`, verbatim; and `protocol/apc.chiral`
repointed, `:43-44` and `:122-130` deleted and `(import "prelude/fnv1a")`
added after `:15`.

| # | form | result |
|---|---|---|
| F1 | `(import "prelude/fnv1a")` alone, `(profile P (ports) (target Svc))`; `run` answers byte 0 of `pack-u32` of `fnv1a` of `a` | emits, 74,111 B, G0's and G3's size, and exits 140, the independent value's low byte; peak 20 MB |
| F1t | F1 with `(total)` added to the profile | refused: `def fnv1a-go not proven total: no argument position decreases in every recursive call`; the count up to `blen` is no measure the checker sees, in `apc.chiral`'s form as in the copy |
| K6n | F1 with the module gaining `(import "protocol/render")` | refused: `profile (ports): def render-to-ansi-full-faces names crossing put outside the port set of profile P`, G1's refusal |
| F3 | the repointed `protocol/apc` and `protocol/render`; `compile-main` answers 1 iff `block-id (r-hole "x")` equals `4553fb18180aaafe`, a Python FNV-1a-64 of `1:x`, the label's netstring (`apc.chiral:71`) | emits, 139,647 B, and exits 1: `block-id`'s output is unchanged by the repoint; the blob holds one `fnv1a-go` |

### Prior art

FD-52's table of deployed content addresses (`records/findings.md:1277-1287`)
holds the OCI content descriptor, `<alg>:<hex>` with a digest that names its
algorithm (`OCIDESC:139`, cited at `:1283`). Its pin also holds the field this
record carries beside the digest: *"`size` … specifies the size, in bytes, of
the raw content"*, which *"exists so that a client will have an expected size
for the content before processing"* (`OCIDESC:34-35`),
*"MUST NOT be negative"* (`OCIDESC:37`), and the order this design's check takes:
*"Before calculating the digest, the size of the content SHOULD be verified to
reduce hash collision space"* (`OCIDESC:110`). IPFS's CID carries the algorithm inside
the name as a multihash, and its README warns that non-cryptographic hashes do
not suit content addressing (`records/findings.md:1282`, `MULTIHASH:154`); the
insecure arm is exactly that case, carried as `insecure` in the type. FD-118
pins the self-certifying name the party's mark is (`records/findings.md:4091`,
SFS and IPNS). No pin holds the FNV specification. A grep of
`.planning/sources/` for `fnv`, `fowler` and `eastlake` (2026-11-22) finds
passing mentions only (`CLANGUSERS:5767`, `GOTESTING:1490`, `IMGUICPP:2482`)
and RFCs that carry Eastlake as an author. No `FD` row in
`records/findings.md` pins it either: the one row naming FNV quotes
`apc.chiral`'s offset basis as an `I64` bit pattern (`records/findings.md:3073`).
Research pinning the specification, its test vectors and its byte order is owed
for the SPEC's golden values. This design leans on `apc.chiral`'s built
function and an independent re-computation, not on the specification. For
the function's home, a grep of `records/findings.md` and `.planning/sources/`
for `hash/fnv` (2026-11-22) matches nothing: Go's standard library keeps
FNV in a package of its own, `hash/fnv`, which its callers import, and that
precedent is unpinned and owed with the specification.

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

- **Costs:** every program holding a mark loads `apc.chiral`, `render.chiral`,
  `protocol/utf8` and the port façade with its nine registries, since
  `render.chiral` imports `ports/ports` (`lib/protocol/render.chiral:2`).
  `render.chiral`'s defs call `put` (`:506`), and `E261` charges every crossing
  any stored def names (`lib/typing/port-gate.chiral:17-20`), so every profile
  over a program holding a mark must list `put`: probe G1 is refused for it and
  G2 emits once `put` is listed, at 139,647 B against G0's 74,111 B. That puts
  a terminal crossing in every protocol that asks or gives, which is the
  narrowing `shrednet/SN13` measures against (`docs/arcs/shrednet-arc.md:181`)
  and requirement 2 observes (`:142-145`).
- **Forbids:** a second FNV in the tree.

#### Shape F2: lift `fnv1a` into its own module, `lib/prelude/fnv1a.chiral`, that `apc.chiral` imports

- **Form:** `lib/prelude/fnv1a.chiral`, module key `prelude/fnv1a`, named
  for the function it holds: `(import "prelude/prelude")`,
  `(module prelude/fnv1a (cat A) (alt upper))`, the `declare` lines and defs
  of `fnv1a-go` and `fnv1a` moved verbatim from
  `lib/protocol/apc.chiral:43-44`, `:126-130` with the constants comment of
  `:123-125`. It binds no extern and imports nothing that does, so its
  crossings are empty by derivation, as `prelude/ord`'s are
  (`lib/prelude/ord.chiral:9-12`). `apc.chiral`, the mark module and
  `E340`'s seat each import it; the resolver loads it once
  (`bin/chirality-resolve.sh:217`), so co-blobbing any two of them defines
  `fnv1a-go` once and the label rule that forced `E340`'s stem is met
  without one. `lib/prelude/` is the shelf by `MAP.md:113`: a pure
  function over the byte floor, no protocol's and no port's; `crypto/` would
  misname a hash the position table below counts as no integrity.
- **Costs:** an edit to `apc.chiral`, a built module outside this element's
  subject: one import added, two `declare` lines and eight lines deleted,
  `block-id`'s output unchanged (probe F3). One new file of sixteen lines
  (probe F1). `E340`'s SPEC switches its `kh-fnv-go` copy to the import, an
  edit in another lane's audited SPEC that this row homes as residue.
- **Forbids:** a second FNV-1a-64 in the tree; a crossing in any composite
  that loads it, by itself (F1 emits under an empty port set; K6n is refused
  once it imports `protocol/render`).

⚑ This shape read *"move `fnv1a` into `lib/prelude/`"* as *"a new face in
`prelude/prelude` that every program loads"*, and held that *"`E340`'s seat
keeps its own copy whatever this row does"*. Measured 2026-11-22: a module of
its own under `lib/prelude/` is loaded only by its importers
(`lib/prelude/ord.chiral`, `lib/prelude/string.chiral` are the precedent),
and the seat's copy is forced only by the label rule while `apc.chiral`
defines `fnv1a-go`, which a shared import meets (records SN-15).

#### Shape F3: a local copy in the mark module, under its own stem

- **Form:** `mark-fnv1a-go` and `mark-fnv1a`, each with its `declare` line,
  internal to `mark.chiral`, the arithmetic of
  `lib/protocol/apc.chiral:126-130` repeated. The stem is forced: two
  co-blobbed modules cannot define one emitted label, and `apc.chiral` defines
  `fnv1a-go` (`docs/elements/specs/E340-hashed-keyed-map-with-seat-SPEC.md:105`).
- **Costs:** a third copy of FNV-1a-64 beside `apc.chiral`'s and the seat's
  planned one, about six lines, each copy under its own stem. Three copies of
  one pure `->` function hold nothing a type cannot, so the agreement V1
  would check is the device `PRINCIPLES.md:152-158` keeps for the unprovable
  region. At `SN32` the copy leaves with the arm, inside the producing
  module.
- **Forbids:** a crossing in the mark module's composite (probe G3 emits under
  an empty port set); an edit outside the module at build or at `SN32`.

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

- **Chosen: Shape A, Shape F2, Shape S1.** A is the one carrier whose parse is
  done once: Shape B repeats a width check at every consumer of a received
  name, and Shape C changes the carrier at `SN32`, an edit outside the module
  that requirement 5 counts (`docs/arcs/shrednet-arc.md:156-159`). F1 charges
  `put` to every profile over a program holding a mark (probes G1, G2), so it
  fails requirement 2. F2 keeps what F3 was chosen for, a mark composite that
  names no crossing (probe F1 emits under an empty port set, K6n is G1's
  refusal once the module imports `protocol/render`), and leaves one
  FNV-1a-64 where F3 leaves three (`apc.chiral`'s, the mark's, the seat's).
  At `SN32` the mark module drops its import with the arm, an edit inside the
  producing module, and `prelude/fnv1a` stays for `block-id` and the seat.
  The reason `E340`'s design gave for its copy, that one def would *"tie a
  replaceable hash to a fixed one"* (`docs/arcs/parts/lowering-and-emit-LE53.md:334`),
  does not reach the function: FNV-1a-64 is one fixed function, the seat's
  replaceability is its `h` field, which names another def to replace it, and
  the mark's fixity is its `MarkAlg` arm; both name `fnv1a` and neither edits
  it. The row's *"over `lib/protocol/apc.chiral:126-130`"* is kept as the
  function, lifted from there unchanged. S1 follows `SN39` question 11 as
  written; S2 reopens it.

⚑ The call read *"Shape A, Shape F3, Shape S1"*, F3 a module-internal copy
`mark-fnv1a-go` and `mark-fnv1a`. Measured 2026-11-22: F3 made three copies
of one function (`lib/protocol/apc.chiral:126-130`, this module, `E340`
SPEC `:203-204`); the lifted module emits under an empty port set (F1) and
`block-id` is unchanged through it (F3). The call is Shape A, Shape F2,
Shape S1 (records SN-15).

**The face.** In `lib/protocol/shrednet/mark.chiral`, every data taking
`CryptoForm` first:

```
(import "prelude/prelude")
(import "prelude/fnv1a")
(import "protocol/shrednet/crypto-form")
(import "prelude/ord")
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
mark-digest-cmp  : (0 l) (MarkDigest l) (MarkDigest l) -> Ord   ; the one order
mark-check     : (0 l) (Mark l) Bytes -> (MarkChecked l)
party-mark     : (0 l) (Party l) -> (Mark l)
socket-mark    : (0 l) (Socket l) -> (Mark l)
```

`mark-make`, generic in the index, is the one introduction the three producers
share and is not called from outside. It computes the digest's 8 bytes by
`fnv1a` from `prelude/fnv1a` (Shape F2); the module defines no hash. The spellings are
checked by `E342`'s name check when the SPEC lands.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The record and the kinds | RESOLVED: `(Mark l)` with four fields; `(Party l)` and `(Socket l)` one field over `(Mark l)`; no kind in the record or the digest | `SN39` Shape D with K1 and questions 8 and 9 (`docs/arcs/parts/shrednet-SN39.md:238-250`, `:282-283`) |
| 2 | The digest's carrier | RESOLVED: Shape A, `(MarkDigest l)` over 24 B | §4; `SN39` question 5 left the carrier here (`:279`) |
| 3 | The byte order of the 8 FNV bytes | RESOLVED: little-endian, the low `pack-u32` word first, then 16 zero bytes | the tree's wire order (`docs/arcs/parts/shrednet-SN10.md:242`, decision 2; `E354` SPEC `:69`); `SN39` question 5 left the order here. Limit, named: `block-id` prints the same `I64` most significant nibble first (`lib/protocol/apc.chiral:133-137`), so the digest's bytes in order are not `block-id`'s hex; the mark's printed form is `SN40`'s |
| 4 | Where FNV comes from | RESOLVED: Shape F2, `fnv1a-go` and `fnv1a` lifted unchanged from `lib/protocol/apc.chiral:43-44`, `:123-130` into `lib/prelude/fnv1a.chiral` (`prelude/fnv1a`), imported by `apc.chiral`, the mark module and `E340`'s seat | F1 charges `put` to every profile over a mark (`lib/protocol/render.chiral:506`, `lib/typing/port-gate.chiral:17-20`; probes G1, G2), against requirement 2 (`docs/arcs/shrednet-arc.md:142-145`); the lifted module emits under an empty port set (F1) and `block-id` is unchanged through it (F3); one import loaded once meets the label rule that forced `E340`'s stem (`bin/chirality-resolve.sh:217`); F3's three copies of a pure `->` function are the device `PRINCIPLES.md:152-158` keeps for the unprovable region. ⚑ This row read Shape F3, a module-internal copy, until 2026-11-22 (records SN-15) |
| 5 | The check's result and order | RESOLVED: `(MarkChecked l)` with `mc-held` carrying the bytes, `mc-short`, `mc-over` and `mc-mismatch`; the byte count against `size` first, the digest only at equal length | the arms are `E217`'s check (`docs/arcs/parts/crypto-primitives-K5.md:220-224`), so `SN32` replaces the body with a call into `E217` and every caller keeps its arms (requirement 5). The order is `K5`'s exact end and OCI's (`OCIDESC:110`, FD-52); a stated size above the true one ends `mc-short`, one below it `mc-over`. Arms take the type's prefix (`docs/arcs/parts/shrednet-SN41.md:215-217`) |
| 6 | The parse of a received digest | RESOLVED: `mark-digest-of` answers `some` only for exactly 24 B whose last 16 are zero | `SN39`'s parse row (`:311`); `K5`'s floor, a parse reading exactly its arm's length (`docs/arcs/parts/crypto-primitives-K5.md:234-239`); the zero tail is `SN10` decision 8's rule (`docs/arcs/parts/shrednet-SN10.md:248`), so a secure name never reads as an insecure one |
| 7 | `chunk`'s arms | RESOLVED: one arm, `ch-whole`; `chunked n` joins at `SN32` with `K6`'s root | the row (`docs/arcs/shrednet-arc.md:184`) and `SN32`'s cell (`:200`). An arm no producer can build would be reachable through the open constructor until `N54` and verified by nothing, the reason `SN1` gave `secure` no constructor (`docs/arcs/parts/shrednet-SN1.md:257`) |
| 8 | Who cases over `alg` and `chunk` | RESOLVED: the mark module alone; a census row counts every `fnv1a-64` and `ch-whole` in `lib/` and `prog/` outside `mark.chiral` and the gate's fixtures, zero | `SN39` question 3 (`:277`) and its §6 census row (`:309-310`). A consumer needing what `chunk` decides asks the module for a function whose body `SN32` changes |
| 9 | The index on each part | RESOLVED: `mark-crypto-form`, `party-crypto-form`, `socket-crypto-form`, each `insecure`; `MarkAlg`, `Chunking`, `MarkDigest` and `MarkChecked` ride their record's index | `SN1` question 2 (`docs/arcs/parts/shrednet-SN1.md:254`), `SN39` question 10 (`:284`), `E341`'s census (every data takes `CryptoForm` first) |
| 10 | `party-of`'s key | RESOLVED: the key's bytes as `Bytes`, chosen by the party, self-asserted; the party's mark is `mark-make` over them, so asking for that mark by the value verb returns the key, checked as any value | the row (`docs/arcs/shrednet-arc.md:184`); the identity row (`docs/goals/own-web.md:162`); `SN39`'s self-certifying reading (`:252-262`). The typed key and its binding are `SN33`'s (`:201`) |
| 11 | `socket-of` and the service | DEFERRED(`shrednet/SN40`): Shape S1 | `SN39` question 11 (`:285`). `socket-of` lands in this module, since `N54` keeps constructors in the producing module: `SN40`'s element `E394` appends it, with the arm spellings `mark-alg-word` and `mark-chunk-word`, after `E385` lands (§8); `E391` appends `SN21`'s three mark defs after `E394` (§9) |
| 12 | The write bound across parcels | DEFERRED(`shrednet/SN17`) | a give longer than one payload is assembled by `SN17`'s verbs (`docs/arcs/shrednet-arc.md:185`). Its sink reads `mark-size` before accepting and bounds every write at it in `K5`'s measured form (P7, P10, `docs/arcs/parts/crypto-primitives-K5.md:106`, `:109`). The bound is the same in both forms, so `SN32` changes nothing there. `mark-check` judges bytes in hand |
| 13 | What of a mark crosses the wire | DEFERRED(`shrednet/SN17`) | the ask's grammar is `SN17`'s (`docs/arcs/parts/shrednet-SN12.md:248`). This row supplies the 24 B form (`mark-digest-bytes`), its parse (question 6) the comparison a holder needs (`mark-digest-same`), and the one order its maps key by (`mark-digest-cmp`, §8). `SN21`'s 34 B wire mark, `enc-mark` and `dec-mark`, and its party parse `party-digest-of` (`docs/arcs/parts/shrednet-SN21.md:273-274`) land in this module by `E391`'s append, after `E394`'s (§9). Which arm a bare name is read under while two arms of one carrier live is `records/author-calls.md:716` (`K28` Q8), not reached while one arm lives (`SN39` question 4, `:278`) |
| 14 | Build order | RESOLVED: after `E341` (the directory and the kind), `E342` (the name check) and `scriba/S16` (the editor's `Mark` renamed) | `docs/arcs/parts/shrednet-SN41.md:236`; `SN39` question 12 (`:286`) |
| 15 | The width | RESOLVED: 24 B in both forms | `SN39` question 5 (`:279`) |
| 16 | The digest comparison's time | RESOLVED, limit: variable time | the insecure form holds nothing secret (`docs/goals/own-web.md:125`); the secure comparison is `E217`'s at `SN32` |
| 17 | The printed form of each part | DEFERRED(`shrednet/SN40`) | `SN40` gives each part one printed form through `lib/surface/pretty.chiral` (`docs/arcs/shrednet-arc.md:208`) |
| 18 | The mark bank | RESOLVED: residue, outside this row's write scope | `SN39` residue 9 (`:352-354`) and `docs/arcs/parts/crypto-primitives-K5.md:39-44` name it owed; this run writes one file. The orchestrating session opens it through `doc.py new-bank` |

No NEEDS-AUTHOR question opens. `:793` is applied at its subject: the party
and the socket are marks.

## The position: Shard 4, the parser and decoder, at the mark's parse and check

[[banks/attack-position]] Shard 4 is swept for `dec-parcel`
(`docs/banks/attack-position.md:326-354`). Its classes read here at two sites:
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
| read past the input | 125 (`:108`), 126 (`:109`) | gate: the length test precedes every `bget`, since `bget` reads past its buffer unchecked (`docs/definitions/bug-classes.md:54`); `mark-check` reads the bytes only through `fnv1a`, which stops at `blen` (`lib/protocol/apc.chiral:127-129`, lifted unchanged to `prelude/fnv1a`) |
| wrong byte order | 198 (`:173`) | gate: little-endian by question 3, fixed by V1 against an independent value whose eight bytes differ; mutant K1 |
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
  `| E<NN> | **The insecure mark: a value's address is a typed record of alg, digest, size and chunk, checked against the bytes it names, and a party and a socket are marks.** lib/protocol/shrednet/mark.chiral, CryptoForm first per E341: (Mark l) with alg a closed sum (MarkAlg l) whose one arm is fnv1a-64, computed by fnv1a, lifted unchanged from lib/protocol/apc.chiral into its own crossing-free module lib/prelude/fnv1a.chiral, which apc.chiral then imports, so the mark module names no crossing and the tree holds one FNV-1a-64, a 24 B (MarkDigest l) holding FNV-1a-64's 8 bytes little-endian then 16 zero bytes, size refined non-negative, chunk a (Chunking l) whose one arm is ch-whole; mark-of over a value's bytes; mark-check comparing the byte count against size before recomputing the digest and answering mc-held with the bytes, mc-short, mc-over or mc-mismatch, the arms of E217's check; mark-digest-of parsing exactly 24 B with a zero tail and answering none otherwise; (Party l) and (Socket l) one field over (Mark l), party-of over the key's self-asserted bytes, socket-of left to shrednet/SN40 with the service; one constant per part, mark-crypto-form, party-crypto-form, socket-crypto-form; no module outside this one names an alg or chunk arm, by census. shrednet/SN32 replaces the arm and the check's body in this module alone | primitive | none pinned; FNV's specification owed research | internal | requirements 4 and 5 of the shrednet arc; shrednet/SN39 fixed the shape (Shape D, K1); OCI's content descriptor carries size beside the digest and checks it first (FD-52); FD-118 pins the self-certifying name the party's mark is | SH |`
- **Ledger row:**
  `| E<NN> | mark | design | the insecure mark: MarkAlg (fnv1a-64), Chunking (ch-whole), MarkDigest (24 B), Mark, MarkChecked (mc-held, mc-short, mc-over, mc-mismatch), Party, Socket, mark-of, party-of, mark-size, mark-digest-get, mark-digest-bytes, mark-digest-of, mark-digest-same, mark-check, party-mark, socket-mark and three index constants in lib/protocol/shrednet/mark.chiral; fnv1a-go and fnv1a lifted from lib/protocol/apc.chiral into lib/prelude/fnv1a.chiral, which apc.chiral imports; the judge prog/gate-mark.chiral and front end tools/test/mark.sh; rows V1 to V3, C1 to C5, P1 to P4, R1 to R3, A1, A2a, A2b, B1, the arm census N1; run mutants K1 to K7 | shrednet/SN16, E341, E342, scriba/S16, E112, shrednet/SN17, shrednet/SN32, shrednet/SN40, enforcement/N54 | SH |`
- **The gate's rows**, for the SPEC: V1 `mark-of` over three inputs (empty, one byte, six bytes) gives 24 B whose first 8 equal `fnv1a`'s `I64` little-endian and an independent re-computation, the rest zero; V2 `size` equals the input's length; V3 `party-of k`'s digest equals `mark-of k`'s. C1 the exact bytes are `mc-held`; C2 one byte short is `mc-short`; C3 one byte over is `mc-over`; C4 equal length, one byte changed, is `mc-mismatch`; C5 the party's mark checked against the key's bytes is `mc-held`. P1 a digest's own 24 B parse to a digest `mark-digest-same` to it; P2 every length 0 to 25 but 24 is `none`; P3 24 B with any one tail byte set is `none`; P4 totality over those inputs. R1 a value's mark at a `Party` seat, R2 a party at a `Socket` seat, R3 a party wrapped over a mark made at `mark-crypto-form`, each refused at load (`SN39`'s Q2 to Q4). A1 a def generic in the index reads all three kinds at their constants. A2a a program importing `prelude/fnv1a` alone and calling `fnv1a` compiles under a profile whose port set is empty, `(ports)` with no `(total)` (probe F1's form); A2b a program importing the mark module alone and calling `mark-of` and `mark-check` compiles under the same profile. B1 `block-id (r-hole "x")` through the repointed `protocol/apc` equals `4553fb18180aaafe`, an independent FNV-1a-64 of `1:x` (probe F3), and the suite's existing `protocol/apc` rows hold as before: `tools/test/row.sh`'s bare root (`:331`), its check of `apc.chiral` and of `t6_apc_roundtrip.prog` (`:346`, `:351`) and its mutants M6 and M7 (`:366`, `:390`), `tools/test/samples/e174_row.prog`, and `tools/test/guard-audit.sh`'s mutants M11 to M18 on `apc.chiral` (`:134-140`), whose needles (`tools/test/samples/e314/mut/M11.old` to `M18.old`) are decode defs outside the lines the step moves. N1 the arm census, zero. Mutants: K1 big-endian FNV bytes (V1 red), K2 the tail test dropped (P3 red), K3 the size test dropped (C2, C3 red), K4 the digest test dropped (C4 red), K5 a fixture outside the module casing `fnv1a-64` (N1 red), K6 `lib/prelude/fnv1a.chiral` importing `protocol/render` (A2a and A2b red, the refusal of probe K6n); K7 the mark module importing `protocol/apc` for `fnv1a` in place of `prelude/fnv1a` (A2b red, G1's refusal), the defect the first audit found, kept falsifiable under F2.
- **Size:** about fourteen files and 560 lines, on `E354`'s gate pattern.
  `lib/protocol/shrednet/mark.chiral`, about 105: seven data, three constants
  and eleven defs, the probe's face being 90. `lib/prelude/fnv1a.chiral`,
  sixteen lines, new. The judge, about 250; the front
  end, about 50; about ten fixtures of 10 to 20 lines; one phase line in
  `tools/test/run-tests.sh`. The module uses no `bslice`, so Phase 116 gains no
  verdict (`records/bounds-census.md:3-11`). No compiler generation.
- **The `apc.chiral` edit,** part of this element's change and its first
  step, before the mark module: in `lib/protocol/apc.chiral`, add
  `(import "prelude/fnv1a")` after `:15`; delete the two `declare` lines
  `:43-44` and the constants comment and defs `:123-130`, the comment moving
  to the new module's header; `:122`'s heading stays over `hex16` and
  `block-id`, whose bodies are untouched. B1 and the existing `protocol/apc`
  rows gate the step; none of `apc.chiral`'s five importers names `fnv1a`
  (§2), so none changes.
- **Opened rows:** none.
- **Residue for the orchestrating session:** for `E340`'s lane
  (`lowering-and-emit/LE53`), homed here and not edited: its SPEC's seat
  imports `prelude/fnv1a`, `kh-fnv-str` becomes `fnv1a` over `str->bytes`,
  `kh-fnv-go` is dropped, and the §2 row at
  `docs/elements/specs/E340-hashed-keyed-map-with-seat-SPEC.md:105` and the
  step at `:203-204` change with it, `kh-golden` keeping its stem by choice;
  `docs/arcs/parts/lowering-and-emit-LE53.md:334` (§5 row 3) and
  `docs/banks/map-and-hash.md:127`, `:238` read the seat's copy as forced and
  are answered by §5's call; the lift lands with this element's build, so
  `E340` building first keeps its copy until then and switches after. the mark bank (question 18); the
  FNV specification pinned by a `research` run before the SPEC fixes V1's
  golden values, with Go's `hash/fnv` as the home's precedent; CWE 328 for
  [[bug-classes]]; the checker reads `fnv1a-go`'s count up to `blen` as no
  measure (probe F1t), so a `(total)` profile over any `fnv1a` importer is
  refused, `apc.chiral`'s form included, for the totality line. `SN39`'s residue items 1 to 9
  stand as that design lists them.
- **Related:** [[arcs/shrednet-arc]] `SN1` (`E341`), `SN10` (`E354`), `SN12`,
  `SN17`, `SN21`, `SN32`, `SN33`, `SN39`, `SN40`, `SN41` (`E342`), `SN44`;
  [[arcs/crypto-primitives-arc]] `K5` (`E217`), `K28`; `scriba/S16`; `E112`.

Every `E#` named here is already minted.

## 7. Design audit, 2026-11-22

⚑ This audit passed the call with Shape F3, the module-internal copy. On
2026-11-22 the call moved to Shape F2, `prelude/fnv1a` (records SN-15), and
the status went back to `draft`: the PASS below covers the design before that
amendment. The re-audit below covers the amendment.

### Re-audit of the amended call, 2026-11-22

**PASS** after four FIXes. No author-tier FLAG. Not minted, by the dispatch.
Scope: §2's rows the revisit added or changed, the revisit's probe table,
Shapes F2 and F3, question 4 and the call, §6's catalog and ledger rows, gate
rows A2a, A2b and B1, mutant K6, the `apc.chiral` edit and the residue. A
word diff of the design from `214d7800` to `ab19e271` moves nothing outside
those: Shapes A and S1, the face's types, questions 1 to 3 and 5 to 18, the
position table and the other gate rows read as audited.

- **Citation truth.** Every `file:line` the revisit added was opened at
  `cc9e52d1` and holds: `apc.chiral`'s declares `:43-44`, comment `:123-125`,
  defs `:126-130`, the last import `:15`, the netstring `:71`;
  `bin/chirality-resolve.sh:217` returns on a key already seen; `MAP.md:113`;
  every module under `lib/prelude/` but `prelude/prelude` binds no extern and
  declares `(module prelude/<name> (cat A) …)`; `PRINCIPLES.md:152-158`,
  `:160-163`; `E340` SPEC `:105`, `:203`; `LE53.md:334`;
  `map-and-hash.md:127`, `:238`. FIX: `protocol/apc` has a fifth importer, the
  bare root `tools/test/row.sh:331` writes, so §2's row and §6's step count
  five (none names `fnv1a`; grep of `fnv` over `lib`, `prog`, `tools` matches
  only `apc.chiral`). FIX: `block-id` is `:141-147`. The golden values hold
  under an independent recomputation: FNV-1a-64 of `a` is
  `0xaf63dc4c8601ec8c`, of `1:x` is `0x4553fb18180aaafe`, and the offset basis
  `0xcbf29ce484222325` read as an `I64` is `-3750763034362895579`. No `FD` row
  pins the FNV specification yet (grep of `records/findings.md` for `fnv`,
  `fowler`, at the end of this run), so the owed research stands.
- **Phantom feature.** None. `lib/prelude/fnv1a.chiral` does not exist; the
  one FNV-1a-64 built is `apc.chiral`'s, and `E340`'s copy is specced, not
  built.
- **Shape honesty.** F1, F2 and F3 are three shapes, each costed. F2's two
  claims are measured again at `cc9e52d1` through `tools/contain/contain.sh`
  under a 1536 MB cap, over a scratch root holding the sixteen-line module:
  probe F1's program emits 74,111 B and exits 140 (peak 19 MB), and with the
  module importing `protocol/render` it is refused with G1's `put` message
  (peak 13 MB). F3's three-copy count holds (`apc.chiral:126-130`, the copy,
  `E340` SPEC `:203`).
- **Decision discipline.** Question 4 is RESOLVED on cited files and
  measurements; it reopens no other question, and the author ruling at
  `:793` is untouched. The `E340` change is homed as residue for its lane,
  not edited, and names the files and lines that move.
- **Mint packet.** Band `UNASSIGNED`; every `E#` minted. FIX: B1's existing
  rows named one `row.sh` line; it now names the bare root, the two checks and
  M6, M7 in `row.sh`, and `guard-audit.sh`'s M11 to M18, whose needles sit in
  decode defs the step does not move, so the step breaks no mutant's edit.
  FIX: retargeting K6 to `prelude/fnv1a` left no mutant for the defect the
  first audit found, the mark module importing `protocol/apc`; K7 restores
  it (A2b red) and the ledger row runs K1 to K7. A2a's form matches probe F1,
  and K6 makes A2a and A2b red, as measured. Probe F3 deleted `:122` as well;
  the step keeps it, a comment, so no emitted byte differs.
- **Position sweep.** Unchanged by the amendment. The read-past row now cites
  the lifted function, which stops at `blen` as before.
- **Prior art.** As before: FD-52 and FD-118 hold; the FNV specification and
  Go's `hash/fnv` as the home's precedent are owed research before the SPEC
  fixes V1's golden values.

**PASS** after FIX. No author-tier FLAG. Not minted, by the dispatch; the
roster row stays `designed` until the session runs the mint.

- **Citation truth.** FIX, the load-bearing one: §2 and Shape F1 read
  `apc.chiral` as naming no crossing, so that `E261` charges nothing
  (`lib/protocol/apc.chiral:12-13`). The header's next line names a `=>`, and
  the import loads `render.chiral`, which imports the port façade and calls
  `put` (`lib/protocol/render.chiral:2`, `:506`). §2 gains the rows for
  `render.chiral`, `E261`'s scope and `E340`'s copy. FIX: `K5`'s check arms are
  `:220-224`, not `:219-224`, in §2 and question 5. FIX: the `dec-parcel`
  table is `docs/banks/attack-position.md:326-354`. FIX: the OCI pins are cited
  by pin key, `OCIDESC:34-35`, `:37`, `:110`, as FD rows and this design's
  other pins are. FIX: the prior-art grep for the FNV specification did match
  files, all passing mentions or RFCs with Eastlake as author; the paragraph
  now says so and that no `FD` row pins it. Every other `file:line` in §1,
  §2 and §5 was opened and holds. Tier, arc-wide and not this design's to
  close: like `SN12` and `SN42`, it cites `.planning/REACH-MODEL.md` as the
  reach model's only statement.
- **Phantom feature.** None. `lib/protocol/shrednet/` does not exist, the only
  `(data Mark` is scriba's (`prog/scriba/mark-region.chiral:20`), `E217` has no
  SPEC, and [[banks/wire]] lists `Mark` absent. The bank refraction does show
  a second FNV-1a-64 planned, `E340`'s `kh-fnv-str` over a `Str`, a seat whose
  hash may change (`docs/banks/map-and-hash.md:125`, `:127`); it serves no wire
  form and is not this row's to reuse.
- **Shape honesty.** FIX, the FNV source and the call. Probes G0 to G3 measure
  it: importing `protocol/apc` is refused under a profile without `put` (G1)
  and emits only once `put` is listed (G2), so F1 fails requirement 2. F2's
  claim of one FNV is false beside `E340`'s copy. F3 gains its forced stem and
  is chosen: no edit outside the producing module at build or at `SN32`, the
  route `E340`'s audited SPEC takes, and it emits under an empty port set (G3).
  The carrier and socket shapes are three and two distinct shapes, each
  costed.
- **Decision discipline.** FIX: question 4 cites the probes, `E261` and
  `E340`; question 18 carried no disposition from the set and reads
  RESOLVED as residue. Questions 11, 12, 13 and 17 defer to rostered rows
  (`SN40`, `SN17`), as `SN39` question 11 did. No NEEDS-AUTHOR was open.
  `SN39` is not reopened: Shape D with K1, the 24 B width, the kinds over one
  record, the census and question 11's deferral stand as written, and the
  carrier and byte order are the two things its question 5 left here.
- **Mint packet.** Band `UNASSIGNED` matches the arc. FIX: the catalog row
  names the module-internal copy; the ledger row and gate gain A2, an empty
  port set over the module, and mutant K6, the `protocol/apc` import, so the
  defect found here has a falsifier. Every `E#` named is minted.
- **Position sweep.** Shard 4's eight classes are answered. FIX: CWE 198, wrong
  byte order, joins the table, since question 3 decides it; held by V1 and K1.
  No row is added to [[banks/attack-position]]: the table lives here.
- **Prior art and research.** FD-52 (OCI's `size` checked first) and FD-118
  (the self-certifying name) hold. The FNV specification has no pin and no
  `FD` row (grep `records/findings.md` and `.planning/sources/` for `fnv`,
  `fowler`, `eastlake`), so one `research` run is owed before the SPEC fixes
  V1's golden values.

Next step: the mint, `python3 tools/pack/pack.py shrednet/SN16 --mint`, run
by the session. The build waits on `E341`, `E342` and `scriba/S16`.

## 8. ⚑ Revisit SN-25, 2026-11-22: the digest order, and what `E394` appends

⚑ The face gave a digest equality alone, `mark-digest-same`, and question 13
supplied *"the comparison a holder needs"* and no order. `SN17` (`E391`)
decision 9 asks this module, which alone knows the layout, for a total order
over `MarkDigest` (`docs/arcs/parts/shrednet-SN17.md:241`, residue 2 at
`:431-434`), and keys its asker's `Asked` by it (`:272`); `SN18` (`E381`) keys
its four maps, the hold `held` among them, by a digest under it and asks for no
comparator over `Mark` (`docs/arcs/parts/shrednet-SN18.md:308-312`, §8 at
`:623-634`; records SN-21, SN-24). The face gains `mark-digest-cmp` (`:366`)
and imports `prelude/ord` for `Ord` (`:344`): byte count first, the shorter
before, then byte by byte from byte 0 as stored, each byte unsigned. Over the
24 B every made or parsed digest has, that is bytewise, byte 0 the FNV word's
low byte (question 3), so it is not the word's numeric order; no consumer reads
one. It reads every byte, so `SN32`'s secure arm keeps it. Prior art: NDN's
canonical order of a name component, the implicit digest component among them,
is the same, shorter first and then memcmp over unsigned octets (NDNNAME:137,
:138, pinned with FD-241's set). The text, its rows O1 to O3 and mutants K9
and K10 are `E385`'s SPEC §7.

⚑ Question 11 read *"`SN40` is open with no design"*. `SN40`'s element
`E394` (SPEC audited at `cbb9cdb1`) appends `socket-of` and the two arm
spellings `mark-alg-word` and `mark-chunk-word` to this module after `E385`
lands, and moves Phase 174's exempt count from 6 to 8 in that commit
(`docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md:167-200`).
Question 8 holds: both spellings case their arm inside this module. `E385`'s
SPEC names them as a follow-on and builds none.

Lines 1 to 597 still number 597, each edit in place. Inside the face, the
signatures before `mark-digest-cmp` sit one line higher (`:359-365`), within
the range cited as `:354-369`; every other line holds.

## 9. ⚑ Revisit SN-38, 2026-11-22: `E391` appends `SN21`'s three mark defs

⚑ §8 named `E394` as the one element appending to this module. `SN21`
(`E402`) decisions 3 and 4 (`docs/arcs/parts/shrednet-SN21.md:273-274`) put the
34 B wire mark, `enc-mark` and `dec-mark`, and the parse at the party part,
`party-digest-of`, in this module; revisit SN-34 (`records/shrednet.md`;
`docs/arcs/parts/shrednet-SN17.md` §14 at `:1101-1207`) gives their build to
`E391`, whose Step 2a appends them after `E394`'s text and moves Phase 174's
exempt count from 8 to 12 in that commit
(`docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:769-805`).
The count moves 6 to 8 at `E394`'s commit and 8 to 12 at `E391`'s; `E385`
builds none of the six appended defs and `E402` none of them. Question 8
holds: the four arm atoms `enc-mark` and `dec-mark` add sit inside this module. Question 13
(`:392`) and question 11 (`:389`) name the append; `E385`'s SPEC §8 carries
the needle and census readings. Prior art: `E394`'s paired append, the tree's
precedent; FD-241's Bitswap reading is SN-34's and bears on `E391`'s codec.

Lines 1 to 629 still number 629, each edit in place. Status stays `audited`,
as SN-25 left it: no shape, question disposition or face line moves.
