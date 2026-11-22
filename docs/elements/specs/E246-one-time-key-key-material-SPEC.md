---
element: E246
slug: one-time-key-key-material
title: "**The one-time key: key material one consumer spends, built only by a named generator that itself spends an unrepeatable input**"
design: arcs/parts/crypto-primitives-K55.md
status: draft
updated: 2026-11-22
---

# E246 SPEC: **The one-time key: key material one consumer spends, built only by a named generator that itself spends an unrepeatable input**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K55.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

> **Scheduling.** The author's standing order holds the crypto lane until the
> memopts track finishes, so this plan is for a later implement wave. Every step
> names the property outside this element it rests on, so a revisit can hold or
> amend it one step at a time. A step whose property is absent waits. No step
> ships a weaker form in its place.

## 1. Deliverable

- **After this runs:** `lib/crypto/otk.chiral` holds `Otk`, a linear record over
  a source class, a length and E214's key term, built only by four generators
  that each spend an unrepeatable input, and spent only by the MAC consumer, the
  pad XOR and the receiver's entry. A second use, a drop, a copy, a forged key,
  a key opened outside its module, a key at another length or class than its
  consumer's, and a second tag through the `Bytes`-keyed kernel each fail to
  load, and one phase shows each refusal with a mutant that turns it off.
- **Chosen shape:** Shape B, a linear record whose constructors stay in its
  module, ruled by the author at `records/author-calls.md:704` (design §5,
  `K55.md:260-271`), on E242's quantity-1 field (`K55.md:180-184`). The rule
  under it is design §4 rules 1 to 5 (`K55.md:232-256`): four generators and no
  squeeze, a receiver's entry that returns a verdict, `Src` with four classes and
  the MAC taking `s-chacha0` alone, the length index, and no exit.
- **Non-goals:**
  - rewiring `aead-seal` and `aead-open` onto the record: `crypto-primitives/K58`
    (`records/author-calls.md:714`, option (a));
  - the nonce token, the failure cap and the replay window: `crypto-primitives/K30`,
    `K47`;
  - the export control itself, and its kept def: `enforcement/N54`; import scope:
    `enforcement/N53` (`E331`);
  - the tag's own index: `K56` (`E254`), design Q7;
  - wiping a spent key's bytes: `key-custody/KC17`, design Q8;
  - the Poly1305 and ChaCha20 kernels. Each is a primitive in its own right with
    its own element (`E254`, `E253`); this element changes neither.

## 2. What the code forces

Probes this run, on the released `bin/chirality-bin` (`6ba74a4d`), each a scratch
module resolved over `lib/` and compiled directly, deleted after. `otkp` holds
`(data Src () (s-chacha0) (s-drawn) (s-prf) (s-pwd))`, `(data Kb () (kbytes (b Bytes)))`,
`(data Otk ((s Src) (n I64)) (otk (1 kb Kb)))`, a generator
`otk-c0 (-> (w n I64) (=> Bytes Bytes (Otk s-chacha0 n)))` over `pl-otk`, a
drawn-class generator, and `mac32 (=> (1 k (Otk s-chacha0 32)) Bytes TagR)`. Each
fixture imports `otkp` as a second module.

| # | fixture | result |
|---|---|---|
| q1 | `mac32` over `otk-c0 32`, called directly from the importer | runs, exit 16 |
| q2 | `otk-c0 16` at `mac32` | `load: type mismatch` |
| q3 | an `s-drawn` key at `mac32` | `load: type mismatch` |
| q4 | a def taking `(w k (Otk s-chacha0 32))` that spends `k` twice | `load: function parameter of a linear type at quantity omega` |
| q5 | a generator's key let-bound and spent twice | `load: let binds a linear value at quantity omega` |
| q6 | the importer builds `(otk (kbytes (pl-zeros 32)))` and spends it at `mac32` | runs, exit 16: a forged key, GAP-28 |
| q7 | the importer calls `poly1305-mac` twice under one `pl-otk` key | runs, exit 32: O1, two tags under one key |
| q8 | a pad consumer generic in `(0 n I64)` whose body reads `n` | `load: linear binder usage mismatch` |
| q9 | the same consumer comparing `(blen b)` of the key's bytes with the message's | runs, exit 7 |

q1 is the design's O9 case across a module boundary, and it lowers: E243's steps 1
and 2 (`aff047bc`, `e81a2950`) are in the released binary. q4 and q5 are E242
(`checker-core/CK31`, built) refusing a twice-spent `Otk`. q6 and q7 are the
forgery and the bare-kernel repeat that hold until `enforcement/N53` and
`enforcement/N54` land.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the record, `K55.md:180` | `(data Otk ((s Src) (n I64)) (otk (1 kb Kb)))`, linear by its quantity-1 field | q4, q5 | agrees |
| the MAC's strict site `(Otk s-chacha0 32)`, `K55.md:189`, `:391` | lowers on the promoted binary ahead of E243's gate | q1, q2, q3 | agrees. The wait is E243's gate landing (`E243` SPEC `audited`, ledger `design`) |
| the pad's run-time length check, `K55.md:250-252` | the XOR checks the message's length "against `n`" | `n` is erased at the consumer, and a body that reads it is refused (q8) | constrains. The XOR compares the message's length with the key's byte length (q9), and each generator refuses bytes whose length differs from its `(w n I64)` argument, so the byte length is `n` by construction |
| the kept kernel, `K55.md:184`; `poly1305-mac` at `lib/crypto/poly1305.chiral:183-185` | kept by N54's question (2), a kept def, or by typing the kernel's key at `Kb` "with `pl-otk` returning a `Kb`"; "either closes O1" | the kernel casing a `Kb` needs `Kb`'s constructor in the kernel's module. Then `crypto/otk` cannot build a `Kb` for a drawn, derived or password key without an exported maker, which is a forgery route. With `Kb` in `crypto/otk`, `poly1305-mac` cannot case it | constrains. The `Kb` route holds only with the record, its four generators and the kernel in one module. This SPEC puts the record in its own module (the ledger's module key `otk`, `docs/elements/ledger.md:499`), which rests on N54's question (2) giving a kept def that named importers reach. An N54 answer with no such reach triggers a `revisit` of this SPEC, with the record's module as its subject |
| the kernel's other callers | the gate reaches the kernel from phase 31's G3 alone (`K55.md:414`) | G3 calls `poly1305-mac` at `tools/test/crypto.sh:212`, and `E254`'s audited gate calls `poly1305-mac`, `f-mul`, `f-final` and `f5` from outside the module (`E254` SPEC §2, `:51`; `K56.md:507`, Q19). `pl-otk` has no caller outside `crypto/poly1305` | constrains. The kernel-keeping step keeps phase 31 and `E254`'s phase green through the same named-importer reach |
| `otk-chacha0`'s session key, `K55.md:393-395` | `K57`'s block entry takes `ChaKey` and `ChaNonce` and refuses `Bytes` | `E253` SPEC step 1 defines them (`:194-215`), `status: blocked` on its R1 (`:16-17`, `:65`): the AEAD's three calls in `poly1305.chiral` are `K58`'s | constrains. `otk-chacha0` calls `chacha-block` at counter 0 on `E253`'s typed entry and slices bytes 0 to 31 itself, as `pl-otk` does at `poly1305.chiral:209-210`. `pl-otk` stays with the AEAD until `K58` rewires it |
| the nonce `otk-chacha0` hands back, owed by the audit as `K58`'s A1 (`K55.md:537-540`) | unstated in rule 1 | `K30`'s token is a bare linear `porttype` the seal reads its value from (`docs/arcs/parts/crypto-primitives-K30.md:161-168`); the seal still needs the nonce for counter 1 and for the wire | constrains. `otk-chacha0` spends the token and returns a linear result record holding the key and the token's nonce as a `ChaNonce` (step 4). The token read is a crossing, so `otk-chacha0` is an effect (`=>`), and `crypto/otk`'s `(module …)` form restates its category at that step under the form `K30`'s SPEC gives the crossing |
| `otk-draw`'s input, `K55.md:234-235` | "E215's cap, the secret draw going into custody's carrier" | E215's law 2 bars a crypto module from importing the entropy registry (`docs/arcs/parts/crypto-primitives-K18.md:286-287`), and E215 step 1 refuses a crypto module whose closure reaches `ports/ports` or `ports/file` (`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:135-141`). `lib/capability/secret.chiral:16` imports `ports/ports` | constrains. The caller's draw spends E215's cap. `otk-draw` takes the draw's result in custody's linear carrier, which law 2's "arrives as an argument or through custody" admits, and spends it. The step waits on `KC17`'s carrier having a closure with no port in it |
| E214's census, `E214` SPEC step 5 | the record takes E214's key term (`K55.md:182`, Q7) | every importer of `crypto/keyix` states one `(List KeyGuar)` line (`E214` SPEC `:25-31`, `:152-166`). An extent declaring an indexed output holds exactly one send exit and one receive exit (`:274-275`). C6 prints the tree's lines (`:290-293`) | constrains. `crypto/otk` states `otk-guar` holding `g-brand` and `g-path`, as `keyix`'s line does (`:164`), and declares no indexed output (the tag's index is `K56`'s), so the exit count does not read it. If E214 lands first, C6's expected print gains `otk` in step 1's commit |
| the census carrier, `K55.md:354-357` | a source scan or a signature walk, the SPEC's | `E214` SPEC builds its census on `lib/evidence/blob-owner.chiral` over every `crypto/` extent, its type heads resolved (`:102-109`) | constrains. C1 and R1 are a signature walk over `crypto/otk`'s extent on the same instrument |
| the export map | every def and constructor leaves its module | `exports-of` (`lib/module/loader.chiral:211`) maps each through `def->export` (`:202`) | agrees: q6 and q7. N54 changes it |

- **Constraints carried into §3:** E242 is built and E243's gate lands before
  step 4. N53 (`E331`, audited) and N54 (`open`, no design) land before step 1.
  The pad compares byte lengths. The record sits in `crypto/otk`, resting on a
  kept def with a named-importer reach. Phase 31's G3 and `E254`'s phase stay
  green through the kernel-keeping step. `otk-chacha0` reads `E253`'s typed
  entry and returns its nonce beside the key. `otk-draw` takes custody's carrier.
  `crypto/otk` states its `KeyGuar` line.
- **Refusals:** none. Every target admits Shape B.

**Out of this element's reach, stated so no one reads it as covered.** The
no-exit rule holds of `Otk`. `chacha-block` and `chacha-xor` admit counter 0
(`lib/crypto/chacha.chiral:150-155`, `:195-197`; `E253` types the counter
`(refine I64 (>= 0) (< 4294967296))`, `:205`, `:215`), so a holder of the session
key and a seal's nonce recomputes the counter-0 block, the one-time key's bytes,
through `K57`'s entries. RFC8439:1430-1433 names the repeat this allows. Whether
the AEAD's session key reaches a counter-0 call outside `otk-chacha0` belongs to
`K57` and `K58`, and §5 owes them the text.

## 3. Change plan (ordered, commit-sized)

Every step touches `lib/` or `prog/` and owes the build rule in
[[working-discipline]]: build-new, test, promote, generations from the same blob
until two consecutive ones agree, a non-empty check before every `cmp`, a stop at
`C4`. Each step adds its gate rows and mutants to the one phase that step 1 opens,
and its done-when is its rows green and its mutants red on their pinned red sets.

### Step 1: the record, its indices, the guarantee line, and the gate floor
- **Rests on:** `E242` (built); `E214`'s `KeyIx` and `KeyGuar` (SPEC `draft`);
  `enforcement/N53` (`E331`, audited, unbuilt); `enforcement/N54`'s kept
  constructor (`open`); `E208`'s judge floor (built).
- **Target:** new `lib/crypto/otk.chiral`, `(module crypto/otk (cat A) (alt upper))`
  on `poly1305.chiral:22`'s precedent, importing `prelude/prelude`,
  `crypto/keyix`, `crypto/keyguar`; new `tools/test/otk.sh`, new
  `prog/gate-otk.chiral` (entry `gate-otk-main`, a raw entry module importing
  `evidence/gate-judge` and `evidence/expect` and never `crypto/otk`, no
  `extern`, no `porttype`), fixtures under `tools/test/samples/e246/`;
  `tools/test/run-tests.sh`, one `run_phase` line at the next free number.
- **Change:**
  - `(data Src () (s-chacha0) (s-drawn) (s-prf) (s-pwd))`,
    `(data Kb () (kbytes (b Bytes)))`,
    `(data Otk ((s Src) (n I64) (i KeyIx)) (otk (1 kb Kb)))`. `otk` and `kbytes`
    kept in N54's form; `Src`, `Otk` and the class constructors exported.
  - `otk-guar`, one def typed `(List KeyGuar)` holding `g-brand` and `g-path`.
  - The harness builds and never judges, on `tools/test/linear-record.sh`'s
    pattern: it compiles each fixture and each module mutant (a scratch `lib/`
    with one edit to `crypto/otk.chiral`) as a child through `gj-run` under a
    written `Deadline`, and hands the judge `<key> <path>` lines. A refusal row
    is `ex-has` on its needle in the child's stderr; an accept row is the child's
    exit. Each mutant's source is asserted to differ from the base, and its whole
    red set is pinned. The judge ends in `gj-tally`.
  - Rows added: L1 to L5 (§4); F1 and F2, each written once importing
    `crypto/otk` and once later in the blob without the import; C1. Mutants:
    M-W, M-C, M-B, M-D.
  - If E214 has landed, its C6 expected print gains `otk` in this commit.
- **Size:** M. Module about 25 lines; judge about 120 lines at this step,
  harness about 60.

### Step 2: the pad XOR
- **Rests on:** step 1; the prelude's `bxor` and guarded byte read.
  `native-protocol/N6` (`open`) is the word op's later home and is no wait: the
  op is the same `bxor` when N6 gathers it.
- **Target:** `lib/crypto/otk.chiral`: `PadR`, `otk-xor`, a run helper.
- **Change:** `(data PadR () (pad-ok (out Bytes)) (pad-len (want I64) (got I64)))`.
  `otk-xor (-> (0 s Src) (0 n I64) (0 i KeyIx) (=> (1 k (Otk s n i)) Bytes PadR))`
  cases `k`, cases `kb` inline, and returns `pad-len` when `(blen msg)` differs
  from `(blen b)` (q9), else the XOR in one accumulator `bcat` per 64-byte run,
  on `cx-run`'s shape (`chacha.chiral:168-175`). Generic in `Src`: the pad takes
  all four classes (rule 3). Rows added: N2, N3, A2. Mutant: M-P.
- **Size:** S, about 20 lines.

### Step 3: the kernel kept
- **Rests on:** `enforcement/N54`'s question (2), a kept def that named importers
  reach (§2). Without that answer this step waits, and an answer with no reach is
  a `revisit` of this SPEC.
- **Target:** `lib/crypto/poly1305.chiral`, at `poly1305-mac` (`:183-185`) and
  `pl-otk` (`:209-210`), in N54's form.
- **Change:** `poly1305-mac` and `pl-otk` kept to `crypto/poly1305`, reached by
  `crypto/otk`, by phase 31's G3 fixture and by `E254`'s judge, and by no other
  importer. `aead-seal` and `aead-open` call them in-module until `K58` rewires
  them. No line of `E254`'s edits (`poly1305.chiral:3-9`, `:63-69`, `:135-179`,
  `E254` SPEC `:58`) moves. Rows added: F3. Mutant: M-K.
- **Size:** S, a few lines, by N54's form.

### Step 4: `otk-chacha0` and the MAC consumer
- **Rests on:** `crypto-primitives/K30`'s token (`designed`, `unminted`, blocked on
  its Q2 and Q3); `E253`'s `ChaKey`, `ChaNonce` and typed `chacha-block` (SPEC
  `blocked`, R1); `E243`'s gate (SPEC audited; q1 lowers today); step 3.
- **Target:** `lib/crypto/otk.chiral`: `OtkC0R`, `otk-chacha0`, `TagR`, `otk-mac`.
- **Change:**
  - `otk-chacha0` takes the session key as `E253`'s `ChaKey` under its index
    `i` and spends one `K30` token. It reads the token's nonce, which consumes the
    token, computes `(bslice (chacha-block key nonce 0) 0 32)` and returns
    `(otk-c0-r (1 k (Otk s-chacha0 32 i)) (nonce ChaNonce))`. That record is
    linear by E242. It is an effect (`=>`), and the module's category line is
    restated under `K30`'s crossing form.
  - `otk-mac (-> (0 i KeyIx) (=> (1 k (Otk s-chacha0 32 i)) Bytes TagR))` cases
    `k` and `kb` inline and returns `(tag-r (poly1305-mac b msg))` (O12, q1).
    Its domain names `s-chacha0` and 32 alone. `:696` is ruled (a): the pair sits
    at one site, `K58`'s, and no bare Poly1305 site comes, so rule 3 holds.
  - Guarantee line beside it, rule 3's tier: uniform up to ChaCha20's PRF
    advantage (FD-102 §2 to §4).
  - Rows added: A1, N1, I1. Mutants: M-N, M-I.
- **Size:** S to M, about 25 lines.

### Step 5: the receiver's entry
- **Rests on:** step 4; `K30`'s failure cap (`K30` Q3, `NEEDS-AUTHOR`), which the
  entry's signature takes once `K30`'s SPEC fixes its form; `K47`'s replay window
  (FD-102's `q_v`); `E248`'s `pin-open` and pin reader (SPEC audited) for V0 to V2.
- **Target:** `lib/crypto/otk.chiral`: `otk-chacha0-open`, its verdict sum.
- **Change:** `otk-chacha0-open` takes the session key, a received `ChaNonce`,
  the MAC input, the received tag and `K30`'s failure-cap handle, and returns
  `(data OtkV () (otk-match) (otk-mismatch))`. It builds the counter-0 key as
  step 4 does and spends it inside: `otk-mac`, then the 16-byte compare that reads
  every byte (`te-fold`'s shape, `poly1305.chiral:232-239`). No key and no key
  byte leaves it (rule 2). Rows added: R1, V0, V1, V2, read from `RFC8439` through
  `pin-open` under `pv-fixed`: the key RFC8439:1276-1278, the nonce from the
  fixed-common part and IV at RFC8439:1280-1284, the MAC input RFC8439:1351-1361,
  the tag RFC8439:1366-1367. Mutants: M-R, M-1, M-2.
- **Size:** S to M, about 20 lines module, about 50 judge.

### Step 6: `otk-derive`
- **Rests on:** `E216`'s `derive-key` and its unique edge (minted, `design`, no
  SPEC), which takes `E206`'s `derive` (SPEC `blocked`); `E214`'s `Key i` and
  `key-bytes` (`E214` SPEC `:157-160`).
- **Target:** `lib/crypto/otk.chiral`: `OtkR`, `otk-derive`.
- **Change:** `(data OtkR ((s Src) (n I64) (i KeyIx)) (otk-ok (1 k (Otk s n i))) (otk-short (want I64) (got I64)))`.
  `otk-derive` takes `(w n I64)` and the derived child `(Key (kd p d))` that
  `E216`'s edge returns, reads it through `key-bytes`, and returns an
  `(Otk s-prf n (kd p d))`, or `otk-short` when its length differs from `n`.
  Tier: the keyed sponge's PRF bound (`docs/elements/catalog.md:665`). Rows
  added: S2. Mutant: M-S, red S2 at this step.
- **Size:** S, about 12 lines.

### Step 7: `otk-draw`
- **Rests on:** `key-custody/KC17`'s carrier and `Secret`'s lowering (GAP-31,
  `open`), with a closure free of ports (§2); `E215`'s law 4 and its step 4
  (SPEC `blocked` on R1). This step holds under both answers to E215's R1. The
  caller's draw spends E215's cap either way, and `otk-draw` takes custody's
  carrier either way. The answer moves only the guarantee line's tier: uniform
  for a draw that crosses to the kernel on every call, and uniform up to the
  generator's PRF advantage for a seeded userspace generator (E215 R1,
  `:93-105`). The line is written at this step from R1's answer.
- **Target:** `lib/crypto/otk.chiral`: `otk-draw`.
- **Change:** `otk-draw` takes `(w n I64)` and custody's opened key at quantity 1,
  spends it, and returns an `(Otk s-drawn n i)` under the root index `with-root`
  gives it (`E214` SPEC `:184`), or `otk-short`. Rows added: S1. M-S red set
  grows to S1 and S2.
- **Size:** S, about 12 lines.

### Step 8: `otk-pwd`
- **Rests on:** `crypto-primitives/K34`'s derivation (`designed`, `unminted`);
  `K60` prices its tier.
- **Target:** `lib/crypto/otk.chiral`: `otk-pwd`.
- **Change:** `otk-pwd` takes `(w n I64)` and `K34`'s derived answer, spent, and
  returns an `(Otk s-pwd n i)` or `otk-short`. Tier: the password's entropy,
  which `K60` prices. Rows added: S3. M-S red set reaches S1 to S3, its pinned
  set from here on.
- **Size:** S, about 12 lines.

## 4. Conformance gate

- **Baseline:** no `lib/crypto/otk.chiral`, no phase names E246. Phase 31
  (`tools/test/run-tests.sh:376`, `crypto.sh`) passes G3 through the bare kernel,
  and q6 and q7 run. The suite's last recorded line is 1,483 passed and 20 failed
  on shredtower against base 1,473 and 20 (`e725a009`). The implement wave
  re-takes its baseline at its own base.
- **Expected:** one new phase, `otk.sh` judged by `prog/gate-otk.chiral`, every
  row green and twelve mutants each killed on its pinned red set. Phase 31,
  `E254`'s phase and E214's phase stay green. The suite moves by that phase alone.
- **Named phase:** the `run_phase` line step 1 adds, at the next free number.
- **Rows** (needles are the measured messages, design O13 to O24 and q1 to q9):
  - L1 a def taking `(w k Otk)` spending `k` twice, `function parameter of a linear type at quantity omega`;
    L2 and L3 a key let-bound and spent twice, or left unspent, `let binds a linear value at quantity omega`;
    L4 a key in a `List`, `linear field hd`; L5 a key's inner record in a closure called twice, `field binder usage mismatch`.
  - A1 the MAC over one generator's key, exit 16. A2 the pad over a matching message, its exit (added here: the pad has no accept row in the design, and M-P needs one beside N3).
  - N1 a 16-byte key at `otk-mac`, `type mismatch`; N2 a pad at a consumer of another index, `type mismatch`; N3 a pad over a message of another length, `pad-len`, the fixture's exit naming it.
  - S1 to S3 an `s-drawn`, `s-prf` and `s-pwd` key at `otk-mac`, `type mismatch`.
  - I1 `otk-chacha0` handed raw nonce bytes, `type mismatch`.
  - F1 a constructor built outside, F2 a key cased outside, F3 the `Bytes`-keyed kernel called outside, each importing and not importing `crypto/otk`: N53's and N54's needles, measured at their builds.
  - C1 every export of `crypto/otk` that takes a key is a named consumer, and no export's codomain carries a key's bytes. R1 `otk-chacha0-open`'s codomain carries no key. Both by the signature walk on `blob-owner`.
  - V0 the fixture's key, nonce, MAC input and tag equal the pin lines; V1 `otk-chacha0-open` over them returns `otk-match`; V2 the tag's last byte changed returns `otk-mismatch`.
- **Mutants**, each actually built and run:

  | mutant | edit | red set |
  |---|---|---|
  | M-W | the `kb` field at ω | L1 to L5 (O11) |
  | M-N | `otk-mac`'s length a fresh `(0 n I64)` | N1 |
  | M-P | the pad's length compare dropped | N3 |
  | M-S | `otk-mac` generic in `Src` | S1 to S3 |
  | M-I | `otk-chacha0` taking `Bytes` for its nonce | I1 |
  | M-C | `otk` and `kbytes` exported | F1, F2 |
  | M-K | the kernel exported | F3 |
  | M-B | an exported `otk-bytes` from a key to `Bytes` | C1 |
  | M-D | an exported `otk-drop` from a key to `Unit` | C1 |
  | M-R | `otk-chacha0-open` returning its key beside the verdict | R1 |
  | M-1 | counter 1 in place of 0 in the block call both entries share | V1 |
  | M-2 | the slice at bytes 32 to 63 | V1 (`K56.md:443`) |

  M-1 and M-2 are `pl-otk`'s two mutants, which `E254` hands to this element
  (`E254` SPEC `:33`, `:297`).
- **Done when:** the phase prints every row green and each of the twelve mutants
  matching its pinned red set, phases 31 and `E254`'s and E214's are green, and the
  compiler blob is byte-identical across the build rule's generations.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the AEAD's two entries on the record: `crypto-primitives/K58`
    (`records/author-calls.md:714`). `K58`'s A2 reads both entries calling the
    MAC consumer; under rule 2 only the seal does (`K55.md:537-540`).
  - the failure cap's value and the replay window: `K30` Q3, `K47`.
  - the export form: `enforcement/N54`. Its question (2) decides step 3 and the
    record's module (§2).
  - A.4's three rows: no home. `E254` Q21 (`K56.md:509`) found they convict
    nothing §2.8.2's tag misses, and reading a key's bytes outside the module is
    what this element forbids.
  - a seal-side vector through `otk-chacha0`: it needs a token at the RFC's
    nonce, and `K30`'s site table holds no row for this AEAD (`K55.md:541-542`).
  - the pad's allocation figure: `records/author-calls.md:715` (`unreviewed`)
    decides whether the pad XOR falls under requirement 5's zero per block; the
    figure is `crypto-primitives/K20`'s gate.
  - a pad indexed by its message's binder (O10), the stronger form for a share
    that exists before its pad: `key-custody/KC31`'s design.
  - a squeeze-class pad generator: joins rule 1 only if `key-custody/KC89`'s
    design takes the pad (`K55.md:238`).
  - wiping a spent key: `key-custody/KC17`.
- **Owed elsewhere, as text, none written by this run:**
  - `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`): this element as a
    consumer of question (2), needing a kept def reached by named importers
    (`crypto/otk`, phase 31's G3, `E254`'s judge). The `Kb` route alone keeps the
    kernel only with the record in the kernel's module (§2).
  - `crypto-primitives/K57` and `K58`: the counter-0 block stays computable
    through `chacha-block` and `chacha-xor` by any holder of the session key and
    nonce (§2, out of reach).
  - `key-custody/KC17`: `otk-draw` and E215's law 2 need custody's carrier with
    a closure free of `ports/ports` and `ports/file`; `capability/secret`
    imports `ports/ports` today (`lib/capability/secret.chiral:16`).
  - `crypto-primitives/K56`: if the tag's index lands in `crypto/otk`, E214's
    one-send-exit rule (`E214` SPEC `:274-275`) meets two outputs there, the tag
    and the pad.
  - the design, by a later `revisit` or `doc-audit`: §5's FLAG on `:696` closes,
    since `:696` was ruled (a) on 2026-10-14; `K24` is `E248`, SPEC audited, and
    `:734` is dissolved, where §6 reads `K24` blocked on `:734`.
- **Prior art.** FD-102 (`records/findings.md:3760`) prices the receiver's uses
  as `q_v` and makes the uniformity condition the source class carries. No `FD`
  row pins a typed one-time key; the design's queries over `records/findings.md`
  (`K55.md:507-511`) stand, and this run ran none new. Owed research, unpinned:
  ring's `agreement::EphemeralPrivateKey` and x25519-dalek's `EphemeralSecret`, an
  affine key consumed by its one call, Shape B's form; libsodium's
  `crypto_onetimeauth` taking bytes, Shape A's; what each does on the verifier's
  side. Haskell 2010's export list, the kept constructor's prior art, is owed at
  `enforcement/N54`.
- **Follow-on:** `E214`, `E215`, `E216`, `E243`, `E248`, `E253`, `E254`, `E331`
  (the waits and the shared files); roster rows `crypto-primitives/K30`, `K34`,
  `K47`, `K58`, `K60`, `enforcement/N54`, `key-custody/KC17`, `KC31`, `KC89`,
  `native-protocol/N6`.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K55]],
  [[arcs/enforcement-arc]], [[arcs/key-custody-arc]],
  [[decisions/decision-poly1305-key-generator]], [[records/findings]] FD-102.
