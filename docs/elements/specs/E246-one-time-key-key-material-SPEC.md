---
element: E246
slug: one-time-key-key-material
title: "**The one-time key: key material one consumer spends, built only by a named generator that itself spends an unrepeatable input**"
design: arcs/parts/crypto-primitives-K55.md
status: draft
updated: 2026-11-23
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
  - the nonce token, the failure cap and the replay window: `crypto-primitives/K30`, ⚑ *2026-11-23, CP-112: `K30` is `E414`, SPEC `audited`; §9*
    `K47`;
  - the export control itself, and its kept def: `enforcement/N54`; import scope:
    `enforcement/N53` (`E331`); a module naming its importers:
    `enforcement/N91` (`docs/arcs/enforcement-arc.md:1698`);
  - the session key's counter-0 confinement, the premise steps 4 and 5 rest
    on (§2): `crypto-primitives/K58` with `K57`'s typed entry `E253`
    (`docs/arcs/crypto-primitives-arc.md:1223`, the ⚑ of 2026-11-22); ⚑ *2026-11-22, CP-97: homed in `E253`, its step 1 for the entries and its step 4 for `cha-block0`'s reach (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:550`, `:629-646`), with `K58` part 5 removing `pl-otk`; §7*
  - the tag's own index: `K56` (`E254`), design Q7; ⚑ *2026-11-23, CP-112: `E214`'s census names an unindexed tag out of an `Otk` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1440-1443`), so the tag's index lands here, `(OtkOut i ou-tag)` from step 2; §9*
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
| the kept kernel, `K55.md:184`; `poly1305-mac` at `lib/crypto/poly1305.chiral:183-185` | kept by N54's question (2), a kept def, or by typing the kernel's key at `Kb` "with `pl-otk` returning a `Kb`"; "either closes O1" | the kernel casing a `Kb` needs `Kb`'s constructor in the kernel's module. Then `crypto/otk` cannot build a `Kb` for a drawn, derived or password key without an exported maker, which is a forgery route. With `Kb` in `crypto/otk`, `poly1305-mac` cannot case it | constrains. The `Kb` route holds only with the record, its four generators and the kernel in one module. This SPEC puts the record in its own module (the ledger's module key `otk`, `docs/elements/ledger.md:499`) and keeps the kernel to named importers. Two forms give that reach: `enforcement/N91` on `crypto/poly1305`, the module naming `crypto/otk`, phase 31's G3 fixture root, `E254`'s judge and, after `K58`, the AEAD's own module (`docs/arcs/enforcement-arc.md:1698`, `open`, `E246` among its consumers); or N54's question (2) giving a kept def with that reach. The design takes the same reading since CP-85 (`K55.md:184`, §8 point 4, `:583-598`), and which form holds is N91's and N54's design. An answer giving neither reach triggers a `revisit` of this SPEC, with the record's module as its subject. ⚑ *2026-11-22, CP-97: "phase 31's G3 fixture root" and `E254`'s judge go on N91's list as module identities, never `<root>`, which every root loads as; a fixture module on the list is a door; the identity form waits on N91's design saying what tells a gate run from a product run (`docs/arcs/enforcement-arc.md:1698`); §7* |
| the kernel's other callers | the gate reaches the kernel from phase 31's G3 alone (`K55.md:414`) | G3 calls `poly1305-mac` at `tools/test/crypto.sh:212`, and `E254`'s audited gate calls `poly1305-mac`, `f-mul`, `f-final` and `f5` from outside the module (`E254` SPEC §2, `:51`; `K56.md:507`, Q19). `pl-otk` has no caller outside `crypto/poly1305`. Nothing under `lib/` or `prog/` imports `crypto/poly1305`; `tools/test/crypto.sh:152` does | constrains. The kernel-keeping step keeps phase 31 and `E254`'s phase green through the same named-importer reach. The design names `E254`'s gate since CP-85 (`K55.md:414`, `:431`) |
| `otk-chacha0`'s session key, `K55.md:393-395` | `K57`'s block entry takes `ChaKey` and `ChaNonce` and refuses `Bytes` | `E253` SPEC step 1 defines them (`:194-215`), `status: blocked` on its R1 (`:16-17`, `:65`): the AEAD's three calls in `poly1305.chiral` are `K58`'s | constrains. `otk-chacha0` calls `chacha-block` at counter 0 on `E253`'s typed entry and slices bytes 0 to 31 itself, as `pl-otk` does at `poly1305.chiral:209-210`. `pl-otk` stays with the AEAD until `K58` rewires it. `E253` step 1's counter type is owed an amendment from the counter-0 home below (`docs/arcs/parts/crypto-primitives-K78.md:132-141`): a narrower refinement, entry reach or key type, never a value-level refusal, which would refuse this generator's own call. Steps 4 and 5 call counter 0 in whatever form that amendment gives. ⚑ *2026-11-22, CP-97: the `E253` SPEC is `audited`, R1 settled at (ii) (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:6`, `:16-22`); its amendment gave the entries `(refine I64 (>= 1) (< 4294967296))` and block 0 one total def, `cha-block0` (`:205`, `:215`, `:573`), so `otk-c0-bytes` applies `cha-block0` and slices bytes 0 to 31 (step 4, §7)* |
| the nonce `otk-chacha0` hands back, owed by the audit as `K58`'s A1 (`K55.md:537-540`) | unstated in rule 1 | `K30`'s token is a bare linear `porttype` the seal reads its value from (`docs/arcs/parts/crypto-primitives-K30.md:161-168`); the seal still needs the nonce for counter 1 and for the wire | constrains. `otk-chacha0` spends the token and returns a linear result record holding the key and the token's nonce as a `ChaNonce` (step 4). The token read is a crossing, so `otk-chacha0` is an effect (`=>`), and `crypto/otk`'s `(module …)` form restates its category at that step under the form `K30`'s SPEC gives the crossing. ⚑ *2026-11-23, CP-112: the token is `(NonceTok j nm-chacha)`, a linear record over the bare `RawTok`, its constructor kept by `N54`, read by `nonce-take-chacha` as 8 B (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:279`); the crossings bind in `ports/nonce`, so `crypto/otk` keeps `(cat A)` and restates nothing (`:87` there); `otk-chacha0` returns `(OtkC0R s-chacha0 32 j)`; §9* |
| `otk-draw`'s input, `K55.md:234-235` | "E215's cap, the secret draw going into custody's carrier" | E215's law 2 bars a crypto module from importing the entropy registry (`docs/arcs/parts/crypto-primitives-K18.md:286-287`), and E215 step 1 refuses a crypto module whose closure reaches `ports/ports` or `ports/file` (`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:135-141`). `lib/capability/secret.chiral:16` imports `ports/ports` | constrains. The caller's draw spends E215's cap. `otk-draw` takes the draw's result in custody's linear carrier, which law 2's "arrives as an argument or through custody" admits, and spends it. The step waits on `KC17`'s carrier having a closure with no port in it. The design takes this reading since CP-85 (`K55.md:235`, §8 point 8), and the randomness design's revisit (CP-84, `records/crypto-primitives.md:769`) keeps its Axis 1: every draw crosses the cap to the generator below it |
| E214's census, `E214` SPEC step 5 | the record takes E214's key term (`K55.md:182`, Q7) | every importer of `crypto/keyix` states one `(List KeyGuar)` line (`E214` SPEC `:25-31`, `:152-166`). An extent declaring an indexed output holds exactly one send exit and one receive exit (`:274-275`). C6 prints the tree's lines (`:290-293`) | constrains. `crypto/otk` states `otk-guar` holding `g-brand` and `g-path`, as `keyix`'s line does (`:164`), and declares no indexed output (the tag's index is `K56`'s), so the exit count does not read it. If E214 lands first, C6's expected print gains `otk` in step 1's commit. ⚑ *2026-11-23, CP-112: `Otk` is in the key set (`E214` §8, §10), so `otk-mac` and `otk-xor` returning unindexed results out of an `Otk` are named; from step 2 `crypto/otk` declares the indexed output `(OtkOut i u)` and holds exactly one send exit, `otk-out-wire`, and one receive exit, `wire-otk-out`; §9* |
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
  entry and returns its nonce beside the key. `otk-draw` takes custody's carrier. ⚑ *2026-11-22, CP-97: the block 0 it reads is `cha-block0`, from `E253` step 1; §7*
  `crypto/otk` states its `KeyGuar` line.
- **Refusals:** none. Every target admits Shape B.

**The premise steps 4 and 5 rest on, held outside this element.** One use per
byte string for the Poly1305 key rests on a premise the design states at
settled point 4, rule 1 and §8 point 7 (`K55.md:125`, `:233`, `:632-639`): the
AEAD's session key reaches ChaCha20's counter 0 through `otk-chacha0` and
`otk-chacha0-open` alone, and its stream starts at counter 1. It does not hold
today. `chacha-block` and `chacha-xor` admit counter 0
(`lib/crypto/chacha.chiral:150-155`, `:195-197`; `E253` types the counter
`(refine I64 (>= 0) (< 4294967296))`, `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:205`, `:215`; ⚑ *2026-11-22, CP-97: `(>= 1)` at both lines since CP-94, so from `E253` step 1 both entries refuse 0 at load; §7*). Two probes re-run by this
SPEC's audit on the released binary show both paths: `chacha-xor` at counter 0
over 32 zero bytes keys `poly1305-mac` to the tag `pl-otk`'s bytes give, exit 1
(the design's K1); a tag from `(bslice (chacha-block k n 0) 0 32)` over
`aead-seal`'s MAC input equals the seal's own, exit 2 (K2). RFC8439:1430-1433
names the repeat the first allows. The `ChaNonce` that step 4 hands back beside
the key is a path too until the premise holds (`K55.md:637-639`).

The premise's home is `crypto-primitives/K58`'s roster row with `K57`'s typed
entry `E253` (`docs/arcs/crypto-primitives-arc.md:1223`, the ⚑ of 2026-11-22,
FLAG K55-F1): the stream entry starts at counter 1, and counter 0 is reachable
through the one-time-key generator alone. `K58` is `designed` and `unminted`. ⚑ *2026-11-22, CP-97: the home is concrete in `E253` (CP-93, CP-94): its step 1 refuses counter 0 at both entries, its step 4 keeps `cha-block0` to `crypto/chacha-core`'s importers, after `N53`, `N54`, `N91` and `K58` part 5; §7*
This element neither claims the premise nor builds any part of it, and no row
of §4 tests it; the refusal of a session key at counter 0 outside the two
entries is the home's row. Every row of §4 is true, once its step lands, of the
values it names, with or without the premise. Two readings are true only once the home lands: step 4's guarantee line
(one use per byte string under ChaCha20's PRF advantage), and R1 with C1 read as
"no byte of the key exists outside an `Otk` and the receiver's entry". As
signature facts R1 and C1 hold from the step that adds them. ⚑ *2026-11-22, CP-97: "once the home lands" is from `E253` step 4's commit; from `E253` step 1 to then, an importer of ChaCha20's module computes block 0 by `cha-block0`, `block-init` at 0 or `cha-run` over a `cha-st` state; §7*

The premise holds only once `pl-otk`'s counter-0 call (`poly1305.chiral:209-210`)
is gone, which is `K58`'s rewire, landing after this element
(`records/author-calls.md:714`). So steps 4 and 5 build before the premise holds,
and the claim waits on the home, not their build. The design lists the
confinement among its build waits (`K55.md:398`, `:649-650`); read against
`records/author-calls.md:714` that is a wait on the claim, and the home's
design sequences the two. ⚑ *2026-11-22, CP-97: the order across elements settles the build half, and corrects `E253`'s table on `N53` and `N54`; §7*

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
  `crypto/keyix`, `crypto/keyguar` (⚑ *2026-11-23, CP-112: and from step 6, the first step that applies `b32-bytes`, `crypto/keccak-sponge` (`docs/arcs/parts/crypto-primitives-K35.md:1102`); step 4 adds `crypto/nonce-cell`, `crypto/domain` and `crypto/chacha`; §9*); new `tools/test/otk.sh`, new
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
- **Change:** `(data PadR () (pad-ok (out Bytes)) (pad-len (want I64) (got I64)))`. ⚑ *2026-11-23, CP-112: `(data PadR ((i KeyIx) (u OtkUse)) (pad-ok (out (OtkOut i u))) (pad-len (want I64) (got I64)))`, and `otk-xor` returns `(PadR i ou-pad)`: `E214`'s census names an unindexed result out of an `Otk`. This step also declares `OtkUse`, `OtkOut`, `otk-out-wire` and `wire-otk-out`; §9*
  `otk-xor (-> (0 s Src) (0 n I64) (0 i KeyIx) (=> (1 k (Otk s n i)) Bytes PadR))`
  cases `k`, cases `kb` inline, and returns `pad-len` when `(blen msg)` differs
  from `(blen b)` (q9), else the XOR in one accumulator `bcat` per 64-byte run,
  on `cx-run`'s shape (`chacha.chiral:168-175`). Generic in `Src`: the pad takes
  all four classes (rule 3). Rows added: N2, N3, A2. Mutant: M-P. (⚑ *CP-112: and T3, mutant M-T3; §9*)
- **Size:** S, about 20 lines.

### Step 3: the kernel kept
- **Rests on:** step 1; the kernel's named-importer reach (§2): `enforcement/N91`
  (`docs/arcs/enforcement-arc.md:1698`, `open`, no design, waiting on N53 and
  N54), or `enforcement/N54`'s question (2) giving a kept def with that reach.
  Without one of them this step waits, and an answer giving neither is a
  `revisit` of this SPEC. ⚑ *2026-11-22, CP-97: under N91 the list names module identities, never `<root>`, a fixture module on it is a door, and the step waits on N91's design saying what tells a gate run from a product run (`docs/arcs/enforcement-arc.md:1698`); §7*
- **Target:** `lib/crypto/poly1305.chiral`, at its `(module …)` form (`:22`), or
  at `poly1305-mac` (`:183-185`) and `pl-otk` (`:209-210`), in the form N91 or
  N54 gives.
- **Change:** `poly1305-mac` and `pl-otk` reached by `crypto/otk`, by phase 31's
  G3 fixture root and by `E254`'s judge, and by no other importer: under N91,
  `crypto/poly1305` names those importers and stays an ordinary exporter; under
  N54, the two defs are kept with that list. `aead-seal` and `aead-open` call them in-module until `K58` rewires
  them. No line of `E254`'s edits (`poly1305.chiral:3-9`, `:63-69`, `:135-179`,
  `E254` SPEC `:58`) moves. Rows added: F3. Mutant: M-K. ⚑ *2026-11-22, CP-97: G3's fixtures and `E254`'s judge enter as gate identities in N91's form, not yet buildable as stated; §7*
- **Size:** S, a few lines, by N91's or N54's form.

### Step 4: `otk-chacha0` and the MAC consumer
- **Rests on:** `crypto-primitives/K30`'s token (`designed`, `unminted`, blocked on ⚑ *2026-11-23, CP-112: `K30` is `E414`; the token's names land at its step 2 and its claim at its step 3, which lands before this step; Q2 and Q3 are ruled (`records/author-calls.md:682`, `:683`); also `E253`'s `cha-key-b32`, landing in this step's commit; §9*
  its Q2 and Q3); `E253`'s `ChaKey`, `ChaNonce` and typed `chacha-block` (SPEC
  `blocked`, R1), with its counter type in the form the counter-0 home's
  amendment gives (§2); `E243`'s gate (SPEC audited; q1 lowers today); step 3,
  and through it N91 or N54's kept def; N53 and N54 through step 1. Its one-use
  claim rests on the counter-0 premise (§2), homed on `K58`'s row with `E253`;
  the step builds before it holds and does not claim it. ⚑ *2026-11-22, CP-97: the `E253` wait is its step 1 (SPEC `audited`, R1 settled (ii)), which defines `ChaKey`, `ChaNonce` and `cha-block0`; was "typed `chacha-block` (SPEC `blocked`, R1), with its counter type in the form the counter-0 home's amendment gives". The premise's home is `E253` step 4; §7*
- **Target:** `lib/crypto/otk.chiral`: `otk-c0-bytes`, `OtkC0R`, `otk-chacha0`,
  `TagR`, `otk-mac`. ⚑ *CP-112: no `TagR`; `otk-mac` returns step 2's `(OtkOut i ou-tag)`; §9*
- **Change:**
  - `otk-c0-bytes (-> ChaKey ChaNonce Bytes)`, kept in the module, is
    `(bslice (cha-block0 key nonce) 0 32)`: the file's one counter-0 call,
    `cha-block0` applied and the slice each written once, and the def both entries ⚑ *2026-11-22, CP-97: was `(bslice (chacha-block key nonce 0) 0 32)` and "the literal 0"; `chacha-block` at 0 does not load from `E253` step 1 (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:205`, `:539-541`) and block 0 is `cha-block0` alone (`:573-576`); §7*
    call (step 5), so M-1 and M-2 edit one site and V1 convicts both.
  - `otk-chacha0` takes the session key as `E253`'s `ChaKey` under its index ⚑ *2026-11-23, CP-112: `otk-chacha0 (-> (0 j KeyIx) (=> (Key j) (1 t (NonceTok j nm-chacha)) (OtkC0R s-chacha0 32 j)))`. The `ChaKey` is `(cha-key-b32 (key-bytes k))`, one conversion and no parse; the nonce is `cha-nonce-of` over four zero bytes and `nonce-take-chacha`'s 8 B, its one parse; `OtkC0R` takes its class, length and index as parameters, since a field at a concrete index does not load (probe 5); §9*
    `i` and spends one `K30` token. It reads the token's nonce, which consumes the
    token, applies `otk-c0-bytes` and returns
    `(otk-c0-r (1 k (Otk s-chacha0 32 i)) (nonce ChaNonce))`. That record is
    linear by E242. It is an effect (`=>`), and the module's category line is
    restated under `K30`'s crossing form. ⚑ *CP-112: `(cat A)` stands and nothing is restated (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:87`)*
  - `otk-mac (-> (0 i KeyIx) (=> (1 k (Otk s-chacha0 32 i)) Bytes TagR))` cases ⚑ *2026-11-23, CP-112: `(=> (1 k (Otk s-chacha0 32 i)) Bytes (OtkOut i ou-tag))`, out through `otk-out-wire`. The census names `TagR` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1440-1443`) and admits a `Wire` result only where the domain holds no key (`:268` there); §9*
    `k` and `kb` inline and returns `(tag-r (poly1305-mac b msg))` (O12, q1). ⚑ *CP-112: `(otk-out (poly1305-mac b msg))`*
    Its domain names `s-chacha0` and 32 alone. `:696` is ruled (a): the pair sits
    at one site, `K58`'s, and no bare Poly1305 site comes, so rule 3 holds.
  - Guarantee line beside it, rule 3's tier: uniform up to ChaCha20's PRF
    advantage (FD-102 §2 to §4). Its one-use reading is true only once the
    counter-0 premise holds (§2). ⚑ *2026-11-22, CP-97: from `E253` step 4's commit; §7*
  - Rows added: A1, N1, I1. Mutants: M-N, M-I. ⚑ *CP-112: and I2, I3, E2; mutants M-J, M-E; §9*
- **Size:** S to M, about 25 lines.

### Step 5: the receiver's entry
- **Rests on:** step 4, and through it `E253` step 1 (⚑ *2026-11-22, CP-97*) and the counter-0 premise for its claim, N91
  or N54's kept def, N53 and N54; `K30`'s failure cap (`K30` Q3, `NEEDS-AUTHOR`), which the ⚑ *2026-11-23, CP-112: Q3 is ruled, 2^-50 per key on the canonical profile, set per profile (`records/author-calls.md:683`); the handle is `(FailCap j nm-chacha)` from `recv-epoch-chacha` or `recv-child-chacha`, `E414` step 2, its claim from step 3; §9*
  entry's signature takes once `K30`'s SPEC fixes its form; `K47`'s replay window
  (FD-102's `q_v`); `E248`'s `pin-open` and pin reader (SPEC audited) for V0 to V2.
- **Target:** `lib/crypto/otk.chiral`: `otk-chacha0-open`, its verdict sum.
- **Change:** `otk-chacha0-open` takes the session key, a received `ChaNonce`, ⚑ *2026-11-23, CP-112: `otk-chacha0-open (-> (0 j KeyIx) (=> (Key j) ChaNonce Bytes I64 I64 (OtkOut j ou-tag) (1 f (FailCap j nm-chacha)) (OtkV j nm-chacha)))`: the key, the received nonce, the MAC input, the associated data's length, the ciphertext's length without its tag, the received tag, the cap. `nonce-admit-chacha` runs before the MAC and `nonce-fail` on a mismatch; §9*
  the MAC input, the received tag and `K30`'s failure-cap handle, and returns
  `(data OtkV () (otk-match) (otk-mismatch))`. ⚑ *CP-112: `(data OtkV ((i KeyIx) (m NonceMode)) (otk-match (1 f (FailCap i m))) (otk-mismatch (1 f (FailCap i m))) (otk-long (1 f (FailCap i m))) (otk-stopped (1 d (CapDead i m))))`, every arm carrying the cap or its `CapDead` (probe 1); §9* It builds the counter-0 key
  through step 4's `otk-c0-bytes`, the second planned counter-0 caller and no
  second call site, and spends it inside: `otk-mac`, then the 16-byte compare that reads
  every byte (`te-fold`'s shape, `poly1305.chiral:232-239`). No key and no key
  byte leaves it (rule 2). Rows added: R1, V0, V1, V2, read from `RFC8439` through
  `pin-open` under `pv-fixed`: the key RFC8439:1276-1278, the nonce from the
  fixed-common part and IV at RFC8439:1280-1284, the MAC input RFC8439:1351-1361,
  the tag RFC8439:1366-1367. Mutants: M-R, M-1, M-2. ⚑ *2026-11-23, CP-112: the RFC's key cannot become a `(Key j)`, which only a derivation builds (`key` kept, `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:166`); V0 to V2 run under `recv-epoch-chacha`'s key with the RFC's nonce and MAC input and a minted tag. Rows also T1, T2, V3, V4; mutants M-T1, M-T2, M-A, M-F; §9*
- **Size:** S to M, about 20 lines module, about 50 judge.

### Step 6: `otk-derive`
- **Rests on:** step 1, and through it N53 and N54; `E216`'s `derive-key` and
  its unique edge (minted, `design`, no SPEC), which takes `E206`'s `derive`
  (SPEC `blocked`); `E214`'s `Key i` and `key-bytes` (`E214` SPEC `:157-160`).
- **Target:** `lib/crypto/otk.chiral`: `OtkR`, `otk-derive`.
- **Change:** `(data OtkR ((s Src) (n I64) (i KeyIx)) (otk-ok (1 k (Otk s n i))) (otk-short (want I64) (got I64)))`.
  `otk-derive` takes `(w n I64)` and the derived child `(Key (kd p d))` that
  `E216`'s edge returns, reads it through `key-bytes` (⚑ *2026-11-23, CP-112: and `b32-bytes`, `key-bytes` returning `Bytes32`; the compare at `n` stays, `docs/arcs/parts/crypto-primitives-K35.md:1103`*), and returns an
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
  draws at a per-use position (`K55.md:652-657`). E215's SPEC reads `blocked` ⚑ *re-audit 2026-11-22: `E215`'s SPEC is `audited` (`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:6`), R1 discharged and CP-84's restatement written (`:16-22`): steps 1 to 4 and 6 hold under either answer to `records/author-calls.md:829`, and step 5 alone waits on it, with `K33`. This step rests on steps 1, 2 and 4, so no wait here moves; "reads `blocked`" and "restatement is owed" below are history*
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
  row green and twelve mutants each killed on its pinned red set. (⚑ *CP-112: thirty rows and nineteen mutants; §9*) Phase 31,
  `E254`'s phase and E214's phase stay green. The suite moves by that phase alone.
- **Named phase:** the `run_phase` line step 1 adds, at the next free number.
- **Rows** (needles are the measured messages, design O13 to O24 and q1 to q9):
  - L1 a def taking `(w k Otk)` spending `k` twice, `function parameter of a linear type at quantity omega`;
    L2 and L3 a key let-bound and spent twice, or left unspent, `let binds a linear value at quantity omega`;
    L4 a key in a `List`, `linear field hd`; L5 a key's inner record in a closure called twice, `field binder usage mismatch`.
  - A1 the MAC over one generator's key, exit 16. A2 the pad over a matching message, its exit (added here: the pad has no accept row in the design, and M-P needs one beside N3).
  - N1 a 16-byte key at `otk-mac`, `type mismatch`; N2 a pad at a consumer of another index, `type mismatch`; N3 a pad over a message of another length, `pad-len`, the fixture's exit naming it.
  - S1 to S3 an `s-drawn`, `s-prf` and `s-pwd` key at `otk-mac`, `type mismatch`.
  - I1 `otk-chacha0` handed raw nonce bytes, `type mismatch`. ⚑ *CP-112: I2, I3, E2, T1 to T3, V3 and V4 are §9's*
  - F1 a constructor built outside, F2 a key cased outside, each importing and not importing `crypto/otk`: N53's and N54's needles, measured at their builds. F3 the `Bytes`-keyed kernel called from a module outside `crypto/poly1305`'s named importers, importing it and not importing it: N91's needle, or N54's kept-def needle if question (2) holds the reach, measured at that build. ⚑ *2026-11-22, CP-97: F3's admitted side, G3 and `E254`'s judge, needs their gate identities, N91's form, which waits on N91's design; a fixture module standing in for one is a door; §7*
  - C1 every export of `crypto/otk` that takes a key is a named consumer, and no export's codomain carries a key's bytes. R1 `otk-chacha0-open`'s codomain carries no key. Both by the signature walk on `blob-owner`.
  - V0 the fixture's key, nonce, MAC input and tag equal the pin lines; V1 `otk-chacha0-open` over them returns `otk-match`; V2 the tag's last byte changed returns `otk-mismatch`. ⚑ *CP-112: the key is `recv-epoch-chacha`'s, its bytes pinned, the tag minted; §9*
  - No row tests the counter-0 premise: its refusal is the home's row (`K58` with `E253`, §2), and today a raw call reaches counter 0 (the design's K1 and K2). ⚑ *2026-11-22, CP-97: the home's rows are `E253`'s N4 (step 1, K1's and K2's spellings refused at load) and N5 (step 4, the core's list) (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:617`, `:672-675`); §7*
- **Mutants**, each actually built and run:

  | mutant | edit | red set |
  |---|---|---|
  | M-W | the `kb` field at ω | L1 to L5 (O11) |
  | M-N | `otk-mac`'s length a fresh `(0 n I64)` | N1 |
  | M-P | the pad's length compare dropped | N3 |
  | M-S | `otk-mac` generic in `Src` | S1 to S3 |
  | M-I | `otk-chacha0` taking `Bytes` for its nonce | I1 |
  | M-C | `otk` and `kbytes` exported | F1, F2 |
  | M-K | the kernel's reach opened: the importer list dropped (N91), or the kept def exported (N54); ⚑ *2026-11-22, CP-97: the list spelled in N91's form once its design lands; §7* | F3 |
  | M-B | an exported `otk-bytes` from a key to `Bytes` | C1 |
  | M-D | an exported `otk-drop` from a key to `Unit` | C1 |
  | M-R | `otk-chacha0-open` returning its key beside the verdict | R1 |
  | M-1 | block 1 in place of block 0 in `otk-c0-bytes`, the block call both entries share: `(cha-block0 key nonce)` → `(chacha-block key nonce 1)`; from `E253` step 4, `(cha-block-at key nonce 1)`. ⚑ *2026-11-22, CP-97: was "counter 1 in place of 0"; the literal 0 no longer sits in the module, so that mutant is dead and this is the nearest live one; §7* | V1 |
  | M-2 | `otk-c0-bytes`'s slice at bytes 32 to 63: `(bslice (cha-block0 key nonce) 0 32)` → `(bslice (cha-block0 key nonce) 32 64)` (⚑ *needle spelled 2026-11-22, CP-97*) | V1 (`K56.md:443`) |

  M-1 and M-2 are `pl-otk`'s two mutants, which `E254` hands to this element
  (`E254` SPEC `:33`, `:297`).
- **Done when:** the phase prints every row green and each of the twelve mutants (⚑ *CP-112: nineteen*)
  matching its pinned red set, phases 31 and `E254`'s and E214's are green, and the
  compiler blob is byte-identical across the build rule's generations.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the AEAD's two entries on the record: `crypto-primitives/K58`
    (`records/author-calls.md:714`). `K58`'s A2 reads both entries calling the
    MAC consumer; under rule 2 only the seal does (`K55.md:537-540`).
  - the failure cap's value and the replay window: `K30` Q3, `K47`. ⚑ *2026-11-23, CP-112: Q3 is ruled; the cap is `cap-chacha` at the receiving open's `ℓ_m`, `⌊2^53/(ℓ_m+1)⌋` from 2^-50 (`records/author-calls.md:683`; `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:310-315`), held per receiving open; the replay window, and with it a cap per key, stays `K47`'s; §9*
  - the export form: `enforcement/N54`; the named-importer control:
    `enforcement/N91`. Between them they give step 3 its form, and an answer
    giving neither reach moves the record's module (§2).
  - the session key's counter-0 confinement: `crypto-primitives/K58` with
    `E253` (§2). Steps 4 and 5 rest on it for their claim. ⚑ *2026-11-22, CP-97: `E253` step 1 and step 4 hold it, `K58` part 5 removing `pl-otk` between them; §7*
  - A.4's three rows: no home. `E254` Q21 (`K56.md:509`) found they convict
    nothing §2.8.2's tag misses, and reading a key's bytes outside the module is
    what this element forbids.
  - a seal-side vector through `otk-chacha0`: it needs a token at the RFC's
    nonce, and `K30`'s site table holds no row for this AEAD (`K55.md:541-542`). ⚑ *2026-11-23, CP-112: the site table holds the parcel's row (`docs/arcs/parts/crypto-primitives-K30.md:462-464`); the RFC's nonce carries the fixed part `07 00 00 00`, which a token's four zero bytes never give (`:426-429` there), so the limit stands*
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
    (`crypto/otk`, phase 31's G3, `E254`'s judge; ⚑ *2026-11-22, CP-97: the two gate entries meet N91's identity question under either form; §7*), the alternative to N91. The
    `Kb` route alone keeps the kernel only with the record in the kernel's
    module (§2). `enforcement/N91` (`:1698`) already lists `E246` among its
    consumers; its design owes the importer set this SPEC names in step 3. ⚑ *2026-11-22, CP-97: and what tells a gate run from a product run, without which G3's and `E254`'s identities cannot be built as stated (`docs/arcs/enforcement-arc.md:1698`); §7*
  - `crypto-primitives/K58` with `E253`: the counter-0 premise is homed on
    `K58`'s row (`docs/arcs/crypto-primitives-arc.md:1223`). Its design owes the
    sequencing against `records/author-calls.md:714`, since the premise holds
    only once `pl-otk` is gone; `E253` step 1's counter type is owed the
    amendment (`docs/arcs/parts/crypto-primitives-K78.md:132-141`); and
    `K57.md:171`'s counter-0 line is owed (CP-85). ⚑ *2026-11-22, CP-97: both done, the line by CP-93, the counter type by CP-94; what `K58` still owes is in §7*
  - `key-custody/KC17`: `otk-draw` and E215's law 2 need custody's carrier with
    a closure free of `ports/ports` and `ports/file`; `capability/secret`
    imports `ports/ports` today (`lib/capability/secret.chiral:16`).
  - `crypto-primitives/K56`: if the tag's index lands in `crypto/otk`, E214's
    one-send-exit rule (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:274-275`) meets two outputs there, the tag
    and the pad. ⚑ *2026-11-23, CP-112: it lands here, and one indexed output `(OtkOut i u)` over `OtkUse` carries both, `E244`'s `(DuplexOut i u)` form, so one send exit and one receive exit serve the tag and the pad; §9*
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
claim. A `revisit` of the design, or `K58`'s design, settles the sequencing. ⚑ *2026-11-22, CP-97: the order across elements settles it as a wait on the claim; the design's text and `K58`'s half stay owed; §7*

**Drift seen, outside this artifact.** `enforcement/N91` at
`docs/arcs/enforcement-arc.md:1698` is in the working tree and not at `HEAD`.
`E215`'s SPEC still reads `blocked` on R1 whole (`:16-23`); CP-84's restatement, ⚑ *re-audit 2026-11-22: done; `docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:6` reads `audited` and `:16-22` holds the restatement, step 5 alone waiting on `records/author-calls.md:829`*
R1 narrowed to step 5 on `:829`, is owed.

**Next step.** `implement`, after the author's memopts order lifts and step 1's
waits (N53, N54) land.

## 7. The counter-0 block, from the revisit against the E253 SPEC (2026-11-22)

`revisit`, CP-97. **Trigger:** `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md`
§6 (`:529-745`), audited PASS at its §7 (`:747-823`), records CP-93 and CP-94
(`records/crypto-primitives.md:850-866`). **Verdict: AMEND.** Shape B and the
eight steps stand. The counter-0 call, the premise's home and window, the order
across elements and the importer lists are restated here. Where this section and
§1 to §6 differ, the ⚑ on the earlier line points here. No line above this
section moved.

### The call

From `E253` step 1, `chacha-block` and `chacha-xor` take
`(refine I64 (>= 1) (< 4294967296))`
(`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:205`, `:215`).
A literal 0 at either is refused at load (probe 11, `:539-541`; row N4, `:617`).
Block 0 is `cha-block0 (-> ChaKey ChaNonce Bytes)`, total, and no other def
passes counter 0 to the block (`:573-576`).

- `otk-c0-bytes (-> ChaKey ChaNonce Bytes)`, kept in the module, is
  `(bslice (cha-block0 key nonce) 0 32)`. It stays the file's one counter-0
  call, `cha-block0` applied once and the slice written once. `otk-chacha0`
  (step 4) and `otk-chacha0-open` (step 5) both apply it. From step 4,
  `crypto/otk` imports `crypto/chacha` for `ChaKey`, `ChaNonce` and
  `cha-block0`. At `E253` step 4 that import becomes `crypto/chacha-key` and
  `crypto/chacha-core`, in that commit
  (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:649-650`).
- **M-1.** Its text, the literal 0 in `otk-c0-bytes`, no longer sits in the
  module, so as written it is dead. The nearest live edit is block 1 where
  block 0 stood: `(cha-block0 key nonce)` → `(chacha-block key nonce 1)`, and
  from `E253` step 4 `(cha-block-at key nonce 1)` from the core, re-sited in
  that commit. A literal 1 meets the floor (`E253`'s probe 13,
  `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:542`). ⚑ *re-audit 2026-11-22: probe 13 applies a guarded walk at 1, not a literal at the refined def; a literal 1 applied to a def over `(refine I64 (>= 1) (< 4294967296))` loads and runs, exit 1 (§8, re-audit probe 1)* It
  is red at V1, as before: the key is now block 1's first 32 bytes and the
  RFC tag fails. **M-2's** needle, the slice, sits on the same line, spelled
  `0 32` → `32 64` (`lib/prelude/prelude.chiral:98`, start and end), red at
  V1. Both stay the two mutants `E254` hands over for `pl-otk`. Twelve mutants.
- No other row or mutant names the call. A1, N1 and I1 reach the key through
  `otk-chacha0`, and R1, V0 to V2 through `otk-chacha0-open`, with no counter
  in their text.
- **Probes.** §2's q1 to q9 ran over today's `pl-otk` and hold as
  measurements of today's code. The design's K1 and K2, re-run by §6, are
  spelled `chacha-xor` at 0 and `chacha-block` at 0. From `E253` step 1 both
  are refused at load, and `E253`'s N4 carries those spellings. The
  computation they measured stays reachable by other spellings until `E253`
  step 4.

### The premise and its window

The premise (§2): the session key reaches ChaCha20 at counter 0 only through
`otk-chacha0` and `otk-chacha0-open`, and its stream starts at counter 1. Its
home is `E253` (CP-93, CP-94). Step 1 holds the entries and step 4 holds the
reach. `K58` part 5 removes `pl-otk`, the last counter-0 caller outside
`crypto/otk`.

- **From `E253` step 1:** neither entry takes counter 0 under any key, at load.
  The stream never returns to block 0 (`cx-wrap`). K1's and K2's spellings do
  not load.
- **Not from `E253` step 1.** `cha-block0` is a top-level def of
  `crypto/chacha`. A module that imports `crypto/chacha` can apply
  `cha-block0`, or `block-init` at 0, or build a `ChaSt` with word 12 at 0 by
  `cha-st` and apply `cha-run` (or `rounds`, `st-add`, `st-bytes`), and so
  compute block 0, the Poly1305 key, under any session key it holds
  (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:585`,
  `:609-610`, `:691`). `pl-otk` in `crypto/poly1305` applies `cha-block0`
  until `K58` part 5. The `ChaNonce` step 4 hands back no longer reaches
  either entry at 0, and still reaches `cha-block0` with the session key.
- **From `E253` step 4:** those defs sit in `crypto/chacha-core`, whose
  importers are `crypto/chacha`, which defines no def applying `cha-block0` or
  `block-init`; `crypto/otk`, whose one such call is `otk-c0-bytes`, kept by
  N54 and applied by the two generators alone; and gate identities, never
  `<root>` (`:645-649`). Under N53's condition (an import carries no names
  onward, or N91 refuses a carried name, `:655-658`), a module importing
  `crypto/otk` or `crypto/chacha` does not reach the core through them. The
  premise holds at the loader from that commit (`:695`).
- **The window, a limit with its end.** From today until `E253` step 4's
  commit, which cannot land before `N53` (`E331`), `N54` and `N91` are built
  and `K58` part 5 has removed `pl-otk` (`crypto/poly1305` is not on the
  core's list), a module that imports ChaCha20's module computes the Poly1305
  key under a session key it holds. It is the window `E253` states
  (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:697-705`).
  It ends at `E253` step 4's commit. No row of this SPEC closes or tests it;
  the home's rows are `E253`'s N4 (step 1) and N5 (step 4).
- **The rows that depend on it.** Every row of §4 holds of the values it
  names from the step that adds it. Two readings hold only from `E253` step
  4: step 4's guarantee line as one use per byte string under ChaCha20's PRF
  advantage, and R1 with C1 as "no byte of the key exists outside an `Otk` and
  the receiver's entry". Before then they hold of every key the module's
  generators build, and of no block-0 bytes an importer of `crypto/chacha`
  computes for itself. As signature facts R1 and C1 hold from the step that
  adds them.

### The order across elements

`E253`'s table (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:688-695`)
puts this SPEC's steps 4 and 5 at its commit 2 and `N53`, `N54`, `N91` at
commit 4. This SPEC's waits forbid that: step 1 rests on `N53` and `N54`
(§2's constraints, step 1), and step 4 rests on step 3 and so on `N91` or
`N54`'s question (2) (step 3). The order these waits give:

| commit | what lands | the premise |
|---|---|---|
| 1 | `E253` step 1 | false: the entries hold; `cha-block0`, `block-init` at 0, `cha-run` over a `cha-st` state and `pl-otk` reach block 0 |
| 2 | `N53` (`E331`) and `N54` built | as at 1 |
| 3 | this SPEC's steps 1 and 2 | as at 1 |
| 4 | `N91` built, or `N54`'s question (2) giving the kernel's reach | as at 1 |
| 5 | this SPEC's step 3 | as at 1 |
| 6 | this SPEC's steps 4 and 5, `otk-c0-bytes` on `cha-block0` ⚑ *CP-112: after `E414` step 3; §9's table places the nonce cell's three steps* | as at 1 |
| 7 | `K58` part 5: `aead-seal` and `aead-open` onto the record, `pl-otk` gone | as at 1 |
| 8 | `E253` step 4, which needs `N91` built even where commit 4 took `N54`'s form | true at the loader |

Steps 4 and 5 name `E253` step 1 as their wait. ⚑ *re-audit 2026-11-22: their other waits, `K30`'s token and failure cap, `K47`'s window, `E243`'s gate and `E248`'s reader (steps 4 and 5), sit outside this table and move none of its rows. Steps 6 to 8 rest on step 1 and their own waits, so they land anywhere after commit 3* ⚑ *CP-112: `K30`'s token and cap are `E414`'s, inside §9's table* Steps 6 to 8 of this SPEC
commute with commits 6 to 8. `E253`'s rows 2 and 4 are owed this correction
outside this file; its rows 3 and 5 stand.

**The earlier FLAG (§6).** The order settles it for the build. The confinement
lands at commit 8, after `K58` part 5, which lands after this element
(`records/author-calls.md:714`), so it cannot be a build wait of steps 4 and 5;
it is a wait on the claim, as §2 reads it. Still owed, neither an author call:
the design's text at `docs/arcs/parts/crypto-primitives-K55.md:398` and
`:649-650`, which lists it among build waits, a revisit of the design; and
`K58`'s design, whose part 5 must move both entries onto `otk-chacha0` and
`otk-chacha0-open` and remove `pl-otk` before `E253` step 4, since no other
module may apply `cha-block0`. The design's home for it, "the AEAD's session
key as a type of its own" (`docs/arcs/parts/crypto-primitives-K55.md:646-649`),
is no longer needed: `E253`'s rule took the home (CP-93), and `K58` reads its
half against that rule
(`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:735`).

### The importer lists

Two N91 lists reach this element.

- **The kernel's, step 3.** `crypto/poly1305` names `crypto/otk`, phase 31's
  G3 fixtures, `E254`'s judge and, after `K58`, the AEAD's module. A root has
  no module key and loads as `<root>`, so the list names module identities and
  never `<root>`. A fixture module on the list is a door: any module importing
  the fixture reaches `poly1305-mac` through the fixture's exported defs. G3's
  and `E254`'s entries are gate identities in N91's form, and its row records
  that neither a fixture module nor "roots get an identity" can be built as
  stated until its design says what tells a gate run from a product run
  (`docs/arcs/enforcement-arc.md:1698`). Step 3, F3 and M-K wait on that
  design, as `E253` step 4 does
  (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:631-637`,
  `:646`). Under `N54`'s question (2) the kept def's list meets the same
  question for its two gate entries.
- **ChaCha20's core, `E253` step 4.** Its list holds `crypto/otk` and a gate
  identity for `E246` (`:645-646`). No row of §4 imports `crypto/chacha-core`:
  V1 reaches block 0 through `otk-chacha0-open` in `crypto/otk`, and the
  premise's rows are `E253`'s. That identity has no consumer here, and every
  entry on the list widens the reach. Its removal from `E253` step 4, or the
  row that needs it, is owed outside this file.

### Drift fixed in passing

The `E253` SPEC is `audited` with R1 settled at (ii)
(`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:6`,
`:16-22`), at §2's `E253` row and step 4's waits. `K57`'s counter-0 line and
`E253` step 1's counter type, owed in §5, are done (CP-93, CP-94). `E214`'s
SPEC already reads `audited` at step 1. Seen and not fixed, outside this
trigger: `E215`'s SPEC is `audited`
(`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:6`)
while step 7 and §6 read it `blocked`.

**Prior art.** No `FD` row pins how a library keeps an AEAD key from raw
ChaCha20 at counter 0
(`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:739-745`);
no query ran.

**Re-audit.** Bounded, SPEC level: the ⚑ lines `:47`, `:86`, `:88`, `:103`,
`:114`, `:125`, `:132`, `:140`, `:202`, `:211`, `:221`, `:226-227`, `:241`,
`:246`, `:330`, `:333`, `:344`, `:348-349`, `:368`, `:385`, `:388`, `:394`,
`:487`, the status at `:6`, and this section.

## 8. SPEC re-audit, 2026-11-22

`pipeline-audit`, SPEC level, bounded to the ⚑ lines of CP-97 and §7, as §7's
last paragraph names them. Bundle `python3 tools/pack/pack.py E246 --audit spec`,
read at `7b79e24e` against the working tree. One probe on the released binary,
scratch `.../scratchpad/E246-reaudit/`, `bash run.sh probe1`: re-audit probe 1,
a literal 1 applied to a def over `(refine I64 (>= 1) (< 4294967296))`, loads
and runs, exit 1. **Verdict: PASS after five FIXes, each a ⚑ on its line, no
line moved. No FLAG.**

- **Citation truth.** The `E253` lines this region cites hold:
  `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:6`,
  `:16-22`, `:205`, `:215`, `:550`, `:573-576`, `:585`, `:609-610`, `:617`,
  `:629-646`, `:645-650`, `:655-658`, `:672-675`, `:688-695`, `:697-705`,
  `:735`, `:739-745`, and §6 at `:529-745`, §7 from `:747`;
  `lib/prelude/prelude.chiral:98` (`bslice` takes start and end, as
  `lib/crypto/poly1305.chiral:158` applies it); `lib/crypto/poly1305.chiral:209-210`.
  FIX 1: probe 11 spans `:539-541`, at `:227` and `:512`. FIX 2: `:528-529`
  cited probe 13 for a literal 1 at the floor; probe 13 applies a guarded walk,
  and re-audit probe 1 is the measurement.
- **Point 1, the call.** `cha-block0 (-> ChaKey ChaNonce Bytes)`, key then
  nonce, total, 64 bytes (`E253` SPEC `:573-576`); `otk-c0-bytes` slices its
  first 32, the one-time key (RFC 8439 §2.6, the zeroth block,
  `docs/translations/aead-chacha20-poly1305.md:50-52`). Both entries apply it
  (`:226-228`, `:254`, `:516-519`). No `chacha-block` call with a literal 0
  stands in the plan: `:117` is K2's spelling, a measurement of today's code
  (`:537-542`), and `:88` and `:227` carry theirs under ⚑.
- **Point 2, the mutants.** M-1, block 1 for block 0, is `E254`'s p13
  (`docs/arcs/parts/crypto-primitives-K56.md:442`), the same fault; a literal 1
  loads (re-audit probe 1). M-2, bytes 32 to 63, is p14 (`K56.md:443`): RFC 8439
  §2.6 keeps the first 32 bytes of block 0 and discards the rest, so it is the
  wrong half. V1 compares the computed tag with the pinned RFC tag
  (RFC8439:1366-1367 through `pin-open`, V0 checks the fixture against the pin
  lines), never the module's own output; either wrong key gives another tag.
  Twelve mutants, each with a named killing row.
- **Point 3, the window.** No §4 row, no "done when" sentence (`:353-355`) and
  no guarantee-line text claims the confinement before `E253` step 4: `:132`,
  `:241` and §7's window (`:572-579`) state the limit and its end.
- **Point 4, the order.** §7's table is consistent with every wait this SPEC
  states and with `E253`'s step 1 (no build wait) and step 4 (`N53`, `N54`,
  `N91`, `:631-637`), `N91` on `N53` and `N54` (`:199`), and `K58` part 5 on
  this SPEC's steps 4 and 5. FIX 3: `:608` names steps 4 and 5's other waits,
  which the table leaves out, and that steps 6 to 8 land anywhere after
  commit 3. `E253` lines that print the other order: `:692` and `:694` (its
  table), and `:812`, its audit's "Order and waits (`:686-697`)" holding it.
  `E253` step 4's waits (`:631-637`) also leave out `K58` part 5, which its
  list forces, since `crypto/poly1305` is not on it.
- **Point 5, the lists.** `:86`, `:202`, `:211`, `:330`, `:344`, `:385`, `:388`
  and §7 (`:630-642`) agree: module identities, never `<root>`; a fixture module
  is a door; G3's and `E254`'s entries wait on `N91`'s design. No row of §4
  imports `crypto/chacha-core`: A1, N1 and I1 reach block 0 through
  `otk-chacha0` and V0 to V2 through `otk-chacha0-open`, and M-1's step-4
  spelling `cha-block-at` sits inside `crypto/otk`, which is on the core's
  list. `E253` step 4's `E246` gate identity (`:646`) has no consumer here.
- **Point 6, drift.** FIX 4 at `:283`, FIX 5 at `:491`: `E215`'s SPEC is
  `audited`; step 7 rests on its steps 1, 2 and 4, which hold under either
  answer to `records/author-calls.md:829`, and no step here rests on its step 5.
- **Plan sizing, residue.** No step changed size; every `E#` named in the
  region is minted.
- **Prior art.** Unchanged from §6 and §7; no query ran.

**Owed outside this file.** `E253`: `:692` and `:694` to the order of §7's
table, `:812` with them, `K58` part 5 added to step 4's waits, and the `E246`
gate identity dropped from `:646`. The design's text at
`docs/arcs/parts/crypto-primitives-K55.md:398`, `:649-650` and `K58`'s design,
as §7 states.

## 9. The nonce cell's token and cap, from the revisit against the E414 SPEC (2026-11-23)

`revisit`, CP-112. **Trigger:** `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md`
(`status: audited`): its step 2 exports (`:274-295`), the lines it owes this SPEC
(`:530-558`) and its audit (§6, `:598-692`). Read beside three sources those lines
reach: `records/author-calls.md:682` and `:683`, both `ruled` 2026-10-14;
`docs/arcs/parts/crypto-primitives-K35.md` §11 (`:949-1115`), this SPEC's lines at
`:1102-1104`; and `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md` §10
(`:1241-1475`), its finding on `:235` at `:1440-1443`. **Verdict: AMEND.** Shape B and
the eight steps stand. Where this section and §1 to §8 differ, the ⚑ on the earlier
line points here. No line above this section moved.

### What the token and the cap are

| name | from `E414` step 2 | here |
|---|---|---|
| `NonceTok` | `((i KeyIx) (m NonceMode))` over one `RawTok` at quantity 1, `ntk` kept by `N54` (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:264-269`, `:332`) | `otk-chacha0`'s token, at `(NonceTok j nm-chacha)` |
| `nonce-take-chacha` | `(-> (0 i KeyIx) (=> (1 t (NonceTok i nm-chacha)) Bytes))`, 8 B little-endian (`:279`) | the nonce's last 8 B |
| `FailCap`, `CapDead` | the same two indices, `fcap` and `capdead` kept (`:267-268`) | the opener's cap and its stopped form |
| `AdmitR`, `nonce-admit-chacha` | `adm-ok` and `adm-long` with the cap, `adm-stopped` with a `CapDead`; the admit takes the associated data's and the ciphertext's lengths (`:270-271`, `:291`) | first in the opener |
| `FailR`, `nonce-fail` | `fail-live` with the cap, `fail-stopped` with a `CapDead` (`:271-272`, `:292`) | after a mismatch |
| `recv-epoch-chacha`, `recv-child-chacha` | a callback `(=> (Key j) (1 f (FailCap j nm-chacha)) R)`, `ℓ_m` as `(refine I64 (>= 1))` (`:288`) | the opener's key and cap |
| `NonceMode`, `nm-chacha` | `crypto/domain` (`:264-266`) | the mode index |

The crossings bind in `ports/nonce`, and a module that calls a crossing binds none
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:87`), so `crypto/otk`
keeps `(cat A) (alt upper)` and restates nothing (`:89`, `:233-234`).

### `otk-chacha0`

```
(data OtkC0R ((s Src) (n I64) (i KeyIx))
  (otk-c0-r (1 k (Otk s n i)) (nonce ChaNonce))
  (otk-c0-nlen (got I64)))
(def otk-chacha0
  (-> (0 j KeyIx) (=> (Key j) (1 t (NonceTok j nm-chacha)) (OtkC0R s-chacha0 32 j))) …)
```

The body, in order: the `ChaKey` is `(cha-key-b32 (key-bytes k))`; `nonce-take-chacha`
consumes the token and gives 8 B; the 12 B nonce is `cha-nonce-of` over four zero
bytes and those 8 B (`docs/arcs/parts/crypto-primitives-K30.md:418-420`);
`otk-c0-bytes` gives 32 B, and the key is `(otk (kbytes …))` at `s-chacha0`, 32 and
`j`. A token from another key's cell cannot seal under this key: the key and the token
share `j` (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:387`, row L2).

- **The record's indices are parameters.** `(otk-c0-r (1 k (Otk s-chacha0 32 i)) …)`,
  as `:232` wrote it and `E414`'s owed line repeats it (`:539` there), does not load:
  a `data` field naming a constructor as an index fails `load: data-group: unknown name
  s-chacha0` (probe 5), and `(FailCap i nm-chacha)` in a verdict's field fails the
  same way. `OtkC0R` takes `s`, `n` and `i` and `otk-chacha0` returns it at
  `s-chacha0`, 32 and `j`, the form of `E414`'s `(NextR i m)` (`:269` there).
- **Where `Bytes32` becomes a `ChaKey`.** `key-bytes` returns `Bytes32`
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:158`), its width
  checked once where the bytes were built, by `bytes32-of` at a root or by `derive`
  (`docs/arcs/parts/crypto-primitives-K35.md:1017-1026`). `cha-key` is kept from
  `N54` (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:49`, `:518`),
  which lands before step 1, so `crypto/otk` builds a `ChaKey` only through ChaCha20's
  module. `cha-key-of (-> Bytes ChaKeyR)` (`:199` there) would parse 32 B whose width
  the type already states, with a `kr-len` arm no input reaches: the second parse
  `docs/arcs/parts/crypto-primitives-K35.md:863` refuses for custody's carrier. The
  ChaCha20 SPEC owes one total def, `cha-key-b32 (-> Bytes32 ChaKey)`, `(lam (b)
  (cha-key (b32-bytes b)))`, in `crypto/chacha` importing `crypto/keccak-sponge` for
  `Bytes32` and `b32-bytes`, and in `crypto/chacha-key` from `E253` step 4. `Bytes32`'s
  commit, `E206` step 0, lands after `E253` step 1
  (`docs/arcs/parts/crypto-primitives-K35.md:991`), so the def lands in this SPEC's
  step 4 commit, as `E253`'s text writes it. `otk-chacha0` and `otk-chacha0-open` each
  apply it once to `key-bytes`' result: one conversion, with no parse and no arm.
  `docs/arcs/parts/crypto-primitives-K35.md:1024` and `:1104` read `b32-bytes` of
  `key-bytes` at this site; `otk-derive` keeps that reading (`:270`).
- **The nonce.** `nonce-take-chacha` returns `Bytes`, whose width no type states, so
  `cha-nonce-of` is the value's first and only parse, the count K35's table gives a
  first width (`docs/arcs/parts/crypto-primitives-K35.md:1025-1026`). Its `nr-len` arm
  is `otk-c0-nlen`, unreached while `nonce-le64` writes 8 B
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:376`, row E1), the token
  consumed on both arms. `docs/arcs/parts/crypto-primitives-K30.md:421-422` builds this
  nonce "by a total def in `crypto/otk`", which needs `cha-nonce`, kept by `N54`; that
  line is owed. A take typed at its width would remove the arm, and that is `E414`'s
  to give.

### The tag and the pad under `E214`'s census

`Otk` is in the key set
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1270-1273`). A def
naming a key returns an indexed type, `Unit`, `Wire` only as a send exit whose domain
holds no key, or an unfed binder (`:268` there), and an unindexed result passes only
beside an indexed output at the key's index (`:311-314` there). `otk-mac`'s `TagR`
(`:235`) and `otk-xor`'s `PadR` (`:189-190`) are unindexed results out of an `Otk`, so
both are named: `E214`'s finding names the first (`:1440-1443` there), and the second
falls to the same reading. A send exit is barred, since `otk-mac`'s domain holds the
key. Both return an indexed type.

```
(data OtkUse () (ou-tag) (ou-pad))
(data OtkOut ((i KeyIx) (u OtkUse)) (otk-out (ob Bytes)))
(data PadR ((i KeyIx) (u OtkUse)) (pad-ok (out (OtkOut i u))) (pad-len (want I64) (got I64)))
(def otk-out-wire (-> (0 i KeyIx) (0 u OtkUse) (=> (OtkOut i u) Wire)) …)
(def wire-otk-out (-> (0 i KeyIx) (w u OtkUse) (=> Wire (Maybe (OtkOut i u)))) …)
```

- `otk-mac` returns `(OtkOut i ou-tag)` and `otk-xor` returns `(PadR i ou-pad)`.
  `otk-out-wire` and `wire-otk-out` are the extent's one send exit and one receive
  exit, the count `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:274-275`
  asks of an extent; `PadR` holds an `OtkOut` and two lengths, and its bytes leave
  through the same exits once cased. `wire-otk-out` at `ou-tag` returns nothing for a
  wire other than 16 B. This is `E244`'s `(DuplexOut i u)` over `DuplexUse` with
  `wire-duplex-out`
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:709-713`,
  `:722-723`), and it answers the collision §5 owed `K56` (`:398-400`).
- The use index keeps a pad's output from the opener's tag (probe 3); the key's index
  keeps another key's tag out (probe 4, its twin exit 3).
- The census reads `OtkC0R` as a key holder, `OtkV` as an indexed handle, and `OtkOut`
  and `PadR` as indexed outputs. `crypto/otk`'s C6 row
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:636`) gains the two
  exits from step 2, in the commit landing second.
- The four declarations land at step 2, whose `otk-xor` is the first def returning one.

### `otk-chacha0-open`, the receiving side

```
(data OtkV ((i KeyIx) (m NonceMode))
  (otk-match (1 f (FailCap i m))) (otk-mismatch (1 f (FailCap i m)))
  (otk-long (1 f (FailCap i m))) (otk-stopped (1 d (CapDead i m))))
(def otk-chacha0-open
  (-> (0 j KeyIx) (=> (Key j) ChaNonce Bytes I64 I64 (OtkOut j ou-tag)
                      (1 f (FailCap j nm-chacha)) (OtkV j nm-chacha))) …)
```

- **What it takes on receive.** The key and the cap come from one receiving open,
  `recv-epoch-chacha` or `recv-child-chacha`, inside its callback at `j`
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:288`). A receiving open
  hands out no cell and no token (`:24-25`, row C2 at `:404-406`), so the opener spends
  neither. The nonce is the received `ChaNonce`, which `K58`'s open parses from the
  wire by `cha-nonce-of`. The MAC input is `Bytes`, its layout `K58`'s, still open
  between survivors (a) and (g) of `records/author-calls.md:715`
  (`docs/arcs/parts/crypto-primitives-K58.md:891-896`). The two `I64`s are the
  associated data's length and the ciphertext's length without its tag, the admit's
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:291`, `:313-314`). The
  tag arrives through `wire-otk-out` at `j`.
- **The order.** `nonce-admit-chacha` first: `adm-stopped` answers `otk-stopped` and
  `adm-long` answers `otk-long`, before any key is built. On `adm-ok`: the key by
  `otk-c0-bytes` over `(cha-key-b32 (key-bytes k))` and the nonce, `otk-mac`, and the
  16-byte compare that reads every byte. A match answers `otk-match`; a mismatch calls
  `nonce-fail`, `fail-live` answering `otk-mismatch` and `fail-stopped` `otk-stopped`.
  Every arm carries the cap or its `CapDead` back for `cap-close` or `cap-dead-close`,
  and no key byte leaves (rule 2, R1). `OtkV` is a handle result, which the census
  admits (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1317`).
- **The limit it inherits.** The cap counts the failures of one receiving open. Two
  receiving opens over one received epoch or parent value count apart under one key,
  so the ruled 2^-50 holds per receiving open; a receiver accepting each value once is
  `K47`'s (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:518-523`). The
  cap is `cap-chacha ℓ_m`, sound at any `ℓ_m` because the admit refuses a longer
  message (`:86` there). The admit holds of the two lengths it is handed. That they are
  the lengths inside the MAC input is `K58`'s open, which computes all three from one
  received packet; the row is owed there.

### Rows and mutants

| row | step | program | expected |
|---|---|---|---|
| I2 | 4 | a def handing `otk-chacha0` a `(Key a)` and a `(NonceTok b nm-chacha)`, `E414`'s L2 form | `type mismatch` |
| I3 | 4 | `otk-chacha0` handed a `(NonceTok j nm-duplex)` | `type mismatch` |
| E2 | 4 | one ChaCha open, three tokens, three `otk-chacha0`; each returned `ChaNonce` set beside `cha-nonce-of` of `000000000000000000000000`, `000000000100000000000000`, `000000000200000000000000`, read through `chacha-block` at counter 1 under `(cha-key-b32 (key-bytes k))` | equal at all three; `otk-c0-nlen` at none |
| T1 | 5 | `otk-chacha0-open` handed an `(OtkOut a ou-tag)` beside a key and cap at `b` (probe 4) | `type mismatch` |
| T2 | 5 | an `(OtkOut j ou-pad)` at the opener's tag (probe 3) | `type mismatch` |
| T3 | 2 | `wire-otk-out` at `ou-tag` over 15, 16 and 17 B | nothing, a tag, nothing |
| V3 | 5 | V1's inputs under `recv-epoch-chacha` at `ℓ_m` 8, nine blocks offered (12 B and 114 B) | `otk-long` |
| V4 | 5 | V2's inputs at `ℓ_m` 2^52, a cap of 1 | `otk-stopped` |

**V0 to V2.** The RFC's key cannot become a `(Key j)`: `key` is kept and only a
derivation builds one
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:166`). The fixture
opens `recv-epoch-chacha` at `ℓ_m` 16 over a fixed root, link node and epoch,
`E414`'s fixture form (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:366-367`).
V0 checks `b32-bytes` of `key-bytes` against its pin, and the nonce (RFC8439:1280-1284),
the MAC input (RFC8439:1351-1361) and the tag against theirs; V1 reads `otk-match`; V2,
the tag's last byte flipped, reads `otk-mismatch`. The tag is minted outside the tree
over the pinned key bytes: block 0 by `openssl enc -chacha20` at counter 0 over 64
zero bytes, its first 32 B the Poly1305 key, the tag by `openssl mac` with `POLY1305`
over the MAC input, commands and version in the pin's `.meta`, `E253`'s V14 form
(`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:383`, `:387`). The
mint is owed once `E206`, `E216` and `E414` step 2 give the key's bytes, and until
then V0 to V2 are "once pinned", as V14 is. M-1 and M-2 stay red at V1, since the
minted tag is computed apart from `crypto/otk`. RFC8439:1366-1367 stays a pin of the
vector and no row's expected value.

**Reach.** A1 and E2 need a token, so their fixtures call `open-epoch`, whose reach
`E414` step 3 narrows to the drawing caller and the gate's identities
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:332-336`). `E246`'s gate
identity joins that reach in `N91`'s form, which waits on `N91`'s design, as F3's does
(§7). The refusal rows I1 to I3, T1, T2 and N1 take the key and the token as
parameters and call no open, so the reach never decides them.

| mutant | edit | red set |
|---|---|---|
| M-J | `otk-chacha0`'s token at a second index, `(0 b KeyIx)` with `(1 t (NonceTok b nm-chacha))` | I2, the mutant `E414` hands its consumers (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:459-460`) |
| M-E | the four zero bytes written after the token's 8 B | E2 |
| M-T1 | the opener's tag at a fresh `(0 a KeyIx)` | T1 |
| M-T2 | the opener's tag generic in `(0 u OtkUse)` | T2 |
| M-T3 | `wire-otk-out` without its 16 B test | T3 |
| M-A | the opener skips `nonce-admit-chacha`, the cap passed straight to the compare | V3 |
| M-F | a mismatch answered `otk-mismatch` with the cap, `nonce-fail` skipped | V4 |

I3 carries no mutant: `nonce-take-chacha`'s mode refuses a duplex token, `E414`'s L3
and ML1 (`:388`, `:451` there), and a mode-generic `otk-chacha0` does not load around
that take. **Rows: thirty**, twenty-two before and eight here. **Mutants: nineteen**,
twelve before and seven here; §4's and §7's "twelve" read nineteen.

### The order across elements

| commit | what lands | the premise |
|---|---|---|
| 1 | `E253` step 1 | false, as §7 |
| 2 | `N53` (`E331`) and `N54` | as at 1 |
| 3 | this SPEC's steps 1 and 2 | as at 1 |
| 4 | `N91` | as at 1 |
| 5 | this SPEC's step 3 | as at 1 |
| 6 | `E414` step 3 | as at 1 |
| 7 | this SPEC's steps 4 and 5, with `cha-key-b32` | as at 1 |
| 8 | `K58` part 5 | as at 1 |
| 9 | `E253` step 4 | true at the loader |

`E414` step 1 touches no crypto module
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:139`) and lands any time
before commit 6. Its step 2 rests on `E214` steps 1 and 2, `E216` step 2, `E206` step 5
and `E207`'s two mode arms (`:140`, `:253-258`), and `E214` step 1b rests on `N53` and
`N54` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1338-1341`), so
`E414` step 2 lands after commit 2 and before commit 6; its "may land before `N53`"
(`:140`) is owed. Its step 3 waits on `N53`, `N54` and `N91`, lands after commit 4
beside or before commit 5 (`:141`), and before commit 7, which spends the token and the
cap. Steps 4 and 5 wait on `E414` step 3 for their claim and on its step 2 for their
names. Steps 6 to 8 land anywhere after commit 3. `E253`'s rows 2 and 4 (`:692`,
`:694` there) are owed this order.

### The two author calls

- `records/author-calls.md:682`, the restart rule, `ruled` 2026-10-14: a fresh epoch
  per open (R2) for a wire session, a derived nonce for a seal at rest. `:215` read
  it as blocking the token.
- `records/author-calls.md:683`, the forgery probability per key, `ruled` 2026-10-14:
  2^-50 per key on the canonical profile, set per profile, a stricter bound owed to a
  hardened profile after the optimization work. `:215`, `:247` and `:363` read it as
  open.

### Probes

Five scratch programs, one at a time, `bin/chirality run` at 512 MB, peak 22 MB,
sources in the session scratch `e246-rev/`, unarchived. Each declares `KeyIx`, `Key`,
`NonceMode`, `Src`, `Otk`, `OtkUse`, `OtkOut`, `PadR`, `NonceTok`, `FailCap`, `CapDead`,
`OtkC0R` and `OtkV` in this section's form, `I64` standing in for `Bytes` and `Fd`
minted by `adopt-fd` for each raw handle, as `E414`'s probes do.

| probe | the program | the loader |
|---|---|---|
| 1 | `otk-chacha0` spending a token, `otk-mac`, `otk-chacha0-open` matching, the verdict closed | runs, exit 10 (`otk-match`) |
| 2 | `otk-xor` to `(PadR j ou-pad)`, cased, out through `otk-out-wire` | runs, exit 8 |
| 3 | an `(OtkOut j ou-pad)` at the opener's tag | `load: type mismatch` |
| 4 | an `(OtkOut a ou-tag)` at the opener beside a key and cap at `b`; the twin at one index | `load: type mismatch`; twin exit 3 |
| 5 | a `data` field `(Otk s-chacha0 32 i)` | `load: data-group: unknown name s-chacha0` |

First drafts: `OtkC0R`, `OtkV` and `PadR` with constructor indices in their fields
failed as probe 5 does (`s-chacha0`, `nm-chacha`, `ou-pad`). A `<-` binding the take's
`I64` before a `case` failed `let binder usage mismatch`, the form `E414`'s probe 18 met
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:66-69`), and loads with
the take returning a record cased at once; step 4's body binds the take's `Bytes` in a
form that loads, re-measured at the build.

### Prior art

`E244`'s `(DuplexOut i u)` and its two exits are the tree's form for one keyed output
over a use sum. FD-102 (`records/findings.md:3760`) prices the receiver's `q_v`, the
reading the cap per receiving open takes. Query run over `records/findings.md`
headings for `poly1305`, `tag`, `aead`, `one-time` and `nonce`: FD-95, FD-99, FD-101
and FD-102, none pricing a tag indexed by its key or a verdict that hands its failure
budget back. How published verifiers return a failure budget beside the verdict is
unpinned and owed research, beside §5's list.

### Owed outside this file

- `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:194-201`:
  `cha-key-b32 (-> Bytes32 ChaKey)` beside `cha-key-of`, `crypto/chacha` importing
  `crypto/keccak-sponge`, landing in `E246` step 4's commit; `:638-640`, in
  `crypto/chacha-key` from step 4; `:692`, `:694`, the order above.
- `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:140`: step 2 lands after
  `N53` and `N54`, through `E214` step 1b. `:536-552`: met, with `OtkC0R` and `OtkV`
  taking their indices as parameters (probe 5) and the received tag an
  `(OtkOut j ou-tag)`. `:332-336`: `E246`'s gate identity on the epoch opens' reach.
- `docs/arcs/parts/crypto-primitives-K30.md:421-422`: the nonce is one `cha-nonce-of`
  parse in `crypto/otk`, `cha-nonce` being kept by `N54`.
- `docs/arcs/parts/crypto-primitives-K35.md:1024`, `:1104`: `otk-chacha0` hands
  `key-bytes`' `Bytes32` to `cha-key-b32`.
- `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:636`: `crypto/otk`'s
  C6 row gains `otk-out-wire` and `wire-otk-out` from `E246` step 2; `:1316-1317`:
  `(OtkC0R s-chacha0 32 j)` and `(OtkV j nm-chacha)`; `:1440-1443`: `otk-xor` falls to
  the same reading, both answered here.
- `docs/arcs/parts/crypto-primitives-K58.md:811-818`: the seal's tag is
  `(OtkOut i ou-tag)` out through `otk-out-wire`; the open builds the received tag by
  `wire-otk-out`, handles `otk-c0-nlen` and `OtkV`'s four arms, and passes the lengths
  of the associated data and ciphertext it puts in the MAC input, with a row.
- `docs/arcs/enforcement-arc.md:1698`: `N91`'s list for the epoch opens gains
  `E246`'s gate identity.
- `docs/elements/specs/E254-poly1305-held-requirement-3-by-SPEC.md:37`: the tag's index
  is `E246`'s `OtkOut`.

**Re-audit.** Bounded, SPEC level: the ⚑ lines of CP-112 (`:40`, `:48`, `:89`, `:91`,
`:156`, `:189`, `:194`, `:215`, `:223`, `:229`, `:234`, `:235-236`, `:242`, `:247`,
`:251`, `:253`, `:260`, `:270`, `:319`, `:329`, `:332`, `:353`, `:363`, `:373`, `:400`,
`:604`, `:608`), the status at `:6`, and this section.
