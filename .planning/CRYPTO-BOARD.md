# The crypto board: every relation, both sides

Written 2026-11-22 by a session, for the author. A read-only gather. No registry
of these relations exists in the tree, so this was assembled from: both crypto
arcs' rosters, every goal, `.planning/ENCRYPTION-MAP.md` (sites M1 to B3),
`.planning/CRYPTO-COVERAGE.md`, the `crypto` column of
`docs/definitions/bug-classes.md` (38 classes carry one), the crypto-touching
rows of every other arc, the queue's crypto blocks, and all 70 notes in
`docs/decisions/` (§5). States are the roster's own words, read today.

Each relation has two sides. **Crypto side**: the roster row that supplies the
primitive. **Board side**: the goal condition, arc row or bug class that takes
it. Where one side has no row, the table says `no row`.

Note on a word: `seal` names two things in the tree. `E258`'s seal is the
sandboxed process image (dumpable 0, `LE58`, `LE66`, `UP24`), with no crypto in
it. The seal in this file is the cryptographic one.

## 0. State in one screen

**Built in `lib/crypto/` (1,003 lines, suite phase 31):** ChaCha20, Poly1305 and
their AEAD (untyped key and nonce), GF(256), Shamir split and join (`E220`),
share refresh (`E221`), the user-naming refusal (`E219`), and Keccak's two
constant generators (`E205` step 1 of 5). No hash exists. The first one to
exist will be a SHA-256 in `lib/evidence/` (`K24`, `E248`), a test instrument
that checks pins and that no `lib/crypto/` module or shipped program may import
(`decision-pin-digest`). No file under `lib/crypto/` has changed since
2026-10-15.

**The crypto lane stopped 2026-10-15** with eleven SPECs audited (`E206` and `E253` blocked) and an
implement wave written but never started: `E245` (`Bits n`) → `E247` → `E248` →
`E205` 2-5 → `E249` → `E250` → `E252` → `E254` → `E251` → `E253` → `E244` →
`E207` → `E220` step 6.

**What holds it:**

| holder | state today | what it holds |
|---|---|---|
| the author's order, memopts before crypto (`docs/goals/memopts.md:26-38`) | ChaCha20's block at 69.7x `gcc -O2`; `X19` rd-packed (`E301`) audited, unbuilt | the whole build wave |
| `enforcement/N53` (`E331`), names not imported are refused | audited, unbuilt | `E206` the sponge, `K55`, `K44`, so every hash consumer |
| `enforcement/N54`, a module keeps its constructors | open, no design | the same three, `E214`'s refusal, `shrednet/SN44` (`secure` entering the kind) |
| `lowering-and-emit/LE34` (`E243`), a def at a concrete index lowers | audited, unbuilt | `K55`, `E212`, `K57`'s typed key and nonce |
| `E176`'s fail routine | audited, queued for the binary lock | `E250` step 3, `E252` step 2 |
| author calls | `:693` (K6), `:717` (K29), `:715` (K58 mint), `:657`/`:658`/`:659` (KEM, signature, combiner), `:736`, `:738` | the tree mode, the inclusion proof, the AEAD's typed form, the whole asymmetric group |

**Roster counts.** `crypto-primitives`: 78 rows. 3 built (`K17`, `K59`, `K62`),
1 building (`K2`), 11 specced, 6 minted, 5 closed, 32 designed, 20 open.
`key-custody`: 98 rows, 1 designed (`KC82`), 97 open, none minted.

## 1. The crypto side, by family

| family | rows | furthest state |
|---|---|---|
| word and byte carriers | `K66` `Bits n` (`E245`), `K71` its lowering (`E247`), `K67` byte order (`E250`), `K73` state map (`E251`), `K74` range guard (`E252`) | all specced, none built |
| the permutation | `K1` translation, `K2` Keccak-p[1600] (`E205`), `K52` in place, `K51` byte-wide, `K53` narrow word | `E205` step 1 built |
| unkeyed modes | `K3` sponge translation, `K4` hash, XOF, KDF (`E206`), `K50` 64 B commitment, `K23` domain separator (`E207`), `K27` output lengths (`E212`) | `E206` blocked on `N53`/`N54` |
| the mark and the tree | `K5` mark (`E217`), `K28` `alg`, `K22` public against keyed, `K6` tree mode, `K29` inclusion proof, `K65` code by digest, `K63` audit chain | minted at best; `K6`, `K29` blocked on calls |
| keyed modes | `K19` 12-round duplex AEAD (`E244`), `K30` nonce, `K36` key-and-context index (`E214`), `K44` keyed snapshot, `K26` wide-block, `K64` layered seal, `K60` check at unlock, `K70` padding | `E244` specced |
| the pair | `K57` ChaCha20 (`E253`), `K56` Poly1305 (`E254`), `K58` RFC 8439 AEAD, `K55` one-time key (`E246`), `K78` empty-block refusal | kernels built untyped; typed forms specced |
| derivation and entropy | `K18` randomness (`E215`), `K35` hierarchy (`E216`), `K34` memory-hard | minted, unbuilt |
| the split | `K59` Shamir (`E220`), `K62` refresh (`E221`), `K61` wrong share, `K40` shares over routes | two built |
| asymmetric, the stranger seam | `K7`, `K10`, `K25` KEM and lattice; `K8`, `K9` signature; `K11` combiner; `K12` PAKE; `K31` grant; `K32` header; `K41`, `K42`, `K43`, `K75` | open or designed, every one unminted |
| wire levers | `K45` cache law, `K46` signature to tag, `K47` wire erasure, `K48`, `K49` minimization and fence, `K77` budget gate | designed |
| assurance | `K15`, `K16`, `K38` (closed into `E205`), `K24` vectors (`E248`), `K72` inverses (`E249`), `K54` constant time, `K68` secrecy label, `K37`, `K39`, `K14`, `K13`, `K20` | specced at best |

## 2. The relations, by where crypto lands

### 2.1 Memory: no clear byte in RAM

| board side | its state | crypto side | its state |
|---|---|---|---|
| `ownership-and-trust` goal condition 5, row `O13`: each datum's type declares its layers and the compiler weaves them | open, unminted | `K64` layered seal, `K19` duplex, `K27` tag length (8 B on use) | designed, specced, minted |
| `O14` the register root; `key-custody` `KC61` to `KC66`, `KC89` register vault | open | `K35` derivation from one register-held secret, `K36` | minted, unbuilt |
| `key-custody` goal conditions 8 and 9, `KC56` to `KC60`, `KC81`, `KC85` to `KC87`: compartments sealed unless a view is open, alteration caught | open | `K64`, `K19`, `K44` | designed, specced |
| navigation, where a compartment sits (map site M5) | no row beyond `KC59` | a keyed permutation over positions | no row |
| bug class: secret residue survives drop, `custody-executes/CU4` | open | seal and register key (M1) | owed |
| bug class: a register-resident secret stored to memory, `lowering-and-emit/LE55` (`E336`) | specced | `K68` secrecy label and its declassification | open |
| bug class: secret leaving by the wrong exit, `LE22` | built as a type rule | seal on every exit (M1, M3, W1) | owed |
| bug classes: cold-boot, DMA, Rowhammer | named limits, no owner | seal plus register key; tag on use (M1, M2) | owed |
| `chirality-machine` goal: a sealed compartment reads only through its key, in silicon | open | the same seal, lowered to hardware | no row |

Rung, from `decision-register-schema`: the register-held key is real only at
ring 0 on the canonical machine (`DR0` to `DR3`, rung 2). In a user-space
process no register is a vault, and the only promise is that a secret-labelled
value never spills (`emitted-speed/X19` obligation O10). Every row above that
says "register key" is a rung 2 row.

### 2.2 Custody and storage at rest

| board side | its state | crypto side | its state |
|---|---|---|---|
| `key-custody` condition 2, `KC14` the lock, `KC27` the bundle: access is a successful open under a committing seal | open | `K19` (`E244`), `K58`; key commitment research `KC1` | specced, designed |
| `KC15` the lock's nonce | open | `K30` nonce discipline | designed |
| `KC16` to `KC18`, `KC21`: key states, the opened key linear, shred | open | `K55` one-time key, `K18` entropy, `K36` | minted |
| conditions 3 and 4, `KC19`, `KC20`, `KC31`, `KC39` to `KC41`: no whole key at rest, factors are the unlock | open | `K59`, `K62` (built), `K61` wrong share, `K60` check at unlock | two built, two designed |
| `KC42`, `KC35`: a password as a factor | open | `K34` memory-hard derivation | designed |
| `KC88` the measured key chain | open | `K35` | minted |
| `KC78` crypto agility for locks | open | `K28` the `alg` sum | designed |
| `KC96` the big key | open, research | `K11` combiner, `K18` | designed, minted |
| `password-manager` condition 2, the vault sealed at rest | no arc | `K19` or `K26` | specced, designed |
| `password-manager` condition 3, the vault key derived and never stored | no arc; collides with key-custody's no-root (`docs/goals/README.md:196-199`) | `K34`, `K35` | designed, minted |
| `native-stack` condition 4, `native-protocol/N7`, `N8`: seal, split t of n, quorum | `N7`, `N8` open | `K59` built, `K61`, `K62`, `K40` | split built, store unbuilt |
| `custody-executes` `CU1` to `CU7`: `Secret` lowers and runs | open | none. `lib/capability/secret.chiral` says "No crypto here"; a later seal body would take `K19` | no row for that step |
| a stored chunk and its name (map site M9) | no row | AEAD per chunk, keyed mark `K22`, keyed tree `K6` | designed, blocked |

### 2.3 The ceremony and its record

| board side | its state | crypto side | its state |
|---|---|---|---|
| `KC74` the audit trail, `KC82` the ceremony | open, designed | `K63` the audit record's chain | designed |
| bug classes: a security event not recorded; a record altered or truncated | owner `KC74` | keyed mark (M7) | owed |
| `E359` admission stage held as state a user can change (`unknown-program/UP25`) | audited | the stage's copy in the `KC74` record | owed |
| `syscall-custody/SC3`, `SC4`: who widened the syscall set | open | keyed mark in the ceremony record; signed rows | owed, no row |
| `KC73`, `KC43`: the clock moves only through the ceremony | open | a witnessed counter advance (FD-72) | no row |

### 2.4 The wire

| board side | its state | crypto side | its state |
|---|---|---|---|
| `own-web` condition 4: every layer's crypto chirality's own, post-quantum | the arc is this one | the whole roster | see §0 |
| `shrednet/SN1` (`E341`): every value typed `insecure` until upgraded | audited | `SN44` adds `secure`, waits on `enforcement/N54` | open |
| `SN30` the frame's seal | open | `K58` end to end, `K19` 8 B per hop, `K30` | designed, specced |
| `SN31` hops that learn nothing | open | `K26` wide-block, `K32` header, per-hop key derivation | designed, open |
| `SN34` pairing | open | `K12` PAKE, `K18`, `K11` | designed, minted |
| `SN36` shrinking the post-quantum bundle | open | `K47`, `K48`, `K49`, `K70` | designed, open |
| `shrednet/SN11` budget per medium | designed | `K77` budget gate | open |
| `native-stack` condition 1, `native-protocol/N1` to `N5`, `N10`: authenticated exchange, bytes under an AEAD | `N1` building, rest open | `K58` or `K19`; `K12`, `K40`, `K41` in place of a per-link handshake; `K54` for `N5` | `N10` re-scope unrun |
| `alarm-response/AR6` forgery count, `AR22` the bound as a value | open | `K58`'s failed-verification cap | designed |
| `alarm-response/AR21`: tag failure told from malformed input | open, crypto lane | `OpenR`'s one `op-bad` arm, `lib/crypto/poly1305.chiral:228` | built form to split |
| `alarm-response/AR7` the drop rung, constant time | open | `K54` | designed |
| bug classes: data read or altered in transit; peer accepted unauthenticated; channel unbound; replay; flood; malformed input parsed before its tag | owners `N4`, `K19`, `K30`, `SN10`; flood unrostered | seal, tag, keyed mark at W1, W2, W5, W8 | owed |
| the relay model, paired nodes or open strangers | no tracked home | `K43` | open |
| in-person pairing ceremony | no row in either arc | `K40`, `K41` | designed |

### 2.5 Names, digests and content

Everything here waits on one thing: a collision-resistant hash, `K4` (`E206`).

| board side | its state | crypto side | its state |
|---|---|---|---|
| `shrednet/SN32`: the mark's `alg` gains real digests, `chunked n` arrives | open | `K5` (`E217`), `K28`, `K6`, `K29` | minted, designed, blocked on `:693`, `:717` |
| `apc.chiral`'s FNV-1a-64 `block-id` (PRB-62; `own-web.md:159`) | built insecure | `K5` | minted |
| a public value's name and its 64 B commitment (S1) | ruled `:638` | `K5`, `K50` | minted, designed |
| `zero-python`: three `hashlib.md5` call sites need a digest | author call | `K4` | blocked |
| `unit-lane/N11`: what the `rr-fields` digest becomes | unminted | `K4` | blocked |
| a native judge checks a pin's bytes (`decision-pin-digest`) | settled | `K24` (`E248`): SHA-256 on `Bits 32`, an instrument only | specced |
| `enforcement/N36` pin by hash | open | `K65` code trusted by its digest | designed |
| `lowering-and-emit/LE53` (`E340`) hashed keyed map; map-and-hash bank shard 5, lookups under a secret | audited; shard 5 open | a keyed hash on the crypto line | no row names the keyed hash |
| a chirality tool replacing git | no goal, no arc | keyed mark chained, signature | no site |

### 2.6 Strangers, publishers and grants

| board side | its state | crypto side | its state |
|---|---|---|---|
| `shrednet/SN33` identity and pointer | open | `K42` key bound to a name, `K9` signature, `K46`, `K50`, after `K75` | designed, open |
| `shrednet/SN35` the grant across the wire | open | `K31` | open, research `KS6` owed |
| `tool-authority` attestation and revocation with audit; `ownership-and-trust/O4` broker (`E43`) | "post-crypto and wait" | signature `K8`, `K9`; chain `K63` | open |
| bug class: a dependency exceeding its grant (`E161`, no arc) | no arc | a publisher's claim verified at fetch (S2), `K46` | open |
| bug class: a loaded artifact widens the port set, `runtime-loading/RL3` | open | signature once, then a tag under `K45` | designed |
| bug class: a message's origin deniable | owner is crypto | `K8`, `K9` | open |
| action signing, key confirmation | no row | no row | |

### 2.7 Code and boot

| board side | its state | crypto side | its state |
|---|---|---|---|
| `ownership-and-trust/O16` a measured and signed stage (B1, B2) | open | `K4` digest or `K50`, a stateful hash signature `K9` | blocked, open |
| `O1` DDC: a backdoor survives the fixpoint | contested, deferred | the shipped binary bound to the agreed digest | owed |
| `O15`, `lowering-and-emit/LE66`: the sealed image's provenance | open | signature at rung 2; none at rung 1 | owed |
| `substrate-floor/SU1` W^X: the executable segment is the measured one | unbuilt | B1, B2 | owed |
| `independent-judgment/J2`: a successor core runs only under a verified signature | open | `K9` | open |
| boot-chain stage set for `d-stage s` | no row (owed from `K35` Q6) | `K35`, `K23` | minted |

### 2.8 Verdicts and answers

| board side | its state | crypto side | its state |
|---|---|---|---|
| bug class: a compile path bypasses the check, `enforcement/N8` (`E18`) | open | output carries the checker's tag (M8) | `K45` designed |
| the verdict cache | no row; home `enforcement` or `independent-judgment` | `K45` cache law | designed |
| `bridge/C1` to `C5`: the bridge's re-check kept | open | tag under `K45` | designed |
| `independent-judgment/J1`, `J5`: tagged leg verdicts, certificates bound to their statement | open | `K44` keyed snapshot, `K45` | designed |
| a verified response between two pieces, every model answer (M6) | no row in `local-ai` or `coding-agent` | `K44`, 8 B tag | designed |
| `emitted-speed/X17` remembered results | open | `K45` on entries outside registers | designed |

### 2.9 Forgeability, the second axis (queue `RE1`)

The author's rule, 2026-10-03: each forgeability class gets a type rule and a
typed cryptographic check beside it. The type halves have owners. The crypto
halves have no site and no row.

| board side | its type-rule owner | crypto side |
|---|---|---|
| FFI and ABI signature disagreement | `enforcement/N28`, open | keyed mark, `no site` |
| type confusion; the checker accepts a crashing program | `checker-core/CK28` | keyed mark, `no site` |
| a pointer forged from an integer | `enforcement/N28` | keyed mark an allocation makes, `no site` |
| a capability forged from a raw value | `tool-authority/TA6` | keyed mark, `no site`; tag on the wire (S3) |
| a below-minimum tier (`E74`, no arc) | none | `K27` sets strength per site |

`RE1` is the run that rosters these, last on the phase-1 list.

### 2.10 What the language gives crypto, and takes back

| crypto needs | supplied by | state |
|---|---|---|
| speed and zero allocation in the inner loop (`K20`, requirement 5) | `emitted-speed` condition 1, `memopts`, `X19` (`E301`) | 69.7x; audited, unbuilt |
| kept constructors, import scope | `N54`, `N53` (`E331`) | open; audited |
| lowering at a concrete index | `LE34` (`E243`) | audited |
| early evaluation of total derivations (`K2`'s constants) | `enforcement/N32`, `emitted-speed/X10`, `LE29` | open; none names crypto |
| a secrecy grade (`K45`, `K46`, `K49`, `K68`) | queue `GS2` | unbuilt |
| the entropy crossing | `native-protocol/N2` | open |
| a second backend, a narrow word (`K51`, `K53`) | `lowering-and-emit` | no row |

| crypto gives the language | taken by | state |
|---|---|---|
| `Bits n` with rotates (`K66`) | `emitted-speed/X8` closed into it; every byte-level module | specced |
| byte-order load and store (`K67`), the range guard (`K74`) | any decoder; `K58`'s slices | specced |
| the constant-time judgment (`K54`) | `unknown-program/UP8` dudect, `AR7`, `native-protocol/N5` | designed |
| the differential gate pattern (`K15`) | `chirality-machine/CM21` | closed into `E205` |
| the user-naming refusal (`K17`, `E219`) | every crypto module | built |

### 2.11 Goals that wait by ruling, with no primitive of their own

`display`, `robo-synth` and the non-shrednet parts of `own-web` wait on the
2026-09-04 ruling that focus stays on local primitives until the crypto and
enforcement arcs finish (`records/author-calls.md:434`). Shrednet is excepted by
`:784`: build the insecure form now.

## 3. Relations with a side missing

Board side exists, no crypto row: navigation under a keyed permutation (M5);
the keyed hash for `E340`; the four keyed-mark classes of §2.9; action signing;
key confirmation; the witnessed counter (FD-72 §3).

Crypto side exists, no board row: the verdict cache; the verified response in
`local-ai`; a stored chunk's seal (M9); the in-person pairing ceremony; the
relay model's home; a `password-manager` arc; a git-replacement tool; the flood
class; the boot-chain stage set; a second backend.

Neither side: side channels beyond timing (power, faults, speculation);
coercion (`KC80`, scheduled later).

## 4. What unblocks the most

1. **The hash.** `E245` → `E247` → `E205` 2-5 → `E206`. All of §2.5, the digest
   half of §2.7, and every derivation (`K34`, `K35`) sit behind it. `E206` also
   needs `N53` built and `N54` designed.
2. **`N54`.** One enforcement row holds the sponge, the one-time key, the keyed
   snapshot and shrednet's `secure`.
3. **The duplex, `E244`.** §2.1, §2.2 and the per-hop half of §2.4 take it.
4. **Three author calls** free designed work with no build: `:693` (tree mode),
   `:717` (inclusion proof), `:715` (the pair's AEAD typed).


## 5. The decisions: where each one tunes the board

All 70 notes in `docs/decisions/` were read by title and status; the ones below
were read in their ruling and open sections. Five `seal-*` notes and
`pool-seal-kind` concern the process seal and memfd seals and hold no crypto.

| decision | status | what it fixes | what it leaves open on the board |
|---|---|---|---|
| `ceremony` | settled | one handling for every recombination, factors always required, the profile the only configuration, a held capability a factor of every ceremony | successor admission unrostered; the profile's guarantees field unrostered; the factor set (`:597`) |
| `deployment-custody` | settled | custody is derive-not-store per instance; software key levels are rung 1, hardware levels rung 2 | memory custody absent; enforcement of the exit unbuilt (`E56`, `E43`) |
| `register-schema` | settled | no general register reserved for keys; a secret-labelled value never spills | how the label reaches an erased value (`X19`'s design); `:769`, `:776` |
| `quorum-store` | DECIDED | sealed, split t of n, quorum, disagreement a named outcome; one shared primitives module | verifiable sharing (now `K61`); the seam between `N4` and `N8`; whether the store is its own arc |
| `capability-model` | settled | a capability that leaves the process becomes a cryptographic token | the token's form: `shrednet/SN48`, `K31` |
| `poly1305-key-generator` | settled | no duplex squeeze keys a Poly1305 tag; the MAC takes ChaCha20's counter-0 block alone | the pair's independence is partial: the parcel key comes through SHAKE256, so the end-to-end seal falls with Keccak at 24 rounds as a PRF |
| `chacha20-second-form` | settled | no second form of ChaCha20 or the RFC 8439 composition; vectors and mutants carry requirement 3 | five OpenSSL-minted blocks hold no pin and no FD row |
| `crypto-inner-loop-zero` | superseded | the per-block zero holds for every kernel a target links; the built block allocates 5,776 B per 64 B | `:715`: whether a once-per-call copy that grows with the message is inside the zero, (a) against (g) |
| `domain-commitment` | settled | a value published inside a domain carries the 64 B commitment, indexed by its keyed name | what a member is; domain key rotation (no row anywhere); the in-domain record (`K42`); whether that commitment is keyed |
| `pin-digest` | settled | pins are checked by a SHA-256 in chirality, inside `K24` | the hash's own judge; cost on the 2.7 MB pin; a signature on the `.meta` store later |
| `instrument-word-width` | settled | instruments type their words as `Bits n`, so `E205` step 1N waits on width 32 | whether the family reaches modules outside `lib/crypto` and `lib/evidence/` |
| `rotate-surface`, `bits-op-names`, `ord-verdict-names` | settled | one rotate, at `Bits`; `I64` keeps none; names fixed | a later `I64` rotate reopens it, the author's |
| `bounds-trap-form`, `state-map-range-guard` | settled | a `Bits` load or a state-map call out of range ends through the bounds class's one fail routine | `E176`'s SPEC fixes that routine; `E204` must admit it |
| `xkcp-source-reads` | settled | reads of XKCP source were Tier O breaches; facts restated from documentation or withdrawn | 42 lines to re-point; one clean Tier O run; whether `E244` §7 and `K73` are re-derived by a run that never read the source (CP-55, the author's) |
| `inspiration-policy`, §Crypto | no status | standards are read (Tier R), vectors are run (Tier O), third-party source is never read | **the byte-identity fork, CP-05, unanswered:** whether our outputs must match a published instantiation bit for bit. `:673` answered it for the commitment alone. It decides the tier of SHA-3's named instances, the post-quantum standards, `K34`, `K11` and `K12` |
| `full-enforcement` | DECIDED | constant time is a primitive, `K54`, built last and read against every kernel | the built Poly1305 branches on a secret carry until then |
| `grade-factors` | open | six factors; information flow is the secrecy label's seat | superseded by queue `GS2`, unbuilt; `K68`, `K54`, `K45`, `K46`, `K49` wait on it |
| `numeric-width-pluggable` | direction set | word width is a profile | unscoped into elements; `K53` and `K51` rest on it |
| `self-verification`, `split-checker`, `reflective-floor` | draft, settled, settled | a small re-checking core, a measured checker identity bound into each verdict | the verdict cache and its tag hold no row (§2.8) |

Calls the decisions point at and the author has not ruled: `:657`, `:658`,
`:659`, `:693`, `:715`, `:717`, `:736` (which construction seals at rest under a
derived nonce, since no published SIV runs over a keyed duplex), `:738` (whether
plain wire seals carry the start tag), `:744` (two GPL pins), CP-05, CP-55.

## 6. Two gaps: the maths, and the handling

The question: when is the mathematics finished, so that the rest is using
primitives, and what stands between a secure primitive and crypto that is
handled securely.

### 6.1 The maths

**Built.** ChaCha20's rounds. Poly1305's field, mod 2^130 - 5, five 26-bit
limbs. GF(256) multiply and inverse. Shamir's evaluation and interpolation.
Keccak's two constant generators.

**Specified to the line, owed only a build.** Nothing here needs a decision.

| maths | element | waits on |
|---|---|---|
| Keccak-p[1600]'s five steps on 25 lanes of `Bits 64` | `E205` steps 2-5 | `E245`, `E247`, `E248` |
| the five inverses | `E249` | `E205` |
| SHA-256 on `Bits 32` | `E248` | `E245`, `E247` |

The sponge, the duplex, the tree and the mark are arrangements of that one
permutation and add no arithmetic.

**Published, to be translated, each behind a call.**

| maths | row | held by |
|---|---|---|
| lattice arithmetic: `Z_q`, the NTT, rejection sampling, compression. The roster calls it the only place new mathematics enters | `K7`, `K25`, `K10` | `:657` |
| a hash-based signature: one-time signature and Merkle tree over `K2`, no new arithmetic, but tens of kilobytes against a 3.3 KB budget | `K8`, `K9` | `:658` |
| the memory-hard derivation | `K34` | CP-05; nothing pinned, gather unrun |
| robust decoding of shares, Reed-Solomon over the built field | `K61` | research `KC2` |
| the combiner | `K11` | `:659` |
| the tree's chaining value | `K6` | `:693` |

**No published construction fits.** These are the real mathematical gap.

| need | row | why nothing fits |
|---|---|---|
| a wide-block cipher over the whole payload | `K26` | the instance priced was Farfalle's, and `:639` left Farfalle out |
| a seal at rest under a derived nonce | `:736` | no published SIV runs over a keyed duplex |
| a grant proved across the wire without showing the key, post-quantum | `K31` | research `KS6` owed |
| a keyed permutation over positions, for navigation | no row | map site M5 only |
| minimum trail weights for any configuration of our own | `K37`, `K39` | tool unbuilt |

**Where the line falls.** Once `E205` step 5 lands, the maths for everything
inside a domain is done: memory, custody, storage, names, the ceremony record,
and the wire between paired parties. Those rows (§2.1 to §2.5, most of §2.4)
become composition. The stranger seam (§2.6, the signed half of §2.7, `SN31`,
`SN33`, `SN35`) stays behind the second and third tables.

### 6.2 The handling

A secure primitive handled wrongly gives nothing: a nonce reused, a key used in
two contexts, a tag compared with a branch, a key left in freed memory. The
tree's answer is that each misuse does not construct. That takes a carrier per
misuse, and the carriers are further behind than the maths.

| misuse | carrier | state |
|---|---|---|
| a module names a user or a permission | `K17` (`E219`) | **built**, the only one |
| the wrong key or the wrong context opens | `K36` key-and-context index (`E214`) | minted, no SPEC |
| a tag or key made for one use accepted for another | `K23` domain separator (`E207`) | audited |
| a nonce repeats | `K30` | designed; the built AEAD takes untyped `Bytes` |
| a one-time key used twice | `K55` (`E246`), linear | minted, no SPEC |
| a tag or digest truncated below its site's strength | `K27` (`E212`) | minted, no SPEC |
| entropy drawn twice, or from nowhere | `K18` (`E215`); the crossing `native-protocol/N2` | minted, no SPEC; open |
| a child key reveals a sibling | `K35` (`E216`) | minted, no SPEC |
| a typed key forged by building its record | `enforcement/N54`, kept constructors | open, **no design** |
| a typed def silently dropped at lowering | `LE34` (`E243`) | audited |
| a secret drives a branch or an index | `K68` label, then `K54` | open; designed; both behind `GS2` |
| a secret spills to the stack | never-spill, `X19` O10, `E336` | audited |
| a secret left in freed memory | `K20` zero allocation; `custody-executes/CU4` wipe | designed; open. Today 5,776 B per block |
| `Secret` type-checks and does not run | `custody-executes/CU1` to `CU7` | open |
| a failure tells the peer which check failed, or returns a short value | `AR21`, `K78`, `K61`, `K60` | open, designed |
| a cached fact outlives its epoch | `K45` cache law | designed |
| a key whole at rest, or whole outside a ceremony | `key-custody`, 98 rows | one designed |
| a profile claims a guarantee nothing checks | the guarantees clause (`KC82` U1 to U3) | unrostered |

**The gap, plainly.** For the symmetric interior the maths is one build wave
from done. The handling is not: one carrier of eighteen is built, five minted
ones have no SPEC, and three sit behind work with no design (`N54`, `GS2`, the
whole of key-custody). A board row turns into "pick a seal, a key index, a
context and a nonce, and the checker refuses the rest" only when these land:

1. `E205` to `E206` and `E244`: the hash and the duplex.
2. `N53`, `N54`, `LE34`: a typed key cannot be forged or dropped.
3. `E214`, `E207`, `E246`, `E212`, `E215`, `E216`, and `K30` minted: the carriers.
4. `custody-executes`: `Secret` lowers, runs and wipes.
5. `GS2`, then `K68`, then `K54`: secrecy as a label, constant time as a check.
6. key-custody's ceremony: where a key is whole, and for how long.

## 7. The calls, in the order they go to the author (2026-11-22)

Held, by the author's direction of 2026-11-22, until memopts has run and the
wave is adjusted; pre-implement work runs meanwhile. Then one at a time.
Research runs first where a call turns on the outside world.

| # | row | the question in a line | before it is put |
|---|---|---|---|
| 1 | `:825` | what "collision impossible" is held to | put 2026-11-22, unanswered |
| 2 | `:693` | a tree's chaining value, 64 B or shorter | research `KR3` |
| 3 | `:717` | may an ask say how much proof the fetcher holds | nothing |
| 4 | `:715` | is a once-per-call copy inside the inner loop's zero | nothing |
| 5 | `:826` | the Linux register fake's form | research `key-custody/KC3` |
| 6 | CP-55 | are designs written after the XKCP read re-derived clean | nothing |
| 7 | `:736` | which construction seals at rest under a derived nonce | research: no SIV over a duplex is published |
| 8 | `:738` | do plain wire seals carry the start tag | nothing |
| 9 | `:657`, `:658`, `:659` | the KEM's category, the signature family, the combiner | research KS1 to KS7 as owed |
| 10 | `:744` | two GPL pins | nothing |
| 11 | CP-05 | must outputs match published instantiations bit for bit | nothing |

Ruled 2026-11-22: `:600`. Real register keys are rung 2 only, and Linux carries
a fake of the same spec the real one swaps into. §2.1's "register key" rows are
that fake until a chirality OS exists.

## 8. After the pre-implement wave of 2026-11-22

Nothing was built. The author's direction that day: memopts first, this track
runs every stage short of implement, the wave is reviewed after memopts, and
calls come back after that. The queue's block "Crypto track, resume here
(2026-11-22)" holds each stage's return in order.

### Audited through pre-implement

| element | what | waits on, beyond memopts |
|---|---|---|
| `E206` | the hash, SHAKE256 sponge, a core module with named importers | `E205` 2-5, `E251`, `E245`, `E331`, `N54`, `N91`, `E248`; `end` on `:831` |
| `E207` | the domain separator, 13 arms, 18 strings | nothing of its own; `d-stage s` on `key-custody/KC99` |
| `E212` | output lengths | `E207`, `E214`, `E244` step 3 |
| `E214` | the key-and-context index | `N54`, `E331`; census steps on `K76` and `:830` |
| `E215` | the randomness discipline | `native-protocol/N2`; step 5 on `:829` |
| `E216` | the derivation hierarchy with the ratchet | `E206` step 5, `E207`, `N54`, `E331` |
| `E217` | the seam name (rescoped; the record is shrednet's) | `E214` step 1, `E206` |
| `E244` | the keyed duplex | `E212` step 1, `E214`; `end` on `:831`; `N91` |
| `E246` | the one-time key | `N53`, `N54`, `N91`; owes a touch onto `cha-block0` |
| `E253` | ChaCha20 typed, counters from 1 | step 3 on `E245`, `E247`; step 4 on `N53`, `N54`, `N91` |

Also: `E407` (the output budget check) minted and specced, its design under a
revisit; `K78` folded into `E253`; `K70` (padding) designed, blocked on `:681`;
`K76` (the gate's reader) blocked on `:830` and `:832`.

### Holes found in built code

| hole | where | state |
|---|---|---|
| the user-naming gate (`E219`) is bypassable: a forged or swallowed extent marker, an unread kind, a `do` slot, an outside target, a target's own names | PRB-235, PRB-225; `K76` | redesign blocked on `:830`, `:832`; no live module uses the forms |
| the session key reaches ChaCha20 at counter 0 outside the one-time-key generator, so the Poly1305 key can be recomputed or leaked as keystream | `K55` §8, `K57` §8 | closed in the `E253` SPEC by type at step 1 and by importer list at step 4 |
| the resolver's grep and the loader disagree on imports | PRB-236 | `enforcement/N92` opened |
| a ratchet's parent bytes can be copied out from a second module | `K35` §9 | closes with `N54` and `E331` |

### Rows opened in other arcs

`enforcement/N91` (a module names its importers, never `<root>`; the design owes
what tells a gate run from a product run), `enforcement/N92`,
`checker-core/CK68`, `key-custody/KC99` (the boot chain's stage set),
`key-custody/KC100` (the profile's guarantees clause), `crypto-primitives/K79`
(a census over crypto modules' import forms).

### Calls held for the author's batch

| row | the question in a line | state |
|---|---|---|
| `:825` | what "collision impossible" is held to | corrected against FD-253; (a) recommended |
| `:826` | the Linux register fake's form | research `key-custody/KC3` unrun |
| `:829` | does a per-use position draw or derive | corrected against FD-254; cost no longer separates them |
| `:830` | where a module's extent boundary is held | narrowed to line-exact markers or a structured blob |
| `:831` | which of the sponge and the duplex keeps `end` | three options |
| `:832` | how the gate gets a complete reference list without trusting the loader | narrowed to a whole-signature print or the existing printer with refusals |
| `:681` | radio rounding by bytes or packets | older; holds `K70`'s two constants |
| `K4` question 17 | the sponge's gate reaches the root through a core with named importers | settled by derivation, open to veto |

The older open calls of §7 (`:693`, `:717`, `:715`, `:736`, `:738`, `:657` to
`:659`, `:744`, CP-05, CP-55) stand as listed there.

