---
row: crypto-primitives/K4
arc: crypto-primitives
title: the sponge module: hash, XOF, MAC and KDF as configurations of `K2`, one machine, separated by domain ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:639`.** One keyed mode carries every tag, so the MAC leaves this row for `K19`'s duplex at 12 rounds. Hash, XOF and key derivation stay, at 24 rounds, and the 64-byte commitment is `K50`.
kind: primitive
origin: new
req: 2, 4, 8, 9
status: audited
updated: 2026-11-22
---

# crypto-primitives/K4: the sponge module: hash, XOF and key derivation over Keccak-p[1600, 24]

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** one module runs the unkeyed sponge over the permutation at 24
  rounds and gives every 24-round use in the stack its entry point: a digest at a
  fixed length, an output stream of any length, and a key derived from a key.
  The roster cell at `docs/arcs/crypto-primitives-arc.md:205` keeps hash, XOF and
  key derivation here after `records/author-calls.md:639` moved the MAC to
  `K19`'s 12-round duplex. The commitment's type, record and witnesses are
  `K50`'s at `:848`; the bytes it holds come out of this module.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]] at
  `docs/arcs/crypto-primitives-arc.md:102`, "The permutation is a family
  parameterized only where the mathematics is, and a target below its floor
  fails to construct", whose capacity refusal `docs/arcs/parts/crypto-primitives-K2.md:461`
  hands to this row and `K19`. It also carries requirement 4's observable at
  `:137-138` that "a key derived from a seed reproduces byte-for-byte", requirement
  8 at `:162` for the derived key, and requirement 9's four placements at `:1159`.
- **Goal:** [[goals/own-web]], condition 4, "Every layer's crypto is
  chirality's own, post-quantum, with the configuration derived from the target."

## 2. What the tree holds

Measured 2026-10-03.

- **Bank:** no bank in `docs/banks/INDEX.md` names a sponge, a hash or a key
  derivation. The bundle's twelve hits are the word "module" in its tree sense.
  The concept's home is the translation tier: `docs/translations/keccak-sponge.md`
  is its published object rendered whole, audited `current` at `:5`, and the
  shards below are its pieces. A bank for the crypto layer would restate that
  artifact, so none is built here.

**The object, written.**

| what exists | where | rung | reached by |
|---|---|---|---|
| Keccak[c] over Keccak-p[1600, 24] with pad10*1, at the one width | `docs/translations/keccak-sponge.md:110-111` | DESIGNED | this row |
| the four FIPS 202 instances and their suffixes, `01` for SHA3, `1111` for SHAKE | `docs/translations/keccak-sponge.md:115-122` | DESIGNED | this row, `K23` |
| the uses table: the commitment at `c = 512`, 136 B a call; key derivation's capacity and rate left as "`K4`'s" | `docs/translations/keccak-sponge.md:128-131` | DESIGNED | this row |
| fifteen preconditions, each with its carrier and how far that carrier is built | `docs/translations/keccak-sponge.md:255-271` | DESIGNED | this row |
| thirteen refusals, every one "owed, `K4`" or owed to a row beside it | `docs/translations/keccak-sponge.md:310-324` | DESIGNED | this row |
| the laws and the KATSHAKE256 entries the gate reads, "The gate rows belong to `crypto-primitives/K4`" | `docs/translations/keccak-sponge.md:354-384` | DESIGNED | this row |
| the decision that `K4`'s key derivation capacity settles whether `KATSHAKE128` is read | `docs/translations/keccak-sponge.md:388` | DESIGNED | this row |
| the joint-strength push, "`K4`, choosing key derivation's capacity" | `docs/translations/keccak-sponge.md:405` | DESIGNED | this row |
| the key derivation's construction, the sponge keyed by its input, with its capacity "DEFERRED to `K4`" | `docs/arcs/parts/crypto-primitives-K3.md:330` | DESIGNED | this row |
| the keyed duplex at `c = 256`, 168 B a call, as `keyak` | `docs/arcs/parts/crypto-primitives-K3.md:233` | DESIGNED | `K19` |

**The rulings this row stands on.**

| ruling | what it fixes here |
|---|---|
| `records/author-calls.md:78` | Keccak-f[1600] alone, on every target |
| `records/author-calls.md:661` | no f[25], f[50] or f[100], as modules or test instances |
| `records/author-calls.md:639` | one keyed mode, the 12-round duplex; 24 rounds carries the commitment and key derivation |
| `records/author-calls.md:670` | the commitment at capacity 512, SHAKE256 read to 64 bytes |
| `records/author-calls.md:673` | the commitment is exactly SHAKE256, published suffix included; a use label rides inside the message, and `K23` separates uses by a prefix |
| `records/author-calls.md:671` | the round count is one binder, tag and value at once, over a two-member sum, 12 and 24 |
| `records/author-calls.md:628` | 4 KB of RAM is the floor every target meets |

**The permutation this module calls.**

| what exists | where | rung | reached by |
|---|---|---|---|
| `E205`, Keccak-p[1600, nr], 25 named 64-bit lanes, minted | `docs/elements/catalog.md:654`, `docs/elements/ledger.md:476` | DESIGNED, specced ⚑ **2026-11-22, DESIGN audit.** Step 1 of 5 is built: `rho-off` and `rc-bit` in `lib/crypto/keccak-p.chiral`, gated by phase 38 (`docs/definitions/status-ledger.md:250`). The state, the five steps, the round and the permutation are steps 2 to 5, unbuilt | nothing yet |
| the round sum the SPEC measured, `(data Nr () (n12) (n24))` | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:94` | measured in a probe | nothing |
| the binder form `:671` takes, a quantity-ω binder serving as index and value, on the precedent `(w n I64)` | `lib/protocol/grid.chiral:131` | ENFORCED as a form | `grid-new` |
| no file under `lib/crypto/` beyond `chacha.chiral` and `poly1305.chiral` ⚑ **2026-11-22, DESIGN audit.** `lib/crypto/` also holds `keccak-p.chiral` (`E205` step 1), `prim.chiral`, `shamir.chiral` and `shamir-refresh.chiral`, none a sponge. A grep for `sponge` and `shake256` under `lib/` and `prog/` finds `E248`'s pin reader, which parses `KATSHAKE256` (`lib/evidence/pin-text.chiral:28-29`), and phase 45's probe 7 row (`prog/gate-linear-record.chiral:126`), and no pad, absorb or squeeze. The byte layer the sponge runs over is minted as `E251`, the Keccak state map (`docs/elements/ledger.md:504`), specced and unbuilt, and its SPEC moves E206's byte load and read onto it (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:171`) | `lib/crypto/` | absent | |

`docs/arcs/parts/crypto-primitives-K2.md` §The state and the steps carries
`records/author-calls.md:671`'s one binder, amended under `records/crypto-primitives.md`
CP-15, and this design follows `:671`.

**The carriers the module would use.**

| carrier | where | rung |
|---|---|---|
| a linear field in a data record, `(1 store (Pool n))`; any quantity-1 field makes its record linear, `lib/surface/data.chiral:327-328` | `lib/protocol/grid.chiral:28-30` | unbuilt for the record ⚑ **2026-10-03, against `docs/elements/specs/E206-keccak-sponge-SPEC.md` §2.** This cell read ENFORCED. `is-linear` reads a data type as linear only when its name is in `sig-ldatas` (`lib/typing/kernel.chiral:325-330`), the `porttype` path is the one site that adds a name (`lib/surface/parse.chiral:705-707`), and `linear-ty` at `lib/surface/data.chiral:360-383` has no caller, `records/lenses/problems.md` PRB-113. The field binder is linear inside one `case`, and the record itself copies freely: a caller that binds it at ω cases it twice. The precedent shares the gap: a record holding a `porttype` capability in a quantity-1 field, bound at ω and cased twice, passes the one capability to a quantity-1 consumer twice and checks OK, measured 2026-10-03 ⚑ **2026-11-22, against `E242` (`checker-core/CK31`, built 2026-10-10), record CP-80.** ENFORCED for the record: `grp-register` (`lib/module/loader.chiral:739-740`) registers a data type with a quantity-1 field in `sig-ldatas` at load, before its fields are judged, and `linear-ty` is retired. Phase 45's probe 7 row refuses a sponge record at ω squeezed twice, and a field of linear type at ω is refused at every instantiation (row P8). Probe: P1's caller, its state bound with no quantity, is refused at load, "function parameter of a linear type at quantity omega" |
| an opaque linear atom with no constructor, `Secret` | `lib/capability/secret.chiral:17-21` | ENFORCED as custody |
| the category A module, an empty effect row by derivation | `lib/crypto/chacha.chiral:19`, per `docs/translations/keccak-sponge.md:264` ⚑ *read `:15` until the 2026-11-22 DESIGN audit; the `(module crypto/chacha (cat A) …)` line moved, and the translation's cell still reads `:15`* | ENFORCED |
| the `Bits n` family a lane and a byte string ride on | `records/author-calls.md:626`, per `docs/arcs/parts/crypto-primitives-K2.md:452` | unbuilt ⚑ *2026-11-22, DESIGN audit: minted as `E245` (`docs/elements/ledger.md:498`), unbuilt* |
| the output length as a type index | `K27`, `docs/arcs/crypto-primitives-arc.md:228` | unbuilt ⚑ *2026-11-22, DESIGN audit: minted as `E212`, specced* |
| the use label's encoding and its extension point | `K23`, `docs/arcs/crypto-primitives-arc.md:224` | unbuilt ⚑ *2026-11-22, DESIGN audit: minted as `E207`, specced* |
| the key-and-context index on a derived key | `K36`, `docs/arcs/crypto-primitives-arc.md:237` | unbuilt ⚑ *2026-11-22, DESIGN audit: minted as `E214`, specced* |
| the secrecy label and the grade carrier | requirement 9's list at `docs/arcs/crypto-primitives-arc.md:1186-1189` | unbuilt |

**C12.** `docs/arcs/crypto-primitives-arc.md:1147` leaves `C12` to the designs
of `K4` and `K19`, and `docs/translations/keccak-sponge.md:263` states it as
whether the sponge state is linear, naming a linear binder as the carrier that
stops one state squeezed twice into repeated output. `K44`'s security condition
at `docs/arcs/crypto-primitives-arc.md:700` reads a keyed state as key material.
`K52` at `:937` waits on `C12`.

## 3. The delta

The object is written and audited, and the permutation is minted and specced.
What no artifact holds:

1. **The instance set.** Which of FIPS 202's four instances the module runs.
   `:670` and `:673` fix one use at SHAKE256. Key derivation's capacity is open
   by deferral (`docs/arcs/parts/crypto-primitives-K3.md:330`), and the hash and
   the XOF have no instance named anywhere.
2. **C12** for the unkeyed state, open at `docs/arcs/crypto-primitives-arc.md:1147`.
3. **The module's surface**: the entry points, where the use label, the key and
   the context sit in the absorbed input, how the absorb-then-squeeze order is
   carried, and the derived key's type.
4. **The gate rows** `docs/translations/keccak-sponge.md:354` assigns here, each
   with its mutant.
5. **Requirement 2's refusal** at this module's surface.

**Verdict:** a real delta. No line of the module exists.

## 4. The shapes

Two axes, each with forms the tree does not settle: the instance set, and the
state's quantity. The surface follows from the pair chosen.

### The instance set

#### Shape A: one instance, SHAKE256, every use a label inside the message
- **Form:** the module runs Keccak[512] with the suffix `1111`, rate 136 B, at
  24 rounds, and nothing else. Capacity, rate, suffix and round count are
  constants of the module with no parameter. Every use, the commitment, a fixed
  digest, a stream and a derived key, is SHAKE256 of a message that opens with
  its use label, the method of SPONGEFUNCS:584 the translation quotes at
  `docs/translations/keccak-sponge.md:182` and the one `:673` rules for the
  commitment. Each label fixes its output length, which
  `docs/translations/keccak-sponge.md:182` reads as the namespace owner's right.
- **Costs:** a long input runs 136 B a call against SHAKE128's 168 B, about 24%
  more calls, arithmetic from the rates the two capacities at
  `docs/translations/keccak-sponge.md:119-120` leave, and `unmeasured`. A key
  derivation's input of label, 32 B key, context and length fits one 136 B block
  while label, context and length take 103 B or less together, one byte left for
  the suffix and padding at FIPS202:37's `q = 1` (`docs/translations/keccak-sponge.md:123`),
  so it runs one call at either capacity. The label's and the context's lengths
  are `K23`'s and `K35`'s, so the bound is a condition on them.
- **Forbids:** a second capacity, so the joint-strength rule at
  `docs/translations/keccak-sponge.md:207` has one member; the SHA3 suffix `01`;
  a caller-chosen capacity. A published scheme whose formulas call SHA3-256 or
  SHAKE128 has no instance here to call.

#### Shape B: the capacity as an erased index over {256, 512}
- **Form:** SHAKE256 for the commitment and SHAKE128 for the hash, the XOF and
  key derivation where 128-bit strength suffices, on the closed-set index of
  `docs/translations/keccak-sponge.md:257`.
- **Costs:** an index over a closed set is new carrier work
  (`docs/translations/keccak-sponge.md:257`); a second vector set,
  `KATSHAKE128`, read by the gate (`:388`); and every use set at 256 falls to
  the smaller capacity's level, since uses sharing one permutation are jointly as
  strong as the smallest (`:207`). A key derivation at `c = 256` caps a derived
  key near 128 bits whatever the source key's length, by the bound
  `|K| < (c + 1 + a)/2` at `:212`.
- **Forbids:** a use naming a capacity outside the set. Gains the 24% on long
  inputs only.

#### Shape C: FIPS 202's whole set
- **Form:** SHA3-256, SHA3-512, SHAKE128 and SHAKE256, two suffixes and three
  capacities.
- **Costs:** Shape B's costs, a second suffix, and four vector files. No ruling
  asks for a digest an outside SHA3 user can recompute, and `:639`'s *"small"*
  counts constructions.
- **Forbids:** nothing a use here needs.

### The state's quantity, C12

#### Shape L: the sponge state is linear, absorbing and squeezing alike
- **Form:** two record types, an absorbing state and a squeezing state, each
  holding `E205`'s state in a quantity-1 field on the `(1 store (Pool n))`
  precedent at `lib/protocol/grid.chiral:30`. Absorb takes the absorbing state
  and returns it. The first squeeze consumes it and returns a squeezing state.
  An explicit end consumes the last one.
- **Costs:** every caller threads the state. A public prefix state cannot be
  kept and resumed twice, which is SPONGEFUNCS:605's stored-state saving at
  `docs/translations/keccak-sponge.md:185`, and every use here starts from a
  short label, so the saving is a call only where label and message prefix
  exceed 136 B.
- **Forbids:** one state squeezed twice into repeated output
  (`docs/translations/keccak-sponge.md:318`); a state holding an absorbed key
  copied out of custody; absorbing after squeezing, by the two types alone
  (`:317`); a second live copy of the 200 B state, which is the premise `K52`
  states at `docs/arcs/crypto-primitives-arc.md:937`. ⚑ **2026-10-03, against the E206 SPEC §2.** None of the four holds against a caller that binds a state at ω, since no load path registers the record as linear (`:91`): one state squeezes twice, compiles and reads the same output twice (probe P1), and a kept copy of an absorbing state absorbs after `finish`. They hold once a load-time rule registers a record with a quantity-1 field as linear. ⚑ **2026-10-03, the rerun CP-16 owes.** Shape L's carriers are three language-lane pieces, none on any roster: a load-time call of `linear-ty` on every `data` declaration that registers a linear result in `ldatas` (`records/lenses/problems.md` PRB-113), which carries the four forbids above; an export control that exports a type and keeps its constructors (`records/lenses/gaps.md` GAP-28), which carries `start` at `:245`; and a load-time refusal of a name its module neither defines nor imports (PRB-112), without which a kept constructor still reaches a module later in the blob. On a floor target the form holds one 200 B state and one piece of input or output at a time, so a commitment and a stream of any length run within 4 KB. Transient copies from `E205`'s call are unmeasured (`docs/elements/specs/E206-keccak-sponge-SPEC.md` §2). ⚑ **2026-11-22, against `E242`, record CP-80.** The four forbids hold: the first of the three pieces is built as `E242`, so a state bound at ω is refused at load and one state squeezed twice no longer compiles. The other two stand unbuilt: GAP-28's export control is `enforcement/N54`, `open` with no design, and PRB-112's refusal is `enforcement/N53`, specced as `E331` and audited under `records/author-calls.md:732` option (C). Both carry `start` (`:245`), and an importer still builds a state from the constructors.

#### Shape M: unrestricted for the unkeyed uses, linear for key derivation
- **Form:** two state families, one free to copy for public input, one linear
  for a state that has absorbed a key.
- **Costs:** two type families and two sets of entry points; the in-place update
  `K52` waits on has no premise on the unkeyed path; and the line between the
  families is drawn by which entry point a caller picked, so a key absorbed
  through the public family's absorb leaves custody with nothing to stop it until
  the secrecy label lands.
- **Forbids:** repeated output on the keyed path alone. ⚑ **2026-10-03, the rerun.** Its linear family needs Shape L's carriers and waits on the same three pieces (`:194`).

#### Shape N: no state leaves the module
- **Form:** one-shot entry points only: digest of a whole message, derivation of
  a whole input. C12 becomes internal.
- **Costs:** a published value larger than the 4 KB floor of
  `records/author-calls.md:628` cannot be committed to on a floor target, since
  the whole message must be held. The incremental laws the translation states at
  `docs/translations/keccak-sponge.md:359-360` have no surface to bind.
- **Forbids:** every misuse of a state by holding none, and the commitment on a
  floor target with it. ⚑ **2026-10-03, the rerun.** Shape N builds on today's tree. Its entries hand out a digest, a stream read whole and a derived key, and each is correct for what it hands out, since no state crosses its surface. On a floor target it holds the whole message and the whole output at once. Every derivation fits, under §4's 103 B bound, and a digest or a stream fits while message and output together stay inside what 4 KB leaves after the state. Past that, a commitment and §1's "output stream of any length" have no spelling there. Gate check 4 has no surface. The module still exports its state record and its helper defs (GAP-28), which hands a caller nothing `E205`'s exported permutation does not. It is complete as a final form only under a reading of `records/author-calls.md:628` in which a floor target never commits to or streams more than it holds whole. Shape L would replace its surface, so it is no stage toward L.

## 5. The call

- **Chosen: Shape A. C12 is NEEDS-AUTHOR at question 3, with Shape L recommended (`:239`).**

**Shape A, on three grounds.** `records/author-calls.md:673` already puts the
commitment on SHAKE256 with uses separated by a prefix inside the message, and
`:639`'s *"small"* counts constructions, so a second instance needs a use that
SHAKE256 cannot serve. None exists: key derivation's input fits one call at
either capacity under §4's 103 B bound, and only long-input hashing gains from 168 B. Shape B buys that
gain by dropping every 256-level use to the joint strength of the smallest
capacity (`docs/translations/keccak-sponge.md:207`) and by capping a derived key
near 128 bits (`:212`). With one instance, every use's bytes are SHAKE256 of an
encoded message, so `KATSHAKE256` checks what ships for every use, the property
`:673` was ruled to keep for the commitment.

**Shape L, on three grounds.** A state that has absorbed a key is key material,
`K44`'s security condition at `docs/arcs/crypto-primitives-arc.md:700`, and key derivation runs on the same
state as the hash under Shape A, so the one state type is linear or the keyed
path is unguarded. The 4 KB floor of `records/author-calls.md:628` reads one
200 B state held once, and `K52`'s in-place update at `:937` names a linear
state as what gives it. Shape N leaves a commitment past the floor's RAM unbuildable on a floor
target. **C12 for `K4`'s state is recommended linear, and the call is the author's at question 3.** `K19`'s duplex state stays
`K19`'s to decide (`docs/arcs/crypto-primitives-arc.md:1147`), and `:700` reads
a keyed state as key material. ⚑ **2026-10-03, against the E206 SPEC §2.** The decision was weighed with Shape L's carrier rated built, and it is unbuilt (`:91`); `start`'s guarantee has none either (`:245`). Shape L waits on two language-lane elements that no roster holds, the linear record of PRB-113 and a constructor a module can keep to itself, while Shape N at `:206-214` hands no state out on today's tree at the floor commitment's cost. The weighing reruns at `element-design` with that cost counted. ⚑ **2026-10-03, the rerun CP-16 owes.** C12 goes to the author as question 3. The choice turns on `records/author-calls.md:628` and on the language lane's order. Option L: E206 waits on the three pieces at `:194` and ships with absorb and squeeze in pieces, its floor cost one 200 B state. Option N: E206 ships on today's tree as the final form at `:214`, and §1's stream of any length and a commitment over a value past the floor's RAM leave the floor target. Recommended L. `:628` reads the floor as running the whole stack, the commitment in it, and the keyed state `K44` and `K19` read as key material (`docs/arcs/crypto-primitives-arc.md:700`) needs the same carriers, so the three pieces are owed whatever E206 does and waiting moves only when E206 lands. Shape N now and Shape L later would be a stand-in, and this design offers no such mix. ⚑ **2026-11-22, record CP-80.** Ruled at `records/author-calls.md:675` on 2026-10-06, option L: *"(B) A linear record whose constructors stay in its module, for all three. The sponge waits for its linear record."* C12 for `K4`'s state is linear, Shape N lapses, and no one-shot interim ships. Of the three pieces, `E242` carries the linear record; E206 waits on `enforcement/N53` (`E331`) and `enforcement/N54` for the kept constructor.

**The surface this fixes.**

| entry | takes | gives |
|---|---|---|
| start | a use label (`K23`'s type) | an absorbing state at the root with the label absorbed, so no caller starts from a state of its choosing (`docs/translations/keccak-sponge.md:316`) or skips the label ⚑ **2026-10-03, against the E206 SPEC §2.** No carrier holds this. A module exports every def and every data constructor by kind (`lib/module/loader.chiral:198-206`), so a caller builds a state from lanes it picks, skips the label, and cases a squeezing state to read its lanes. The opaque pure state type is unbuilt (`docs/translations/keccak-sponge.md:261`), and a name reaches modules that never import it by blob order (`records/lenses/problems.md` PRB-112) ⚑ **2026-10-03, the rerun.** Under Shape L the row holds once GAP-28's control keeps the state records' constructors and PRB-112's fix bounds a name to its importers (`:194`), and check 7 carries its rows. Under Shape N the row leaves the surface, and `digest` and `derive` absorb the label first inside the module ⚑ **2026-11-22, against `E242` and `E331`, record CP-80.** Unheld today, and `E242` does not reach it. Probe: a root importing the sponge builds a state from `sq` and `st`, skips `start`, cases it open to read its lanes, compiles and exits 39; a module that never imports the sponge builds one the same way, reached by blob order, compiles and exits 5. The row holds once `enforcement/N54` keeps the constructors and `enforcement/N53` (`E331`) bounds a name to its importers. Kept constructors also take checks 1 to 5's route to an unlabelled root state, since the `KATSHAKE256` answers carry no label and `start` always absorbs one: the gate's reach into the module is owed by `N54`'s design ⚑ **2026-11-22, DESIGN audit.** `N54`'s design does not carry it alone: its open question 2, a kept def, would keep the root from the gate's fixture as well. The reach is §7's question 17, which takes `K19`'s route for its core, and the row holds only once `N53`, `N54` and the importer refusal question 17 names have landed |
| absorb | an absorbing state, quantity 1, and bytes | the absorbing state; pieces compose as one message (`:359`) |
| finish | an absorbing state, quantity 1 | a squeezing state, after the suffix `1111` and pad10*1 are applied inside the module (`:315`) |
| squeeze | a squeezing state, quantity 1, and a count | bytes and the squeezing state; reads are prefixes of one stream (`:360`) |
| end | a squeezing state, quantity 1 | nothing; a state that absorbed a key is overwritten |
| digest | a fixed-length label and a message | the label's length of output, one shot over the four above |
| derive | a fixed-length derivation label, a key read through custody, a context | a derived key of the label's length, absorbed as label, key, context, length |

The derivation absorbs in that order because the label never changes, the key
changes per link and the context per derivation, the ordering rule of
SPONGEFUNCS:606 at `docs/translations/keccak-sponge.md:185`. The key sits ahead of
every input an attacker can shape, which keeps row 37's offline inner collisions
at `:202` out of reach. The key shares its block with the rest of the input: with a short
label and a 32 B key, padding adds a second call to every derivation to save
nothing, since the whole input fits one block under §4's 103 B bound. This
departs from the translation's precondition row 14 at `docs/translations/keccak-sponge.md:270`,
the key first and padded to its own block, which leaves the choice to `K35` and
this row, and from the push at `:404`, which absorbs the key first: here the
label goes first, as `records/author-calls.md:673` puts it for the commitment,
and the stored keyed state row 14 buys saves a call only where the input passes
one block, which `K44`'s cell at `docs/arcs/crypto-primitives-arc.md:700` also
finds. The derivation's output is a key type. No entry point returns keyed
output as bytes a caller can compare as a tag, so the tag stays `K19`'s by type
as `:639` rules. That holds for a key held in custody. The incremental entries
take bytes, so key bytes held outside custody are refused only once the secrecy
label lands (`docs/arcs/crypto-primitives-arc.md:1186-1189`).

**Requirement 2's refusal.** At one width and one capacity, a state that cannot
hold its capacity has no spelling: no entry point takes a capacity, a rate, a
suffix or a round count, and the module passes `n24` to `E205`. The gate's
negative rows show a call that supplies any of them fails to elaborate. ⚑ **2026-10-03, against `docs/arcs/crypto-primitives-arc.md:106`, record CP-21.** This sentence held open whether refusal by absence meets requirement 2, owed at `records/crypto-primitives.md:146`.
CP-20 answered it: absence covers the caller's half, and a module constant set to the wrong value has no spelling either, so two gate rows pin the value. Check 1's `KATSHAKE256` answers pin capacity 512, and its mutant is a rate of 168 B, the duplex's.
Check 7's capacity, rate, suffix and round-count rows stand beside it, and their mutant is an entry point that takes one.

**Requirement 9's four placements.**

| placement | hash, stream, commitment bytes | key derivation |
|---|---|---|
| type indices | the use label (`K23`); the output length, fixed by the label (`K27`). The round count, capacity and suffix are constants and no index | the same, and the derived key's key and context (`K36`) |
| grades in and out | public in, public out | the secrecy label in on the key and out on the derived key; carrier unbuilt (`docs/arcs/crypto-primitives-arc.md:1186-1189`) |
| witness | none; comparing a recomputed commitment is `K50`'s | none |
| effects | none; category A, and the linear state is threaded as a value | none |

**The gate.** Each check names the mutant it must convict, under the ruling at
`records/author-calls.md:549`.

| # | check | against | mutant it convicts |
|---|---|---|---|
| 1 | the 256 byte-aligned `KATSHAKE256` entries, 512 bytes each | `docs/translations/keccak-sponge.md:366-370` | the suffix `01` in place of `1111`; a rate of 168 B; `n12` passed in place of `n24` ⚑ **2026-11-22, DESIGN audit.** Checks 1 to 3 compare the module's bytes with `KATSHAKE256`'s answers, which are SHAKE256 of the bare message (`docs/translations/keccak-sponge.md:366-372`), and `start` absorbs a label first, so each runs only from the unlabelled root. Check 2 needs it too: its mutant permutes before both reads alike, so only the answer convicts it. Checks 4 and 5 are laws of the module against itself and run from a labelled `start`, each mutant convicted by the relation. Today the fixture builds the root from the exported constructors (`docs/elements/specs/E206-keccak-sponge-SPEC.md:145-146`), the route `enforcement/N54` removes. After `N54`, checks 1 to 3 and check 6 reach the root by §7's question 17 alone, and until that route lands they convict nothing against the shipped module |
| 2 | each entry's first 64 bytes equal the 64-byte read | `:370-373` | a squeeze that permutes before its first read, FIPS202:28 |
| 3 | the four boundary entries, 0, 134, 135 and 136 bytes | `:376-381` | suffix and padding written to the last byte by assignment, which fails at 135 bytes |
| 4 | absorb split at every point of each pinned input equals the one-shot answer | `:359` | each piece padded on its own |
| 5 | every prefix length of a 512-byte squeeze equals the shorter squeeze | `:360` | the unread tail of a rate block dropped |
| 6 | a derivation reproduces byte for byte and equals SHAKE256 of its encoded input; two labels over one input differ | requirement 4 at `docs/arcs/crypto-primitives-arc.md:137-138`; check 1 | the label left unabsorbed ⚑ *2026-11-22, DESIGN audit: SHAKE256 of the encoded input is computed from the unlabelled root, the route check 1's mark states* |
| 7 | negative compile rows: absorb after finish; one state squeezed twice; a capacity, rate, suffix or round count supplied | `docs/translations/keccak-sponge.md:364` | the state's field made quantity ω, under which the double-squeeze row compiles ⚑ **2026-10-03, against the E206 SPEC §2.** This mutant convicts nothing today: the double-squeeze row is refused when the caller writes its binder `(1 q …)` and compiles when it does not, with the field at 1 or at ω (probe P2). It convicts once a record with a quantity-1 field registers as linear ⚑ **2026-10-03, the rerun.** Rewritten per option at question 3. Under Shape L each state row takes probe P1's form, the caller binding the state with no quantity, since P2 shows a `(1 q …)` binder refused whatever the field holds. One state squeezed twice, and a kept absorbing state absorbed after `finish`, are each refused at load once PRB-113's fix registers the record as linear; the mutant is the state's field made quantity ω, which leaves the record unregistered so both rows compile. Two rows join for `start`: a module importing the sponge that builds an absorbing state from its constructor, and one that cases a squeezing state, each refused once GAP-28's control keeps the constructors, and each repeated from a module later in the blob that does not import the sponge (PRB-112); the mutant is the constructors exported, under which all four compile. Under Shape N the state rows have no spelling, and the check reads every exported entry's arrow for a state record; its mutant is `finish` exported returning its state. The capacity, suffix and round-count rows stand under either ⚑ **2026-10-03, against `docs/arcs/crypto-primitives-arc.md:106`, record CP-21.** These rows named no mutant, and the amended requirement asks one. A rate row joins them, and their mutant is an entry point exported that takes a capacity, a rate, a suffix or a round count, under which the row compiles ⚑ **2026-11-22, against `E242`, record CP-80.** The state rows' mutant convicts: with the field at quantity 1, probe P1's double squeeze is refused at load; with the field and the result's state at ω, the same program compiles and exits 8, both reads equal. The double-squeeze and absorb-after-finish rows wait on no carrier now. The four `start` rows wait on `enforcement/N54` and `enforcement/N53` |

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which instances the module runs | RESOLVED | Shape A, SHAKE256 alone, on `records/author-calls.md:639` and `:673` and `docs/translations/keccak-sponge.md:207` and `:212` |
| 2 | Key derivation's capacity, deferred here by `docs/arcs/parts/crypto-primitives-K3.md:330` | RESOLVED | 512, by question 1, the choice `docs/translations/keccak-sponge.md:405` assigns this row. `KATSHAKE128` is read by no gate, answering `:388`. No ruling states the capacity in words, as `records/author-calls.md:670` finds of the commitment's and the keyed mode's, so 512 for key derivation is this design's reading |
| 3 | C12 for the unkeyed state | RESOLVED | read RESOLVED until the rerun: linear, Shape L, on `docs/arcs/crypto-primitives-arc.md:1147`, `records/author-calls.md:628` and `docs/arcs/crypto-primitives-arc.md:700` and `:937`. `K19`'s state is `K19`'s ⚑ **2026-10-03, against the E206 SPEC §2.** Reopened: the carrier at `:91` is unbuilt, and the call reruns at `element-design` (`:239`) ⚑ **2026-10-03, the rerun.** The author's: whether E206 waits on the language lane for Shape L (`:194`) or ships as Shape N (`:214`) with the floor target held to messages and streams it holds whole. It turns on `records/author-calls.md:628` and the language lane's order. Options and the recommendation, Shape L, at `:239` ⚑ **2026-11-22, record CP-80.** This read NEEDS-AUTHOR. Ruled at `records/author-calls.md:675`, option L: linear, constructors kept in the module, E206 waits |
| 4 | How absorb-then-squeeze is carried | RESOLVED | two record types, both built forms, in place of the closed-sum index `docs/translations/keccak-sponge.md:262` calls new |
| 5 | The derivation's input order and block layout | RESOLVED | label, key, context, length in one block, on SPONGEFUNCS:606 at `docs/translations/keccak-sponge.md:185` and row 37 at `:202`; the choice precondition row 14 at `:270` leaves to `K35` and this row, departed from as §5 states |
| 6 | The label's encoding, its arm set, its extension point, and the injective encoding of the derivation input | DEFERRED, `K23` | `docs/arcs/crypto-primitives-arc.md:224`; RFC9861:1020 at `docs/translations/keccak-sponge.md:75` |
| 7 | Each label's output length | DEFERRED, `K27` | `docs/arcs/crypto-primitives-arc.md:228` |
| 8 | The derived key's key-and-context index | DEFERRED, `K36` | `docs/arcs/crypto-primitives-arc.md:237` |
| 9 | The derivation tree, its inputs, the source key's length and min-entropy | DEFERRED, `K35` | `docs/arcs/crypto-primitives-arc.md:236`; `docs/translations/keccak-sponge.md:445-446` |
| 10 | Password hashing | DEFERRED, `K34` | `docs/arcs/crypto-primitives-arc.md:235`. `derive` takes a key out of custody, and a passphrase is no such key |
| 11 | Constant time on the absorbed key | DEFERRED, `K54` | `docs/arcs/crypto-primitives-arc.md:1205`, homed there by `records/author-calls.md:660`, whose rule stands open; `docs/translations/keccak-sponge.md:444` |
| 12 | KATSHAKE256 as declared data | DEFERRED, `K24` | `docs/arcs/crypto-primitives-arc.md:225` |
| 13 | Zero allocation per call | DEFERRED, `K20` | `docs/arcs/crypto-primitives-arc.md:221` |
| 14 | The module's position class | DEFERRED, `K33` | `docs/arcs/crypto-primitives-arc.md:234`. The uses span per publication, per layer and per hop, the replay-cache hash at `:161`, and the module calls nothing asymmetric |
| 15 | A published KEM or signature whose own formulas call SHA3-256, SHA3-512 or SHAKE128 | DEFERRED, `K7` and `K10` | ML-KEM calls those instances in its published formulas, from memory and unpinned. Adopting such a scheme widens question 1 by a revisit of this design under `records/author-calls.md:621`, since its formulas stay as published |
| 16 | Whether refusal by absence meets requirement 2 | RESOLVED | ⚑ **2026-10-03, against `docs/arcs/crypto-primitives-arc.md:106`, record CP-21.** Held as residue outside this row, the arc's revisit owed at `records/crypto-primitives.md:146`. CP-20 answered it: absence meets the caller's half, and checks 1 and 7 pin the module's constant. §5's requirement 2 paragraph and check 7 are amended in place, and the shape stands |

Question 3 is ruled at `records/author-calls.md:675`, and the frontmatter reads `draft`; the rerun has had no DESIGN audit ⚑ **2026-11-22, record CP-80.** This read "Question 3 is NEEDS-AUTHOR since the rerun, and the frontmatter reads `blocked`." ⚑ *2026-11-22: the DESIGN audit ran, §7, and the frontmatter reads `audited`.* The residue
this design first named is closed: `K31`'s cell at `docs/arcs/crypto-primitives-arc.md:232`
names `K19`'s duplex for the MAC since `09f9a22`, and `docs/arcs/parts/crypto-primitives-K2.md`
carries `:671`'s binder under `records/crypto-primitives.md` CP-15.

## 6. The mint packet

- **Elements: one.** The two state types, the five incremental entries, `digest`
  and `derive` constrain each other: the derivation runs on the hash's state, so
  C12 binds both, and the gate's check 6 reads check 1's vectors.
- **Band:** `UNASSIGNED`. The arc reserves none
  (`docs/arcs/crypto-primitives-arc.md:14-16`), and the mint takes what the
  allocator gives.
- **Catalog row**, on the header at `docs/elements/catalog.md:93`:

  `| E<NN> | **The sponge over Keccak-p[1600, 24]: SHAKE256 alone, every use a label inside the message.** Hash, output stream and key derivation are one instance, Keccak[512] with the suffix `1111` and rate 136 B (`records/author-calls.md:670`, `:673`), with capacity, suffix and round count constants of the module. The state is linear, an absorbing and a squeezing record each holding the permutation's state at quantity 1 and built only by `start`, once a record with a quantity-1 field registers as linear and a module keeps its constructors (`records/lenses/problems.md` PRB-113, `records/lenses/gaps.md` GAP-28), which decides `C12` for the unkeyed state. A derivation absorbs label, key, context and length in one block and returns a key type, so no entry point yields a tag (`records/author-calls.md:639`) | Not built | FIPS 202 SHAKE256 (`SPEC`) | SH |` ⚑ **2026-10-03, the rerun.** The state sentence is Shape L's, recommended at question 3 and the author's to rule. Under Shape N it reads "No state leaves the module: every entry is one shot over a whole message, which decides `C12` by holding no state." ⚑ **2026-11-22, record CP-80.** `records/author-calls.md:675` ruled the Shape L sentence; the Shape N reading lapses. Of its two carriers, PRB-113's is built as `E242`, and GAP-28's is `enforcement/N54`.

- **Ledger row:**

  `| E<NN> | keccak-sponge | design | SHAKE256 over Keccak-p[1600, 24] as the one unkeyed instance: a linear absorbing and squeezing state, a use label absorbed first, digest, stream and key derivation | E205 | SH |`

- **Size:** one new file, `lib/crypto/keccak-sponge.chiral`, estimated at 200
  lines, and one gate under `tools/test/` estimated at 200. The first rests on
  `lib/crypto/chacha.chiral`'s 163 lines for a block function and a stream over
  it; the sponge adds the byte-to-lane load and the padding and drops the round. ⚑ *2026-11-22, DESIGN audit: the byte-to-lane load is `E251`'s (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:171`), so the sponge adds the padding and the phases over it, and the 200-line estimate is high by that layer, unmeasured.*
  The second rests on `tools/test/crypto.sh`'s 403 lines for two modules, with
  256 entries read twice and seven checks. Both estimates are unmeasured.
- **Builds after:** `E205`; the `Bits n` family `records/author-calls.md:626`
  owes; `K23`'s label type; `K27`'s length index. `derive` also waits on `K36`. ⚑ **2026-11-22, DESIGN audit.** The list predates `records/author-calls.md:675`, which lands the sponge after PRB-112, GAP-28 and `checker-core/CK31`. Builds after: `E205`; `E245`, the `Bits n` family; `E251`, the state map, with `E250` under it; `E207` (`K23`); `E212` (`K27`); `E242` (`CK31`), built; `enforcement/N53` (`E331`); `enforcement/N54`, unminted; the importer refusal §7's question 17 names, which no roster row holds. `derive` also waits on `E214` (`K36`). Under the author's standing order no crypto step is implemented before the memopts track finishes, and each wait above is a wait.
- **Related:** [[arcs/crypto-primitives-arc]], [[translations/keccak-sponge]],
  [[translations/keccak-p]], [[goals/own-web]], [[records/author-calls]],
  [[decisions/decision-design-before-mint]], [[decisions/decision-lane-split]].

Every `E#` named here is minted. Each deferral names a roster row that exists:
`K7`, `K10`, `K20`, `K23`, `K24`, `K27`, `K33`, `K34`, `K35`, `K36` and `K54`.
The `Bits n` family in the build order has no roster row yet; `records/author-calls.md:626`
owes one. ⚑ *2026-11-22, DESIGN audit: the family is `E245`, minted; `K23`, `K24`, `K27`, `K35` and `K36` are minted as `E207`, `E248`, `E212`, `E216` and `E214`.*

## 7. Design audit, 2026-11-22

`pipeline-audit` at DESIGN level, over the rerun at `b360db9` as amended by
CP-21 (`f9f5177e`) and by CP-80's revisit today, read in the working tree at
`98fc7a17`. The row is minted as `E206`, so the bundle came from
`pack.py crypto-primitives/K4 --audit design` and no flip runs. **Verdict: PASS
after 9 fixes.** The status moves from `draft` to `audited`.

**The ground CP-80 stands on, re-read at its source.**

- CP-80 is the last record in `records/crypto-primitives.md` (`:733`), and its
  measured line gives E206's SPEC step by step: steps 1, 3 and 4's `start` rows
  rest on `N54` and `N53`, step 4's state rows hold on `E242`.
- `records/author-calls.md:675` is `ruled`, 2026-10-06: *"(B) A linear record
  whose constructors stay in its module, for all three. The sponge waits for its
  linear record."* The row reads it as option L and lands the sponge after
  PRB-112, GAP-28 and `checker-core/CK31`.
- `enforcement/N53` is `specced`, `E331` (`docs/arcs/enforcement-arc.md:607`),
  under `records/author-calls.md:732` option (C). `enforcement/N54` is `open`,
  `unminted`, blocked on `N53` (`:608`). Its consumers name `E206`'s `start` and
  not the gate's reach.
- `E242` is built (`docs/elements/ledger.md:495`); `grp-register` sits at
  `lib/module/loader.chiral:739-740`.

**The charter.**

1. **Citation truth.** Every arc line §1 to §6 cites resolves to its row:
   `:14`, `:102`, `:106`, `:137-138`, `:162`, `:205`, `:221`, `:224`, `:225`,
   `:228`, `:232`, `:234` to `:237`, `:700`, `:848`, `:937`, `:1147`, `:1159`,
   `:1186`, `:1205`. So do the translation's lines (`:5` `current`, `:75`,
   `:110`, `:115-123`, `:128-131`, `:182`, `:185`, `:202`, `:207`, `:212`,
   `:255-271`, `:310-318`, `:354-388`, `:404-405`, `:444-445`), the rulings
   (`records/author-calls.md:78`, `:549`, `:621`, `:626`, `:628`, `:639`,
   `:660`, `:661`, `:670`, `:671`, `:673`, `:675`, `:732`), `K2:452`, `:461`,
   `K3:233`, `:330`, the catalog's header at `:93` and `E205` at `:654`, the
   ledger's `:476`, the E205 SPEC's `:94`, `lib/protocol/grid.chiral:28-30`,
   `:131`, and `lib/capability/secret.chiral:17-21` (the `porttype` at `:21`).
   Drift: `lib/crypto/chacha.chiral`'s module line moved from `:15` to `:19`
   (FIX 3); the `E242` mark named no file for `grp-register` (FIX 4); §2's
   permutation and `lib/crypto/` rows and four carrier rows were stale (FIXes 1,
   2, 5). The 2026-10-03 marks cite `lib/typing/kernel.chiral:325-330`,
   `lib/surface/parse.chiral:705-707` and `lib/surface/data.chiral:327-328`,
   `:360-383` as they stood before `E242`; they are dated history and stand.
2. **Phantom feature.** No sponge is built: the grep in §2's `lib/crypto/` row
   finds `E248`'s `KATSHAKE256` reader and phase 45's probe 7, neither a pad, an
   absorb or a squeeze. One planned overlap: §6's size gave the sponge the
   byte-to-lane load, which `E251` holds, minted and unbuilt (FIX 7). The
   linear record the 2026-10-03 marks call unbuilt is `E242`, and CP-80's marks
   say so; no delta item names it as K4's work.
3. **Shape honesty.** Two axes, three shapes each, each with its own form and
   cost. Shape N lapses under `records/author-calls.md:675` and stays as the record of what was ruled
   against. The gate's route to the root has two forms, each cited (question 17).
4. **Decision discipline.** Question 3 is RESOLVED on `records/author-calls.md:675`, `ruled`. Every
   DEFERRED names a roster row, five of them now minted. The `start` row handed
   the gate's reach to `N54`'s design, whose open questions name the form of a
   kept constructor or def and not a test's way past it, and the kept def would
   bar the fixture too: the reach had no owner (FIX 6, question 17). No open
   call was answered.
5. **Mint packet soundness.** The band reads `UNASSIGNED`, as the arc reserves
   none. `E206` is minted and every `E#` named is minted. The build order
   predated `records/author-calls.md:675` and named neither `E242`, `N53`, `N54` nor `E251` (FIX 8);
   §6's closing sentence said the `Bits n` family had no row (FIX 9). The
   catalog row at `docs/elements/catalog.md:655` lacks the packet's clause
   *"built only by `start`, once a record with a quantity-1 field registers as
   linear and a module keeps its constructors"*, and the ledger row at
   `docs/elements/ledger.md:477` names `E205` alone as its dependency; both are
   owed outside this file.
The skill's sixth check, the position sweep against `docs/banks/attack-position.md`,
was outside this run, which the dispatch bounded to the five above and the
bundle's charter lists. Whether `absorb`, which takes bytes of any length from
a caller, is an exposed position owing a class table is not judged here.
Question 14's `K33` is the reach model's position class, a different axis.

**Question 17, added by this audit.** Kept at §7 so no line §1 to §6 holds
moves, since the tree cites this file by line.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 17 | How checks 1 to 3 and check 6 reach the unlabelled root once `N54` keeps the constructors | RESOLVED by this audit on `K19`'s route for its core (`docs/arcs/parts/crypto-primitives-K19.md:248`), open to the author's veto. It waits on `enforcement/N53` (`E331`), `enforcement/N54` and an importer refusal no roster row holds | `KATSHAKE256` holds SHAKE256 of the bare message (`docs/translations/keccak-sponge.md:366-372`), and `start` always absorbs a label, so the gate needs a state at the root that no product caller holds; a caller holding one skips the label, the guarantee `start`'s row gives (`docs/translations/keccak-sponge.md:316`). **The route:** the root, an absorbing state with nothing absorbed, is the export of a module of its own, and the loader refuses any importer of that module other than the sponge's module and the gate's fixture roots. That is the refusal `K72` owes for `:674`'s inverse module (`docs/arcs/crypto-primitives-arc.md:1407`) and `K19` takes for its core. It stands on `N53`, since blob order otherwise hands the root to every later extent, and on `N54` for the state records' kept constructors. **The other route**, a kept def under `N54`'s open question 2 (`docs/arcs/enforcement-arc.md:608`), keeps the root from the fixture as well and needs an exemption no row states. `E219`'s owner census over a resolved blob (`lib/evidence/user-refusal.chiral:7-11`) is the built neighbour `K19` §9 weighs at its F2; whether a census row stands beside the load-time refusal is that question, not taken here. Until all three land, checks 1 to 3 and 6 run through today's exported constructors and the boundary is convention. E206 waits on all three; none is worked around |

**Probe on the live binary.** Not re-run. Two probes in CP-80's form were
written (a caller `(=> Sq I64)` squeezing one state twice; a root importing
the sponge module that builds `(sq (st …))` and cases it open), and
`tools/contain/contain.sh` waited past ten minutes for its fixed 3072 MB cap
to fit beside the sessions on the VM (2091 MB free) and was stopped. The
double-squeeze refusal, the importer's hand-built state and check 7's mutant
rest on CP-80's probes R1a to R2b at `68b95881`, and `E242`'s phase 45 rows
probe 7 and P8. Rerunning both is owed before the E206 SPEC is re-read.

**FIXes applied in place.**

1. §2, `E205`'s row: step 1 of 5 built (`docs/definitions/status-ledger.md:250`).
2. §2, `lib/crypto/`'s row: four more files, none a sponge; the byte layer is
   `E251`'s.
3. §2, the category A carrier: `lib/crypto/chacha.chiral:15` to `:19`.
4. §2, the linear record: `grp-register` cited at
   `lib/module/loader.chiral:739-740`.
5. §2, carriers: `Bits n` minted as `E245`, the length index as `E212`, the
   label as `E207`, the key-and-context index as `E214`.
6. §5, `start`'s row, and §5 the gate, checks 1 and 6: the gate's reach to the
   unlabelled root stated per check, checks 4 and 5 shown to run from a
   labelled `start`, and the reach given to question 17.
7. §6, size: the byte-to-lane load is `E251`'s.
8. §6, build order: rewritten under `:675`, with `E242`, `N53`, `N54`, `E251`,
   `E250` and the unrostered importer refusal, and the standing order stated.
9. §6, closing sentence: the `Bits n` family is `E245`; five deferral rows are
   minted.

Every fix is a ⚑ mark appended in its line. The file's lines 1 to 356 hold
their numbers.

**FLAGs (author tier).** None blocking. Question 17's route is this audit's
reading from `K19`'s design, open to veto: *"Does the sponge's gate reach the
unlabelled root through a root module whose only importers are the sponge's
module and the gate's fixture roots, as `K19`'s core does, so E206 also waits
on an importer refusal that no roster row yet holds?"*

**Prior art.** Haskell 2010's export of a type without its constructors stands
cited unpinned at `docs/arcs/enforcement-arc.md:608`, owed research, as CP-80
records. The tree's own precedents for a test reaching what a product caller
may not are `K19`'s core route, `K72`'s owed importer refusal and `E219`'s
census. No external query was run.

**Owed outside this file.**

- The roster cell at `docs/arcs/crypto-primitives-arc.md:205` reads `designed`
  with `E206` minted.
- A roster row for the importer refusal: a module whose importers are named,
  refused at load to any other. `K19` (E244), `K72` (E249) and this row need it,
  and no `enforcement/` row holds it.
- `enforcement/N54`'s consumers: the sponge gate needs a route to the
  unlabelled root, and a kept def alone bars the fixture.
- `docs/elements/catalog.md:655`, the `start` clause; `docs/elements/ledger.md:477`,
  the dependency column.
- `docs/translations/keccak-sponge.md:264` reads `lib/crypto/chacha.chiral:15`;
  the line is `:19`.

**Next step.** A `revisit` of the E206 SPEC against CP-80 and this audit; its
`status: blocked` stands on `N53`, `N54` and the importer refusal.
