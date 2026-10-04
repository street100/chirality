---
row: crypto-primitives/K49
arc: crypto-primitives
title: the compression fence: every lever of `K48` whose output length varies with content runs inside it, so the CRIME shape has no spelling. A compression context is typed by secrecy label, so attacker-controlled bytes never share a context with a secret. A length that would reveal content is padded to a typed size class before the seal. Compression over a secret is named as a timing path, since its running time follows its content (`native-protocol/N5`). **Saves** nothing, and it is the condition `K48`'s savings are kept under. **Costs** the padding up to the next class boundary on every message, and `.planning/REACH-MODEL.md:648` prices the class's own leak at log2 of the class count, in bits per packet. **Security condition:** the label is the secrecy lattice A6 of `.planning/CAPABILITY-USER-MODEL.md:77`, `{L, H}` first, which lands with the grade decision `GS2`. A secrecy label marks a secret and leaves attacker influence unmarked once a join has raised attacker bytes to `H`, so whether the fence needs an integrity label beside it is this row's to decide. No requirement here names a secrecy refusal, and the row reads requirement 7 for its padding half. Research owed: `KO5`
kind: law
origin: new
req: 7
status: blocked
needs-author: [Q1, Q2]
updated: 2026-10-04
---

# crypto-primitives/K49: the compression fence

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a length an observer sees is a function of size classes alone,
  and no byte an attacker chose can change which class a secret lands in. Two
  leaks are in scope. A passive one, where a compressed length tells an
  observer something about content, and an active one, the CRIME shape, where
  an attacker places chosen bytes beside a secret and reads the length for
  whether they matched. Compression over a secret is a named timing path.
- **Serves:** requirement 7 of [[arcs/crypto-primitives-arc]], "each primitive's
  wire output is a stated number checked against §12's budget table rather than
  read off the implementation" (`docs/arcs/crypto-primitives-arc.md:152-154`), for
  the padding half, as the row reads it (`:705`). The separation half serves no
  numbered requirement: the row says so itself, "No requirement here names a
  secrecy refusal" (`:705`). That gap is reported in §6 and left to the arc.
- **Goal:** [[goals/own-web]], condition 4, "Every layer's crypto is
  chirality's own, post-quantum, with the configuration derived from the
  target."

## 2. What the tree holds

Measured 2026-10-04.

- **Bank:** no bank names compression, padding or information flow
  (`docs/banks/INDEX.md`). The nearest shards are the port bank's two membrane
  directions. Shard 4, "inbound verifies integrity" (`docs/banks/port.md:184-185`),
  means an extern's return checked against its declared type, and it has "No
  live referent" since the Python oracle left (`:192`). Shard 5, the outbound
  membrane that confines, is "**NOT BUILT**" and "overlaps E44"
  (`docs/banks/port.md:206`, `:215`). Neither marks a value as attacker
  influenced. A bank for information flow is owed (§6).

| what exists | where | rung | reached by |
|---|---|---|---|
| the length class each `K48` lever declares: fixed when the type alone sets the length, variable when the content does | `docs/arcs/parts/crypto-primitives-K48.md:137-139` | DESIGNED | `K48`'s two elements, unminted |
| the variable levers: an unbounded list (`:159`), the dictionary (`:199-201`), generators (`:242`), the predictor (`:252-254`); a session table "permits the CRIME shape whenever attacker bytes and secret bytes share one table" (`:225-227`) | `docs/arcs/parts/crypto-primitives-K48.md` | DESIGNED | blocked on `records/author-calls.md:677-679` |
| what `K48` hands here: the secrecy label on a context, the size class, the packet count a message spends | `docs/arcs/parts/crypto-primitives-K48.md:307-312`, `:295-296` | DESIGNED | this row |
| the secrecy lattice A6, `{L, H}`, meet as `+`, join as `·`, "a declassification capability with no constructor" | `.planning/CAPABILITY-USER-MODEL.md:77` | DESIGNED | lands with `GS2` (`.planning/DISPATCH-QUEUE.md:444`), whose roster home is `enforcement/N30` (`docs/arcs/enforcement-arc.md:584`) |
| information flow as a grade factor, "the two-point instance is `{L, H}`" | `docs/decisions/decision-grade-factors.md:76` | DESIGNED | superseded in part by `GS2`, unbuilt |
| the seat: the label is a grade, non-interference a typed proof over it | `docs/definitions/open-edges.md:60-78` | DESIGNED | `E44`, `design` (`docs/elements/ledger.md:238`) |
| an integrity notion: "Inbound (B to A) verifies, governing integrity" | `docs/definitions/open-edges.md:455` | DESIGNED | port Shard 4, no live referent |
| no integrity algebra among A1 to A9 | `.planning/CAPABILITY-USER-MODEL.md:72-80` | absent | nothing |
| `Secret`, an opaque linear porttype; "once revealed the Bytes are ordinary and untracked", information-flow labelling deferred to E44 | `lib/capability/secret.chiral:21`, `:9-12` | IMPLEMENTED | `E40`, `built` (`docs/elements/ledger.md:236`) |
| a compressor of any kind | `grep -rli 'compress\|deflate\|lz77\|huffman' lib prog`: one hit, a comment at `lib/prelude/list.chiral:153` | absent | nothing |
| a padding function or a size class | `grep -rn 'size-class\|size class\|pad-to\|padme' lib prog`: no hit | absent | nothing |
| the padding primitive: an outside view, a size class, an authorized view, the padding a quantity-0 part, one geometric rounding | `.planning/DISPATCH-QUEUE.md:608` (CL8) | direction, "a row, then design" | no roster row |
| the wire's rounding, ruled by the author after FD-85: "the wire takes Padmé, its overhead at most 11.11% of real bandwidth and a size kept to about 2%", and "The same rounding rule serves the wire's size classes (CL5, `K49`)" | `.planning/DISPATCH-QUEUE.md:598` (CL4) | ruled | no roster row |
| Padmé's published bound: leakage "length M to a practical optimum of O(log log M ) bits" (OBPADME:55), overhead "at most 12% and decreas" (OBPADME:705) | `records/findings.md` FD-85 at `:3421` | pinned | CL4, CL8 |
| streams packed into fixed sealed packets, volume by "geometric rate classes", constant-rate cover an opt-in | `.planning/DISPATCH-QUEUE.md:599` (CL5) | direction | no roster row |
| the radio packet: a 256 B payload (`.planning/REACH-MODEL.md:632`), 16 B of it the tag (`docs/arcs/parts/crypto-primitives-K47.md:219-220`), 266 B on air (`:235`) | as cited | DESIGNED | `K47`, `K48` |
| the class's price: "payload size classes", "log2 of the class count, in bits, per packet" | `.planning/REACH-MODEL.md:648` | DESIGNED | this row |
| the length as a release: delimited release with the length as a public output fits it (AUCTVERIF:1341); "a length that a tool treats as public is a release whose safety the protocol layer decides"; robust declassification asks that an attacker who chooses an input learn no more than a passive observer (DCZMROBUST:45, :87) | `records/findings.md` FD-92 at `:3560`, sections 3 and 4 | pinned, `OPEN` | `K54`, CW18 |
| CRIME, BREACH, HEIST, HPACK's never-indexed literal, deduplication | `records/findings.md` FD-96 at `:3644`, ten pins; CRIME held through CMPRFC7541:1073 | pinned, `OPEN` | `KO5`, `docs/arcs/crypto-primitives-arc.md:774`, run |
| the constant-time judgment | `docs/arcs/native-protocol-arc.md:64` (`N5`, "not started"); `K54` last in the arc (`records/author-calls.md:672`) | open | nothing |
| a module exports every constructor | `records/lenses/gaps.md:383` (GAP-28) | open | nothing |
| a record holding a quantity-1 field lacks linearity | `records/lenses/problems.md:1588` (PRB-113) | open | nothing |
| a guard joined by `and` proves neither bound | `records/lenses/problems.md:1602` (PRB-114) | open | nothing |

⚑ The CRIME and BREACH row read "unpinned" with `KO5` unrun. FD-96 ran it on
2026-10-04 and pinned ten sources.

### Probes, 2026-10-04

Eight scratch programs in the scratchpad, run with `bin/chirality run`, and
deleted afterwards. Each declares `(data Lbl () (lo) (hi))`, a source
`(data Src ((l Lbl)) (src (b Bytes)))` and a context
`(data Ctx ((l Lbl)) (ctx (st Bytes)))`, with
`absorb : (-> (0 l Lbl) (Ctx l) (Src l) (Ctx l))` appending a source's bytes to
a context and `clen` returning a context's length.

| # | form | result |
|---|---|---|
| P1a | `(absorb hi (ctx-at hi …) (src-at hi …))` | lowers and runs, exit 4 |
| P1b | the same with `(src-at lo …)`, attacker bytes into an `H` context | `load: type mismatch` |
| P2 | the same with the bare constructor `(src …)` | lowers and runs, exit 4 |
| P3 | `raise : (-> (Src lo) (Src hi))`, a `case` that rebuilds the source | loads; does not lower, `call target not lowered: raise` |
| P4 | `cat2 : (-> (0 a Lbl) (0 b Lbl) (Src a) (Src b) (Src (jn a b)))`, `jn` the two-point join | `load: type mismatch` |
| P4c | `cat2` returning `(Src b)` and called at `lo hi` | lowers and runs, exit 3 |
| P4d | `(clen (jn lo hi) <an H context>)` | `load: type mismatch` |
| R1 | Padmé, the published formula, over byte lengths and over packet counts at 240 B of content per packet | the table below |

So an index over a closed sum refuses a label mismatch (P1b) and lowers when
generic (P1a), as `K27` found for its tag length
(`docs/arcs/parts/crypto-primitives-K27.md:93-108`). It constrains nothing a
fence needs. Any importer writes attacker bytes at `hi` with the constructor
(P2, GAP-28). Any function relabels by its own signature (P3 loads, P4c runs),
so attacker bytes concatenated into an `H` result typecheck. And the join has
no spelling, since an index that applies a function is never reduced (P4, P4d).

R1, the classes a message's length falls into, computed from Padmé's formula
(E = ⌊log2 L⌋, S = ⌊log2 E⌋ + 1, the low E − S bits rounded up) with 240 B of
content per radio packet, the 256 B payload less its 16 B tag:

| messages up to | packet counts, unpadded | Padmé byte classes | packet counts after Padmé | power-of-two packet counts |
|---|---|---|---|---|
| 4 KiB | 18, 4.17 bits | 108, 6.75 bits | 18, 4.17 bits | 6, 2.58 bits |
| 64 KiB | 274, 8.10 bits | 172, 7.43 bits | 82, 6.36 bits | 10, 3.32 bits |
| 1 MiB | 4370, 12.09 bits | 300, 8.23 bits | 210, 7.71 bits | 14, 3.81 bits |

Below 4 KiB the packet is coarser than Padmé's classes: padding in bytes leaves
the 18 counts at 18 and spends one extra packet on 672 of the 4096 lengths.
Padmé applied to a packet count leaves every count up to 8 exact, since its
first rounding is 9 to 10. The worst overhead the formula gives is 11.6%, at a
129 B length padded to 144, which sits under OBPADME:705's 12% and over FD-85's
11.11%; this run left unchecked the range FD-85's figure covers.

## 3. The delta

1. **No fence exists, and no compressor.** The levers it fences are `K48`'s,
   designed and unbuilt.
2. **The secrecy label alone cannot state the fence.** A join raises attacker
   bytes to `H`, and an `H` context then takes them, so a label that marks only
   secrecy permits the CRIME shape after any concatenation. The published
   answer to a release an active attacker can steer is a second lattice, for
   integrity: robustness "results from an interaction between the
   confidentiality and integrity properties of the system" (DCZMROBUST:92), and
   integrity constraints are given "by simply giving another lattice of
   integrity levels" (DCZMROBUST:537). The tree marks integrity only as a check
   at the inbound crossing (§2), and carries no integrity label on a value.
   ⚑ This item said a secrecy label alone cannot state the fence. FD-96,
   2026-10-04, finds that true of a label the join collapses (Shape A) and
   false of one kept on each span through concatenation: Debreach states the
   fence with secrecy marks alone (CMPDEBREACH:718, :750). §4 lists it as
   Shape D.
3. **No carrier holds either label.** `GS2` is unbuilt, and today's index is
   forgeable (P2), relabelable (P3, P4c), and has no join (P4).
4. **No size class.** CL8 is a direction without a row, CL4's Padmé is ruled
   without a function, and nothing says what unit the class rounds on a wire
   whose packet is fixed.
5. **No statement of what a class may follow.** Whether a message's packet
   count may follow its compressed length is open (`K48.md:295-296`).
6. **The release is undecided upstream.** Whether a length may be released, and
   how a release is typed, is `K54`'s with CW18's research, and FD-92 finds no
   single rule.

**Verdict:** a delta.

## 4. The shapes

### Where the CRIME shape lives

A lever's output length is a sum over its inputs plus a cross term between
them. The cross term is the oracle: it changes when an attacker's bytes match a
secret's. Read across `K48`'s levers, derived here and unpinned:

| lever (`K48`) | cross term between parts | what it leaks with no fence |
|---|---|---|
| an unbounded list (`:159`) | none; its length is its count | the count |
| the dictionary, by name (D1, `:203-213`) | equality with the receiver's holdings | whether a secret equals a held value, an equality oracle wherever an attacker can place a value in those holdings; and the reverse, whether an attacker's value sent by name equals a held secret (⚑ under Shape B) |
| a session table (D2, `:215-227`) | every earlier entry | the CRIME shape |
| a generator, as a delta against a held base (`:240-241`) | the base | the CRIME shape when an attacker chose the base |
| a static predictor (P1, `:256-261`) | none beyond the coder's final rounding | each part's own coded length |
| an adaptive predictor (P2, `:263-271`) | every earlier symbol | the CRIME shape |

⚑ The table was "derived here and unpinned". FD-96, 2026-10-04, pins the
session table's row (CMPRFC7541:1073) and the dictionary's (CMPRFC9842:681).

Padding the whole message to a class closes none of it. An attacker who
controls one part tunes its length until the total sits on a class boundary;
the class then flips on one byte of the secret's length, and repeated with
other offsets it reads that length exactly. The same holds for an uncompressed
variable field. BREACH aligns a response to a block's tipping point with a
filler (CMPBREACH:287, :291), and HEIST searches a TCP window the same way
(CMPHEIST:208-220).
⚑ Said "from memory for BREACH and unpinned, and `KO5` owes it"; FD-96 pins
both attacks, 2026-10-04.

### Separation

#### Shape A: the secrecy label alone

- **Form:** the row's text. A context is `(Ctx s)`, and absorbs only inputs at
  `s`.
- **Costs:** nothing beyond `GS2`'s label.
- **Forbids:** an `L` input entering an `H` context before any join. It permits
  attacker bytes joined with a secret, which are `H`, entering an `H` context,
  which is the CRIME shape. Measured, today's index cannot even state the join
  (P4) and any function relabels (P4c).

#### Shape B: secrecy and integrity, the release made robust

- **Form:** every input to a variable lever carries a secrecy label and an
  integrity label, integrity two-point first: `T` for bytes no attacker chose,
  `U` for bytes an attacker chose or influenced. Integrity combines downward, so
  a value built from any `U` input is `U`. A context that holds any `H` input
  refuses every `U` input. A by-name reference for an `H` value is chosen only
  against holdings of integrity `T`, and otherwise the value travels inline. A
  delta's base joins its context. Raising integrity is an endorsement
  capability with no constructor, on A6's pattern for declassification
  (`.planning/CAPABILITY-USER-MODEL.md:77`). A byte takes `U` where it crosses
  inbound from outside the domain, which is port Shard 4's crossing.
- **Costs:** a second lattice beside A6 in `GS2`, which no algebra among A1 to
  A9 carries; an integrity label at every inbound crossing, where Shard 4 has
  no live referent; one context per secrecy-and-integrity class of a message,
  so the savings across classes are lost.
- **Forbids:** the CRIME shape by type, on every lever above: a context mixing a
  secret with chosen bytes, a session table or adaptive model fed both, a
  by-name choice steered through attacker-placed holdings, and a delta over an
  attacker's base. It is the published form of the property (DCZMROBUST:87,
  "through active attacks than they can through passive observation").

⚑ The by-name rule covered one direction, a secret sent by name against
holdings an attacker placed. FD-96, 2026-10-04, pins the reverse: attacker
bytes sent by name against holdings that contain a secret, the size answering
whether a guess equals it (CMPHPS:256-268, CMPRFC9842:681). Shape B catches
that only if the receiver's holdings count as part of the context; the form
says so for a delta's base and leaves it unsaid for by-name holdings. The
published fixes are the symmetric rule, where only the entity that created a
value can extract it (CMPRFC7541:1134), and removing what the attacker
observes, as server-side deduplication does (CMPHPS:527, CMPDEDUP:125).

⚑ The costs omitted that a secret beside bytes no attacker chose, in one
context, still leaks against data an observer knows (CMPRFC9842:676,
CMPKELSEY:266). Per-part padding bounds that leak to the part's class, and its
release stays with `K54` (FD-96, 2026-10-04).

#### Shape C: structure with no labels

- **Form:** one context per field, no state crossing fields, every field padded
  alone.
- **Costs:** nothing new in the type system.
- **Forbids:** a cross term between two fields. It cannot see a single field
  composed upstream from attacker bytes and a secret, a request line and a
  cookie in one string being that case, and it leaves the by-name equality
  oracle open. It also forbids nothing once `K48`'s Q2 admits adaptive state,
  and this design does not lean on Q2's answer.

#### Shape D: secrecy kept per span

- **Form:** a value is a sequence of spans, each with its own secrecy label,
  and concatenation keeps the spans where `·` raises the whole value. No match
  and no model state may start in or extend into an `H` span (CMPDEBREACH:718),
  so a secret enters a context as a literal and no attacker byte matches
  against it. Debreach states the fence with these marks alone and proves
  non-interference for the LZ77 stage (CMPDEBREACH:750); Alawatugoda, Stebila
  and Boyd prove the same separation under a filter no prefix or suffix can
  fool (CMPASB:143, :591). Holdings that contain an `H` span answer no by-name
  or delta reference in either direction.
- **Costs:** a label indexed by span in `GS2`, where A6 labels a whole value,
  and a carrier whose concatenation keeps spans, which today's index cannot
  state (P4). The label has to survive every relay that may recompress, as
  HPACK's never-indexed literal must, which no intermediary may re-encode
  (CMPRFC7541:1167, :1183). The carrier has to resist a forged span boundary,
  which GAP-28 leaves open (P2). A secret span gains nothing from compression.
  Each published guarantee leaves the secret span's length outside it
  (CMPDEBREACH:730, :750; CMPASB:527), and per-part padding covers that.
- **Forbids:** a match or a model update across a secret span's boundary, on
  the session table and the adaptive predictor, and a by-name or delta
  reference into an `H` span. The rule keys on the secret, so it needs no mark
  on attacker influence. Debreach's proof covers the LZ77 stage only, and the
  same rule over an adaptive predictor's model is derived here. Whether this
  shape or Shape B's integrity lattice carries the fence is Q1's.

### Padding

The tree settles the unit of padding. CL8 gives the size class to "a value"
(`.planning/DISPATCH-QUEUE.md:608`), so each part is padded alone, before the
packer sees it, and an attacker who tunes a part moves only its own class.
Padding the whole message is the failure above. Each part is padded to its CL8
class, rounded by the wire's rule, Padmé, ruled at `.planning/DISPATCH-QUEUE.md:598`.
The padding is CL8's quantity-0 part and carries no runtime presence beyond the
filler CL5 places.

What a message's packet count follows is settled the same way. The outside view
of a value is its class (CL8), so the length the fence hands CL5's packer is
the sum of its parts' classes, and no raw compressed length reaches the packer.
Whether packed packets then show a per-message count, a rate class, or nothing
under cover is CL5's volume rule (`.planning/DISPATCH-QUEUE.md:599`).

One point is open. On the radio wire the packet is coarser than Padmé below
4 KiB (R1), so classes in bytes spend packets and hide nothing there, and
classes over the packet count leave every message of 8 packets or fewer at its
exact count. Q2 carries it.

⚑ Padding each part alone appears in no source FD-96 consulted (its §4 and §7,
2026-10-04), so the unit rests on CL8 and on this design's reasoning. It holds
under two conditions this design already states: no raw compressed length
reaches the packer, and the parts are the contexts separation draws, so no
part's class is computed over a context an attacker feeds. It covers the gap
Debreach and Alawatugoda et al. leave, the secret span's length
(CMPDEBREACH:730, CMPASB:527).

### The timing path

Compression over a secret runs in time that follows its content. The fence
names each variable lever over an `H` input as a timing path for
`native-protocol/N5` and `K54`, and builds no constant-time form of it. Until
`K54` lands, every such lever is a named limit at its site, as the tag check is
(`records/author-calls.md:672`).

## 5. The call

- **Chosen:** Shape B for separation, per-part padding to CL8's class under the
  wire's Padmé, and the timing path named. Shape A forbids nothing the CRIME
  shape needs once a join has run, and Shape C cannot see composition upstream
  of a field. B rests on a lattice the tree does not hold, so Q1 carries it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does the fence carry an integrity label beside the secrecy label? | NEEDS-AUTHOR, Q1 | the tree holds integrity as an inbound check and no integrity algebra (§2); DCZMROBUST:92 and :537 make it the published form; recommended yes; FD-96 adds per-span secrecy (§4 Shape D) as a second published form |
| 2 | On the radio wire, are classes taken over bytes or over the packet count, and is there a smallest class? | NEEDS-AUTHOR, Q2 | CL4 rules Padmé and names no unit; R1 measures both units; a smallest class is an idea the tree does not hold |
| 3 | Is a part padded alone or the message as a whole? | RESOLVED | alone, by CL8's "a value has an outside view, a size class" (`.planning/DISPATCH-QUEUE.md:608`) |
| 4 | Does the fence use CL8's size class? | RESOLVED | yes, CL8 at `:608`, rounded by the wire's Padmé ruled in CL4 at `:598`, which names `K49` |
| 5 | May a message's packet count follow its compressed length? | RESOLVED | it follows the sum of its parts' classes and never the raw length, by CL8's outside view (`:608`); what the packets then show is CL5's (`:599`) |
| 6 | May a length be released at all, and how is the release typed? | DEFERRED(`K54`) | FD-92 at `records/findings.md:3560` finds no single rule; the length fits delimited release, and its safety is decided at the protocol layer, which this fence states; CW18 at `.planning/DISPATCH-QUEUE.md:634` |
| 7 | The secrecy label's carrier | DEFERRED(`enforcement/N30`) | `GS2` (`.planning/DISPATCH-QUEUE.md:444`); A6 at `.planning/CAPABILITY-USER-MODEL.md:77` |
| 8 | Compression over a secret in constant time | DEFERRED(`native-protocol/N5`, `K54`) | named here as a timing path, built there |
| 9 | Which levers exist, and whether any keeps adaptive state | DEFERRED(`K48`) | `records/author-calls.md:677-679`; Shape B fences every case, so no answer moves this design |
| 10 | The rounding function and the class type themselves | DEFERRED(a CL8 row, owed) | CL8 is "a row, then design"; no roster row holds it, reported in §6 |

**Named limits, each carried into the SPEC:**

- **GAP-28.** Any importer constructs a labelled source at any label (P2), so a
  label held as a data index is forgeable until an exported type can keep its
  constructors. The label must come from `GS2`'s carrier, whose declassification
  and endorsement capabilities have no constructor.
- **PRB-113.** A context with adaptive state is a record holding that state,
  which lacks linearity, so nothing stops one context being copied and reused
  across two messages, which lets history cross them. The rule that a context
  serves one part, consumed when it finishes, is unenforced until PRB-113
  closes.
- **PRB-114.** The class function's range checks nest as cases; one joined by
  `and` proves neither bound.
- **The release.** Whether a class index may leave at all stands with `K54` and
  FD-92; this fence is the protocol-layer statement FD-92 says a length's
  safety needs, and it adds no declassification of its own.
- **The timing path.** Every variable lever over an `H` input runs in time that
  follows its content until `K54` lands.

**The questions, in plain words.**

- **Q1.** A secrecy label says what is secret. It cannot say which bytes an
  attacker chose once those bytes are joined with a secret, and that is the
  case the fence exists for. Should the label carry a second part, integrity,
  so that a compression context holding a secret refuses any byte an attacker
  chose or influenced? The published theory of a release an active attacker
  can steer uses exactly that second lattice. The recommendation is yes, as a
  factor of the grade decision `GS2`.
  ⚑ Q1 named one published answer. FD-96, 2026-10-04, finds a second, the
  secrecy label kept on each span through concatenation (§4 Shape D), so Q1
  weighs an integrity part against per-span secrecy. The recommendation
  predates Shape D.
- **Q2.** The wire rounds sizes with Padmé. A radio packet carries 240 B of
  content, which is coarser than Padmé's steps for any message under about
  4 KB, so rounding in bytes there spends extra packets and hides nothing.
  Rounding the packet count instead leaves any message of 8 packets or fewer
  at its exact count. Which unit does the radio profile round, and should it
  have a smallest class that every short message is padded up to?

## 6. The mint packet

- **Elements:** one. Separation and padding constrain each other: per-part
  padding is what stops an attacker's part from moving a secret's class, and
  the parts are the contexts separation draws. The padding primitive itself is
  CL8's, owed as its own row, and this element consumes it.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so it mints the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **The compression fence: a context that holds a secret refuses any byte an attacker chose, and every variable length is padded per part to its size class before the seal.** Each input to a variable-length lever of K48 carries a secrecy and an integrity label; a context holding any H input refuses every U input; a by-name reference for an H value is chosen only against holdings of integrity T; each part is padded alone to its CL8 class under the wire's Padmé, so the packer sees classes and no raw compressed length; each lever over an H input is a named timing path for native-protocol/N5 and K54 | law | Zdancewic and Myers, robust declassification (DCZMROBUST); Padmé (OBPADME); CRIME, BREACH and HEIST, FD-96 (CMPRFC7541:1073, CMPBREACH:287, CMPHEIST:208) | PAPER | The CRIME shape needs attacker bytes and a secret in one context, and a secrecy label alone permits it after any join (DCZMROBUST:92, :537) | SH |`
- **Ledger row:**
  `| E<NN> | fence | design | the compression fence: secrecy and integrity labels on every variable-length lever's context, per-part padding to the CL8 class, the timing path named | K48's elements, a CL8 row, enforcement/N30 | SH |`
- **Size:** one module of about 150 lines for the context type, `absorb`, the
  finish that pads to a class, and the timing-path declarations; one gate
  script of about 90 lines; six reject fixtures of about 15 lines each (an
  `L`-labelled source into an `H` context, a `U` source into a context holding
  `H`, a by-name choice against `U` holdings, a relabel, a context reused across
  two parts, a whole-message pad); two lines registering the phase. About 330
  lines in nine files. The basis is the probes above, 10 to 14 lines each, and
  the E106 reject fixtures, 15 to 30 lines each
  (`prog/samples/e106_reject_nonlinear_field.chiral`). It cannot be built until
  `GS2`'s carrier, CL8's row and Q1 land.
- **Owed, reported for the arc and the records:**
  - a roster row for CL8's padding primitive, the rounding function and the
    class type, which this element consumes (`.planning/DISPATCH-QUEUE.md:608`);
  - an arc requirement naming a secrecy refusal, which the row says is absent
    (`docs/arcs/crypto-primitives-arc.md:705`);
  - author-call rows for Q1 and Q2, appended at the end of
    [[records/author-calls]];
  - a bank for information flow, under [[banks/INDEX]], which no bank holds;
  - `KO5` widened: CRIME, BREACH and HPACK's never-indexed literals as the arc
    states it (`:774`), plus whether padding to classes stops an attacker who
    tunes a boundary, and the deduplication side channel the by-name lever
    shares; and the published enforcement of robust declassification with
    integrity labels, from memory Myers, Sabelfeld and Zdancewic, unpinned.
    ⚑ FD-96 ran `KO5` on 2026-10-04 and pinned all of it but the last item;
    the catalog row read "CRIME and BREACH from memory, pin owed under KO5".
    The enforcement of robust declassification stays from memory.
- **Related:** [[arcs/parts/crypto-primitives-K48]],
  [[arcs/parts/crypto-primitives-K47]], [[arcs/parts/crypto-primitives-K27]],
  [[records/findings]] FD-85, FD-92 and FD-96.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
