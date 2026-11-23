---
node: arc-crypto-primitives
layer: navigation
related: [arcs/README, goals/own-web, arcs/native-protocol-arc, banks/INDEX, decisions/decision-work-ids, decisions/decision-lane-split, records/author-calls, records/crypto-primitives, status-ledger, index]
status: current
updated: 2026-10-03
---

# Arc: the crypto primitives

- goals: [[goals/own-web]], condition 4: "**The primitives.** Every layer's
  crypto is chirality's own, post-quantum, with the configuration derived from
  the target."
- reserved element block: **none**. Rows carry arc-local ids `K1` and up per
  [[decisions/decision-work-ids]]. A band is advisory and an arc without one
  mints the next free number tree-wide.
- build-state authority: [[status-ledger]]
- checklist: [[records/crypto-primitives]], prefix `CP`, opened 2026-09-21 by the
  revisit that walked `.planning/REACH-MODEL.md` against this roster

Opened 2026-09-07. The design is `.planning/CRYPTO-MODEL.md`, which settles the
primitive set and its form, and `.planning/CRYPTO-TRANSLATION.md`, which settles
the frame that work is done under.

## Why this arc exists

The goal condition says every layer's crypto is ours, post-quantum, and derived
from the target rather than chosen by a person. `docs/goals/own-web.md` records
it as unopened and holding no arc file.

**The boundary against [[arcs/native-protocol-arc]].** That arc owns the wire:
its `N6` holds word ops, LE codecs and field arithmetic, `N7` holds GF(256), `N2`
the entropy crossing, `N5` the constant-time judgment, and `N3`, `N4`, `N8` and
`N9` the transport and split store. **This arc takes the layers those rows do not
reach**, which `.planning/CRYPTO-MODEL.md` §2 marks `unscoped`: the permutation,
the sponge modes, the tree, the post-quantum asymmetric pair, the combiner and
the PAKE. It also takes the translation and representation machinery, which is
new since that arc opened.

⚑ **`native-protocol/N10` overlaps this arc's whole subject.** It reads "the
post-quantum re-scope: `.planning/CRYPTO-MODEL.md`'s twelve decisions applied to
the kernel set". Whether it closes into this arc or keeps the two built slices as
its remaining scope is a boundary this run cannot settle, and it is carried to
[[records/author-calls]].

## What the tree already holds

Measured 2026-09-07.

| where | what | rung |
|---|---|---|
| `lib/crypto/chacha.chiral` | ChaCha20 block and stream, 163 lines | built, gated |
| `lib/crypto/poly1305.chiral` | Poly1305 and the AEAD composition, 245 lines | built, gated |
| `tools/test/run-tests.sh:367` | `run_phase 31 "the crypto kernels (N1 slices 1 and 2)"` | the gate runs in the suite |
| `lib/crypto/chacha.chiral:18-25` | the 32-bit lane idiom: `M32`, `add32`, `rotl32` inside signed `I64`. The word layer as one kernel spells it | built |
| `docs/translations/` | the translation tier, its README and one artifact | new 2026-09-07 |
| `tools/xlat/xlat.sh` | pin, obligations, carriers, gather, bundle, check, new | built |
| `.planning/sources/` | 3 raw pins: RFC 8439, RFC 9771, draft-irtf-cfrg-aead-limits-07 | measured |
| `ledger-lint` check AL | an external quote resolves into a pin | built, green |
| carrier forms in `lib/` | 142 linear-binder uses, 33 erased index, 15 indexed data, 15 category A, 8 refinement, 6 closed sum | built, comments excluded |

**A collision-resistant digest is absent**, and so is every layer below. The
permutation, the sponge, the tree, the PQ pair, the combiner and the PAKE have no
module and no row anywhere before this arc.

## What is missing, and its structure

Eight groups, in dependency order. Each owns one line.

| group | owns |
|---|---|
| `translation` | one published object rendered into our forms, before it is built |
| `permutation` | the family, parameterized only where the mathematics is |
| `modes` | hash, XOF, MAC and KDF as configurations of one machine |
| `tree` | the Merkle mode for chunked marks, and what its shape costs |
| `asymmetric` | the post-quantum KEM and signature |
| `combine` | how two shared secrets become one, and the short-secret exchange |
| `representation` | the same object encoded differently per target, proven equivalent |
| `assurance` | the laws, the differential and the vectors as three instruments |

### The edges that run against the order

Three, and an ordering with no back-edges reads as a schedule.

- **`assurance` runs backward into `permutation`.** The differential instrument
  needs two representations of one object, so it cannot be built after the
  permutation is finished. It constrains how the first one is written.
- **`native-protocol/N5` runs into this arc from outside it.**
  `.planning/CRYPTO-MODEL.md` `C6` states the cost: scoping the constant-time
  judgment after the kernels means writing every kernel twice.
- **`tree` runs backward into the naming layer.**
  `.planning/CRYPTO-TRANSLATION.md` §13 measures chunk size moving aggregate mark
  overhead by 16x, so the tree's shape is priced against the mark rather than
  after it.

## REQUIREMENTS

1. **Every primitive here is a translation before it is a module.** Its artifact
   sits in `docs/translations/`, `tools/xlat/xlat.sh check` exits 0 on it, and
   `pipeline-audit` at TRANSLATE level passes. Observable: `ledger-lint` check AL
   green with one artifact per built primitive.
2. **The permutation is a family parameterized only where the mathematics is,
   and a target below its floor fails to construct.** Observable: the module
   carries the lane width as an erased index, carries no parameter the published
   family lacks, and a gate row shows the refusal for a state that cannot hold
   its capacity. ⚑ **AMENDED 2026-10-03 against `records/author-calls.md:661`.** The author ruled Keccak-f[25], f[50] and f[100] out, as modules and as test instances, and `:78` builds one width, so no second lane width exists for an index to range over. The session's reading at `:661`, for the author to veto: the permutation module carries no width index, and a lane is 64 bits. The round count stays an index, since the 12-round duplex and the 24-round permutation are both in use (`records/author-calls.md:639`). The refusal for a state below its capacity stands. ⚑ **AMENDED 2026-10-03 against `records/author-calls.md:661` and `:78`, record `records/crypto-primitives.md` CP-20.** The refusal above names a state too small for its capacity. At one width of 1600 bits, with the sponge at capacity 512 as SHAKE256 (`:670`, `:673`) and the keyed duplex at 256 (`:670`, the session's reading for the author's veto), no such state has a spelling, and absence alone shows nothing about a module constant set to the wrong value. The third observable reads: each instance's capacity is a constant of its module at the ruled value; no entry point takes a capacity, a rate, a suffix or a round count; and each instance's gate holds two rows that show it, a known-answer row whose mutant swaps in the other instance's rate, and a negative compile row whose mutant is an entry that takes one. For the sponge these are checks 1 and 7 at `docs/arcs/parts/crypto-primitives-K4.md:293` and `:299`. The duplex's pair is owed by `crypto-primitives/K19`'s design.
3. **Correctness is checked by laws and by a differential, beside the vectors.**
   Observable: a differential gate names two representations of one object and
   runs in the suite; a law gate runs at the smallest member of a family; the
   published vectors live in a declared form rather than in shell. ⚑ **2026-10-04, against `records/author-calls.md:661`, record [[records/crypto-primitives]] CP-34.** *"At the smallest member of a family"* lapses: no member below Keccak-f[1600] exists, and the law gate runs at f[1600], checks 2 to 8 of §The gate at Keccak-f[1600], held in E205's SPEC (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`). ⚑ **2026-10-14, against `records/author-calls.md:702` and `:707`, both ruled 2026-10-06, record [[records/crypto-primitives]] CP-38.** The differential above read as a second form of each primitive, written from its definition and compared with the shipped one. Under `docs/definitions/testing-floors.md` Rule 2 (`:115-124`) neither second form is built. At Keccak the differential waits on `K14` admitting a representation, compared with E205's module in `K14`'s own rows (check 9). At Poly1305 it is answered by vectors and laws: the RFC 8439 A.3 vectors, an edge vector at the final select and a law pinning 2^130 ≡ 5, each with its mutant run (`:707`).
   ⚑ **RESCOPED 2026-09-30 against the author's direction** at
   `.planning/DISPATCH-QUEUE.md:34`: *"lets sort out a process where you create
   proper tests (like creating mini versions of the idea true to the math, in
   stages)"*. The requirement named three instruments and no order among them,
   so a gate could be pointed at an own configuration with nothing below it to
   calibrate against. **Its shape is the ladder in the table below, rungs 0 to
   5.** A rung has three parts: a mini version built from the same separated
   step primitives `T1` fixes, true to the published mathematics; a published
   number it reproduces, cited `PIN:LINE` into `.planning/sources/`; and, for
   each check, the mutant that check must convict. Two representations of one
   object agree at every rung. A rung starts once the rung below it is green,
   and rung 4, the trail-search tool calibrated on published bounds, comes
   before rung 5, the family's own configurations. Observable: for each rung a
   gate row reproduces every number the table cites for it, byte for byte or
   weight for weight against the pin; the rung's two representations agree on
   every input the rung covers; and each named mutant, built and run, turns its
   check red. A mutant that no check at its rung convicts is recorded as a
   finding against that rung. ⚑ **The cost of rungs 1 and 4 is unmeasured.**
   Whether one exhaustive pass over 2^25 states is affordable in chirality's
   emitted code has not been measured. The CPU costs of the published trail
   searches rung 4 calibrates against are in [[records/findings]] FD-60 section
   5, and they are other programs' figures on other machines. Both are the
   design stage's to measure, and each rung's gate runs alone under the queue's
   rule for suite runs at `.planning/DISPATCH-QUEUE.md:38`. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`, read with `:628` and the author's rejection of 2026-09-30 in §Resume, 2026-10-02.** The ladder ran over a range of Keccak widths, 25 to 1600, and the author rejected that reading: *"p sure this is useless because we already specified what we want. which wasnt a range of keccak"*. What was specified is one machine: one permutation and one keyed mode, the 12-round duplex for sealing, tags, keystream and key wraps, and 24 rounds for the unkeyed commitment and key derivation (`:639`), each step formula as published and the arrangement the only thing varied (`:621`). A rung is a stage of that machine: a step, one round, the permutation at the keyed count and at the full count, then the duplex and the sponge over it. Each rung cites its numbers at the published anchors in play: Keccak-f[800], confirmed by the author on 2026-10-02 (*"5 passes of 32 b right"*), and Keccak-f[1600], which `:628` finds fitting every target at the 4 KB floor. Which the family starts with is `:78`'s, open. A width below 800 enters only as an instrument a law at an anchor is checked against, and whether f[25], f[50] and f[100] exist at all is `T7` (`.planning/CRYPTO-TRANSLATION.md:588`), unruled. Rung 5 leaves `planes = 1`. A plane count is a parameter neither published object has (`.planning/CRYPTO-TRANSLATION.md:41-42`), which requirement 2 already refuses, and at one plane π has no published formula to restrict (`.planning/CRYPTO-MODEL.md:181-186`), so a one-plane round needs a π no publication defines while `:621` keeps every step formula as published. Rung 5 holds the arrangements `:621` admits at an anchor, each owing its own evidence. ⚑ **AMENDED 2026-10-03 against `records/author-calls.md:78`.** The author ruled one width, Keccak-f[1600], on every target, and set a second width aside until further notice. The ladder stands on that one anchor: each rung cites its numbers at `b = 1600`, the keyed count is 12 rounds and the unkeyed count 24, and the f[800] anchor of §Resume, 2026-10-02 gives way, so the unkeyed count at f[800] never arises. f[800] carries no rung. A width below 1600 enters only as a test instrument a law at the anchor is checked against, and whether f[25], f[50], f[100] or any other small member exists as such an instance was `records/author-calls.md:661`'s, where `T7` is registered. ⚑ **AMENDED 2026-10-03 against `records/author-calls.md:661`.** The author ruled the small members out, as modules and as test instances: *"Drop and doc the rest properly"*. No width below 1600 enters the ladder in any role. Every sentence on this line that admits one as an instrument lapses, and so do the law gate at the smallest member of a family and the unmeasured pass over 2^25 states, which was rung 1's. Requirement 3 is the gate in §The gate at Keccak-f[1600], appended at the end of this file: ten checks, each with what it proves, the pin or formula it is checked against, and the mutant it convicts. Rung 4's cost stays unmeasured, with `K37` held.
4. **Randomness enters through one discipline and everything downstream of it is
   deterministic and reproducible.** Observable: no module here reads entropy
   directly, a randomness source is linear so it cannot be reused, and a key
   derived from a seed reproduces byte-for-byte.
5. **A primitive runs at the floor its target declared.** Observable: no
   allocation in an inner loop, and the resident cost measured against the
   declared budget rather than assumed. ⚑ **AMENDED 2026-10-03 against `records/author-calls.md:628`.** The requirement left the floor to each target's declaration, and the author ruled a minimum: 4 KB of RAM. `.planning/CRYPTO-TRANSLATION.md:433` gives 4 KB as running the whole level-5 stack, its wall the KEM's ~3.4 KB of stack at `:431`, which is pqm4's figure, measured outside this tree. The ~200 B tier at `:428` is no target, and no row sizes for a device below 4 KB. A target's declaration (`K13`) states its RAM at 4 KB or more, and the resident cost each row states is measured against it: the permutation state, each precomputed keyed state (`K44`), the cache entries held (`K45`), and the KEM where the target links it. At 4 KB the width is chosen on speed and evidence alone, since the ruling finds Keccak-f[1600]'s 200 B state fitting every target it reaches, and which instances the family starts with stays the author's (`records/author-calls.md:78`). ⚑ **2026-10-03, against `records/author-calls.md:78`.** The width is ruled, Keccak-f[1600] alone on every target, with an 8-bit device running it slower as a stated goal. The published 8-bit implementations hold its 200 B state in place beside 40 B of column parity (`records/findings.md` FD-83), inside this floor. The byte-wide form, the state updated in place and the narrow-word target are `K51`, `K52` and `K53`.
6. **Nothing in this arc names a user.** Observable: the crypto modules carry no
   identity, principal or permission type. `.planning/CRYPTO-TRANSLATION.md` §15
   states why this is the invariant that keeps the layer above stratified.
7. **Every primitive carries its position on the path, and no asymmetric
   operation is reachable from a per-hop or per-parcel position.** Added
   2026-09-21 by the `.planning/REACH-MODEL.md` walk.
   `.planning/CRYPTO-MODEL.md` §15 already names `.planning/REACH-MODEL.md` §11
   the authority for **where** each primitive is spent, and this arc carried no
   requirement reading it. Observable: each module declares one of §11's five
   position classes, a gate shows the per-hop and per-parcel entry points
   reaching no public-key call, and each primitive's wire output is a stated
   number checked against §12's budget table rather than read off the
   implementation. ⚑ **AMENDED 2026-09-22 against
   `.planning/RUNG2-MICROVM-MAP.md` §5.6.** §11's five classes run per pairing,
   per ceremony, per message creation, per hop and per parcel, which is a
   message-path axis, and the boot chain is not on the message path. A primitive
   whose consumers are install, boot and login therefore sits on none of the
   five. Such a module declares **off-path** and states its frequency instead.
   That `.planning/REACH-MODEL.md:507-513` holds no such class is reported here
   and not settled: widening that table is outside this arc's write surface. ⚑ **AMENDED 2026-10-03 against `records/author-calls.md:628`.** The requirement read §12's table as a check and stated no cost per layer or per hop. The wire is the second budget, and the table at `.planning/REACH-MODEL.md:616-650` is its gate: a gate row fails a primitive whose stated output exceeds its field's line, and a field with no line has no budget until the reach model writes one. The run-time expectation is constant sealing and opening across many layers, so two costs are stated numbers. **Per layer**, the key below is derived or unwrapped from the layer's key: one 24-round permutation call to derive it and two 12-round duplex calls to unwrap it under a nonce and a tag, each run from a precomputed keyed state (`K44`) so the layer's own key costs no call per message. ⚑ **2026-10-04, against `records/author-calls.md:639`.** The derivation was priced at the keyed round count, 12. The ruling keeps key derivation at 24 rounds in the sponge (`docs/translations/keccak-sponge.md:131`), and `crypto-primitives/K35`'s gate check 2 convicts a 12-round derivation as a mutant. Only the unwrap runs at 12. A layer opened yields only separately sealed compartments under their own keys (`key-custody/KC81`, `docs/arcs/key-custody-arc.md:528`), and the ruling reads that as layers that wrap keys and leave data sealed once. **Per hop**, one header-slice open with the payload left closed, since a hop is handed a value with no field holding it (`.planning/REACH-MODEL.md:497-499`) and `:512` allows one symmetric open. §12's hop table counts more. It also peels the payload, one symmetric per packet at `:594`, and keys the replay cache with one hash at `:596`, and §9's bitwise unlinkability at `:463` needs that peel as a wide-block pass over the fixed payload, `K26`. On an unlinkable route the per-hop cost is therefore one header-slice open, one payload pass and one hash, and which count the model means is the reach model's to settle. Every count here is a structural estimate for a sponge or a duplex, and every cost is `unmeasured`.
8. **A keyed module's output is indexed by the key and the context that produced
   it, so use under the wrong key or in the wrong context does not construct.**
   Added 2026-09-22 by the `.planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md` §7
   walk. `:371-375` applies its §3 witness move to ciphertext, *"indexed by
   0-quantity key and context terms"*, and prices the refusal as covering *"key
   confusion and cross-context decryption"*, which it calls most of the real
   CVEs. No requirement here read the shape of a keyed module's output type: 2
   indexes the permutation's width, 6 refuses a name, 7 declares a position, and
   none of the three reaches what a ciphertext is. Observable: each keyed
   module's ciphertext, tag or derived key is a datum carrying its key and its
   domain as erased indices; a gate row shows a decryption offered a different
   key binding or a different domain failing to typecheck; and each such module
   states which guarantee its index carries, because the index equates terms and
   not bytes. ⚑ **The carrier this asks for does not exist in `lib/`.** Every
   erased binder there is `(0 _ (type 0))` or `(0 _ I64)`, the `(Pool n)` shape
   at `lib/memory/mem-linear.chiral:15`, and nothing anywhere is indexed by a
   data term. So this requirement is new carrier work rather than a second
   customer for a built idiom, and the honest reading of what it buys is refusal
   on the **binding** a ciphertext was produced under, not on the key's value. ⚑ **AMENDED 2026-10-04 against GAP-29 (`records/lenses/gaps.md:397-408`).** "Nothing anywhere is indexed by a data term" holds for `lib/` and is wrong for the checker. The checker accepts a data-term index and refuses a mismatch at it: `(Tag t128)` handed `(Tag t64)` fails `load: type mismatch`, and a def generic over a bare index or a whole label lowers and runs. What is unbuilt is lowering. A def whose signature names a concrete index loads and fails `call target not lowered` at `lib/lowering/upper/lower.chiral:45-49`, a def generic over a constructor applied to an erased variable does not lower, and nothing in `lib/` uses such an index. So the new carrier work is that lowering and the first use in `lib/`. The observable's refusal at a different key binding or domain is measurable at load today, and a gate row that also runs the accepted case waits on GAP-29.

### The ladder requirement 3 runs

Every number below was read at its pin on 2026-09-30. The two representations
at rungs 0 to 3 are the lane-sliced form the family module is written in and a
bit-indexed form written from the published definition, state bit `[x][y][z]`.
`w` is the lane width, `b = 25w`, and the round count is `12 + 2l` at `w = 2^l`. ⚑ **2026-10-03, against `records/author-calls.md:639`.** The machine runs two round counts at an anchor, 12 keyed and 24 unkeyed. `12 + 2l` is 24 at `b = 1600` and 22 at `b = 800`, so `:639`'s 24 is Keccak-f[1600]'s published count, and the unkeyed count at f[800] is `:78`'s to weigh. The ladder cites no published vector for the permutation at 12 rounds or for the duplex at either anchor, and `K24` declares them once pinned. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The width is ruled: Keccak-f[1600] alone, at 12 rounds keyed and 24 unkeyed, and the 22 rounds at `b = 800` belong to a width set aside. Every rung below runs at `w = 64`. ⚑ **2026-10-03, against `records/author-calls.md:661`.** No width below 1600 exists, so `l = 6` alone and `12 + 2l` gives the full count of 24. The 12-round member is the published permutation reduced to its last twelve rounds, and the two representations each rung compared are check 9 of §The gate at Keccak-f[1600].

| rung | mini version | published number it reproduces | mutant each check convicts |
|---|---|---|---|
| **0** | each step alone. χ over one 5-bit row, all 32 inputs. θ, ρ and π are linear, so each is checked over the `25w` unit states at each width from 25 to 1600. ι as the constant each round adds ⚑ **2026-10-03.** At the anchors, `w = 32` and `w = 64`: θ, ρ and π over the `25w` unit states at `b = 800` and `b = 1600`, ρ's offsets at `KECCAKIV800` and `KECCAKIV1600`, and ι's constants from the same files. The widths 25 to 400 stay only as instruments, under `T7`. ⚑ **2026-10-03, against `records/author-calls.md:78`.** At the one anchor, `w = 64`: θ, ρ and π over the 1600 unit states at `b = 1600`, ρ's offsets at `KECCAKIV1600:30-54` and ι's constants at `KECCAKIV1600:3-26`. `w = 32` is set aside with f[800], and the smaller widths were `records/author-calls.md:661`'s. ⚑ **2026-10-03, against `records/author-calls.md:661`.** The smaller widths do not exist. The rung is checks 2 to 6 of §The gate at Keccak-f[1600], each step alone at `w = 64`. The ρ and ι lines at `KECCAKIV200`, `KECCAKIV400` and `KECCAKIV800` in the next cell lapse, and the ρ mutant is read at `w = 64`, where the 25 offsets are distinct. | χ: among the 31 nonzero input differences 5 have restriction weight 2, 15 weight 3 and 11 weight 4, `KECCAKREF:407-408`; of the 31 nonzero masks 10 have correlation weight 2 and 21 weight 4, `KECCAKREF:446-447`; a differential's cardinality is zero or a power of two, `KECCAKREF:383`; χ is invertible only on an odd number of bits, `XOODOODESIGN:923`. θ: the identity on the column parity kernel, `KECCAKREF:804-805`, of size `2^(20w)`, `:806`; the identity on states whose every column has odd parity, `:820`; branch number 4, `:808-809`, and at least 12 outside the kernel, `:818-819`. π: its matrix groups the lanes into one cycle of length 24 and the origin, `KECCAKREF:684-685`. ρ: the 25 offsets per width, `KECCAKIV200:24-48`, `KECCAKIV400:26-50`, `KECCAKIV800:28-52`, `KECCAKIV1600:30-54`. ι: the round constants, `KECCAKIV200:3-20`, `KECCAKIV400:3-22`, `KECCAKIV800:3-24`, `KECCAKIV1600:3-26` | χ over a 4-bit row, which the bijectivity check convicts. A θ that adds one column's parity in place of two, which the odd-parity identity at `:820` convicts. π replaced by any lane map whose orbit on the 24 non-origin lanes splits into more than one cycle, which the cycle check convicts. One ρ offset changed, which the offset lines convict at every width where the change survives reduction mod `w`. A round constant taken from the wrong round, which the constant lines convict ⚑ **2026-10-04, against `records/author-calls.md:661`, CP-34.** Under `:1104` each check's *Mutant* line governs, and two mutants in this cell lapse with the smaller widths: χ over a 4-bit row does not exist in a module of 5-lane rows, and a ρ offset change *"at every width where the change survives reduction mod `w`"* has one width, `w = 64`. Check 2's *Mutant* line carries neither, and the rung's mutants are those of checks 2 to 6 (`docs/arcs/parts/crypto-primitives-K38.md:139-144`) |
| **1** | Keccak-f[25], 12 rounds, over all 2^25 states. At `w = 1` every ρ rotation is the identity and θ's `z − 1` equals `z`, so no ρ mutant and no θ offset mutant is visible here, and rung 2 exists for them ⚑ **2026-10-03.** No target runs this width. The rung stays only as the reference rung 2 checks each anchor against, if `T7` admits f[25] as a test-only instance, and otherwise drops with its numbers, which are f[25]'s alone. ⚑ **2026-10-03, against `records/author-calls.md:78`.** One anchor, Keccak-f[1600], and `T7` is `records/author-calls.md:661`. ⚑ **WITHDRAWN 2026-10-03 against `records/author-calls.md:661`.** f[25] does not exist, and every number in this row's last two cells is f[25]'s alone, so the rung has nothing to run. What it convicted passes to §The gate at Keccak-f[1600]: a step mutant to the per-step dumps (check 1) and the step checks (checks 2 to 6), ι dropped to round 0's ι dump in the all-zero example (check 1), and the permutation property to the per-step bijections and the round trip (check 7), which stand in for its exhaustive pass. | a permutation, `KECCAKREF:1931`; 12 cycles at 12 rounds with the lengths of Table 4.4, `KECCAKREF:2216-2218`, which sum to 2^25; the cycle count at each round count from 1 to 12, Table 4.5, `KECCAKREF:2221-2224`; every member an even permutation, `:2178-2181`; no monomial above degree `2^i` after `i` rounds, `:1697-1698`; component functions at degree 4 after two rounds, 8 after three and 16 after four, `:2092-2093`, `:2103`, `:2163`; from 7 rounds every monomial up to order 24 present at close to one half, `:1929-1931`; `slide[25, n]` at the maximum degree tested after 8 rounds and its inverse after 7, `:1777-1779` | any step mutant from rung 0 that changes the permutation at `w = 1`, which the 12 cycle lengths convict. ι dropped, which the cycle lengths convict, since without ι every round is identical, `KECCAKREF:1764-1766` |
| **2** | Keccak-f[50] and f[100], 14 and 16 rounds. The Matryoshka embedding: a state at `w = 1` repeated along `z`, run through f[50] or f[100] with ι removed, equals the repeated f[25] output with ι removed ⚑ **2026-10-03.** The module under test is the anchor: a state of `z`-period 1, 2 or 4 run through f[800] or f[1600] with ι removed equals, round for round, the repeated f[25], f[50] or f[100] output with ι removed, by `KECCAKREF:321-325`. The smaller members are references, under `T7`. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The module under test is Keccak-f[1600] alone, a state of `z`-period 1, 2 or 4 checked against the repeated f[25], f[50] or f[100] output, and f[800] is set aside. The references were `records/author-calls.md:661`'s. Without them the embedding has nothing to compare against, and the checks that read one width, a 1-symmetric input staying 1-symmetric without ι (`KECCAKREF:1743-1744`) and `slide[b, n]` zero without ι (`:1772-1773`), run at `b = 1600` alone. ⚑ **2026-10-03, against `records/author-calls.md:661`.** The references do not exist, so the embedding is withdrawn. The one-width checks stay as check 8 of §The gate at Keccak-f[1600]. θ's second column read at `z` and a changed ρ offset, which no published number at `b = 50` or `100` reached, are convicted at `w = 64` by θ's and ρ's unit-state checks (checks 4 and 6) and at the first per-step dump that differs (check 1). | every step but ι is translation-invariant along `z`, `KECCAKREF:329-330`; a state of `z`-period `d` at lane length `w` corresponds one to one with a state at lane length `d`, `:321-323`, and a `z`-invariant map's reduced output is independent of `w`, `:324-325`; without ι a symmetric input behaves as parallel identical copies of f[25], `:1735-1736`, and a 1-symmetric input stays 1-symmetric, `:1743-1744`; `slide[b, n]` is identically zero without ι, `:1772-1773`. The symmetric-lane ANF test: f[50] to f[400] need at least 3 rounds to impose dense nonlinear equations, and the inverse reaches the maximum degree tested after 6 rounds at f[50] and 5 at f[100], `KECCAKREF:1750-1756`. The results sit in `ANF-Keccak-f.ods`, `:1749`, which no pin holds, so this check waits on the design stage stating the test from §4.1.1's prose | ι dropped, which the symmetric-input check convicts. A step made to depend on `z`, which the embedding convicts. **A θ reading its second column at `z` in place of `z − 1`, and a changed ρ offset, are `z`-invariant and pass every published check at this rung.** No published number at `b = 50` or `100` reaches them, FD-54 section 7, so the comparison between the two representations is what convicts them here, and rung 3 convicts them again |
| **3** | b = 200, 400, 800 and 1600, each step's output checked against XKCP's intermediate values ⚑ **2026-10-03.** The anchors' dumps carry the rung, 220 at `b = 800` and 240 at `b = 1600`. `b = 200` and `400` are instruments only, under `T7`. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The rung runs on the 240 dumps at `b = 1600`, `KECCAKIV1600:56` and `:862`. The 220 at `b = 800` are set aside with that width, and `b = 200` and `400` were `records/author-calls.md:661`'s. ⚑ **2026-10-03, against `records/author-calls.md:661`.** Those widths do not exist. The rung is check 1 of §The gate at Keccak-f[1600], the 240 dumps at `b = 1600`, and no row reads the 180 at `b = 200` or the 200 at `b = 400`. | the state after each of θ, ρ, π, χ and ι for every round of two chained examples: 180 dumps at `b = 200` from `KECCAKIV200:50` and `:658`, 200 at `b = 400` from `KECCAKIV400:52` and `:726`, 220 at `b = 800` from `KECCAKIV800:54` and `:794`, 240 at `b = 1600` from `KECCAKIV1600:56` and `:862`; 18, 20, 22 and 24 rounds, the last constants at `KECCAKIV200:20`, `KECCAKIV400:22`, `KECCAKIV800:24`, `KECCAKIV1600:26` | every rung 0 mutant at the widths where it changes the state, convicted at the first dump that differs, which names the step. The all-zero example is zero until round 0's ι, so the chained second example is the one that exercises θ in round 0 |
| **4** | the trail-search tool, `K37`, run on the family's own round at published widths before any own configuration. Its second representation at `b = 25` is exhaustive enumeration of two-round trail cores ⚑ **2026-10-03.** Calibrated as written, then pointed at the anchors' rounds and at each arrangement rung 5 holds, where the 6-round bound of 92 for widths above 100, `KECCAKTRAILS:987-988`, is the first published number it meets. Below 800 it runs for calibration alone. ⚑ **2026-10-03, against `records/author-calls.md:78`.** Pointed at Keccak-f[1600]'s round, at 12 rounds and at 24, and at each arrangement rung 5 holds; f[800] is set aside. Every width it calibrates at sits below 1600, so its calibration needed those widths as test-only instances, which `records/author-calls.md:661` rules out. ⚑ **HELD 2026-10-03 against `records/author-calls.md:661`.** The rung has no own arrangement to point at, since the published permutation is adopted unchanged (`records/author-calls.md:621`, `:78`), and it is held with `K37`. Its targets at `w = 1`, `w = 2` and `b = 100` in the next cell lapse, and the published minima at `b = 1600` that would calibrate it on return are in `K37`'s cell. | minimum trail weight at `w = 1` for 2 to 6 rounds, differential 8, 16, 23, 30, 37 and linear 8, 16, 24, 30, 38, and at `w = 2` differential 8, 18, 29, 42, 54 and linear 8, 16, 30, 40, 52, Table 3.3, `KECCAKREF:1499-1504`; at `w = 1` five rounds leave no trail below weight 25, `:1479`; at `b = 100` the 4-round minimum is 30 differential and 38 linear, `:1486`, `:1492`; at `b = 200` the 3-round minimum is 20, `KECCAKTRAILS:121`, and a 4-round trail of weight 46 is the lightest, `KECCAKTRAILS:991-992`; the 6-round lower bound is 92 for widths above 100, `KECCAKTRAILS:987-988`. Xoodoo's 3-round minimum is 36, differential and linear, `XOODOODESIGN:719-720`, and Ascon-p's 3-round differential minimum is 2^-40, `ASCONTRAILS:157`; both need that design's round in the tree and wait on `C2` | a bounding function that prunes a subtree holding the minimum, which Table 3.3 and the exhaustive count at `b = 25` convict. A weight function that counts Hamming weight in place of restriction weight, which rung 0's χ weights convict, since restriction weight is Hamming weight plus the count of `001` patterns, `KECCAKREF:404-405` |
| **5** | the family's own configurations at toy size, starting at `planes = 1`, `K39`. At small `w` a one-plane state is small enough for rung 1's exhaustive laws and rung 4's tool to both reach it ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`.** No one-plane state: a plane count is a parameter neither published object has (`.planning/CRYPTO-TRANSLATION.md:41-42`), and π has no formula at one plane (`.planning/CRYPTO-MODEL.md:181-186`). The rung holds the arrangements of published steps at an anchor: a round count, the capacity, the key and tag lengths, the order and schedule of calls, batching across streams, and the precomputed keyed state. Each owes its own evidence, since only a step's own properties transfer (`records/findings.md` FD-58). The two `:639` arrangements are published, the 12-round duplex as Keyak arranges it and 24 rounds as f[1600]'s full count, and carry the published attack record (`records/findings.md:1423`, `:1428`). An arrangement no publication holds carries `K37`'s trail bounds, the degree and invariant checks, and third-party analysis owed. The one-plane readings in this row's last two cells lapse with it, and `K2` designs no θ or π at one plane. ⚑ **2026-10-03, against `records/author-calls.md:661`.** The rung holds the two `:639` arrangements on their published records, and no own arrangement is proposed. Its standard reads rungs 0 to 4 as the ten checks of §The gate at Keccak-f[1600], since rungs 1 and 2 are withdrawn and rung 4 is held. | **none is published.** No analysis of a Keccak round at one plane exists, FD-59 section 5, and the column parity kernel has dimension `n(m − 1)`, `CPMIXERS:429-430`, which is zero at one row. The rung's standard is that its instruments reproduced rungs 0 to 4 unchanged | every mutant from rungs 0 to 4, rerun at one plane. What θ and π are at one plane is `K2`'s to design, since one plane leaves π nothing to restrict, `.planning/CRYPTO-MODEL.md:181-186` |

## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K1` | translate Keccak-f[b]: the family at `b = 25w`, `R = 12 + 2l`, its five steps, and what each carrier reaches. Everything below rests on it ⚑ **2026-10-03, against `records/author-calls.md:661`.** The published object is a family in `l`, KECCAKREF:150 "where b = 25 ×2ℓ and ℓ", and the tree builds one member. The session's reading at `:661`, for the author to veto: the translation renders the family's definition as published and carries `l = 6`, a 64-bit lane, with no width index. The round count stays a parameter, 12 and 24 (`records/author-calls.md:639`), and the 12-round member is RFC9861:281 "the permutation used in SHAKE and SHA-3 functions reduced to its last" twelve rounds. The design at `docs/arcs/parts/crypto-primitives-K1.md` predates this cell. | translation | law | new | 1, 2 | designed | `unminted` |
| `crypto-primitives/K2` | the permutation module: named lanes, no array, the width as an erased index, the round count as a type index ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628` and `:118`.** Every public constant the round reads is computed at build from its formula by a total function and never transcribed: ι's constants from their LFSR (`.planning/CRYPTO-MODEL.md:228`), ρ's offsets from `t(t+1)/2 mod w`, and π as a reindexing of named lanes (`.planning/CRYPTO-TRANSLATION.md:489-490`). **Saves** the tables and their transcription, and π costs no operation, `unmeasured`. **Costs** compile time, against a budget no goal holds (`records/author-calls.md:117`). **Security condition:** the derivation is total, which `enforcement/N32` reads before it evaluates anything early (`docs/arcs/enforcement-arc.md:586`), and a quantity-0 value is never lifted (`records/author-calls.md:118`), so a constant reaches code through that evaluation and `K24` checks it against its vector. Who computes it, a compiler pass or the module, is `.planning/CRYPTO-OPTIMIZATION.md` Q1 at `:367-386`, unruled. The design at `docs/arcs/parts/crypto-primitives-K2.md` is dated 2026-09-23 and predates this cell. ⚑ **2026-10-03, against `records/author-calls.md:661`.** The small members do not exist and `:78` builds one width. The session's reading at `:661`, for the author to veto: the module carries no width index and a lane is 64 bits, so ρ's offsets are `t(t+1)/2 mod 64`. The round count stays a type index, 12 for the keyed duplex and 24 for the unkeyed permutation (`records/author-calls.md:639`). The gate the module answers to is §The gate at Keccak-f[1600]. ⚑ 2026-10-03: step 1 of 5 built, the constant generators gated by phase 38 with three mutants killed; steps 2 to 5 wait on the `Bits n` family `records/author-calls.md:626` owes, and step 3 on `:668` ⚑ **2026-10-14, record [[records/crypto-primitives]] CP-39 and `records/author-calls.md:668`, ruled 2026-10-14.** Every gate is native (`records/author-calls.md:546`, `:547`, `:698`), so the SPEC gains step 1N, which ports phase 38 with its pin check and waits on `K24`: a port that drops the digest check is option N at `docs/decisions/decision-pin-digest.md:63`. Steps 2 to 5 wait on step 1N, and so on `K24`, and on the `Bits n` family, `K66` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:161-189`). `:668` gives the family the 64-bit rotate step 3 reads, so step 3's wait on `:668` is a wait on `K66`. ⚑ **2026-10-14, E205 SPEC re-audit (§6).** `K24` is E248 and `K66` is E245 with its lowering E247; `:668` ruled (a), the rotate is E245's `rotl`, lowered as `op-bits`; `:629` ruled (c), the evaluation site is `enforcement/N32`'s fold, unminted, so ρ's counts and ι's constants run in the module until it lands. Steps 1N to 4 PASS; step 5 waits on `K72` | permutation | primitive | new | 2 | building | `E205` |
| `crypto-primitives/K3` | translate the sponge: absorb, squeeze, padding, domain separation, and the keyed against unkeyed capacity bound ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:639`.** The one keyed mode is the 12-round duplex as Keyak arranges it, so the translation carries the duplex beside the sponge, with the keyed capacity bound the duplex rests on. `K19` reads it before it is a module, requirement 1. | translation | law | new | 1 | designed | `unminted` |
| `crypto-primitives/K4` | the sponge module: hash, XOF, MAC and KDF as configurations of `K2`, one machine, separated by domain ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:639`.** One keyed mode carries every tag, so the MAC leaves this row for `K19`'s duplex at 12 rounds. Hash, XOF and key derivation stay, at 24 rounds, and the 64-byte commitment is `K50`. | modes | primitive | new | 2 | specced | `E206` |
| `crypto-primitives/K5` | the mark: the digest a content address is, at the length the author ruled, with the refusal for a target below its floor ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §3.** A mark is a typed record of four fields and the digest is one of them: `alg`, a closed sum naming which digest; `digest`; `size`, read by the receiver before it accepts anything; and `chunk`, `whole` or `chunked n`, read by the asker's own router before it asks. This row was written as a digest at a length and the naming model makes it a record. `mark-of` is new work and E112's `block-id` at `lib/protocol/apc.chiral:48`, FNV-1a-64, is the precedent for the shape and too narrow to be the thing. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:638`.** The mark is the name, and collision is a separate carrier. Its `digest` is short and rides every reference: keyed and 16 bytes inside a domain, where no outsider computes a name, and 24 bytes at the stranger seam, where a publisher's collision on the name alone costs 2^96. `T9`'s 64 bytes (`.planning/CRYPTO-TRANSLATION.md:73-142`) leave this row for the commitment, `K50`, held once per published value, and a name never checks where a commitment is required. ⚑ **RESCOPED 2026-11-22 (CP-86, DESIGN re-audit PASS).** This row and `E217` hold the seam name alone: `SeamName`, `seam-name-of`, the 24 B parse, the write bound, one verdict sum and the seam check; no key enters it. The mark record with its `alg`, size and chunk is shrednet's (`E385`, secure at `shrednet/SN32`), and the keyed name is `E244`'s `name` under `x-name`, compared over every byte (`docs/arcs/parts/crypto-primitives-K5.md` §7, §8) | modes | primitive | new | 2 | specced | `E217` |
| `crypto-primitives/K6` | the tree mode for chunked marks: fanout, chunk size, domain separation, and the aggregate cost each choice carries ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §3 and §7.** The tree is not an option here. A `chunked n` mark commits to the root and verifying one parcel must prove that parcel belongs to this value alone, with no other parcel present, which is what makes a fetch resumable, splittable across peers and drawable from a bus, a cache and a tether at once. The fanout and the chunk size are priced against that property and not only against aggregate overhead. ⚑ **2026-10-14, CP-51.** `records/author-calls.md:692` ruled (c): keyed by layer, the root keyed and a band keyed from a site-declared floor up, K-root and K-all its two ends; steps typed `Low` or `(High i)`. NEEDS-AUTHOR 5 is gone; the design stays `designed`, blocked on NEEDS-AUTHOR 6 (`:693`, the chaining value width, narrowed to unkeyed steps; FD-134 recommends 48 B). | tree | primitive | new | 2 | designed | `unminted` |
| `crypto-primitives/K7` | translate a post-quantum KEM. The only place new mathematics enters: polynomial arithmetic, the NTT, sampling, compression ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §11 and §12.** The translation states whether the family admits re-randomisation, because §11 makes it the wall: Sphinx re-blinds one 32 B group element per hop, ML-KEM has no equivalent, and a ~1.1 KB ciphertext beside a ~1.2 KB public key takes the LAN header from ~304 B to ~1360 B and takes the radio profile out of one frame. Those sizes carry §11's own VERIFY caveat. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:627` and its refinement.** The problem is a shared secret with a party that shares nothing, and the refinement centres it on in-person seeds and secured routes through relationships. Four solves admit it: entropy carried in person over a physical channel, which assumes the two meet and has no row here; shares over disjoint ceremonial routes, `K40`, which assume enough disjoint paths; a key from an intermediary both already share a key with, `K41`, which assumes that intermediary is trusted with it; and the KEM, which assumes a hard problem and the receiver's public key arriving bound to it, `K42`. The KEM stays only as the irreducible case, cold contact with no path, and is no focus: *"it cant provide anom on IP no matter what"*, so it buys confidentiality and leaves anonymity at the IP layer to routes and cover. It stays in the tree as what every efficient post-quantum PAKE the session knows is built over, pin owed, so `K12` reads this row's translation before cold contact does. Research owed: `KS5`. | translation | law | new | 1 | open | `unminted` |
| `crypto-primitives/K8` | translate a post-quantum signature, and settle stateful against stateless. Linearity reaches the in-program half of the stateful objection and not the durability half | translation | decision | new | 1 | open | `unminted` |
| `crypto-primitives/K9` | the signature staircase: the one-time signature, the Merkle tree and the scheme over `K2`, introducing no new mathematics ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §11 and §12.** §11 puts the signature on the mutable pointer layer alone, so it never touches the fetch path and a large signature is affordable, and §12's receiver row budgets a signed pointer at ~3.3 KB. A hash-based staircase is tens of kilobytes at SLH-DSA's shape, an order over that budget. Which side moves is `.planning/CRYPTO-MODEL.md` `C3` and `.planning/CRYPTO-TRANSLATION.md` `T10`, both open, and this row settles neither. | asymmetric | primitive | new | 1 | open | `unminted` |
| `crypto-primitives/K10` | the KEM module, behind `K7` ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:627` and its refinement.** The problem is `K7`'s, and this is the module of its solve. The PAKE `K12` needs is built over a lattice KEM in every efficient construction the session knows, pin owed, and cold contact is the refinement's irreducible case and no focus, so `K12` is this module's first consumer. It stays a solve row. Research owed: `KS5`. | asymmetric | primitive | new | 1 | open | `unminted` |
| `crypto-primitives/K11` | the combiner: how two shared secrets become one ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:627`.** The problem is one key that holds while any one of its inputs holds, where the inputs come from different solves: an in-person seed, shares over disjoint routes, a PAKE, the KEM. The published solve is the hybrid combiner, a post-quantum secret beside a classical one, and the classical half falls to Shor, `.planning/CRYPTO-MODEL.md:45`, so a hybrid hedges only a classical break of the KEM. Candidates: a KDF over every input and the transcripts that produced them under `K23`'s domain, which assumes the KDF is a PRF; XOR of the inputs, which assumes each is independent and fixed before any other is seen; and the published KEM combiners, which bind the ciphertext into the derivation, from memory and unpinned. It is linked only where two seam solves meet, and each such meeting arranges published formulas and owes its own evidence, `records/author-calls.md:621`. Research owed: `KS7`. | combine | law | new | 1 | designed | `unminted` |
| `crypto-primitives/K12` | the PAKE: a short human-carried secret authenticating an exchange ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §6.** One primitive serves two callers: a pairing whose output is a link secret, and a route ceremony whose output is a shared routing key. The property to state is that the construction gives an attacker one online guess instead of an offline dictionary attack, which is what lets roughly twenty bits of spoken secret authenticate a full-strength exchange. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:627` and its refinement.** The problem is a strong key from a weak human channel, and the refinement rules the PAKE needed, *"We need pake"*, a row in its own right and no fallback. The session's note at the row, pin owed: a PAKE resists offline guessing against the transcript, which no symmetric construction can, so it rests on public-key mathematics, and every efficient post-quantum PAKE the session knows is built over a lattice KEM, which keeps `K7`, `K10` and `K25` in the tree for this row. It stays a solve row, and its candidates are the post-quantum constructions `KS5` reads, each assuming its KEM. The in-person ceremony with a trusted device and a full-length seed leaves no short secret to guess, and no row holds it: `docs/arcs/key-custody-arc.md:530` rosters the ceremony and never names pairing. The route-ceremony caller is sized by `K43`, and the local case, a key from a passphrase, is `K34`. Research owed: `KS5`. | combine | law | new | 1 | designed | `unminted` |
| `crypto-primitives/K13` | the target declaration: what a target states beyond width, and the cost model that gives `best` a meaning ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:78`.** The declaration states the target's word width, which the cost model reads, and a target whose word is narrower than the language's 64-bit integer is `K53`. | representation | decision | new | 5 | designed | `unminted` |
| `crypto-primitives/K14` | the representation registry and its admission test: what evidence a second encoding of one object supplies to be admitted ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628`.** Three candidates are the first the test reads. N independent duplexes in SIMD lanes, one state per lane, must agree lane for lane with N sequential runs. ARMv8.2's SHA3 instructions give a round a three-way XOR, a rotate-and-XOR, an XOR-and-rotate and a bit-clear-and-XOR, from memory and unpinned. The bit-interleaved form carries 64-bit lanes on a 32-bit target, and `.planning/CRYPTO-TRANSLATION.md:442` puts Keccak-f[1600] there at ~1.7x faster per byte than Keccak-f[800], with no measurement named at that line. **Saves** time per byte on each, `unmeasured` on this backend. **Costs** N resident states for the first, against requirement 5's floor; for the first two, a target that states its instruction set (`K13`; `.planning/CRYPTO-OPTIMIZATION.md` Q4 at `:424-439`, unruled); and for all three, a second code path its admission rows cover. The backend emits no vector lane today (`B17`, `docs/benchmarks/OPT-CANDIDATES-2026-09.md:286`), and no row holds one. **Security condition:** admission is agreement with E205's module, in admission rows of this row's own, on the inputs of checks 1 and 7, and the representation adds no secret-dependent branch or index (`native-protocol/N5`). Research owed: `KO6`. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The width is ruled, Keccak-f[1600] alone, so the bit-interleaved form is how the one width runs on a 32-bit target, and the comparison against Keccak-f[800] above concerns a width set aside. A fourth candidate, the byte-wide form for an 8-bit target, is `K51`. The 32-bit form does not carry down: the Keccak team found bit interleaving no better on 8-bit (`records/findings.md` FD-83). ⚑ **2026-10-14, against `records/author-calls.md:702`, ruled 2026-10-06, record [[records/crypto-primitives]] CP-38.** The cell read admission as agreement under the differential (`K15`), on every input the rung covers, and a second code path the differential covers. `:702` builds no bit-indexed form and closes `K15` on E205's checks 1 to 8 and 10, so admission is this row's own rows against E205's module, each representation converted back to the plain state and compared after every step on the inputs of checks 1 and 7, which is check 9 of §The gate at Keccak-f[1600]. Check 9's two named mutants are representation mutants, the interleaved form's and `K51`'s byte-wide form's, and each sits with its form's admission | representation | law | new | 3 | open | `unminted` |
| `crypto-primitives/K15` | the differential gate: two representations of one object agree, which is the floor `docs/definitions/testing-floors.md` records as cut ⚑ **RESCOPED 2026-09-30 onto requirement 3's ladder.** This row owns the agreement at every rung: the lane-sliced module form against a bit-indexed form written from the published definition, compared on every input a rung covers, exhaustively at rungs 0 and 1, and at rung 4 the tree search against exhaustive enumeration at `b = 25`. At rung 2 the comparison is the only check that reaches θ's `z − 1` offset and ρ's offsets, since no published number at `b = 50` or `100` does. It is also the consumer FD-60 names: a configuration with no proven trail-weight bound from `K37` is refused ⚑ **2026-10-03, against `records/author-calls.md:661`.** Rungs 1 and 2 are withdrawn and rung 4 is held, so the agreement runs at `b = 1600` alone: the lane-sliced form against the bit-indexed form and each admitted representation against the plain form, check 9 of §The gate at Keccak-f[1600]. Exhaustive agreement reaches χ's row and π's positions; on whole states it runs on the published examples and on samples. ⚑ **CLOSED 2026-10-14 against `records/author-calls.md:702`, ruled 2026-10-06, record [[records/crypto-primitives]] CP-38.** Under `docs/definitions/testing-floors.md` Rule 2 (`:115-124`) no bit-indexed form is built, and `K15` closes on E205's checks 1 to 8 and 10. Each module mutant §The gate at Keccak-f[1600] names is red at its own check among those; `K15`'s agreement mutants are red at checks 1 and 4 or are mutants of the instrument or the reference (`docs/arcs/parts/crypto-primitives-K15.md:213-217`); the form's one extra reach, the fixed samples, is check 7's round trip. No survivor is left, so no rank-2 row is added at E205. The comparison of each admitted representation against the plain form is `K14`'s admission, check 9 | assurance | tool | new | 3 | closed | `E205` |
| `crypto-primitives/K16` | the law gate: the field axioms, bijectivity and the representation round trip, run exhaustively at the smallest member of each family ⚑ **RESCOPED 2026-09-30 onto rungs 0, 1 and 2 of requirement 3's ladder.** χ's weight tables, θ's kernel and branch number, π's cycle, the cycle structure and degree statements of Keccak-f[25], the Matryoshka embedding at f[50] and f[100] and ι's break of it. **It waited on `T7`**, `.planning/CRYPTO-TRANSLATION.md:588`, for whether f[25], f[50] and f[100] are real modules or test-only instances, and the author has not ruled it. Whether rung 1's pass over 2^25 states is affordable in emitted code is unmeasured and is this row's design stage to measure ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`.** The laws run with each anchor in play as the module under test, Keccak-f[800] and f[1600]: rung 0's step laws at `w = 32` and `w = 64`, and rung 2's embedding with the anchor checked against the smaller member. f[25], f[50] and f[100] are references only, and only if `T7` admits them. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The module under test is Keccak-f[1600] alone: rung 0's step laws at `w = 64`, and rung 2's embedding with f[1600] checked against the smaller member. `w = 32` and f[800] are set aside, and the smaller members were `records/author-calls.md:661`'s, where `T7` is registered. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:661`.** No small member exists. The law gate runs at Keccak-f[1600] alone: checks 2 to 6 and 8 of §The gate at Keccak-f[1600], with bijectivity shown per step and by the round trip on samples (check 7), and by no check over every state. The Matryoshka embedding, f[25]'s cycle and degree statements and the pass over 2^25 states leave the row, and with them the cost its design was to measure.  ⚑ **CLOSED 2026-10-04 by its design and DESIGN audit (`docs/arcs/parts/crypto-primitives-K16.md`, PASS).** Checks 2 to 8 sit in E205's audited SPEC with their mutants (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`), so no element is left to mint. χ's weight tables and θ's branch number sit in no check, and whether they are owed is put to the author ⚑ **2026-10-04, CP-34.** The title's *"run exhaustively at the smallest member of each family"* lapses under `records/author-calls.md:661`: the law gate runs at Keccak-f[1600] alone, with bijectivity shown per step and on samples, and LIM-24 records the whole-state check no width admits | assurance | tool | new | 3 | closed | `E205` |
| `crypto-primitives/K17` | the user-naming refusal: the crypto modules carry no identity, principal or permission type, and something checks it ⚑ **BUILT 2026-10-08 (E219, `f139445`, `5d343d0`, `0713353`).** `lib/evidence/blob-owner.chiral` is the shared reader: extents, owners over the whole blob, references with binders skipped. `K33` may import it. `lib/evidence/user-refusal.chiral` is the rule: the allowed set, the port list, the word list over segments split at `-`, `_` and the case boundary, and the census. Phase 44 is `tools/test/user-refusal.sh`, judged by `prog/gate-user-refusal.chiral` with 27 rows. Over 147 live roots there are 0 refusals, and 10 of the blobs carry a crypto extent. G1 to G7, W1, W2 and A1 to A3 each read as written, and MU1 to MU10 are each killed on a pinned red set. Owed: E215's port and `key-custody/KC17`'s key enter the lists by edit; LIM-28 (a neutral local holder) has no owner | representation | law | new | 6 | built | `E219` |
| `crypto-primitives/K18` | the randomness discipline: what consumes entropy, why a source is linear, and where deterministic derivation replaces a draw so `native-protocol/N2`'s crossing is spent once per identity ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §11.** The entropy row names three consumers and this row named none of them: keys, nonces, and cover selection. Cover selection draws every slot under §9's cadence, busy or idle, so the draw rate is a standing cost rather than a function of traffic. ⚑ **2026-10-04, E215's design and audit.** Cover selection draws nothing: under the fixed cadence what fills a slot is a total function of schedule and queue, and a nonce is a counter (`K30`), so on a steady link the draw rate is zero. ⚑ **2026-11-18, the author, in session (5ac3cc62), verbatim:** *"Why isnt randomization just based on some stupidly long digest based around random portions of a drive being hashed, varied based on storage groups and files in them that chirality means to do for full os which should be documented (with the actual randomization and hashing layers obv)"*. Owed by this row: one document of the randomness stack as layers, from the physical noise sources (CPU jitter, interrupt timing, a silicon TRNG on chirality raw hardware) through conditioning (a hash over raw noise, NIST SP 800-90B) and the seeded generator (SP 800-90A/C, a ChaCha20 DRBG) to each consumer, with what each layer is credited. The session's reading, corrected the same day after the author restated the idea as unpredictable arrangements of parts of the storage: this is the big-key, or bounded-retrieval, model (Bellare, Kane and Rogaway, CRYPTO 2016; Dziembowski, TCC 2006; unpinned, owed to a `research` run). A large secret region filled once from physical noise is read at positions chosen per use and the reads hashed into a key or a seed, so an attacker who has stolen part of the region still cannot predict the output, and taking it all is slow and visible. Its two conditions: the region's bytes are secret and random (public OS and program files add nothing, since an attacker computes over them as well), and fresh draws still enter from physical noise, with the big-key read as the combiner's second input, so the output holds while either input holds. `key-custody/KC96` holds the custody half. ⚑ **Later the same day, the author, verbatim:** *"Back to big key, how performant? we need randomness beforehand as well to deal with the routing and then loop the big key onto that again. And i dont think the seed has to be random and meaningless bites remember that this is a small part of a large system. And i think it should be a randomness primitive optimized enough to just be the under the hood"* So this row's primitive is the one draw every consumer uses, fast enough to sit under everything: noise and conditioning feed a seeded generator on the hot path, the big key (`KC96`) reseeds it on a schedule and on every event that could duplicate state (a fork, a VM snapshot restored), and its routing loops as `KC96` states. The full OS's storage groups have no tracked definition under that name; the document states which storage state enters the pool once that layout is written. ⚑ **2026-11-22, `K18` revisited (CP-84), AMEND.** The sentence from "So this row's primitive" on is a session's and quotes no author; the author's words put no generator in the drawing program. The design's Axis 1 holds: the generator sits below the cap on both rungs, the host kernel at rung 1 and chirality's OS at rung 2. The stack is six layers in the design's §7; this row owns the cap's crossing and the derivation, and the stack document is a bank. Whether a per-use position draws or derives is `records/author-calls.md:829`. | representation | law | new | 4 | specced | `E215` |
| `crypto-primitives/K19` | the AEAD over the machine: a Farfalle or duplex mode at the keyed round count, which is the bulk path and the largest throughput lever in the stack ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628`.** Batching under a duplex: many small items absorbed in one duplex session under one nonce, one tag for the batch, each item's boundary and the batch's count in the domain separator (`K23`). **Saves** each item's initialization and finalization, `unmeasured` and uncounted (agent-tier ground, `.planning/CRYPTO-OPTIMIZATION.md:216`; no `docs/` or `records/` row states it). **Costs** the whole batch when one item is bad, and locating that item takes an intermediate tag per item, at its bytes on the wire, or a tree (`K6`). **Security condition:** one nonce per batch (`K30`); the boundaries absorbed, so a batch cannot be re-split into another valid one; and an item acted on before the batch's tag verifies is authenticated only as far as its own intermediate tag. Research owed: `KO7`. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:639`.** The construction is settled: the 12-round duplex as published, Keyak's arrangement, is the stack's one keyed mode and carries sealing, tags, keystream and key wraps, and the masked window takes its keystream from it keyed per segment. Its margin is 3 rounds: the deepest keyed attack reaches 9 of 12, Lake Keyak at 2^137 and the full-state keyed duplex at 2^90 (`records/findings.md:1423`, `:1428`). The speed path is several streams sealed at once, where 12 rounds costs what 6-round Farfalle costs, 1.63 against 1.50 cycles per byte on AVX2 at four streams and 0.82 against 0.92 on AVX-512 at eight (FARFSWPERF:314-316 for Kravatte-SANE, `records/findings.md:2979`; FARFSWPERF:374-382 for the two Keyak figures). Those streams are independent states in SIMD lanes, `K14`'s multi-stream form, and the batch above is items inside one session, a second lever. Farfalle is out and returns only as a profile's option on a measured serial need, under FD-75's limits: neither designer claim caps data per key or per input (`records/findings.md:2935`), the expansion class reads known output of one input with no chosen input (`:2910`), six rounds are a stated belief (`:3005`), and a return owes a round count per permutation as a type index, two budget counters and a floor on `pe` (`:3022-3024`). ⚑ **WIDENED 2026-10-04, CP-33.** Key commitment is a property this AEAD owes and the cell never named. `key-custody/KC14`'s lock rests on it: L6 has *"the seal itself commits to its key and binding"* and marks that unpinned (`records/author-calls.md:701` states L6's assumption and rules the commitment), and `key-custody/KC1` is the research run it waits on (`docs/arcs/key-custody-arc.md:282`, `:295`). The problem: a ciphertext and tag that open under two keys let whoever knows both hand two openers two plaintexts, and let a key-guessing attacker test many keys in one query, the partitioning oracle named and left unfetched at `records/findings.md:2808`. Candidates: the duplex tag as published, if Keyak's claim covers the key, which is `KG2`'s to pin; a commitment to the key and binding absorbed or carried beside the tag, `K60`'s check value, which assumes that value is no offline oracle; a published key-committing transform, from memory and unpinned. A key wrap, which `:639` puts on this mode, is one of its sites, and `K64` states the wrap chain that consumes it. Research owed: `KG2` ⚑ **AMENDED 2026-10-14 against `records/author-calls.md:725` and `:701`, both ruled 2026-10-06.** Lake Keyak alone is built, with the piston count Π one named constant at 1 in the Motorist layer, so Ocean or Lunar is a new constant and a new vector. The 1.63 and 0.82 above are Ocean and Lunar Keyak (FARFSWPERF:374-382), instances this tree does not build. Lake runs 3.82 and 2.80 for one stream (FARFSWPERF:362-364), and the multi-stream figure for independent Lake sessions is `K14`'s to measure before it is claimed. Lock and compartment seals carry a 32 B commitment H(label, key, nonce) through `E206`'s `derive` under `d-commit`; wire seals are unchanged. Intermediate tags: FD-127. The cell's agent-tier ground was re-cited the same day: `.planning/ENCRYPTION-MAP.md:317-320` to the FARFSWPERF lines, and `.planning/KEY-STALL-LOCK.md:15` to `records/author-calls.md:701`; `.planning/CRYPTO-OPTIMIZATION.md:216` stays, marked, since no human-tier row holds it | modes | primitive | new | 2, 8 | specced | `E244` |
| `crypto-primitives/K20` | zero allocation in the inner loop. `.planning/CRYPTO-TRANSLATION.md` §13 measures allocation as what sets the target floor, against `lib/memory/mem-linear.chiral`, `mem-region.chiral` and the `Alloc` interface | representation | law | new | 5 | designed | `unminted` |
| `crypto-primitives/K21` | materialization as the third memory dial beside `budget` and `access`: how much of a derivable structure is stored against recomputed, and whether the schedule is written or derived from the target  ⚑ **CLOSED 2026-10-04 by its design and DESIGN audit (`docs/arcs/parts/crypto-primitives-K21.md`, audited).** No materialization dial exists to stand beside (`lib/surface/parse.chiral:717-721` admits `linear` and `region` alone), and every derivable structure has an owning row: ι and ρ `K2`/`K24` under `records/author-calls.md:629`, the GF(256) tables refused (E220), the Lagrange cache `key-custody/KC83`, the keyed snapshot `K44`, the KEM matrix `K10`. Stored against recomputed is each owning row's choice, selected by `K13` over `K14`'s representations ⚑ **2026-10-14, CP-47.** The Lagrange cache this cell names under `key-custody/KC83` has no owner: KC83 is the factor set and holds no cache, and `K69`, rostered to hold the weights across joins, closed on a measurement (holding them saves 4 to 14 percent of a ceremony join, no budget reaching it). The join's weights stay computed once per join inside E220. | representation | decision | new | 5 | closed | `—` |
| `crypto-primitives/K22` | the regime split: a public mark is unkeyed and one length, a private or group mark is keyed and shorter, and whether they are one type or two ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §4.** §4 prices unreadable and unreachable separately and says most private things want the first: a sealed value rides the **open** infrastructure as opaque bytes at nearly free, on the same path as any public value. That requires the sealed value to be addressed by a mark a stranger can verify, which a keyed mark is not, so the regime split has to say which mark addresses a sealed value. `R24` in §15 is the open fork and this row waits on it. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:638`.** The split is first between two carriers. A name is keyed and 16 bytes inside a domain and 24 bytes at the stranger seam, and the 64-byte commitment, `K50`, is held once per published value. They are two types, and a function that needs a publisher bound to one content takes the commitment. What stays here is which name a sealed value riding the open infrastructure carries, the seam's 24 bytes or the domain's keyed 16, and that still waits on `R24`. | modes | decision | new | 2 | designed | `unminted` |
| `crypto-primitives/K23` | the domain separator: its encoding, whether the configuration rides in it, and the extension point the layer above needs ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §6, §7 and §10.** The consumers that size the extension point are now named: §10's envelope slices, one key derivation each and their count open as `R12`; §6's per-pairing link secret against its per-ceremony route key; and the tree's leaf against internal separation that `K29` rests on. | modes | law | new | 2, 8 | specced | `E207` |
| `crypto-primitives/K24` | the vector tier: the published constants as declared data rather than 403 lines of shell, which is `.planning/CRYPTO-MODEL.md` `C7` ⚑ **RESCOPED 2026-09-30 onto rung 3 of requirement 3's ladder, and onto every rung's published numbers.** It declares the four XKCP intermediate-value files, `KECCAKIV200` to `KECCAKIV1600`, as data: round constants, ρ offsets and the 840 per-step state dumps. It also holds each rung's published numbers as declared rows, each carrying its `PIN:LINE`, so a gate cites a number from one place. XKCP publishes no such file at `b = 25`, `50` or `100`, FD-54 section 7 ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628` and `:118`.** Every constant `K2` computes at build is checked against its declared vector wherever one is published, so the derivation is the source and the vector its check, which holds under every option of `.planning/CRYPTO-OPTIMIZATION.md` Q1 at `:367-386`, unruled. **Saves** nothing at run time, and it is what lets a derived constant ship. **Costs** one comparison per constant at build. **Security condition:** a derived constant that disagrees with its vector fails the build. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`.** The declared vectors are the anchors': `KECCAKIV800` and `KECCAKIV1600`, 460 dumps, and each rung's numbers at `b = 800` and `1600`. `KECCAKIV200` and `KECCAKIV400` stay declared only if `T7` keeps their widths as instruments. The ladder cites no published vector for the permutation at 12 rounds or for the duplex, and both are owed here, pinned, before `K19` is gated. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The declared vectors are `KECCAKIV1600` alone, 240 dumps, and each rung's numbers at `b = 1600`. `KECCAKIV800` is set aside with its width, and `KECCAKIV200` and `KECCAKIV400` were `records/author-calls.md:661`'s. ⚑ **2026-10-03, against `records/author-calls.md:661`.** The small members do not exist, and no row reads `KECCAKIV200`, `KECCAKIV400` or `KECCAKIV800`; the pins stay. The declared vectors are `KECCAKIV1600`'s 24 round constants, 25 ρ offsets and 240 dumps (checks 1, 4 and 5 of §The gate at Keccak-f[1600]), and the 12-round vectors check 10 names. A published vector for the duplex at 12 rounds stays owed here, pinned, before `K19` is gated. ⚑ **WIDENED 2026-10-04, CP-32.** The 403 lines of shell `C7` named are `tools/test/crypto.sh`, which gates the built pair on RFC 8439's vectors, and the row declared only Keccak's. RFC 8439's vectors for ChaCha20, Poly1305 and the AEAD are declared data here too, each carrying its `RFC8439:LINE`, for `K56`, `K57` and `K58`. ⚑ **2026-10-04, CP-34.** The duplex vector this cell keeps owed is pinned: FD-86 (`records/findings.md:3444`), one Lake Keyak known-answer vector. Running it is `K19`'s gate, and whether it counts waits on CW13 (`docs/arcs/parts/crypto-primitives-K24.md:99-101`). ⚑ **2026-10-14, minted as E248 (CP-46, its DESIGN re-audit PASS):** one `pair` element, the SHA-256 test instrument on `Bits 32` in `lib/evidence/` and the pin reader that consumes it (`records/author-calls.md:700`, `:734`; `docs/decisions/decision-pin-digest.md`, `docs/decisions/decision-instrument-word-width.md`), built after E245 and E247. | assurance | tool | pair | 3 | specced | `E248` |
| `crypto-primitives/K25` | the lattice arithmetic a KEM needs: `Z_q` at its moduli, modular reduction, the NTT and its inverse, and rejection sampling. `native-protocol/N6` predates the post-quantum target and says field arithmetic generically ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:627` and its refinement.** The refinement keeps the lattice in the tree for pairing by a human secret, repositioned from cold contact, so this row serves `K12`'s PAKE first, through the KEM that PAKE is built over, and the cold-contact KEM second. It stays a solve row, and `KS5` pins the construction and with it the moduli. Research owed: `KS5`. | asymmetric | primitive | new | 2 | open | `unminted` |
| `crypto-primitives/K26` | the wide-block payload cipher: a length-preserving strong pseudorandom permutation over the whole payload, so every payload bit changes and any modification invalidates all of it. `.planning/REACH-MODEL.md` §9 names it as one of the four mechanisms bitwise unlinkability needs, and it is not an AEAD: a 16 B tag beside a 12 B nonce expands what §9's fixed payload size forbids ⚑ **2026-10-03, against `records/author-calls.md:639`.** The construction is open. The wide-block instance the session priced, Kravatte-WBC at 2.17 and 1.28 cycles per byte (`.planning/ENCRYPTION-MAP.md:341`), is Farfalle's wide-block mode (`FARFALLE:566`) over Kravatte, and Farfalle is out unless a measured serial path needs it. Candidates, each from memory and unpinned: a Feistel network over the payload whose round function is the 12-round duplex, a strong pseudorandom permutation at four rounds under Luby and Rackoff's theorem if the round function is a PRF; a deck-based wide-block mode, such as Gunsing, Daemen and Mennink's Double-Decker, over a deck function built from the duplex; or Farfalle-WBC returned as the hop's profile option, whose measured need would be the per-hop peel and which brings FD-75's carriers with it. No solve is assumed. Research owed: `KM1`. | modes | primitive | new | 2, 7 | designed | `unminted` |
| `crypto-primitives/K27` | the output length as a security parameter: what a truncated tag, a shortened digest and an expanded seed each buy and cost, with the refusal below a declared floor. `.planning/REACH-MODEL.md` §12 offers three, an 8 B per-hop MAC at a stated cost in forgery resistance, a 24 B digest at 96-bit collision resistance instead of 128, and 16 B of per-hop key material where the hop expands a seed, and this arc priced none of them ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:637` and `:638`.** A tag is 8 bytes only where an attacker who gathers pieces over time can assemble nothing meaningful from them, and 16 bytes for anything that breaks that: a profile guarantee per kind of site, changed by legitimate means and carried in the type so a thing tagged at 8 cannot pass where 16 is required (`:616`). A short tag is always the keyed permutation's, whose forgery odds do not fall as pairs are gathered, and `:637` bars a shortened polynomial tag. A name is 16 bytes keyed in a domain and 24 at the seam, and collision is the 64-byte commitment's, `K50`, so §12's 24 B digest is the seam name and its 2^96 a collision on the name alone. The session's per-site application at `:637` stands for the author to veto. | modes | law | new | 2, 7 | specced | `E212` |
| `crypto-primitives/K28` | the `alg` field: which digest a mark names, as a closed sum the verifier reads, so the digest can change without invalidating every mark ever written. `.planning/REACH-MODEL.md` §3 puts it first in the record. What an arm costs, what a build that does not hold an arm does, and whether this is the same dispatch `.planning/CRYPTO-TRANSLATION.md` `T8` asks about for representations ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:637` to `:639`.** The closed sum names one construction per carrier: the keyed name and the seam name under `K5`, the commitment under `K50`, each its own type (`:638`), and every tag the keyed permutation's (`:637`). A second arm is a migration over time, the field's stated purpose; a second keyed arm live at once is a profile's Farfalle option, which `:639` admits only on a measured need. | modes | decision | new | 2 | designed | `unminted` |
| `crypto-primitives/K29` | the inclusion proof: the sibling path a `give` carries for one parcel of a `chunked n` mark, its encoding, its verification against the root alone, and the leaf against internal separation that makes a forged path unconstructible. `.planning/REACH-MODEL.md` §12 prices it at one hash plus log(n) siblings riding the give ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628`.** The verified-subtree cache: an internal node verified against the root is tagged under `K45`'s law, the root's mark standing as the object's identity, so a later parcel under it verifies its path only up to that node. **Saves** per later parcel the hashes between the cached node and the root, estimated at `.planning/CRYPTO-OPTIMIZATION.md:215` and `unmeasured`. **Costs** one tag per cached node, held against requirement 5's floor. **Security condition:** the node is verified against the root before it is tagged, and its entry dies with that root's mark. A give shortened to the cached node needs the ask to name it, which tells the holder what the asker has already verified. | tree | primitive | new | 2, 3 | designed | `unminted` |
| `crypto-primitives/K30` | the nonce discipline the keyed modes demand: whether the mode is misuse-resistant or an unrepeatable counter is structurally enforced, what a repeat costs, and where the counter lives. `.planning/REACH-MODEL.md` §16 raises nonce management across slices and under a long-lived key, and §9's cadence emits every slot busy or idle, so the nonce space is spent at a standing rate ⚑ **WIDENED 2026-10-04, CP-32.** The built AEAD is a site. RFC8439:996-999 makes its 96-bit nonce unique under one key and never random, and today its seal takes the nonce from its caller (`lib/crypto/poly1305.chiral:213`), Shape A of the design. The design's site table (`docs/arcs/parts/crypto-primitives-K30.md:264-269`) holds no row for it, and its question 1 reads the mode as the duplex alone (`:286`), so the design owes the site; `K58` consumes the token ⚑ *2026-11-22: `audited` (`docs/arcs/parts/crypto-primitives-K30.md:553`) and minted as `E414`. The drift this note names is closed: the design's site table holds the parcel payload sealed end to end under ChaCha20-Poly1305 (`docs/arcs/parts/crypto-primitives-K30.md:464-466`), question 1 reads both modes (`docs/arcs/parts/crypto-primitives-K30.md:286`), and the design audit passed both (`docs/arcs/parts/crypto-primitives-K30.md` §8).* | modes | law | new | 2, 4 | specced | `E414` |
| `crypto-primitives/K31` | the grant: whether a bearer capability suffices or a membership proof is owed, and what a post-quantum anonymous credential would cost. `.planning/REACH-MODEL.md` §4 requires permission proved without identity, which is what keeps anonymity across the gate, and `.planning/CRYPTO-MODEL.md` §2's twelve layers hold no credential layer at all. `R1` and `R24` in §15 are the open forks and this row waits on them ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:627`, its refinement, and `:620`.** A capability is the yes from a typed key match and names no holder, `:620`, so the problem is a key match proved across the wire without revealing the key. The refinement rounds it out in full: anonymity against the issuer is among its obligations, the issuer apart from the verifier is covered, and no residue is left. Candidates, each owing research: linkable MAC tokens, symmetric, `K19`'s duplex MAC (moved from `K4` by `records/author-calls.md:639`) under `K36`'s index, which assume the verifier issued the grant and let it link presentations; hash-based zero-knowledge membership proofs, post-quantum on the hash alone and heavy; and lattice anonymous credentials. The last two are from memory and unpinned, and both assume the verifier holds the issuer's key or the set's root bound to it, `K42`. Under every candidate a stolen key still matches, which `:620` leaves to the other axes, and requirement 6 bounds them all: no holder, principal or permission type enters a module. Research owed: `KS6`. | asymmetric | decision | new | 1, 6 | open | `unminted` |
| `crypto-primitives/K32` | the header's asymmetric element: whether the selected KEM re-randomises, what Outfox's dropped second exchange requires of it, and what the isogeny option costs. `.planning/REACH-MODEL.md` §11 prices this as the wall and §12 as the difference between a ~304 B and a ~1360 B header. `R11` in §15 is the open fork and this row waits on it ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:627` and its refinement.** The problem is a key each relay on a route shares with the sender, carried so that no relay links two hops. Paired relays give *"symmetric hop keys and no KEM on any route"*, which assumes the sender shares a key with each relay directly or through `K40` and `K41`, and the refinement reads the relay question toward them. Open stranger relays are the alternative `KS1` tests: they assume nothing shared and need a public-key element per hop, re-randomisable like Sphinx's group element or one KEM ciphertext per hop at the header cost this row prices. This row is live only if that alternative holds, `K43`. Research owed: `KS1`. | asymmetric | decision | new | 1, 7 | open | `unminted` |
| `crypto-primitives/K33` | the position declaration and the forwarding-path refusal: each module states one of `.planning/REACH-MODEL.md` §11's five position classes, and something shows the per-hop and per-parcel entry points reaching no public-key call. The same shape as `K17`, for requirement 7 instead of 6 | representation | law | new | 7 | designed | `unminted` |
| `crypto-primitives/K34` | the memory-hard derivation: a key from a human-chosen secret at a deliberate memory and time cost, the cost parameters declared, and the refusal for a target that cannot pay them. `.planning/RUNG2-MICROVM-MAP.md:284-287` puts hash, signature and KDF on the critical path from install onward and names Argon2 and scrypt for the KDF, which is the password-hashing job and **not** the key-expansion job `K4` configures the sponge for: `.planning/REACH-MODEL.md:520` prices its KDF at *"per-layer and per-parcel keys from a link secret"*, 32 B out, riding whichever hash is chosen. One word, two primitives, and this arc held only the second. `.planning/RUNG2-SECURITY-MODEL.md:112` adds the property the construction has to carry: a static passphrase reaching the same bundle every time is what leaves T2 unenforceable, so the derivation is salted and session-scoped rather than a pure function of the secret. ⚑ **This row collides with requirement 5 and with `K20`.** A memory-hard function's whole mechanism is a large deliberate allocation, so "no allocation in an inner loop" cannot mean here what it means elsewhere and the declared budget is the only thing it can be measured against. Its position is the off-path case requirement 7 now names ⚑ **WIDENED 2026-10-04, CP-33.** Its first named consumer is `key-custody/KC31`'s factor answer, `o_i = F_i(r)` (`.planning/KEY-STALL-CONTENTS.md:76`), where the factor is a password: the challenge `r` is the salt, fresh at every open (`:79`), which is the salted, session-scoped property `.planning/RUNG2-SECURITY-MODEL.md:112` asks, and `key-custody/KC42` waits on this row (`docs/arcs/key-custody-arc.md:323`). The cost per guess is `K60`'s first candidate. **No construction is adopted**, so no row is owed for an inner primitive. If the row adopts Argon2 it imports BLAKE2b, and scrypt imports Salsa20/8 and PBKDF2-HMAC-SHA256, each a second machine against `records/author-calls.md:639`'s one permutation and owed a row then; BLAKE2s is closed to the machine's own hash (`records/author-calls.md:79`). A memory-hard construction generic over its hash, such as Balloon hashing (Boneh, Corrigan-Gibbs and Schechter, 2016, from memory and unpinned), runs over the sponge and imports nothing. Research owed: `KG3` | modes | law | new | 1, 5, 7, 8 | designed | `unminted` |
| `crypto-primitives/K35` | the derivation hierarchy: keys descend from one seed so that a child reveals nothing about a sibling or a parent, which is what makes `.planning/RUNG2-MICROVM-MAP.md:263`'s per-stage independent keys multiply across boot stages instead of adding. `.planning/CRYPTO-TRANSLATION.md:569` names it one of four things that must hold now for the deferred layer above to land without rework, and no row carried it. The boundary against two rows that neighbour it: `K18` says a deterministic derivation replaces an entropy draw, `K23` says how a domain is encoded, and neither states the independence property or the shape of the tree ⚑ **WIDENED 2026-10-04, CP-33.** Two consumers the trigger names: `ownership-and-trust/O14`, every per-datum key derived on demand from one master secret held in registers (`docs/arcs/ownership-and-trust-arc.md:67`; `docs/definitions/secure-datum-model.md:61-71`), and `key-custody/KC86`'s key chain, where each compartment key is wrapped by its parent (`docs/arcs/key-custody-arc.md:612`). A derived child rotates with its parent and a wrapped one survives the parent's rotation by a rewrap, so which compartment keys descend here and which are wrapped by `K19` in `K64`'s chain is the consumer's choice, and this row holds the derived ones | representation | law | new | 4, 6, 8 | specced | `E216` |
| `crypto-primitives/K36` | the key-and-context index: a keyed module's ciphertext, tag or derived key is a datum indexed by erased key and domain terms, so decryption under the wrong key or in the wrong context does not construct, and something shows every keyed module carries it. The same shape as `K17` for requirement 6 and `K33` for requirement 7, and the law and its check are one row here as they are there. `.planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md:371-375` applies its §3 witness move to ciphertext and calls key confusion and cross-context decryption *"most of the real CVEs"*. Two things this row settles before any design. **The index equates terms, not bytes**: two live keys bound through one variable are one key to the checker, so the refusal is over provenance and the row states that rather than inheriting the document's phrasing. **The carrier is new work**: `lib/` holds `(0 _ (type 0))` and `(0 _ I64)` and no erased binder over a data term anywhere, so `(Pool n)` at `lib/memory/mem-linear.chiral:15` is a precedent for the shape and not for the content. It carries the dependency `.planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md:375` names, §3.3's rule that an erased position must be effect-free or 0 is not erasure, which is `E12`'s effect membrane and not this arc's to enforce ⚑ **2026-10-04, against GAP-29 (CP-29).** The checker accepts an index over a data term and refuses a mismatch at it, and a def generic over it lowers; what is new work is lowering at a concrete index or at a constructor over an erased variable, and its first use in `lib/` ⚑ **WIDENED 2026-10-04, CP-32.** The built AEAD and its two parts are keyed modules under this index: the AEAD's ciphertext and tag, ChaCha20's keystream, Poly1305's tag under its one-time key, and a Shamir share under the split it came from. `K55` to `K59` consume it | representation | law | new | 8 | specced | `E214` |
| `crypto-primitives/K37` | the trail-search tool, rung 4 of requirement 3's ladder: a tree search over the family's own round that proves minimum differential and linear trail weight per round count, calibrated on the published bounds the ladder cites before it is pointed at any own configuration. Canonicity by `z`-translation carries over from the Keccak method, and FD-60 section 2 reads it as surviving at one plane. **It must work at `planes = 1`**, where θ's column parity kernel is empty and the Keccak and Xoodoo programs' two-round generation has no object, FD-60 section 2, so its generation phase is new work, and FD-60 names El Hirch et al.'s Ascon tool as the nearest published model. Calibration on Xoodoo and Ascon-p needs their rounds in the tree and waits on `C2`. KeccakTools and XooTools declare no licence, FD-60 section 4, so their source is read only under `docs/decisions/decision-inspiration-policy.md`. The published run costs are FD-60 section 5's and this tool's cost is unmeasured ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`.** Rung 5 no longer holds `planes = 1`, so the tool need not work there, and the generation phase over an empty column parity kernel is no longer owed. It is calibrated as written, then pointed at the anchors' rounds, Keccak-f[800] and f[1600], at 12 rounds and at the full count, and at each arrangement rung 5 holds. ⚑ **2026-10-03, against `records/author-calls.md:78`.** Pointed at Keccak-f[1600]'s round alone, at 12 rounds and at 24; f[800] is set aside. Its calibration ran at widths below 1600, which `records/author-calls.md:661` rules out. ⚑ **HELD 2026-10-03 against `records/author-calls.md:661`.** No width below 1600 exists to calibrate at, and the published permutation is adopted unchanged (`records/author-calls.md:621`, `:78`), so the tool has no own arrangement to point at. The session's reading at `:661`, for the author to veto, holds the row until an own arrangement is proposed. Such an arrangement owes its own evidence (`:621`), which brings the row back. On return it calibrates at `b = 1600`, where the published minimum differential trail weight is 8 at two rounds, KECCAKTRAILS:120 "2 8 [BDPV11] 8 [BDPV11] 8 [BDPV11] 8 [BDPV11]", and 32 at three, KECCAKTRAILS:121 "3 20 [BDPV11] 24 [this work] 32 [this work] 32 [DV12]", read at the `b = 1600` column of KECCAKTRAILS:119 "rounds b= 200 b= 400 b= 800 b= 1600". The reading's claim of no calibration target holds at the small widths alone. | assurance | tool | new | 3 | open | `unminted` |
| `crypto-primitives/K38` | the mutant set requirement 3's ladder names: for each check at each rung, the mutant it must convict, built from the same step primitives and run through the check, which must go red. A mutant no check at its rung convicts is a finding against the rung. The ladder's table names the first set, and rung 2 already holds two published checks miss, θ's second column read at `z` and a changed ρ offset ⚑ **2026-10-03, against `records/author-calls.md:661`.** The mutant set is the last column of §The gate at Keccak-f[1600], one or more per check, all at `w = 64`. Rung 2 is withdrawn, and its two mutants are convicted there by θ's and ρ's unit-state checks.  ⚑ **CLOSED 2026-10-04 by its design and DESIGN audit (`docs/arcs/parts/crypto-primitives-K38.md`, audited).** Every named mutant of checks 1 to 8 and 10 sits in E205's audited SPEC (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:226-237`); check 9's two named mutants are on representations, `K14`'s and `K51`'s, run through `K15`'s slot. The survivor rule (`:1003-1004`) is owed a guard in E205's gate, carried by the E205 SPEC revisit ⚑ **2026-10-14, CP-44, against CP-38.** This cell ran check 9's two representation mutants through `K15`'s slot, as a live differential. `K15` closed into E205 (CP-38) and no bit-indexed form is built (`records/author-calls.md:702`); a representation's admission is `K14`'s own rows, so the two mutants go red there | assurance | tool | new | 3 | closed | `E205` |
| `crypto-primitives/K39` | the family's own configurations at toy size, rung 5 of requirement 3's ladder, starting at `planes = 1`: the evidence FD-60 section 6 reads from practice computed here, meaning trail bounds to the round count used from `K37`, a degree table and an invariant-subspace check of the linear layer with its constants from `K16`'s instruments, and a clustering argument. No published number exists for it, FD-59 section 5. Third-party analysis stays owed, since no computation of this tree's own replaces it. **It waits on `C2`**, the row in [[records/author-calls]] beginning "Which instances the permutation family starts with", and on `K37` reaching rung 4 green ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`.** Off `planes = 1` and onto the arrangements of published steps at an anchor: a round count, the capacity, the key and tag lengths, the schedule of calls, batching across streams and the precomputed keyed state. Each owes its own evidence, since only a step's own properties transfer and every derived design surveyed re-derived its trail bounds (FD-58). The two `:639` arrangements, the 12-round duplex as Keyak and 24 rounds as f[1600]'s full count, carry their published records (FD-54); every other one carries the evidence this row computes. It waits on `:78` for the anchor and on `K37` at rung 4. ⚑ **2026-10-03, against `records/author-calls.md:78`.** `:78` is ruled: the anchor is Keccak-f[1600], and the row waits on `K37` at rung 4 alone. ⚑ **2026-10-03, against `records/author-calls.md:661`.** `K37` is held, and no small member supplies a toy size. The row holds the two `:639` arrangements on their published records, and every other arrangement holds until one is proposed, which brings `K37` back. | assurance | law | new | 2, 3 | open | `unminted` |

### Coverage

Every requirement is named by at least one row: 1 by `K1`, `K3`, `K7`, `K8`,
`K9`, `K10`, `K11`, `K12`, `K31`, `K32` and `K34`; 2 by `K1`, `K2`, `K4`, `K5`,
`K6`, `K19`, `K22`, `K23`, `K25`, `K26`, `K27`, `K28`, `K29`, `K30` and `K39`;
3 by `K14`, `K15`, `K16`, `K24`, `K29`, `K37`, `K38` and `K39`; 4 by `K18`, `K30` and `K35`; 5 by `K13`,
`K20`, `K21` and `K34`; 6 by `K17`, `K31` and `K35`; 7 by `K26`, `K27`, `K32`,
`K33` and `K34`; 8 by `K19`, `K23`, `K34`, `K35` and `K36`.

Every row names at least one requirement. Every `origin` is `new`, and §3
defends it: the permutation, the sponge, the tree, the PQ pair, the combiner and
the PAKE have no module in `lib/`, and the representation, randomness and
assurance machinery has no home anywhere. The two built modules
`lib/crypto/chacha.chiral` and `lib/crypto/poly1305.chiral` belong to
`native-protocol/N1` and no row here claims them. ⚑ **2026-10-03, against `records/author-calls.md:639`.** The session's reading, for the author to rule: one permutation and one keyed mode leave ChaCha20 and Poly1305 outside the stack, since the 12-round duplex carries every seal and tag. That answers `.planning/CRYPTO-MODEL.md` `C10` (`:516`) yes and settles `C1` (`:507`) the same way for `N1`'s two built and gated slices. Both rows still list the question open, and their close is clerical and outside this file. ⚑ **Ruled 2026-10-03, `records/author-calls.md:80`.** The author: *"first we are going with poly for quite a bit"*. The two built slices stay and are used for a long first stretch, so the session's reading in this paragraph lapses: `C1` and `C10` are answered, nothing retires, and the one machine stays what this roster builds. ⚑ **2026-10-04, against the author's direction and correction of that day, record `records/crypto-primitives.md` CP-32.** The paragraph handed the pair to `native-protocol/N1` and no row here held them, and the ⚑ for `:80` lapsed the retirement reading without re-homing them. The author's direction, in session, of this arc's coverage: *"we're trying to cover all primitives for crypto security full round"*. Of Poly1305 and ChaCha20 against the 12-round duplex: *"they solve different issues"*. The pair are their own primitives for their own problems. Poly1305 is a one-time MAC whose forgery bound rests on no computational assumption once its key is uniform and used once (RFC8439:757-759, `:771-772`; `.planning/CRYPTO-MODEL.md:48`). ChaCha20 is a stream cipher on an ARX assumption that shares nothing with Keccak (RFC8439:1442-1447). The duplex tag is computational, its term S/2^τ holding under an ideal Keccak-p[1600, 12] (FD-95, `records/findings.md:3629`). `N1` built both and keeps the build. `K55` to `K59`, appended at the end of this file, hold the one-time key, Poly1305, ChaCha20, their AEAD and Shamir to this arc's requirements.

⚑ **Eight rows were added after the first coverage run, and the omission is
worth recording.** `K18` through `K25` were found by walking
`.planning/CRYPTO-TRANSLATION.md` against the roster, which the first pass never
did: it built from `.planning/CRYPTO-MODEL.md` §2's `unscoped` column alone.
Randomness, the bulk AEAD path, allocation, materialization, the regime split,
the domain separator, the vector tier and the lattice arithmetic all had zero
mentions. Working from one source and treating it as the whole object is the
failure this tree keeps finding.

⚑ **It happened a second time, and the count is the same.** `K26` through `K33`
and requirement 7 were added 2026-09-21 by walking `.planning/REACH-MODEL.md`
end to end against this roster, the sweep the Resume state below had flagged as
owed and unrun. Eight rows again. The wide-block cipher §9 names, the three
truncation levers §12 prices, the mark's `alg` field §3 puts first, the
inclusion proof §12 budgets at log(n) siblings, the nonce discipline §16 raises,
the grant §4 requires, the header's asymmetric element §11 calls the wall, and
the position axis `.planning/CRYPTO-MODEL.md` §15 had already named
`.planning/REACH-MODEL.md` §11 the authority for. Eight of the twenty-five rows
that already existed were amended in place against the same walk. **Three
sources was the count, and the arc read two.**

⚑ **A third walk, and the count broke.** `K34` and `K35` were added 2026-09-22
by walking `.planning/RUNG2-MICROVM-MAP.md` §5.6 and
`.planning/RUNG2-SECURITY-MODEL.md` §3 and §6 against this roster, the first two
of the three walks [[records/crypto-primitives]] `CP-02` left owed. **Two rows,
not eight**, and the drop is the finding: both documents write from the
consumer's side, and a census that reads a document as owning rows is not a
census that predicts how many. The one genuinely new primitive class is the
memory-hard derivation, `K34`. Everything else those sections name was already
here under a different name, was already homed in another arc, or is a consumer
this arc does not own. **Five sources is the count now, and the arc has read
five.** §5.6's Shamir-split anchor and its robust-shared manifest are
`native-protocol/N6` to `N8`; its register-anchored MAC and its whole tier 2 are
rung-2 hardware, which `docs/decisions/decision-deployment-custody.md:63-67`
puts behind metal; its reproducible-build consensus is determinism and not a
primitive ⚑ **2026-10-04, CP-33.** Determinism is what lets rebuilds agree, and what they agree on is a digest a builder must be unable to collide, which is a primitive, `K65`; and §3's T1 and T2 tables are the capability layer, layer 3 in
`.planning/CRYPTO-TRANSLATION.md:541-546`.

⚑ **A fourth walk, and it cost one row and a requirement.**
`.planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md` §7 was read against this roster on
2026-09-22, the last of the three `OWNS-ROWS` walks
[[records/crypto-primitives]] `CP-02` ordered. `K36` and requirement 8 are what
it cost, and four `req` cells moved: `K19` from 2 to 2, 8; `K23` from 2 to 2, 8;
`K34` from 1, 5, 7 to 1, 5, 7, 8; `K35` from 4, 6 to 4, 6, 8. No `what` cell
moved, nothing was renumbered, no element minted. **Six sources is the count now
and the arc has read six.** ⚑ **The requirement reaches wider than the four
cells that cite it.** Twelve rows produce a keyed output and requirement 8
constrains every one: `K4`'s MAC and KDF configurations, `K5` and `K22`'s keyed
mark, `K10`'s KEM output, `K11`'s combined secret, `K12`'s PAKE output, `K19`'s
AEAD, `K23`'s domain, `K26`'s wide-block cipher, `K27`'s truncated tag and
expanded seed, `K30`'s nonce as the other half of the context, `K34`'s
passphrase-derived key and `K35`'s child keys. The four that cite it are the
four whose own decision the index changes; the requirement's own text is what
binds the rest, which is how requirement 7 already stands with five citing rows
against every primitive it names. ⚑ **The rest of §7 owes this arc nothing.**
`:368`'s nonce-uniqueness-as-quantity-1 is `K30`, and `CP-02` had already found
`.planning/FORMULA-RETHINK.md:20` answering it the same way, so two documents
now converge on a design call `K30` still makes. §7.1's inbound-verifies /
outbound-confines split is the membrane, `docs/definitions/open-edges.md` G4 and
edge 14. `:376`'s length and shape refinements are `E9`, built. `:377-379`'s
`E40` linear `Secret` and `E38` `clear-window <= N` are layer 1 custody, already
seated in `.planning/RUNG-2-MAP.md` Cluster 2. §7.3's runtime-as-a-profile is
`decision-profiles` and `spawn`. Not one of them is a primitive.

⚑ **The tier-1 set splits along the post-quantum line and only one half was
missing.** `.planning/RUNG2-MICROVM-MAP.md:284-287` names hash, signature and
KDF. The **hash** is already here, as `K1` and `K2`'s permutation under `K3` and
`K4`'s sponge, with `K5` the mark it addresses with, `K27` its width and `K28`
its `alg` field; a digest is symmetric and
`.planning/CRYPTO-MODEL.md:47-49` records the symmetric half standing under
Grover. The **signature** named there is Ed25519, which
`.planning/CRYPTO-MODEL.md:46` records as *"dead"* under Shor, so the named
instance is unimportable and its class is already held by `K8`, `K9` and `K32`.
The **KDF** is where the word hid a second primitive, and `K34` is the row. A
reference class that is half symmetric survives a post-quantum re-scope by
halves, and this arc had covered the half that survives.

⚑ **`.planning/REACH-MODEL.md` §4 asks for a primitive class no crypto document
enumerates.** A `Grant` proves permission without proving identity, and
`.planning/CRYPTO-MODEL.md` §2's twelve layers run word, permutation, modes,
tree, AEAD, arithmetic, classical asymmetric, PQ asymmetric, combiner, PAKE,
entropy and constant time, with no credential layer among them. `K31` holds the
question and settles nothing.

⚑ **Requirement 3's ladder cost three rows and moved three.** Rungs 0 to 2 land
on `K16`, rung 3 on `K24`, and the agreement between two representations at
every rung on `K15`, each amended in place. No row held rung 4, the trail-search
tool FD-60 found missing, which is `K37`; nor rung 5, the family's own
configurations, which is `K39`; nor the mutant each check must convict, which is
`K38`. `K14`'s admission test is untouched: it decides which second encodings
exist, and the ladder only runs the ones it admits. No row was renumbered and
none deleted.

## Resume state

⚑ **2026-10-03: in the phase-1 baseline, by the author.** Crypto joins
enforcement, full lowering and tuned raw syntax as the baseline the views wait
on, and `RE1`, a revisit of enforcement against the primitives as built, is
the last item of that list, run once everything else on it has cleared (`.planning/DISPATCH-QUEUE.md` §The order). The author:
*"Crypto is shaping well and will be an absolutely massive boost to security if
we can apply all the different levels we can"*.

Opened 2026-09-07 with 25 rows and 6 requirements, none designed. 33 rows and 7
requirements from 2026-09-21. 35 rows and 7 requirements from 2026-09-22.
36 rows and 8 requirements from 2026-09-22. **39 rows and 8 requirements from
2026-09-30**, with requirement 3 rescoped to a ladder, still none designed
beyond `K1`.

The translation tier landed the same day and is what this arc runs on:
`docs/translations/` with its README, `tools/xlat/xlat.sh`, `pipeline-audit` at
TRANSLATE level, and `ledger-lint` check AL. Three raw pins are in
`.planning/sources/`. One artifact exists,
`docs/translations/aead-chacha20-poly1305.md`, at `status: draft` and never
audited, with 12 citations resolving and its `known-gaps` gather slot `UNRUN`.

**The roster holds two kinds of row and they dispatch differently.** A
translation row (`K1`, `K3`, `K7`, `K8`, `K11`, `K12`, `K34`) runs the
`translate` skill off `tools/xlat/xlat.sh bundle <object>`, and its artifact
lands in
`docs/translations/`. Every other row runs `element-design` off
`python3 tools/pack/pack.py crypto-primitives/K<n>`, which is verified working
and returns a DESIGN bundle. Dispatching a translation row into `element-design`
would produce a design for an object nobody has read.

⚑ **A translation row needs its gather manifest and its pins before it can be
dispatched.** `.planning/sources/` holds one manifest, for the AEAD, and three
raw pins. `K1` has neither, so its first act is the gather: name the four slots,
pin what exists, and declare what does not.

⚑ **WALKED 2026-09-21.** `.planning/REACH-MODEL.md` had never been read against
this roster and now has been, all 852 lines. The verdict was AMEND by addition:
requirement 7, rows `K26` to `K33`, and eight existing `what` cells corrected in
place. Nothing was removed and no row was renumbered. §Coverage carries what the
walk found. `K5`, `K6` and `K22` were the three rows named as suspects and all
three moved; so did `K7`, `K9`, `K12`, `K18` and `K23`, which nothing had
flagged.

⚑ **The walk found one collision between two rulings and did not settle it.**
`.planning/REACH-MODEL.md` §12 budgets a mark's digest at 32 B, with 24 B priced
as the shrink, and `.planning/CRYPTO-TRANSLATION.md` `T9` ruled the 64-byte mark
on 2026-09-07, two days after that budget was written. Every wire figure in §12
rests on the smaller number. Which side moves is the author's, it is carried to
[[records/author-calls]] by [[records/crypto-primitives]] `CP-01`, and no row
here assumes an answer.

⚑ **WALKED 2026-09-22.** `.planning/RUNG2-MICROVM-MAP.md` §5.6 and
`.planning/RUNG2-SECURITY-MODEL.md` §3 and §6 have now been read against this
roster, the first two of the three walks [[records/crypto-primitives]] `CP-02`
left owed. AMEND by addition: `K34`, `K35`, and one clause on requirement 7.
No existing `what` cell moved and nothing was renumbered. §Coverage carries what
the walk found.

⚑ **WALKED 2026-09-22, and the `OWNS-ROWS` list is now empty.**
`.planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md` §7 has been read against this
roster, the third and last of the walks [[records/crypto-primitives]] `CP-02`
ordered. AMEND by addition: `K36`, requirement 8, and four `req` cells. No
`what` cell moved and nothing was renumbered. §Coverage carries what the walk
found. **What is still owed is the six `REACHES` documents `CP-02` lists**, and
the first of them, `.planning/LANGUAGE-INVENTORY.md`, names `K1` to `K5`, `K7` to
`K12`, `K18` and `K25` and has never been read here, which makes it the largest
unread claim on this roster.

⚑ **Three of `.planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md` §10's open items
sit next to this arc and none of them is a primitive.** Item 7, *"one master secret
or N?"* at `:511-512`, asks whether every unlock position derives one master
secret by different paths or holds distinct material. That is custody policy over
the hierarchy `K35` already rosters, and §6.4 at `:306-309` already homes it on
`.planning/RUNG-2-MAP.md` Cluster 1's boot-path row, which has no catalog
element. Item 8, key-material reachability as a conformance row at `:513-514`,
asks whether `chirality verify` checks the join across positions the way it
checks `(total)`; that tool does not exist and
`docs/arcs/presentability-arc.md:59` `presentability/D3` is the row for whether
it is built or retired. Item 10 at `:517-518` is the boundary's data direction,
and §7.3 says it itself: it *"changes the exposure surface, not the types"*, so
it lands on the membrane at `docs/definitions/open-edges.md` G4 and edge 14.
Reported, and no row was written into another arc's file.

⚑ **Two homes for the constant-time judgment, and this run does not settle it.**
`.planning/RUNG2-SECURITY-MODEL.md:191` routes tier-1 constant time to **`E60`**,
which `docs/elements/ledger.md:247` holds as a minted element at `design` state
and `docs/elements/catalog.md:202` describes as preserve-check's first customer.
This arc routes the same judgment to **`native-protocol/N5`**, an unminted
roster row, and §"The edges that run against the order" above prices the cost of
scoping it late. `.planning/REACH-MODEL.md:524` names `N5` and not `E60`. One
judgment, two homes and two tiers, which is the same shape as the `N10` boundary
already carried to [[records/author-calls]]. Reported, not settled.

⚑ **A research pre-wave runs first, from 2026-09-29.** The author, the same
day: *"we're doing our own implementation and blending like, multiple things so
its not actually keccak and it's also basically the spine of the crypto arch so
needs thorough inspection"*. The permutation this arc builds is a family over
separated step mappings with more than one published design as an instance, so
the evidence behind any one published instance is an input to test and does not
carry by default. Four `research` runs, serial, one `FD` row each, before the
Keccak translation or any design audit:

| # | question |
|---|---|
| KR1 | what security evidence survives when step mappings from different published permutations are combined, or a published permutation is re-parameterised off its analysed points, and what the designers of derived permutations published to justify theirs |
| KR2 | the published small-state members, Xoodoo and its modes beside Keccak-p[200] and [400] and Ascon-p: parameters, analysis status, and what that settles or leaves open in `C2` |
| KR3 | what analysing a new permutation in-house takes: the trail-bound and algebraic methods, the tools, the bounds designers publish per round count, and whether it runs CPU-only here |
| KR4 | what the sponge, duplex, Farfalle and tree modes assume of the permutation, and what a permutation with no public cryptanalysis must show before those proofs apply to it |

⚑ **The pre-wave ran 2026-09-30 and all four rows are written**: KR1 is
[[records/findings]] FD-58, KR2 FD-59, KR3 FD-60, KR4 FD-61, 30 pins committed
at `4c1f0d2`, `ac6c560`, `a9e0104` and `cf57293`. The rows sit uncommitted in
`records/findings.md` beside the author's FD-52 to FD-54. What they leave:

| owed | where it lands |
|---|---|
| which instances the family starts with, now registered in [[records/author-calls]] as `C2` sharpened | the author ⚑ ruled 2026-10-03, `records/author-calls.md:78`: Keccak-f[1600] alone |
| a trail-search tool for the family's own round that works at `planes = 1`, which no roster row holds (FD-60) | this roster, by `revisit` |
| `.planning/CRYPTO-TRANSLATION.md:387` says the 6-round count is sound because the construction is keyed; FD-61 reads the designers' reason as access and the sufficiency as a belief, with two Kravatte schedules broken | `revisit` of that section |
| the same section's keyed capacity floor of 128 is one bit short under the N/2^(c−1) term, and `.planning/CRYPTO-MODEL.md` §7's `c ≥ 2S` is the unkeyed rule only (FD-61) | the same `revisit` |
| `.planning/CRYPTO-MODEL.md` §9's Ascon bound at 4 rounds reads 2^-72; FD-59 finds it tightened to 2^-86 | the same `revisit` |
| requirement 3's ladder, rungs 0 to 2: `K16` designed first, since every rung above calibrates on it, and its design measures rung 1's 2^25 pass in emitted code before any gate runs it | `element-design` of `K16`, after the `K1` translation it reads its steps from ⚑ 2026-10-03, `records/author-calls.md:661`: rungs 1 and 2 are withdrawn, and `K16`'s design takes checks 2 to 8 of §The gate at Keccak-f[1600] at `b = 1600`, with no 2^25 pass to measure |
| the representation agreement, the mutant set, and rung 3's declared vectors | `element-design` of `K15`, `K38` and `K24`, one at a time |
| rung 4, the trail-search tool calibrated at `b = 25` to `200` before any own configuration | `element-design` of `K37`, which measures its own cost ⚑ 2026-10-03, `records/author-calls.md:661`: the small widths do not exist, and `K37` is held until an own arrangement is proposed |
| rung 5, the family's own configurations from `planes = 1` ⚑ 2026-10-03: rung 5 holds the arrangements of published steps at an anchor, `records/author-calls.md:621`, with no one-plane state | `K39`, after `C2` is ruled and `K37` is green at rung 4 ⚑ `C2` ruled 2026-10-03 at `records/author-calls.md:78` |
| where Keccak-f[25], [50] and [100] live, which `K16` waited on | the author, `T7` at `.planning/CRYPTO-TRANSLATION.md:588` ⚑ ruled 2026-10-03, `records/author-calls.md:661`: they do not exist, as modules or as test instances |

⚑ The second row of this table, the trail-search tool no row held, is `K37`
from 2026-09-30.

The crypto queue's vertical order and its pause, written 2026-09-28 in
`ba709a9` with no author quote, do not bind this arc: it runs in waves per the
2026-09-29 ruling, and the first slice is `K1` to `K4`.

**Next, in order.** Audit that artifact at TRANSLATE level, which closes the loop
on a gate that has never run against real work. Then `K1`, because everything
under this arc rests on the permutation and its family is the one place the
mathematics is genuinely parametric. The 2026-09-21 walk moved neither: `K1`
gained no new obligation and its gather is still its first act.

`.planning/CRYPTO-MODEL.md` §13 carries twelve decisions and
`.planning/CRYPTO-TRANSLATION.md` §16 carries seventeen. Three are ruled: the
maximize principle, `T9` at the 64-byte mark, and `T1`. ⚑ **`T1` was read here as
open until 2026-09-23 and it was ruled on 2026-09-07.**
`.planning/CRYPTO-TRANSLATION.md:582` carries the ruling: "**RULED 2026-09-07:
the mathematics, realized as separated primitives.** The five step mappings are
each their own primitive with its own signature. The family is the layer above
them, and any fusion is a composition there that owes a proof of equality". It
gates how every row here is written, and what it fixes is the factoring: a step
mapping is a primitive, the family sits above them, and a fused step is a
composition at that layer carrying a proof of equality. `.planning/CRYPTO-MODEL.md:107-215`
§4 is written to it, and [[records/crypto-primitives]] `CP-06` carries the
revisit that found this paragraph stale.

`.planning/REACH-MODEL.md` §15 carries twenty-four more, `R1` to `R24`, and one
closed. Four of them reach rows here and each is cited by the row that waits on
it: `R1` and `R24` by `K31`, `R11` by `K32`, `R12` by `K23`, and `R24` again by
`K22`. `R3`, the digest and its width, is the fork the 64-byte collision above
sits in, and it reads that `native-protocol/N1` picks. None is answered here.
§16 of that file is four paragraphs of notes to cover, and `K30` is the one row
this walk drew out of them.

## Resume, 2026-10-02

**The pre-wave and the ladder.** KR1 to KR4 landed as [[records/findings]]
FD-58 to FD-61, with 30 pins committed. The test-ladder RESCOPE of 2026-09-30
(`490038c`, [[records/crypto-primitives]] CP-07) built requirement 3's ladder
over a range of Keccak widths, and the author rejected that reading the same
day: *"p sure this is useless because we already specified what we want. which
wasnt a range of keccak"*. What was specified is this arc's own machine
(`.planning/CRYPTO-MODEL.md` §7 and §8), so mini versions are the machine at
toy parameters. The single published anchor is Keccak-f[800], five planes of
five 32-bit lanes, 22 rounds, `c = 512` under `T9`, confirmed by the author:
*"5 passes of 32 b right"*. **Owed first: a `revisit` of this arc against those
two rulings**, moving requirement 3 onto the machine's stages and `K16` and
`K24` onto the one anchor. `K37`, the trail-search tool, stays and points at
the configurations the cascade derives.

**What moved under this arc from the key-custody work.**
[[goals/key-custody]] and [[arcs/key-custody-arc]] now hold the custody model
(locks, keys, stalls, factors, compartments, the register root). The
no-root ruling (`records/author-calls.md:599`) collides with `K35`'s
single-seed hierarchy, and `.planning/ROOT-AUDIT.md` R15 carries it.
[[goals/chirality-machine]] holds the hardware floor.

**`C2` waits.** Which instances the family starts with is
`records/author-calls.md`'s "Which instances the permutation family starts
with" row, with option 3 recommended.

**Queue:** `.planning/DISPATCH-QUEUE.md`, the section "The key-stall session's
queue".

## Roster, rows added 2026-10-03, the stranger seam

The author ruled on 2026-10-03 that the stranger seam is rostered as problems,
each with the solves full chirality admits and the research each owes, before
any solve is assumed, and refined the ruling the same day
(`records/author-calls.md:627`). The refinement centres the shared-secret
problem on in-person seeds and secured routes through relationships, keeps the
KEM as the irreducible cold-contact case and no focus, rules the PAKE needed,
and rounds out the capability proved across the wire with no residue. Seven
rows were each written to a published solve, and each is restated in place
under a ⚑ line: `K7` and `K10` a KEM for a shared secret, `K25` the lattice
arithmetic under it, `K11` a hybrid combiner, `K12` a PAKE for pairing, `K31` a
credential scheme for a grant, and `K32` the header's asymmetric element. `K7`,
`K10`, `K12` and `K25` stay solve rows. The four rows below hold problems no
row held, and the decomposition they follow is the session's at that row, for
the author to veto.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K40` | shares over disjoint routes: a fresh key reaches a party that shares nothing with the sender as shares over disjoint ceremonial routes, recombined at the far end, so corrupt routes up to a bound learn nothing and change nothing. The published solve is perfectly secure message transmission, Dolev, Dwork, Waarts and Yung, 1993, information-theoretic at `n ≥ 2t + 1` disjoint paths with at most `t` corrupt, `records/author-calls.md:627`. That bound holds for paths that run both ways, and one-way paths need `n ≥ 3t + 1`, both from memory and unpinned. Against paths that only read, XOR shares over `t + 1` paths suffice, since one unread share is a pad. It assumes the sender can show the paths disjoint without naming anyone on them, requirement 6, and it consumes `native-protocol/N7`'s Shamir over GF(256), `docs/arcs/native-protocol-arc.md:66`. No hardness assumption enters. The refinement puts secured routes through relationships at the centre of the shared-secret problem, beside the in-person seed. Research owed: `KS2` ⚑ **2026-10-04, CP-34.** The two bounds are pinned, FD-119 (`records/findings.md:4101`): `n ≥ 3t + 1` in one round, and `n ≥ 2t + 1` only with at least two rounds, the receiver speaking first, so a one-way route set needs `3t + 1`. At `2t + 1` the efficient two-round schemes cost 6n, then 5n, then 2(1 + o(1))n against a 2n lower bound, and no pinned source says how a sender learns its paths are disjoint (`docs/arcs/parts/crypto-primitives-K40.md:322-324`) | combine | decision | new | 1, 6 | designed | `unminted` |
| `crypto-primitives/K41` | key distribution through a relationship: two parties with no shared key, and an intermediary each already shares a key with, get a fresh key from it, and the row states what the intermediary learns. The published solve is Needham and Schroeder's symmetric protocol, 1978, with the replay Denning and Sacco found in it, 1981, both from memory and unpinned. It assumes the intermediary is trusted with the key it chose, and the intermediary learns that two of its relationships met, which requirement 6 bounds. Shares sent through several intermediaries on disjoint paths remove the one trusted party, and that case is `K40`. Research owed: `KS3` | combine | decision | new | 1, 6 | designed | `unminted` |
| `crypto-primitives/K42` | binding a published key to the name a stranger reaches it by, which the ruling keeps public-key as *"binding a public identity to its key"*, `records/author-calls.md:627`, held here as a problem before a signature is assumed. Candidates: a self-certifying name, the key's own mark under `K5`, which moves the binding to whoever hands the mark over; an introduction over an authenticated channel from a relationship, which assumes the introducer; and key transparency, an append-only log over `K6`'s tree in which a substituted key shows, whose published forms still sign the log's head, from memory and unpinned. A signature, `K8` and `K9`, is the solve where none of them reaches. The name is a mark or a route and never a user, requirement 6. Research owed: `KS4` | asymmetric | decision | new | 1, 6 | designed | `unminted` |
| `crypto-primitives/K43` | the relay question, which sizes the seam: whether a route's relays are paired nodes or open strangers, which the refinement at `records/author-calls.md:627` reads toward paired relays. Paired relays give *"symmetric hop keys and no KEM on any route"*. Open stranger relays are the alternative the research tests: they make route setup cold contact, `K7`, and put a public-key element per hop in the header, `K32`. The row states which seam rows each model links, profile by profile, and what a paired mesh costs in reach and in its anonymity set. The relay model itself has no tracked home: `docs/arcs/transport-arc.md` is *"a model call that runs in this tree"* and names no relay, and `docs/arcs/native-protocol-arc.md` names none either. Research owed: `KS1` | asymmetric | decision | new | 7 | open | `unminted` |

Requirements 1 and 6 gain `K40`, `K41` and `K42`, and requirement 7 gains
`K43`. No row was renumbered and no `group` cell moved.

### The research the seam owes

One `research` run each, serial, one `FD` row each, before any seam row assumes
a solve. Every attribution in the table is from memory and its pin is owed.

| # | question | serves |
|---|---|---|
| KS1 | relay models in published mix and onion networks: which pair their relays and which admit strangers, what a route's header costs under each (Sphinx's per-hop group element, one KEM ciphertext per hop, symmetric hop keys set when the route is built), and what pairing costs in reach, anonymity set and Sybil exposure. The paired mesh is the refinement's reading and the open mesh the alternative this run tests | `K43`, then `K32` |
| KS2 | perfectly secure message transmission: the disjoint-path bounds for secrecy and for reliability, one-way and two-way, against paths that read and paths that corrupt (Dolev, Dwork, Waarts and Yung, 1993, and what followed it), the rounds and bandwidth each costs, and how a sender learns that its paths are disjoint | `K40` |
| KS3 | key distribution through an intermediary: Needham and Schroeder, 1978, the replay Denning and Sacco found, 1981, and the ticket form Kerberos took, with what each lets the intermediary learn and do | `K41` |
| KS4 | binding a published key to a name without a signature: self-certifying names, introductions, and key transparency (Certificate Transparency, CONIKS), what each binds, what each still signs, and where a signature cannot be replaced | `K42`, then `K8` and `K9` |
| KS5 | post-quantum PAKEs: the constructions built over a KEM and any built otherwise, what each needs of its KEM, what each proves against offline guessing, and its cost; and the session's note at `records/author-calls.md:627` that no symmetric construction resists offline guessing against the transcript | `K12`, `K25`, then `K7` and `K10` |
| KS6 | a key match proved across the wire with anonymity against the issuer: linkable MAC tokens, hash-based zero-knowledge membership proofs, and lattice anonymous credentials, with what each reveals to the verifier and to the issuer, what each assumes of the issuer's key, and what each costs | `K31` |
| KS7 | combiners: what a combiner must bind when its inputs come from different solves, the published KEM combiners, and when XOR of independent inputs suffices | `K11` |

`KS1` runs first, because its answer decides whether `K32` exists. `KS1` to
`KS4` are four of the five the queue's `CS2` row names. Its fifth, pairing
without a PAKE, falls to the refinement's *"We need pake"*, and `KS5` takes its
place. `KS6` and `KS7` are owed by `K31` and `K11`. Cold contact owes no run
ahead of the focus: the refinement keeps it the irreducible case, and the KEM
family follows from `KS5`.

### Owed outside this arc

Reported here and written nowhere else.

- **`.planning/REACH-MODEL.md` §11, relay tier.** `:509` puts *"public key
  work. The PQ KEM, the PAKE"* at every pairing, `:510` public-key work at
  every ceremony, `:518` the KEM on *"link and route establishment"* and `:521`
  the PAKE on *"pairing and ceremony from a short human-carried secret"*. Under
  `records/author-calls.md:627` and its refinement, pairing centres on the
  in-person seed and secured routes, `K40` and `K41`; the PAKE stays at pairing
  by a human secret, over a lattice KEM; the KEM as a solve narrows to cold
  contact, no focus; and per-ceremony public-key work leaves wherever relays
  are paired. The tables hold no row for shares, a grant's MAC token or a key's
  binding.
- **`native-protocol`.** `N1` reads *"a key exchange, the WireGuard suite as
  reference class"* and `N4` *"the handshake and framing, Noise reference
  class"*, `docs/arcs/native-protocol-arc.md:60` and `:63`, each a public-key
  handshake per link, which is the assumption the ruling rosters here as a
  problem. `N7`, Shamir over GF(256) at `:66`, gains `K40` as a consumer.
- **`key-custody`, pairing by ceremony.** `docs/arcs/key-custody-arc.md:530-540`
  rosters the ceremony, and the word pairing appears nowhere in that file. The
  canonical pairing, a ceremony with a trusted device and a full-length seed,
  is the refinement's focus and has no row there or here.
- **The relay model.** `K43` states what each model costs this arc, and the
  choice itself has no tracked home: `docs/arcs/transport-arc.md` is *"a model
  call that runs in this tree"*, and neither it nor `native-protocol` names a
  relay.

## Core and stranger seam

The author, 2026-10-03, at `records/author-calls.md:627`: *"Wait why kem for
shared secred and why a pake for creds to stranger? I think the solves are
inherently different in full chirslity right? Can you make sure everything is
pre minted properly"*. The refinement, the same day: *"Ohh ok 1. I understand
and yeah our focus is in person, secured routes. Not too focused on a kem-like
because it cant provide anom on IP no matter what 2. We need pake 3. We should
round this edge out not cool"*.

The core is what every profile links. The seam is what a profile needs for
contact with a party that shares nothing with it, or only a weak human secret,
and a profile links it problem by problem. Every `group` cell stands as it was.

| side | layer or problem | rows here | held elsewhere |
|---|---|---|---|
| core | the permutation | `K1`, `K2` | |
| core | its modes | `K3` to `K6`, `K19`, `K22`, `K23`, `K26` to `K30`, `K34` | ChaCha20 and the AEAD composition, built under `native-protocol/N1` ⚑ **2026-10-04, CP-32.** The build stays with `N1`, and `K57` and `K58` hold the two to this arc's requirements |
| core | entropy | `K18` | the crossing, `native-protocol/N2` |
| core | XOR and a pad | `K55` ⚑ **2026-10-04, CP-32.** Read "none". A pad's guarantee is its key's, used once at its message's length, and `K55` carries that key | XOR is `native-protocol/N6`'s word ops; a pad is XOR under linear key material, `K18`'s discipline, and no row holds it apart |
| core | Poly | `K55`, `K56` ⚑ **2026-10-04, CP-32.** Read "none". Poly1305 is held to this arc's requirements as the one-time MAC, its key by `K55` | Poly1305, built at `lib/crypto/poly1305.chiral` under `native-protocol/N1`, *"untouched"* by a quantum adversary, `.planning/CRYPTO-MODEL.md:48` |
| core | Shamir | `K59` ⚑ **2026-10-04, CP-32.** Read "none". Shamir is held to this arc's requirements, its coefficients by `K55` | Shamir over GF(256), `native-protocol/N7`, `docs/arcs/native-protocol-arc.md:66` |
| core | the custody interfaces | `K35`, `K36` ⚑ **2026-10-04, CP-33.** And `K60` to `K64`: the unlock check, share integrity, share refresh, the audit record and the layered seal | the custody model, `docs/arcs/key-custody-arc.md` |
| core | the rules and gates | `K13` to `K17`, `K20`, `K21`, `K24`, `K33`, `K37` to `K39` ⚑ **2026-10-04, CP-33.** And `K65`, code trusted by its digest | the constant-time judgment, `native-protocol/N5` or `E60`, unsettled in §Resume state |
| core | the signature | `K8`, `K9` | |
| seam | a shared secret with a party that shares nothing | `K40`, `K41`; `K7` and `K10` for cold contact, no focus; `K11` where two solves meet | the in-person seed, no row |
| seam | a strong key from a weak human channel | `K12`, over the lattice KEM of `K7`, `K10` and `K25` | |
| seam | a capability proved across the wire | `K31` | |
| seam | binding a published key to its name | `K42` | |
| seam | the relay question | `K43`, and `K32` for open relays | |

`K15`, `K16`, `K24` and `K37` to `K39` are requirement 3's ladder rows from
[[records/crypto-primitives]] `CP-07`, and they carry the ladder's owed
revisit, §Resume, 2026-10-02. They sit in the core unchanged.

**`K8` and `K9` sit in the core**, by mathematics and by use. The staircase is
built over `K2`, *"introducing no new mathematics"* in `K9`'s own words. Its use
reaches past strangers: §Coverage holds the boot chain's signature,
`.planning/RUNG2-MICROVM-MAP.md:284-287`, in this class, and there the verifier
is the machine's own boot stage and must be unable to sign, which a MAC under a
key the verifier holds cannot give. The seam reads it as well, where `K42`
falls back to a signature.

**New mathematics enters only on the seam.** `K7` names itself *"The only place
new mathematics enters"*, and `K25` is that arithmetic, which the refinement
keeps in the tree for `K12`'s PAKE. `K31`'s lattice credentials and `K32`'s
per-hop element would add more where they link. Every other seam solve is
built from the core: shares, a key through an intermediary, a KDF or XOR over
several inputs, a self-certifying name, an introduction, a transparency log, a
MAC token and a hash-based proof.

## Roster, rows added 2026-10-03, the floor, the wire and the levers

The author ruled on 2026-10-03 that the floor is 4 KB of RAM, the wire is the
second budget, and the run-time expectation is constant sealing and opening
across many layers: *"Flesh out primitives and cover securing caching and
precompute and everything else we can use for huge optimization gains"*
(`records/author-calls.md:628`). Requirements 5 and 7 carry the floor and the
wire under ⚑ lines. The levers are `.planning/CRYPTO-OPTIMIZATION.md` §2 and
§4. Two rulings bound every cache here: a cached fact composes at the weaker
rung (`records/author-calls.md:616`), and a tag meets no requirement that names
a signature, since everything is tagged and what travels is signed (`:618`).
The author's words on the wire the same day, quoted at
`.planning/DISPATCH-QUEUE.md:465`, are *"Yknow how like procedural generation
exists? Howcome nobody used that to optmize a communication protocol to
minimize amount on wire"*, *"pre-send, computer minimizes the size of the
content, sends, and the content is re extendended at the reciever computer"*
and *"if we write the internet protocol we can make different generators used
by different programs and also compress before encryption and send"*.

Each row states its lever, what it saves, what it costs and its security
condition. A saving is `unmeasured` unless it names its source. The one crypto
kernel measured on the shipping binary is ChaCha20 at 12.9 to 14.0 MB/s, with
the non-allocating form 3.1 to 3.4x faster
(`.planning/CRYPTO-OPTIMIZATION.md:45-49`), and every ops-per-byte figure rests
on a `k ≈ 9` that was never measured (`:9-11`).

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K44` | the precomputed keyed state: a key is absorbed once, the state after that call is kept, and each message runs from that snapshot with its own nonce, so the key's absorption leaves the per-message cost. **Saves** the key's own permutation call on every message wherever the construction spends one: where the key and the per-message input exceed one rate block together, as at Keccak-f[800]'s 36 B rate at `c = 512` (`.planning/CRYPTO-TRANSLATION.md:441`), or where a call runs on the key alone, as Farfalle's mask derivation does, from memory and unpinned. Where key and input absorb in one call it saves nothing, and every case is `unmeasured`. **Costs** one state per live key held resident, 100 B at `b = 800` and 200 B at `b = 1600`, against requirement 5's 4 KB floor. **Security condition:** the snapshot is key material, since the permutation is public and invertible and the key is recoverable from it, so it is linear, held in custody and shredded with its key; `key-custody/KC62` already holds *"the permutation state in registers only"* (`docs/arcs/key-custody-arc.md:343`). Each message absorbs a fresh nonce after the snapshot (`K30`), the key's absorption carries its own domain (`K23`), and the snapshot is indexed by its key and context like any keyed output (`K36`). Research owed: `KO3` ⚑ **2026-10-03, against `records/author-calls.md:78`.** The width is ruled, Keccak-f[1600] alone, and the f[800] case and its 100 B state above belong to a width set aside. One keyed call at f[1600] carries 168 B (`records/author-calls.md:78`), so the snapshot saves the key's call only where a 32 B key and the message's input exceed that block together, or where a call runs on the key alone. Each live key holds 200 B against the floor. | modes | primitive | new | 5, 8 | designed | `unminted` |
| `crypto-primitives/K45` | the cache law, which every cache row cites: a cached fact is a tag under its owner's key over the object's identity, the verifier's identity and version, the epoch and the use label, in the bind-and-check shape of `records/findings.md:2786-2794`. **Saves** each later check at the outer cost: the check runs once at the crossing and a tag check at the inner cost replaces it, `unmeasured` on both sides (`.planning/CRYPTO-OPTIMIZATION.md:197-199`). **Costs** one tag per entry, 32 B unless `K27` sets a shorter one, one tag check per use, and the owner's key in custody. **Security condition:** a tag caches authenticity and leaves rightness behind (`records/findings.md:2764`), so an entry carries the rung of the check that made it and composes at the weaker rung (`records/author-calls.md:616`), and it meets no requirement that names a signature (`:618`). A tag convinces only its key's holders and every holder can make one (`.planning/CRYPTO-OPTIMIZATION.md:192-196`), so the owner's key stays with its owner. Entries die with the epoch, which a revoke or a rotate advances (`.planning/CAPABILITY-USER-MODEL.md:79`, A8), and an entry held outside registers is sealed under a custody key (`key-custody/KC81`). Binding the verifier's version is option (a) of `.planning/CRYPTO-OPTIMIZATION.md` Q2 at `:388-405`, unruled. Research owed: `KO1`, `KO2` ⚑ **2026-10-03, against `records/author-calls.md:637`.** An entry's tag follows `K27`'s rule, 16 bytes for a cached verdict in the session's application and 8 only where gathered entries assemble nothing, and it is the keyed permutation's in every case. | representation | law | new | 7, 8 | designed | `unminted` |
| `crypto-primitives/K46` | signature-to-tag conversion at the receiver, under `K45`'s law: a signature is verified once at receipt and the item is then tagged under the receiver's own key, so every later check is a MAC. **Saves** a signature verification per later check, `unmeasured`, and stored proof per item, from 7,856 B at SLH-DSA-128s or ~49,856 B at SLH-DSA-256f to a 32 B tag, ~245x and ~1,560x, derived from published sizes at `.planning/CRYPTO-OPTIMIZATION.md:210` and measured nowhere here. **Costs** one verification at receipt, one MAC and 32 B per item, and the receiver's key in custody. **Security condition:** the tag carries the rung of the verification that made it (`records/author-calls.md:616`) and meets no requirement that names a signature, while anything that travels on is signed again or carries its original signature (`:618`). Conversion at a boundary the receiver trusts, or as a group tag at its own named tier, is `.planning/CRYPTO-OPTIMIZATION.md` Q3 at `:407-422`, unruled, and this row holds the receiver alone. Research owed: `KO1` ⚑ **2026-10-03, against `records/author-calls.md:637`.** The converted tag is 16 bytes, the length `:637`'s application gives a cached verdict, so stored proof per item falls to 16 B, ~491x and ~3,116x on the same published sizes, and the cost is one MAC and 16 B per item. | modes | primitive | new | 7, 8 | designed | `unminted` |
| `crypto-primitives/K47` | wire erasure by quantity 0: a message field that is a total pure function of state both sides provably hold is erased from the wire and re-derived at the receiver. A counter nonce both ends keep (`K30`), 12 B per parcel at `.planning/REACH-MODEL.md:519`, and the per-packet key on a ceremonial route, derived from the route key and a nonce so no element is carried (`:640-641`), are the first cases. **Saves** the field's bytes on every message: 12 B for the nonce, and the blinding element's 32 B classical or ~1.1 KB under PQ for the ceremonial key (`:624`), both sizes from the field set and `unmeasured` on any wire here. **Costs** one derivation per erased field at each end, and state the two ends keep in step. **Security condition:** the membrane makes the derivation reproducible with no clock and no RNG and totality makes it terminate (`.planning/CRYPTO-TRANSLATION.md:512-515`), and the differential (`K15`) shows the two ends' derivations agree. The re-derived value enters the tag as associated data, so a divergence fails the tag check and never yields a wrong field silently. The receiver recomputes the value at run time and nothing erased is lifted into code (`records/author-calls.md:118`). **Limits:** the entropy floor, since a field carrying fresh entropy, a ciphertext or a tag has nothing to derive it from; and divergence on loss, since a lost message leaves the two states apart until a resynchronisation spends bytes. Research owed: `KO4` ⚑ **2026-10-14, CP-44, against CP-38.** This cell read the two ends' agreement as shown by the differential (`K15`). `K15` closed into E205 (CP-38), and a representation's admission is `K14`'s own rows; the agreement is held by the design's own gate, the round trip and a wrong counter failing the tag (`docs/arcs/parts/crypto-primitives-K47.md:343-344`) | representation | law | new | 4, 7 | designed | `unminted` |
| `crypto-primitives/K48` | plaintext-layer minimization, before the seal and inside the domain: the sender shrinks the content and the receiver re-expands it. Four levers. An encoding derived from the type puts a refined range at its bit width, a closed sum at its tag width and an erased index at no bytes. Marks are the shared dictionary, so a value both sides hold travels as its mark. Per-program generators are named by mark, total and pure, and a generator's expansion is bounded by the mark's `size` before a byte is accepted (`.planning/REACH-MODEL.md:71`), so a decompression bomb has no spelling. A deterministic shared predictor is a profile choice. **Saves** bytes before the seal, `unmeasured`; the encoding is fixed-width per type, and the other three vary with content. **Costs** an encoder and a decoder per type, the dictionary both sides hold, a generator run at the receiver, and the predictor's state against requirement 5's floor. **Security condition:** the encoding and any generator or predictor in use ride in the domain separator (`K23`), so content decoded under the wrong one does not construct; decoding is total and round-trips under the differential (`K15`); and every lever whose output length varies with content passes `K49`'s fence. Research owed: `KO5` ⚑ **2026-10-14, CP-44, against CP-38.** This cell read decoding's round trip as checked under the differential (`K15`). `K15` closed into E205 (CP-38), and a representation's admission is `K14`'s own rows. The design hands its codec pair to `K15` (`docs/arcs/parts/crypto-primitives-K48.md:128-129`, `:317`), so the round trip's owner is the design's to restate ⚑ **2026-10-14, record [[records/crypto-primitives]] CP-50.** The round trip is an inverse law in K48's own gate, the encoding element's: the round-trip and canonical laws, a length row at the type's width, hand-derived fixed vectors and refusal rows, each with its mutant run (`docs/arcs/parts/crypto-primitives-K48.md` §7). Read "round-trips under the differential (`K15`)" as "round-trips under its own laws and vectors". | representation | decision | new | 7 | designed | `unminted` |
| `crypto-primitives/K49` | the compression fence: every lever of `K48` whose output length varies with content runs inside it, so the CRIME shape has no spelling. A compression context is typed by secrecy label, so attacker-controlled bytes never share a context with a secret. A length that would reveal content is padded to a typed size class before the seal. Compression over a secret is named as a timing path, since its running time follows its content (`native-protocol/N5`). **Saves** nothing, and it is the condition `K48`'s savings are kept under. **Costs** the padding up to the next class boundary on every message, and `.planning/REACH-MODEL.md:648` prices the class's own leak at log2 of the class count, in bits per packet. **Security condition:** the label is the secrecy lattice A6 of `.planning/CAPABILITY-USER-MODEL.md:77`, `{L, H}` first, which lands with the grade decision `GS2`. A secrecy label marks a secret and leaves attacker influence unmarked once a join has raised attacker bytes to `H`, so whether the fence needs an integrity label beside it is this row's to decide. No requirement here names a secrecy refusal, and the row reads requirement 7 for its padding half. Research owed: `KO5` | representation | law | new | 7 | designed | `unminted` |

Requirement 4 gains `K47`, requirement 5 gains `K44`, requirement 7 gains `K45`
to `K49`, and requirement 8 gains `K44` to `K46`. All six sit in the core of
§Core and stranger seam, `K44` and `K46` among its modes and the other four
among its rules and gates. No row was renumbered and no `group` cell moved.

### Rows widened in place

Five rows carry a lever under a ⚑ in their `what` cell, where the lever already
had a home: `K2` the public constants computed at build, `K14` the
multi-stream, ARMv8.2 and bit-interleaved representations, `K19` batching
under a duplex, `K24` each derived constant checked against its vector, and
`K29` the verified-subtree cache.

### The seven levels of caching, and where each sits

| level, `.planning/CRYPTO-OPTIMIZATION.md:208-216` | where it sits |
|---|---|
| signature to tag | `K46`, under `K45` |
| public mark to keyed mark | `K22`, which waits on `R24` |
| verdict to sealed state | unrostered |
| ceremony to registers | `key-custody/KC62` and `KC82`; the cached working key is unrostered |
| derivation to materialization | each owning row's choice, selected by `K13` over `K14` (`K21` closed 2026-10-04); the Lagrange coefficient cache is unrostered |
| tree to subtree | `K29`, widened |
| batching under a duplex | `K19`, widened |

### The measurements these rows owe

From `.planning/CRYPTO-OPTIMIZATION.md` §6 at `:333-350`, the ones that bear
here, then three more. One line each.

1. `k` per S-box and linear layer in this instruction set (`:335-336`): every
   count requirement 7 states scales off it.
2. Keccak-f[1600] on the shipping binary once `K2` builds (`:339-340`): one
   call is the per-layer unit, and `K44` saves at most one call per message.
3. The Farfalle AEAD with both its passes counted (`:341-342`): `K19`'s bulk
   path and its batch.
4. A signature verification against a tag check (`:343`): the whole saving
   `K45` and `K46` claim.
5. The checker's cost per load (`:344`): what a verdict cache under `K45` would
   save.
6. One task end to end, counting permutation calls, signature checks and
   re-checks (`:345-346`): requirement 7's two counts against what a task runs.
7. What a precomputing pass adds to a compile (`:347-348`): the cost of `K2`'s
   widening.
8. `X5`'s outside control beside XKCP and libsodium (`:337-338`): the ceiling
   `K14`'s representations are measured against.
9. Cycle counts on bare metal (`:349-350`), since `perf` is blocked in this
   microVM.
10. The resident sum at 4 KB: the permutation state, each precomputed keyed
    state, the cache entries held and the KEM where linked, which is
    requirement 5's own observable.
11. The bytes `K47` and `K48` save over a recorded message set, with `K49`'s
    padding charged against them.
12. Permutation calls per layer, derived and unwrapped, with and without
    `K44`'s snapshot, at Keccak-f[800] and f[1600]. ⚑ 2026-10-03: at Keccak-f[1600] alone, f[800] set aside by `records/author-calls.md:78`.

### The research the levers owe

One `research` run each, serial, one `FD` row each. Every attribution in the
table is from memory and its pin is owed.

| # | question | serves |
|---|---|---|
| KO1 | caching a verified signature as a local MAC: published precedent, and the invalidation rules it uses (`.planning/CRYPTO-OPTIMIZATION.md:358-359`) | `K45`, `K46` |
| KO2 | caching a checker's verdict under a key, and what a checker upgrade does to the cached verdicts (`:360-361`) | `K45`, and the verdict cache |
| KO3 | per-key precomputation in polynomial MACs and its analogue for a keyed sponge, a duplex or Farfalle, with what holding the precomputed state exposes (`:362-363`) | `K44` |
| KO4 | fields deployed protocols leave off the wire and re-derive, such as TLS 1.3's implicit sequence number in the nonce and QUIC's truncated packet number, and how each recovers when a message is lost | `K47` |
| KO5 | compression beside secrets: CRIME, BREACH and the defences that followed, such as HTTP/2 header compression's never-indexed literals, and what padding to size classes leaks | `K48`, `K49` |
| KO6 | parallel Keccak implementations (XKCP's multi-stream forms), ARMv8.2's SHA3 instructions and the bit-interleaved form, with the published per-byte cost of Keccak-p[1600] on x86-64 with and without AVX2 (`:354-355`) | `K14` |
| KO7 | the duplex's intermediate tags and batched authenticated encryption: what a tag per item costs, and what a verified prefix authenticates | `K19` |

`KO1` runs first, because `K45`'s law is what every cache row cites.

### Needed and unrostered

Reported here and written nowhere else.

- **The verdict cache.** `.planning/CRYPTO-OPTIMIZATION.md:212` seals a
  checker's verdict with the checker's measured identity and version, so a
  load checks a tag in place of a checker run, and `records/findings.md:2782`
  lists what a verdict binds. It would cite `K45`. Its home is
  `independent-judgment`, where `records/findings.md:2764` puts rightness, or
  `enforcement`, which holds the checker, and neither arc holds a cache row.
  The queue's `AU1` at `.planning/DISPATCH-QUEUE.md:430` rosters FD-72's
  surfaces into their arcs.
- **The compile-time precompute pass.** `K2`'s widening needs a module's total
  derivations evaluated at build and emitted as constants. The pieces sit in
  three rows of other arcs: `enforcement/N32` admits an early evaluation only on
  a totality verdict, and nothing reads that verdict yet
  (`docs/arcs/enforcement-arc.md:586`); `emitted-speed/X10` adopts
  `specialize` (`docs/arcs/emitted-speed-arc.md:335`); and
  `lowering-and-emit/LE29` builds a closed constant once
  (`docs/arcs/lowering-and-emit-arc.md:274`). None names a crypto module's
  derivation as its consumer, and `records/author-calls.md:118` routes
  precomputation through `N32`.
- **The cached working keys.** `key-custody/KC62` holds the first key of one
  unlock in registers (`docs/arcs/key-custody-arc.md:343`), and `KC82` derives
  what each operation needs and shreds the whole (`:551`). No row holds a
  working key derived once from that first key and kept across operations,
  with its lifetime and its shred, which is the ceremony-to-registers level at
  `.planning/CRYPTO-OPTIMIZATION.md:213`. `K44`'s snapshot is one such key in
  another form.
- **The reach model's §11 and §12 tables.** `.planning/REACH-MODEL.md:507-513`
  holds no off-path class and no position for a layer opened in storage. §12's
  budget at `:616-650` has no line for an erased field, a cache entry, a
  batch's tag or a plaintext size class, and its hop table at `:593-597` counts
  more per hop than `:512`, which requirement 7's ⚑ states. Widening either
  table is outside this arc's write surface.
- **Size-class padding on the message path.** Storage pads bundles and
  compartments to size classes, `key-custody/KC29` and `KC59`
  (`docs/arcs/key-custody-arc.md:310`, `:340`). On the wire §12 prices payload
  size classes (`.planning/REACH-MODEL.md:625`, `:648`), and `K26` fixes one
  payload size. No row pads a message's plaintext to a typed class before the
  seal, which `K49` needs. ⚑ **Rostered 2026-10-14 as `K70`**, CP-40.
- **The secrecy grade the fence needs.** `K49` types a compression context by
  the secrecy lattice A6 (`.planning/CAPABILITY-USER-MODEL.md:77`), which lands
  with the grade decision `GS2` (`.planning/DISPATCH-QUEUE.md:388`), and `GS2`
  waits on `GS1`.
- **Shamir's public precomputation.** `native-protocol/N7` owns GF(256) and the
  join (`docs/arcs/native-protocol-arc.md:66`). GF(256) by bit operations drops
  the log and antilog tables and the secret-indexed lookup with them
  (`.planning/CRYPTO-TRANSLATION.md:491`), and Lagrange coefficients fixed per
  public factor set take a join from `t²` to `t` products per byte, estimated at
  `.planning/CRYPTO-OPTIMIZATION.md:118`, the factor set being
  `key-custody/KC83`'s. Neither has a row. ⚑ **Rostered 2026-10-14, CP-41.** The field's form is built at E220, masked and with no table (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:48-53`), and E220 computes the weights once per join, which gains the `t²` to `t` inside one join (`:63-67`). The weights held across joins per factor set are `K69`.
- **Five questions with no author-calls row.**
  `.planning/CRYPTO-OPTIMIZATION.md` Q1 to Q5 at `:367-451` bear on these rows:
  Q1 on `K2` and `K24`, Q2 on `K45`, Q3 on `K46`, Q4 on `K14`, and Q5 on the
  ceiling `K14`'s representations are measured against. Registering them is
  clerical and sits outside this file.

## Roster, rows added 2026-10-03, the two carriers

The author ruled on 2026-10-03 that naming and collision are separate concerns
with separate carriers (`records/author-calls.md:638`), and confirmed the
session's reading of it: *"we agree we have 64 at some point but we're dealing
with it so that the security is upheld but we only deal with 24 at the most
constant seams?"*, answered yes. `K5` holds the name. The commitment had no row.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K50` | the collision commitment: a 64-byte digest of a published value at 256-bit collision resistance, unkeyed at 24 rounds (`records/author-calls.md:639`), held once per published value in the signed publication record and recorded by witnesses on first sight (`records/findings.md` FD-72, surface 9). `:638` parts it from the name: a name stops a third party substituting content for an existing name, and its full length counts; a collision is built by a publisher before publishing, and only half the length counts, which is the one reason a mark is doubled. It is its own type: a function that needs a publisher bound to one content takes it, and a name never checks in its place. `T9`'s 64 bytes and 256-bit level (`.planning/CRYPTO-TRANSLATION.md:73-142`) sit here, paid per publication. The commitment is touched at publication, at a reader's first taking of the record and by witnesses, and every reference, ask, parcel check and holdings summary handles the name alone. SHA3-512, the published instance at this level, runs at 14.83 cycles per byte on AVX2 (`.planning/ENCRYPTION-MAP.md:343`). The publication record and its witness log are `K42`'s question ⚑ **2026-10-03, `records/author-calls.md:670`:** the commitment runs at a capacity of 512 bits, SHAKE256 read out to 64 bytes. SHA3-512, at a capacity of 1024, is set aside as the instance. | modes | primitive | new | 2 | specced | `E417` |

Requirement 2 gains `K50`. No row was renumbered and no `group` cell moved.

### The research the keyed-mode ruling owes

One `research` run, one `FD` row. The attributions in `K26` are from memory and
their pins are owed.

| # | question | serves |
|---|---|---|
| KM1 | published wide-block ciphers over a permutation, a keyed duplex or a deck function other than Farfalle: their security bounds, their passes over the payload and their cost per byte, beside Farfalle-WBC (`FARFALLE:566`) | `K26` |

## Resume, 2026-10-03

**Where a session picks this arc up.** The crypto track's handoff is
`.planning/CRYPTO-COVERAGE.md`, attack surfaces matched to what covers them,
and the design it summarizes is `.planning/ENCRYPTION-MAP.md`. The revisit
§Resume, 2026-10-02 owed is [[records/crypto-primitives]] CP-10: requirement
3's ladder runs the machine's stages at the anchors in play, `K19`'s
construction is the 12-round duplex, `K5`, `K22`, `K27` and `K28` carry the two
carriers and the tag rule, `K26`'s construction is open, and `K50` holds the
commitment.

**Open calls this arc waits on.**

- ⚑ Ruled 2026-10-03, `records/author-calls.md:78`: Keccak-f[1600] alone on
  every target, with an 8-bit device running it slower as a stated goal. The
  f[800] anchor of §Resume, 2026-10-02 gives way, so the unkeyed count at f[800]
  never arises. Requirement 3's ladder at the one anchor is owed, queue row `CW1`. ⚑ Carried 2026-10-03 by [[records/crypto-primitives]] CP-11.
- Whether f[25], f[50] and f[100] are modules or test-only instances, `T7` at
  `.planning/CRYPTO-TRANSLATION.md:588`, registered at `records/author-calls.md:661`. ⚑ Ruled 2026-10-03: they do not exist, as modules or as test instances. Carried by [[records/crypto-primitives]] CP-12.
- ⚑ Ruled 2026-10-03, `records/author-calls.md:80`: ChaCha20 and Poly1305 stay
  and are used for a long first stretch, which answers `C1` and `C10`.
- The session's per-site tag lengths at `:637`, for the author to veto.
- The rest of the track's calls, `.planning/CRYPTO-COVERAGE.md` §The call census.

**Runs owed, serial, on the author's pick.**

- `CS2`'s research, `KS1` to `KS4`, `KS6` and `KS7`, §The research the seam
  owes.
- `CO3`'s research, `KO1` to `KO7`, `KO1` first, §The research the levers owe.
- `KM1`, above.
- `element-design` of `K19` under `:639`, with its 3-round margin stated from
  FD-54; of `K12`, with FD-74's nine items; and of `K2`, whose draft of
  2026-09-23 predates its widened cell and the anchors.
- The ladder from its foot: the `K1` translation, then `K16`'s design, which
  measures what rung 0 costs at the anchors.

### Needed and unrostered

Reported here and written nowhere else.

- **Farfalle's instruments, if it returns.** `:639` admits Farfalle as a
  profile's option on a measured serial need, and FD-75 lists what it would
  owe, the expansion's monomial count and the rolling function's degree and
  cycles, each with `no row` (`records/findings.md:3013-3014`).
- **The masked window.** `:639` keys its keystream from the 12-round duplex per
  segment. ⚑ The window itself is `key-custody/KC89`, a proposal awaiting the
  author at `records/author-calls.md:662`.
- **`N1`'s built slices.** ⚑ Kept, by the ruling at `records/author-calls.md:80`.
  `lib/crypto/chacha.chiral` and `lib/crypto/poly1305.chiral` stay `native-protocol/N1`'s (`docs/arcs/crypto-primitives-arc.md:255-256`),
  and the branch on a secret carry in the tag's last step is the first case of `records/author-calls.md:660`.
- **`T9`'s relocation and the reach model's §3.** `records/author-calls.md:638` moves `T9`'s level to
  the commitment and reaches `.planning/REACH-MODEL.md` §3's mark record, while
  `.planning/CRYPTO-TRANSLATION.md:73-142` still states it per reference. Both
  edits sit outside this arc's write surface.
- **The 8-bit form.** `records/author-calls.md:78` carries the author's goal
  that Keccak-f[1600] run on an 8-bit device, slower. `K14`'s three candidates
  stop at the 32-bit bit-interleaved form, no row holds a state updated in
  place, and `K13` states no target whose word is narrower than the language's
  integer. Queue row `CW1`. ⚑ Rostered 2026-10-03 as `K51`, `K52` and `K53`, CP-11.

## Roster, rows added 2026-10-03, the one width and the 8-bit form

The author ruled on 2026-10-03 that the stack builds one Keccak width,
Keccak-f[1600], on every target (`records/author-calls.md:78`): *"i thought id
find a wall there but if not then we're good to for 1600"*. Of the smallest
devices, in the same message: *"making it possible to have that interpreted
slower but genuinely on an 8 bit device would be a goal"*. On the permutation's
width, the same day: *"let's just focus 1600 as permutation for the rest until
further notice"*. Requirement 3's ladder and the rows it places stand on that
one anchor under ⚑ lines: rungs 0 to 4, `K16`, `K24`, `K37` and `K39`, with
`K14` and `K44` beside them. The published 8-bit record is [[records/findings]]
FD-83, pinned. Three things the goal needs had no row.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K51` | the byte-wide representation of Keccak-f[1600] for an 8-bit target, admitted under `K14`'s test as its fourth candidate. The published form, each fact from `records/findings.md` FD-83: a lane is 8 consecutive bytes; the Keccak team found bit interleaving no better on 8-bit; a rotation splits into a byte part done by renaming at no cycle cost and a bit part done as 1-bit carry-chained shifts; the round constants sit in full, 8 B per round. Every published figure is AVR at 24 rounds: 868 B to about 1 KB of code and about 146,000 to 178,000 cycles per permutation. **Costs** a third code path beside the lane-sliced form and the 32-bit bit-interleaved form, which the differential (`K15`) covers. **Security condition:** admission is agreement under `K15` on every input the rung covers, and the form adds no secret-dependent branch or index. FD-83 finds no published constant-time statement for any 8-bit implementation, so the judgment is `records/author-calls.md:660`'s, open. It waits on `K14`'s design, on `K53`'s target, on `:660`, and on a backend for an 8-bit target, owed outside this arc ⚑ **2026-10-14, CP-44, against CP-38.** This cell read admission as agreement under `K15`. `K15` closed into E205 (CP-38); a representation's admission is `K14`'s own rows | representation | primitive | new | 3, 5 | open | `unminted` |
| `crypto-primitives/K52` | the state updated in place: the permutation rewrites the 200 B state where it lies, with 40 B of column parity as its only working buffer, so no second copy of the state is held. Every published 8-bit implementation runs this way, and none keeps a second 200 B copy (`records/findings.md` FD-83). The linear sponge state gives it: a linear state is used once by each call, so no older copy stays reachable and its storage can be reused. Whether the state is linear is `C12` at `.planning/CRYPTO-MODEL.md:518`, decided at the design of `K4` and `K19`. The resident cost, the 200 B state and the 40 B of parity plus stack, is measured against requirement 5's floor, and whether emitted code reuses the state's storage is the backend's to show, unmeasured. `K44`'s snapshot is a second 200 B state per live key, and a message run from it copies it once. It waits on `K4` and `K19` deciding `C12`, and on `K2`'s design | permutation | law | new | 2, 5 | open | `unminted` |
| `crypto-primitives/K53` | under `K13`, a target whose word is narrower than the language's 64-bit integer (`records/author-calls.md:78`): the declaration states its word width and its RAM at 4 KB or more (requirement 5), and the cost model reads the width when it picks among `K14`'s representations, the byte-wide form `K51` at 8 bits and the bit-interleaved form at 32. On such a target a 64-bit lane is a sequence of words: XOR, AND and NOT run one operation per word, and a rotation runs as word moves plus carry-chained shifts, as FD-83 finds at 8 bits. Lowering the language's integer to a narrower word belongs to another arc and is owed outside this one. It waits on `K13`'s design and on that lowering | representation | decision | new | 5 | open | `unminted` |

Requirement 2 gains `K52`, requirement 3 gains `K51`, and requirement 5 gains
`K51`, `K52` and `K53`. All three sit in the core of §Core and stranger seam,
`K52` with the permutation and `K51` and `K53` among its rules and gates. No row
was renumbered and no `group` cell moved.

### Owed outside this arc, the narrow word

Reported here and written nowhere else.

- **`lowering-and-emit`, a word narrower than 64 bits.** `K53` needs the
  language's 64-bit integer lowered to a narrower machine word. Measured
  2026-10-03: `grep -i` for `8-bit`, `16-bit`, `32-bit target`, `aarch64`,
  `risc-v` and `word size` over `docs/arcs/lowering-and-emit-arc.md`,
  `docs/goals/chirality-machine.md` and `docs/arcs/chirality-machine-arc.md`
  returns nothing.
- **A backend for a target other than x86-64.** `lib/lowering/` holds one
  machine encoder, `x64`, driving the target-independent `emit-core` through
  the 37-field `Mach` seam (`docs/arcs/lowering-and-emit-arc.md:101`). No row
  in that arc or this one holds a second encoder.

### What the 8-bit goal still owes

- A 12-round figure. FD-83 finds none published at 8 bits, and `K19`'s duplex
  runs at 12.
- A constant-time statement for an 8-bit implementation. FD-83 finds none
  published, and where the judgment lives is `records/author-calls.md:660`,
  open.
- A measurement on this tree's backend. Every FD-83 figure is another
  program's on AVR, and none was reproduced here. Owed: Keccak-f[1600] at 12
  and at 24 rounds on an 8-bit target, code, RAM and cycles.
- A published figure for an 8-bit core other than AVR. FD-83 found none.
- A backend for any target other than x86-64, owed outside this arc above.

## Resume, 2026-10-03, the one width

**What moved.** `records/author-calls.md:78` ruled one width, Keccak-f[1600], on
every target. Requirement 3's ladder, rungs 0 to 4, and `K14`, `K16`, `K24`,
`K37`, `K39` and `K44` stand on it under ⚑ lines, and f[800] carries no rung or
row. The 8-bit goal holds three rows, `K51` to `K53`
([[records/crypto-primitives]] CP-11).

**What the arc waits on now.** ⚑ 2026-10-03: the small members are ruled
out, f[25], f[50] and f[100] existing in no role (`records/author-calls.md:661`),
and rungs 1 to 4, `K16`, `K24` and `K37` are restated for it. `records/author-calls.md:660`, where the
constant-time judgment lives, which `K51` waits on. `C12`, decided at the design
of `K4` and `K19`, which `K52` waits on. The lowering to a narrower word and a
backend beyond x86-64, owed outside this arc. Requirement 2 and `K2` drop the
lane width as an index on the session's reading for the author to veto, which
the ruling records (`:661`). `K2`'s design of 2026-09-23 predates the one width and is read against
`:78` at its audit.

## The gate at Keccak-f[1600]

The author ruled on 2026-10-03 that Keccak-f[25], f[50] and f[100] do not
exist, as modules or as test instances (`records/author-calls.md:661`): *"Drop
and doc the rest properly"*. The words' subject is those small members and the
documentation of what replaces them, and this section is that documentation.
Requirement 3's ladder reached below 1600 for three things: exhaustive laws at
f[25] (rung 1), the Matryoshka embedding at f[50] and f[100] (rung 2), and the
trail-search tool's calibration at `b = 25` to `200` (rung 4). The grounds `:661`
records from the session: the small members exercise a width-generic path the
product never runs, and at one-bit lanes the rotation step and all but one bit
of the round constants vanish. Every check below runs on the module that ships,
at `w = 64`, and each names the mutant it must turn red; a mutant no check
convicts is a finding against the gate (`K38`).

### The published permutation

The round is KECCAKREF:166 "R = i ◦c ◦p ◦r ◦q, with", applied right to left: θ,
ρ, π, χ, then ι. The transcription renders θ, ρ, π, χ and ι as `q`, `r`, `p`,
`c` and `i`.
State bit `a[x][y][z]` is string bit KECCAKREF:160 "s[w(5y + x) +z] =a[x][y][z]."
The full round count is KECCAKREF:214 "nr = 12 + 2ℓ.", 24 at `l = 6`.
The 12-round member is RFC9861:281 "the permutation used in SHAKE and SHA-3 functions reduced to its last" twelve rounds.
Its constants run from RFC9861:1115 "RC[0]  =" to RFC9861:1126 "RC[11] =", and measured 2026-10-03 each equals the full count's constant for rounds 12 to 23, KECCAKIV1600:15 "RC[12][0][0] = 000000008000808B" to KECCAKIV1600:26 "RC[23][0][0] = 8000000080008008".

### The ten checks

**1. Each step of each round, against the published dumps.**
- *Run.* The module on both published examples at 24 rounds, the state compared after θ, ρ, π, χ and ι in every round.
- *Against.* KECCAKIV1600:56 "+++ Example with the all-zero input +++" and KECCAKIV1600:862 "+++ Example taking the previous output as input +++", the second chained from the first. Measured 2026-10-03: `grep -c '^After '` on the pin returns 240, two examples of 24 rounds of five steps, 48 dumps per step.
- *Proves.* The module equals the published permutation on two inputs at every step, so a disagreement names its step and round. The all-zero example stays zero until round 0's ι, so the chained example is the one that exercises θ in round 0.
- *Mutant.* A round constant taken from the wrong round, at that round's ι dump. ι dropped, at round 0's ι dump in the all-zero example. Every mutant of checks 2 to 6, at the first dump that differs.

**2. χ over a 5-bit row, exhaustive.**
- *Run.* Each of the 32 row values at each of the 320 rows of a state, the other rows random, every output row checked against the formula.
- *Against.* KECCAKREF:200 "c : a[x] ←a[x] + (a[x + 1] +1)a[x + 2],", applied row by row, KECCAKREF:367 "bit rows. c is translation-invariant in all directions and has algebraic degree two." Its invertibility is KECCAKREF:371 "c is invertible but its inverse is of a diﬀerent nature thanc itself."
- *Proves.* χ as built is the published row map at every row, and on the random neighbours it reads no bit outside its row. Its 32 outputs are distinct, so it is a bijection of the row and of the state, and the 32-entry table gives χ's inverse for check 7.
- *Mutant.* The complement dropped from `a[x + 1]`, at every row value with `a[x + 1] = 0` and `a[x + 2] = 1`. A χ reading one bit from a neighbouring row, at the random rows.

**3. π over the 25 positions.**
- *Run.* A state whose 25 lanes each hold a distinct marker, each lane's destination checked against the matrix.
- *Against.* KECCAKREF:189 "p : a[x][y] ←a[x′][y′], with" and its matrix; the cycle structure, KECCAKREF:685 "the lanes in a cycle of length 24 on the one hand and the origin on the other."; the inverse, KECCAKREF:617 "The inverse ofp is deﬁned byM−1."
- *Proves.* π as built is the published lane map at all 25 positions: a bijection of the positions, the origin fixed and the other 24 lanes in one cycle.
- *Mutant.* A lane map whose 24 lanes off the origin split into more than one cycle, at the cycle check. The inverse matrix used in place of the forward one, at the first misplaced lane.

**4. ρ's offsets.**
- *Run.* The 1600 unit states, one bit set in each, each checked to land at its lane's offset. ρ is a bit transposition, KECCAKREF:691 "follows directly from the fact thatr is a bit transposition", so the unit states fix it.
- *Against.* The generating formula, KECCAKREF:176 "r : a[x][y][z] ←a[x][y][z −(t + 1)(t + 2)/2]," with KECCAKREF:177 "with t satisfying 0 ≤t < 24 and" and the origin at KECCAKREF:188 "or t = −1 if x = y = 0,". The table, KECCAKREF:672 "Table 2.1: The oﬀsets ofr", read modulo the lane, KECCAKREF:677 "The 25 translation constants are the values deﬁned byi(i + 1)/2 modulo the lane length." The offsets at 1600, KECCAKIV1600:28 "+++ The rho offsets +++" through KECCAKIV1600:54 "RhoOffset[4][4] = 14". Measured 2026-10-03: the formula, Table 2.1 reduced mod 64 and the 25 published offsets agree at every position, and the 25 are distinct, as KECCAKREF:680 "that for lane lengths 64 and 32, all translation constants are diﬀerent." states.
- *Proves.* Every lane rotates by its published offset, and the offsets `K2` derives at build equal the published ones.
- *Mutant.* One offset changed, at that lane's 64 unit states. Every rotation turned the other way, at all 24 lanes off the origin, since none of their published offsets is 0 or 32 (measured). Two offsets made equal, at the distinctness check.

**5. ι's round constants.**
- *Run.* Each of the 24 constants the module adds, checked against its published line and against the LFSR it is derived from, with every other bit of the state left unchanged.
- *Against.* KECCAKIV1600:1 "+++ The round constants +++", from KECCAKIV1600:3 "RC[00][0][0] = 0000000000000001" to the round 23 line cited in §The published permutation. The generator, KECCAKREF:201 "i : a ←a + RC[ir]." with KECCAKREF:205 "RC[ir][0][0][2j −1] =rc[j + 7ir] for all0 ≤j ≤ℓ," and the LFSR's polynomial at KECCAKREF:210 "xt mod x8 + x6 + x5 + x4 + 1". The constant's support, KECCAKREF:700 "in which the round constant can diﬀer from 0, isℓ + 1." and KECCAKREF:703 "output of a maximum-length LFSR. The constants are only added in a single lane of the state."
- *Proves.* The constants `K2` computes from the LFSR equal the published ones, which is `K24`'s build check, and ι touches lane (0, 0) at its seven positions `2^j − 1` and nothing else.
- *Mutant.* A constant from the wrong round, at its line. The LFSR read at an index shifted by one, at the first constant that differs. A constant added to another lane, at the unchanged-bits check.

**6. θ, by its column-parity definition and its linearity.**
- *Run.* The 1600 unit states, each output checked against the definition; linearity on sampled pairs; the identity on sampled states of the column parity kernel and on sampled states whose every column has odd parity.
- *Against.* KECCAKREF:167 "q : a[x][y][z] ←a[x][y][z] +" through KECCAKREF:175 "a[x + 1][y′][z −1],", in words KECCAKREF:803 "each bit a[x][y][z] the bitwise sum of the parities of two columns: that ofa[x −1][·][z] and". Linear, KECCAKREF:463 "The q mapping is linear and aimed at diﬀusion". The identity on the kernel, KECCAKREF:805 "parity, q is the identity. We call this set of states thecolumn parity kernel", and at odd parity, KECCAKREF:820 "Note that for states whereall columns have odd parity,q adds 0 to every bit and also acts". The inverse, KECCAKREF:507 "The inverse ofq corresponds with the multiplication by the polynomial that is the inverse"
- *Proves.* θ as built equals the published map on a basis, and on the samples it is linear, so the unit states fix it as a matrix, whose inverse is published.
- *Mutant.* One column's parity added in place of two, at the odd-parity identity and the unit states. The second column read at `z` in place of `z − 1`, at the unit states. A constant added after θ, at the zero state and the linearity samples.

**7. The permutation against its inverse, on sampled states.**
- *Run.* `P⁻¹(P(s)) = s` and `P(P⁻¹(s)) = s` on random states at 24 rounds and at 12, the inverse built step by step from the published inverses.
- *Against.* The object is a permutation, KECCAKREF:151 "is a permutation overZb". θ⁻¹ is check 6's polynomial, π⁻¹ check 3's inverse matrix, χ⁻¹ check 2's table, and ρ⁻¹ the same offsets turned the other way, KECCAKREF:676 "are the same but the direction is reversed." ι is an XOR and its own inverse.
- *Proves.* Forward and inverse agree on every sample. With checks 2 to 6, each step as built is a bijection: χ and π exhaustively, ρ on its unit states, θ as a matrix with a published inverse. This is evidence the built module is a bijection over all 2^1600 states and proves it over none beyond the samples.
- *Mutant.* ρ⁻¹ rotating the forward way, on a random sample. The inverse adding the round constants in forward order, on a random sample.

**8. Symmetry without ι.**
- *Run.* With ι removed from the module: a one-bit rotation of every lane commutes with a round; a 1-symmetric input stays 1-symmetric; `slide[1600, n]` returns zero.
- *Against.* KECCAKREF:329 "With the exception ofi, all step mappings of theKђѐѐюј- f round function are translation-"; KECCAKREF:1743 "In the absence of asymmetry (i.e., withouti), a′[x][y][z], z > 0 remains zero if the input"; KECCAKREF:1772 "where roundi is the round permutation numberi. In the absence ofi, theslide[b, n] function".
- *Proves.* Every step but ι is invariant under translation along `z`, as published, at the one width. It carries rung 2's one-width checks.
- *Mutant.* A step made to depend on `z`, such as χ applied differently at one slice, at the rotation check. A round that differs from the next by anything besides ι, at `slide`. θ's second column read at `z` is `z`-invariant and passes here, and check 6 convicts it.

**9. Each representation against the plain form.**
- *Run.* Each representation `K14` admits against the lane-sliced module, E205, among them the 32-bit bit-interleaved form and `K51`'s byte-wide form, each converted back to the plain state and compared after every step on the inputs of checks 1 and 7. Each lane of the multi-stream form is compared against a sequential run.
- *Against.* The plain form is checks 1 to 6. Bit interleaving is KECCAKIMPL:1886 "The technique of bit interleaving consists in coding an" lane as several narrower words. The published bit-interleaved intermediate values, KECCAKIMPL:2161 "KeccakPermutationIntermediateValues32BI.txt", sit in no pin. `K51`'s form is [[records/findings]] FD-83's.
- *Proves.* Agreement on the covered inputs, which is `K14`'s admission test. It proves nothing about inputs outside them. ⚑ **2026-10-14, against `records/author-calls.md:702`, ruled 2026-10-06, record [[records/crypto-primitives]] CP-38.** The check ran the lane-sliced module against a bit-indexed form written from the published definition, and read the agreement as `K14`'s admission under `K15`. Under `docs/definitions/testing-floors.md` Rule 2 no bit-indexed form is built and `K15` closes on checks 1 to 8 and 10; the check holds no module mutant, and its two below are representation mutants.
- *Mutant.* The interleaving transform with one lane's two words exchanged, at the first dump. In the byte-wide form, a rotation whose byte part is right and whose bit part shifts the wrong way, at the first ρ dump.

**10. The 12-round member, the arrangement the keyed duplex uses.**
- *Run.* (a) The last twelve rounds of each published example, from the state after round 11's ι to the state after the permutation, with the 120 dumps between. (b) The 12 constants. (c) TurboSHAKE128's 16 published vectors, which run the member inside a sponge.
- *Against.* (a) The first example from KECCAKIV1600:458 "4089B1D2EF5D3A26" to its output, which is the second example's input (check 1); the second from KECCAKIV1600:1264 "32BDB29984DD0136" to KECCAKIV1600:1666 "3C CB 6E F9 4D 95 5C 2D". (b) RFC9861:1132 "for round from 0 to 11" over the constants of §The published permutation. (c) RFC9861:553 "Test vectors are based on the repetition of the pattern", through RFC9861:280 "TurboSHAKE makes use of the permutation Keccak-p[1600,n_r=12], i.e.," at RFC9861:286 "this permutation KP with a rate of 168 bytes or 1344 bits."
- *Proves.* The 12-round member is rounds 12 to 23 of the full count, step by step on two inputs, and runs correctly inside one published mode, where a failure names no step.
- *Mutant.* The member run with rounds 0 to 11's constants, at round 12's ι dump in (a) and at every constant in (b). The member run as the first twelve rounds, at the same dump.
- *Published evidence, no check.* KECCAKTRAILS:1140 "From the lower bound on6 rounds we can also infer a lower bound of184 for 12 rounds," KECCAKTRAILS:1141 "which is the number of iterations used in Keyak."
- *Owed.* A published vector for the 12-round duplex as Keyak arranges it. The ladder cites none, and `K24` owes it pinned before `K19` is gated. ⚑ **2026-10-04, CP-34.** It is pinned: FD-86 (`records/findings.md:3444`) holds one Lake Keyak known-answer vector, from XKCP's withdrawn SUPERCOP self-test. Running it is `K19`'s gate, and whether it counts waits on queue row CW13 (`docs/arcs/parts/crypto-primitives-K24.md:99-101`).

### What the gate does not prove

No check shows the built module is a bijection over all 2^1600 states. The
published object is one (check 7), and the gate holds of the built module what
checks 2 to 7 hold: χ and π exhaustive at their row and positions, ρ and θ fixed
on unit states with θ's linearity sampled, and the round trip on samples. These
stand in for a whole-state check, which no width the tree builds admits, and
this is the session's second reading at `records/author-calls.md:661`, for the
author to veto. Linearity of θ, ρ and π in the built code, and χ's locality to
its row, are shown on samples alone. A limit row stating this is owed at
`records/lenses/limits.md`. ⚑ **2026-10-04, CP-34.** The row exists: LIM-24 at `records/lenses/limits.md:327`, accepted, and none is owed.

### What each rung becomes

| rung | after `records/author-calls.md:661` |
|---|---|
| 0 | checks 2 to 6 |
| 1 | withdrawn; its mutants go to checks 1 to 7 |
| 2 | withdrawn; its one-width checks are check 8 |
| 3 | check 1 |
| 4 | held with `K37` until an own arrangement is proposed |
| 5 | `K39`: the two `:639` arrangements on their published records |

Check 9 is `K14`'s admission alone at `b = 1600` ⚑ **2026-10-14, CP-38, `records/author-calls.md:702`:** it read `K15`'s agreement and `K14`'s admission, and `K15` is closed. Check 10 is
new. `K38`'s mutant set is the *Mutant* line of each check.

### Pins no row reads

`KECCAKIV200`, `KECCAKIV400` and `KECCAKIV800` stay in `.planning/sources/`. No
live row reads them: the rung 0 and rung 3 cells and `K24` that cite them carry
⚑ lines lapsing those cites. They are kept as pins.

### Owed outside this arc, the small members

Reported here and written nowhere else.

- **`docs/arcs/parts/crypto-primitives-K1.md`.** A draft of 2026-09-23 that
  predates `records/author-calls.md:78` and `:661`. It owes a read against
  `K1`'s cell: one member, `l = 6`, no width index on the session's reading.
- **`docs/arcs/parts/crypto-primitives-K2.md`.** A draft of 2026-09-23 that
  predates both rulings and `K2`'s widened cell. It owes a read against `K2`'s
  cell: no width index, offsets mod 64, the round count a type index.
- **A limit row** at `records/lenses/limits.md`, stating that bijectivity over
  every state is shown by no check. ⚑ **2026-10-04, CP-34.** Written: LIM-24, `records/lenses/limits.md:327`.

## Resume, 2026-10-03, the small members

**What moved.** `records/author-calls.md:661` ruled Keccak-f[25], f[50] and
f[100] out, as modules and as test instances. Requirement 3 is the ten checks
of §The gate at Keccak-f[1600]. Rungs 1 and 2 are withdrawn, rung 4 and `K37`
are held, and `K15`, `K16`, `K24`, `K38` and `K39` are restated. Requirement 2,
`K1` and `K2` carry the session's reading of no width index, for the author to
veto ([[records/crypto-primitives]] CP-12).

**What the arc waits on now, in order.**

1. The author, on the session's three readings at `records/author-calls.md:661`:
   no width index, bijectivity shown by no check over every state, and `K37`
   held.
2. `records/author-calls.md:660`, open: where the constant-time judgment lives,
   which `K51` waits on.
3. The session's per-site tag lengths at `records/author-calls.md:637`, and the
   rest of `.planning/CRYPTO-COVERAGE.md` §The call census.
4. The `K1` translation at `l = 6`, whose draft predates `:78` and `:661`.
5. `element-design` of `K16`, checks 2 to 8, then of `K24`, `K15` and `K38`,
   one at a time.
6. `K2`'s design, read against `:78` and `:661`.
7. `C12`, decided at the design of `K4` and `K19`, which `K52` waits on, and the
   12-round duplex vector pinned before `K19` is gated. ⚑ **2026-10-04, CP-34.** Pinned by FD-86; whether it counts waits on CW13.

## Requirement 9, added 2026-10-03: a guarantee plugs in by signature and is set by profile

The author, 2026-10-03, on whether constant time and this arc's other
guarantees are fixed or chosen per program, verbatim: *"I need to be able to
duplicate repo and alter something to not require constant time too. Like per
program"*. And on a wire message type that requires constant time standing
beside one that leaves it out: *"The security is about ceremony for change on
os or you're configuring your own non os instance so its fine"*.

9. **Every guarantee a primitive gives is stated in its signature, and its
   minimum is set by a profile.** The three parts below are the session's
   writing of that direction, for the author to veto.
   - *By signature.* A primitive's design states four placements, the sorting
     of `records/findings.md` FD-72 (`:2742`): its type indices (key, context,
     use label, peer, channel); its grades in and out (the secrecy label, the
     rung of `records/author-calls.md:616`, the evidence tier, a key's data
     budget); the witness type a successful check returns; and its effects. A
     design that leaves one unstated is incomplete.
   - *By profile.* Each guarantee is a named minimum: constant time on secret
     values, the tag length of `records/author-calls.md:637`, the rung, the
     evidence tier. A minimum is stated where the thing is declared, on a
     program or on a type such as one wire message type, so two wire types
     with different minimums stand side by side as two types. The canonical
     profile sets every minimum at its strictest and a lower one is a written
     line. A value made under a lower minimum carries the lower grade, and
     composition takes the weaker (`:616`), so a strict consumer refuses it by
     type.
   - *Who may change one.* On an OS instance a changed profile or a changed
     minimum is a change to the instance and runs the instance ceremony
     (`records/author-calls.md:623`). An instance a person configures for
     themself outside an OS is theirs to write.

   Observable: every design part of this arc carries the four placements, and
   a program whose profile lowers a minimum compiles while its outputs fail to
   typecheck wherever the stricter minimum is required.

**What it rests on, none of it built.** The grade carrier (queue row GS2), the
secrecy label on the `Bits n` family (`records/author-calls.md:626`), and the
profile's guarantees clause with its conformance check
(`docs/arcs/parts/key-custody-KC82.md` U1 to U3).
`records/author-calls.md:660`, where the constant-time judgment lives and in
what order it lands, stays open.

**Owed.** A revisit reading each roster row against requirement 9, and the
Coverage table's column for it. The limit §What the gate does not prove names
is `records/lenses/limits.md` LIM-24.

## Roster, row added 2026-10-03, constant time

The author ruled constant time a primitive to develop (`records/author-calls.md:660`)
and placed it in this arc, last (`records/author-calls.md:672`): *"consider it part
of crypto arc, at the end. because we need crypto for it to matter anyway"*.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K54` | the constant-time primitive, built last in this arc. Three mechanisms the tree already names: removal by form, as the permutation's named lanes have no index and no branch (`.planning/CRYPTO-MODEL.md:230-247`); the secrecy label with non-interference as a proof over the assembly (`docs/definitions/open-edges.md:60-78`; `records/author-calls.md:626`, expansion 4); and the check at the typed-assembly floor (`docs/definitions/bug-classes.md:315`). `E60` and `native-protocol/N5` each hold half of it today. **Waits on** the declassification research (queue row `CW18`), the grade decision (queue row `GS2`) for the label's carrier, and every kernel of this arc, which it is read against when it lands. **Until it lands** each site that compares or selects on a secret is a named limit: the tag check, the last step of the built Poly1305 (`lib/crypto/poly1305.chiral:108-131`), Shamir's field arithmetic. What sealed memory adds is the sealing layer's and sits with `records/author-calls.md:662` (`records/findings.md` FD-88) ⚑ **2026-10-04, CP-34.** Two of the named sites moved. Shamir's field arithmetic is no limit: E220 takes the masked multiply, which has no branch on data, and its inverse branches only on the public exponent 254, so no `LIM` row is owed (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:25-26`, `:48-53`, `:95`, `:387-388`). Poly1305's select is `lib/crypto/poly1305.chiral:130-133`, `:108-110` its comment, and LIM-29 (`records/lenses/limits.md:397`) records it | assurance | decision | new | 9 | designed | `unminted` |

## Roster, rows added 2026-10-04, the pair, the one-time key and Shamir

The author ruled the built pair in use for a long first stretch
(`records/author-calls.md:80`). On 2026-10-04, in session, the author directed
this arc's coverage at every primitive the stack uses, built ones included: *"we're
trying to cover all primitives for crypto security full round"*. Of Poly1305 and
ChaCha20 against the 12-round duplex, the same day: *"they solve different
issues"*. Each row below names the problem its primitive solves and holds it to
this arc's requirements. Build ownership stays where it is, `native-protocol/N1`
for the pair and `native-protocol/N7` for Shamir. Record `records/crypto-primitives.md` CP-32.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K55` | the one-time key: key material a single use consumes. Poly1305's 32-byte `(r, s)` and a pad each hold their guarantee only while used once: RFC8439:771-772 *"The pair (r,s) should be unique, and MUST be unpredictable for each invocation"*, and RFC8439:1430-1433 states what a repeat loses, the XOR of two plaintexts. Today `poly1305-mac` takes its key as `Bytes` from any caller (`lib/crypto/poly1305.chiral:3-9`, `:183`), so a second call under one key constructs. The row makes the key unrepeatable by type, as `K30` makes a nonce unrepeatable: a linear datum of fixed length, produced only by a named generator (the ChaCha20 counter-0 block at `lib/crypto/poly1305.chiral:209-210`, `K18`'s source, `K35`'s derivation, or `K34`'s for a password answer; no squeeze, `docs/decisions/decision-poly1305-key-generator.md`), the MAC taking the counter-0 block's key alone, and consumed by one MAC call or one XOR. A pad carries its message's length in its type. **No separate pad row is owed.** The XOR is `native-protocol/N6`'s word op and has no secret-dependent branch or index, so a pad's whole guarantee is this key's, and no row of this arc seals with a pad today; a consumer that does takes this carrier. Requirement 4 through `K18`'s source, requirement 8 through `K36`'s index. `K58` moves `aead-seal` and `aead-open` onto the record (`records/author-calls.md:714`) ⚑ **WIDENED 2026-10-04, CP-33.** `key-custody/KC31`'s masks are pads: storage keeps `mask_i = share_i ⊕ o_i` (`.planning/KEY-STALL-CONTENTS.md:77`), so the factor answer `o_i` is this row's key, at the share's length and used once, which B9's reseal under a fresh challenge supplies (`:79`). B7's *"a mask alone is uniformly random"* holds only while `o_i` is uniform. A device factor at full length gives that; a password factor's `o_i` is `K34`'s derivation and carries the password's entropy, so its mask beside `r` and the check value is an offline test, `K60`. The generator the type names for a factor answer is `K34` for a password and `K18`'s source or a device key's derivation for the rest ⚑ **2026-10-14, CP-44, against `docs/arcs/parts/crypto-primitives-K55.md` §4 rules 1 to 3 and §7.** This cell named a duplex squeeze among the generators and left the generator in the built AEAD with `N1`. `records/author-calls.md:697` dissolved into `docs/decisions/decision-poly1305-key-generator.md` (`:32-36`), so no squeeze generates a key and the MAC takes `s-chacha0` alone (rule 3); `:714` (a) puts the AEAD's two entries on this record under `K58`. Minted as E246 (`37a815c`) | representation | law | new | 4, 8 | specced | `E246` |
| `crypto-primitives/K56` | Poly1305 as the one-time MAC. **The problem it solves**: a 16-byte tag whose forgery bound rests on no computational assumption once its key is uniform and used once, which is why a quantum adversary leaves it *"untouched"* (`.planning/CRYPTO-MODEL.md:48`). RFC8439:1411-1414 states the bound, rejection with probability 1-(n/(2^102)) for a 16n-byte message after 2^64 legitimate ones; that the bound is unconditional given a uniform key is the tree's reading, and its pin is `KP1`. The duplex tag solves a different problem on a different assumption, the term S/2^τ under an ideal Keccak-p[1600, 12] (FD-95, `records/findings.md:3629`). The row holds the built MAC to this arc's requirements. **Its key** is `K55`'s. **Its field arithmetic** mod 2^130-5 selects its result with a branch on a secret carry (`lib/crypto/poly1305.chiral:108-131`), the hazard RFC8439:1450-1466 names; it is a named site of `K54` and a limit until `K54` lands. **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the five-limb form against a form written from RFC 8439 §2.5, the field's laws at the prime on samples, the RFC vectors as declared data under `K24`, and mutants that must go red, a dropped clamp on `r`, `s` added mod 2^130 in place of 2^128, and the final select inverted. The only gate today is RFC 8439's vectors in shell (phase 31). **Requirement 8**: its tag indexed by its key's binding under `K36` (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare. No tag is truncated, RFC8439:1483-1484. Build ownership is unchanged: `N1` built it and keeps it ⚑ **2026-10-04, CP-34, against `docs/arcs/parts/crypto-primitives-K56.md` §2 and §5.** Four details moved. (1) *"Rests on no computational assumption once its key is uniform"* holds of the bare hash alone: FD-102 (`records/findings.md:3760`) gives Bernstein's per-attempt bound with no computational term under a uniform one-time key, and under a ChaCha20-block key the bound carries ChaCha20's PRF advantage, so `KP1` is answered by FD-102. (2) The form is E205 SPEC §4 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`), since `K16` and `K38` closed into E205. (3) The mutant *"`s` added mod 2^130 in place of 2^128"* is equivalent, since the tag keeps the low 128 bits, which agree under both moduli (0 of 20,000 differ, `K56.md:100`); the mutant in its place is the carry from `s` word 0 into word 1 dropped, which RFC 8439 A.3 #6 convicts (`K56.md:101`). (4) The select is at `lib/crypto/poly1305.chiral:130-133`, `:108-110` its comment, and LIM-29 (`records/lenses/limits.md:397`) records it ⚑ **2026-10-14, CP-44, against `records/author-calls.md:707` and CP-38.** This cell's requirement 3 read the five-limb form against a second form written from RFC 8439 §2.5, in the form `K15` fixes. `:707` drops the second Poly1305 under `docs/definitions/testing-floors.md` Rule 2, and `K15` closed into E205 (CP-38). The survivors are the select edge vector, with the `<` to `<=` mutant run red, and the 2^130 ≡ 5 law, each a rank-2 row beside the RFC 8439 A.3 vectors ⚑ **2026-10-14, CP-48, against `docs/arcs/parts/crypto-primitives-K56.md` §7.** Measured on the live module, a third survivor: the carry out of limb 0 in `f-final`'s second pass (`lib/crypto/poly1305.chiral:121`) survives every RFC 8439 row and both rows `:707` names, and takes the edge fact f-final(2^130 + 2^26 − 1) = 2^26 + 4 with its mutant run red. The select edge vector is A.3 #5. A.4 and the `pl-otk` mutants leave this row for E246. Open on the row: `records/author-calls.md:715`, narrowed, whose survivors move the mint packet. ⚑ **2026-10-15, CP-74.** Poly1305's byte reads move to guarded `load-le 32` (E250) into `I64` limbs inside this element, the tag by `store-le 32` over the `I64` carry chain, each full block read in place, the tail from `pl-last`'s 16-byte copy. Requirement 5 binds it under `records/author-calls.md:715` (narrowed): 144 B a block, `emitted-speed/X1`-`X3`'s under `K20`'s law. | modes | primitive | bind | 1, 3, 5, 7, 8 | specced | `E254` |
| `crypto-primitives/K57` | ChaCha20 as the stream cipher. **The problem it solves**: a keystream on a security assumption that shares nothing with Keccak, an ARX design of additions, XORs and fixed rotations with no key-dependent index or count (RFC8439:1442-1447), so a break of the permutation leaves it standing, and Grover leaves its 256-bit key standing (`.planning/CRYPTO-MODEL.md:47`). RFC8439:1409 states 256-bit security as a design goal and pins no margin for its 20 rounds (RFC8439:455); the best published attack on reduced rounds and the margin it leaves are `KP2`. The row holds the built cipher to this arc's requirements. **Requirement 2**: the key and nonce typed at 32 and 12 bytes in place of `Bytes` under a stated contract (`lib/crypto/chacha.chiral:3-9`), and no entry taking a round count, where `rounds` takes one today (`:76-80`) and `chacha-block` fixes ten double rounds (`:125-128`). **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the word form against a form written from RFC 8439 §2.1 to §2.4, the quarter round's inverse as a law, the RFC vectors as declared data under `K24`, and mutants that must go red, one rotation changed, a diagonal round read as a column round, one constant word changed, and 8 or 12 rounds in place of 20. **Requirement 8**: its keystream under `K36`'s index (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare; `K54` reads it as constant time by form. Build ownership is unchanged: `N1` built it and keeps it ⚑ **2026-10-04, CP-34, against `docs/arcs/parts/crypto-primitives-K57.md` §2 and §5.** The form is E205 SPEC §4 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`), since `K16` and `K38` closed into E205. The mutant set adds the feed-forward dropped, which goes red (m7, `K57.md:117`); the first two column quarter rounds swapped in order touch disjoint words and compute the same state, so that swap is no mutant (m6, `K57.md:116`). The stream accepts any counter and wraps to block 0, which is Poly1305's one-time key block, and a short key reads past its end: both measured, `records/lenses/problems.md` PRB-115 ⚑ **2026-10-14, CP-44, against CP-38.** This cell's requirement 3 reads in the form `K15` fixes; `K15` closed into E205 (CP-38). Whether ChaCha20's second form, written from RFC 8439 §2.1 to §2.4, is built is `records/author-calls.md:733`, `unreviewed`, and this cell does not settle it ⚑ **2026-10-14, CP-45, against `records/author-calls.md:708` (a).** Requirement 2 counts met at the typed entries; the internals are a named limit until `enforcement/N54`. PRB-115 is fixed at run time (`2e20161`), and K57 types it. The words are owed at `Bits 32` through E245, waiting on `K71`, placed by K57's revisit against K66. The cell's `:76-80` and `:125-128` are now `rounds` at `lib/crypto/chacha.chiral:100-104` and `chacha-block` at `:150-155`. ⚑ **2026-10-15, CP-70.** ChaCha20's words move to `Bits 32` inside this element: `rotl` at literal counts, wrapping `add`, key and nonce by guarded `load-le 32` (E250), the block by `store-le 32`, `St` renamed `ChaSt`. Requirement 5 binds it under `records/author-calls.md:715` (narrowed): 5,776 B a block, the cells `emitted-speed/X1`-`X3`'s under `K20`'s law, the bytes `memory-discipline/M4`/`M8`'s. ⚑ **2026-10-15, CP-73 and the DESIGN audit.** `records/author-calls.md:733` dissolved: no second form; libsodium's vector at 0xfeffffff, the counter law over 32 bits and five OpenSSL-minted blocks join the gate, with a row that a forged short key or nonce at `block-init` ends through E176's routine; sixteen mutants. Minted as E253. | modes | primitive | bind | 1, 2, 3, 7, 8 | specced | `E253` |
| `crypto-primitives/K58` | the ChaCha20-Poly1305 AEAD of RFC 8439 §2.8. **The problem it solves**: one seal that hides and authenticates under a 256-bit key and a 96-bit nonce, on the pair's two assumptions and none of Keccak's. Its one-time key is ChaCha20's counter-0 block (`lib/crypto/poly1305.chiral:209-210`), so the composed tag's bound is Poly1305's with ChaCha20 standing in as a PRF: AEADLIMITS:486-498 gives the integrity advantage v(L+1)/2^103 as a reduction to Poly1305, and the composition analysis it rests on (AEADLIMITS:942-944) holds no pin, `KP1`. The row holds the built composition to this arc's requirements. **The nonce** comes from `K30`'s cell: RFC8439:996-999 makes it unique under one key and never random, RFC8439:1430-1433 states what a repeat loses, and today the seal takes it from its caller (`lib/crypto/poly1305.chiral:217-225`). **The key** is under `K36`'s index (E214), its ciphertext and tag indexed by the key's binding and the domain. **The limits** are stated numbers: the cap on failed verifications from AEADLIMITS:500, set against `K30`'s question 3 on forgery per key, and P_MAX at RFC8439:1212-1213. **The tag check** is constant time, RFC8439:1477-1479, which `te-fold` shapes (`lib/crypto/poly1305.chiral:232-239`) and `K54` checks. **Requirement 1**: the translation `docs/translations/aead-chacha20-poly1305.md` is `draft` with its known-gaps slot UNRUN (`:22`), and it owes that slot and `pipeline-audit` at TRANSLATE level. **Requirement 3**: RFC 8439 §2.8.2 and Appendix A.5 as declared data under `K24`. `N1` built the composition; `K58` moves `aead-seal` and `aead-open` onto `K55`'s record and `K57`'s typed key and nonce, landing after both (`records/author-calls.md:714`) ⚑ **WIDENED 2026-10-04, CP-33.** This AEAD does not commit to its key: a ciphertext and tag that verify under two chosen keys can be built, from memory and unpinned, the partitioning-oracle literature `records/findings.md:2808` lists unfetched. So no lock that `key-custody/KC14` makes rests on this AEAD alone, and where one does, `K19`'s key-commitment candidates apply here. Research owed: `KG2` ⚑ **2026-10-04, CP-34, against `docs/arcs/parts/crypto-primitives-K58.md` §5.** Both pins this cell calls owed now exist. FD-102 (`records/findings.md:3760`) pins the composition analysis and answers `KP1`: under a ChaCha20-block key the bound is the block function's PRF advantage plus Poly1305's term, single-user in the standard model, so the unconditional reading holds of the bare hash alone. FD-101 (`records/findings.md:3737`) pins the absence of key commitment, CMT-1-insecure by three sources, and answers `KG2` for this AEAD ⚑ **2026-10-14, CP-44, against CP-43 and `records/author-calls.md:714`.** This cell left the build with `N1` and cited the seal at `:213` and `te-fold` at `:223-230`; PRB-115's fix (`2e20161`) moved them to `:217-225` and `:232-239`. Under `:714` (a) `K58` rewires the two entries (`docs/arcs/parts/crypto-primitives-K58.md` §4 Shape A part 5). Open calls on the row: `:715`, requirement 5's allocation floor, whose options (a) and (c) move the mint packet; and `:733`, widened to the composition, which holds the composition's second form (`K58.md` §5 Q17). Both `unreviewed` ⚑ **2026-11-22, from `K55`'s revisit (CP-85, FLAG K55-F1), homed here.** `E246`'s one-use claim for the Poly1305 key rests on a premise no row owned: the session key reaches ChaCha20 at counter 0 only through `otk-chacha0` and `otk-chacha0-open`. Today a raw `chacha-block` call recomputes the seal's tag, and `chacha-xor` from counter 0 leaks the MAC key as keystream (probes P8, P9, `docs/arcs/parts/crypto-primitives-K55.md` §8). This row's AEAD and `K57`'s typed entry (`E253`) owe the refusal: the stream entry starts at counter 1, and counter 0 is reachable through the one-time-key generator alone ⚑ **2026-11-22, CP-98, against `docs/arcs/parts/crypto-primitives-K58.md` §8 (`docs/arcs/parts/crypto-primitives-K58.md:778-913`).** `E253`'s audited SPEC now holds the refusal (both entries at `[1, 2^32)`, block 0 through `cha-block0` alone); this row's half is part 5, which removes `pl-otk` and takes the one-time key from `E246`, at commit 7 of 8 in the buildable order, before `E253` step 4 and after `K30`'s token. `records/author-calls.md:733` is `dissolved` (`docs/decisions/decision-chacha20-second-form.md`), so Q17 is closed; the design stays `blocked` on `records/author-calls.md:715` alone | modes | law | bind | 1, 3, 4, 8 | designed | `unminted` |
| `crypto-primitives/K59` | Shamir over GF(256). **The problem it solves**: a secret split so any k of n shares rebuild it and fewer than k learn nothing, a bound that rests on no computational assumption once the polynomial's coefficients are uniform and drawn fresh for each split. `native-protocol/N7` owns the build (`docs/arcs/native-protocol-arc.md:66`), and no module exists in `lib/`. The row holds it to this arc's requirements. **Its coefficients** are `K55`'s one-time key material from `K18`'s source (requirement 4); what reused coefficients leak across two splits is `KP3`'s to pin. **Its field arithmetic**, multiplication and inversion in GF(256), is a named site of `K54`, and a log or exponent table indexed by a secret byte is the form `K54` refuses. **Requirement 3**: the field's laws over all 65,536 pairs, a table form against a carry-less form reduced by the field polynomial, a published vector set, which `KP3` finds or reports absent, and mutants that must go red, a wrong reduction polynomial, a share at index zero, and a rebuild from k − 1 shares. **Requirement 8**: a share indexed by the split it came from under `K36`'s index, so shares of two splits do not combine. Requirement 1: a translation before the module. Build ownership is unchanged: `N7` builds it ⚑ **WIDENED 2026-10-04, CP-33.** The row splits and rebuilds and holds no defence against a bad share. Naming a tampered share is `K61`, and refreshing shares a device missed is `K62`; both consume this row's field and its split index ⚑ **BUILT 2026-10-08 (E220, `6cea452`, `cf8d736`).** `lib/crypto/prim.chiral` holds the masked multiply, which reads bit 8 of 283, and `lib/crypto/shamir.chiral` holds split and join with every refusal a value. Phase 42 is `tools/test/shamir.sh`, judged by `prog/gate-shamir.chiral`: 38 rows. They cover the TSSDRAFT table differential on all 65,536 pairs, the laws over 2^24 triples by lookup, k = 2 secrecy, and TSSDRAFT §9 read in place. Mutants M-11D, M-101, M3, M-X0, M-K1 and M-DUP are each killed on a pinned red set. Owed: the pin digest (`K24`, `records/author-calls.md:700`); constant time (`K54`); the split brand (E214) ⚑ **2026-10-14, CP-49.** Requirement 5 binds it under `records/author-calls.md:715` (narrowed: every kernel a target links, Shamir included, allocates zero per added block). Measured: join and split allocate quadratically in the secret's length, the arithmetic 0 B; E220's SPEC step 6 pins the gate row now, step 7 writes the output in place and waits on `memory-discipline/M8` and its blocking `M9` (PRB-117). | combine | law | new | 1, 3, 4, 5, 8 | built | `E220` |

### The research these rows owe

One `research` run each, serial, one `FD` row each. The attributions below are
from memory and their pins are owed.

| # | question | serves |
|---|---|---|
| KP1 | Poly1305's forgery bound as published: Bernstein, 2005, *"The Poly1305-AES message-authentication code"* (RFC8439:1500), whether the bound per message length holds unconditionally for a uniform one-time key, and what it becomes when the key is a ChaCha20 block, from the composition analyses AEADLIMITS cites for single and multiple users (AEADLIMITS:936-944) | `K56`, `K58`, `.planning/CRYPTO-MODEL.md:48` |
| KP2 | the best published attack on reduced-round ChaCha: rounds reached, data and time, from the work RFC 8439 cites (`[LatinDances]`, `[LatinDances2]`, `[Zhenqing2012]`, RFC8439:1542-1600) and what followed it, and the margin it leaves at 20 rounds | `K57` |
| KP3 | Shamir's scheme: the 1979 paper's statement of perfect secrecy, what coefficients reused across two splits reveal, and whether a published vector set exists for splitting over GF(256), with its field polynomial | `K59` |

## Roster, rows added 2026-10-04, the custody layer and code trusted by digest

The author's direction of 2026-10-04 holds: *"we're trying to cover all
primitives for crypto security full round"* (§Roster, rows added 2026-10-04,
the pair, the one-time key and Shamir). A read-only sweep of the stack then
listed the primitives the custody layer and trust in code use with no K row,
and `.planning/DISPATCH-QUEUE.md:770` records it as this run's trigger. Each row
below names the problem, the candidate solves with the assumption each makes,
and what the tree already holds. Five existing rows held part of the sweep and
are widened in place under ⚑ lines: `K19` (key commitment), `K34` (the factor
answer and the inner-primitive condition), `K35` (the register root and the key
chain), `K55` (KC31's masks) and `K58` (no key commitment), with `K59` pointing
to `K61` and `K62`. The §Coverage paragraph at `:292-293` that read the
reproducible-build consensus as no primitive carries a ⚑ line. Record
`records/crypto-primitives.md` CP-33.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K60` | the check at unlock. **The problem**: a value stored to refuse a wrong recombination, `commit(key, binding) = c` at B8 (`.planning/KEY-STALL-CONTENTS.md:78`; `key-custody/KC20`, `KC31`, `docs/arcs/key-custody-arc.md:301`, `:312`), lets whoever holds storage test a guess offline. Where a factor is a password, its mask, the challenge `r` and `c` together give a test per guess at the factor's entropy, so the check is an offline guessing oracle and the factor's strength is the cost per guess alone. `key-custody/KC39` put the same check per share as T3's rung (`:320`), and `records/author-calls.md:617` moves share integrity to each share's seal, which is the same oracle at a smaller grain. Candidates: the check under a key the stall holds in registers and the attacker of storage lacks, a tag under `K19` in place of an unkeyed commitment, which assumes register custody (`key-custody/KC62`); the password factor costed by `K34` so each guess pays its memory and time, which assumes the attacker's hardware is priced; no check value at all, a wrong key detected only by the first seal that fails, which assumes a failing open leaks nothing a check would not; and the check placed behind the ceremony's other factors so a password is never tested alone, which assumes at least one factor of full entropy present. It is not `K50`: that commitment is to a public value and binds a publisher, and this one guards a secret. Requirement 6 holds, since the check names no user, and requirement 8 indexes the check by its key and binding. Research owed: `KG1` | modes | decision | new | 1, 7, 8 | designed | `unminted` |
| `crypto-primitives/K61` | a share that is wrong. **The problem**: a tampered or corrupted share rebuilds a wrong secret under `K59`, and recombination alone neither detects it nor names it. `key-custody/KC2` asks for robust decoding that names a tampered share and the count tolerated (`docs/arcs/key-custody-arc.md:283`), and `docs/decisions/decision-quorum-store.md:44-45` keeps verifiable sharing as residue owed its own row. Candidates: robust decoding as Reed-Solomon error correction over `K59`'s field, which corrects up to `(n - k)/2` bad shares with no added data and assumes enough honest shares present, from memory and unpinned; each share sealed in its own compartment so a changed share fails its own seal, the session's reading at `records/author-calls.md:617`, which assumes the seal binds the share's id, version and place (`records/findings.md` FD-72 surface 2) and leaves rollback to `key-custody/KC47`; and verifiable secret sharing, which lets a holder check a share against the dealer's public commitments. Classic VSS rests on discrete log, Feldman's on its hardness and Pedersen's on its binding, both from memory and unpinned, and Shor breaks it (`.planning/CRYPTO-MODEL.md:45`), so a post-quantum VSS rests on hash commitments or lattices and is `KG4`'s to find. Requirement 8 indexes a share by its split under `K36`, which `K59` already states. Research owed: `KG4` ⚑ **2026-10-04, CP-34.** *"Recombination alone neither detects it nor names it"* holds at exactly k shares. With surplus shares, `N7`'s `sh-agree` detects one corrupted share among k ≥ t + 1, inside the base subset or outside it, without naming it (`docs/examples/N07-shamir-gf256.md:267-285`, gate rows G9 and G10 at `:351-352`; `docs/arcs/parts/crypto-primitives-K59.md:299-303`). Naming is what this row's candidates add | combine | decision | new | 1, 3, 8 | designed | `unminted` |
| `crypto-primitives/K62` | refreshing shares. **The problem**: B9 reseals under a fresh key, challenge and masks at every open (`.planning/KEY-STALL-CONTENTS.md:79`), which kills a share held on another device at the first open it missed, `key-custody/KC9` and `KC55` (`docs/arcs/key-custody-arc.md:290`, `:336`). A refresh that keeps the secret and changes every share also bounds what a slow attacker gathers across epochs. Candidates: proactive secret sharing, each holder adding a fresh sharing of zero, which keeps the secret and assumes the holders present at the refresh, from memory and unpinned; re-dealing from the recombined secret inside the ceremony (`key-custody/KC82`), which assumes the secret whole there and every holder reachable; and a reseal that keeps the shares and changes only their seals and masks, which keeps a missed device's share valid and assumes a share's exposure is not what the reseal guards. Each fresh sharing draws `K55`'s one-time coefficients from `K18`'s source. Requirement 6 holds: a holder is a place or a device and never a user. Research owed: `KG5` ⚑ **BUILT 2026-10-08 (E221, `abe9167`, `9ba82c5`).** `lib/crypto/shamir-refresh.chiral` holds `RShare`, an E220 share under a run-time split index. It also holds `sr-join`, plus `sr-refresh`, whose set is quantity 1 and whose index must climb, and `sr-reissue`, Lagrange at the holder's x. Every refusal is a value. Phase 43 is `tools/test/shamir-refresh.sh`, judged by `prog/gate-shamir-refresh.chiral`: 22 rows checked against TSSDRAFT EXP and LOG by lookup. Mutants M-OLDIX, M-CLIMB, M-WX, M-X0, M-MIX, M-STALE, M-KEEP, M-LIN and M-REUSE are each killed on a pinned red set. Owed: the ω-holder limit (PRB-113); the brand (E214); shares of zero (N8, K40, `KG5`); constant time (`K54`) | combine | decision | new | 1, 4, 8 | built | `E221` |
| `crypto-primitives/K63` | the audit record's chain. **The problem**: `key-custody/KC74` holds an append-only record of every grant, revocation, ceremony and shred, each entry chained to the one before by a digest over the permutation and sealed under a working key with a 16-byte tag (`docs/arcs/key-custody-arc.md:498`), so a removed or altered entry shows. A chain detects a change inside it and not a truncation at its end or a whole record replaced, and an attacker who takes the working key can rewrite every entry after it. Candidates: a hash chain under `K4` anchored outside the record, which `KC74` already names (`KC82`'s RQ2), and assumes the anchor out of the attacker's reach; forward-secure sealing, each entry's key derived one-way from the last and the last erased, so a key taken today forges no earlier entry, Schneier and Kelsey's and Ma and Tsudik's, named and left unfetched at `records/findings.md:2808`, which assumes erasure is real; and a tree over the record (`K6`), whose root a witness holds and whose inclusion and consistency proofs `K42`'s transparency log shares, which assumes an honest witness or copies held by independent writers (T1). Requirement 6: an entry names a key, a capability or a ceremony and no user, and whether an entry names a person is `KC74`'s and the user model's. Requirement 8 indexes each entry's seal by the record and its position. Research owed: `KG6` ⚑ *2026-11-22: the design is `audited` after its DESIGN audit and re-audit (`docs/arcs/parts/crypto-primitives-K63.md:1101`) and minted as `E415` (`docs/elements/ledger.md:668`). Its build waits on `key-custody/KC17`'s opener, `key-custody/KC81`'s sealing call and carrier with the state written after its frame, `E216` step 4, `E244` steps 3 and 4, `E207`'s three arms, `K30`'s site for a key that seals once and `E84`'s builder, with the memory rung on `KC18`, `CU4` and `K68`, the per-frame region on `E82` and the store's census on `enforcement/N54` (`docs/arcs/parts/crypto-primitives-K63.md:1201-1208`).* | modes | primitive | new | 2, 8 | minted | `E415` |
| `crypto-primitives/K64` | the layered seal: the outer layer, the compartment and the datum. **The problem**: `key-custody/KC86` encrypts memory and storage under a root recombined only in a ceremony, with each compartment key wrapped by its parent and each block sealed with a tag bound to its compartment, index and version (`docs/arcs/key-custody-arc.md:612`; `.planning/ENCRYPTION-MAP.md:178-189`); `key-custody/KC56` seals a compartment whenever no view is open (`:337`); and `ownership-and-trust/O13` weaves derive, decrypt, verify against a root and re-encrypt per datum, with `O14` deriving every per-datum key from a register root (`docs/arcs/ownership-and-trust-arc.md:66-67`). The rows here hold each part, `K19`'s seal and wrap, `K35`'s derivation, `K36`'s index and `K6`'s tree, and none states the composition: what a block's seal binds, what a wrap binds, how a version reaches a block so a block rolled back to an older valid seal is refused (`records/author-calls.md:619`), and what each layer costs per access. Candidates: per block an AEAD under the compartment key with compartment, index and version as associated data, which assumes a nonce never repeats under one key (`K30`) and leaves rollback to a keyed tree over the blocks whose root's version sits in the unlocker (`.planning/ENCRYPTION-MAP.md:187`); a wide-block cipher per sector with no tag, length-preserving as `K26` is, which assumes integrity carried elsewhere; and a key per datum derived from the register root (`K35`), which assumes the derivation runs in registers each access. Requirement 8 is the whole row: a block opens only under its compartment's key, index and version. Requirement 6: a compartment is a place, and a user is the key chain's parent in `KC86`'s words, never a type here. Requirement 5 prices each layer per access against the 4 KB floor. Research owed: `KG7` | modes | law | new | 2, 5, 8 | designed | `unminted` |
| `crypto-primitives/K65` | code trusted by its digest. **The problem**: a binary is trusted because its digest matches a pinned one, as `enforcement/N36` pins the R6 base binaries by hash (`docs/arcs/enforcement-arc.md:590`), and because N independent rebuilders derive the same digest, the reproducible-build consensus of `.planning/RUNG2-MICROVM-MAP.md:257-260`. Both rest on a digest a builder cannot collide: a builder who finds two binaries with one digest has a benign one rebuilt and agreed on and ships the other. Today the tree pins with sha256 as tooling, and no row holds which digest carries that trust, at what length or what a pin binds. Candidates: `K50`'s 64-byte commitment over the binary, at 256-bit collision resistance, which assumes the permutation; a tree mode over the binary (`K6`) so a part is checked alone; and the agreement itself signed under `K8` and `K9` by each rebuilder, so the consensus is a set of signatures over one commitment, which assumes rebuilders independent and their keys bound to them (`K42`). Requirement 6: a rebuilder is a key and never a user. Research owed: `KG8` | assurance | law | new | 2, 3 | designed | `unminted` |

### The research these rows owe

One `research` run each, serial, one `FD` row each. The attributions in the
rows above and in this table are from memory and their pins are owed.

| # | question | serves |
|---|---|---|
| KG1 | a stored check beside a secret recombined from factors: published designs that keep such a check from being an offline guessing oracle when one factor is a password (password-hardening services, keyed checks under hardware, checks omitted and failure found at first use), and what each assumes | `K60`, `K55`, `K34` |
| KG2 | key-committing AEAD: whether the Keyak duplex as published commits to its key and associated data, whether ChaCha20-Poly1305 does not, the partitioning-oracle work, and the published transforms that add key commitment with their costs | `K19`, `K58`, `key-custody/KC1`, `KC14` |
| KG3 | memory-hard functions: Argon2, scrypt and Balloon hashing, what each proves of memory hardness, which can run over a sponge or a permutation, and what Argon2 imports in BLAKE2b and scrypt in Salsa20/8 and PBKDF2-HMAC-SHA256 | `K34` |
| KG4 | a bad share in threshold sharing: robust decoding by error correction, its bound, and verifiable secret sharing that rests on no discrete log, built from hash commitments or lattices, with what each costs per share | `K61`, `key-custody/KC2` |
| KG5 | proactive secret sharing: refreshing every share while keeping the secret, the holders it needs present, and how a holder that missed a refresh rejoins | `K62`, `key-custody/KC9`, `KC55` |
| KG6 | tamper-evident logs: hash chains, forward-secure logging (Schneier and Kelsey; Ma and Tsudik), and Merkle-tree logs with consistency proofs, with what each detects of truncation and rewrite | `K63`, `key-custody/KC74` |
| KG7 | layered storage encryption with integrity and rollback protection: per-block AEAD with block identity as associated data, wide-block per-sector ciphers, and keyed trees over blocks, with the published systems' costs per access | `K64`, `key-custody/KC86` |
| KG8 | reproducible builds and binary transparency: what digest each published practice pins, how agreement among rebuilders is recorded, and what a builder who can collide the digest defeats | `K65`, `enforcement/N36` |

`KG2` runs first, since `key-custody/KC1` waits on it and `KC14`'s lock rests
on its answer.

Requirement 1 gains `K60`, `K61` and `K62`; requirement 2 gains `K63`, `K64` and
`K65`; requirement 3 gains `K61` and `K65`; requirement 4 gains `K62`;
requirement 5 gains `K64`; requirement 7 gains `K60`; requirement 8 gains `K60`
to `K64`. Every new row produces or checks a keyed output or a digest, so
requirement 6 binds each (no user, principal or permission type enters a
module, `K17`) and requirement 8 binds every keyed one (its output indexed by
key and context, `K36`, E214). In §Core and stranger seam all six sit in the
core: `K60` to `K64` beside the custody interfaces, `K65` beside the rules and
gates. None is on the seam, and none brings new mathematics.

**Conditional, no row today.** `K34` adopts no construction, so the inner
primitives Argon2 or scrypt would import, BLAKE2b, Salsa20/8 and
PBKDF2-HMAC-SHA256, are owed rows only if it adopts one (`K34`'s ⚑). X25519 and
the Curve25519 field are owed a row only if `records/author-calls.md:659`'s
combiner keeps a classical leg; that call is `unreviewed`, and the tree has no
elliptic-curve group today. **Closed by ruling, no row owed:** BLAKE2s, closed to
the machine's own hash at `records/author-calls.md:79`; Ed25519, dead under Shor
(`.planning/CRYPTO-MODEL.md:46`); SPAKE2, AES and TRESOR, Ascon and the SHA3
variants, each closed by ruling as the sweep records at
`.planning/DISPATCH-QUEUE.md:770`. **External, not built
here:** SEV, FIDO2 `hmac-secret`, TOTP and ORAM. **Tooling, no adversary:** the
sha256 pins in `.planning/sources/*.meta`, md5, and FNV-1a block ids; where a
pin carries trust in code it is `K65`'s.

### Owed outside this arc

Reported here and written nowhere else.

- **`key-custody`.** `KC31` keeps masks over factor answers
  (`docs/arcs/key-custody-arc.md:312`) and `KC20` checks a commitment at
  unlock (`:301`); both owe a reading against `K55` and `K60`, and `KC42`
  against `K34` for a password factor. `KC14`'s lock owes `K19`'s and `K58`'s
  key-commitment note through `KC1`. `KC74` names *"a digest over the
  permutation"* (`:498`), which is `K63`; `KC86` and `KC56` compose `K64`.
- **`native-protocol/N7`.** Shamir's build gains `K61` and `K62` as consumers,
  `docs/arcs/native-protocol-arc.md:66`.
- **`enforcement/N36`.** Its pin by hash is `K65`'s digest
  (`docs/arcs/enforcement-arc.md:590`); which digest the pin uses is that
  row's design.
- **`ownership-and-trust/O13`, `O14`.** The weave and the register root compose
  `K64` and `K35` (`docs/arcs/ownership-and-trust-arc.md:66-67`).

## Roster, rows added 2026-10-14, the spelled-width family, the held weights and the size class

`records/author-calls.md:668` was ruled on 2026-10-14, the author delegating
the call (*"you get it"*) and the session taking option (a): the `Bits n`
family owns the 64-bit rotate as one of its operations, and the family takes its
roster rows first, on this arc beside `K2`, its first consumer. `:626`, ruled
2026-10-03, puts width, byte order and the secrecy label on the family and owes
a row for the family and one per expansion where it is its own. The queue's
2026-10-14 block lists the crypto-direct asks that no other arc holds
(`.planning/DISPATCH-QUEUE.md:827`): the family, Shamir's held weights, the size
class and `K19-R1`. Record `records/crypto-primitives.md` CP-40.

The family takes three rows because its consumers wait on three different
things. `E205` steps 2 to 5 need the type and its operations, and nothing else
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:164-189`). `E206`'s
byte layer needs the lane load (`docs/elements/specs/E206-keccak-sponge-SPEC.md:74`).
The label waits on queue row `GS2` (`docs/arcs/parts/crypto-primitives-K54.md:71`).
One row would hold the permutation behind the grade decision.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K66` | the `Bits n` spelled-width family: the type and its operations. **The problem it solves**: a Keccak lane is a 64-bit pattern, and the tree has only `I64`, a signed value whose prelude carries sixteen operations and no rotate (`lib/prelude/prelude.chiral:36-39`), so a lane's width is a fact about the code and never about its type. `records/author-calls.md:626` rules the family: a hex or binary literal's width is its digit count, leading zeros counted (`0x0000000000008082` is `Bits 64`), and decimal stays `I64`; bits carry no sign, and signedness lives in the operations (signed and unsigned compare, arithmetic and logical shift); no conversion is implicit, so zero-extend, sign-extend, truncate and the `I64` views are named operations and a width mismatch is a type error; arithmetic wraps at the width. `:668` adds the rotate, a primitive at the width. **The operations `E205` reads**: XOR, AND, complement, a shift at the width to place a constant's bits, and the rotate, with the fixture's samples as `Bits 64` constants (CP-39). **Widths**: the ones the canonical profile needs, 64 first, built so a width is added without a restructure (`:626` expansion 1). **Placement**: the type is the kernel's, raw layer and phase 1, before crypto in the author's order, and its lowering is `lowering-and-emit`'s (`:626`). The radix and the spelled digit count in the datum are `surface-syntax/SY6`'s, and until this row builds a hex literal is refused at type-check with a named reason. **Security condition**: a shift or rotate count is read from a public constant. UNS-54 lists a count among the routes to an observable that no document enumerates, and `KL1` pins whether it is one. **Waits on** `SY6` for a hex constant; the type, its operations and the `I64` views wait on nothing. `E205` steps 2 to 5 wait on it | representation | primitive | new | 2, 9 | specced | `E245` |
| `crypto-primitives/K67` | byte order at every load and store of `Bits n`. **The problem it solves**: a lane read from bytes is little-endian by the published definition, RFC9861:1174 *"is interpreted as a 64-bit word in little-endian format."*, and that order lives in a sentence, so a big-endian load round-trips on its own host and fails every published vector (`docs/translations/keccak-p.md:193`). `records/author-calls.md:626` expansion 3 makes byte order a named, typed operation at every load and store of `Bits n`, so each load and store names its order. **First consumer**: `E206`'s byte layer, the lane load of translation row 15 (`docs/translations/keccak-sponge.md:271`), which waits on the family (`docs/elements/specs/E206-keccak-sponge-SPEC.md:74`); then every module that absorbs bytes into the state. **Gate**: the published vectors through the load, with a byte-reversed load as the mutant red at the first vector, and store over load as the identity at each width. **Security condition**: a load's offset and length are public, the length route UNS-54 lists, `KL1`. **Waits on** `K66` | representation | primitive | new | 2, 3 | specced | `E250` |
| `crypto-primitives/K68` | the secrecy label on `Bits n`. **The problem it solves**: a secret lane is spelled as a public one, so nothing in its type stops it driving a branch, a memory index or a variable-time operation. `records/author-calls.md:626` expansion 4 puts a secrecy label on bits so that a secret drives none of the three, waiting on the grade decision. `K54`'s design lists the carrier as unbuilt, *"a secrecy label on `Bits n` after GS2"* (`docs/arcs/parts/crypto-primitives-K54.md:71`). **The carrier waits on queue row `GS2`**, the decision that supersedes `docs/decisions/decision-grade-factors.md`, and `GS2` waits on `GS1`. This row states what the label must refuse and leaves its carrier to `GS2`. **What the label must reach**: the three sinks `K54`'s Shape A names (`docs/arcs/parts/crypto-primitives-K54.md:125-165`), and the routes UNS-54 lists that no document enumerates, which `KL1` and `KL2` pin before this row is designed. Under requirement 9 the label is a grade in and out of a signature, and composition takes the weaker. **Waits on** `K66`, `GS2`, `KL1` and `KL2`. `K54` reads it ⚑ *2026-11-22, `crypto-primitives/K63` (`E415`): the audit record's `work` leaves the step's `Node`, `K_i`, `M_i` and the unkept tag `t_i` as plain `Bytes` in no key type, which `key-custody/KC18`'s shred does not reach. Their wipe inside `work`, the eager wipe of a live scope, is owed here with `custody-executes/CU4` (`docs/arcs/parts/crypto-primitives-K63.md:453`, `:803-805`).* ⚑ **2026-11-23, `records/author-calls.md:831` ruled (c).** The bare word `end` is kept by neither the sponge nor the duplex and stays free; closing a linear state that held secret-derived bytes, with its wipe, is this row's to define, and the word is its to take if that closing is one primitive | assurance | law | new | 9 | open | `unminted` |
| `crypto-primitives/K69` | Lagrange weights held per public factor set. **The problem it solves**: a join's weights at zero read only the shares' public x values (`lib/crypto/shamir.chiral:18-20`), so under one factor set, `key-custody/KC83`'s, every join recomputes the same t weights. `E220` computes them once per join and spends t products per byte (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:63-67`), which gains §Needed and unrostered's `t²` to `t` (`:825-831`) inside one join. This row holds them across joins, computed once per factor set and looked up by that set's x values, so a join under a held set takes no inversion. **Goal**: a ceremony that joins under one `key-custody/KC83` factor set spends less time per join than `sh-join` as built (`lib/crypto/shamir.chiral:179-196`), by the weights' share of it. Requirement 5's terms are allocation and resident bytes, which this row spends, and `KC83` states no time term, so the goal is the consumer's as the row reads it. **Saves** each join's inversions and the products that build its weights, `unmeasured`. **Costs** t bytes resident per held set, against requirement 5's floor. **Security condition**: the held weights read x alone and are public; a set is found by its own x values, so a weight set never reaches a join under another set; and each product of a weight with a secret byte stays a `K54` site, as at `K59`. **Consumer**: `key-custody/KC83`. **Build ownership** stays with `native-protocol/N7`, as for `K59` ⚑ **CLOSED 2026-10-14 on a measurement, record [[records/crypto-primitives]] CP-47.** The saving read `unmeasured`. One fixed set of shares of a 32-byte secret, joined 20001 times in three runs each: the join costs 6.1, 10.5 and 22.5 µs at t = 2, 3 and 5, and the same per-byte work over weights held before the loop costs 4.7, 6.1 and 8.6 µs, so holding the weights (`lib/crypto/shamir.chiral:141-159`) saves 1.4, 4.5 and 13.9 µs, 23, 43 and 62 percent of the join. Each share a ceremony's join reads is opened from its own seal first (`records/author-calls.md:617`, `docs/arcs/key-custody-arc.md:312`), and one `aead-open` of a 33-byte share costs 14.8 µs (`lib/crypto/poly1305.chiral:245`), so the saving is 4, 8 and 14 percent of the t opens and the join. A ceremony runs those joins once per bundle key with the person's factors present (`docs/arcs/key-custody-arc.md:301`, `:551`), and a password factor spends a memory-hard derivation by design (`K34`). No requirement or consumer holds a time budget that 14 µs per join reaches, and each held set costs resident bytes against the floor. A consumer that joins on a per-hop or per-parcel position reopens the row | combine | primitive | new | 5 | closed | `—` |
| `crypto-primitives/K70` | size-class padding of a message's plaintext before the seal. **The problem it solves**: a sealed message's length follows its plaintext's, so a length that tracks content reveals it. `K49`'s fence pads such a length *"to a typed size class before the seal"*, and no row builds the pad. Storage pads bundles and compartments, `key-custody/KC29` and `KC59` (`docs/arcs/key-custody-arc.md:310`, `:340`), and `K26` fixes one payload size on the wire; nothing pads a message's plaintext (§Needed and unrostered, `:815-820`). **The obligation**: the plaintext padded to the next class of a class set the profile fixes, inside the seal so the padding is authenticated, removed only after the tag verifies, with the class carried in the padded value's type. **Prior art**: Padmé, whose leak is O(log log M) bits at an overhead of at most 12% (`records/findings.md` FD-85 §7, `:3437`), and FD-96 (`KO5`) on padding beside compression. **Costs** the padding to the next class on every message, and the class's own leak, which `K49`'s cell prices at log2 of the class count per packet. **Security condition**: removal reads the class and the plaintext length inside the opened value and branches on nothing else secret, a `K54` site; no entry takes a class set. **Consumer**: `K49` | modes | primitive | new | 7 | designed | `unminted` |

⚑ **2026-10-14, CP-44.** This read the five inverses as held, no row, pending
`records/author-calls.md:674`. `:674` is ruled, option (a) refined: the
inverses take their own module under `lib/evidence/`, row `K72` in
§Roster, rows added 2026-10-14, the family's lowering and the inverses.

### The research these rows owe

One `research` run each, serial, one `FD` row each. The attributions in `KL1`
and `KL2` are from memory and their pins are owed.

| # | question | serves |
|---|---|---|
| KL1 | the routes from a secret bit to an observable inside the program, as published constant-time and information-flow work lists them: (a) which operations each tool treats as a sink beyond a branch, a memory index and a variable-time instruction, among them a shift or rotate count, a division, a length, an allocation size and a loop trip count (ct-verif, FaCT, Jasmin, Binsec/Rel); (b) how an early return, a refusal arm or diagnostic text that depends on a secret is modelled, and what the declassification formulations admit; (c) which compiler or emitter transformations are published to turn branch-free source into a branch, and which preservation results cover them | `K54`, `K66`, `K67`, `K68`, UNS-54 |
| KL2 | the routes below the program: (a) a register-held key spilled to RAM, swap or a core dump, and the limits of published register-only key designs, against `key-custody/KC62`'s rule; (b) data-dependent power read through frequency scaling, Hertzbleed and its follow-ups; (c) speculative execution past a bounds check, and the speculative constant-time models that widen the sinks | `K54`, `K68`, UNS-54 |
| K19-R1 | pin XKCP's `tests/UnitTests/testKeyakv2.inc` at `a41913e`, the generator behind KEYAKUNIT's two global tags (KEYAKUNIT:114, :146), so `E244`'s gate row 9 covers multi-message sessions, long messages and every boundary, where KEYAKLAKEKAT is one 7-byte message (`docs/arcs/parts/crypto-primitives-K19.md:291-294`) | `K19`, `E244` |

`KL1` runs before `KL2`, since `K66`'s condition and `K67`'s read it.

Requirement 2 gains `K66` and `K67`; requirement 3 gains `K67`; requirement 5
gains `K69`; requirement 7 gains `K70`; requirement 9 gains `K66` and `K68`.
Requirement 6 binds each, since no user, principal or permission type enters a
module (`K17`). In §Core and stranger seam all five sit in the core: `K66` and
`K67` beneath the permutation beside `K2`, `K68` with the rules and gates beside
`K54`, `K69` under Shamir beside `K59`, and `K70` with the modes. None is on the
seam, and none brings new mathematics.

Four rows changed in place under ⚑ lines dated 2026-10-14: `K2` (step 1N on
`K24`, and steps 2 to 5 on `K66`), `K14` (admission in its own rows against
E205's module), `K15` (closed into E205) and `K19` (Lake alone, Π at 1, the
commitment through `E206`'s `derive`, its agent-tier ground re-cited).
Requirement 3, check 9 and §What each rung becomes drop the bit-indexed form.
The two bullets of §Needed and unrostered that `K69` and `K70` take carry a
⚑ line each.

### Needed and unrostered

- **Shaped bit vectors.** `records/author-calls.md:626` expansion 2 types the
  Keccak state's lanes by shape, so a lane-index mix-up is a type error. At
  Keccak `K2`'s named lanes meet it by form: `E205`'s `KeccakSt` is 25 fields of
  `Bits 64` named by coordinate, with no index
  (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:167`). A general
  shaped type has no consumer on this arc, and no row holds it.

## Roster, rows added 2026-10-14, the family's lowering and the inverses

`K66` minted as `E245` (`7596134`), and its DESIGN audit puts the family's
lowering on a roster before `E245`'s SPEC
(`docs/arcs/parts/crypto-primitives-K66.md:304`, §7). The design and `:626`
name `lowering-and-emit` as its home; the queue's 2026-10-14 block puts the
lowering on this arc, as crypto-direct work whose only consumer is `K66`
(`.planning/DISPATCH-QUEUE.md:836`). `records/author-calls.md:674` was ruled on
2026-10-14, option (a) refined, and places the permutation's five inverses in a
module of their own. Record `records/crypto-primitives.md` CP-44.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K71` | the `Bits n` family's lowering. **The problem it solves**: `E245` types a lane as `Bits 64` and gives it a rotate, an unsigned compare and a complement, and the closed `Op` sum holds none of the three (`lib/prelude/prelude.chiral:36-39`), so every run row of `E245`'s gate waits on a lowering no row holds, and `E205` steps 2 to 5 with them (`docs/arcs/parts/crypto-primitives-K66.md:304`). **The obligation**, from the design's needed-and-unrostered table: the width carried to erase, where it selects the instruction (`K66.md:189-190`), `op-parse` mapping each name to its `Op` (`lib/lowering/tal/erase.chiral:90-107`); `Op` constructors and their encoders for `rotl`, `rotr`, `ltu` and `leu`; `bnot` as `xor` with imm32 −1 (`lib/lowering/x64/mach.chiral:855`); the shift fixup at a non-literal count, so a closed count at or above the width gives the result `K66.md` §5 decision 5 fixes, beside the built `cl` and guarded imm8 forms (`mach.chiral:325`, `:335`, `:1025-1027`); and the masking arms below 64, which a second width reaches (`K66.md:383`). **The code** lives in `lib/lowering/`, which `lowering-and-emit` builds; this arc holds the row because its consumers are crypto's, `K66` and, at width 32, `K24` (`records/author-calls.md:734`), under the author's 2026-10-14 direction on the enforcement asks (CP-44). **Owed beside it**: the `emitted-speed/X8` revisit against `records/author-calls.md:668`, since X8 designs `rotl` and `rotr` as `I64` operations (`docs/arcs/parts/emitted-speed-X8.md:274`) and would be a second surface for one instruction (queue addendum row 11, `.planning/DISPATCH-QUEUE.md:834`); and an x86 pin for the `rol` and `ror` ModRM digits, which the tree lacks (`emitted-speed-X8.md:101-104`), or a gate row that convicts the swap (`K66.md:307`). **Security condition**: the lowering adds no branch and no secret-indexed access to a branch-free source, and a count stays the public constant `K66`'s decision 3 admits; which emitter transformations break that is `KL1` (c). **Waits on** `E245`'s type former. `E245`'s SPEC waits on this row, and the width carrier at erase is constrained by both (`K66.md` §5, §7) | representation | primitive | new | 2, 5 | specced | `E247` |
| `crypto-primitives/K72` | the typed inverse module, check 7's five inverses. **The problem it solves**: check 7 runs the permutation forward and back and asks for the starting state, and the backward steps exist nowhere in the tree (`records/author-calls.md:674`). `:674` rules them test-side, in their own module under `lib/evidence/` that imports no crypto module; `lib/crypto/` and `E205`'s gate hold none of them. **Typing**: each inverse is typed over the same `Bits 64` lane type as the step it undoes and indexed by that step, so a judge cannot pair one step's inverse with another; `:674` adds the step's secrecy label, which waits on `K68`. **Gate**: the law that each inverse after its forward step is the identity, one gate row per step on that step's own domain (the 32 row values, the 25 markers and the 1600 unit states, `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:213-214`), then the round trip; no checker in the tree proves function equality, so each law is a row. The mutants are check 7's, ρ⁻¹ rotating the forward way and the constants added in forward order. **Consumer**: `E205` step 5 (`E205` SPEC `:207-219`). **Owed outside this arc**: the load-time refusal of any non-judge module importing it, with `enforcement/N53` and `N54` (UNS-55, `records/lenses/unspoken.md:759`). **Waits on** `E245`, for the lane type | assurance | tool | new | 3 | specced | `E249` |

Requirement 2 gains `K71`, which carries the lane width to erase; requirement 5
gains `K71`, since a rotate as two shifts and an OR costs about 0.5 ns over
one bitwise operation and one at a computed count about 2.8 ns
(`docs/arcs/parts/crypto-primitives-K66.md:126-128`); requirement 3 gains `K72`. Requirement 6 binds both, since no user,
principal or permission type enters a module (`K17`). In §Core and stranger
seam both sit in the core: `K71` beneath the permutation beside `K66`, and
`K72` with the rules and gates beside `K38`. Neither is on the seam, and
neither brings new mathematics.

Eight rows changed in place under ⚑ lines dated 2026-10-14: `K55` (no squeeze
generator, the MAC on the counter-0 block alone, the AEAD's entries under
`K58`), `K58` (the rewiring under `:714`, the seal and `te-fold` re-cited,
`:715` and `:733` open), `K38`, `K47`, `K48` and `K51` (`K15` closed into
E205), `K56` (`:707`'s survivors) and `K57` (its second form at `:733`). The
note that held the inverses pending `:674` carries a ⚑ line.

## Roster, row added 2026-10-14, the Keccak state map

`K67`'s DESIGN audit (`docs/arcs/parts/crypto-primitives-K67.md` §7) finds a
second statement of FIPS202:17's byte-to-lane map owed by two elements: `E206`'s
step 1 holds a load, and `E244`'s SPEC leaves the choice to `K67`
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:59`). Two
statements of one map are two places to get it wrong, so the map takes a row.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K73` | the Keccak state map: a state's 200 bytes and its 25 lanes, lane `x + 5y` at byte `8(x + 5y)` (FIPS202:17; `docs/translations/keccak-p.md:85`). **The problem it solves**: `E206`'s byte layer and `E244`'s core each need the map, and each would state it. **Shape**: two defs beside `E205`'s `St`, absorb-by-XOR of `n` lanes from bytes at an offset and the read of `n` lanes back to bytes, over `K67`'s `load-le 64` and `store-le 64`. **First consumer**: `E206` step 1, then `E244` step 1. **Gate**: KECCAKIV1600:865 absorbed into the zero state equals `:868-872`, and the read gives `:865` back; the mutant takes lanes as `5x + y`, red at lane 1. Waits on `K67` ⚑ **2026-10-14, CP-60.** Four defs (`ks-xor-in`, `ks-xor-byte`, `ks-out`, `ks-out-xor`) in `crypto/keccak-state` over bytes, not two over lanes; `K67` is `E250`; each def's entry calls `K74`'s range guard under `records/author-calls.md:742` (dissolved, checked). Waits on `E250` and `K74` | permutation | primitive | new | 2, 3 | specced | `E251` |

Requirement 2 and 3 gain `K73`. In §Core and stranger seam it sits in the
core beneath the permutation, beside `K67`.

## Roster, row added 2026-10-14, the range guard

`records/author-calls.md:742` dissolved (`docs/decisions/decision-state-map-range-guard.md`, checked `714c0df8`, author veto open) to a guard at each of `K73`'s defs. The row sits on this arc by `docs/decisions/decision-primitive-with-consumer.md`: `K73` is its one consumer, and `:95` puts the class's routine in diagnostics and the judgment in enforcement, neither the guard.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K74` | the range guard: a pure operation over `I64` taking a limit, a position and a length. It returns the length when `0 ≤ pos`, `0 ≤ len` and `len ≤ lim − pos`, checked as four compares with `pos ≤ lim` ahead of the subtraction, so it cannot wrap when `lim` is negative (`K74.md` §3, §7), and otherwise ends through the bounds class's one fail routine, naming itself and the bound that failed. **The problem it solves**: `K73`'s four state-map defs take a byte position and length into a 25-lane state and a source, and a `(cat A)` module has no trap to call (`lib/ports/process.port:13-14`), so a request past byte 200 or past its source's end is cut short or dropped with no signal. The note puts the guard at each def's entry: the state range against 200, the source range against `(blen src)`. **Shape**: a prelude `extern`, `(range-guard lim pos len)` typed `(-> I64 I64 I64 I64)`, as `bget` and `bslice` (`lib/prelude/prelude.chiral:97-98`); its lowering is inline, four signed compares and an out-of-line jump as `n-bget`'s (`lib/lowering/tal/erase.chiral:163-165`), chosen by `K74`'s design (`docs/arcs/parts/crypto-primitives-K74.md` §5, decisions 1, 2 and 5). It returns the length, so a consumed guard stays under any future dead-code pass, `dead`'s drop of an unused prim (`lib/lowering/upper/optimize.chiral:170`) among them; the shipping path runs `fold` alone (`lib/lowering/compile-back.chiral:243-247`; PRB-122). It reads positions and lengths alone, public by `K73` decision 10. **First consumer**: `K73`. **Gate**: the in-range edges return their length (`pos + len` = `lim`, `len` 0, `pos` 0); `pos` −1, `len` −1 and `pos + len` = `lim + 1` each end with the class's line and status, naming the guard and the bound; a mutant per compare, red at its row; a row showing it survives the optimizer inside a def, read or unread, the unread case red under mutant M-DCE, `opt-tfns` running `dead` after `fold` (`K74.md` §5, the gate). Waits on `E176`'s fail routine's own commit, as `K67`'s load does (`docs/decisions/decision-bounds-trap-form.md:141-149`). ⚑ *2026-10-15, `K74`'s design and its audit: the predicate read "the subtraction taken after the first compare"; the shape read "its lowering is a `native-lib` call through `prim2lib-table` or an inline compare and out-of-line jump", "chosen after `E176`'s SPEC settles `E204`'s closed library against the class's routine", and "so the optimizer's drop of an unused prim ... cannot remove it"; the gate's survives row read "inside a def whose result is used"; no name was given* | permutation | primitive | new | 3, 5 | specced | `E252` |

Requirements 3 and 5 gain `K74`. In §Core and stranger seam it sits in the core beside `K73`.

## Roster, row added 2026-11-18

One row, opened by the minor-hole triage of `records/lenses/problems.md` for problem rows no roster row owned. Appended here so no cited line above moves.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K75` | REACH-MODEL §4 and §11 corrected against FD-46 and the model's own walkthrough, then `K31` and `K9` re-read. §4 rests anonymity on Tor v3 client auth, which FD-46 scores as identifying and linking (PRB-96); §11 says the signature never touches the fetch path, yet every first fetch verifies one, and `K9` sizes against publication alone (PRB-97). `.planning/REACH-MODEL.md` is agent-tier and no row takes its prose, so this row carries the edit and the re-read of the two rows that inherit from it. Owns PRB-96 and PRB-97; opened 2026-11-18 by the minor-hole triage | asymmetric | decision | new | 1, 6 | open | `unminted` |
| `crypto-primitives/K76` | the blob reader reads the marked arrow heads. `lib/evidence/blob-owner.chiral:331` (`E219`'s shared reader, `K17`) routes `->` and `=>` to `bo-w-arrow`, which scopes each binder; `->1` and `=>1`, spelled since `E260`, fall to the generic walk and their binder names read as references (PRB-225). **Wanted**: all four heads scoped alike, and a Phase 44 fixture with a marked arrow whose binder shares a def's name. | representation | law | new | 6 | designed | `unminted` |
| `crypto-primitives/K77` | the gate for requirement 7 (`:155-161`): each primitive's output size held to its line in the wire budget, failing on a departure and on an output with no line. No row carried it; found 2026-11-19 by `shrednet/SN11`'s design (`docs/arcs/parts/shrednet-SN11.md:69`), which gates the parcel's fields against the same table, moving to `docs/banks/wire.md` Shard 6, and reuses its witness pattern | budget | tool | new | 7 | specced | `E407` |

## Roster, row added 2026-11-22

Registered by the lowering-and-emit session on the author's ruling at `records/author-calls.md:813`, for this lane to take.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K78` | `chacha-block` refuses by returning an empty `Bytes` where a block is 64 bytes (`lib/crypto/chacha.chiral:148-155`), so its result length is 64 or 0 and every caller must re-derive which (PRB-115, `lib/crypto/poly1305.chiral:214`; `pl-otk` at `:210` slices 32 bytes from it). The refusal becomes a typed value, a sum whose good arm is the block, per [[pattern-boundary-sums]]; callers match on it ⚑ **2026-11-22, designed and audited PASS: the delta is empty.** `E253` step 1 leaves `chacha-block` nothing to refuse, so no sum is built and the row folds into `E253` with no SPEC change (`docs/arcs/parts/crypto-primitives-K78.md` §7); PRB-115 closes when that step lands; the counter-0 rule is `K58`'s with `E253` | correctness | primitive | new | 3 | folded | `E253` |
| `crypto-primitives/K79` | a census over the import forms of every `crypto/` module: a crypto module imports no module above custody, read from the import forms themselves and never from the resolver's listing (`records/lenses/problems.md` PRB-236). No row held it. `E331` (import scope) alone does not bound the user-naming gate's residue, because a crypto module that imports a custody-side module itself brings its names into scope (probe X1, `docs/arcs/parts/crypto-primitives-K76.md` §7); with this census a name the elaborator reads and drops (`K76`'s RD1) can only be one the module was refused for importing. Found 2026-11-22 by the adversarial check on `records/author-calls.md:832` (`docs/decisions/decision-reference-list-rederived.md` §7). Reads extents, so it waits on `records/author-calls.md:830` ⚑ *Widened 2026-11-22 from `K77`'s revisit (CP-96): the census also holds that a crypto module imports only `prelude/` and `crypto/`, so no primitive output is defined in a below-custody module a crypto module pulls in, where `E407`'s listing of `lib/crypto/` would not see it.* | representation | law | new | 6 | open | `unminted` |
| `crypto-primitives/K80` | a census that no primitive output is defined outside `lib/crypto/`: `E407` holds every file under `lib/crypto/` to a row in the wire budget's map, and `E214`, `E219` and `K79` each bound crypto modules only, so a module above custody that defines a seal, a tag, a digest or a derived key of its own has no row and no gate (found by `K77`'s revisit, CP-96, `docs/arcs/parts/crypto-primitives-K77.md` §8). `docs/goals/password-manager.md` condition 3 states the same obligation for one program ("it mints nothing of its own in the crypto layer"). **Wanted**: what marks a def as a primitive output (its type, through `E214`'s index and `E207`'s labels) and the refusal for one outside `crypto/` | budget | law | new | 7 | open | `unminted` |

## Research, row added 2026-11-22

One research row owed by `crypto-primitives/K63`'s position sweep (`docs/arcs/parts/crypto-primitives-K63.md:635-638`, `:656`), appended here so no cited line in the table at `:1269-1276` moves.

| # | question | serves |
|---|---|---|
| KG9 | rollback of a store to an older copy of itself with no outside party: the audit record's chain does not detect it, since an older copy is a valid prefix with its own aggregate and a captor reseals the state to match (`docs/arcs/parts/crypto-primitives-K63.md:623`), and FD-108, `KG6`'s answer, settles rewrite and truncation and leaves rollback open (`docs/arcs/parts/crypto-primitives-K63.md:635-638`). What published work says a single holder of a log or a store can and cannot detect of its own rollback | `K63`, `key-custody/KC74` |

## Roster, row added 2026-11-23

Registered by `E412`'s SPEC audit (lowering-and-emit) for this lane to take, appended so no cited line above moves. `E220`'s roster row is `K59`.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `crypto-primitives/K81` | a `revisit` of `E220`'s SPEC with `E412`'s step 4 as its trigger, owed before that step lands (`docs/elements/specs/E412-one-byte-cell-pack-u8-SPEC.md` §2, R11). Step 4 puts the field's values at the byte type and moves GF(2^8) from Q2's masked 0x11B form (`lib/crypto/prim.chiral:3-13`) to FIPS-197's xtime form, the shift masked and the reduction `(band R283 255)`. Measured at the audit (`records/probes/session-5ac3cc62-e412-audit.tar.xz`): for every `R283` with bit 8 set the two forms agree at all 65,536 pairs, so M-11D's and M-101's pinned sets hold; M3 (`R283` to 27) is equivalent under xtime, and every edit that lets a product leave the byte is refused at load, which Phase 42's judge scores as a failed mutant (`prog/gate-shamir.chiral:648-661`), so M3 leaves the mutant list for a refusal row and F2 keeps no mutant. Also owed: steps 6 and 7 name `pm-b1` (M-ALLOC, M-CAT), which step 4 folds into `pack-u8`, and Z2's allocation pins move with a one-byte cell if step 6 lands first; the catalog row's "under 0x11B" and its six mutants follow | combine | decision | new | 3 | open | `E220` |
