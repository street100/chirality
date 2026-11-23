---
element: E216
slug: derivation-hierarchy-key-held-by
title: "**The derivation hierarchy: a key held by an attacker reveals nothing about a key outside its subtree, and a stepped key reveals nothing …"
design: arcs/parts/crypto-primitives-K35.md
status: audited
updated: 2026-11-22
---

# E216 SPEC: **The derivation hierarchy: a key held by an attacker reveals nothing about a key outside its subtree, and a stepped key reveals nothing …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K35.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

> **Scheduling.** The author's standing order holds the crypto lane until the
> memopts track finishes, so this plan is for a later implement wave. Every step
> names the property outside this element it rests on. A wait stays a wait: no
> step lands a weaker form in its place.

## 1. Deliverable

- **After this runs:** `lib/crypto/keyix.chiral`, the file `E214` creates,
  also holds `Node`, `derive-node` and `derive-key`, and the serial edge's
  `Ratchet`, `RTok`, `derive-ratchet`, `ratchet` and `ratchet-end`. A child is
  one call of the sponge's key-free `derive` from its parent's bytes under a
  `DeriveUse` label and a context. A `Node` at a keyed module's entry, a `Key`
  at a derivation, a `Ratchet` at `derive-key`, a parent touched after its
  step, a step's key named in the next step, and a chain dropped unended each
  fail to load. One phase gates the twelve checks of the design, each with a
  mutant that is run, beside rows for the forms that do not hold yet.
- **Chosen shape:** Shape B with the serial edge as a third record over the
  same index (`docs/arcs/parts/crypto-primitives-K35.md:187-195`, the ⚑ at
  `docs/arcs/parts/crypto-primitives-K35.md:195`; the record and operation at
  `docs/arcs/parts/crypto-primitives-K35.md:482-522`). The law and its five
  conditions are `docs/arcs/parts/crypto-primitives-K35.md:197-230`, the edge
  table `docs/arcs/parts/crypto-primitives-K35.md:232-258`, the module and the
  import direction `docs/arcs/parts/crypto-primitives-K35.md:355-402`, the
  label `docs/arcs/parts/crypto-primitives-K35.md:628-639`. Where §7 and §8
  disagree with §9 or a ⚑ line, §9 and the ⚑ win, and this SPEC follows them.
- **Non-goals:**
  - The sponge and its `derive`: `E206`
    (`docs/elements/specs/E206-keccak-sponge-SPEC.md`, step 5 as restated in
    its §8 item 1).
  - The label bytes, the new arm `d-ratchet p` and `d-stage s`: `E207`, by its
    revisit and `key-custody/KC99`.
  - The key's carrier, where a root opens, and a `Ratchet` opened from
    custody's bytes: `key-custody/KC17`.
  - Zeroing any byte. This element claims no erasure of memory: the parent's
    bytes stay in the heap after a step until custody's shred lands
    (`key-custody/KC18`, `custody-executes/CU4`; §5).
  - Which profile names an edge serial: `key-custody/KC82`'s U1 to U3
    (`docs/arcs/parts/key-custody-KC82.md:310-312`), unrostered.
  - The boot chain and the audit record as consumers: `key-custody/KC88`,
    `crypto-primitives/K63`.
  - Export control and import scope: `enforcement/N54`, `enforcement/N53`
    (`E331`). This element consumes them.

## 2. What the code forces

Measured 2026-11-22 at `7189ba3d` by reading and by probes run on the released
`bin/chirality-bin` through the resolve-and-compile script, scratch
`/tmp/claude-0/-workspace-chirality/01bd206f-5f32-4090-bda4-88d70dc32200/scratchpad/E216-spec/p/`.
The design's probes were copied there and re-run: u2, m1, m1c, m2, m3, m4 and
s3 fail at load with the messages
`docs/arcs/parts/crypto-primitives-K35.md:528-535` and
`docs/arcs/parts/crypto-primitives-K35.md:540`,
`docs/arcs/parts/crypto-primitives-K35.md:661-665` quote; mu1c exits 136, u1
exits 0, v1 exits 7, x1 exits 42, x4 exits 42; x2 and x3 load and fail at
lowering, `defunctionalization refused: body: its arm does not lower: lambda
stays upper`; the revisit's t3 exits 247 and n1, n2, n3 fail `load: type
mismatch`. Four new probes:

| # | form | result |
|---|---|---|
| r1 | v1 with `ratchet` handing `work` the path `(kd i d-rat-now)` and `go` the path `(kd i d-rat-next)`, `kr` named nowhere in `ratchet` | loads, lowers, exits 7 |
| r2 | r1 with one arm `(d-rat (p RS))`, `RS` a two-arm sum, the paths `(kd i (d-rat r-node))` and `(kd i (d-rat r-next))` | loads, lowers, exits 7 |
| nr1 | a `Key` handed to `derive-ratchet` from an importer of the surface module | `load: type mismatch` |
| nr2 | an importer builds `(node 5)`, starts a chain at `(kd kr d-link)` outside any `with-root`, steps it and ends it | loads, exits 42 |

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/crypto/keyix.chiral`, the module (`docs/arcs/parts/crypto-primitives-K35.md:355-362`, `docs/arcs/parts/crypto-primitives-K35.md:482-483`) | `Node` and the serial edge in `E214`'s file, constructors kept in `N54`'s form | the file does not exist. `E214` step 1 creates it (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:146-176`), `E214` step 2 adds `with-root`, which builds a `Node` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:181-192`), and the SPEC already orders `E216` between those two steps (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:178-179`) | constrains. `Node` lands between `E214` steps 1 and 2; the derivations before `E214` step 3, whose rows call `derive-key` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:234-237`); the serial edge after `E214`'s census exists (§3) |
| `kr`, "the one site that names `kr`" (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:186`) | `ratchet` hands each callback a fresh brand, `with-root`'s form, naming `kr`; the re-audit offers any `KeyIx` term in its place, since the callback is generic (the ⚑ at `docs/arcs/parts/crypto-primitives-K35.md:441`) | the callback's binder is rigid inside it whatever term the call passes (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:84`, Q7). r1 and r2 pass the child's own derivation path and lower, at a quantity-0 parent index, under v1's recursive loop. v1, which passes `kr`, also lowers | constrains, and settles the clash: `ratchet` passes `(kd i (d-ratchet rs-node))` to `work` and `(kd i (d-ratchet rs-next))` to `go` (the arm names `E207`'s revisit chose, `docs/elements/specs/E207-domain-separator-SPEC.md:459`). `kr` stays named by `with-root` alone, so the `E214` SPEC's step 2 line stays true and needs no change. A successor indexed `kr` would read as a freshly opened root; indexed by its path it reads as a descendant, which is what its bytes are. Step 6's row R1 gates it. What keeps one step's values apart from any other value is the callback's rigid binder, not the term passed: probe b2, an outside `Node` derived at the exact path `ratchet` passes to `work`, handed beside the step's node to a def that needs one index for both, fails `load: type mismatch`, and its twin reading each at its own index exits 7. The chain's own index starts at `derive-ratchet`'s `(kd i d)`, `i` the rigid brand of `with-root`'s callback or a path below it, so two openings never share a chain's index |
| `E214`'s census key set (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263-265`) | `Ratchet` is a third record over the index; `keyix`'s line stays `g-brand g-path` (`docs/arcs/parts/crypto-primitives-K35.md:384-389`) | the census calls a `data` indexed when its first parameter's kind is `KeyIx`, a key `Key` or `Node`, and every other indexed type an indexed output; an extent declaring an indexed output owes one send and one receive exit (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:274-276`). `Ratchet` as written there is an indexed output, so `keyix` would owe two exits and C6 would name it (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:289-294`) | constrains. Step 4 adds `Ratchet` to the key set in the same commit that declares it. `ratchet`'s result is a binder of its own arrow, `derive-ratchet`'s an indexed head and `ratchet-end`'s `Unit`, so each passes the result rule (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:268-271`); `key-bytes` stays the one def from a key alone to `Bytes`. `ratchet` reading `rb`, as `derive-node` reads `nb`, is no second reader under the rule as written: a reader is a def from a key alone to `Bytes` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:272-273`), the census reads signatures and never bodies (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:315-317`), and `ratchet`'s domain holds a callback pair and its result is the binder `R`. No exception is added. `RTok` is unindexed and outside the census |
| the sponge's `derive` (`docs/arcs/parts/crypto-primitives-K35.md:364-402`, the ⚑ at `docs/arcs/parts/crypto-primitives-K35.md:398`) | key-free: a `DeriveUse` at ω, the parent's bytes and a context in, 32 B of `Bytes` out; `crypto/keyix` imports `crypto/keccak-sponge` and the sponge imports no `keyix` | the `E206` SPEC's revisit (CP-91) restates step 5 that way, takes no key type and imports no `crypto/keyix` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:604-613`), and its SPEC re-audit, `audited`, PASS after 17 fixes (`docs/elements/specs/E206-keccak-sponge-SPEC.md:784-908`), moved three things this element leans on. (a) The input: `derive` absorbs `enc-derive`, the parent's 32 B and the context, in that order, in one block, with no trailing length, since `K23` folds the length into the label (the ⚑ at `docs/elements/specs/E206-keccak-sponge-SPEC.md:609`, the ⚑ at `:625` there; `docs/arcs/parts/crypto-primitives-K23.md:170-175`). (b) The parent's length: `derive` takes `Bytes` and holds no 32 B, which `K23`'s injective encoding needs, and step 5 waits on how it holds them, owed to a revisit of `docs/arcs/parts/crypto-primitives-K35.md` §7 item 2 with the `E206` SPEC (the ⚑ at `docs/elements/specs/E206-keccak-sponge-SPEC.md:613`). (c) Row 7f holds the three conditions `derive`'s key-freedom leans on, over the sponge's whole import closure: its import lines pinned, every module `(cat A)` so the closure reaches no crossing, and no state held (`docs/elements/specs/E206-keccak-sponge-SPEC.md:374`). Nothing in the sponge's type keeps the parent's bytes secret (the ⚑ at `docs/elements/specs/E206-keccak-sponge-SPEC.md:613`). `lib/crypto/` holds no sponge module | constrains. Steps 2 and 4 wait on `E206` step 5 built, which carries (b) and (c) with it. (a): the law `SHAKE256(enc(u) ‖ k(p) ‖ x)` (`docs/arcs/parts/crypto-primitives-K35.md:199-201`) and checks 2 and 9 (`docs/arcs/parts/crypto-primitives-K35.md:295-296`, `docs/arcs/parts/crypto-primitives-K35.md:652-654`) are the sponge's input as it stands; `docs/arcs/parts/crypto-primitives-K35.md:54`, `K4`'s trailing length, is the stale line. (b): a `Node`'s and a `Ratchet`'s bytes are 32 B by construction only where `keyix` builds them from `derive`'s output, `derive-bits` 256 at every arm (`docs/elements/specs/E207-domain-separator-SPEC.md:102-104`): `derive-node`, `derive-ratchet` and `ratchet`. No type carries the 32 B: `Node`'s field is `Bytes` (step 1), and `with-root` builds the root `Node` from a `Bytes` argument of any length (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:183-185`), so a root of 33 B and a context one byte shorter give the input of a 32 B root and the longer context. This SPEC does not discharge (b); every step that calls `derive` shares the wait. (c): `keyix` hands a node's secret bytes across, so their secrecy inside `derive` rests on row 7f and on `keyix` alone choosing where a node's bytes go (`docs/arcs/parts/crypto-primitives-K35.md:398`); every step that calls `derive` waits on row 7f |
| `E207`'s `DeriveUse` (`docs/elements/specs/E207-domain-separator-SPEC.md:96-108`) | every edge label in `E207`; `d-ratchet p` new at tag `0x46`, `70 2 1 0 p` (`docs/arcs/parts/crypto-primitives-K35.md:628-634`) | five arms built in step 1 there, `d-link`, `d-route`, `d-slice (aud Aud)`, `d-epoch`, `d-commit`; tags 64, 65, 66, 68, 69; 67 unwritten, held for `d-stage s` (`docs/elements/specs/E207-domain-separator-SPEC.md:107-108`, `docs/elements/specs/E207-domain-separator-SPEC.md:272-280`). `0x46` is free. No `d-ratchet`. The `F` byte of `d-slice` is a field sum (`Aud`) | constrains. `E207`'s revisit (CP-92, its §6 at `docs/elements/specs/E207-domain-separator-SPEC.md:447-597`) adds `d-ratchet (pos RStep)` at tag 70 (`0x46`), `RStep` a closed two-value sum, `rs-node` 0 for the step's node and `rs-next` 1 for the successor, label bytes `70 2 1 0 0` and `70 2 1 0 1`, 32 B out (`docs/elements/specs/E207-domain-separator-SPEC.md:93`, `:97`, `:459`); r2 runs that form. That SPEC reads `status: draft`, its bounded re-audit running. Steps 4 and 5 wait on that re-audit passing and on `E207` built with the arm. No step writes `d-stage s`, which waits on `key-custody/KC99` (`docs/elements/specs/E207-domain-separator-SPEC.md:208`); the enumeration in row T3 widens when `E207` lands it |
| `E212`'s length (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:128`) | 32 B for every arm (C5) | `derive-bits` reads 256 at every `DeriveUse` arm (`docs/elements/specs/E207-domain-separator-SPEC.md:102-104`) | agrees |
| `E242`, a record with a quantity-1 field is linear (`docs/elements/ledger.md:495`) | `Ratchet` linear through `RTok` at quantity 1 (`docs/arcs/parts/crypto-primitives-K35.md:504-514`) | built; u2, m1, m1c, m3 refuse at load and mu1c, the token at ω, runs | agrees |
| GAP-29, a concrete index lowering (`lowering-and-emit/LE34`, `E243`) | cleared for every form here; the wait is `E243`'s gate (`docs/arcs/parts/crypto-primitives-K35.md:419-430`) | t3, `Node` beside `Key` with the label at ω in the child's index and a result-generic `with-root`, lowers and exits 247; r1 and r2 add a path at a quantity-0 index passed to a local callback. `run_phase 46` is registered (`tools/test/run-tests.sh:410`); `tools/test/peel-index.sh` and `prog/gate-peel-index.chiral` are untracked | agrees. Steps 1 and 2 need no lowering change. What t3 shows for step 1: a `Node` at a derived index with its label at ω loads and lowers on today's binary, so `Node`'s one field stays `Bytes` and no field at a concrete data-term index is needed. The steps rest on phase 46 committed and green, which step 0 re-reads |
| constructors leave their module (GAP-28, `lib/module/loader.chiral:201-215`) | `node`, `rk` and `rt` kept once `N54` lands (the ⚑ at `docs/arcs/parts/crypto-primitives-K35.md:509`) | unchanged. x1 cases `rk`, keeps `rb` and steps one parent twice; nr2 builds a `Node` from bare bytes and starts a chain outside any root; both exit 42. `N54` is `open` and unminted (`docs/arcs/enforcement-arc.md:608`); `N53` is `E331`, `specced` (`docs/arcs/enforcement-arc.md:607`) | constrains. Every step that writes `keyix` waits on `N54`, as `E214` step 1 does. Copying `rb`, stepping one parent twice and forging a `Node` work today (x1, nr2, re-run at the audit). Rows F1 to F3 are written as the refusals that hold once `N54` and `E331` are built; on today's binary they do not hold |
| a closure over a step's `Node` (the ⚑ at `docs/arcs/parts/crypto-primitives-K35.md:543`) | the brand refuses naming and not capture | x2 and x3 load and fail only at lowering | constrains. No step can refuse it: row L1 pins today's form, so a lowering change that admits the closure turns the row red and moves the record with it |
| a `Key` and a `Ratchet` from one parent under one label and context (the ⚑ at `docs/arcs/parts/crypto-primitives-K35.md:581`) | the edge table reads per profile and one tree never holds both kinds; "check 3's one-kind rule reads a label's kind under the tree's profile" | x4 loads and the `Key` equals the chain's start; the audit's probe 6 (a `Node` and a `Key` under one label) loads likewise (`docs/arcs/parts/crypto-primitives-K35.md:117`). Every derivation takes its label at ω, generic in it, so no load-time check sees a label's kind. A profile has no carrier (U1 to U3 unrostered, `docs/arcs/key-custody-arc.md:575-577`) and no tree knows its profile | constrains, and leaves the cross-kind half of check 3 without a carrier the live code admits. The design gave the SPEC the carrier's choice (`docs/arcs/parts/crypto-primitives-K35.md:298-299`); none fits inside Shape B without the profile reaching `keyix`. The profile's guarantees clause, which would state a label's kind, is now rostered as `key-custody/KC100` (`docs/arcs/key-custody-arc.md:698`), `open`. Decision D3 |
| the compiler's closure | not stated | `E214`'s SPEC measures no `(module crypto/` in the compiler's blob (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:97`) | agrees. No step touches the compiler's closure; each re-runs the count |
| a free phase | one phase (`docs/arcs/parts/crypto-primitives-K35.md:291`) | `run_phase` lines reach 165; 190, 191, 192, 193, 194 and 196 are claimed by other SPECs; 195 is named as a phase nowhere in `tools/test/`, `docs/` or `.planning/DISPATCH-QUEUE.md` (grep, 2026-11-22) | agrees. Step 0 claims 195 again before step 3 |

- **Constraints carried into §3:** `Node` alone between `E214` steps 1 and 2;
  the two derivations before `E214` step 3, on the sponge; the serial edge
  after `E214` steps 5 and 6, on `E207`'s revisit and its re-audit, with
  `Ratchet` joining the census key set in its own commit; the successor and
  the step's node passed their paths, never `kr`; every write in `keyix` on
  `N54`; every call of `derive` on `E206`'s row 7f and on the parent's 32 B
  hold; the cross-kind half of check 3 a pinned limit until its carrier
  exists.
- **Refusals:** none. Every target admits Shape B and the serial edge.
- **Prior art.** The callback generic in its brand is `runST`'s rank-2 seal:
  FD-62 (`records/findings.md:1964`). The serial generator is FARFREKEY:78,
  its one-wayness FARFREKEY:184-188, read in FD-75's row at
  `records/findings.md:2998`; FD-108 (`records/findings.md:3870`) carries
  SCHNEIERKELSEY99:366-370, a one-way step followed by a destruction no type
  holds, which is this element's split between the derivation rung and the
  memory rung. A derivation key whose bytes no caller reads (ring's
  `hkdf::Prk`, libsodium's `crypto_kdf_derive_from_key`) and a ratchet as a
  named operation (Strobe's `RATCHET`, Xoodyak's `Ratchet`, Signal's symmetric
  chain) are from memory and unpinned; no query ran in this run (no new web
  research was in scope). Owed research, §5.

## 3. Change plan (ordered, commit-sized)

### Decisions this SPEC takes

| # | Decision | Disposition | Basis |
|---|---|---|---|
| D1 | the brand `ratchet` passes each callback | RESOLVED: the child's path, `(kd i (d-ratchet rs-node))` and `(kd i (d-ratchet rs-next))`; `kr` stays at `with-root` alone; the `E214` SPEC changes nothing at its step 2 | §2's `kr` row; the ⚑ at `docs/arcs/parts/crypto-primitives-K35.md:441`; probes r1, r2, b2 |
| D2 | `Ratchet` in `E214`'s census | RESOLVED: a key, beside `Key` and `Node`, written into the judge by step 4 | §2's census row; `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263-276` |
| D3 | the carrier of check 3's one-kind rule | the within-kind half RESOLVED as row T3, a fixture run; the cross-kind half (a `Key` beside a `Node` or a `Ratchet` under one label and context) DEFERRED to a carrier that reads the tree's profile in `keyix`, under `key-custody/KC100` (`docs/arcs/key-custody-arc.md:698`, `open`); pinned as rows L2 and L3 until then | §2's x4 row; `docs/arcs/parts/crypto-primitives-K35.md:581`; `key-custody/KC100` |
| D4 | check 5, framing past one field | DEFERRED to this element's revisit when an edge's context first holds two fields. The edge table's widest context is one field, the 16 B epoch, and the successor's measurement is one field (`docs/arcs/parts/crypto-primitives-K35.md:242`, `docs/arcs/parts/crypto-primitives-K35.md:583-588`); `E207` leaves the framing to this element (`docs/elements/specs/E207-domain-separator-SPEC.md:207-208`). A framing helper with no caller would gate nothing | edge table |
| D5 | the known answer's reference | RESOLVED: each known-answer row reads 32 B pinned in its fixture, computed by a published SHAKE256 implementation over the sponge's whole input string, `enc(u) ‖ parent ‖ context` with no trailing length. The audit computed T2's and T9's with Python 3's `hashlib.shake_256` over OpenSSL 3.0.20 and wrote them in those rows; the implement commit recomputes them with a published implementation it names and stops if they differ. The published vector that anchors the sponge is `E206`'s gate | `docs/arcs/parts/crypto-primitives-K35.md:295-297`; the ⚑ at `docs/elements/specs/E206-keccak-sponge-SPEC.md:609` |
| D6 | reproduction's mutant | RESOLVED: a def in `keyix` holds no state and reads none unless something enters by an import or an `extern`. Row T1 compares two processes; row R2 fixes `keyix`'s imports and refuses an `extern` there, and its mutant is the design's draw inside a derivation | `docs/arcs/parts/crypto-primitives-K35.md:292-294`, `docs/arcs/parts/crypto-primitives-K35.md:658-660` |
| D7 | no root outside a ceremony | RESOLVED as three rows: a key or bare bytes at `derive-ratchet` fail to load (T13); a `Node` built outside `keyix` fails once `N54` lands (F3); `kr` named in `with-root` alone (R1) | `records/author-calls.md:599`; `docs/decisions/decision-ceremony.md:14-15`; `docs/arcs/parts/crypto-primitives-K35.md:765` |
| D8 | `records/author-calls.md:829` | not answered. No step depends on it: under (a) a position's values come down a chain started under the position's own arm, under (b) they are drawn, and the operation exists under both (`docs/arcs/parts/crypto-primitives-K35.md:616-626`) | held call |

### Step 0: preconditions, re-measured (no tree write)
- **Target:** none.
- **Change:** confirm `E214` step 1 landed (`lib/crypto/keyix.chiral` holds
  `KeyIx`, `Key`, `key-bytes`, `Wire`); `E207` built; `E243`'s phase 46
  committed and green; `N54` built and its form read; `E331` built. For
  steps 2 and 4, `E206` step 5 built with `derive` over `Bytes`, its row 7f
  green, and the parent's 32 B hold landed by the revisit of
  `docs/arcs/parts/crypto-primitives-K35.md` §7 item 2 with the `E206` SPEC,
  its form read, since it moves the surface steps 2 and 4 call; for step 4,
  `E207`'s revisit re-audited PASS and built with `d-ratchet (pos RStep)`,
  and `E214` steps 5 and 6 built.
  Re-run, on HEAD with the real sums and the real `derive`: t3, n1, n2, n3,
  v1, r1, r2, b1, b2, u1, u2, m1, m1c, mu1c, m2, m3, m4, x1, x2, x3, x4, nr1, nr2,
  expecting §2's results, save x1 and nr2, which refuse at load once `N54`
  and `E331` are built. Count `(module crypto/` in the compiler's blob: 0.
  Re-grep `tools/test/`, `docs/` and `.planning/` for `phase 195` and
  `run_phase 195`; a claim moves the phase. If a row moves, stop and report.
- **Rests on:** `E214`, `E207`, `E243`, `N54`, `E331`, `E206`.
- **Size:** S.

### Step 1: `Node`
- **Target:** `lib/crypto/keyix.chiral`, after `E214` step 1's declarations.
- **Change:** `(data Node ((i KeyIx)) (node (nb Bytes)))`, `node` kept in
  `N54`'s form, `Node` exported. Its field is `Key`'s field type, which `KC17`
  replaces for both (`docs/arcs/parts/crypto-primitives-K35.md:361-362`). A
  head comment line: a `Node` derives and never keys a module; it has no
  reader, and its bytes leave this module only as an argument of the sponge's
  `derive` ([[arcs/parts/crypto-primitives-K35]] §5 C4, §7 item 2). No
  derivation lands here, so this step needs no sponge, no row 7f and no
  32 B hold; it lets `E214` step 2 build the root node. It does need `E214`
  step 1, which itself waits on `E207` built, `N54` and `E331`
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:174-175`),
  so it lands after those and before `E206` step 5, `E207`'s revisit,
  `E214` steps 2 to 6 and PRB-235.
- **Rests on:** `E214` step 1; `N54` for `node` kept; `N53`/`E331` so a later
  extent cannot name it by blob order. `E214`'s census already counts `Node`
  a key (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:264`).
- **Size:** S, about 4 lines.

### Step 2: `derive-node` and `derive-key`
- **Target:** `lib/crypto/keyix.chiral`: `(import "crypto/keccak-sponge")`,
  defs `derive-node`, `derive-key`.
- **Change:**
  - `(def derive-node (-> (0 i KeyIx) (-> (w d DeriveUse) (=> (Node i) Bytes (Node (kd i d))))) …)`
    and `derive-key` alike with result `(Key (kd i d))`, the forms t3 runs
    (`docs/arcs/parts/crypto-primitives-K35.md:419-425`). Each cases the
    parent in `keyix`, makes one call of the sponge's `derive` on `d`, the
    parent's bytes and the context, and builds the child with `node` or `key`.
    The label binder stays at ω: the body reads `d` for its bytes
    (`docs/arcs/parts/crypto-primitives-K35.md:427-430`).
  - No other def in `keyix` reads a `Node`'s field.
  - Lands before `E214` step 3, which calls `derive-key`.
- **Secrecy.** Each def hands a node's secret bytes to `derive`, which takes
  them as `Bytes`; their secrecy inside `derive` rests on `E206`'s row 7f
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:374`) and on `keyix`
  alone choosing where a node's bytes go
  (`docs/arcs/parts/crypto-primitives-K35.md:398`), never on a type.
- **Rests on:** `E206` step 5 built, `derive` over `Bytes` with no `keyix`
  import (`docs/elements/specs/E206-keccak-sponge-SPEC.md:604-613`); its row
  7f green; the parent's 32 B hold (§2, the sponge's row (b)), whose form may
  move these signatures; `E207` built; `E243`'s phase 46 green;
  `N54` for `node` and `key` kept; `N91` leaves `keyix` importing the labelled
  module and never the core (`docs/arcs/parts/crypto-primitives-K35.md:390-392`).
- **Size:** S, about 10 lines.

### Step 3: phase 195, the tree's rows
- **Target:** new judge `prog/gate-keytree.chiral` on
  `lib/evidence/gate-judge.chiral`'s `gj-run`; new front end
  `tools/test/keytree.sh` with `edit_def`; fixtures under
  `tools/test/samples/e216/`; one `run_phase 195` line in
  `tools/test/run-tests.sh`. The form is `E214` step 3's
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:194-238`).
- **Change:** each fixture enters one fixed root through `with-root`. Rows:
  - **T1 reproduce** (check 1): a fixture derives one `Key` from one `Node`
    under `d-route` and a 16 B context and prints its bytes through
    `key-bytes`; the front end runs it in two processes and the two outputs
    are byte-identical and 32 B.
  - **T2 known answer** (check 2): `derive-key` and `derive-node` under
    `d-link`, with the 32 B parent `00 01 … 1f` and the 16 B context
    `20 21 … 2f`, print 32 B equal to the pinned bytes of D5. The string
    hashed is `40 02 01 00` (`enc-derive d-link`), the parent, the context:
    52 B, no trailing length. The `Key` reads
    `7af0c1fcd860b605c2dac5909c42e2b2df109cccf7f314054e43031d1e164c4d`.
    `keyix` holds no `Node` reader, so the `Node` is read through its `Key`
    child under `d-route` with an empty context, the string
    `41 02 01 00` followed by the node's 32 B, and reads
    `3348e255260d3ff1eeb3b85e10eb778e4b209d7fa5cf276960240fae5e8ef4cb`.
    The fixture holds the 32 B root, so the parent is the root `Node`.
  - **T3 siblings, one kind** (check 3, within kind): over every `DeriveUse`
    arm `E207` builds, by a total `case` so a new arm fails to load until
    listed (`E207`'s check N2 form,
    `docs/elements/specs/E207-domain-separator-SPEC.md:61`), each `F` value,
    and contexts of 0, 1, 16 and 98 B, the children of one parent are
    pairwise distinct and distinct from the parent, each read as T2 reads
    it; distinct `Key` grandchildren under one label imply distinct nodes.
    Once `E207` builds `d-ratchet (pos RStep)`, the total `case` lists
    `rs-node` and `rs-next` among the `F` values.
  - **T4 order** (check 4): `(kd (kd i d-link) d-route)` against
    `(kd (kd i d-route) d-link)` fails to load (n3), and the two paths' bytes
    differ in a twin that prints both.
  - **T6 use** (check 6): a `Node` at `e214/fix`'s `fseal` and a `Key` at
    `derive-node` each fail to load (n1, n2).
  - **L3 pin, one kind across `Node` and `Key`:** a `Node` and a `Key` from
    one parent under one label and context load and print equal bytes (the
    audit's probe 6). The judge expects exactly that output, so a carrier
    landing turns the row red and the row is rewritten as a refusal in the
    same commit (D3).
- **Mutants** (each by `edit_def` on a scratch `lib/` under `JB_LIB`, red set
  pinned whole; an unchanged or empty mutant reads red, as
  `prog/gate-shamir.chiral:641-648` does):
  - **MT2a** `derive-key` passes the context ahead of the parent's bytes: red
    {T2}.
  - **MT2b** the sponge's `derive` at 12 rounds, the design's mutant: red
    {T2}.
  - **MT3a** `derive-node` and `derive-key` drop the context from the call:
    red {T3}.
  - **MT3b** `E207`'s `enc-derive` drops `d-slice`'s `F` byte: red {T3}.
  - **MT4** `derive-node` builds the child from the sponge's output over the
    label alone, added byte-wise into the parent's bytes, so two labels
    commute: red {T4}.
  - **MT6** `fseal` widened to take a `Node`: red {T6}.
  T1's mutant is R2's (D6, step 6).
- **Rests on:** steps 1 and 2; `E214` steps 2 and 3 (`with-root`, `e214/fix`);
  `E208`'s judge floor (built).
- **Size:** M, about 110 judge lines and seven fixtures of about 20 lines.

### Step 4: the serial edge
- **Target:** `lib/crypto/keyix.chiral`; `prog/gate-keyix.chiral` (`E214`'s
  judge), its key set.
- **Change:**
  - `(data RTok () (rt))` and
    `(data Ratchet ((i KeyIx)) (rk (rb Bytes) (1 rl RTok)))`, `rt` and `rk`
    kept, `Ratchet` exported (`docs/arcs/parts/crypto-primitives-K35.md:486`).
  - `derive-ratchet`, `ratchet` and `ratchet-end` with the signatures at
    `docs/arcs/parts/crypto-primitives-K35.md:487-493`. `derive-ratchet` cases
    its `Node` and makes one `derive` call under its caller's label and
    context; it takes a `Node` and nothing else, so no chain starts from
    bare bytes or a `Key` (T13). `ratchet` cases `r` once into
    `(rk b l)`, makes two calls: the step's node under
    `(d-ratchet rs-node)` over `b` with an empty context, the successor
    under `(d-ratchet rs-next)` over `b` and `x`; it calls
    `(go (kd i (d-ratchet rs-next)) (rk succ l) (work (kd i (d-ratchet rs-node)) (node step)))`,
    `r`'s own token `l` moved into the successor and no fresh `rt` built
    (D1). `ratchet-end` cases the record and the token and returns `unit`.
    `d-ratchet` is written nowhere else in `keyix`.
  - Secrecy as step 2's: the parent's bytes cross into `derive` as `Bytes`,
    resting on `E206`'s row 7f and on `keyix`'s choice of callee.
  - In `prog/gate-keyix.chiral`, `E214`'s judge, one line: the key-set
    predicate reads `Key`, `Node` or `Ratchet`. No rule is restated; every
    census reading stays `E214`'s. New row **C10**: a fixture with a def
    from `(Ratchet i)` alone to `Bytes` is named. `E214`'s rows C1 to C9 and
    mutants M5 to M10 keep their red sets: the key set only grows, `keyix`
    keeps one reader (`key-bytes`) and its line `g-brand g-path`, and
    `ratchet`'s read of `rb` is in a body, which the census does not read
    (§2, the census row).
  - A head comment: the parent cannot be named after a step, a chain cannot
    be dropped unended, and a step zeroes nothing; the memory row is
    custody's ([[arcs/parts/crypto-primitives-K35]] §8 item 3).
- **Mutants:** **MK1** the key set drops `Ratchet`: `keyix` reads as an
  extent with an indexed output and no exits, red {C6}. **MK2** `E214`'s
  base fixture gains a def from `(Ratchet i)` alone to `Bytes`: red {C1}.
- **Rests on:** step 2; `E207`'s revisit for `d-ratchet (pos RStep)`, its
  re-audit passing and the arm built; `E242` (built) for the record's
  linearity; `E206` step 5 with row 7f and the parent's 32 B hold; `E214`
  steps 5 and 6 built first, since this step edits their judge;
  `N54` for `rk` and `rt` kept and `N53`/`E331`, without which an importer
  copies `rb` (x1); `KC17` for the carrier that later replaces `rb`'s type
  and, once linear, retires `RTok`
  (`docs/arcs/parts/crypto-primitives-K35.md:510-514`).
- **Size:** S to M, about 25 lines in `keyix`, about 15 judge lines and one
  fixture.

### Step 5: phase 195, the serial edge's rows
- **Target:** `prog/gate-keytree.chiral`, `tools/test/keytree.sh`, fixtures
  `e216/ratchet-*`.
- **Change:** rows:
  - **T7 step** (check 7): the parent touched after `ratchet` fails to load
    in the three forms u2, m1, m1c, each printing its message.
  - **T8 confinement** (check 8): `work` returning its own
    `Key (kd j d-link)` fails to load (m2).
  - **T9 known answer** (check 9): from the 32 B parent `00 01 … 1f` and the
    16 B `x` `30 31 … 3f`, the step's node is SHAKE256 of
    `46 02 01 00 00` (`enc-derive (d-ratchet rs-node)`) and the parent, 37 B,
    and the successor SHAKE256 of `46 02 01 00 01`, the parent and `x`, 53 B;
    no trailing length. Read to 32 B they are
    `2bdbe2b74a3764bd47076c1dc674ee9e7959f8e7dd6cc806443f59b8c2f2d013` and
    `6af3f6e3b779ce48735ef0129efad250cd880738abdee9b558151e401787805d`, and
    differ from each other and from the parent. Neither record has a reader,
    so the step's node is read through its `Key` child under `d-route` in
    `work` (`41 02 01 00` and the node's 32 B), pinned
    `2399b339cd12705346a732d79e469b78e878f13618fa7b2e2f2d4d3f62082cc5`, and
    the successor through the `Key` child under `d-route` of its own step's
    node in the next step, pinned
    `dcf6843d2aeb6f86e90377012f5ae6709e858d7cf9781eda6f3f59296f575347`.
  - **T10 reproduce** (check 10): a chain of 8 steps from one start, run in
    two processes, prints byte-identical sequences.
  - **T11 end** (check 11): a `Ratchet` dropped without `ratchet-end` fails
    to load (m3).
  - **T12 use** (check 12): a `Ratchet` at `derive-key` (m4) and a `Node` at
    `ratchet` each fail to load.
  - **T13 no root** (D7): a `Key` at `derive-ratchet` (nr1) and `Bytes` at
    `derive-ratchet` each fail to load.
  - **T14 loop:** v1's surface, `derive-ratchet` once, one `ratchet` per step
    inside a recursive `go`, `ratchet-end` once, runs to its expected value at
    3 and at 10^6 steps, the author's "easy access" form
    (`records/author-calls.md:684`; `docs/arcs/parts/crypto-primitives-K35.md:525`).
  - **F1, F2 forgery** (check 7's fourth form). Does not hold today: x1
    loads and exits 42, one parent stepped twice. Once `N54` and `E331` are
    built, a module importing `keyix` that cases `rk`, keeps `rb` and builds
    `(rk rb rt)` twice to step one parent twice fails to load with `N54`'s
    refusal (x1's form); the same from a module that does not import
    `keyix`, later in the blob, fails with `E331`'s. Waits on `N54` (open,
    no design) and `E331` (unbuilt).
  - **F3 forged root.** Does not hold today: nr2 loads and exits 42. Once
    `N54` is built, a module importing `keyix` that builds `(node b)` and
    starts a chain outside any `with-root` (nr2's form) fails to load with
    `N54`'s refusal. Waits on `N54`.
  - **L1 pin, a step's `Node` in a closure:** `work` returns a closure over
    its `Node` as `S`, and inside a record (x2, x3): both load and fail at
    lowering with `lambda stays upper`. The judge expects exactly that.
  - **L2 pin, one kind across `Key` and `Ratchet`:** x4's form under
    `d-link`: loads, and the `Key` equals the chain's start. Rewritten as a
    refusal when D3's carrier lands.
- **Mutants:**
  - **MT7** `RTok`'s field at ω, so `Ratchet` is not linear: mu1c's form
    loads and runs, and T7 and T11 go red, red {T7, T11}.
  - **MT8** one callback handed both the step's node and the successor, with
    a fixture whose successor code derives from the step's node: that fixture
    loads, red {T8}. The fixture is written in this step.
  - **MT9a** the identity step, successor bytes equal to the parent's; **MT9b**
    the `F` byte dropped, so node equals successor; **MT9c** `x` dropped from
    the successor: each red {T9}.
  - **MT12** `derive-key` widened to take a `Ratchet`: red {T12}.
  - **MT13** a def `ratchet-root` in `keyix` from `Bytes` to a `Ratchet` at
    `kr`, and T13's bare-bytes fixture calling it in place of
    `derive-ratchet`: loads, red {T13}.
  - **MF1** `rk` exported: F1 loads, red {F1}; F2 stays refused by `E331`.
  - **MF3** `node` exported: F3 loads, red {F3}.
  T10's mutant is R2's (D6).
- **Rests on:** step 4; `N54` and `N53`/`E331` built for F1 to F3.
- **Size:** M, about 130 judge lines and fourteen fixtures of about 20 lines.

### Step 6: the census rows over `keyix`'s extent
- **Target:** `prog/gate-keytree.chiral`, rows R1 and R2, over `bo-read`
  (`lib/evidence/blob-owner.chiral:142`), reading the extent keyed
  `crypto/keyix`.
- **Change:**
  - **R1 one root site:** the symbol `kr` occurs in the forms of exactly one
    `def` in `crypto/keyix`, and that def is `with-root`. This is the line at
    `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:186` made
    checkable, and the no-root half of D7.
  - **R2 no effect enters:** `crypto/keyix`'s imports (`bo-imports`,
    `lib/evidence/blob-owner.chiral:159`) are exactly `prelude/prelude`,
    `crypto/domain`, `crypto/keyguar` and `crypto/keccak-sponge`, and its
    forms hold no `extern`.
- **Mutants:** **MR1** `ratchet` passes `kr` to `go`, v1's form: red {R1}.
  **MR2** `derive-key` mixes in a value read through an `extern` declared in
  `keyix`, the design's draw inside a derivation: red {R2}; the fixture need
  not load, since the census reads the blob.
- **Rests on:** steps 2 and 4; `lib/evidence/blob-owner.chiral`. Both rows
  read a module's extent, so both wait on PRB-235
  (`records/lenses/problems.md:3104`) and its held call
  `records/author-calls.md:830`: a module can forge or swallow its extent
  boundary today, and a census over `bo-read` can be routed around. Steps 3
  to 5 read no extent and do not wait on it. `E214`'s census, which step 4
  amends, carries the same wait through its own steps 5 and 6.
- **Size:** S, about 40 judge lines.

> No step touches the compiler's closure (§2). Each step re-runs the
> compiler-blob count before it commits and stops on a non-zero result. A step
> that finds the count non-zero owes the build rule in [[working-discipline]]:
> build-new, test, promote, generations until two consecutive agree, a
> non-empty check before every `cmp`, a stop at `C4`.

**What can land when.** Step 1 needs no sponge, but it follows `E214` step
1 and so `E207` built, `N54` and `E331`. Steps 2, 3, 4 and 5 wait on the
sponge (`E206` step 5), on its row 7f and on the parent's 32 B hold. Steps 4
and 5 wait also on `E207`'s revisit for `d-ratchet (pos RStep)` passing its
re-audit and built, and on `E214` steps 5 and 6. F1 to F3 and every write in
`keyix` wait on `N54`, and F2 on `E331`. No step waits on `KC99`: no step
writes `d-stage s`, and T3's enumeration widens when `E207` lands it. Step 6
waits on PRB-235 and `records/author-calls.md:830`. No step depends on
`records/author-calls.md:829` (D8). D3's cross-kind refusal waits on
`key-custody/KC100`.

## 4. Conformance gate

- **Baseline:** no `Node`, `Ratchet` or derivation in `lib/`; no phase names
  E216. On the released binary with the design's surface as a scratch module:
  t3 exits 247, v1 7, r1 7, r2 7, b1 7, x1 42, x4 42, nr2 42, mu1c 136;
  u2, m1, m1c, m2, m3, m4, n1, n2, n3, nr1, b2 fail at load; x2, x3 fail at
  lowering. F1 to F3 read red on this binary: they hold only once `N54` and
  `E331` are built, which step 0 requires before any step lands.
- **Expected:** after step 3, T1 to T4, T6 and L3 `ok`, MT2a to MT6 each on
  its red set; after step 4, `E214`'s phase unchanged with C10 `ok` and MK1,
  MK2 on theirs; after step 5, T7 to T14, F1 to F3, L1 and L2 `ok`, MT7 to
  MF3 on theirs; after step 6, R1 and R2 `ok`, MR1 and MR2 on theirs.
  `registration.sh` stays green.
- **Named phase:** "the derivation hierarchy (E216)", `keytree.sh`, at 195,
  claimed again at step 0.
- **Mutant:** every mutant named in steps 3 to 6, each run by the front end,
  each reddening exactly its pinned set. The pins L1 to L3 have no mutant:
  each records a form that holds today against a rule no carrier enforces,
  and turns red when the form changes.
- **What no row shows:** that a parent's bytes leave memory (`KC18`'s gate,
  a key's cells read zero after each serve); the serial bound
  (`K35-R2`); that a step's keys stay in their step, since a closure carries
  them (L1); and that a tree holds one kind per label (L2, L3).
- **Done when:** `tools/test/run-tests.sh` dispatches `keytree.sh`, every row
  prints `ok`, and every mutant runs and reddens exactly its rows.

## 5. Residue and links

- **Limits, in plain words:**
  - **One kind per label is not enforced.** Under `d-stage s`, and under any
    label, a `Key` and a `Ratchet`, or a `Key` and a `Node`, derived from one
    parent under one label and context are byte-equal, so the `Key` hands
    over the chain's start or the node's whole subtree (x4, probe 6). The
    edge table reads per profile
    (`docs/arcs/parts/crypto-primitives-K35.md:581`), and nothing refuses a
    program that derives both. Pinned as L2 and L3 (D3). The profile's
    guarantees clause that would decide a label's kind is
    `key-custody/KC100` (`docs/arcs/key-custody-arc.md:698`), `open`.
  - **A chain is one-way only below its start.** Whoever can reopen the
    `Node` a chain hangs from re-derives every step: for boot that is the
    register root, which a later stage must be unable to reopen (`KC88`'s
    seam); for the audit record it is the ceremony's root
    (`docs/arcs/parts/crypto-primitives-K35.md:563`).
  - **Memory is not cleared.** A step makes the parent unnameable to the
    program and the derivation one-way; the parent's bytes stay in the heap
    until overwritten, and a captor who reads memory reads them. Clearing them
    is `key-custody/KC18`'s shred and `custody-executes/CU4`'s body (`E40`),
    both `open`, over `KC17`'s linear carrier
    (`docs/arcs/parts/crypto-primitives-K35.md:545-563`). A snapshot taken
    before a step holds the parent, a restored image replays the chain, and
    flash keeps what it is not made to clear
    (`docs/arcs/parts/crypto-primitives-K35.md:559-563`).
  - **The serial generator's security argument is unpinned.** FARFREKEY:184-188
    states it and credits the proof to Bellare and Yee (FARFREKEY:1182); that
    proof is not pinned, and whether it covers a step with a context `x` is
    open. Research row `K35-R2`, owed. No row here cites it as pinned. The
    held-inner-node bound is `K35-R1`, owed.
  - **Two chains under one label from one parent are interchangeable before
    their first step.** The index tells chains apart by label path, and a
    chain's context is unindexed, as every derivation's is
    (`docs/arcs/parts/crypto-primitives-K35.md:265`, question 1): probe b1
    starts two chains from one `Node` under `d-link` with contexts 0 and 1,
    both `Ratchet (kd i d-link)`, and a def taking either in the other's
    place loads and exits 7. A `Key` pair under one label is the same case.
    Inside a step the callback's binder is rigid, so a step's node or
    successor is never taken for any value outside its callback (probe b2).
    No lens row is owed beyond the design's settled question 1.
  - **No type holds a root at 32 B.** `with-root` builds the root `Node`
    from `Bytes` of any length; derived nodes and chains are 32 B by
    `derive`'s read, not by a type. The hold is the revisit of
    `docs/arcs/parts/crypto-primitives-K35.md` §7 item 2 with the `E206`
    SPEC (the ⚑ at `docs/elements/specs/E206-keccak-sponge-SPEC.md:613`),
    and steps 2 to 5 wait on it.
  - **A node's bytes are secret inside `derive` by where `keyix` sends
    them**, and by `E206`'s row 7f keeping the sponge's closure free of a
    crossing, of extra imports and of held state; no type keeps them secret.
  - **Copying `rb` and forging a `Node` work today** (x1, nr2) and stop only
    once `enforcement/N54` (open, no design) and `enforcement/N53` (`E331`,
    specced, unbuilt) land. F1 to F3 wait on them.
  - **A closure over a step's `Node` passes the checker** (x2, x3); today's
    lowering refuses it by limit, and no rule does (L1).
- **Waits named:** `E206` step 5, its row 7f, and the parent's 32 B hold
  (a revisit of `docs/arcs/parts/crypto-primitives-K35.md` §7 item 2 with
  the `E206` SPEC); `E207`'s revisit for `d-ratchet (pos RStep)`, its
  re-audit passing, and the arm built; `E214` steps 1 to 6; `E243`'s phase 46
  committed; `N54`; `E331`; PRB-235 and `records/author-calls.md:830` for
  step 6; `E208` (built) for the judge floor.
- **Seams and consumers, other rows' work:**
  - `key-custody/KC88`: the boot chain. The successor crossing an image is a
    byte exit `E214`'s census does not count; `KC88` names that seam and the
    register root unreopenable after the first stage.
  - `key-custody/KC17`: a `Ratchet` opener from custody's bytes, the reader
    of the linear carrier, and the opened root as a `Node`.
  - `key-custody/KC81`: the sealed persistence of a running record's
    current `Ratchet`.
  - `key-custody/KC18`: `ratchet` and `ratchet-end` shred the parent.
  - `key-custody/KC99`: the stage set, then `E207` lands `d-stage s`.
  - `crypto-primitives/K63`: the audit record steps per entry; its design
    owes five changes after this (`docs/arcs/parts/crypto-primitives-K35.md:596-615`). ⚑ *2026-11-22: the five are done in `docs/arcs/parts/crypto-primitives-K63.md` §7 (`:392-657`), audited and minted as `E415`.*
  - `E215` step 6 derives through `derive-key` as step 2 types it; `E215`'s
    own ⚑ (CP-91) already marks its old reading of `derive` over a `Node`
    (`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:327-328`).
  - `records/author-calls.md:829`: held; D8.
- **Owed outside this SPEC:**
  - How an opened tree's profile reaches `keyix`'s derivations, so that
    `derive-key` refuses a label the tree gives a `Node` or a `Ratchet`, is
    homed at `key-custody/KC100` (`docs/arcs/key-custody-arc.md:698`),
    `open`; the design puts the kind under the tree's profile
    (`docs/arcs/parts/crypto-primitives-K35.md:581`). Until it lands, L2
    and L3 pin the gap. The SPEC's former FLAG 1 asked for that home and
    is closed by it.
  - The `E214` SPEC: nothing for `kr` (D1). Its census line
    (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:264`)
    names two keys; step 4 widens the judge to three, and that line owes a
    one-line note so the text stays true after `E216` lands.
  - ⚑ lines owed on the design, none edited here:
    `docs/arcs/parts/crypto-primitives-K35.md:54` records `K4`'s trailing
    length, which `K23` subsumes and the `E206` SPEC no longer absorbs (the
    law at `:199-201` and checks 2 and 9 at `:295-296` and `:652-654` are
    right as written); `:497-498`, `:629-631` and `:653` spell
    `d-ratchet 0` and `d-ratchet 1`, which `E207` writes `(d-ratchet rs-node)`
    and `(d-ratchet rs-next)`; `:361-362` and §7 item 2 (`:364-367`) give
    `Node` a `Bytes` field and `derive` a parent of any length, and owe the
    32 B hold the `E206` SPEC returned to them.
  - Research: `K35-R1`, `K35-R2`; how published libraries present a
    derivation key and a ratchet (ring, libsodium, Strobe, Xoodyak, Signal),
    pinned.
  - The revisit of requirement 7 at `docs/arcs/crypto-primitives-arc.md:161`
    against `records/author-calls.md:639` (the design's question 11).
- **Follow-on:** `E214` step 2 after step 1 here, `E214` step 3 after step 2
  here; `E244` and every keyed module reaching keys through `derive-key`;
  this element's revisit when an edge's context holds two fields (D4).
- **Related:** [[arcs/parts/crypto-primitives-K35]],
  [[arcs/parts/crypto-primitives-K36]], [[arcs/crypto-primitives-arc]],
  [[arcs/key-custody-arc]], [[arcs/enforcement-arc]] `N53`, `N54`,
  [[decisions/decision-ceremony]], [[banks/attack-position]],
  [[records/lenses/gaps]] GAP-28, GAP-29, [[records/lenses/problems]]
  PRB-235, `E40`, `E206`, `E207`, `E208`, `E212`, `E214`, `E215`, `E242`,
  `E243`, `E244`, `E331`, [[working-discipline]].

## 6. SPEC audit, 2026-11-22

The bundle came from `python3 tools/pack/pack.py E216 --audit spec`. Probes
were copied from the SPEC run's scratch into the session scratchpad's
`E216-audit/p/` and re-run on the released `bin/chirality-bin`: r1 and r2
exit 7; u2, m1 and m1c fail at load with the messages
`docs/arcs/parts/crypto-primitives-K35.md:528-535` quotes; mu1c exits 136;
x1, x4 and nr2 exit 42; x2 and x3 fail at lowering, `lambda stays upper`;
nr1 fails `load: type mismatch`. Two new probes:

| # | form | result |
|---|---|---|
| b1 | two chains from one `Node` under `d-link`, contexts 0 and 1, handed to a def that takes either in the other's place | loads, exits 7 |
| b2 | an outside `Node` derived at the exact path `ratchet` passes to `work`, handed beside the step's node to a def needing one index for both | `load: type mismatch`; the twin reading each at its own index exits 7 |

**Verdict: PASS after 18 fixes.** No blocking FLAG.

**The charter.**

1. **Citation truth.** Read at their cites: `docs/elements/specs/E206-keccak-sponge-SPEC.md:374`,
   `:575-782`, `:784-908`; `docs/arcs/parts/crypto-primitives-K23.md:160-175`;
   `docs/elements/specs/E207-domain-separator-SPEC.md:93`, `:97`, `:108`,
   `:208`, `:459`; `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:84`,
   `:146-192`, `:256-332`; `docs/arcs/key-custody-arc.md:698`;
   `docs/arcs/parts/crypto-primitives-K35.md:54`, `:180-309`, `:340-781`.
   False after the `E206` re-audit: §2's sponge row (the `E206` SPEC as
   `draft`, the trailing length, the drift note), T2's and T9's strings,
   D5's cite. FIXES 1 to 6.
2. **Code-forces honesty.** The SPEC re-decided nothing the design settled.
   It claimed `Node`'s bytes reach `derive` safely with no word on who holds
   them at 32 B or keeps them secret: no type does (FIXES 5, 6). The census
   row is true as written; `ratchet`'s read of `rb` is a body read the census
   does not see, admitted by the rule and by no exception (FIX 11).
3. **Plan sizing.** Each step is one commit. Step 4 told `E214`'s step 5 to
   be built differently if it had not landed, against its own rests-on; cut
   to a one-line predicate in a judge `E214` steps 5 and 6 build first
   (FIX 10). Step 4's call built a fresh token where the design moves `r`'s
   own (FIX 9). No step touches the compiler's closure.
4. **Gate soundness.** Every row has a mutant the front end runs, or is a pin
   with its limit named. F1 to F3 read as passing at step 5 while x1 and
   nr2 load today; restated as refusals that hold once `N54` and `E331` are
   built (FIX 12). T2 and T9 pinned no bytes; they now pin computed ones
   (FIXES 1, 2).
5. **Residue.** Every `E#` named is minted. FLAG 1's home now exists,
   `key-custody/KC100` (FIX 15).

**The brief, point by point.**

1. **The trailing length.** Gone: `E206` absorbs `enc-derive`, the parent's
   32 B and the context. T2 hashes `40 02 01 00 ‖ P ‖ C`, 52 B, and T9
   `46 02 01 00 00 ‖ P` and `46 02 01 00 01 ‖ P ‖ X`, with the 32 B read of
   each written in the rows (FIXES 1 to 3).
2. **The parent's 32 B.** No type of this element holds it. Derived nodes
   and chains are 32 B by `derive`'s read; the root is whatever `with-root`
   is handed. This SPEC shares `E206`'s wait on the revisit of
   `docs/arcs/parts/crypto-primitives-K35.md` §7 item 2 and does not
   discharge it (FIX 5).
3. **Row 7f.** Named as a wait for steps 2, 4 and every `derive` call, with
   the secrecy of a node's bytes stated as resting on it and on `keyix`'s
   choice of callee (FIX 6).
4. **The brand.** r1 and r2 hold; `kr` stays at `with-root` alone. Attack:
   two chains from one parent under one label are interchangeable before
   their first step (b1), since a context is unindexed by the design's
   question 1; inside a step the callback's binder is rigid, so a step's
   values are taken for nothing outside it whatever term is passed (b2).
   `with-root`'s rigid brand reaches the chain through `derive-ratchet`'s
   `(kd i d)` (FIX 16).
5. **The census.** Order fixed: `E214` steps 5 and 6 first, one predicate
   line, C1 to C9 and M5 to M10 unchanged (FIX 10). `rb` read by `ratchet`
   is no second reader under the rule as written (FIX 11).
6. **What holds.** u2, m1, m1c refuse; mu1c runs; x1 and nr2 work today;
   x2 and x3 pass the checker. The SPEC says "named", never "reach" (FIX 12).
7. **Limits.** Byte-equality across kinds cites `KC100`; one-way only below
   the start; no erasure (`KC18`, `CU4`, `KC17`); `K35-R2` unpinned. "eras",
   "destr", "forward secre" and "cannot recover" each carry a qualifier.
8. **Labels.** `E207`'s revisit (CP-92) wrote `d-ratchet (pos RStep)`,
   `rs-node` and `rs-next`; respelled throughout, and steps 4 and 5 wait on
   its re-audit passing (FIXES 7, 8, 17). `d-stage s` waits on `KC99`; no
   step writes it.
9. **No root.** `derive-ratchet` takes a `Node` alone; T13, F3 and R1 show
   it.
10. **Waits.** Step 1 lands after `E214` step 1, so after `E207`, `N54` and
    `E331`, and before the sponge (FIX 13). The landing note names `:830`
    for step 6 and no dependence on `:829` (FIX 14).
11. **The design's law.** Right as written once the length is gone. The
    stale line is `docs/arcs/parts/crypto-primitives-K35.md:54`; the ⚑ list
    is in §5 (FIX 18).

**Prior art.** No new source. FD-62, FD-75 and FD-108 stand as §2 cites
them; ring, libsodium, Strobe, Xoodyak and Signal stay unpinned and owed. No
query ran.

**Owed by the orchestrator. Clerical; none edited here.**
- The ⚑ lines on the design listed in §5.
- The revisit of `docs/arcs/parts/crypto-primitives-K35.md` §7 item 2 with
  the `E206` SPEC: how `derive` holds the parent's 32 B.
- `E214`'s census line (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:264`):
  a one-line note that `E216` step 4 adds `Ratchet` to the key set.
- `K35-R1`, `K35-R2`, and the prior-art rows, as research.
