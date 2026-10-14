---
row: crypto-primitives/K55
arc: crypto-primitives
title: the one-time key: key material a single use consumes. Poly1305's 32-byte `(r, s)` and a pad each hold their guarantee only while used once: RFC8439:771-772 *"The pair (r,s) should be unique, and MUST be unpredictable for each invocation"*, and RFC8439:1430-1433 states what a repeat loses, the XOR of two plaintexts. Today `poly1305-mac` takes its key as `Bytes` from any caller (`lib/crypto/poly1305.chiral:3-9`, `:183`), so a second call under one key constructs. The row makes the key unrepeatable by type, as `K30` makes a nonce unrepeatable: a linear datum of fixed length, produced only by a named generator (the ChaCha20 counter-0 block at `lib/crypto/poly1305.chiral:209-210`, a duplex squeeze, or `K18`'s source), and consumed by one MAC call or one XOR. A pad carries its message's length in its type. **No separate pad row is owed.** The XOR is `native-protocol/N6`'s word op and has no secret-dependent branch or index, so a pad's whole guarantee is this key's, and no row of this arc seals with a pad today; a consumer that does takes this carrier. Requirement 4 through `K18`'s source, requirement 8 through `K36`'s index. Build ownership is unchanged: the generator in the built AEAD is `N1`'s ⚑ **WIDENED 2026-10-04, CP-33.** `key-custody/KC31`'s masks are pads: storage keeps `mask_i = share_i ⊕ o_i` (`.planning/KEY-STALL-CONTENTS.md:77`), so the factor answer `o_i` is this row's key, at the share's length and used once, which B9's reseal under a fresh challenge supplies (`:79`). B7's *"a mask alone is uniformly random"* holds only while `o_i` is uniform. A device factor at full length gives that; a password factor's `o_i` is `K34`'s derivation and carries the password's entropy, so its mask beside `r` and the check value is an offline test, `K60`. The generator the type names for a factor answer is `K34` for a password and `K18`'s source or a device key's derivation for the rest
kind: law
origin: new
req: 4, 8
status: draft
needs-author: []
updated: 2026-10-14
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
| PRB-113 | a record with a quantity-1 field is not linear; a caller binding it at ω cases it twice (`records/lenses/problems.md:1588-1602`) | a record key copies at any caller that binds it at ω ⚑ **FIXED 2026-10-10 by E242** (`checker-core/CK31`, phase 45, `tools/test/run-tests.sh:400`): a data type with a quantity-1 field is linear at load. A record whose one field is `Bytes` at ω stays copyable (O11), so the key's record carries a quantity-1 field (O12 to O14) |
| GAP-28 | a module exports every constructor (`records/lenses/gaps.md:383-395`) | any importer builds a key from chosen bytes, and any importer can case one open. ⚑ 2026-10-14: rostered as `enforcement/N54`, `open` (`docs/arcs/enforcement-arc.md:608`). Its open question (2), a kept def, reaches this row too: `poly1305-mac` and `pl-otk` take and make `Bytes` keys for any importer (O1) |
| PRB-112 | names leak by blob order (`records/lenses/problems.md:1574-1586`) | hiding the constructor still leaves it reachable from later modules. ⚑ 2026-10-14: rostered as `enforcement/N53`, `designed` (`docs/arcs/enforcement-arc.md:607`); its blocking call `records/author-calls.md:732` was ruled (C) on 2026-10-14 |
| GAP-29 | a def whose signature names a concrete index does not lower (`records/lenses/gaps.md:397-410`) | a consumer fixed at 32 bytes does not run. ⚑ 2026-10-14: `lowering-and-emit/LE34`, `specced` as E243 and being built (`docs/arcs/lowering-and-emit-arc.md:310`), whose rows include two concrete indices on one type (`docs/elements/specs/E243-lowering-at-concrete-type-index-SPEC.md:302`) |
| GAP-31 | custody's `Secret` does not lower (`records/lenses/gaps.md:425-436`) | a drawn key in custody's carrier does not run. Owner `key-custody/KC17`, `open` (`docs/arcs/key-custody-arc.md:298`) |
| GAP-32 | a callback generic in `(type 0)` does not lower (`records/lenses/gaps.md:439-450`) | a key type held abstract by a callback does not run |

Two designs have already chosen carriers under these limits. E214 put the key
term in a callback-introduced brand and builds nothing before GAP-28 and PRB-112
close (`docs/arcs/parts/crypto-primitives-K36.md:240`, `:246-248`). E215 returns
a secret draw only into custody's carrier and offers no `Bytes` stand-in
(`docs/arcs/parts/crypto-primitives-K18.md:270-277`). `K30` avoided all four
limits by putting the count in a runtime cell behind a bare `porttype`
(`docs/arcs/parts/crypto-primitives-K30.md:273-282`). `records/author-calls.md:675`
puts the wait-or-ship question for the sponge's state, and `:687` puts the
carrier question for the keyed snapshot. ⚑ Both read `unreviewed` until 2026-10-06, when the author ruled them with `:704` as one fork, (B) for all three.

### Probes, scratch compiles (O1 to O10 2026-10-04, O11 to O17 2026-10-14 on E242's checker; deleted after)

Probes are numbered `O1` to `O17`, because ledger-lint check B reads `P6` and `P7` as old-scheme citations. Each probe is a program that imports `crypto/poly1305`, run with
`bin/chirality run` and a `compile-main`. In O1 to O11 `Otk` is a record over one `Bytes` field. In O12 to O17 it is
`(otk (1 kb Kb))` over `(data Kb () (kbytes (b Bytes)))`. `mac1` takes it at quantity 1, cases it and calls `poly1305-mac`.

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
| O11 | O3's record, the field at ω, a def taking `(w k Otk)` that spends `k` twice, under E242 | runs, exit 32. A record with no quantity-1 field is still copyable |
| O12 to O15 | the quantity-1 form: `mac1` cases `k`, cases `kb` inline and passes `b` to `poly1305-mac`, its tag inside a result record; then a def taking `(w k Otk)` that spends `k` twice (O13); a generator's key let-bound and spent twice (O14) or dropped (O15) | O12 runs, exit 16. O13 `load: function parameter of a linear type at quantity omega`; O14 and O15 `load: let binds a linear value at quantity omega`. O4's copy is refused, and a key travels only as a `case` scrutinee or a direct argument |
| O16, O17 | the quantity-1 form over `((n I64))`, a generator taking `(w n I64)` and a pad consumer generic in `(0 n I64)` | O16 at matching lengths runs, exit 16; O17, an 8-byte key at a 16-byte consumer, `load: type mismatch`. O8's length index holds on the quantity-1 form |

### What the probes settle

1. **Linear means the wrapper, never the bytes.** The built kernel takes `Bytes`
   at ω (O2), so the quantity sits on the wrapper's one field, an inner record whose `Bytes` is at ω (O12). ⚑ 2026-10-14: this read "on the binder
   that holds the wrapper (O3)"; under E242 a record with no quantity-1 field copies (O11). Inside the module, the consumer opens the wrapper, cases the
   inner record inline and hands the bytes to the kernel.
2. **The checker refuses reuse and drop at the consumer** (O3), and since E242 a
   copy by a caller at ω (O13, O14). ⚑ 2026-10-14: this read that O4's caller copy runs; O4 predates E242. It does not refuse forgery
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

1. **A carrier.** The tree has no type for a one-time key. O3, O13 and O14 show the checker supplies the reuse, drop and copy refusals, and
   O1, O5 and O7 show that no form is sound until GAP-28 and PRB-112 close and the Bytes-keyed kernel is kept to the key's module.
   ⚑ 2026-10-14: this read that the candidate carriers differ on whether PRB-113 is waited on; E242 fixed PRB-113 and `records/author-calls.md:704` ruled the carrier.
2. **The generator rule.** Each generator must consume an input that is itself
   unrepeatable:
   - ChaCha20's counter-0 block takes `K30`'s token, not a nonce named by the
     caller;
   - a draw takes E215's cap;
   - a derivation takes E216's unique context. ⚑ 2026-10-14: a fourth bullet read "a squeeze, if `records/author-calls.md:697` admits one, advances a linear duplex state"; `:697` dissolved with no squeeze (`docs/decisions/decision-poly1305-key-generator.md:32-36`).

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
   information-theoretic only for a uniform `r`. A ChaCha20 block or a
   derivation is uniform only up to that primitive's PRF advantage, and a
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

- **Form:** `(data Otk ((s Src) (n I64)) (otk (1 kb Kb)))` over `(data Kb () (kbytes (b Bytes)))`, in one
  `lib/crypto/` module. `Src` is the source class, and the record carries
  E214's key term as a further parameter (E214's Q12 form). The quantity-1 field makes `Otk` linear (O12 to O14), and the kernel reads the inner `Bytes` at ω (O2). The generators and
  the consumers are the module's only defs that name `otk` or `kbytes`, and the `Bytes`-keyed kernels they open into, `poly1305-mac` and `pl-otk` today, are kept to the module that holds the record; which file that is belongs to the SPEC, since `K58` moves `aead-seal` and `aead-open` onto the record (`records/author-calls.md:714`). Each consumer takes
  `(1 k (Otk s n))` and returns its output inside a result record (O6). ⚑ 2026-10-14: the form read `(otk (kb Bytes))`, which copies under E242 (O11), and kept no kernel, which leaves O1 open.
- **Costs:** waits on PRB-112's import scope, `enforcement/N53`, and on GAP-28's
  export control, `enforcement/N54`, including its open question (2), a kept def. These are the
  pieces `records/author-calls.md:704` names with `:675` and `:687`, and the third, PRB-113, is built as E242. Direct style at every call site, each key a `case`
  scrutinee or a direct argument (O14, O15). A strict
  32-byte consumer also waits on GAP-29 (O9), E243. ⚑ 2026-10-14: this listed PRB-113's `linear-ty` call as a third wait.
- **Forbids:** once N53 and N54 land, a copy at any binder, a drop, a forged
  key, a key opened outside its module, and a second tag under one key through the bare kernel (O1). Before then it forbids reuse
  and drop at the consumer's own binder (O3) and a copy at a caller's (O13, O14).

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
   - no squeeze generator. A generator joins this set only by naming its unrepeatable input and its `Src` class, and the MAC's domain does not move when one joins (rule 3). ⚑ 2026-10-14: this line read "`otk-squeeze`: present only if `records/author-calls.md:697` rules (b)". `:697` dissolved: no squeeze keys a Poly1305 tag (`docs/decisions/decision-poly1305-key-generator.md:32-36`). The one pad consumer a squeeze could feed is `records/author-calls.md:639`'s masked window, `key-custody/KC89`, `open` and awaiting `records/author-calls.md:662` (`docs/arcs/crypto-primitives-arc.md:904-906`); whether its mask is this row's pad or the duplex's own keystream is KC89's design, and a squeeze generator joins here if that design takes the pad.
2. **The receiver's entry.** `otk-chacha0-open` takes a received nonce and yields
   a key that only the tag check consumes. It is the one generator that takes
   bytes a caller names. Its uses are bounded by `K30`'s failure cap (`K30`
   Q3) and by `K47`'s replay window, which FD-102's `q_v` term prices.
3. **The source index.** `Src` has four classes: `s-chacha0` (`otk-chacha0` and `otk-chacha0-open`), `s-drawn` (E215),
   `s-prf` (E216's derivation), and `s-pwd` (`K34`).
   - The MAC takes `s-chacha0` alone. ⚑ 2026-10-14: this read "takes `s-drawn` or `s-prf` and refuses `s-pwd`", with ChaCha20, a derivation and a squeeze in `s-prf`. Poly1305 has one site, inside `K58`'s AEAD, under both survivors of `records/author-calls.md:696`, and RFC 8439 §2.8 fixes its key as the counter-0 block (`docs/decisions/decision-poly1305-key-generator.md:44-45`, `:57-64`). A drawn or derived key at the MAC has no consumer, and in a shared class the wrong key at the pair's site type-checks (`:90`).
   - The pad XOR takes all four.
   - Each consumer's guarantee line (E214's Q5) states its tier: uniform for
     `s-drawn`, uniform up to ChaCha20's PRF advantage for `s-chacha0` (FD-102 §2 to §4), up to the keyed sponge's PRF bound for `s-prf` (`docs/elements/catalog.md:665`),
     and the password's entropy for `s-pwd`, which `K60` prices.
4. **The length index**, `n` in the type, set by the generator's `w n` and read
   by the consumer (O8). The XOR also checks the message's length at run time
   against `n`, because the message is plain `Bytes`. O10's index on the
   message's binder is the stronger form, and it fits where the message exists
   before the pad, as a KC31 share does.
5. **No exit.** Outside the module, no def maps a key to `Bytes`. The
   consumer's output leaves through a result record (O6).

## 5. The call

- **Chosen:** Shape B, ruled by the author 2026-10-06 at `records/author-calls.md:704`,
  *"(B) A linear record whose constructors stay in its module, for all three"*,
  with `:675` and `:687`. Shape A forbids nothing, Shape D gives up goal
  condition 4, and Shape C is refused by the ruling. B ships after `enforcement/N53`
  and `enforcement/N54`, since a key any importer can build or open proves
  nothing (`docs/arcs/parts/crypto-primitives-K36.md:246-248`); PRB-113 is built as E242.
  The rule in §4 holds as written for B, and the MAC's classes narrow to
  `s-chacha0` (rule 3) on `records/author-calls.md:697`'s dissolution.
  ⚑ 2026-10-14: this read "no carrier is taken", with B against C put to the
  author as Q1 and B recommended, and `:675` and `:687` both `unreviewed`.
  What blocks the mint is this design's DESIGN audit and nothing of the author's.
  What blocks the build is §6's waits.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The carrier: a linear record with kept constructors (B), waiting on PRB-113, GAP-28 and PRB-112, or a key scoped to a callback (C), waiting on GAP-28 and PRB-112 at the price of continuation style and a nesting that does not lower under E214's brand? | RESOLVED: B, by the author at `records/author-calls.md:704` | ⚑ 2026-10-14: this read NEEDS-AUTHOR, recommended B. Ruled 2026-10-06 with `:675` (sponge) and `:687` (snapshot) as one fork. The form is §4 Shape B on E242's quantity-1 field (O12 to O14); it builds after `enforcement/N53` and `enforcement/N54` |
| 2 | May a Poly1305 one-time key come from a duplex squeeze? | RESOLVED: no, by `records/author-calls.md:697`'s dissolution into `docs/decisions/decision-poly1305-key-generator.md` | ⚑ 2026-10-14: this read NEEDS-AUTHOR at `:697`. No squeeze keys a Poly1305 tag (`:32-36`). The generator set has no `otk-squeeze`, the MAC takes `s-chacha0` alone (§4 rule 3), and a squeeze-class pad generator waits on `key-custody/KC89`'s design (§4 rule 1) |
| 3 | What each generator consumes | RESOLVED | §4 rule 1. The row: *"produced only by a named generator"* (`docs/arcs/crypto-primitives-arc.md:1220`). The input for each comes from `K30`'s token (`docs/arcs/parts/crypto-primitives-K30.md:273`), E215 law 4, and E216's unique edge. §2, settled point 4, shows that linearity without this rule leaves the bytes repeatable |
| 4 | The verifier's key from a received nonce | RESOLVED in rule; the bound is DEFERRED(`K30`, `K47`) | §4 rule 2. FD-102 §3 prices it as `q_v`. The cap is `K30`'s Q3, and the replay window is `K47`'s (`docs/arcs/parts/crypto-primitives-K30.md:288`, `:282`) |
| 5 | The source class in the type | RESOLVED | §4 rule 3. The row's CP-33 ⚑ asks for *"The generator the type names"*, FD-102 places the uniformity condition, and requirement 8 asks each module to state *"which guarantee its index carries"* (`docs/arcs/crypto-primitives-arc.md:162-164`, `:1220`) |
| 6 | The length in the type | RESOLVED | §4 rule 4. The row: *"A pad carries its message's length in its type"*. O8 shows the index refusing a mismatch today. A strict 32-byte MAC site waits on GAP-29 (O9), as E212's strict sites do |
| 7 | The key-and-context index on the key and its tag | DEFERRED(E214) | the record takes E214's key term as a parameter (Q12's form). The tag's index is `K56`'s |
| 8 | Wiping a spent key's bytes | DEFERRED(`key-custody/KC17`) | the wipe belongs to the custody carrier (`lib/capability/secret.chiral:43-45`), and a drawn key enters through it (E215 law 4) |
| 9 | Rewiring the built AEAD | DEFERRED(`K58`), ruled at `records/author-calls.md:714` | `K58` moves `aead-seal` and `aead-open` onto this row's record and `K57`'s typed key and nonce, landing after both (`:714`, option (a)). Its site takes `otk-chacha0` and `otk-chacha0-open`. ⚑ 2026-10-14: this read "build ownership stays with `native-protocol/N1` (row text)"; `K58` and `K55` each deferred the rewiring to the other until `:714` |
| 10 | Requirement 7's position | DEFERRED(`K33`) | the generators sit at the consumer's position, `per parcel` for a seal |

No NEEDS-AUTHOR question remains, so the status is `draft`. ⚑ 2026-10-14: this
read `status: blocked` on Q1, owed a row in [[records/author-calls]]; that row is `:704`, ruled.

**Prior art.** No `FD` row pins a typed one-time key. Grep queries over
`records/findings.md` for `EphemeralPrivateKey`, `single-use key`, `one-time key`
and `move semantics` turned up only FD-102. From memory and unpinned: ring's
`agreement::EphemeralPrivateKey` and x25519-dalek's `EphemeralSecret`, which are
not `Clone` and are consumed by the agreement call. That is Shape B's form in a
language with affine values. libsodium's `crypto_onetimeauth` takes its key as
bytes, which is Shape A. Owed research: pin those two types and what each
library does on the verifier's side. No research row holds this question, and
this run does not open one. The kept constructor's prior art is Haskell 2010's
export list naming a type without its constructors, quoted and unpinned at
`docs/arcs/enforcement-arc.md:608`, owed there. The MAC's one generator is
RFC 8439 §2.6's construction, which §2.8 uses (RFC8439:975-982); the RFC's admission of any
pseudorandom key is read against the tree's one Poly1305 site at
`docs/decisions/decision-poly1305-key-generator.md:110-118`. Queries over
`records/findings.md` for `export list`, `abstract type`, `smart constructor`
and `EphemeralSecret` on 2026-10-14 found no pin for either.

## 6. The mint packet

- **Elements:** one. The carrier, the generator set, the source and length
  indices, and the consumers constrain each other. The source index decides
  which consumer accepts which generator, and the length is set by a generator
  and read by a consumer.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **The one-time key: key material one consumer spends, built only by a named generator that itself spends an unrepeatable input.** Otk is a linear record over a quantity-1 field (E242) whose constructors stay in its module (records/author-calls.md:704), and it carries its source class (ChaCha20's counter-0 block, drawn, derived, password-derived) and its length as erased indices, with E214's key term. ChaCha20's counter-0 block spends K30's token, a draw spends E215's cap, a derivation spends E216's unique edge, and a password answer is K34's; no squeeze generates a key (docs/decisions/decision-poly1305-key-generator.md). The MAC takes the counter-0 class alone, and a pad's length matches its message. The receiver's key from a received nonce is consumed only by the tag check and is bounded by K30's failure cap. No def outside the module maps a key to Bytes, and the Bytes-keyed Poly1305 kernel is kept to the module. The carrier builds after enforcement/N53 and enforcement/N54. | Not built | RFC 8439 §2.5-§2.6 (RFC8439:771-772, :1430-1433); Poly1305's bound per FD-102 (\`SPEC\`) | SH |`
- **Ledger row:**
  `| E<NN> | otk | design | the one-time key: Otk over a source class and a length, generators each spending a token, cap or unique edge, a receiver entry under the failure cap, the MAC and pad consumers, the kept kernel, and the no-exit census | E214, E215, E216, E242, K30, K58 | SH |`
  ⚑ 2026-10-14: both rows read the generator set with a conditional squeeze and the carrier waiting on the author's call; the ledger row named no kept kernel.
- **The gate**, one phase, each check with the mutant it convicts:
  1. **reuse:** a key spent twice fails to load (O3). Mutant: the `kb` field
     and the consumer's binder both at ω (O11).
  2. **drop:** a key left unspent fails to load (O3). Mutant: an exported
     `otk-drop`.
  3. **caller copy:** a key held at ω by a caller's parameter or `let` and spent
     twice fails to load (O13, O14). Mutant: the `kb` field at ω, under which
     O11's copy runs. ⚑ 2026-10-14: this check waited on PRB-113, and its
     mutant was Shape C's; E242 built the refusal and `:704` refused C.
  4. **length:** a 16-byte key at the 32-byte MAC, and a pad at another length
     than its message, both fail (O8). Mutant: the consumer's length made a
     fresh variable.
  5. **source:** a key of each class but `s-chacha0` at the MAC fails to load,
     one fixture per class. Mutant: the MAC made generic in `Src`. ⚑ 2026-10-14:
     this checked an `s-pwd` key alone, when the MAC took `s-drawn` and `s-prf`.
  6. **input:** `otk-chacha0` handed raw nonce bytes fails to load. Mutant:
     the generator taking `Bytes` for its nonce.
  7. **forgery:** a module that builds `otk` by its constructor, or calls the
     `Bytes`-keyed kernel, fails to load, whether it imports the module or sits
     later in the blob. Waits on `enforcement/N53` and `enforcement/N54`.
     Mutants: the constructor exported; the kernel exported (O1).
  8. **census:** no def outside the module has a key in its domain and `Bytes`
     in its codomain. Mutant: O7's leaking callback written in a fixture.
  9. **vectors:** §2.8.2's one-time key, from its key and nonce
     (RFC8439:1295-1305) through `otk-chacha0`, spent by the MAC over its
     Poly1305 input (RFC8439:1351), reproduces its tag (RFC8439:1366-1367) byte
     for byte. Mutant: counter 1 in place of 0 in `otk-chacha0`. ⚑ 2026-10-14:
     this read §2.6.2's key vector (RFC8439:1034) and §2.5.2's tag (G3,
     `tools/test/crypto.sh:43`) through the carrier. §2.5.2's key is no
     counter-0 block, so no generator makes it, and a key alone has no exit
     (rule 5). G3 stays the kernel's vector, `K56`'s.
- **What blocks the mint:** this design's DESIGN audit. No author call is open
  on it. ⚑ 2026-10-14: this list opened with Q1.
- **What blocks the build:** `enforcement/N53`, `designed`, its call
  `records/author-calls.md:732` ruled (C) 2026-10-14; `enforcement/N54`, `open`
  with no design, and its open question (2), a kept def, for the kernel;
  E243 (GAP-29) for the MAC's strict site at `(Otk s-chacha0 32)`; `K30`'s token
  (blocked on its Q2 and Q3) for `otk-chacha0`; E214 for the key term; E215
  and `key-custody/KC17` (GAP-31) for `otk-draw`; E216 for `otk-derive`; `K34`
  for `otk-pwd`. Built already: E242 (`checker-core/CK31`, PRB-113) and E208, the
  gate's floor (`records/author-calls.md:546`). One element builds once all land.
- **Size:** M, `unmeasured`. One `lib/crypto/` module of about 80 to 110 lines:
  the record and its inner record, `Src`, four generators, the receiver entry and two consumers. O8's
  head was 6 lines for one generator and one consumer. About 10 lines change in
  `lib/crypto/poly1305.chiral` where `K58` rewires it. The gate is a native judge
  of about 150 lines with eleven fixtures of about 20 lines each, sized by E214's
  gate (`docs/arcs/parts/crypto-primitives-K36.md` §6).
- **Rows this run would add, and did not:**
  - a GAP-29 note: a def whose own domain names a concrete index, with a body
    that calls only generic defs, lowers when passed as a callback argument and
    fails when called directly (O9);
  - a bank for single-use key material, or a section in [[banks/capability]];
  - a research row pinning the affine key types in ring and x25519-dalek;
  - on `enforcement/N54`'s row, this row as a consumer of its question (2), the
    kept def, and the reach a vector fixture needs into a kept kernel: phase 31's
    G3 (`tools/test/crypto.sh:43`) and `K56`'s gate call `poly1305-mac` from outside its module.
  ⚑ 2026-10-14: a third item read "Q1's row in [[records/author-calls]]"; that row is `:704`.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K18` (E215), `K30`, `K34`,
  `K35` (E216), `K36` (E214), `K56`, `K58`, `K59`, `K60`, `K62`;
  [[arcs/key-custody-arc]] `KC17`, `KC31`; [[records/findings]] FD-102.
