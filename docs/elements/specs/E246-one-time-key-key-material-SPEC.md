---
element: E246
slug: one-time-key-key-material
title: "**The one-time key: key material one consumer spends, built only by a named generator that itself spends an unrepeatable input**"
design: arcs/parts/crypto-primitives-K55.md
status: audited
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
    `enforcement/N53` (`E331`); a module naming its importers:
    `enforcement/N91` (`docs/arcs/enforcement-arc.md:1698`);
  - the session key's counter-0 confinement, the premise steps 4 and 5 rest
    on (§2): `crypto-primitives/K58` with `K57`'s typed entry `E253`
    (`docs/arcs/crypto-primitives-arc.md:1223`, the ⚑ of 2026-11-22);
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
| the pad's run-time length check, `K55.md:250-252` | the XOR checks the message's length "against `n`" | `n` is erased at the consumer, and a body that reads it is refused (q8) | constrains. The XOR compares the message's length with the key's byte length (q9), and each generator refuses bytes whose length differs from its `(w n I64)` argument, so the byte length is `n` by construction. The design takes this reading since CP-85 (`K55.md:254`, §8 point 3) |
| the kept kernel, `K55.md:184`; `poly1305-mac` at `lib/crypto/poly1305.chiral:183-185` | kept by N54's question (2), a kept def, or by typing the kernel's key at `Kb` "with `pl-otk` returning a `Kb`"; "either closes O1" | the kernel casing a `Kb` needs `Kb`'s constructor in the kernel's module. Then `crypto/otk` cannot build a `Kb` for a drawn, derived or password key without an exported maker, which is a forgery route. With `Kb` in `crypto/otk`, `poly1305-mac` cannot case it | constrains. The `Kb` route holds only with the record, its four generators and the kernel in one module. This SPEC puts the record in its own module (the ledger's module key `otk`, `docs/elements/ledger.md:499`) and keeps the kernel to named importers. Two forms give that reach: `enforcement/N91` on `crypto/poly1305`, the module naming `crypto/otk`, phase 31's G3 fixture root, `E254`'s judge and, after `K58`, the AEAD's own module (`docs/arcs/enforcement-arc.md:1698`, `open`, `E246` among its consumers); or N54's question (2) giving a kept def with that reach. The design takes the same reading since CP-85 (`K55.md:184`, §8 point 4, `:583-598`), and which form holds is N91's and N54's design. An answer giving neither reach triggers a `revisit` of this SPEC, with the record's module as its subject |
| the kernel's other callers | the gate reaches the kernel from phase 31's G3 alone (`K55.md:414`) | G3 calls `poly1305-mac` at `tools/test/crypto.sh:212`, and `E254`'s audited gate calls `poly1305-mac`, `f-mul`, `f-final` and `f5` from outside the module (`E254` SPEC §2, `:51`; `K56.md:507`, Q19). `pl-otk` has no caller outside `crypto/poly1305`. Nothing under `lib/` or `prog/` imports `crypto/poly1305`; `tools/test/crypto.sh:152` does | constrains. The kernel-keeping step keeps phase 31 and `E254`'s phase green through the same named-importer reach. The design names `E254`'s gate since CP-85 (`K55.md:414`, `:431`) |
| `otk-chacha0`'s session key, `K55.md:393-395` | `K57`'s block entry takes `ChaKey` and `ChaNonce` and refuses `Bytes` | `E253` SPEC step 1 defines them (`:194-215`), `status: blocked` on its R1 (`:16-17`, `:65`): the AEAD's three calls in `poly1305.chiral` are `K58`'s | constrains. `otk-chacha0` calls `chacha-block` at counter 0 on `E253`'s typed entry and slices bytes 0 to 31 itself, as `pl-otk` does at `poly1305.chiral:209-210`. `pl-otk` stays with the AEAD until `K58` rewires it. `E253` step 1's counter type is owed an amendment from the counter-0 home below (`docs/arcs/parts/crypto-primitives-K78.md:132-141`): a narrower refinement, entry reach or key type, never a value-level refusal, which would refuse this generator's own call. Steps 4 and 5 call counter 0 in whatever form that amendment gives |
| the nonce `otk-chacha0` hands back, owed by the audit as `K58`'s A1 (`K55.md:537-540`) | unstated in rule 1 | `K30`'s token is a bare linear `porttype` the seal reads its value from (`docs/arcs/parts/crypto-primitives-K30.md:161-168`); the seal still needs the nonce for counter 1 and for the wire | constrains. `otk-chacha0` spends the token and returns a linear result record holding the key and the token's nonce as a `ChaNonce` (step 4). The token read is a crossing, so `otk-chacha0` is an effect (`=>`), and `crypto/otk`'s `(module …)` form restates its category at that step under the form `K30`'s SPEC gives the crossing |
| `otk-draw`'s input, `K55.md:234-235` | "E215's cap, the secret draw going into custody's carrier" | E215's law 2 bars a crypto module from importing the entropy registry (`docs/arcs/parts/crypto-primitives-K18.md:286-287`), and E215 step 1 refuses a crypto module whose closure reaches `ports/ports` or `ports/file` (`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:135-141`). `lib/capability/secret.chiral:16` imports `ports/ports` | constrains. The caller's draw spends E215's cap. `otk-draw` takes the draw's result in custody's linear carrier, which law 2's "arrives as an argument or through custody" admits, and spends it. The step waits on `KC17`'s carrier having a closure with no port in it. The design takes this reading since CP-85 (`K55.md:235`, §8 point 8), and the randomness design's revisit (CP-84, `records/crypto-primitives.md:769`) keeps its Axis 1: every draw crosses the cap to the generator below it |
| E214's census, `E214` SPEC step 5 | the record takes E214's key term (`K55.md:182`, Q7) | every importer of `crypto/keyix` states one `(List KeyGuar)` line (`E214` SPEC `:25-31`, `:152-166`). An extent declaring an indexed output holds exactly one send exit and one receive exit (`:274-275`). C6 prints the tree's lines (`:290-293`) | constrains. `crypto/otk` states `otk-guar` holding `g-brand` and `g-path`, as `keyix`'s line does (`:164`), and declares no indexed output (the tag's index is `K56`'s), so the exit count does not read it. If E214 lands first, C6's expected print gains `otk` in step 1's commit |
| the census carrier, `K55.md:354-357` | a source scan or a signature walk, the SPEC's | `E214` SPEC builds its census on `lib/evidence/blob-owner.chiral` over every `crypto/` extent, its type heads resolved (`:102-109`) | constrains. C1 and R1 are a signature walk over `crypto/otk`'s extent on the same instrument |
| the export map | every def and constructor leaves its module | `exports-of` (`lib/module/loader.chiral:211`) maps each through `def->export` (`:202`) | agrees: q6 and q7. N54 changes it |

- **Constraints carried into §3:** E242 is built and E243's gate lands before
  step 4. N53 (`E331`, audited) and N54 (`open`, no design) land before step 1,
  and N91 (`open`, no design) before step 3.
  The pad compares byte lengths. The record sits in `crypto/otk`, and the
  kernel reaches named importers through N91 or a kept def with that reach.
  Phase 31's G3 and `E254`'s phase stay
  green through the kernel-keeping step. Steps 4 and 5 rest on the counter-0
  premise below and do not claim it. `otk-chacha0` reads `E253`'s typed
  entry and returns its nonce beside the key. `otk-draw` takes custody's carrier.
  `crypto/otk` states its `KeyGuar` line.
- **Refusals:** none. Every target admits Shape B.

**The premise steps 4 and 5 rest on, held outside this element.** One use per
byte string for the Poly1305 key rests on a premise the design states at
settled point 4, rule 1 and §8 point 7 (`K55.md:125`, `:233`, `:632-639`): the
AEAD's session key reaches ChaCha20's counter 0 through `otk-chacha0` and
`otk-chacha0-open` alone, and its stream starts at counter 1. It does not hold
today. `chacha-block` and `chacha-xor` admit counter 0
(`lib/crypto/chacha.chiral:150-155`, `:195-197`; `E253` types the counter
`(refine I64 (>= 0) (< 4294967296))`, `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:205`, `:215`). Two probes re-run by this
SPEC's audit on the released binary show both paths: `chacha-xor` at counter 0
over 32 zero bytes keys `poly1305-mac` to the tag `pl-otk`'s bytes give, exit 1
(the design's K1); a tag from `(bslice (chacha-block k n 0) 0 32)` over
`aead-seal`'s MAC input equals the seal's own, exit 2 (K2). RFC8439:1430-1433
names the repeat the first allows. The `ChaNonce` that step 4 hands back beside
the key is a path too until the premise holds (`K55.md:637-639`).

The premise's home is `crypto-primitives/K58`'s roster row with `K57`'s typed
entry `E253` (`docs/arcs/crypto-primitives-arc.md:1223`, the ⚑ of 2026-11-22,
FLAG K55-F1): the stream entry starts at counter 1, and counter 0 is reachable
through the one-time-key generator alone. `K58` is `designed` and `unminted`.
This element neither claims the premise nor builds any part of it, and no row
of §4 tests it; the refusal of a session key at counter 0 outside the two
entries is the home's row. Every row of §4 is true, once its step lands, of the
values it names, with or without the premise. Two readings are true only once the home lands: step 4's guarantee line
(one use per byte string under ChaCha20's PRF advantage), and R1 with C1 read as
"no byte of the key exists outside an `Otk` and the receiver's entry". As
signature facts R1 and C1 hold from the step that adds them.

The premise holds only once `pl-otk`'s counter-0 call (`poly1305.chiral:209-210`)
is gone, which is `K58`'s rewire, landing after this element
(`records/author-calls.md:714`). So steps 4 and 5 build before the premise holds,
and the claim waits on the home, not their build. The design lists the
confinement among its build waits (`K55.md:398`, `:649-650`); read against
`records/author-calls.md:714` that is a wait on the claim, and the home's
design sequences the two.

## 3. Change plan (ordered, commit-sized)

Every step touches `lib/` or `prog/` and owes the build rule in
[[working-discipline]]: build-new, test, promote, generations from the same blob
until two consecutive ones agree, a non-empty check before every `cmp`, a stop at
`C4`. Each step adds its gate rows and mutants to the one phase that step 1 opens,
and its done-when is its rows green and its mutants red on their pinned red sets.

### Step 1: the record, its indices, the guarantee line, and the gate floor
- **Rests on:** `E242` (built); `E214`'s `KeyIx` and `KeyGuar` (SPEC `audited`);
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
  - If E214's census (its step 5) has landed, its C6 expected print gains
    `otk` printing `g-brand g-path` in this commit; if not, that census owes
    the line when it lands. `crypto/poly1305` stays in C6's non-carrier pin
    (`E214` SPEC `:290-293`), since no step here moves it onto the index.
- **Size:** M. Module about 25 lines; judge about 120 lines at this step,
  harness about 60.

### Step 2: the pad XOR
- **Rests on:** step 1, and through it N53 and N54; the prelude's `bxor` and guarded byte read.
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
- **Rests on:** step 1; the kernel's named-importer reach (§2): `enforcement/N91`
  (`docs/arcs/enforcement-arc.md:1698`, `open`, no design, waiting on N53 and
  N54), or `enforcement/N54`'s question (2) giving a kept def with that reach.
  Without one of them this step waits, and an answer giving neither is a
  `revisit` of this SPEC.
- **Target:** `lib/crypto/poly1305.chiral`, at its `(module …)` form (`:22`), or
  at `poly1305-mac` (`:183-185`) and `pl-otk` (`:209-210`), in the form N91 or
  N54 gives.
- **Change:** `poly1305-mac` and `pl-otk` reached by `crypto/otk`, by phase 31's
  G3 fixture root and by `E254`'s judge, and by no other importer: under N91,
  `crypto/poly1305` names those importers and stays an ordinary exporter; under
  N54, the two defs are kept with that list. `aead-seal` and `aead-open` call them in-module until `K58` rewires
  them. No line of `E254`'s edits (`poly1305.chiral:3-9`, `:63-69`, `:135-179`,
  `E254` SPEC `:58`) moves. Rows added: F3. Mutant: M-K.
- **Size:** S, a few lines, by N91's or N54's form.

### Step 4: `otk-chacha0` and the MAC consumer
- **Rests on:** `crypto-primitives/K30`'s token (`designed`, `unminted`, blocked on
  its Q2 and Q3); `E253`'s `ChaKey`, `ChaNonce` and typed `chacha-block` (SPEC
  `blocked`, R1), with its counter type in the form the counter-0 home's
  amendment gives (§2); `E243`'s gate (SPEC audited; q1 lowers today); step 3,
  and through it N91 or N54's kept def; N53 and N54 through step 1. Its one-use
  claim rests on the counter-0 premise (§2), homed on `K58`'s row with `E253`;
  the step builds before it holds and does not claim it.
- **Target:** `lib/crypto/otk.chiral`: `otk-c0-bytes`, `OtkC0R`, `otk-chacha0`,
  `TagR`, `otk-mac`.
- **Change:**
  - `otk-c0-bytes (-> ChaKey ChaNonce Bytes)`, kept in the module, is
    `(bslice (chacha-block key nonce 0) 0 32)`: the file's one counter-0 call,
    the literal 0 and the slice each written once, and the def both entries
    call (step 5), so M-1 and M-2 edit one site and V1 convicts both.
  - `otk-chacha0` takes the session key as `E253`'s `ChaKey` under its index
    `i` and spends one `K30` token. It reads the token's nonce, which consumes the
    token, applies `otk-c0-bytes` and returns
    `(otk-c0-r (1 k (Otk s-chacha0 32 i)) (nonce ChaNonce))`. That record is
    linear by E242. It is an effect (`=>`), and the module's category line is
    restated under `K30`'s crossing form.
  - `otk-mac (-> (0 i KeyIx) (=> (1 k (Otk s-chacha0 32 i)) Bytes TagR))` cases
    `k` and `kb` inline and returns `(tag-r (poly1305-mac b msg))` (O12, q1).
    Its domain names `s-chacha0` and 32 alone. `:696` is ruled (a): the pair sits
    at one site, `K58`'s, and no bare Poly1305 site comes, so rule 3 holds.
  - Guarantee line beside it, rule 3's tier: uniform up to ChaCha20's PRF
    advantage (FD-102 §2 to §4). Its one-use reading is true only once the
    counter-0 premise holds (§2).
  - Rows added: A1, N1, I1. Mutants: M-N, M-I.
- **Size:** S to M, about 25 lines.

### Step 5: the receiver's entry
- **Rests on:** step 4, and through it the counter-0 premise for its claim, N91
  or N54's kept def, N53 and N54; `K30`'s failure cap (`K30` Q3, `NEEDS-AUTHOR`), which the
  entry's signature takes once `K30`'s SPEC fixes its form; `K47`'s replay window
  (FD-102's `q_v`); `E248`'s `pin-open` and pin reader (SPEC audited) for V0 to V2.
- **Target:** `lib/crypto/otk.chiral`: `otk-chacha0-open`, its verdict sum.
- **Change:** `otk-chacha0-open` takes the session key, a received `ChaNonce`,
  the MAC input, the received tag and `K30`'s failure-cap handle, and returns
  `(data OtkV () (otk-match) (otk-mismatch))`. It builds the counter-0 key
  through step 4's `otk-c0-bytes`, the second planned counter-0 caller and no
  second call site, and spends it inside: `otk-mac`, then the 16-byte compare that reads
  every byte (`te-fold`'s shape, `poly1305.chiral:232-239`). No key and no key
  byte leaves it (rule 2). Rows added: R1, V0, V1, V2, read from `RFC8439` through
  `pin-open` under `pv-fixed`: the key RFC8439:1276-1278, the nonce from the
  fixed-common part and IV at RFC8439:1280-1284, the MAC input RFC8439:1351-1361,
  the tag RFC8439:1366-1367. Mutants: M-R, M-1, M-2.
- **Size:** S to M, about 20 lines module, about 50 judge.

### Step 6: `otk-derive`
- **Rests on:** step 1, and through it N53 and N54; `E216`'s `derive-key` and
  its unique edge (minted, `design`, no SPEC), which takes `E206`'s `derive`
  (SPEC `blocked`); `E214`'s `Key i` and `key-bytes` (`E214` SPEC `:157-160`).
- **Target:** `lib/crypto/otk.chiral`: `OtkR`, `otk-derive`.
- **Change:** `(data OtkR ((s Src) (n I64) (i KeyIx)) (otk-ok (1 k (Otk s n i))) (otk-short (want I64) (got I64)))`.
  `otk-derive` takes `(w n I64)` and the derived child `(Key (kd p d))` that
  `E216`'s edge returns, reads it through `key-bytes`, and returns an
  `(Otk s-prf n (kd p d))`, or `otk-short` when its length differs from `n`.
  Tier: the keyed sponge's PRF bound (`docs/elements/catalog.md:665`). Rows
  added: S2. Mutant: M-S, red S2 at this step.
- **Size:** S, about 12 lines.

### Step 7: `otk-draw`
- **Rests on:** step 1, and through it N53 and N54; `key-custody/KC17`'s carrier
  and `Secret`'s lowering (GAP-31, `open`), with a closure free of ports (§2);
  of `E215`, its step 2 (law 1's cap, spent by the caller), its step 4 (law 4's
  secret kind into custody) and law 2 (step 1), which is why the carrier
  arrives through custody. No step of this SPEC rests on E215's step 5 (law
  3's position rule) or on `records/author-calls.md:829`: no `Otk` generator
  draws at a per-use position (`K55.md:652-657`). E215's SPEC reads `blocked`
  on R1 (`:16-23`, `:93-105`). The randomness design's revisit (CP-84,
  `records/crypto-primitives.md:769`) keeps Axis 1, every draw crossing the
  cap to the generator below it, and leaves only E215's step 5 on `:829`; the
  SPEC's restatement is owed. This step holds under both answers to R1. The
  caller's draw spends E215's cap either way, and `otk-draw` takes custody's
  carrier either way. The answer moves only the guarantee line's tier: uniform
  for a draw that crosses to the kernel on every call, the answer CP-84 keeps,
  and uniform up to the generator's PRF advantage for a seeded userspace
  generator. The line is written at this step from E215's SPEC as it then reads.
- **Target:** `lib/crypto/otk.chiral`: `otk-draw`.
- **Change:** `otk-draw` takes `(w n I64)` and custody's opened key at quantity 1,
  spends it, and returns an `(Otk s-drawn n i)` under the root index `with-root`
  gives it (`E214` SPEC `:184`), or `otk-short`. Rows added: S1. M-S red set
  grows to S1 and S2.
- **Size:** S, about 12 lines.

### Step 8: `otk-pwd`
- **Rests on:** step 1, and through it N53 and N54;
  `crypto-primitives/K34`'s derivation (`designed`, `unminted`);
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
  - F1 a constructor built outside, F2 a key cased outside, each importing and not importing `crypto/otk`: N53's and N54's needles, measured at their builds. F3 the `Bytes`-keyed kernel called from a module outside `crypto/poly1305`'s named importers, importing it and not importing it: N91's needle, or N54's kept-def needle if question (2) holds the reach, measured at that build.
  - C1 every export of `crypto/otk` that takes a key is a named consumer, and no export's codomain carries a key's bytes. R1 `otk-chacha0-open`'s codomain carries no key. Both by the signature walk on `blob-owner`.
  - V0 the fixture's key, nonce, MAC input and tag equal the pin lines; V1 `otk-chacha0-open` over them returns `otk-match`; V2 the tag's last byte changed returns `otk-mismatch`.
  - No row tests the counter-0 premise: its refusal is the home's row (`K58` with `E253`, §2), and today a raw call reaches counter 0 (the design's K1 and K2).
- **Mutants**, each actually built and run:

  | mutant | edit | red set |
  |---|---|---|
  | M-W | the `kb` field at ω | L1 to L5 (O11) |
  | M-N | `otk-mac`'s length a fresh `(0 n I64)` | N1 |
  | M-P | the pad's length compare dropped | N3 |
  | M-S | `otk-mac` generic in `Src` | S1 to S3 |
  | M-I | `otk-chacha0` taking `Bytes` for its nonce | I1 |
  | M-C | `otk` and `kbytes` exported | F1, F2 |
  | M-K | the kernel's reach opened: the importer list dropped (N91), or the kept def exported (N54) | F3 |
  | M-B | an exported `otk-bytes` from a key to `Bytes` | C1 |
  | M-D | an exported `otk-drop` from a key to `Unit` | C1 |
  | M-R | `otk-chacha0-open` returning its key beside the verdict | R1 |
  | M-1 | counter 1 in place of 0 in `otk-c0-bytes`, the block call both entries share | V1 |
  | M-2 | `otk-c0-bytes`'s slice at bytes 32 to 63 | V1 (`K56.md:443`) |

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
  - the export form: `enforcement/N54`; the named-importer control:
    `enforcement/N91`. Between them they give step 3 its form, and an answer
    giving neither reach moves the record's module (§2).
  - the session key's counter-0 confinement: `crypto-primitives/K58` with
    `E253` (§2). Steps 4 and 5 rest on it for their claim.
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
    consumer of question (2), a kept def reached by named importers
    (`crypto/otk`, phase 31's G3, `E254`'s judge), the alternative to N91. The
    `Kb` route alone keeps the kernel only with the record in the kernel's
    module (§2). `enforcement/N91` (`:1698`) already lists `E246` among its
    consumers; its design owes the importer set this SPEC names in step 3.
  - `crypto-primitives/K58` with `E253`: the counter-0 premise is homed on
    `K58`'s row (`docs/arcs/crypto-primitives-arc.md:1223`). Its design owes the
    sequencing against `records/author-calls.md:714`, since the premise holds
    only once `pl-otk` is gone; `E253` step 1's counter type is owed the
    amendment (`docs/arcs/parts/crypto-primitives-K78.md:132-141`); and
    `K57.md:171`'s counter-0 line is owed (CP-85).
  - `key-custody/KC17`: `otk-draw` and E215's law 2 need custody's carrier with
    a closure free of `ports/ports` and `ports/file`; `capability/secret`
    imports `ports/ports` today (`lib/capability/secret.chiral:16`).
  - `crypto-primitives/K56`: if the tag's index lands in `crypto/otk`, E214's
    one-send-exit rule (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:274-275`) meets two outputs there, the tag
    and the pad.
  - the design's two stale items this SPEC found, `records/author-calls.md:696` ruled (a) and `K24`
    as `E248` with `records/author-calls.md:734` dissolved, are closed by the revisit CP-85
    (`records/crypto-primitives.md:778`; `K55.md:271`, `:375`, §8 points 1
    and 2).
- **Prior art.** FD-102 (`records/findings.md:3760`) prices the receiver's uses
  as `q_v` and makes the uniformity condition the source class carries. No `FD`
  row pins a typed one-time key; the design's queries over `records/findings.md`
  (`K55.md:507-511`) stand, and this run ran none new. Owed research, unpinned:
  ring's `agreement::EphemeralPrivateKey` and x25519-dalek's `EphemeralSecret`, an
  affine key consumed by its one call, Shape B's form; libsodium's
  `crypto_onetimeauth` taking bytes, Shape A's; what each does on the verifier's
  side. Haskell 2010's export list, the kept constructor's prior art, is owed at
  `enforcement/N54`. For the counter-0 premise, the design's §8 owes a pin of
  libsodium's AEAD and its raw stream with initial counter taking one key
  type, separation left to the caller, and a search for a typed library that
  separates an AEAD key from a raw stream key (`K55.md:683-689`); unpinned.
- **Follow-on:** `E214`, `E215`, `E216`, `E243`, `E248`, `E253`, `E254`, `E331`
  (the waits and the shared files); roster rows `crypto-primitives/K30`, `K34`,
  `K47`, `K58`, `K60`, `enforcement/N54`, `N91`, `key-custody/KC17`, `KC31`, `KC89`,
  `native-protocol/N6`.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K55]],
  [[arcs/enforcement-arc]], [[arcs/key-custody-arc]],
  [[decisions/decision-poly1305-key-generator]], [[records/findings]] FD-102.

## 6. SPEC audit, 2026-11-22

**AUDITED**, PASS after ten FIXes, no author-tier FLAG. Read at `d65d5be7`
against the working tree, after the design's revisit (CP-85,
`records/crypto-primitives.md:778`, `0440ae15`) amended it in place and appended
§8. Two probes re-run on the released binary, scratch `.../scratchpad/E246-audit/`:
`chacha-xor` at counter 0 keys `poly1305-mac` to `pl-otk`'s tag, exit 1; a tag
from a raw counter-0 `chacha-block` equals `aead-seal`'s, exit 2 (the design's
K1 and K2).

- **Citation truth.** The design lines (`:125`, `:180-184`, `:189`, `:232-256`,
  `:260-271`, `:354-357`, `:391-398`, `:414`, `:507-511`, `:537-542`,
  `:583-598`, `:632-657`), `lib/crypto/chacha.chiral:59`, `:150-155`,
  `:168-175`, `:195-197`, `lib/crypto/poly1305.chiral:22`, `:183-185`,
  `:209-210`, `:232-239`, `lib/capability/secret.chiral:16`,
  `lib/module/loader.chiral:202`, `:211`, ledger `:499`, `tools/test/crypto.sh:212`,
  `tools/test/run-tests.sh:376`, `E254` SPEC `:33`, `:51`, `:58`, `:297`,
  `E253` SPEC `:16-17`, `:65`, `:194-215`, `E214` SPEC `:25-31`, `:102-109`,
  `:152-166`, `:184`, `:274-275`, `:290-293`, `E215` SPEC `:93-105`,
  `:135-141`, `K30.md:161-168`, `K18.md:286-287`, `K56.md:443`, `:507-509`,
  catalog `:665`, `records/findings.md:3760`, `records/author-calls.md:696`,
  `:704`, `:714`, `:715`, `:829` and RFC8439 `:771-772`, `:1276-1284`,
  `:1351-1367`, `:1430-1433` hold. FIX 1: step 1 read `E214`'s SPEC as
  `draft`; it is `audited` (`bfd31dd5`).
- **Code-forces honesty.** FIX 2: §2's "out of this element's reach" paragraph
  read the counter-0 path as K57's and K58's text; it is now the premise steps 4
  and 5 rest on, with its home (`K58`'s row with `E253`, `:1223`), the rows that
  do not test it, the two readings true only once it lands, and why the steps
  build before it holds. FIX 3: §2's kernel row, the constraints, step 3 and §5
  rested the kernel's reach on N54's question (2) alone; they now name
  `enforcement/N91` (`docs/arcs/enforcement-arc.md:1698`) as the other form,
  as design §8 point 4 does. FIX 4: §2's `E253` row now names the counter-type
  amendment owed from the counter-0 home (`K78.md:132-141`). FIX 5: §2's pad,
  kernel-callers and `otk-draw` rows say the design now agrees (CP-85 points 3,
  8, 9), and the callers row states that only `tools/test/crypto.sh:152`
  imports `crypto/poly1305`. FIX 6: step 7 names which E215 steps it rests on
  (2, 4, and law 2), states that none rests on E215 step 5 or
  `records/author-calls.md:829` (`K55.md:652-657`), and records CP-84.
- **Plan sizing.** Every step stays one commit and the build rule covers all
  eight. FIX 7: steps 2 to 8 now each name which of N53, N54 and N91 they rest
  on, directly or through step 1 or 3.
- **Gate soundness.** FIX 8: `K78`'s audit found step 5's opener a second
  counter-0 call site (`K78.md:298-311`). M-1 and M-2 read "the block call both
  entries share", which no step defined, so a second literal call in the
  generator would carry neither mutant to a red row (no seal-side vector, §5).
  Step 4 now adds `otk-c0-bytes`, the file's one counter-0 call with its literal
  0 and slice written once, and step 5 calls it; V1 convicts both entries. Both
  callers pass a literal 0, as `K78` records. FIX 9: F3 and M-K now read the
  kernel's reach through N91's importer list or N54's kept def. A bullet under
  §4's rows states that no row tests the premise. Twelve mutants stand.
- **Residue.** Every `E#` named is minted (`E206`, `E208`, `E214` to `E216`,
  `E242`, `E243`, `E248`, `E253`, `E254`, `E331`). FIX 10: §5's design items at
  the old `:331-333` are closed by CP-85; §5 now owes `K58` the sequencing and
  `E253` the counter-type amendment, and names `N91`'s importer set.
- **Prior art.** FD-102 stands for the receiver's `q_v`. No `FD` row pins a
  typed one-time key or an AEAD key kept from a raw stream at counter 0; the
  design's §8 research item is now carried in §5. No query run.

**Non-blocking FLAG, for the orchestrator.** The design lists the counter-0
confinement among its build waits (`K55.md:398`, `:649-650`), while
`records/author-calls.md:714` lands `K58` after this element and the premise
cannot hold while `pl-otk` calls counter 0. This SPEC reads it as a wait on the
claim. A `revisit` of the design, or `K58`'s design, settles the sequencing.

**Drift seen, outside this artifact.** `enforcement/N91` at
`docs/arcs/enforcement-arc.md:1698` is in the working tree and not at `HEAD`.
`E215`'s SPEC still reads `blocked` on R1 whole (`:16-23`); CP-84's restatement,
R1 narrowed to step 5 on `:829`, is owed.

**Next step.** `implement`, after the author's memopts order lifts and step 1's
waits (N53, N54) land.
