---
row: crypto-primitives/K23
arc: crypto-primitives
title: the domain separator: its encoding, whether the configuration rides in it, and the extension point the layer above needs ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §6, §7 and §10.** The consumers that size the extension point are now named: §10's envelope slices, one key derivation each and their count open as `R12`; §6's per-pairing link secret against its per-ceremony route key; and the tree's leaf against internal separation that `K29` rests on.
kind: law
origin: new
req: 2, 8, 9
status: draft
updated: 2026-11-22
---

# crypto-primitives/K23: the domain separator: its encoding, whether the configuration rides in it, and the extension point the layer above needs ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §6, §7 and §10.** The consumers that size the extension point are now named: §10's envelope slices, one key derivation each and their count open as `R12`; §6's per-pairing link secret against its per-ceremony route key; and the tree's leaf against internal separation that `K29` rests on.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every input the tree hands the permutation's two modes begins
  with a use label from a closed set, encoded so that no two uses ever share an
  input. The encoding states which configuration enters the input and which
  stays a constant of the module, and a new use reaches the set as one checked
  edit. The published SHAKE256 suffix stays untouched
  (`records/author-calls.md:673`).
- **Serves:** requirement 8 of [[arcs/crypto-primitives-arc]] at
  `docs/arcs/crypto-primitives-arc.md:162`, "A keyed module's output is indexed
  by the key and the context that produced it, so use under the wrong key or in
  the wrong context does not construct". The label is the context term that
  index ranges over. It serves requirement 2 at `:102` through `K4`'s refusal
  by absence: no label carries a capacity, a rate, a suffix or a round count.
  Requirement 9 at `:1159` asks every design part for its four placements, given
  in §5.
- **Goal:** [[goals/own-web]], condition 4, "Every layer's crypto is
  chirality's own, post-quantum, with the configuration derived from the
  target."

## 2. What the tree holds

Measured 2026-10-03 against the working tree at `affd097`.

- **Bank:** none. `grep -rni "domain separ\|use label" docs/banks/` returns no
  line, and no bank in `docs/banks/INDEX.md` names the concept. The shards are
  in the crypto designs, the translations and `records/findings.md` FD-72, and
  the table below is their census. A bank for it is owed. This run's write
  surface is this file alone, so the bank is reported and not built.

| what exists | where | rung | reached by |
|---|---|---|---|
| the published domain separator, the suffix `1111` for SHAKE256 | `docs/translations/keccak-sponge.md:120-123`, FIPS202:29 "The suffix supports domain separation" | DESIGNED in the translation | `K4` keeps it as a module constant, `docs/arcs/parts/crypto-primitives-K4.md:283` |
| the ruling that uses separate by a prefix inside the message and the suffix stays as published | `records/author-calls.md:673` | ruled 2026-10-03 | this row |
| one keyed mode carrying every tag | `records/author-calls.md:639` | ruled | `K19`, open |
| the namespace method: a prefix fixes a coset of the input, and the namespace's owner fixes the output length | SPONGEFUNCS:569 "separation . It suﬃces to partition the domain in multiple cosets.", SPONGEFUNCS:584 "FNS[ns](data) , F(UTF8(ns)||08||encodens(data)),", SPONGEFUNCS:589, rows 16 and 17 of `docs/translations/keccak-sponge.md:181-182` | pinned, transcribed | the translation |
| the ordering rule: the parameters that change least go first | SPONGEFUNCS:606 "In this respect it is best to place the input parameters that change least oĞen at the beginning." | pinned | `K4`'s derivation order, `docs/arcs/parts/crypto-primitives-K4.md:253-255` |
| a published self-delimiting integer and string encoding | AUSP800185:433 "left_encode(x) encodes the integer x as a byte string in a way that can be unambiguously parsed", its definition at AUSP800185:458-466, AUSP800185:479 "1. Return left_encode(len(S)) || S." | pinned 2026-10-03, transcribed, `.planning/sources/AUSP800185.meta` | nothing in the tree |
| the injective-input duty for key derivation | RFC9861:1020 "input must be an injective encoding of secret and diversification", row 13 at `docs/translations/keccak-sponge.md:269` | pinned | `K4` question 6, DEFERRED here (`docs/arcs/parts/crypto-primitives-K4.md:308`) |
| the output length's absence from the output: two lengths over one input are prefix-related | FIPS202:33-34, the push at `docs/translations/keccak-sponge.md:403` | pinned | `K27`, `K35`, this row |
| `K4`'s surface: `start` takes a use label, `digest` a fixed-length label, `derive` a fixed-length derivation label; label, 32 B key, context and length fit one 136 B block while label, context and length total 103 B or less | `docs/arcs/parts/crypto-primitives-K4.md:245-251`, `:145-149` | `blocked`: rerun at `b360db9`, its state carrier open at `records/author-calls.md:675` | `E206` |
| `E206` step 3, `start` and the label, waiting on "K23's label type and encoding"; step 5, `derive`, asserting the 103 B bound | `docs/elements/specs/E206-keccak-sponge-SPEC.md:163-172`, `:184-198` | specced, `blocked` | this row |
| the duplex's use label among sealing, tags, keystream and key wraps, its encoding passed here; whether each use keeps the published suffix, passed here | `docs/arcs/parts/crypto-primitives-K3.md:297`, `:332` | DESIGNED | this row |
| the typed form FD-72 found for typed domain separation: `u : Use`, a closed sum, with `Key u` and `Tag u c` | `records/findings.md:2757`, FD-72 surface 6 | OPEN finding | `K23`, `K36` named in the row |
| a closed `Use` for ceremony uses, one ask per use as a total function | `docs/arcs/parts/key-custody-KC82.md:186`, `:249` | DESIGNED | `KC82`; a sibling object, the uses of a ceremony |
| a closed sum as the extension point, one new arm and the compiler naming every site | `.planning/REACH-MODEL.md:293`, the `Way` sum | design | the reach model's own precedent |
| the closed-sum carrier and case coverage | closed sum, 155 uses (`docs/translations/keccak-sponge.md:266`, `lib/prelude/ord.chiral:14`); coverage refused at load, "non-exhaustive case" | built | every module |
| the byte layer an encoder needs | `bcat`, `bslice`, `pack-u16`, `blen`, `bget` at `lib/prelude/prelude.chiral:96-103` | built | `lib/crypto/chacha.chiral` |
| a probe of the encoder shape | scratch, removed: `(data Aud () (a-hop) (a-holder) (a-asker))` and `(data DeriveUse () (d-link) (d-route) (d-slice (a Aud)))`, an encoder `(-> DeriveUse Bytes)` emitting one byte from `(bslice (pack-u16 x) 0 1)`. Compiled with `bin/chirality compile` and run: `d-link` printed `64`, `d-slice a-asker` printed `66 2`. With one `Aud` arm deleted from the encoder, the compile failed `load: non-exhaustive case` | measured 2026-10-03 | nothing |
| a module's exports | every def and every data declaration it holds, by kind, with no form that hides one, `lib/module/loader.chiral:198-206`; the gap is GAP-28 in `records/lenses/gaps.md`, and a hidden constructor would still reach a module later in the blob, PRB-112 at `records/lenses/problems.md:1574` | built | every importer |
| a type indexed by a data term | none. "nothing anywhere is indexed by a data term", requirement 8's text, `docs/arcs/crypto-primitives-arc.md:162` onward. ⚑ **AMENDED 2026-10-04 against GAP-29 (`records/lenses/gaps.md:397-408`).** This row said the index was unbuilt. The checker accepts one and refuses a mismatch: `(Tag t128)` handed `(Tag t64)` fails `load: type mismatch`. A def whose signature names a concrete index loads and fails `call target not lowered` at `lib/lowering/upper/lower.chiral:45-49`, and nothing in `lib/` uses such an index | checked; lowering at a concrete index and any use in `lib/` unbuilt | `K36` (`E214`), GAP-29 |
| domain separation code in `lib/` | none. `grep -rni "domain separ" lib/` matches only string-splitting comments | absent | nothing |
| a status-ledger row | none names this row or a label | absent | nothing |

**Ruled out before any shape, each by a ruling.** NIST's customised SHAKE,
AUSP800185:630 "return KECCAK[512](bytepad(encode_string(N) || encode_string(S), 136) || X || 00, L).",
replaces the suffix `1111` with `00`, which `records/author-calls.md:673`
refuses. Its `bytepad` to 136 B would also spend a whole block on the label and
break `K4`'s one-call derivation. KMAC256, AUSP800185:755, is a MAC inside the
sponge, which `:639` refuses. A suffix of the tree's own is `:673`'s option (b),
not taken. A width other than 1600 is `:78` and `:661`. What survives from
SP 800-185 is its integer and string encoding alone, used inside SHAKE256's
message.

## 3. The delta

Nothing in the tree says which bytes a use label is, so `E206` step 3 and step 5
cannot be written and `K19` has no label to absorb. Five things are missing:

1. the label's type, and how many types there are;
2. its byte encoding, with an argument that every input is injective in
   (use, message) and a gate that checks it;
3. the rule for which configuration rides in the label;
4. the extension rule, sized against the consumers the roster amendment names;
5. the limit the exported constructors set on what a label proves.

**Verdict:** a real delta, one small module and its gate.

## 4. The shapes

### Shape A: one closed sum for every use, one tag byte
- **Form:** `(data Use () …)` with one arm per use across the sponge and the
  duplex. Each arm encodes as one tag byte followed by its fields. `start`,
  `digest`, `derive` and `K19`'s entry points all take `Use`.
- **Costs:** one type, one encoder, one gate over one set.
- **Forbids:** a label as free bytes; two uses on one encoding, by the gate.
  It admits `digest` handed a derivation label, so
  `digest(d-link, key || context)` returns the derived key as plain bytes,
  outside the key type `K4` gives `derive` (`docs/arcs/parts/crypto-primitives-K4.md:266-268`).

### Shape B: one closed sum per entry kind, disjoint tag ranges
- **Form:** three sums. `DigestUse` for `start` and `digest`, `DeriveUse` for
  `derive`, `DuplexUse` for `K19`. Each draws its tag from its own quarter of
  the one tag byte, and the encoding is otherwise Shape A's.
- **Costs:** three types and three encoders where A has one, about 15 more
  lines, and a gate check that the quarters stay apart.
- **Forbids:** everything A forbids, and a label of one entry kind reaching
  another: `digest` refuses a `DeriveUse` by type, so the derived key leaves
  only through `derive`'s key type, and no duplex label reaches the sponge.
  This holds at the entry points. A caller that builds a sponge state directly
  escapes it (§5, the limit).

### Shape C: namespace strings, SPONGEFUNCS:584's form
- **Form:** each use owns a URI-like name, encoded as UTF-8 followed by a
  terminator byte, followed by the owner's own encoding of its data. Any layer
  picks a name.
- **Costs:** a name of 20 to 40 B against `K4`'s 103 B budget, which leaves
  `K35`'s context 60 to 80 B. Separation rests on no two owners choosing one
  name, which nothing checks. The transcription reads the terminator as
  "the byte08" (SPONGEFUNCS:583) and the raw pin is owed before its value is
  known.
- **Forbids:** nothing by type. The extension is open to any caller.

### Shape D: owner arms with layer-owned sub-labels
- **Form:** a closed sum of owners in the crypto layer, the crypto layer's own
  uses plus one arm per consuming arc (reach, the tree, custody), each owner arm
  carrying `encode_string` (AUSP800185:479) of bytes its layer encodes from a
  sum the layer declares.
- **Costs:** a length prefix per label; injectivity inside a layer is that
  layer's encoder's, which the crypto gate cannot enumerate.
- **Forbids:** two layers colliding. Inside a layer it forbids nothing, and an
  importer names any owner arm (`lib/module/loader.chiral:198-206`).

## 5. The call

- **Chosen: Shape B.** It is the only shape whose types keep a derived key from leaving as digest
  bytes at the entry points (§5's limit bounds the rest; a scratch probe on 2026-10-03 had a
  function over one sum refuse another sum's arm with `load: d-link checked against a different
  data type`), and its whole label set is finite and enumerable, so injectivity is a gate row
  over every label that exists. Shape C and Shape D give up that enumeration to open the
  extension point, and the tree's own precedent for an extension point is the closed sum where a
  new arm makes the compiler name every site (`.planning/REACH-MODEL.md:293`). FD-72 surface 6 at
  `records/findings.md:2757` reaches the same typed form, `u : Use`, a closed sum.

### The encoding

`enc(u) = T(u) || left_encode(L(u)) || F(u)`

- `T(u)`, one tag byte. `DigestUse` takes `0x00` to `0x3F`, `DeriveUse` `0x40` to `0x7F`, `DuplexUse`
  `0x80` to `0xBF`. `0xC0` to `0xFF` are unassigned; a sum that outgrows its 64 values takes a second tag
  byte behind one of them, and a byte used that way is never a tag alone, so the code stays prefix-free.
- `L(u)`, the output length in bits, as AUSP800185:458-466's `left_encode`,
  which parses from the start (AUSP800185:433). A stream with no fixed length
  encodes `L = 0`, the convention KMACXOF uses for arbitrary length
  (AUSP800185:788). ⚑ *2026-11-22, CP-95: no stream arm is owed in `DigestUse` for what is specced; §7 item 6.*
- `F(u)`, the arm's fields, one byte each, the index of a closed-sum value.

**Why every input is injective.** `T` fixes the arm, and with it `F`'s width;
`left_encode` delimits itself. So no `enc(u)` is a prefix of another, and
`enc(u) || m` determines `u` and `m` for every message `m`. The commitment is
SHAKE256 of `enc(g-commit) || m` read to 64 bytes, the published function on a
message that opens with its label, as `:673` rules.

**The derivation's input** is `enc(u) || key || context`: the label first,
the 32 B key, then the context. The label already carries the length, so `K4`'s
trailing length field is subsumed and its 103 B bound reads as label and
context together. Every label in the table below is 5 B or less, which leaves
the context 98 B. A context of one field sits last as it is; two or more fields
take `encode_string` (AUSP800185:479) on every field but the last. ⚑ *2026-11-22, CP-95: the argument holds only when every field before the last has a length its label fixes or carries `encode_string`; the parent is such a field at exactly 32 B, held by `derive` itself (§7 item 8).*

### The labels at mint

| sum | arm | T | L, bits | F | source |
|---|---|---|---|---|---|
| `DigestUse` | `g-commit` | `0x00` | 512 | none | `records/author-calls.md:670`, `:673`; `K50` |
| `DigestUse` | `g-seam-name` | `0x01` | 192 | none | `:638`, 24 B at the stranger seam; the push at `docs/translations/keccak-sponge.md:417-421` names this label as what keeps the name and the commitment independent; `K5` |
| `DeriveUse` | `d-link` | `0x40` | 256 | none | `.planning/REACH-MODEL.md:275`; `K12`'s pairing output |
| `DeriveUse` | `d-route` | `0x41` | 256 | none | the same line, the ceremony's output |
| `DeriveUse` | `d-slice a` | `0x42` | 256 | `a`: hop 0, holder 1, asker 2 | `.planning/REACH-MODEL.md:488-495`, `R12` at `:762` |
| `DuplexUse` | `x-seal` | `0x80` | 128 | none | `:639`; τ = 128, `docs/arcs/parts/crypto-primitives-K3.md:233` ⚑ **AMENDED 2026-11-22, CP-95.** Read `x-seal t`, `L` = 64 or 128 by `t : TagLen`, `F` none, `t` read by `L` as `x-tag`'s: `80 01 40` and `80 01 80`. The row wrote `x-seal` field-free at 128; `K19` Q9 (`docs/arcs/parts/crypto-primitives-K19.md:253`) put it on `TagLen` by this design's configuration rule (`:196-202`), and `K27` carries it (`docs/arcs/parts/crypto-primitives-K27.md:142`, `:145`, `:147`, CP-81). The 128-bit seal keeps the field-free row's string (§7) |
| `DuplexUse` | `x-tag t` | `0x81` | 64 or 128 | none, `t` read by `L` | `:639`; `:637` |
| `DuplexUse` | `x-keystream` | `0x82` | 0 | none | `:639` |
| `DuplexUse` | `x-wrap` | `0x83` | 128 | none | `:639` |

`L`'s values are the tree's working lengths. Each is `K27`'s to confirm per
site, and a changed value changes the bytes, which is the point of carrying it. ⚑ **AMENDED 2026-10-04 against the arms `K5` (`E217`) and `K35` (`E216`) hand this row.** The table held nine arms and twelve label strings. Three arms join it, each by the extension rule below: `DeriveUse` `d-stage s`, `0x43`, 256, `s` the index of the boot chain's stage set, encoded `43 02 01 00 s` (`docs/arcs/parts/crypto-primitives-K35.md:238`, `:269`); `DeriveUse` `d-epoch`, `0x44`, 256, no fields, encoded `44 02 01 00`, conditional on `K30`'s R2 (`records/author-calls.md:682`, open), and written only if that is ruled, so `0x44` goes to the next `DeriveUse` arm otherwise (`docs/arcs/parts/crypto-primitives-K35.md:242`); `DuplexUse` `x-name`, `0x84`, 128, no fields, encoded `84 01 80` (`docs/arcs/parts/crypto-primitives-K5.md:194`, `:269`). That makes twelve arms and, at one stage value, fifteen strings; at a full stage set of 256 values, 270. Each tag sits in its sum's quarter. Measured 2026-10-04 by a scratch enumeration of every arm at every field value, 270 strings: no string equals or begins another, so the argument above holds over the larger set, and the longest is `d-stage s` at 5 B, so the context keeps its 98 B. `d-stage s`'s one `F` byte caps the stage set at 256 values, and that set has no owner yet (`docs/arcs/parts/crypto-primitives-K35.md:270`), so the arm is written when its field sum exists. ⚑ *2026-10-15, CP-72: `records/author-calls.md:682` is ruled (R2 for a wire session), so `d-epoch` lands in E207 step 1; `d-stage s` stays held until a row owns the boot chain's stage set.* ⚑ **AMENDED 2026-11-22, CP-95, the count.** The note read twelve arms, fifteen strings at one stage value and 270 at a full stage set. Two arms have joined since by this rule, `DeriveUse` `d-commit` at `0x45`, 256, no fields, `45 02 01 00` (`records/author-calls.md:701`; `docs/arcs/parts/crypto-primitives-K19.md:204-206`, `:564-565`), and `DeriveUse` `d-ratchet p` at `0x46`, 256, `p : RStep` (`rs-node` 0, `rs-next` 1), `46 02 01 00 p` (`records/author-calls.md:684`; `docs/arcs/parts/crypto-primitives-K35.md:628-639`), and `x-seal` took `TagLen` (`:186`). Recomputed from `:153` and `:162`: written, thirteen arms, eighteen strings, 306 ordered pairs, none equal, none a prefix, 3 to 5 B; with `d-stage s` counted, fourteen arms, nineteen strings at one stage value and 274 at 256. Probe 1 of this revisit enumerated both sets. §7 holds the table.

### The configuration rule

A parameter rides in the label exactly when two of its values can run over one input under one construction and one key.
The output length does: two lengths over one input are prefix-related (FIPS202:33-34,
`docs/translations/keccak-sponge.md:403`), so it is `L`. A stream is the one case where that relation is the contract:
its reads are prefixes of one output (`docs/arcs/parts/crypto-primitives-K4.md:248`), so it carries `L = 0`, and a caller
who needs two independent lengths takes two fixed-length arms. The tag length does, and a profile that lowers it
(requirement 9, `docs/arcs/crypto-primitives-arc.md:1168-1176`) then yields an independent tag where a truncation would
yield a prefix. The capacity, the round count and the suffix do not: each is a constant of its module
(`docs/arcs/parts/crypto-primitives-K4.md:283`) and has one value per construction. One key can reach both constructions,
and the tag's quarter keeps their inputs apart, under either duplex placement below: the label opens the duplex's input,
or the duplex key is itself derived under a `DeriveUse` arm. `K48`'s encoding and generator ride as a field of the arm
that carries them when `K48` is designed, as its row's security condition already asks. `K28`'s `alg` field needs no byte
here, since the label is absorbed by the construction `alg` names; a migration of this encoding takes fresh tags.

### The extension rule, sized

A new use is one arm in the sum of the entry it calls, one `T`, one `L`, and its
fields. The encoder cases over the sum, so the compiler names it unencoded until
it is written, as the probe in §2 showed, and the gate's injectivity check
reruns over the larger set. The consumers the roster amendment names fit it:
§10's slices are the arms of one field sum, so `R12`'s answer is that sum's arm
count, up to 256; §6's link secret and route key are two `DeriveUse` arms; the
tree's leaf and internal node are two `DigestUse` arms whose `L` is `K6`'s, and
they land with `K6` unless its tree mode separates nodes in its own coding
(Sakura, FIPS202:30, `docs/translations/keccak-sponge.md:432`). The combiner
(`K11`), the hierarchy (`K35`), the replay cache's hash
(`.planning/REACH-MODEL.md:332`) and the cache law's use label (`K45`) each add
their arm with their row. 64 arms per entry kind, with a second byte behind the
unassigned quarter, outruns every consumer the arc names. ⚑ **AMENDED 2026-10-04.** Two rows have added theirs: `K35` (`E216`), named above, two `DeriveUse` arms, and `K5` (`E217`), a consumer this list did not name, one `DuplexUse` arm, entered in the table's note above. `DeriveUse` now holds five of its 64 tags, `0x40` to `0x44` with `d-epoch` conditional, and `DuplexUse` five, `0x80` to `0x84`. ⚑ *2026-11-22, CP-95: `DeriveUse` holds seven, `0x40` to `0x46`, `0x43` reserved for `d-stage s` and `d-epoch` written since CP-72; `DuplexUse` five; `DigestUse` two, with `K6`'s three owed (§7).*

### The duplex

`:621` and `:639` adopt Keyak's arrangement unchanged, so the label takes no
slot of its own in the duplex and rides in an input the published object
already takes. Two placements fit: the label as the opening bytes of the
session's associated data, or a key per use derived through `derive` under a
`DeriveUse` arm, which puts the use in the key `K36` indexes. That choice is
`K19`'s. The batch's item count, if fixed before the session, rides as a field
of a batch arm under the configuration rule; item boundaries are the message's
framing. ⚑ **AMENDED 2026-10-04 against `K5` (`E217`).** `x-name` places as every duplex label does. A name is a function of its content, so its call runs under one fixed nonce per domain key; the label is the same at every call, and pricing that repeated key and nonce is `K30`'s, the nonce discipline (`docs/arcs/crypto-primitives-arc.md:231`, `docs/arcs/parts/crypto-primitives-K5.md:199`). The label's bytes are unchanged by it.

### The limit

The partition holds only for inputs that enter through `start` where it exists, `digest`, `derive` and
`K19`'s entry points. A module exports every data declaration with its constructors
(`lib/module/loader.chiral:198-206`, GAP-28), so a caller holding a key's bytes can build a sponge
state directly and absorb bytes that open with `0x40`, reproducing a derived key as plain bytes. That
is `E206`'s refusal 2 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:69`), and this row inherits it
under either answer to `records/author-calls.md:675`, since Shape N still exports the state record
(`docs/arcs/parts/crypto-primitives-K4.md:214`). `E205`'s exported permutation gives the same reach,
so the guard on the bytes is custody's key type (`docs/arcs/parts/crypto-primitives-K4.md:266-270`),
and the label type only keeps the entry points apart. For the same reason a `Key u` record, once `K36`
builds one, is constructible by any importer under any `u`, so an index over `DeriveUse` would equate
terms and prove no provenance until a constructor can be kept inside its module. The label type itself
needs no such guard: naming an arm is choosing a use, and every arm is a use the module serves.
`records/lenses/problems.md:1588`, PRB-113, records the linearity half and GAP-28 the export half.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Keep SHAKE256's published suffix, or separate by a suffix of the tree's own | RESOLVED | `records/author-calls.md:673`. This also answers `docs/arcs/parts/crypto-primitives-K3.md:332` and `docs/translations/keccak-sponge.md:133`, `:343` |
| 2 | The label's type | RESOLVED | Shape B. The closed-sum carrier is built (§2); the precedent is `.planning/REACH-MODEL.md:293`; the forbid that separates it from Shape A is `K4`'s key type at `docs/arcs/parts/crypto-primitives-K4.md:266-268` |
| 3 | The byte encoding | RESOLVED | `T || left_encode(L) || F`; injectivity argued above; `left_encode` is AUSP800185:458-466; length first by SPONGEFUNCS:589 and :606 |
| 4 | Whether the configuration rides in it | RESOLVED | the rule above, from FIPS202:33-34 and `K4`'s constants at `docs/arcs/parts/crypto-primitives-K4.md:283` |
| 5 | The extension point | RESOLVED | one arm per use in the entry kind's sum, sized above against `.planning/REACH-MODEL.md:275`, `:488-495`, `:762` and `K6` |
| 6 | Each arm's output length | DEFERRED, `K27` | `docs/arcs/crypto-primitives-arc.md:228`; the table carries the working values |
| 7 | The duplex's placement of the label | DEFERRED, `K19` | `docs/arcs/crypto-primitives-arc.md:220`; Keyak's arrangement is unchanged under `:621` |
| 8 | The tree's node labels, or Sakura's own coding | DEFERRED, `K6` | `docs/arcs/crypto-primitives-arc.md:207` |
| 9 | The fields a derivation's context holds | DEFERRED, `K35` | `docs/arcs/crypto-primitives-arc.md:236`, whose row leaves the encoding here and keeps the tree's shape; the framing of several fields is §5's rule above, and the context's length is `K35`'s (`docs/arcs/parts/crypto-primitives-K4.md:148-149`); the budget left to it is 98 B |
| 10 | A label as an erased index on keyed output | DEFERRED, `K36` | `docs/arcs/crypto-primitives-arc.md:237`; the carrier is unbuilt and the export limit above bounds what it proves. ⚑ **AMENDED 2026-10-04 against GAP-29.** The checker holds the index today; its lowering at a concrete index is unbuilt (§2) |
| 11 | The module's position class under requirement 7 | DEFERRED, `K33` | `docs/arcs/crypto-primitives-arc.md:234`. The encoder is pure and reaches no public-key call; it runs at its caller's position, and whether a callee-only module declares one is `K33`'s |

**Requirement 9's four placements.**

| placement | the labels |
|---|---|
| type indices | the entry kind, by which sum an entry accepts. The use as an erased index on keyed output is `K36`'s, unbuilt |
| grades in and out | public in, public out. A label is a constant and carries no secret |
| witness | none. A label checks nothing |
| effects | none. The encoder is a total pure function, `->` |

No question needs the author. `status: draft`.

## 6. The mint packet

- **Elements:** one. The three sums, the encoder and the length function
  constrain each other through the shared tag byte, and the gate checks them as
  one set.
- **Band:** `UNASSIGNED`. The arc holds no reserved block, so the mint takes
  the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The use label: every input to the sponge and the duplex opens with a label from a closed set, SHAKE256's suffix left as published.** Three closed sums by entry kind, `DigestUse`, `DeriveUse` and `DuplexUse`, so a derivation label never reaches `digest` and, at the entry points and for a key held in custody, a derived key leaves only through `derive`'s key type (exported constructors bound the rest, GAP-28). A label encodes as one tag byte from its sum's quarter, the output length in bits as SP 800-185's `left_encode`, and one byte per field, so no encoding is a prefix of another and every input is injective in use and message (`records/author-calls.md:673`). A parameter rides in the label when two of its values can run over one input under one key; the capacity, round count and suffix stay module constants | Not built | SPONGEFUNCS §3.1.1 namespaces; NIST SP 800-185 §2.3 `left_encode` (`SPEC`) | SH |`
- **Ledger row:**
  `| E<NN> | domain | design | the use label: three closed sums by entry kind over one tag byte, encoded as tag, left_encode of the output length in bits, and fields, prefix-free and gated exhaustively | — | SH |`
- **Size:** two new files and one line. `lib/crypto/domain.chiral`, about 100
  lines: four sums of 25 lines, three encoders of 40, the length function of 20,
  `left_encode` for lengths below 2^16 bits in 15, scaled from the probe's
  10-line encoder over five arms. `tools/test/domain.sh`, about 150 lines, on
  `tools/test/crypto.sh`'s pattern of a printing fixture and bash assertions
  (`:13-16`, `:226-234`). One `run_phase` line in `tools/test/run-tests.sh`,
  whose number is the suite owner's. Outside the compiler's closure, as `E206`
  measured for `crypto/` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:75`),
  so no generation is owed.
- **The gate it owes.** (1) every arm's bytes against the table above;
  (2) `left_encode` at 0 against AUSP800185:468-469's example, written there in
  the publication's bit order and read as the bytes `01 00`, and at 64, 128,
  192, 256 and 512 against the definition; (3) pairwise prefix-freeness over
  every label that exists, each arm at every field value; (4) each sum's tags
  inside its quarter. Mutants: two arms on one tag, which (3) convicts; a field
  dropped from `F`, which (3) convicts on `d-slice`; `left_encode`'s length byte
  omitted, which (2) convicts; a tag moved across a quarter, which (4)
  convicts; one arm's `L` read from another's, which (1) convicts.
- **What it hands `E206`.** The sums and `enc` hold under either answer to `records/author-calls.md:675`.
  Step 3 under option L: `start` takes `DigestUse` and absorbs `enc(u)`. Under option N `start` leaves
  the surface and `digest` absorbs `enc(u)` first inside the module. Either way the rows run `g-commit`
  and `g-seam-name` over one input, and check the output equal to step 1's unlabelled sponge
  over `enc(u) || m`. Step 2: `digest` takes `DigestUse` and reads `L(u)`. Step 4 gains a negative row: `digest`
  handed a `DeriveUse` fails to elaborate. Step 5: `derive` takes `DeriveUse` and absorbs
  `enc(u) || key || context`, with no trailing length, and asserts `|enc(u)| + |context| ≤ 103`.
- **What it hands `K19`.** `DuplexUse` with four arms from `:639`, `x-tag`'s
  length carried in `L` per `:637`, and the placement choice of §5. ⚑ **AMENDED 2026-10-04 against `K5` (`E217`).** `DuplexUse` hands `K19` five arms: the four from `:639` and `x-name`, with its fixed nonce per domain key priced by `K30`. ⚑ *2026-11-22, CP-95: `x-seal`'s length is carried in `L` per `:637` too, by `t : TagLen` (`:186`).*
- **Related:** [[arcs/crypto-primitives-arc]] rows `K4` (`E206`), `K19`, `K27`,
  `K35`, `K36`, `K6`, `K33`, `K48`; [[translations/keccak-sponge]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.

## 7. Revisit, 2026-11-22: level with the `E207` SPEC (CP-95)

The trigger is `docs/elements/specs/E207-domain-separator-SPEC.md`, `status:
audited`, which stated it was ahead of this design on three points
(`docs/elements/specs/E207-domain-separator-SPEC.md:578-583`) and carries the
recount at `:494-502` and `:605-620`. Verdict AMEND: the shape, the encoding,
the configuration rule and the extension rule hold, and every change below is
an arm the extension rule admits or a statement of what the rules already fix.

### The labels, as written

| sum | arm | T | L, bits | F | bytes, hex | rests on |
|---|---|---|---|---|---|---|
| `DigestUse` | `g-commit` | `0x00` | 512 | none | `00 02 02 00` | `:181` |
| `DigestUse` | `g-seam-name` | `0x01` | 192 | none | `01 01 C0` | `:182` |
| `DeriveUse` | `d-link` | `0x40` | 256 | none | `40 02 01 00` | `:183` |
| `DeriveUse` | `d-route` | `0x41` | 256 | none | `41 02 01 00` | `:184` |
| `DeriveUse` | `d-slice a` | `0x42` | 256 | `a : Aud`, 0 to 2 | `42 02 01 00 a` | `:185` |
| `DeriveUse` | `d-stage s` | `0x43` | 256 | `s`, `key-custody/KC99`'s stage sum | `43 02 01 00 s` | `:192`; held, item 5 |
| `DeriveUse` | `d-epoch` | `0x44` | 256 | none | `44 02 01 00` | `:192`; `records/author-calls.md:682` |
| `DeriveUse` | `d-commit` | `0x45` | 256 | none | `45 02 01 00` | `records/author-calls.md:701`; `docs/arcs/parts/crypto-primitives-K19.md:204-206`, `:564-565` |
| `DeriveUse` | `d-ratchet p` | `0x46` | 256 | `p : RStep`, `rs-node` 0, `rs-next` 1 | `46 02 01 00 p` | `records/author-calls.md:684`; `docs/arcs/parts/crypto-primitives-K35.md:628-639` |
| `DuplexUse` | `x-seal t` | `0x80` | `t : TagLen`, 64 or 128 | none, `t` read by `L` | `80 01 40`, `80 01 80` | `docs/arcs/parts/crypto-primitives-K19.md:253`; `docs/arcs/parts/crypto-primitives-K27.md:142`, `:145`, `:147` |
| `DuplexUse` | `x-tag t` | `0x81` | 64 or 128 | none, `t` read by `L` | `81 01 40`, `81 01 80` | `:187` |
| `DuplexUse` | `x-keystream` | `0x82` | 0 | none | `82 01 00` | `:188` |
| `DuplexUse` | `x-wrap` | `0x83` | 128 | none | `83 01 80` | `:189` |
| `DuplexUse` | `x-name` | `0x84` | 128 | none | `84 01 80` | `:192` |

1. **`x-seal t`.** The configuration rule (`:196-202`) puts the tag length in
   the label because a profile that lowers it must get an independent tag;
   `x-seal` field-free at 128 broke that for seals, and `K19` Q9 applied the
   rule. The field is `F`-free for the reason `x-tag`'s is: its value is read
   by `L`, so a separate byte would carry nothing `L` does not. `x-seal t128`
   keeps the string the field-free row wrote, `80 01 80`.
2. **`d-commit`.** The key-committing block of `:701` is a derivation output
   at 32 B, a use of its own, so one `DeriveUse` arm, the next free tag past
   `d-epoch`.
3. **`d-ratchet p`.** The serial edge's two inputs, the step's node and the
   successor, are two PRF calls at distinct inputs; `p` is a closed-sum index,
   so it is `F` by `:162`, and since its value does not change `L` it cannot
   ride in `L` as `TagLen` does. A third value has no spelling.
4. **The counts.** Recomputed from `:153` and `:162` by probe 1 (a scratch
   enumeration of every arm at every field value from AUSP800185:458-466):
   `DigestUse` 2 arms, 2 strings; `DeriveUse` 6 written arms, 9 strings;
   `DuplexUse` 5 arms, 7 strings; thirteen arms, eighteen strings, 306 ordered
   pairs, none equal and none a prefix, 3 to 5 B. With `d-stage s` at its full
   256 values, fourteen arms and 274 strings, 74,802 ordered pairs, none equal
   and none a prefix. The longest label stays 5 B, so the context keeps its
   98 B. The `E207` SPEC's figures (`:494-502`, `:605-620`) agree. The older
   figures at `:192` and `:223` are kept inside their ⚑ notes.

### What the design states for the arms it does not write

5. **`d-stage s`.** A `DeriveUse` arm, `0x43`, `L` 256, one `F` byte, the
   index of a value of the boot chain's stage sum. The arm is this design's;
   the closed set its field ranges over is `key-custody/KC99`'s to define
   (`docs/arcs/key-custody-arc.md:697`, which wants the set as a closed sum per
   profile). Until `KC99`'s design gives that sum the code holds no `d-stage`
   arm and no tag 67, and `0x43` is written by nothing else. One `F` byte caps
   the sum at 256 values in every profile; the code at that cap holds 274
   strings (item 4), as the `E207` SPEC says
   (`docs/elements/specs/E207-domain-separator-SPEC.md:500-502`). A `KC99`
   profile past 256 stages is a revisit trigger for `:162` here, not a second
   byte chosen at `E207`'s build.
6. **The stream label.** No `DigestUse` stream arm is owed for what is
   specced, and that follows from this design's rules. The extension rule
   writes an arm when a row names its use (`:211-214`); the configuration rule
   gives a stream arm its form, `L = 0` (`:158-161`, `:198-200`), as
   `x-keystream`'s; and every specced reader of the unkeyed sponge reads a fixed
   length under a fixed-length arm
   (`docs/elements/specs/E207-domain-separator-SPEC.md:533-558`). The same rule
   bounds the product: under a fixed-length arm a read longer than `L(u)` has
   the shorter output as its prefix, the relation `:197` puts `L` in the label
   to break, so a read past `L(u)` is no use of that arm and the product
   `squeeze` stops at `L(u)`. A stream arm lands at `L = 0` and the next free
   `DigestUse` tag when a row names its caller. The rows that would name one
   are those the SPEC lists at `:558`: `crypto-primitives/K34`, `K25`,
   `key-custody/KC31`, `KC89`, and `K12`'s first oracle if its parameter set
   leaves the count open. The question closes here and is carried open nowhere
   else.
7. **The tree mode's arms.** `crypto-primitives/K6`'s six arms (`DigestUse`
   `g-leaf`, `g-node`, `g-root`; `DuplexUse` `x-leaf`, `x-node`, `x-root b`)
   and the field sum `Band` wait on `K6`'s mint, and `g-leaf`'s and `g-node`'s
   `L` waits on `records/author-calls.md:693`, `unreviewed`. Nothing is added
   here. `:217-219` reads two `DigestUse` arms; `K6` under
   `records/author-calls.md:692` claims six by the extension rule, and they
   enter this table at its mint.

### What the injectivity argument assumes about lengths

8. The argument at `:164-167` shows that `enc(u) || m` determines `u` and the
   string `m`. A derivation's `m` is the parent's bytes followed by the
   context (`:170-175`), and the string determines the two only when the
   parent's length is fixed. Probe 1 confirmed the failure otherwise: under
   `d-link`, a 33 B parent `p || c0` with context `c1…` and the 32 B parent `p`
   with context `c0 c1…` are one input. So the argument assumes this, for every
   arm of every sum:

   - **Every field before the last has a length its label fixes, or carries
     `encode_string`** (AUSP800185:479). The parent is the first kind: exactly
     32 B under every `DeriveUse` arm, the length of a derived node at `L` =
     256, and it is written unframed, as `:171` writes it and as the `E216`
     SPEC's pinned answers read it (`40 02 01 00 ‖ P ‖ C`). A context's fields
     before its last are the second kind (`:174-175`).
   - **The last field runs to the input's end and carries no length.** One
     context field, an empty context (`d-ratchet rs-node`), and a digest's
     message all sit last. SHAKE256's input is the whole string, so a free
     final field needs no delimiter; SP 800-185's TupleHash frames every field
     including the last (AUSP800185:848), which the fixed-width parent and the
     final position make unnecessary here.

   The parent at 32 B is a precondition of `derive`, held by `derive` itself at
   the entry point, where `:238` says the partition holds; it is not a
   discipline left to callers, since a caller handing 33 B would reach the
   collision with no type in the way (`docs/arcs/parts/crypto-primitives-K35.md:361-362`:
   `Node`'s field is `Bytes` and `with-root` takes any length). The enforcer is
   `E206` step 5's `derive`. Its form, a refusal of a parent that is not 32 B
   or a fixed-width parameter type, is the surface `E216` calls, owed to the
   revisit of `docs/arcs/parts/crypto-primitives-K35.md` §7 item 2 with the
   `E206` SPEC (`docs/elements/specs/E206-keccak-sponge-SPEC.md:613`). Of the
   three forms that line lists, the third, the parent framed by `encode_string`,
   is a different encoding from this design's and would change every
   derivation's bytes; under this design the parent is a fixed field and is not
   framed. A root that is not 32 B is refused at its first derivation under
   either form, so how a root reaches 32 B is `E216`'s. Lengths are public, so
   the check branches on no secret byte.

**Prior art.** TupleHash frames each field with `encode_string`
(AUSP800185:848); `K4`'s fixed-width key before the context and KMAC's
`right_encode(L)` in the input (AUSP800185:755) are the forms this design
already cites. No query ran.

Lines 1 to 319 keep their numbers. Lines edited in place: `:9`, `:161`,
`:175`, `:186`, `:192`, `:223`, `:314`.
