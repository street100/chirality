---
row: crypto-primitives/K55
arc: crypto-primitives
title: the one-time key: key material a single use consumes. Poly1305's 32-byte `(r, s)` and a pad each hold their guarantee only while used once: RFC8439:771-772 *"The pair (r,s) should be unique, and MUST be unpredictable for each invocation"*, and RFC8439:1430-1433 states what a repeat loses, the XOR of two plaintexts. Today `poly1305-mac` takes its key as `Bytes` from any caller (`lib/crypto/poly1305.chiral:3-9`, `:183`), so a second call under one key constructs. The row makes the key unrepeatable by type, as `K30` makes a nonce unrepeatable: a linear datum of fixed length, produced only by a named generator (the ChaCha20 counter-0 block at `lib/crypto/poly1305.chiral:209-210`, a duplex squeeze, or `K18`'s source), and consumed by one MAC call or one XOR. A pad carries its message's length in its type. **No separate pad row is owed.** The XOR is `native-protocol/N6`'s word op and has no secret-dependent branch or index, so a pad's whole guarantee is this key's, and no row of this arc seals with a pad today; a consumer that does takes this carrier. Requirement 4 through `K18`'s source, requirement 8 through `K36`'s index. Build ownership is unchanged: the generator in the built AEAD is `N1`'s ⚑ **WIDENED 2026-10-04, CP-33.** `key-custody/KC31`'s masks are pads: storage keeps `mask_i = share_i ⊕ o_i` (`.planning/KEY-STALL-CONTENTS.md:77`), so the factor answer `o_i` is this row's key, at the share's length and used once, which B9's reseal under a fresh challenge supplies (`:79`). B7's *"a mask alone is uniformly random"* holds only while `o_i` is uniform. A device factor at full length gives that; a password factor's `o_i` is `K34`'s derivation and carries the password's entropy, so its mask beside `r` and the check value is an offline test, `K60`. The generator the type names for a factor answer is `K34` for a password and `K18`'s source or a device key's derivation for the rest
kind: law
origin: new
req: 4, 8
status: blocked
needs-author: [Q1]
updated: 2026-10-04
---

# crypto-primitives/K55: the one-time key

The full row is the frontmatter's `title`, at `docs/arcs/crypto-primitives-arc.md:1220`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** key material whose guarantee holds only while it is used once is
  a datum one consumer spends. That covers Poly1305's 32-byte `(r, s)`, a pad,
  and `key-custody/KC31`'s factor answer `o_i`. It has a fixed length in its type
  and is built only by a named generator. A second use, a drop, a hand-built
  key, or a key at another length than its consumer's fails to load. It holds
  only if each generator spends an input that is itself used once.
- **Serves:** requirement 4 of [[arcs/crypto-primitives-arc]], *"Randomness
  enters through one discipline and everything downstream of it is deterministic
  and reproducible"*, whose observable says *"a randomness source is linear so it
  cannot be reused"* (`docs/arcs/crypto-primitives-arc.md:135-138`). Also
  requirement 8, *"A keyed module's output is indexed by the key and the context
  that produced it"* (`:162-164`), through `K36`'s index, E214.
- **Goal:** [[goals/own-web]], condition 4, *"The primitives"*
  (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04.

- **Bank:** none. `docs/banks/INDEX.md:25-37` lists the banks, and none of them
  names a one-time key, a pad or a key's single use. The shards sit in three
  homes. [[banks/capability]] holds the linear `porttype` (`docs/banks/capability.md:83`,
  `:100-102`). [[banks/erasure]] holds quantity erasure, shard A
  (`docs/banks/erasure.md:78`). The lenses hold the four language blockers listed
  below. This is a bank gap. It is reported here and left unbuilt, because this
  run writes one file. `K30` left the same gap for the nonce
  (`docs/arcs/parts/crypto-primitives-K30.md:44-52`).

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| Poly1305 takes its key as `Bytes` under a stated contract and does not type it | `lib/crypto/poly1305.chiral:3-9`, `poly1305-mac` at `:183-185` | IMPLEMENTED, gated by phase 31 (`tools/test/run-tests.sh:367`; vector G3 at `tools/test/crypto.sh:43`, `:356`) | `aead-seal` `:216`, `aead-open` `:242`, the gate |
| the ChaCha20 counter-0 block as the one-time key, a pure function of `(key, nonce)` | `pl-otk`, `lib/crypto/poly1305.chiral:209-210` | IMPLEMENTED | seal and open, each computing it again from the nonce they are handed |
| the nonce the generator reads comes from the caller | `aead-seal`, `lib/crypto/poly1305.chiral:213-216` | IMPLEMENTED; `K30`'s Shape A | nothing enforces it |
| the RFC's carrier for the key: *"one constructor at the zeroth block, no path from arbitrary bytes"* | `docs/translations/aead-chacha20-poly1305.md:78`, refusal at `:97` | DESIGNED (`draft`, `:5`) | nothing built |
| a bare `porttype` is linear and opaque | `lib/surface/parse.chiral:705-707`; `lib/capability/secret.chiral:21` | IMPLEMENTED | every port |
| an unrestricted result leaves a linear call only inside a result record | `lib/capability/secret.chiral:23-31` (`RevealR`) | IMPLEMENTED | `secret-reveal` |
| an erased `I64` index carried on a linear type | `lib/ports/pool.port:13`, `:26-32` | IMPLEMENTED | `lib/protocol/grid.chiral:28-30` |
| the nonce token, a linear `porttype` from a per-key cell, consumed by the seal | `docs/arcs/parts/crypto-primitives-K30.md:161-180`, chosen at `:273` | DESIGNED, `blocked` on Q2 and Q3 | `K19`, `K47`, `K58` |
| the key-and-context index | E214, `docs/elements/catalog.md:663`; `docs/elements/ledger.md:485` | minted, `design` | `K55` to `K59` (`docs/arcs/crypto-primitives-arc.md:237`, CP-32 ⚑) |
| the entropy law: a secret draw comes back only inside custody's linear carrier | E215, law 4, `docs/arcs/parts/crypto-primitives-K18.md:292`; Shape C2 at `:225` | minted, `design` | its consumer table includes custody's masks and Shamir's coefficients (`:259`, `:262`) |
| the derivation edge: under one parent no two children share a label and context | E216, `docs/elements/catalog.md:665` | minted, `design` | `K35`'s consumers |

### The limits that gate any linear carrier

| limit | measured | what it costs this row |
|---|---|---|
| PRB-113 | a record with a quantity-1 field is not linear; a caller binding it at ω cases it twice (`records/lenses/problems.md:1588-1602`) | a record key copies at any caller that binds it at ω |
| GAP-28 | a module exports every constructor (`records/lenses/gaps.md:383-395`) | any importer builds a key from chosen bytes, and any importer can case one open |
| PRB-112 | names leak by blob order (`records/lenses/problems.md:1574-1586`) | hiding the constructor still leaves it reachable from later modules |
| GAP-29 | a def whose signature names a concrete index does not lower (`records/lenses/gaps.md:397-410`) | a consumer fixed at 32 bytes does not run |
| GAP-31 | custody's `Secret` does not lower (`records/lenses/gaps.md:425-436`) | a drawn key in custody's carrier does not run |
| GAP-32 | a callback generic in `(type 0)` does not lower (`records/lenses/gaps.md:439-450`) | a key type held abstract by a callback does not run |

Two designs have already chosen carriers under these limits. E214 put the key
term in a callback-introduced brand and builds nothing before GAP-28 and PRB-112
close (`docs/arcs/parts/crypto-primitives-K36.md:240`, `:246-248`). E215 returns
a secret draw only into custody's carrier and offers no `Bytes` stand-in
(`docs/arcs/parts/crypto-primitives-K18.md:270-277`). `K30` avoided all four
limits by putting the count in a runtime cell behind a bare `porttype`
(`docs/arcs/parts/crypto-primitives-K30.md:273-282`). `records/author-calls.md:675`
puts the wait-or-ship question for the sponge's state, and `:687` puts the
carrier question for the keyed snapshot. Both are `unreviewed`.

### Probes, scratch compiles (2026-10-04, deleted after)

Probes are numbered `O1` to `O10`, because ledger-lint check B reads `P6` and `P7` as old-scheme citations. Each probe is a program that imports `crypto/poly1305`, run with
`bin/chirality run`. `Otk` is a record over one `Bytes` field. `mac1` takes it at
quantity 1, cases it and calls `poly1305-mac`.

| # | form | result |
|---|---|---|
| O1 | `pl-otk` bytes let-bound, two `poly1305-mac` calls under them | runs, exit 32: two tags under one key, today's defect |
| O2 | `(otk (1 kb Bytes))`, the field at quantity 1, cased and its bytes passed to `poly1305-mac` | `load: field binder usage mismatch`; so does `(1 key Bytes)` passed to `bcat`. A linear `Bytes` cannot reach the built kernel, whose domains are ω |
| O3 | the field at ω, a def taking `(1 k Otk)` that spends `k` twice, or drops it | `load: linear binder usage mismatch` for both |
| O4 | the same key bound at ω by its caller (`let`) and passed to `mac1` twice | runs, exit 32. Linearity at the consumer's binder does not travel to a caller at ω, which is PRB-113's shape |
| O5 | a caller builds `(otk (pl-zeros 32))` and spends it | runs, exit 16. A forged key, GAP-28 |
| O6 | a def taking `(1 k Otk)` whose body passes `mac1 k m` into `blen` or `bcat` | `load: linear binder usage mismatch`; returning `mac1 k m` directly, or through a result record that is then cased, runs (exit 16, exit 32). The output leaves through a result record, on `RevealR`'s pattern |
| O7 | the generator as a callback, `with-otk key nonce f`, with `f` at `(-> (1 k Otk) …)` | runs, exit 16. A callback typed `(-> Otk …)` at ω is refused, `load: type mismatch`. A callback that cases the key and returns its bytes runs, and its caller then spends them twice, exit 32 |
| O8 | `(Otk n)` over an erased `I64`, built by a generator taking `(w n I64)` from `chacha-block`, and spent by an XOR generic in `(0 n I64)` | runs at matching lengths (exit 8, exit 32). A 16-byte key at an 8-byte consumer, or a 4-byte pad at an 8-byte one, is refused with `load: type mismatch` |
| O9 | a consumer whose signature names `(Otk 32)`, called directly | `call target not lowered` (GAP-29). The same def, with a body that calls only the generic consumer, passed as a callback argument lowers and runs (exit 16), and so does the generic consumer applied at 32 |
| O10 | a pad indexed by its message's binder, `(Pad m)` over `(w m Bytes)` | runs, exit 8. Spent against another message binder: `load: type mismatch` |

### What the probes settle

1. **Linear means the wrapper, never the bytes.** The built kernel takes `Bytes`
   at ω (O2), so the quantity sits on the binder that holds the wrapper (O3).
   Inside the module, the consumer opens the wrapper and hands the bytes to the
   kernel.
2. **Today's checker refuses reuse and drop at the consumer** (O3). It does not
   refuse them at a caller holding the key at ω (O4). It does not refuse forgery
   (O5) or a body that cases the key open and exports its bytes (O7).
3. **The length index checks and refuses today** (O8). A consumer fixed at one
   length does not lower when it is called directly (O9, GAP-29). O9 adds a case
   GAP-29 does not state: the same def lowers when it is passed as an argument.
4. **The generator's output is a pure function of its input.** `pl-otk` is
   `chacha-block key nonce 0` (`lib/crypto/poly1305.chiral:210`). Two keys built
   from one `(key, nonce)` are two linear values that hold the same bytes. So
   linearity alone gives one use per value, and one use per byte string needs the
   input to be used once too.

## 3. The delta

What is missing once §2 is subtracted:

1. **A carrier.** The tree has no type for a one-time key. O3 shows that
   today's checker supplies part of the refusal, and O4, O5 and O7 show that no
   form is sound until GAP-28 and PRB-112 close. The candidate carriers differ
   on whether PRB-113 is also waited on.
2. **The generator rule.** Each generator must consume an input that is itself
   unrepeatable:
   - ChaCha20's counter-0 block takes `K30`'s token, not a nonce named by the
     caller;
   - a draw takes E215's cap;
   - a derivation takes E216's unique context;
   - a squeeze, if `records/author-calls.md:697` admits one, advances a linear
     duplex state.

   Without this rule the type makes values linear and leaves the bytes
   repeatable (§2, settled point 4). That is the RFC's repeat at
   RFC8439:1430-1433.
3. **The verifier's side.** `aead-open` computes the same key again from a
   received nonce (`lib/crypto/poly1305.chiral:242`). Each failed verification
   is one more use of the same `r`. FD-102 counts these as `q_v` in the bound
   `q_v(ℓ+1)/2^103` (`records/findings.md:3760`, §3). DGGP's correction to
   Procter turns on the same point: an encryption and a decryption are allowed
   under one nonce (CCPOLYMU:1864). So the receiver's generator is a second
   entry, and its uses are bounded by the failure cap and the replay window,
   not by linearity.
4. **The source class in the type.** FD-102 makes Poly1305's bound
   information-theoretic only for a uniform `r`. A ChaCha20 block, a squeeze or
   a derivation is uniform only up to that primitive's PRF advantage, and a
   password's derivation carries the password's entropy (the CP-33 ⚑ at
   `docs/arcs/crypto-primitives-arc.md:1220`). Today nothing stops a
   password-class key from reaching a MAC.
5. **The length in the type**, for a pad and for KC31's `o_i`, at the share's
   length. O8 shows the form.

**Verdict:** a real delta. The carrier, the generator rule, the receiver entry,
the source index and the length index are all unbuilt. The kernel underneath
them is built and gated, and it is unchanged.

## 4. The shapes

Two axes. The carrier is the fork the tree does not settle. The generator rule
and the receiver entry follow from §3 and the sibling designs, and they are
stated after the shapes.

### Shape A: `Bytes`, as today

- **Form:** `poly1305-mac (-> Bytes Bytes Bytes)`. The key's single use is a
  stated contract (`lib/crypto/poly1305.chiral:3-9`).
- **Costs:** nothing.
- **Forbids:** nothing (O1).

### Shape B: a linear record with kept constructors

- **Form:** `(data Otk ((s Src) (n I64)) (otk (kb Bytes)))` in one
  `lib/crypto/` module. `Src` is the source class, and the record carries
  E214's key term as a further parameter (E214's Q12 form). The generators and
  the consumers are the module's only defs that name `otk`. Each consumer takes
  `(1 k (Otk s n))` and returns its output inside a result record (O6).
- **Costs:** waits on three language-lane pieces, PRB-113's `linear-ty` call,
  GAP-28's export control and PRB-112's import scope. These are the same three
  that `records/author-calls.md:675` names for the sponge and `:687` option (a)
  names for the snapshot. Direct style at every call site. A strict
  32-byte consumer also waits on GAP-29 (O9).
- **Forbids:** once the three pieces land, a copy at any binder, a drop, a forged
  key, and a key opened outside its module. Before then it forbids only reuse
  and drop at the consumer's own binder (O3).

### Shape C: a key scoped to a callback, the record unchanged

- **Form:** Shape B's record. Each generator hands the key to a callback whose
  binder is at quantity 1, `(-> (1 k (Otk s n)) R)`, and no generator returns a
  key (O7). The key never sits in a caller's ω `let`, so the copy that O4 shows
  has no spelling.
- **Costs:** waits on GAP-28 and PRB-112, but not on PRB-113, because the only
  binder that ever holds a key is the callback's. Every generator call is in
  continuation style. A key that must meet a value of E214's brand is a callback
  nested inside a brand's callback. E214's audit measured that this nesting does
  not lower when the inner callback uses an outer output (`con: unknown data`,
  `lambda stays upper`; `docs/arcs/parts/crypto-primitives-K36.md:179`).
  The keyed MAC's tag is the first such output. A key's callback nested inside a
  brand's callback is a neighbouring case, and it is `unmeasured`.
- **Forbids:** what Shape B forbids, once GAP-28 and PRB-112 close. A caller still
  holds the key for the callback's whole body, so the census that refuses an
  export of its bytes is what closes O7's leak, under either shape.

### Shape D: a `porttype` key behind a crossing

- **Form:** `(porttype Otk (n I64))`, with generators and consumers as externs.
  Custody's `Secret` is the built instance (`lib/capability/secret.chiral:21`,
  `:36-45`).
- **Costs:** the MAC and the block function sit on the host's side of a
  crossing, and a `.port` holds no `def`
  (`docs/decisions/decision-program-kinds.md:137-140`). That gives up goal
  condition 4, `docs/goals/own-web.md:46`, which is E214's reason for refusing
  its own Shape D (`docs/arcs/parts/crypto-primitives-K36.md:206-217`). A
  `Secret` revealed once frees its bytes after the reveal (`:23-31`), and it does
  not lower (GAP-31).
- **Forbids:** forgery and copying, at the cost of the goal.

`K30`'s cell-and-token shape is no candidate here. A cell holds a count, but the
key's bytes are computed by chirality code the MAC must then read, and that is
Shape D.

### The rule under every shape

1. **Generators**, closed in the module. Each one consumes an unrepeatable input:
   - `otk-chacha0`: `K30`'s token for the key's nonce;
   - `otk-draw`: E215's cap, the secret draw going into custody's carrier
     (E215 law 4);
   - `otk-derive`: E216's `derive-key`, under its unique label and context;
   - `otk-pwd`: `K34`'s derivation, for a password factor answer (the CP-33 ⚑);
   - `otk-squeeze`: present only if `records/author-calls.md:697` rules (b).
2. **The receiver's entry.** `otk-chacha0-open` takes a received nonce and yields
   a key that only the tag check consumes. It is the one generator that takes
   bytes a caller names. Its uses are bounded by `K30`'s failure cap (`K30`
   Q3) and by `K47`'s replay window, which FD-102's `q_v` term prices.
3. **The source index.** `Src` has three classes: `s-drawn` (E215),
   `s-prf` (ChaCha20, a derivation, a squeeze), and `s-pwd` (`K34`).
   - The MAC takes `s-drawn` or `s-prf` and refuses `s-pwd`.
   - The pad XOR takes all three.
   - Each consumer's guarantee line (E214's Q5) states its tier: uniform for
     `s-drawn`, uniform up to the PRF's advantage for `s-prf` (FD-102 §2 to §4),
     and the password's entropy for `s-pwd`, which `K60` prices.
4. **The length index**, `n` in the type, set by the generator's `w n` and read
   by the consumer (O8). The XOR also checks the message's length at run time
   against `n`, because the message is plain `Bytes`. O10's index on the
   message's binder is the stronger form, and it fits where the message exists
   before the pad, as a KC31 share does.
5. **No exit.** Outside the module, no def maps a key to `Bytes`. The
   consumer's output leaves through a result record (O6).

## 5. The call

- **Chosen:** no carrier is taken. Shape B against Shape C is the author's, Q1.
  Shape A forbids nothing, and Shape D gives up goal condition 4. B and C both
  wait on GAP-28 and PRB-112, since a key any importer can build or open proves
  nothing (`docs/arcs/parts/crypto-primitives-K36.md:246-248`). So neither of
  them ships first. They differ on PRB-113 against continuation style, which is
  the trade `records/author-calls.md:675` and `:687` put for the sponge and the
  snapshot, both `unreviewed`. Taking one here would answer those silently.
  **Recommended:** B. C's callback has to nest inside E214's brand callback
  wherever the key meets a branded output, and the neighbouring nesting of two
  roots is measured not to lower. The two neighbouring calls also lean to the linear record
  (`:675` (L), `:687` (a)). The rule in §4 holds under both shapes and is
  resolved below.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The carrier: a linear record with kept constructors (B), waiting on PRB-113, GAP-28 and PRB-112, or a key scoped to a callback (C), waiting on GAP-28 and PRB-112 at the price of continuation style and a nesting that does not lower under E214's brand? | NEEDS-AUTHOR | §4. The same fork as `records/author-calls.md:675` (sponge) and `:687` (snapshot), applied to a key. Recommended: B |
| 2 | May a Poly1305 one-time key come from a duplex squeeze? | NEEDS-AUTHOR, already open at `records/author-calls.md:697`; not raised again | The design holds under both answers. Under (a) the generator set has no `otk-squeeze`. Under (b) `otk-squeeze` is `s-prf` and consumes a linear duplex state, whose own carrier is `:675`'s |
| 3 | What each generator consumes | RESOLVED | §4 rule 1. The row: *"produced only by a named generator"* (`docs/arcs/crypto-primitives-arc.md:1220`). The input for each comes from `K30`'s token (`docs/arcs/parts/crypto-primitives-K30.md:273`), E215 law 4, and E216's unique edge. §2, settled point 4, shows that linearity without this rule leaves the bytes repeatable |
| 4 | The verifier's key from a received nonce | RESOLVED in rule; the bound is DEFERRED(`K30`, `K47`) | §4 rule 2. FD-102 §3 prices it as `q_v`. The cap is `K30`'s Q3, and the replay window is `K47`'s (`docs/arcs/parts/crypto-primitives-K30.md:288`, `:282`) |
| 5 | The source class in the type | RESOLVED | §4 rule 3. The row's CP-33 ⚑ asks for *"The generator the type names"*, FD-102 places the uniformity condition, and requirement 8 asks each module to state *"which guarantee its index carries"* (`docs/arcs/crypto-primitives-arc.md:162-164`, `:1220`) |
| 6 | The length in the type | RESOLVED | §4 rule 4. The row: *"A pad carries its message's length in its type"*. O8 shows the index refusing a mismatch today. A strict 32-byte MAC site waits on GAP-29 (O9), as E212's strict sites do |
| 7 | The key-and-context index on the key and its tag | DEFERRED(E214) | the record takes E214's key term as a parameter (Q12's form). The tag's index is `K56`'s |
| 8 | Wiping a spent key's bytes | DEFERRED(`key-custody/KC17`) | the wipe belongs to the custody carrier (`lib/capability/secret.chiral:43-45`), and a drawn key enters through it (E215 law 4) |
| 9 | Rewiring the built AEAD | DEFERRED(`K58`) | build ownership stays with `native-protocol/N1` (row text). `K58`'s design moves `aead-seal` and `aead-open` onto the generators, beside `K30`'s token |
| 10 | Requirement 7's position | DEFERRED(`K33`) | the generators sit at the consumer's position, `per parcel` for a seal |

NEEDS-AUTHOR sets `status: blocked`. Q1 is owed a row in
[[records/author-calls]], which this run does not write. Q2 already has its row.

**Prior art.** No `FD` row pins a typed one-time key. Grep queries over
`records/findings.md` for `EphemeralPrivateKey`, `single-use key`, `one-time key`
and `move semantics` turned up only FD-102. From memory and unpinned: ring's
`agreement::EphemeralPrivateKey` and x25519-dalek's `EphemeralSecret`, which are
not `Clone` and are consumed by the agreement call. That is Shape B's form in a
language with affine values. libsodium's `crypto_onetimeauth` takes its key as
bytes, which is Shape A. Owed research: pin those two types and what each
library does on the verifier's side. No research row holds this question, and
this run does not open one.

## 6. The mint packet

- **Elements:** one. The carrier, the generator set, the source and length
  indices, and the consumers constrain each other. The source index decides
  which consumer accepts which generator, and the length is set by a generator
  and read by a consumer.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **The one-time key: key material one consumer spends, built only by a named generator that itself spends an unrepeatable input.** Otk carries its source class (drawn, PRF output, password-derived) and its length as erased indices, with E214's key term. ChaCha20's counter-0 block spends K30's token, a draw spends E215's cap, a derivation spends E216's unique edge, a password answer is K34's, and a squeeze exists only if records/author-calls.md:697 admits it. The MAC refuses a password-class key, and a pad's length matches its message. The receiver's key from a received nonce is consumed only by the tag check and is bounded by K30's failure cap. No def outside the module maps a key to Bytes. The carrier waits on GAP-28 and PRB-112, and on the author's carrier call. | Not built | RFC 8439 §2.5-§2.6 (RFC8439:771-772, :1430-1433); Poly1305's bound per FD-102 (\`SPEC\`) | SH |`
- **Ledger row:**
  `| E<NN> | otk | design | the one-time key: Otk over a source class and a length, generators each spending a token, cap or unique edge, a receiver entry under the failure cap, the MAC and pad consumers, and the no-exit census | E214, E215, E216, K30, K58 | SH |`
- **The gate**, one phase, each check with the mutant it convicts:
  1. **reuse:** a key spent twice fails to load (O3). Mutant: the consumer's
     binder at ω.
  2. **drop:** a key left unspent fails to load (O3). Mutant: an exported
     `otk-drop`.
  3. **caller copy:** a key bound at ω by a caller and spent twice fails to load
     (O4 inverted). Waits on PRB-113 under B, and has no spelling under C.
     Mutant: a generator that returns the key, under C.
  4. **length:** a 16-byte key at the 32-byte MAC, and a pad at another length
     than its message, both fail (O8). Mutant: the consumer's length made a
     fresh variable.
  5. **source:** an `s-pwd` key at the MAC fails to load. Mutant: the MAC made
     generic in `Src`.
  6. **input:** `otk-chacha0` handed raw nonce bytes fails to load. Mutant:
     the generator taking `Bytes` for its nonce.
  7. **forgery:** a module that builds `otk` by its constructor fails to load,
     whether it imports the module or sits later in the blob. Waits on GAP-28
     and PRB-112. Mutant: the constructor exported.
  8. **census:** no def outside the module has a key in its domain and `Bytes`
     in its codomain. Mutant: O7's leaking callback written in a fixture.
  9. **vectors:** the key generation vector at RFC 8439 §2.6.2
     (RFC8439:1034) and the §2.5.2 tag (G3, `tools/test/crypto.sh:43`) both
     reproduce through the carrier, byte for byte. Mutant: counter 1 in place
     of 0 in `otk-chacha0`.
- **Waits on:** Q1; GAP-28 and PRB-112 under both shapes; PRB-113 under B;
  GAP-29 for the strict MAC site; `K30`'s token (blocked on its Q2 and Q3);
  E214 for the key term; GAP-31 and `key-custody/KC17` for `otk-draw`; E208 for
  the gate's floor (`records/author-calls.md:546`).
- **Size:** M, `unmeasured`. One `lib/crypto/` module of about 80 to 110 lines:
  the record, `Src`, five generators, the receiver entry and two consumers. O8's
  head was 6 lines for one generator and one consumer. About 10 lines change in
  `lib/crypto/poly1305.chiral` where `K58` rewires it. The gate is a native judge
  of about 150 lines with nine fixtures of about 20 lines each, sized by E214's
  gate (`docs/arcs/parts/crypto-primitives-K36.md` §6).
- **Rows this run would add, and did not:**
  - a GAP-29 note: a def whose own domain names a concrete index, with a body
    that calls only generic defs, lowers when passed as a callback argument and
    fails when called directly (O9);
  - a bank for single-use key material, or a section in [[banks/capability]];
  - Q1's row in [[records/author-calls]];
  - a research row pinning the affine key types in ring and x25519-dalek.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K18` (E215), `K30`, `K34`,
  `K35` (E216), `K36` (E214), `K56`, `K58`, `K59`, `K60`, `K62`;
  [[arcs/key-custody-arc]] `KC17`, `KC31`; [[records/findings]] FD-102.
