---
row: crypto-primitives/K77
arc: crypto-primitives
title: "the output budget check: a native judge holds every primitive output to its line in the wire bank's Shard 6 field table, the one budget table `E355` also reads; the outputs are enumerated from outside the table (every value of `E207`'s three label sums through a witness with a total case per sum, every `.chiral` file under `lib/crypto/` by the front end's listing; ⚑ 2026-11-22, CP-96: through `blob-owner`'s extents until PRB-235, §8), each named by one row of a new output map in the same shard that points at a field row or says `none (<reason>)`; red on a size outside its line, an output or module with no row, a row whose output is gone, a line that names no field row, and a measured output that departs from its stated size"
kind: tool
origin: new
req: 7
status: audited
updated: 2026-11-22
---

# crypto-primitives/K77: the output budget check

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> `pack.py crypto-primitives/K77 --start` scaffolded this file and moved the
> roster row (`docs/arcs/crypto-primitives-arc.md:1458`) from `open` to
> `designed`. Nothing is built until the memopts track finishes; this design is
> for a later wave.

## 1. The obligation

- **The row** (`docs/arcs/crypto-primitives-arc.md:1458`): each primitive's
  output size held to its line in the wire budget, failing on a departure and
  on an output with no line.
- **Serves:** requirement 7 of [[arcs/crypto-primitives-arc]], its third
  observable, *"each primitive's wire output is a stated number checked against
  §12's budget table rather than read off the implementation"*
  (`docs/arcs/crypto-primitives-arc.md:150-154`), and its 2026-10-03 amendment,
  *"a gate row fails a primitive whose stated output exceeds its field's line,
  and a field with no line has no budget until the reach model writes one"*
  (`:161`). The position declaration and the forwarding-path refusal, the
  requirement's first two observables, are `crypto-primitives/K33`'s.
- **Goal:** [[goals/own-web]], condition 4, the primitives.

## 2. What the tree holds

Measured in the working tree 2026-11-22 at HEAD `f8c04200`. No probe was run:
every fact below is a reading of a file.

**Bank.** [[banks/wire]] Shard 6, *the wire budget per medium, and `H`*, state
DECISION (`docs/banks/wire.md:245`). Its What line names requirement 7's gate
(`:262-265`), its Home line moves the budget to *"The parcel budget tables at
the end of this file, `E355`'s authority"* with the pricing left in
`.planning/REACH-MODEL.md` §12 (`:266-267`), and its Build-state names this row
(`:268`). The tables sit at `:828-867`: the field table, header `:831`, nine
rows `:833-841`; the profile table, header `:843`; the grammar, `:859-867`. ⚑ *2026-11-22: since §6 items 1 and 2 landed, the field table runs `docs/banks/wire.md:831-843` (twelve rows), the output map `docs/banks/wire.md:871-914` (lead-in `:871`, header `:873`, 25 rows `:875-899`, grammar `:912`, count note `:914`), and the Build-state line `docs/banks/wire.md:268` names `E407`.* ⚑ *2026-11-23: the map holds 36 rows `docs/banks/wire.md:875-910`, the eleven labels of `docs/elements/specs/E207-domain-separator-SPEC.md` §8 and §10 appended at its end.*
Shard 7 holds the seals per site (`:275-305`), Shard 8 the name and commitment
(`:307-330`), Shard 1 the position classes requirement 7's other observables
read (`:107-143`).

**Where the budget table lives, and who owns it.**

| what exists | where | rung | reached by |
|---|---|---|---|
| requirement 7's gate sentence, naming *"the table at `.planning/REACH-MODEL.md:616-650`"* | `docs/arcs/crypto-primitives-arc.md:161` | DESIGNED | nothing |
| the reach model's field table, its pricing: per-hop MAC `16 B` with `8 B truncated` in the shrink column, the blinding element `32 B classical`, the payload and the end-to-end tag on one line, a mark's digest `24 B` with *"24 B at the seam and 16 B keyed"* in the shrink column; the pair field at the file's end | `.planning/REACH-MODEL.md:618-626`, `:860` | DESIGNED, prose | nothing |
| the reach model's per-primitive sizes, labelled *"Sizes, from memory"*: hash `32 B out`, KEM `~1.1 KB ciphertext, ~1.2 KB public key`, AEAD `16 B tag, 12 B nonce`, KDF `32 B out`, signature `~3.3 KB` | `.planning/REACH-MODEL.md:517-522`, `:528-533` | DESIGNED, prose | nothing |
| the field table in the bank, each row citing its reach-model line and ruling, read by `E355` under a stated grammar; `none (<owner>)` rows carry their figure as prose that the check does not read | `docs/banks/wire.md:831-841`, `:859-867` | DESIGNED | `E355`, specced |
| the parcel budget check: arms of `ParcelField` from source, widths through a witness compiled as the judge's child, admitted widths from the bank's field table; rows B1 to B8, mutants MS1 to MS9 and MT1 to MT8 | `docs/arcs/parts/shrednet-SN11.md:196-202` (the three homes), `:204-221` (decisions), `:233-280` (the gate) | audited design; `E355` SPEC `audited` (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:6`); ledger `design` (`docs/elements/ledger.md:608`) | nothing built |
| SN11 leaves this row's gate to the crypto arc: *"Shape B's field table can carry it later by naming a primitive per row"*, and reports requirement 7's re-point to the bank as owed | `docs/arcs/parts/shrednet-SN11.md:223-226`, `:362-368` | audited | none |
| `E355`'s field-table parser held in its judge, over `pin-text`'s line index | `docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:74`, `:77` | SPEC | nothing built |

**SN11's witness pattern, concretely.** The judge imports prelude, ports,
runtime and evidence modules only (`records/author-calls.md:545`;
`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:77`). The
subject's numbers come from a witness that imports the subject, is compiled by
the compiler under test as the judge's child, and prints each value
(`docs/arcs/parts/shrednet-SN11.md:196-202`, decision 1 at `:206`). The witness's
`case` over the enumerated sum has no `_` arm, so a new arm is refused at
compile and the gate reddens (decision 6, `:211`; `lib/typing/diag.chiral:487`).
The set of things judged is read from outside the budget table, so a missing row
is a failure (decision 4, `:209`), and a row naming nothing is a failure too
(decision 5, `:210`). A table not found or no rows read is red, and later rows
are not judged under a red first row (decision 12, `:217`).

**Which outputs have a size, and where each is stated as a checkable value.**

| output | size | where it is stated | rung |
|---|---|---|---|
| the three label sums and their `L`: `DigestUse` `g-commit` 512, `g-seam-name` 192; `DeriveUse` `d-link`, `d-route`, `d-slice a` (three), `d-epoch`, `d-commit`, `d-ratchet p` (two) 256 each; `DuplexUse` `x-seal t`, `x-tag t` at `tag-bits t` (64 or 128), `x-keystream` 0, `x-wrap` 128, `x-name` 128 ⚑ *2026-11-23: `DigestUse` gains `g-log-link` 512 and `g-log-agg` 128, `DeriveUse` gains `d-log k` (three), `d-epoch-mode m` (three) and `d-child m` (three) at 256, `docs/elements/specs/E207-domain-separator-SPEC.md` §8 (`:694-698`) and §10 (`:1004-1007`)* | eighteen values (⚑ *2026-11-22: sixteen until `d-ratchet rs-node` and `rs-next` joined, `docs/elements/specs/E207-domain-separator-SPEC.md:459`*; ⚑ *2026-11-23: twenty-nine, eighteen until CP-103, twenty-three until CP-108, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*) | `digest-bits`, `derive-bits`, `duplex-bits` by total `case`, `docs/elements/specs/E207-domain-separator-SPEC.md:96-98`, `:102-104` | `E207` SPEC `audited`, unbuilt (`:6`) |
| the same eighteen values (⚑ *2026-11-22: sixteen until the two `d-ratchet` values*; ⚑ *2026-11-23: twenty-nine, eighteen until CP-103, twenty-three until CP-108*) held against the rulings, as the judge's expected column | `docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:121-133`; the witness `table.chiral` printing `<arm> <L>`, `:109-114`, and `cover.chiral`'s total case per sum, `:115-120` | `E212` SPEC `audited` (`:6`), unbuilt |
| the sites per label: the per-hop check on a packet `x-seal t64`; a compartment, a disk block and the record `x-seal t128`, and a parcel's payload end to end under it too, the row `records/author-calls.md:696` contradicts (drift 5); a wrapped key `x-wrap`; a keyed name `x-name`; the seam name `g-seam-name`; the commitment `g-commit`; derived keys and the key-committing block `d-*`; memory and inter-piece sites `x-tag t64`, `x-tag t128`; a keystream | | `docs/arcs/parts/crypto-primitives-K27.md:139-154` | specced as `E212` |
| the seam name 24 B and the keyed name 16 B, parsed at exactly those lengths | 24 B, 16 B | `docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:56`; ruled `records/author-calls.md:638` | `E217` SPEC `blocked` (`:6`, `:16`) on a design revisit |
| the commitment, held once per published value in the signed publication record | 64 B | `records/author-calls.md:638`; `docs/banks/wire.md:313-318`; `crypto-primitives/K50` (`docs/arcs/crypto-primitives-arc.md:848`) | designed, unminted |
| the duplex's tags, `τ/8` bytes from the label | 8 or 16 B | `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:122` | `E244` SPEC `audited` (`:6`), unbuilt |
| the key-committing block at the lock and compartment seals alone | 32 B | `docs/arcs/parts/crypto-primitives-K19.md:204-206`, ruled `records/author-calls.md:701` | designed |
| the built pair: the seal appends a 16-byte tag; the open strips 16 | 16 B | `lib/crypto/poly1305.chiral:212`, `:217`, `:250`; RFC 8439's rows in `E254`'s gate | IMPLEMENTED, Phase 31 (`tools/test/run-tests.sh:376`) |
| the pair's nonce, an input of 12 bytes the seal takes from its caller, carried by no parcel field | 12 B | `lib/crypto/poly1305.chiral:4`, `:217-218`; the parcel's six arms (`docs/banks/wire.md:833-840`); kept off the wire as a counter both ends hold by `K47`, `designed`, `unminted` (`docs/arcs/crypto-primitives-arc.md:703`), its counter `K30`'s | IMPLEMENTED; an input, no output of the pair |
| the KEM: ciphertext and public key | unruled; ML-KEM-768's 1088 B and 1184 B pinned as one candidate | `crypto-primitives/K7` and `K10` rows, state `open`; `records/findings.md:1087` (FD-50) | no module |
| the signature | unruled; `~3.3 KB` from memory, family open | `crypto-primitives/K8`, `K9`, state `open`; `.planning/REACH-MODEL.md:522` | no module |
| the PAKE's messages | unruled; construction open | `crypto-primitives/K12`, `designed` | no module |
| the wide-block peel | unruled; construction open | `crypto-primitives/K26`; `docs/banks/wire.md:290-292` | no module |
| `K47`'s window identifier | 16 bits, *"`K47`'s working value"*, no label in `E207` | `docs/arcs/parts/crypto-primitives-K27.md:154`; `E212` SPEC non-goal `:45-46` | unminted |

**The built modules.** `lib/crypto/` holds `chacha`, `keccak-p`, `poly1305`,
`prim`, `shamir`, `shamir-refresh` (measured by `ls` this run). Of their
outputs only the pair's tag has a wire site today, the parcel's end-to-end tag
(`records/author-calls.md:696`; `docs/banks/wire.md:276-282`;
`shrednet/SN30`, `docs/arcs/shrednet-arc.md:198`).

**Readers the tree already has.** `lib/evidence/blob-owner.chiral` reads a
resolved blob into keyed extents, the reader `E214`'s census and `E219`'s run on
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:99-100`;
`docs/elements/ledger.md:490`). `E214` adds a send exit and a receive exit per
keyed module, each over its `Wire` record
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:24-28`,
`:161-162`, `:206-207`); the label on an exit is generic, so the exit marks
where bytes leave and does not name which label leaves. ⚑ *2026-11-22: `blob-owner`'s keys are told by in-band markers a module can forge or swallow (`records/lenses/problems.md:3104`, PRB-235; the boundary held on `records/author-calls.md:830`, unreviewed). This gate no longer reads it (§8).*

**A record field at a concrete label index** is refused at load:
`(data Frame () (frame (tg (Tag (x-tag t128))) (body I64)))` reads `load:
data-group: unknown name t128`, homed beside `checker-core/CK60`
(`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:57`).
So a parcel slot's type cannot name the label that fills it today.

**The gate form.** Every gate is chirality (`records/author-calls.md:546`), every
comparator ported (`:547`), a judge is a raw `.chiral` module with its crossings
from a `.port` (`:698`), on `E208`'s floor built by `tools/test/judge.sh`'s
`judge_build`, the form SN11 takes (`docs/arcs/parts/shrednet-SN11.md:219`).

**Ledger rung.** `E207`, `E212`, `E214`, `E244`, `E355` all `design`; `E217`
`design` with its SPEC blocked; `E219` `built` (`docs/elements/ledger.md:478`,
`:483`, `:488`, `:490`, `:497`, `:608`).

### Prior art

`records/findings.md` FD-50 (`:1087`) is on point for the inputs: it confirms
every post-quantum size the reach model labels from memory against the primary
standards, finds all four profiles total to the byte, and finds that no ML-KEM
parameter set fits the radio row at any hop count. That is the departure this
gate will report once a KEM module lands against the blinding element's line.
FD-95 (`:3629`) carries the basis for a 64-bit duplex tag, the 8 B per-hop
check. Queries of `records/findings.md` for `wire budget`, `output size`,
`size budget`, `budget table` and `output length` found nothing else on point
(FD-51 at `:1153` is an inliner's budget; the row at `:371` is output-length
typing in Idris). **Owed research, unpinned, shared with SN11** (`shrednet-SN11.md:82-88`):
how deployed systems hold a declared output or field width to a budget written
in a separate human document (C11 `_Static_assert` over `sizeof`, Linux
`BUILD_BUG_ON`, Rust `const` assertions, Kaitai Struct, ASN.1 PER), and whether
any compares against a document rather than a number beside the code.

## 3. The delta

1. **No check holds a primitive's output to a line.** `E355` holds parcel field
   widths; `E212` holds each label's `L` to its ruling; neither reads which
   output fills which line, so a label whose `L` moves inside its ruling's
   reach, or a new module with a large output, reaches the wire unjudged.
2. **No enumeration of outputs against the table.** Nothing states, per label
   value or per crypto module, whether its output travels and on which line,
   so "an output with no line" has no failure.
3. **Missing lines.** The keyed name (16 B, `:638`) has no row: the bank's mark
   row admits 24 B only (`docs/banks/wire.md:841`), though the reach model's
   line names both (`.planning/REACH-MODEL.md:626`). The commitment (64 B,
   `:638`) travels in the publication record and has no line anywhere.
4. **Unreadable figures.** The two `none` rows this gate needs carry their
   figure as prose with a parenthetical (`docs/banks/wire.md:838`, `:841`),
   which `E355`'s grammar leaves unread (`:861-863`).
5. **No shared reader.** `E355`'s parser of the field table is planned inside
   its judge (`E355` SPEC `:74`); a second gate over the same table would write
   a second parser of one grammar.

**Verdict:** a real delta, one element wide.

## 4. The shapes

**The gate form: settled.** A native judge on `E208`'s floor, front end
building and listing only, its import closure holding no crypto module, the
subject's numbers read through a witness compiled as its child
(`records/author-calls.md:545`, `:546`, `:698`; `docs/arcs/parts/shrednet-SN11.md:206`, `:219`).

**Where an output's size comes from: settled.** For a labelled output it is
`L` from `E207`'s `*-bits` (`docs/elements/specs/E207-domain-separator-SPEC.md:102-104`),
the one statement in code, which `E212` holds to its ruling. A size written into
this gate's table or judge would be a second statement of `E207`'s numbers.
That the bytes a primitive emits equal `L/8` is each primitive's own gate's:
`E212` G6 asserts 8 and 16 for tags (`E212` SPEC `:162-164`), `E217` parses at
exactly 24 and 16 (`E217` SPEC `:56`). An unlabelled output has no `L`; the
pair's tag is stated only as literals (`lib/crypto/poly1305.chiral:212`,
`:250`).

**One budget table or two: the first call, four shapes.**

### Shape A: fold the outputs into `E355`

- **Form.** `E355`'s judge also reads the crypto outputs, one judge over one
  table.
- **Costs.** A crypto-arc verdict inside a shrednet element whose subject is
  `parcel.chiral`; `E355`'s SPEC is audited and its B1 to B8 assume one
  subject. Every red has two possible owners, and `E355` then waits on
  `E207`. The keyed name, the commitment and every off-parcel output are no
  parcel field, so its arm-keyed grammar has nowhere to put them.
- **Forbids.** A second judge; nothing the budget needs.

### Shape B: one budget table, two gates, and an output map beside it

- **Form.** The bank's field table stays the one statement of what each line
  admits, read by `E355` and by this gate through one shared reader in
  `lib/evidence/`. Shard 6 gains a second table, the output map, appended after
  the grammar: one row per enumerated output, naming a field row by its `field`
  cell or `none (<reason>)`, and for an unlabelled output its stated size and
  basis. The map holds no admitted width; the field table holds no output.
- **Costs.** A bank edit before the SPEC, and a second table format the judge
  reads, as `E355`'s grammar already is. The `none` rows this gate reads must
  carry their figure in grammar form. Placement is declared in the human tier,
  not derived from the consumer's code.
- **Forbids.** A second statement of any line or any `L`; an output with no
  row; a size outside its line; a new crypto module reaching the tree with no
  row.

### Shape C: each line held as an expected column in the judge

- **Form.** `E212`'s form: the judge holds a table of outputs and their lines,
  each row citing its basis (`E212` SPEC `:121-133`).
- **Costs.** The field table's numbers stated twice, in the bank and in the
  judge, edited by separate hands. That is the drift the tree treats as a
  defect, and SN11 refused its analogue (`shrednet-SN11.md:169-175`).
- **Forbids.** Nothing B forbids; it adds a copy.

### Shape D: placement derived from the consumer's types

- **Form.** A parcel slot's type names the label that fills it, `(Tag i
  (x-seal t64))`, or `E214`'s send exit carries a concrete label; the judge
  reads placement off the signatures.
- **Costs.** Unbuildable today: a record field at a concrete label index is
  refused at load (`E212` SPEC `:57`, homed beside `checker-core/CK60`), and
  `E214`'s exits are generic in the label. The KEM, signature and pair have no
  label at all.
- **Forbids.** A declared placement that the code contradicts. It is the
  stronger form of B's map and would replace the map's label rows, never the
  field table.

## 5. The call

**Chosen: Shape B.** It is the only shape with one statement of each line and
each size: the field table for lines, `E207` for `L`, the map for placement
and for the size of an output that has no label. A splits ownership of a red
across two arcs, C copies the table, and D needs a checker the tree does not
have. B is the form SN11's audit passed, extended by one table and one reader.

The judge joins four homes, each read once: **the labels**, every value of
`DigestUse`, `DeriveUse` and `DuplexUse` with its `L`, from a witness importing
`crypto/domain` with one total `case` per sum and no `_` arm (⚑ *2026-11-22: six sums, the three label sums and their field sums `Aud`, `RStep`, `TagLen`, so six total cases, `docs/elements/specs/E207-domain-separator-SPEC.md:93-98`*; ⚑ *2026-11-23, CP-108: eight sums, field sums `Aud`, `RStep`, `LogKey`, `NonceMode`, `TagLen`, so eight total cases, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*); **the modules**,
every `crypto/` extent as `blob-owner` reads them (⚑ *2026-11-22, CP-96: every `.chiral` file under `lib/crypto/`, any depth, as the front end lists it, §8*); **the measured outputs**, the
same witness sealing a fixed message under the pair and printing the expansion;
**the budget and the map**, from Shard 6.

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | one budget table: the bank's field table (`docs/banks/wire.md:831-843`), read by `E355` and this gate. Requirement 7's text naming `.planning/REACH-MODEL.md:616-650` is re-pointed by a revisit of the arc, the move SN11 reported | RESOLVED | `docs/banks/wire.md:266-267`; `shrednet-SN11.md:362-368`; `:628`'s author words name no file (`shrednet-SN11.md:207`) |
| 2 | one reader: the field-table parser lives in a `lib/evidence/` module both judges import (`evidence/budget-table`, defs `wbt-`), so the grammar has one parser. `E355`'s SPEC plans it inside its judge (`:74`); a revisit of `E355`'s SPEC moves it, whichever element builds first lands it | RESOLVED; the revisit is a follow-on | `lib/evidence/pin-text.chiral:6-10` (a reader in `evidence/`); one statement per fact |
| 3 | a departure is a size outside its line's admitted set, the reading `E355`'s grammar already gives `admits` (`<a> B`, `<a> to <b> B`, `<a> or <b> B`). Requirement 7's *"exceeds"* is the narrower reading; one grammar is read one way by every reader | RESOLVED | the row; `shrednet-SN11.md:208`; `docs/banks/wire.md:863-865` |
| 4 | an output's stated size: `L/8` for a label value, read from `E207` through the witness; for an unlabelled output, the map row's `<n> B` with its basis, which the judge holds equal to the measured output | RESOLVED | §4 settled fork; requirement 7, *"a stated number … rather than read off the implementation"* (`:150-154`) |
| 5 | the enumeration is read from outside the map: every label value the witness prints, every `crypto/` extent. Each label value named by exactly one label row; each extent named by at least one module row; a row naming a value or extent that is gone is red. ⚑ *2026-11-22, CP-96: "extent" reads "listed file" here and in decisions 8 and 15; the listing is the front end's, never `blob-owner`'s (§8)* | RESOLVED | the row's *"failing on an output with no line"*; SN11 decisions 4, 5 (`shrednet-SN11.md:209-210`) |
| 6 | a row's line is one field row's `field` cell exactly, or `none (<reason>)`. A `none` row is an output with no wire site, a reviewed declaration with its reason, as SN11's `none (<owner>)` rows are. An output the tree places on the wire is never `none` | RESOLVED | `shrednet-SN11.md:210`, `:221` |
| 7 | placement follows the ruled site, before its consumer builds: `x-seal t64` on the per-hop check (`K27:142`; `:696`); the pair's tag on the end-to-end tag (`:696`; Shard 7); `x-seal t128` on no line, since `:696` gives the parcel's end-to-end site to the pair alone and its other sites, a compartment, a disk block and the record (`K27:145`), are storage; `K27:147`'s parcel row and `E212`'s site row are the drift (drift 5), and the map does not restate them; `g-seam-name` on the seam name; `x-name` on the keyed name; `g-commit` on the commitment | RESOLVED | the sites at `docs/arcs/parts/crypto-primitives-K27.md:139-154`; `records/author-calls.md:638`, `:696` |
| 8 | `none` rows at the start: `d-link`, `d-route`, `d-slice a` ×3, `d-epoch` (a derived key leaves only through `derive`'s key type, `docs/elements/catalog.md:656`); `d-commit` (the lock and compartment seals, storage, `K19:204-206`); `x-tag t64`, `x-tag t128` (memory and inter-piece sites, `K27:141-146`); `x-seal t128` (storage sites, decision 7); `x-keystream` (a stream, `L` 0); `x-wrap` (no wire site ruled; per-hop key material's filler is `shrednet/SN30`'s and `SN31`'s); modules `chacha` (length-preserving), `keccak-p`, `prim` (internal), `shamir`, `shamir-refresh` (a share is an in-memory value with no encoding, `lib/crypto/shamir.chiral:31-33`, and no wire site is ruled; `crypto-primitives/K40`, `designed`, would carry shares over disjoint routes, and its row moves this one when it lands), `domain`, and once built `keyix`, `keyguar`, whose build adds their two rows in the same change, since W4 reds an extent with none | RESOLVED | the citations in the cell |
| 9 | the two missing lines, both from ruled numbers: a keyed-name row at 16 B, from `.planning/REACH-MODEL.md:626`'s own text and `records/author-calls.md:638`; a commitment line at 64 B in the publication record, from `:638`, written into the reach model §12 at the file's end as `.planning/REACH-MODEL.md:860` was, then its bank row. Neither sets a new bar; each restates a ruled size as its line | RESOLVED; the edits are owed before the SPEC | `records/author-calls.md:638`; `docs/banks/wire.md:313-318`; requirement 7, *"until the reach model writes one"* (`:161`) |
| 10 | the `none` rows this gate reads carry `admits` in grammar form: the seam name `24 B`, the keyed name `16 B`, the commitment `64 B`, the blinding element `32 B`, provenance moved to `line`. `E355` does not read `none` rows (`docs/banks/wire.md:863-865`), so no `E355` verdict moves | RESOLVED | `E355`'s grammar |
| 11 | an output whose size nobody has ruled (the KEM, the signature, the PAKE, the wide-block peel, `K47`'s identifier) has no module or label today, so it is no subject. The day its module or label lands, the census or the witness's `case` reddens until a row names it; a row on the blinding element at 32 B then fails any ML-KEM ciphertext (FD-50), which is the PQ wall reported by the gate. Moving that line is the reach model's and the author's, never this gate's | RESOLVED | requirement 7 (`:161`); `records/findings.md:1087` |
| 12 | per-layer and per-hop costs: this gate holds sizes. A layer's key is derived or unwrapped and never sent, so it has no wire bytes (decision 8's `d-*` rows). The per-hop wire bytes are the slot, held by `E355` (B4, B6, B8). The call counts are measurements 2, 6 and 12 (`docs/arcs/crypto-primitives-arc.md:739-740`, `:747-748`, `:760-761`), and no public-key call per hop or parcel is `K33`'s; which per-hop count the model means is the reach model's (`:161`) | RESOLVED | requirement 7's text and the arc's measurement list |
| 13 | a placed output's size equal to the width of the parcel arm it fills (both may sit inside `8 or 16 B` and differ) is the consumer codec's, since a slot is fixed by `E354` and filled by the upgrade | DEFERRED(`shrednet/SN30`) | `docs/arcs/shrednet-arc.md:198` |
| 14 | placement derived from types, Shape D, replacing the map's label rows | DEFERRED(`checker-core/CK60`) | `E212` SPEC `:57` |
| 15 | no vacuous pass: a table not found, zero map rows, a witness that did not compile or run, zero label values or zero extents, is red; under a red W1 nothing else is judged, and W6, W7 are not judged on a failed witness | RESOLVED | `docs/decisions/decision-census-gates.md:58`; SN11 decision 12 |
| 16 | names: judge `prog/gate-output-budget.chiral`, entry `gate-output-budget-main`, defs `gob-`; front end `tools/test/output-budget.sh`; witness `tools/test/samples/e<NN>/ob-sizes.chiral`, defs `obw-`; the shared reader `lib/evidence/budget-table.chiral`, defs `wbt-`. Grepped over `lib/`, `prog/`, `tools/`, `docs/elements/`: `gob-`, `obw-`, `wbt-`, `output-budget`, `budget-table` free; `obs-` and `bt-` taken (`lib/evidence/expect.chiral:85`, `lib/typing/refine.chiral:174`) | RESOLVED | this run's grep |

**Position sweep.** Not applicable: the judge reads tracked text, a resolved
blob and a child's output, and builds, formats, parses, frees, indexes and
crosses nothing exposed, as SN11 found (`shrednet-SN11.md:228-231`).

**The limit.** Placement is a declaration in the human tier. A label put on the
wire at a site the map calls `none` passes until a consumer's own gate or a
doc audit sees it; decision 14 names the structural home.

### The gate

The judge `prog/gate-output-budget.chiral`, built by `judge_build` and run by
`tools/test/output-budget.sh`, which hands it on stdin `cc`, `tmp`, `budget
<path>` (the bank), `blob <path>` (a resolved blob of `lib/crypto/`), the
witness, and the mutant lines. A blob reaches only what its root imports, so
the front end writes the blob's root from `ls lib/crypto/*.chiral`, one import
per file, and a new file joins it unasked: `E214`'s census root, the same
listing (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:100`).
That listing is the module enumeration W4 reads through `blob-owner`, and MO6
reaches W4 only through it. Rows: ⚑ *2026-11-22, CP-96: the front end hands the judge the listing itself, one `module crypto/<m>` line per `.chiral` file under `lib/crypto/` at any depth, and no blob; the judge imports no `evidence/blob-owner` (§8).*

- **W1** the field table and the output map found by their header rows, at
  least one map row, the witness compiled and ran, at least one label value and
  one `crypto/` extent read (decision 15). ⚑ *2026-11-22, CP-96: one `module` line read.*
- **W2** every label value the witness prints named by exactly one label row
  (decision 5).
- **W3** every label row names a value the witness prints (decision 5).
- **W4** every `crypto/` extent named by at least one module row, and every
  module row names an extent that exists (decision 5). ⚑ *2026-11-22, CP-96: every listed file and every module row, compared as two sets of keys (§8).*
- **W5** every row's line is `none (<reason>)` or exactly one field row's
  `field` cell, and that row's `admits` parses (decisions 6, 10).
- **W6** each placed output's stated size inside its line's admitted set:
  `L/8` for a label row, `<n> B` for a module row (decisions 3, 4).
- **W7** each module output's measured size equal to its stated size: the
  pair's seal expansion against its row's `16 B` (decision 4).

**Mutants**, each one edit to a scratch copy the front end makes, each pinned to
its rows:

- on `lib/`: **MO1** `tag-bits t64` answers 72, so `x-seal t64` is 9 B (W6);
  **MO2** `g-seam-name`'s `L` 256 (W6); **MO3** `aead-seal` appends its tag cut
  to 12 bytes (W7); **MO4** `DuplexUse` gains `x-extra` at 64 with the committed
  witness, refused at its `case` (W1, the witness failed); **MO5** the same arm
  with a witness copy given its case (W2); **MO6** a new extent
  `lib/crypto/kem-stub.chiral` with one def (W4).
- on the bank: **MT1** the `x-seal t64` map row removed (W2); **MT2** the
  per-hop check row narrowed to `16 B` (W6); **MT3** a map row's line written
  `the per-hop MAC`, no field row (W5); **MT4** a map row naming `x-gone`
  (W3); **MT5** the map's header row renamed (W1); **MT6** a module row naming
  `crypto/gone` (W4); **MT7** the pair's row stating `12 B` (W6, W7).

Every row has a mutant: W1 MO4, MT5; W2 MO5, MT1; W3 MT4; W4 MO6, MT6; W5 MT3;
W6 MO1, MO2, MT2, MT7; W7 MO3, MT7.

## 6. The mint packet

- **Elements:** one, the gate. The map, its grammar and the rows constrain each
  other, and the shared reader exists for this gate's second reading, so none
  splits off.
- **Band:** `UNASSIGNED`. The arc holds none
  (`docs/arcs/crypto-primitives-arc.md`, bundle header).
- **Build order:** after `E207` built, whose SPEC carries `K19`'s revisit
  (`x-seal` at `TagLen`, `d-commit`) since CP-83
  (`docs/elements/specs/E207-domain-separator-SPEC.md:96-98`, `:322`), and
  `E208`'s floor (built). The shared reader lands
  with whichever of `E355` and this element builds first. `E217`, `E244`,
  `E212` are not waits: the gate reads `L` from `E207` and the pair from
  `lib/crypto/poly1305.chiral`.
- **Owed before the SPEC, by the orchestrating session, each outside this
  run's write surface:** ⚑ *2026-11-22: items 1 and 2 landed (`docs/banks/wire.md:831-843`, `:871-914`); items 3, 4, 5, 6 and 7 remain, measured in §8.*
  1. [[banks/wire]] Shard 6, appended after `docs/banks/wire.md:869` so no cited
     line moves: the output map and its grammar.

     ```markdown
     **The output map the output budget check reads.** One row per output: every value of E207's three label sums, and every `crypto/` module. A row's line names one field row of the table above by its `field` cell, or is `none (<reason>)`, an output with no wire site.

     | output | stated | line |
     |---|---|---|
     | `x-seal t64` | label | per-hop check |
     | `x-seal t128` | label | none (a compartment, a disk block, the record: storage, `crypto-primitives-K27.md:145`; the parcel's end-to-end site is the pair's, `records/author-calls.md:696`) |
     | `x-tag t64` | label | none (memory and inter-piece sites, `docs/arcs/parts/crypto-primitives-K27.md:141`, `:143`) |
     | `x-tag t128` | label | none (memory, cached verdict and converted signature sites, `crypto-primitives-K27.md:144`, `:146`) |
     | `x-keystream` | label | none (a stream, length-preserving) |
     | `x-wrap` | label | none (no wire site ruled; per-hop key material is `shrednet/SN30`'s and `SN31`'s) |
     | `x-name` | label | a keyed name |
     | `g-seam-name` | label | a seam name |
     | `g-commit` | label | the commitment |
     | `d-link` | label | none (a derived key leaves only through derive's key type) |
     | `d-route` | label | none (a derived key) |
     | `d-slice a-hop` | label | none (a derived key) |
     | `d-slice a-holder` | label | none (a derived key) |
     | `d-slice a-asker` | label | none (a derived key) |
     | `d-epoch` | label | none (a derived key) |
     | `d-commit` | label | none (the lock and compartment seals, storage, `crypto-primitives-K19.md:204-206`) |
     | `crypto/poly1305` | 16 B (RFC 8439 §2.8; `E254`) | the end-to-end tag |
     | `crypto/chacha` | none | none (a keystream, length-preserving) |
     | `crypto/keccak-p` | none | none (the permutation, internal) |
     | `crypto/prim` | none | none (field arithmetic, internal) |
     | `crypto/shamir` | none | none (a share is an in-memory value with no encoding and no wire site is ruled; `crypto-primitives/K40` moves this row when it lands) |
     | `crypto/shamir-refresh` | none | none (as `crypto/shamir`) |
     | `crypto/domain` | none | none (labels are absorbed, never sent) |

     **The grammar the output budget check reads.** The map is found by its header row, exactly as printed. `output` is a backticked label value as the witness prints it, or a backticked `crypto/<module>`. `stated` is `label` on a label row; on a module row it is `<n> B` with its basis in parentheses, or `none`. `line` is one field row's `field` cell exactly, or `none (<reason>)`. On a field row a map row names, `admits` is `<a> B`, `<a> to <b> B` or `<a> or <b> B`, read on `none` rows too.
     ```

     The label values are `E207`'s step 1 as its SPEC reads since CP-83; a
     value added there takes its row in the same change, and so does a new
     `crypto/` module (`keyix` and `keyguar` at `E214`'s build).
  2. Shard 6's field table: the mark row (`docs/banks/wire.md:841`) becomes
     ``| a seam name | none (`shrednet/SN16`, inside the payload) | 24 B | `.planning/REACH-MODEL.md:626`; `records/author-calls.md:638`; `E385` |``,
     and two rows follow it:
     ``| a keyed name | none (`crypto-primitives/K5`, inside the payload) | 16 B | `.planning/REACH-MODEL.md:626`; `records/author-calls.md:638` |``
     and
     ``| the commitment | none (`crypto-primitives/K50`, the signed publication record) | 64 B | `.planning/REACH-MODEL.md:<the new line>`; `records/author-calls.md:638` |``.
     The blinding element's `admits` (`:838`) becomes `32 B`, `classical`
     moving to `line`. The two added rows move the profile table and grammar
     down two lines, and every citation into `docs/banks/wire.md:842` and
     below is re-pointed in the same edit. Grepped 2026-11-22 (audit): the
     `E355` SPEC's `:33`, `:71`, `:72`, `:1572`, `:1574`, `:1626`, `:1656`,
     `:1677`; the `E354` SPEC's `:1005`; `docs/arcs/parts/shrednet-SN10.md:582`;
     `docs/arcs/parts/shrednet-SN11.md:500-501`. All but this file are the
     shrednet lane's, so the edit is homed there with a queue line; the grep is
     re-run at edit time. `E355`'s bank needles (`| 16 to 32 B |`,
     ``| the end-to-end tag | `pf-tag` |``) occur once after the edit, since no
     added row carries either.
  3. `.planning/REACH-MODEL.md`: the commitment's line, 64 B, once per
     published value in the signed publication record, appended at the file's
     end beside `:860`, the §12 heading's pointer extended on its own line.
  4. A revisit of the arc's requirement 7 (`docs/arcs/crypto-primitives-arc.md:161`):
     the gate's table re-pointed to the bank's field table, *"exceeds"* read as
     departure (decision 3), and this row's citation `:155-161` widened to
     `:145-161`.
  5. A revisit of `E355`'s SPEC moving the field-table parser into
     `lib/evidence/budget-table.chiral` (decision 2). `E355` is the shrednet
     lane's: the orchestrating session homes the revisit there with a queue
     line and does not dispatch it.
  6. A revisit of `crypto-primitives/K27` and `E212`'s site row against
     `records/author-calls.md:696`: *"a parcel's payload end to end"* sits
     under `x-seal t128` at `docs/arcs/parts/crypto-primitives-K27.md:147`
     while `:696` gives that site to the pair (drift 5). A `revisit` stage in
     this lane. It is no wait of this element: the map already reads `:696`
     (decision 7).
  7. `.planning/REACH-MODEL.md:517`'s hash row restated against `:638` (24 B
     seam name, 16 B keyed name, 64 B commitment), drift 4, by the
     orchestrating session beside item 3. No row of this gate reads `:517`.

  Items 1 to 3 and 7 are the orchestrating session's edits; 4 and 6 are
  `revisit` stages in this lane; 5 and item 2's re-points are the shrednet
  lane's, homed there.
- **Drift found, reported:**
  1. requirement 7 names the reach model's table (`:161`); the budget moved to
     the bank (`docs/banks/wire.md:266-267`);
  2. requirement 7 says *"exceeds"*, the row says *"departure"*;
  3. the row cites `:155-161`; requirement 7 is `:145-161`;
  4. `.planning/REACH-MODEL.md:517` states the hash at `32 B out`, against
     `:638`'s 24 and 16 B names and 64 B commitment, and `:626`'s amended line;
  5. `K27:147` and `E212` SPEC `:130` put the parcel's end-to-end payload seal
     under the duplex; `:696`, Shard 7 (`docs/banks/wire.md:276-282`) and
     `shrednet/SN30` put it under the pair;
  6. the bank's mark row admits 24 B only (`docs/banks/wire.md:841`); the keyed
     name has no line;
  7. found at audit: Shard 7's Build-state cites Phase 31 at
     `tools/test/run-tests.sh:367` (`docs/banks/wire.md:298`); the line is
     `:376`. A doc-tier fix for the bank's next `doc-audit`.
- **Catalog row:**
  `| E<NN> | **The output budget check: every primitive output is held to its line in the wire budget, every output has a row, and an output with no wire site says so.** A native judge, prog/gate-output-budget.chiral on E208's floor, joins four homes each read once: every value of E207's DigestUse, DeriveUse and DuplexUse with its L, from a witness compiled by the compiler under test with a total case per sum; every crypto/ module as blob-owner reads the resolved blob; the pair's measured seal expansion from the same witness; and the field table and output map in the wire bank's Shard 6, the field table read through lib/evidence/budget-table.chiral, the reader E355 shares; red on a size outside its line, a label value or module with no row, a row whose output is gone, a line naming no field row, a measured output departing from its stated size, and on reading no rows (⚑ 2026-11-22, CP-96: "every crypto/ module as blob-owner reads the resolved blob" reads "every .chiral file under lib/crypto/ as the front end lists it"; the catalog row at docs/elements/catalog.md:838 owes the same) | tool | none pinned; compile-time layout assertions (C11 _Static_assert, Linux BUILD_BUG_ON, Rust const asserts) and width-once format languages (Kaitai Struct, ASN.1 PER), owed research | internal | requirement 7 of the crypto-primitives arc: each primitive's wire output a stated number checked against the budget table, the table one statement in the human tier read by this gate and E355 (decisions/decision-ai-tier), the sizes E207's, the gate native by records/author-calls.md:546 and its judge importing nothing it judges by :545 | SH |`
- **Ledger row:**
  `| E<NN> | output-budget | design | the output budget check: the judge prog/gate-output-budget.chiral and front end tools/test/output-budget.sh; the witness tools/test/samples/e<NN>/ob-sizes.chiral; the shared field-table reader lib/evidence/budget-table.chiral; the output map in docs/banks/wire.md Shard 6; rows W1 to W7; mutants MO1 to MO6 on lib and MT1 to MT7 on the bank | crypto-primitives/K77, E207, E208, E219, E355, crypto-primitives/K33 | SH |` ⚑ *2026-11-22, CP-96: `E219` was listed for `blob-owner`, which the gate no longer imports; the ledger row at `docs/elements/ledger.md:660` owes dropping it.*
- **Size:** about seven files and 500 lines, on `E355`'s plan (judge about 260,
  front end about 60, witness about 40, `shrednet-SN11.md:376-383`): the judge
  about 240 with the table parser moved out; the shared reader about 80, moved
  from `E355`'s plan; the witness about 60, three total cases and one seal (⚑ *2026-11-22: six total cases, six counting cases and one seal, about 70, as the `E407` SPEC Step 2 sizes it*; ⚑ *2026-11-23: eight total cases and eight counting cases, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*); one
  mutant witness for MO5, about 60; the front end about 70, thirteen scratch
  copies; the bank edit about 40 lines; one phase line in
  `tools/test/run-tests.sh`, its number taken when the SPEC lands. No compiler
  generation: no file the compiler imports changes.
- **Opened rows:** none. Decisions 13 and 14 defer to rows that exist.
- **Related:** [[banks/wire]], [[arcs/shrednet-arc]] (`SN11`, `SN30`),
  `crypto-primitives/K27`, `K33`, `K50`.
- **Next step:** `pipeline-audit` at DESIGN level, then the mint
  (`pack.py crypto-primitives/K77 --mint`); items 1 to 5 and 7 before the
  SPEC.

## 7. The DESIGN audit, 2026-11-22

**PASS, 9 fixes, no FLAG.** Run at `78ac742e` on the bundle of
`pack.py crypto-primitives/K77 --audit design`, text-level: no probe, no
compiler, no suite, no lint. The mint ran in the same run.

- **Citation truth.** Every `file:line` in §2 and §5 read in place: the bank
  (`docs/banks/wire.md:245-268`, `:275-330`, `:828-867`), `E207`'s SPEC
  (`:96-98`, `:102-104`, `:274-282`), `E212`'s (`:45-46`, `:57`, `:109-133`,
  `:162-164`), `E214`'s (`:24-28`, `:99-100`, `:161-162`, `:206-207`),
  `E355`'s (`:6`, `:71-77`, `:1515-1535`, `:1554-1590`), `E217`'s, `E244`'s
  `:122`, `K27:139-154`, `K19:204-206`, `records/author-calls.md:545-547`,
  `:628`, `:637`, `:638`, `:696`, `:698`, `:701`, the arc's `:145-161`, `:703`,
  `:848`, `:1458`, SN11's twenty-five cited lines, the ledger rows and the
  free names (`gob-`, `obw-`, `wbt-`, `output-budget`, `budget-table`: no hit
  in `lib/`, `prog/`, `tools/`, `docs/elements/`). FIX: Phase 31 is
  `tools/test/run-tests.sh:376`, not `:367` (§2; the bank's Shard 7 carries
  the same stale line, drift 7). FIX: the pair's nonce is an input the seal
  takes from its caller (`lib/crypto/poly1305.chiral:217-218`), and `K47`,
  which keeps it off the wire, is `designed` and unminted; §2 read "erased by
  `K47`" as though built. FIX: §2's site row restated `K27:147` without
  naming the ruling against it.
- **Does a gate read a bank.** Nothing in `docs/decisions/decision-ai-tier.md`,
  `docs/decisions/decision-census-gates.md` or
  `docs/definitions/testing-floors.md` bars a gate from reading a `docs/`
  file as data, and `E355`, SPEC `audited`, is the precedent: its judge reads
  both Shard 6 tables through `gj-read-path` and `pin-lines`
  (`E355` SPEC `:71`, `:74`), its parser inline in the judge (SPEC §3, the
  judge text from `:320`). The design's account of that reader holds. The
  citations into `.planning/REACH-MODEL.md` are the object the bank names as
  the pricing home (`docs/banks/wire.md:266-267`) and the drift reported in
  it; no figure the gate reads rests on `.planning/` alone.
- **The recount.** `E207`'s SPEC: twelve arms, sixteen values (`DigestUse` 2,
  `DeriveUse` 7 with `d-slice` ×3, `DuplexUse` 7 with `x-seal` and `x-tag` ×2
  each). With the pair's 16 B tag, 17 outputs carry a ruled size. ⚑ *2026-11-22: thirteen arms, eighteen values since `E207`'s re-audit (`DeriveUse` 9 with `d-ratchet p` ×2), so 19 outputs carry a ruled size and the map holds 25 rows (`docs/banks/wire.md:870-914`).* ⚑ *2026-11-23: eighteen arms, twenty-nine values since CP-108 (`DigestUse` 4, `DeriveUse` 18, `DuplexUse` 7, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`), so 30 outputs carry a ruled size and the map holds 36 rows (`docs/banks/wire.md:871-914`).* FIX
  (decision 7, decision 8, the map): `x-seal t128` sat on the end-to-end tag
  from `K27:147`, a row `records/author-calls.md:696`, ruled, contradicts by
  giving that site to the pair alone; its other sites (`K27:145`) are
  storage. It is now `none`, so the map no longer restates drift 5. The count
  is **3 with a line** (`x-seal t64` on the per-hop check, the duplex's 8 B
  check of `E244:122`; `g-seam-name` on the seam name; the pair's tag on the
  end-to-end tag), **2 that travel with no line** (`x-name` 16 B, `g-commit`
  64 B), **12 with no wire site** (`x-seal t128`, `x-tag` ×2, `x-keystream`,
  `x-wrap`, the seven `d-*`), 17 in all. The 12 B nonce is an input and no
  output. Five have no ruled size (KEM, signature, PAKE, the peel, `K47`'s
  identifier), each with no module or label today (decision 11). FIX: the
  `crypto/shamir` reason said `K40` *"places them on routes"* while marking
  it `none`, against decision 6; a share has no encoding
  (`lib/crypto/shamir.chiral:31-33`) and `K40` is `designed`, so the reason
  now says so and names `K40` as the row that moves it.
- **Phantom feature.** None. `E355` holds parcel field widths, `E212` holds
  each `L` to its ruling, and `E214`'s census states a guarantee line per
  module; none maps an output to a line or fails an output with no row.
- **The enumeration mechanism.** FIX: the gate said `blob <path>` (a resolved
  blob of `lib/crypto/`) with no root, and a blob reaches only what its root
  imports, so MO6's new file would never be read. The front end now writes
  the root from `ls lib/crypto/*.chiral`, `E214`'s census root
  (`E214` SPEC `:100`), which is the module enumeration; label values come
  from the witness's total `case` per sum (MO4, MO5). Every W row has a
  mutant. ⚑ *2026-11-22, CP-96: the listing is now handed to the judge directly and no blob is resolved (§8).*
- **Shape honesty.** Four shapes, each a different placement of the budget's
  statement; the gate form and the size source are settled by cited rulings.
- **Decision discipline.** Each RESOLVED cites a settled doc or ruling;
  decisions 13 and 14 defer to existing rows. Decision 3 widens requirement
  7's *"exceeds"* to the row's *"departure"* by `E355`'s audited reading of
  `admits`, and item 4 owes the requirement's text; no author call is taken.
  No figure is invented: 16 B and 64 B are `records/author-calls.md:638`'s, 24 B `:638`'s and
  `E385`'s, 8 and 16 B `records/author-calls.md:637`'s, 32 B the bank's own row from
  `.planning/REACH-MODEL.md:624`.
- **Mint-packet soundness.** One element, band `UNASSIGNED` (the arc holds
  none; `docs/decisions/decision-lane-split.md` mints next free tree-wide),
  both rows complete, no unminted `E#`. FIX: the build order waited on
  `E207` "with `K19`'s revisit", which `E207`'s SPEC already carries (CP-83).
  FIX: item 2 named two of the eleven citations its two-line insert moves;
  it now lists them, and the shrednet lane owns all but this file. FIX: the
  packet named no owner per item and left drift 4 unowed; items now carry
  their owner and item 7 owns drift 4. Minting before the bank edits is the
  SN11 precedent (`E355` minted, its §6 item 1 landed before its SPEC,
  `E355` SPEC `:33`); the bank items are owed before this SPEC.
- **Position sweep.** Not applicable, as the design states: the judge reads
  tracked text, a resolved blob and a child's output.
- **Drift confirmed at source.** Requirement 7 names
  `.planning/REACH-MODEL.md:616-650` and says *"exceeds"*
  (`docs/arcs/crypto-primitives-arc.md:161`); the row cites `:155-161` and the
  requirement opens at `:145`; `.planning/REACH-MODEL.md:517` reads `32 B out`;
  `K27:147` and `E212` SPEC `:130` (citing `K27:144-147`) seal the parcel
  payload under `x-seal t128` against `:696` and Shard 7
  (`docs/banks/wire.md:276-282`) and `shrednet/SN30`
  (`docs/arcs/shrednet-arc.md:198`); the mark row admits 24 B only
  (`docs/banks/wire.md:841`). New: drift 7.
- **For the SPEC.** The map's line cells repeat field cells (`per-hop check`,
  `the end-to-end tag`), so this gate's bank needles must be spelled with
  their row context to occur once, as `E355`'s are.

## 8. Revisit against PRB-235, 2026-11-22

**AMEND, `records/crypto-primitives.md` CP-96.** Trigger:
`records/lenses/problems.md:3104` (PRB-235): a module's extent in a blob is
told by an in-band marker the module can forge, or swallow by ending inside an
open list, so every reader of `bo-read` and `bo-split` can be routed around.
Where the boundary is held is `records/author-calls.md:830`, `unreviewed`;
this run answers neither it nor `:832`. Text-level: no probe was run.

**What W4 and W1's clause need.** W4 asks which crypto modules exist and
whether each has a module row; W1's clause asks that at least one exists. No
row asks which output belongs to which module: a module row's size is the
map's `stated` cell, the pair's measured expansion comes from the witness
calling `aead-seal` through its own import of `crypto/poly1305` (W7), and
every `L` from `E207`'s `*-bits` through the witness's cases (W2, W3, W6). So
both are keyed on the file listing:

- The front end lists every `.chiral` file under `lib/crypto/` at any depth
  and hands the judge one `module crypto/<p>` line per file, `<p>` the path
  below `lib/crypto/` less `.chiral`. That is the file's import key, since
  the key is the root-relative path (`MAP.md:54-64`). It resolves no blob;
  the judge drops `blob <path>` and its import of `evidence/blob-owner`.
- **W4** compares two sets of keys: the listed keys, and the `output` cells of
  the module rows. A listed key no row names is red (MO6, MO7); a module row
  naming no listed key is red (MT6).
- **W1**'s clause reads at least one `module` line.
- The gate form stands: the front end builds and lists, every verdict is the
  judge's (§4).

**No wait on `records/author-calls.md:830` remains for this element**, and
`:832` was never one. The listing comes from the file system, so no module's
text writes or hides an entry: a swallow takes its neighbour's extent in a
blob, never its neighbour's file. A module whose `(module ...)` key differs
from its path is listed by its path, which is how every import resolves it;
the mismatch matters only to an extent reader.

**MO7**, added, PRB-235's swallow as W4 would have met it: in the scratch lib,
`lib/crypto/kem-a.chiral` ends inside an open `(import "prelude/prelude"`
and `lib/crypto/kem-b.chiral` closes it with one def; in the scratch bank,
`crypto/kem-a` gains a `none` module row and `kem-b` none. Read through
extents, `kem-b`'s forms file under `crypto/kem-a` and W4 is green; read from
the listing, W4 is red on `crypto/kem-b`. The one mutant that edits both
copies. Fourteen mutants; W4 is convicted by MO6, MO7 and MT6.

**What "every" ranges over.** After the change: every `.chiral` file under
`lib/crypto/`, imported or not. A listed file that nothing imports still owes
its row, `none` where it has no wire site, as it did when the design's root
imported every listed file. Before the change W4 read the `crypto/` keys of a
blob rooted at the top-level listing: the same set, plus any forged key,
minus any swallowed one, and a file in a subdirectory only if something
imported it. **The change narrows nothing.** It drops the forged and
swallowed cases and adds unimported files in subdirectories.

Neither form reaches **a primitive output defined outside `lib/crypto/`**:
(a) a module in another directory, imported by a crypto module, that defines
one; (b) a module above custody, under `prog/` or another `lib/` directory,
that defines one. The catalog's *"every primitive output"* holds over
`E207`'s label values and the files under `lib/crypto/`, and over nothing
else. Read against the rows that bound crypto modules:

- `E214`'s census reaches every `crypto/` extent and every importer of
  `crypto/keyix`, for keyed outputs only
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:100`).
- `E219` refuses a crypto module that names a type from above custody.
- `crypto-primitives/K79` holds that a crypto module imports no module above
  custody (`docs/arcs/crypto-primitives-arc.md:1467`).

None forbids (a) when the imported module sits below custody outside
`crypto/`, and none forbids (b). **Finding: no row holds that a primitive
output is defined only under `lib/crypto/`.** It should be owned in this arc:

- (a) by `K79` widened, so a crypto module imports only `prelude/` and
  `crypto/` modules or a named list, read from its import forms;
- (b) by a new row under requirement 7, a census of modules outside
  `crypto/` for primitive outputs, whose test for "primitive output" that row
  must state.

`K79` reads extents and waits on `:830`, so (a)'s closure waits there, and
this element does not. The orchestrator homes both; this run opens neither.

**The label half.** The witness is compiled by the compiler under test from
its own root (`prelude/prelude`, `crypto/domain`, `crypto/poly1305`). Its
enumeration is the checker's totality over the sums it installs, never a key
that `bo-split` assigns, so PRB-235 does not reach W2, W3 or W6. A swallow
inside that closure makes the swallowed forms an import's ignored arguments
(`lib/surface/parse.chiral:1408`). `domain`'s sums are then not installed
and the witness fails to compile, a W1 red, so the attack fails closed.
Count: `E207` holds six sums (⚑ *2026-11-23: eight, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*), `DigestUse`, `DeriveUse`, `DuplexUse` and the
field sums `Aud`, `RStep`, `TagLen`, with thirteen arms and eighteen values (⚑ *2026-11-23: field sums `Aud`, `RStep`, `LogKey`, `NonceMode`, `TagLen`, with eighteen arms and twenty-nine values*)
(`docs/elements/specs/E207-domain-separator-SPEC.md:93-104`). The witness
holds six total cases and six counting cases (⚑ *2026-11-23: eight and eight*) with no `_` arm, as the `E407`
SPEC Step 2 states.

**Level with today.** The map is 25 rows (⚑ *2026-11-23: 36 rows, 29 labels and 7 modules, 30 with a ruled size and 25 with no wire site, `docs/banks/wire.md:914`*) at `docs/banks/wire.md:871-914` (18
labels, 7 modules). 19 outputs carry a ruled size: 3 with a line, 2 newly
lined (`x-name`, `g-commit`), and 14 with no wire site (§7's 12 plus the two
`d-ratchet` values). Shard 6's Build-state names `E407`
(`docs/banks/wire.md:268`). Of §6's owed list, items 1 and 2 landed. These
remain:

- item 3, the commitment's line in `.planning/REACH-MODEL.md`: the file still
  ends at `:860`, and the bank's row says so (`docs/banks/wire.md:843`);
- item 7, `.planning/REACH-MODEL.md:517`, which still reads `32 B out`;
- item 4, requirement 7 at `docs/arcs/crypto-primitives-arc.md:145-161`,
  which still names `:616-650` and says *"exceeds"*, and whose roster row
  `:1458` still cites `:155-161`;
- item 5, `E355`'s SPEC moving its parser onto
  `lib/evidence/budget-table.chiral`: `budget-table` occurs 0 times in it,
  and it is the shrednet lane's;
- item 6, `docs/arcs/parts/crypto-primitives-K27.md:147`, which still seals
  the parcel's payload end to end under `x-seal t128`.

**Stale in the `E407` SPEC, for its audit.** All of these are in
`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md`:

- the module-enumeration row `:70`, the extent-truth row `:71`, and the
  gate-form row `:74` (it adds `evidence/blob-owner`);
- the constraint "W4 keys on `crypto/` only" `:79`, and "a module with no
  extent" `:86-87`;
- the extent question `:94-111`, and the waits at `:115-118`;
- Step 0 (b) `:128`, the listing at any depth;
- Step 0 (e)'s third item `:138-139`, since the Build-state already names
  `E407`;
- Step 3's heading `:212`, its imports and stdin `:217-218`, W1 `:228` and
  W4 `:234-235`;
- Step 4's blob root and `chirality_blob_file` `:252-254`;
- Step 5's wait `:264` and `:275`;
- the table at `:287` and `:290` (MO7 is added);
- MO6's root `:310-311`, and the mutant tallies `:330-333` and `:337`
  (fourteen);
- "Done when" `:339`;
- the waits `:350-351`, and `:354-355` (Build-state done);
- the follow-on `:359-362`, which this run closes;
- the drift `:369-370`, now level.

Outside this run's write surface, the orchestrator owes:

- the catalog row `docs/elements/catalog.md:838`, *"as blob-owner reads the
  resolved blob"*;
- the ledger row `docs/elements/ledger.md:660`, which drops `E219`;
- the homing of the ownership finding above.
