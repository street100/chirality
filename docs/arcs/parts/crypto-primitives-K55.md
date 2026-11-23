---
row: crypto-primitives/K55
arc: crypto-primitives
title: the one-time key: key material a single use consumes. Poly1305's 32-byte `(r, s)` and a pad each hold their guarantee only while used once: RFC8439:771-772 *"The pair (r,s) should be unique, and MUST be unpredictable for each invocation"*, and RFC8439:1430-1433 states what a repeat loses, the XOR of two plaintexts. Today `poly1305-mac` takes its key as `Bytes` from any caller (`lib/crypto/poly1305.chiral:3-9`, `:183`), so a second call under one key constructs. The row makes the key unrepeatable by type, as `K30` makes a nonce unrepeatable: a linear datum of fixed length, produced only by a named generator (the ChaCha20 counter-0 block at `lib/crypto/poly1305.chiral:209-210`, a duplex squeeze, or `K18`'s source), and consumed by one MAC call or one XOR. A pad carries its message's length in its type. **No separate pad row is owed.** The XOR is `native-protocol/N6`'s word op and has no secret-dependent branch or index, so a pad's whole guarantee is this key's, and no row of this arc seals with a pad today; a consumer that does takes this carrier. Requirement 4 through `K18`'s source, requirement 8 through `K36`'s index. Build ownership is unchanged: the generator in the built AEAD is `N1`'s ⚑ **WIDENED 2026-10-04, CP-33.** `key-custody/KC31`'s masks are pads: storage keeps `mask_i = share_i ⊕ o_i` (`.planning/KEY-STALL-CONTENTS.md:77`), so the factor answer `o_i` is this row's key, at the share's length and used once, which B9's reseal under a fresh challenge supplies (`:79`). B7's *"a mask alone is uniformly random"* holds only while `o_i` is uniform. A device factor at full length gives that; a password factor's `o_i` is `K34`'s derivation and carries the password's entropy, so its mask beside `r` and the check value is an offline test, `K60`. The generator the type names for a factor answer is `K34` for a password and `K18`'s source or a device key's derivation for the rest
kind: law
origin: new
req: 4, 8
status: draft
needs-author: []
updated: 2026-11-22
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
| Poly1305 takes its key as `Bytes` under a stated contract and does not type it | `lib/crypto/poly1305.chiral:3-9`, `poly1305-mac` at `:183-185` | IMPLEMENTED, gated by phase 31 (`tools/test/run-tests.sh:367`; vector G3 at `tools/test/crypto.sh:43`, `:356`) | `aead-seal` `:217`, `aead-open` `:245`, the gate |
| the ChaCha20 counter-0 block as the one-time key, a pure function of `(key, nonce)` | `pl-otk`, `lib/crypto/poly1305.chiral:209-210` | IMPLEMENTED | seal and open, each computing it again from the nonce they are handed |
| the nonce the generator reads comes from the caller | `aead-seal`, `lib/crypto/poly1305.chiral:217-224` | IMPLEMENTED; `K30`'s Shape A | nothing enforces it |
| the RFC's carrier for the key: *"one constructor at the zeroth block, no path from arbitrary bytes"* | `docs/translations/aead-chacha20-poly1305.md:110`, refusal at `:147` | DESIGNED (translation `current`, `:5`) | nothing built |
| a bare `porttype` is linear and opaque | `lib/surface/parse.chiral:682-684`, the indexed form at `:698-707`; `lib/capability/secret.chiral:21` | IMPLEMENTED | every port |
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
| GAP-29 | a def whose signature names a concrete index does not lower (`records/lenses/gaps.md:397-410`) | a consumer fixed at 32 bytes does not run. ⚑ 2026-10-14: `lowering-and-emit/LE34`, `specced` as E243 and being built (`docs/arcs/lowering-and-emit-arc.md:310`), whose rows include two concrete indices on one type (`docs/elements/specs/E243-lowering-at-concrete-type-index-SPEC.md:302`). ⚑ 2026-11-22, CP-85: E243's steps 1 and 2 are committed (`aff047bc`, `e81a2950`) and its SPEC is `audited`; O9's strict consumer runs across a module boundary on the released binary, so the wait is E243's gate landing (§8, point 5) |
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

Probes are numbered `O1` to `O17`, because ledger-lint check B reads a `P` numbered 6 or 7 as an old-scheme citation. Each probe is a program that imports `crypto/poly1305`, run with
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
   GAP-29 does not state: the same def lowers when it is passed as an argument. ⚑ 2026-10-14, DESIGN audit: on the promoted binary, which carries E243's steps 1 and 2 (`e81a295`), a MAC naming `(Otk s-chacha0 32)` called directly runs, and a 16-byte key at it is refused (§7, O23, O24). O9 predates them.
4. **The generator's output is a pure function of its input.** `pl-otk` is
   `chacha-block key nonce 0` (`lib/crypto/poly1305.chiral:210`). Two keys built
   from one `(key, nonce)` are two linear values that hold the same bytes. So
   linearity alone gives one use per value, and one use per byte string needs the
   input to be used once too. ⚑ 2026-11-22, CP-85: the input is the triple of session key, nonce and counter 0. `K30`'s token makes the nonce unrepeatable at the seal, and `chacha-block` and `chacha-xor` (`lib/crypto/chacha.chiral:150-155`, `:195-197`) still compute the same block for any holder of the session key and the nonce. One use per byte string holds only while that key reaches counter 0 through `otk-chacha0` and `otk-chacha0-open` alone (§8, point 7).

## 3. The delta

What is missing once §2 is subtracted:

1. **A carrier.** The tree has no type for a one-time key. O3, O13 and O14 show the checker supplies the reuse, drop and copy refusals, and
   O1, O5 and O7 show that no form is sound until GAP-28 and PRB-112 close and the Bytes-keyed kernel is kept to the key's module.
   ⚑ 2026-10-14: this read that the candidate carriers differ on whether PRB-113 is waited on; E242 fixed PRB-113 and `records/author-calls.md:704` ruled the carrier.
2. **The generator rule.** Each generator must consume an input that is itself
   unrepeatable:
   - ChaCha20's counter-0 block takes `K30`'s token, not a nonce named by the
     caller;
   - a draw takes E215's cap; ⚑ 2026-11-22, CP-85: the caller's draw spends the cap and the generator takes the draw's result in custody's carrier, since E215's law 2 keeps the cap out of every crypto module (§8, point 8);
   - a derivation takes E216's unique context. ⚑ 2026-10-14: a fourth bullet read "a squeeze, if `records/author-calls.md:697` admits one, advances a linear duplex state"; `:697` dissolved with no squeeze (`docs/decisions/decision-poly1305-key-generator.md:32-36`).

   Without this rule the type makes values linear and leaves the bytes
   repeatable (§2, settled point 4). That is the RFC's repeat at
   RFC8439:1430-1433.
3. **The verifier's side.** `aead-open` computes the same key again from a
   received nonce (`lib/crypto/poly1305.chiral:253`). Each failed verification
   is one more use of the same `r`. FD-102 counts these as `q_v` in the bound
   `q_v(ℓ+1)/2^103` (`records/findings.md:3760`, §3). DGGP's correction to
   Procter turns on the same point: an encryption and a decryption are allowed
   under one nonce (CCPOLYMU:1865-1866). So the receiver's generator is a second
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
  `(1 k (Otk s n))` and returns its output inside a result record (O6). ⚑ 2026-10-14: the form read `(otk (kb Bytes))`, which copies under E242 (O11), and kept no kernel, which leaves O1 open. ⚑ 2026-10-14, DESIGN audit: the kernel is kept by a kept def if `enforcement/N54`'s question (2) gives one, and otherwise by typing its key at `Kb`, whose constructor N54's core control keeps, with `pl-otk` returning a `Kb`; either closes O1, and the SPEC picks by N54's answer (§7). ⚑ 2026-11-22, CP-85: the `Kb` route keeps the kernel only with the record, its four generators and the kernel in one module, since the kernel cases a `Kb` only where its constructor lives; "either closes O1" read past that. The record sits in `crypto/otk`, and the kernel is kept to named importers, by `enforcement/N91` on `crypto/poly1305` or by N54's question (2) with that reach (§8, point 4).
- **Costs:** waits on PRB-112's import scope, `enforcement/N53`, and on GAP-28's
  export control, `enforcement/N54`, including its open question (2), a kept def. These are the
  pieces `records/author-calls.md:704` names with `:675` and `:687`, and the third, PRB-113, is built as E242. Direct style at every call site, each key a `case`
  scrutinee or a direct argument (O14, O15). A strict
  32-byte consumer also waits on GAP-29 (O9), E243. ⚑ 2026-10-14: this listed PRB-113's `linear-ty` call as a third wait. ⚑ 2026-10-14, DESIGN audit: every generator's codomain names a concrete class too, and both lower on the promoted binary (O21, O23), so the wait is E243's gate landing.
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
   - `otk-chacha0`: `K30`'s token for the key's nonce; ⚑ 2026-11-22, CP-85: and a session key that reaches ChaCha20's counter 0 through this generator and `otk-chacha0-open` alone, which no row holds today and `K58` with `K57` owe (§8, point 7);
   - `otk-draw`: E215's cap, the secret draw going into custody's carrier
     (E215 law 4); ⚑ 2026-11-22, CP-85: the generator spends no cap. The caller's draw spends E215's cap and the generator takes the result in custody's linear carrier, as law 2's "arrives as an argument or through custody" admits, and that carrier owes a closure free of ports (`key-custody/KC17`, GAP-31; §8, point 8);
   - `otk-derive`: E216's `derive-key`, under its unique label and context;
   - `otk-pwd`: `K34`'s derivation, for a password factor answer (the CP-33 ⚑);
   - no squeeze generator. A generator joins this set only by naming its unrepeatable input and its `Src` class, and the MAC's domain does not move when one joins (rule 3). ⚑ 2026-10-14: this line read "`otk-squeeze`: present only if `records/author-calls.md:697` rules (b)". `:697` dissolved: no squeeze keys a Poly1305 tag (`docs/decisions/decision-poly1305-key-generator.md:32-36`). The one pad consumer a squeeze could feed is `records/author-calls.md:639`'s masked window, `key-custody/KC89`, `open` and awaiting `records/author-calls.md:662` (`docs/arcs/crypto-primitives-arc.md:905-907`); whether its mask is this row's pad or the duplex's own keystream is KC89's design, and a squeeze generator joins here if that design takes the pad.
2. **The receiver's entry.** `otk-chacha0-open` takes a received nonce, the MAC input and the received tag, and returns the verdict; the key it makes is spent inside it by the MAC and the compare, and no key leaves it. ⚑ 2026-10-14, DESIGN audit: this read "yields
   a key that only the tag check consumes". A yielded key is `(Otk s-chacha0 32)`, which the MAC takes, so a caller could tag a chosen message under a nonce it names, O1's repeat; the type did not hold the rule (§7). It is the one entry that takes
   bytes a caller names. Its uses are bounded by `K30`'s failure cap (`K30`
   Q3) and by `K47`'s replay window, which FD-102's `q_v` term prices.
3. **The source index.** `Src` has four classes: `s-chacha0` (`otk-chacha0` and `otk-chacha0-open`), `s-drawn` (E215),
   `s-prf` (E216's derivation), and `s-pwd` (`K34`).
   - The MAC takes `s-chacha0` alone. ⚑ 2026-10-14: this read "takes `s-drawn` or `s-prf` and refuses `s-pwd`", with ChaCha20, a derivation and a squeeze in `s-prf`. Poly1305 has one site, inside `K58`'s AEAD, under both survivors of `records/author-calls.md:696`, and RFC 8439 §2.8 fixes its key as the counter-0 block (`docs/decisions/decision-poly1305-key-generator.md:44-45`, `:57-64`). A drawn or derived key at the MAC has no consumer, and in a shared class the wrong key at the pair's site type-checks (`:90`).
   - The pad XOR takes all four.
   - Each consumer states its tier beside its guarantee line (E214's Q5, which names the refusal and no tier): uniform for
     `s-drawn`, uniform up to ChaCha20's PRF advantage for `s-chacha0` (FD-102 §2 to §4), up to the keyed sponge's PRF bound for `s-prf` (`docs/elements/catalog.md:665`),
     and the password's entropy for `s-pwd`, which `K60` prices.
4. **The length index**, `n` in the type, set by the generator's `w n` and read
   by the consumer (O8). The XOR also checks the message's length at run time
   against `n`, because the message is plain `Bytes`. O10's index on the
   message's binder is the stronger form, and it fits where the message exists
   before the pad, as a KC31 share does. ⚑ 2026-11-22, CP-85: `n` is erased at the consumer and a body that reads it is refused, so the XOR compares the message's byte length with the key's, and each generator refuses bytes whose length differs from its `w n`, which makes the key's byte length `n` by construction (§8, point 3).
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
  What blocks the build is §6's waits. ⚑ 2026-10-14, DESIGN audit: two calls under rule 3 stay open to the author, and neither holds the mint (§7). The MAC's one class rests on `records/author-calls.md:696`, `unreviewed`, only where it excludes a bare Poly1305 site to come; the tree's one caller and `K58`'s RFC 8439 §2.8 key stand without it (`docs/decisions/decision-poly1305-key-generator.md:57-64`). The absent squeeze rests on `:697`'s dissolution, `settled` with the author's veto pending (`docs/decisions/decision-poly1305-key-generator.md:11-14`). A ruling at `:696` that admits a bare site, or a veto at `:697`, reopens rule 3 and §6 check 5 by `revisit`; the carrier, the generators and the indices stand. ⚑ 2026-11-22, CP-85: `:696` was ruled (a) on 2026-10-14, the site table fixed in every profile and the pair at `K58`'s site alone, so the MAC's one class holds and this FLAG closes; `:697`'s veto is the one item left under rule 3 (§8, point 1).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The carrier: a linear record with kept constructors (B), waiting on PRB-113, GAP-28 and PRB-112, or a key scoped to a callback (C), waiting on GAP-28 and PRB-112 at the price of continuation style and a nesting that does not lower under E214's brand? | RESOLVED: B, by the author at `records/author-calls.md:704` | ⚑ 2026-10-14: this read NEEDS-AUTHOR, recommended B. Ruled 2026-10-06 with `:675` (sponge) and `:687` (snapshot) as one fork. The form is §4 Shape B on E242's quantity-1 field (O12 to O14); it builds after `enforcement/N53` and `enforcement/N54` |
| 2 | May a Poly1305 one-time key come from a duplex squeeze? | RESOLVED: no, by `records/author-calls.md:697`'s dissolution into `docs/decisions/decision-poly1305-key-generator.md` | ⚑ 2026-10-14: this read NEEDS-AUTHOR at `:697`. No squeeze keys a Poly1305 tag (`:32-36`). The generator set has no `otk-squeeze`, the MAC takes `s-chacha0` alone (§4 rule 3), and a squeeze-class pad generator waits on `key-custody/KC89`'s design (§4 rule 1) |
| 3 | What each generator consumes | RESOLVED | §4 rule 1. The row: *"produced only by a named generator"* (`docs/arcs/crypto-primitives-arc.md:1220`). The input for each comes from `K30`'s token (`docs/arcs/parts/crypto-primitives-K30.md:273`), E215 law 4, and E216's unique edge. §2, settled point 4, shows that linearity without this rule leaves the bytes repeatable |
| 4 | The verifier's key from a received nonce | RESOLVED in rule; the bound is DEFERRED(`K30`, `K47`) | §4 rule 2. FD-102 §3 prices it as `q_v`. The cap is `K30`'s Q3, and the replay window is `K47`'s (`docs/arcs/parts/crypto-primitives-K30.md:288`, `:292`) |
| 5 | The source class in the type | RESOLVED | §4 rule 3. The row's CP-33 ⚑ asks for *"The generator the type names"*, FD-102 places the uniformity condition, and requirement 8 asks each module to state *"which guarantee its index carries"* (`docs/arcs/crypto-primitives-arc.md:174`, `:1220`) |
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
and `EphemeralSecret` on 2026-10-14 found no pin for either; the one `smart constructor` hit, FD-41's at `records/findings.md:671`, is a CSS library's and pins neither.

## 6. The mint packet

- **Elements:** one. The carrier, the generator set, the source and length
  indices, and the consumers constrain each other. The source index decides
  which consumer accepts which generator, and the length is set by a generator
  and read by a consumer.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **The one-time key: key material one consumer spends, built only by a named generator that itself spends an unrepeatable input.** Otk is a linear record over a quantity-1 field (E242) whose constructors stay in its module (records/author-calls.md:704), and it carries its source class (ChaCha20's counter-0 block, drawn, derived, password-derived) and its length as erased indices, with E214's key term. ChaCha20's counter-0 block spends K30's token, a draw spends E215's cap, a derivation spends E216's unique edge, and a password answer is K34's; no squeeze generates a key (docs/decisions/decision-poly1305-key-generator.md). The MAC takes the counter-0 class alone, and a pad's length matches its message. The receiver's entry takes a received nonce, the MAC input and the received tag and returns the verdict, its key spent inside it, and is bounded by K30's failure cap. No def outside the module maps a key to Bytes, and the Bytes-keyed Poly1305 kernel is reachable only through the record. The carrier builds after enforcement/N53 and enforcement/N54. | Not built | RFC 8439 §2.5, §2.6 and §4 (RFC8439:771-772, :975-982, :1430-1433); Poly1305's bound per FD-102 (\`SPEC\`) | SH |`
- **Ledger row:**
  `| E<NN> | otk | design | the one-time key: Otk over a source class and a length, generators each spending a token, cap or unique edge, a receiver entry returning a verdict under the failure cap, the MAC and pad consumers, the kept kernel, and the no-exit census | E214, E215, E216, E242, E243, N53, N54, K30, K34, K57 | SH |`
  ⚑ 2026-10-14: both rows read the generator set with a conditional squeeze and the carrier waiting on the author's call; the ledger row named no kept kernel. ⚑ 2026-10-14, DESIGN audit: the receiver's entry returned a key, the reference cited §2.5 and §2.6 for a §4 line, and the ledger's dependencies named `K58`, which lands after this row (`records/author-calls.md:714`), and left out the waits below.
- **The gate**, one phase and one native judge on E208's floor, every gate being chirality (`records/author-calls.md:546`). The front end builds and never judges: it compiles each fixture under `tools/test/samples/e<NN>/` and each module mutant, a fixture set over a scratch `lib/` with one edit to the record's module, and hands the judge `<key> <path>` lines on stdin. The judge is a raw entry module (`records/author-calls.md:698`), entry `gate-otk-main`, importing `evidence/gate-judge` and `evidence/expect` and never the record's module, with no `extern` and no `porttype`. Each fixture compiles as a child through `gj-run` under a written `Deadline`, the compiler's exit and stderr its own (`prog/gate-linear-record.chiral:19-21`, `:76-80`). A refusal row is `ex-has` on its needle in that stderr (`:105`), an accept row is the child's exit, and each mutant has its source asserted to differ from the base and its whole red set pinned (`prog/gate-shamir.chiral:48-49`). The module ends in `gj-tally` (`prog/gate-linear-record.chiral:253`). Each needle below is the measured message (O3, O13 to O24). The rows, with the mutant each convicts:
  1. **linearity**, rows L1 to L5. L1, a def taking `(w k Otk)` that spends
     `k` twice: `function parameter of a linear type at quantity omega` (O13).
     L2 and L3, a generator's key let-bound and spent twice, or left unspent:
     `let binds a linear value at quantity omega` (O14, O15). L4, a key held in
     a `List`: `linear field hd` (O18). L5, a key's inner record captured by a
     closure called twice: `field binder usage mismatch` (O19). Mutant M-W, the
     `kb` field at ω, under which a record key copies (O11): red set L1 to L5.
     A1, the MAC over one generator's key, exits 16 (O12, O21), and each mutant's red set is
     pinned with it. ⚑ 2026-10-14: checks 1 to 3 read reuse, drop
     and caller copy, the first two at a `(1 k Otk)` binder, which refuses a
     second use and a drop whatever the record is (O3), so no module mutant
     turned them red; check 2's mutant, an exported `otk-drop`, left its
     fixture refused. That mutant is check 8's.
  2. **length**, rows N1 to N3. N1, a 16-byte key at the MAC: `type mismatch`
     (O24). N2, a pad at a consumer of another index: `type mismatch` (O17).
     N3, a pad XOR over a message of another length: the XOR's refusal, the
     fixture's exit naming it, a run-time check (§4 rule 4). Mutants: M-N, the
     MAC's length a fresh `(0 n I64)`, red N1; M-P, the XOR's run-time length
     check dropped, red N3.
  3. **source**, rows S1 to S3, an `s-drawn`, an `s-prf` and an `s-pwd` key at
     the MAC: `type mismatch` (O22). Mutant M-S, the MAC generic in `Src`, red
     S1 to S3. ⚑ 2026-10-14: this checked an `s-pwd` key alone, when the MAC
     took `s-drawn` and `s-prf`.
  4. **input**, row I1, `otk-chacha0` handed raw nonce bytes: `type mismatch`.
     Mutant M-I, the generator taking `Bytes` for its nonce, red I1. Waits on
     `K30`'s token.
  5. **forgery**, rows F1 to F3, a fixture that builds `otk` or `kbytes` by its
     constructor (F1), cases a key open (F2), or calls the `Bytes`-keyed kernel
     (F3), each written once importing the record's module and once sitting
     later in the blob without the import: refused on N53's and N54's needles,
     measured at their builds. Mutants: M-C, the constructors exported, red F1
     and F2; M-K, the kernel exported, red F3 (O1). Waits on `enforcement/N53`
     and `enforcement/N54`.
  6. **census**, row C1: every def the record's module exports that takes a key
     is a named consumer, and no export's codomain carries a key's bytes. Its
     carrier is the SPEC's, a source scan or a signature walk, as E214's Q10
     leaves its own (`docs/arcs/parts/crypto-primitives-K36.md` §5). Mutants:
     M-B, an exported `otk-bytes` from a key to `Bytes`; M-D, an exported
     `otk-drop` from a key to `Unit`; each red C1.
  7. **receiver**, row R1: `otk-chacha0-open`'s codomain carries no key (§4
     rule 2), read by C1's carrier. Mutant M-R, the entry returning its key
     beside the verdict, red R1.
  8. **vectors**, rows V0 to V2, on RFC 8439 §2.8.2. V0, the fixture's key,
     nonce, MAC input and tag equal the pin lines: the key RFC8439:1276-1278,
     the nonce the fixed-common part and the IV at RFC8439:1280-1284, the MAC
     input RFC8439:1351-1361, the tag RFC8439:1366-1367. V1,
     `otk-chacha0-open` over them returns the match. V2, the same with the
     tag's last byte changed returns the mismatch. The tag compare reads all
     16 bytes (`lib/crypto/poly1305.chiral:232-239`), so V1's match is the
     tag reproduced byte for byte. Mutant M-1, counter 1 in place of 0 in the
     block call both entries share, red V1. M-2, the generator's slice read at bytes 32 to 63, red V1 (measured red at §2.8.2's tag, `docs/arcs/parts/crypto-primitives-K56.md:443`, §7 p14). The pin rows read through `K24`'s
     `pin-open` and pin reader under `pv-fixed`, as E205's do
     (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:135`), so V0 to
     V2 wait on `crypto-primitives/K24`, `blocked` on
     `records/author-calls.md:734`. ⚑ 2026-11-22, CP-85: `K24` is `E248`, SPEC `audited`, and `:734` dissolved on 2026-10-14 into `docs/decisions/decision-instrument-word-width.md`, so V0 to V2 wait on `E248`'s build (§8, point 2). ⚑ 2026-10-14: this read §2.6.2's key
     vector (RFC8439:1034) and §2.5.2's tag (G3, `tools/test/crypto.sh:43`)
     through the carrier. §2.5.2's key is no counter-0 block, so no generator
     makes it, and a key alone has no exit (rule 5). G3 stays the kernel's
     vector, `K56`'s. ⚑ 2026-10-14, DESIGN audit: this ran the vector through
     `otk-chacha0`, which takes `K30`'s token and refuses the RFC's nonce bytes
     (row I1), cited the key and nonce at RFC8439:1295-1305, which is the
     block function's state and output, and named no wait on `K24`. A
     seal-side vector needs a token whose value is the RFC's nonce, and `K30`'s
     site table holds no row for this AEAD (`docs/arcs/parts/crypto-primitives-K30.md:262-269`).
- **What blocks the mint:** this design's DESIGN audit. No author call is open
  on it. ⚑ 2026-10-14: this list opened with Q1.
- **What blocks the build:** `enforcement/N53`, `designed`, its call
  `records/author-calls.md:732` ruled (C) 2026-10-14; `enforcement/N54`, `open`
  with no design, and its open question (2), a kept def, which picks how the
  kernel is kept (§4 Shape B);
  E243 (GAP-29) for each generator's codomain and the MAC's strict site at `(Otk s-chacha0 32)`, which lower on the promoted binary (O21, O23) before E243's gate lands; `K30`'s token
  (blocked on its Q2 and Q3) for `otk-chacha0`; `K57`, whose block entry takes
  `ChaKey` and `ChaNonce` and refuses `Bytes`
  (`docs/arcs/parts/crypto-primitives-K57.md:240-247`), for the session key
  both ChaCha20 entries read; E214 for the key term; E215
  and `key-custody/KC17` (GAP-31) for `otk-draw`; E216 for `otk-derive`; `K34`
  for `otk-pwd`; `K24`'s pin reader for the vector rows V0 to V2. Built already: E242 (`checker-core/CK31`, PRB-113) and E208, the
  gate's floor (`records/author-calls.md:546`). One element builds once all land. ⚑ 2026-11-22, CP-85: `K57` is `E253`, SPEC `blocked` on its R1; `K24` is `E248`, SPEC `audited`; `E331` (`N53`) is `audited` and unbuilt. The build adds `enforcement/N91` for the kept kernel's named reach, and the session key's counter-0 confinement, held by no row and owed by `K58` with `K57` (§8, points 2, 4 and 7). ⚑ 2026-11-22, CP-94, CP-98: `E253`'s SPEC is `audited` and holds the confinement (entries at `[1, 2^32)`, `cha-block0`, the importer list at its step 4); `K58` part 5 removes `pl-otk` before that step.
- **Size:** M, `unmeasured`. One `lib/crypto/` module of about 80 to 110 lines:
  the record and its inner record, `Src`, four generators, the receiver entry and two consumers. O8's
  head was 6 lines for one generator and one consumer. About 10 lines change in
  `lib/crypto/poly1305.chiral` where `K58` rewires it. The gate is a native judge
  of about 250 lines over about 20 fixtures of about 15 lines each and twelve
  mutants, sized by E242's judge, 253 lines over 13 fixture files and five
  mutant compilers (`prog/gate-linear-record.chiral:23-26`). ⚑ 2026-10-14, DESIGN audit: this read 150 lines and eleven fixtures, sized by E214's gate. ⚑ 2026-10-14: the mutants were eleven until M-2 joined check 8 (`docs/arcs/parts/crypto-primitives-K56.md:509`).
- **Rows this run would add, and did not:**
  - a GAP-29 note: a def whose own domain names a concrete index, with a body
    that calls only generic defs, lowers when passed as a callback argument and
    fails when called directly (O9);
  - a bank for single-use key material, or a section in [[banks/capability]];
  - a research row pinning the affine key types in ring and x25519-dalek;
  - on `enforcement/N54`'s row, this row as a consumer of its question (2), the
    kept def, and the reach a vector fixture needs into a kept kernel: phase 31's
    G3 (`tools/test/crypto.sh:43`) and `K56`'s gate call `poly1305-mac` from outside its module. ⚑ 2026-11-22, CP-85: `K56` is `E254`, SPEC `audited`, and its fixture calls `poly1305-mac`, `f-mul`, `f-final` and `f5` from outside (`docs/elements/specs/E254-poly1305-held-requirement-3-by-SPEC.md:51`); G3 calls the kernel at `tools/test/crypto.sh:212`. The kept kernel's named importers are `crypto/otk`, G3 and `E254`'s judge, and the row the reach needs is `enforcement/N91` (§8, points 4 and 9).
  ⚑ 2026-10-14: a third item read "Q1's row in [[records/author-calls]]"; that row is `:704`.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K18` (E215), `K30`, `K34`,
  `K35` (E216), `K36` (E214), `K56`, `K58`, `K59`, `K60`, `K62`;
  [[arcs/key-custody-arc]] `KC17`, `KC31`; [[records/findings]] FD-102.

## 7. Design audit, 2026-10-14

`pipeline-audit` at DESIGN level, at `15e6c8b` for the artifact and `57bdd84`
for the tree. **Verdict: PASS.** No blocking FLAG. The status stays `draft`;
the roster row reads `designed` (`docs/arcs/crypto-primitives-arc.md:1220`),
and the mint is the orchestrator's.

**What holds.**
- *Citations.* Every §2 row was opened. The moved lines are FIXes below.
- *Phantom.* No bank row and no element types a one-time key. Outside its own
  module, the tree calls `poly1305-mac` and `pl-otk` from phase 31's shell
  fixture alone (`tools/test/crypto.sh`), so the delta stands. ⚑ 2026-11-22, CP-85: `E254`'s audited gate is a second caller from outside (§8, point 9).
- *Shapes.* A, B, C and D differ in where single use is held. B is ruled at
  `records/author-calls.md:704`.
- *Decisions.* Q1 cites a ruled row and Q2 a settled decision. Q3, Q5 and Q6
  derive from the roster row, FD-102 and requirement 8. Each deferral names a
  minted element (E214) or a roster row (`K30`, `K47`, `key-custody/KC17`,
  `K58`, `K33`), which the design stage admits.
- *Packet.* `UNASSIGNED` matches an arc with no block. Every `E#` the rows name
  is minted: E214 to E216 `design`, E242 `built`, E243 `design`
  (`docs/elements/ledger.md:485-487`, `:495-496`).

**The carrier, re-run.** Scratch compiles with `bin/chirality run` and a
`compile-main`, on the promoted binary (`e81a295`), deleted after:

| # | form | result |
|---|---|---|
| O11 | `Otk` over one `Bytes` field at ω; a def taking `(w k Otk)` spends `k` twice | runs, exit 32 |
| O12 | the quantity-1 form, `(otk (1 kb Kb))`; `mac1` cases both records and tags once | runs, exit 16 |
| O13 | O11's def over the quantity-1 form | `load: function parameter of a linear type at quantity omega` |
| O14 | a key let-bound and spent twice | `load: let binds a linear value at quantity omega` |
| O18 | a key held in a `List` and spent once per copy of the list | `load: linear field hd` |
| O19 | a key's inner record captured by a closure called twice | `load: field binder usage mismatch` |
| O20 | a closure calling the generator once per call, called twice | runs, exit 32: two keys from one `(key, nonce)`, §2 settled point 4 |
| O21 | `(Otk s-chacha0 n)` over `Src`, a generator taking `(w n I64)`, the MAC generic in `(0 n I64)` | runs, exit 16 |
| O22 | an `s-drawn` key at O21's MAC | `load: type mismatch` |
| O23 | the MAC at `(Otk s-chacha0 32)`, called directly | runs, exit 16 |
| O24 | a 16-byte key at O23's MAC | `load: type mismatch` |

O11 and O13 reproduce, so the shape's soundness holds: the quantity-1 field
makes the record linear, and a field at ω leaves it copyable. O18 and O19 close
two routes the revisit did not probe, a container and a closure. O20 is the
generator rule's reason. O21 and O22 are the first probes of the source index.
O23 lifts O9's lowering limit at the strict site on the promoted binary.

**`:696` tested: only the MAC's class rests on it.** The MAC takes `s-chacha0`
on three grounds: the tree's one Poly1305 caller is the AEAD; `K58` is RFC 8439
§2.8, whose key is the counter-0 block, held by rulings and its translation
(`docs/decisions/decision-poly1305-key-generator.md:57-64`); and a shared class
lets the wrong key type-check at the pair's site (`:90`). `:696`'s derivation
adds one thing, that no bare Poly1305 site is to come (`:44-45`). The carrier,
the generator set, both indices and the packet's split stand under any ruling
there. A ruling that admits a bare site widens rule 3 and check 5 by `revisit`.
The FLAG is recorded in §5 and holds no mint.

**`:697` tested: settled, the veto open.** The absent squeeze rests on grounds
2 and 3 of the dissolution, each of which suffices without `:696`
(`docs/decisions/decision-poly1305-key-generator.md:49-51`). A veto adds a
generator under rule 1's joining clause and leaves the MAC's domain where it is.

**N54 tested: the mint needs N54 rostered, and only the build needs its
answer.** The guarantee is that no caller reaches the `Bytes`-keyed kernel.
Question (2), a kept def, is one way to hold it. The other is the kernel's key
typed at `Kb`, with `pl-otk` returning one: N54's core control keeps `Kb`'s
constructor, and no caller outside the module holds a `Kb`. Either closes O1. ⚑ 2026-11-22, CP-85: the second holds only with the record in the kernel's module (§8, point 4).
The catalog row now names the guarantee, and §4 Shape B names both ways.

**The split of waits holds, with three added.** The mint waits on this audit
alone. The build adds `K57`, whose block entry refuses `Bytes`
(`docs/arcs/parts/crypto-primitives-K57.md:240-247`), and `K24`, for the
vector rows. E243 now covers every generator's codomain and is a wait on its
gate, since O21 and O23 lower today.

**The receiver's entry, fixed.** Rule 2 said the receiver's key is consumed
only by the tag check, and the type put it in `s-chacha0`, which the MAC takes.
A caller holding `otk-chacha0-open` could tag a chosen message under a nonce it
names, which is O1's repeat. The entry now returns the verdict and spends its
key inside, which holds the rule with no new class, and §6 row R1 checks it.
`K58`'s A3 already reads it so (`docs/arcs/parts/crypto-primitives-K58.md:449`).

**The gate, in the native form.** §6 now carries one judge on E208's floor
in the form of E205's §3 opening
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:135`) and the
built judges at `prog/gate-linear-record.chiral` and `prog/gate-shamir.chiral`:
a front end that builds, a raw entry judge that never imports the record's module,
needles from the probes, and mutants with their red sets.

**Prior art.** No `FD` row pins a typed one-time key. The queries in §5 were
re-run over `records/findings.md`: `EphemeralPrivateKey`, `EphemeralSecret`,
`single-use key`, `move semantics`, `export list` and `abstract type` return 0;
`one-time key` returns FD-102's lines; `smart constructor` returns FD-41's, a
CSS library's. The owed research stands as §6 lists it.

**FIXes made here.**
- `lib/crypto/poly1305.chiral` moved: `aead-seal` `:216` to `:217`, `:213-216`
  to `:217-224`; `aead-open` `:242` to `:245`; §3's received-nonce key `:242`
  to `:253`.
- The translation's carrier row `:78` to `:110`, its refusal `:97` to `:147`,
  its status `draft` to `current`.
- `lib/surface/parse.chiral:705-707` to `:682-684`, the indexed form at
  `:698-707`.
- `CCPOLYMU:1864` to `:1865-1866`. `docs/arcs/crypto-primitives-arc.md:904-906`
  to `:905-907`. Q4's `K30` citation `:282` to `:292`. Q5's requirement 8 quote
  `:162-164` to `:174`.
- Rule 3 states the tier beside E214's guarantee line, which names a refusal.
- Rule 2, the catalog row and the ledger row: the receiver's entry returns a
  verdict.
- The catalog reference cites §2.5, §2.6 and §4 with RFC8439:975-982. The
  ledger dependencies drop `K58` and name the upstream waits.
- §6's gate rewritten: checks 1 to 3 merged into one mutant that turns them red,
  `otk-drop` moved to the census, the pad's length a run-time row, the receiver
  row added, the vector run through the receiver's entry at RFC8439:1276-1284,
  :1351-1361 and :1366-1367, and its wait on `K24` named. Size re-based on
  E242's judge.
- §2 settled point 3 and Shape B's costs carry O21 and O23.

**Owed elsewhere, as text.**
- `crypto-primitives/K58`: A2 reads both entries calling the MAC consumer; under
  rule 2 only the seal does, and the open hands `otk-chacha0-open` its inputs.
  A1, the nonce `otk-chacha0` returns beside the key, is unstated in rule 1, and
  the SPEC settles it.
- `crypto-primitives/K30`: a site row for the AEAD, owed already by `K58`'s A5.
  A seal-side one-time-key vector needs a token at the RFC's nonce.
- `enforcement/N54`: this row as a consumer of question (2), with the `Kb`
  route as the answer that needs no kept def. ⚑ 2026-11-22, CP-85: the `Kb` route needs the record in the kernel's module; the owed text is this row as a consumer of `enforcement/N91` and of N54's question (2) (§8, point 4).
- `docs/decisions/decision-poly1305-key-generator.md`: its line citations into
  this file point at the pre-revisit text (`:122-128` cites `:245` as the MAC
  taking `s-drawn` or `s-prf`), and the question it left to the revisit is
  answered at rule 3.
- `records/lenses/gaps.md` GAP-29: O23 lowers its strict case on the promoted
  binary, ahead of E243's gate.

## 8. Revisit against the E246 SPEC, 2026-11-22

`revisit`, CP-85. **Trigger:** `docs/elements/specs/E246-one-time-key-key-material-SPEC.md`
(`status: draft`, `08130290`), its §2 "what the code forces" (`:72-107`) and §5
(`:295-342`). **Verdict: AMEND.** Shape B, the carrier, the four generators, the
receiver's entry, both indices and the packet's split stand. Nine points reach
the design; seven move a detail, two hold, and one of the seven states a premise
that no row holds yet, returned as a FLAG.

Probes, re-run this day on the released binary with the SPEC's harness and its
`otkp` module, one scratch file each, deleted from the tree's view (session
scratch `K55-revisit/`): q1 runs, exit 16; q4 `load: function parameter of a
linear type at quantity omega`; q6 runs, exit 16; q8 `load: linear binder usage
mismatch`; q9 runs, exit 7. Two added for point 7: K1, `chacha-xor` under a key
and nonce at counter 0 over 32 zero bytes, whose output keys `poly1305-mac` to
the same tag as `pl-otk`'s bytes, exit 1; K2, a tag computed from
`(bslice (chacha-block k n 0) 0 32)` over `aead-seal`'s MAC input equals the
seal's own tag, exit 2.

| # | the SPEC found | the design read | now | outcome |
|---|---|---|---|---|
| 1 | `records/author-calls.md:696` ruled (a) 2026-10-14 | §5's FLAG: the MAC's one class rests on `:696`, `unreviewed` (`:271`) | ruled: the site table fixed in every profile, the pair at `K58`'s site alone. Rule 3 holds | AMEND, the FLAG closes (`:271`) |
| 2 | `K24` is `E248`, `:734` dissolved; `K57` is `E253` | V0 to V2 wait on `K24`, `blocked` on `:734` (`:374-375`); `K57`'s block entry (`:392-394`) | `E248` SPEC `audited`; `:734` dissolved into `docs/decisions/decision-instrument-word-width.md`; `E253` SPEC `blocked` on its R1 | AMEND (`:375`, `:398`) |
| 3 | `n` is erased; the pad compares byte lengths | the XOR checks the message's length "against `n`" (`:251-252`) | q8 refused, q9 runs. Each generator refuses bytes whose length differs from its `w n`, so the key's byte length is `n` by construction, and the XOR compares the message's byte length with the key's | AMEND (`:254`) |
| 4 | the `Kb` route keeps the kernel only with the record in the kernel's module | "either closes O1" (`:184`, `:484`, `:544`) | the kernel cases a `Kb` only where `kbytes` lives, and with `Kb` there `crypto/otk` builds no drawn, derived or password key without an exported maker, a forgery route. The record sits in `crypto/otk` and the kernel is kept to named importers | AMEND (`:184`, `:484`, `:544`); see below |
| 5 | O9's case lowers; E242 refuses a twice-spent `Otk` | O23 lowers on the promoted binary; the wait is E243's gate (`:120`, `:391`) | q1 runs across a module boundary; q4 refused. E243's steps 1 and 2 are committed | HOLDS, marked at `:73` |
| 6 | the forged key and the bare-kernel repeat still run | Shape B forbids both once N53 and N54 land (`:190-192`) | q6 runs, exit 16. N53 is `E331`, `audited`, unbuilt; N54 `open`. The SPEC's kept def needs a named-importer reach, the row opened today as `enforcement/N91` | HOLDS; N91 joins the build waits (`:398`) |
| 7 | the counter-0 block is recomputable through `chacha-block` and `chacha-xor` | one use per byte string through `K30`'s token (`:121-125`, `:136-137`, `:233`) | K1, K2 | AMEND, the premise stated; FLAG for its home; see below |
| 8 | E215's law 2 needs custody's carrier free of ports; `lib/capability/secret.chiral:16` imports `ports/ports` | `otk-draw` takes "E215's cap" (`docs/arcs/parts/crypto-primitives-K55.md:138`, `:234-235`) | law 2 keeps the cap out of every crypto module (`docs/arcs/parts/crypto-primitives-K18.md:286-287`). The caller's draw spends the cap and `otk-draw` takes the result in custody's carrier, which law 2 admits as "through custody" | AMEND (`:138`, `:235`); the carrier's closure is `key-custody/KC17`'s, GAP-31 |
| 9 | `E254`'s gate calls `poly1305-mac` from outside the module | G3 alone in §7's phantom check (`:431`); `K56`'s gate named at `:414` | `E254` SPEC `audited`, its fixture calling `poly1305-mac`, `f-mul`, `f-final` and `f5` (`docs/elements/specs/E254-poly1305-held-requirement-3-by-SPEC.md:51`) | AMEND (`:414`, `:431`) |

### Point 4: how the kernel is kept

The guarantee stands as §7 states it: no caller outside a named set reaches the
`Bytes`-keyed kernel. Three forms were on the table. A kept def by N54's
question (2) keeps `poly1305-mac` from `crypto/otk` too, unless the kept def
carries a list of importers it admits. The `Kb` route works only with the
record in `crypto/poly1305`, which would also put `otk-draw`'s custody carrier,
and with it custody's import closure, inside the kernel's module. The third is
`enforcement/N91` on `crypto/poly1305`: the module names its importers, and the
kernel stays an ordinary export of a module only `crypto/otk`, phase 31's G3,
`E254`'s judge and, after `K58`, the AEAD's own module may import. Today
nothing under `lib/` or `prog/` imports `crypto/poly1305`; `tools/test/crypto.sh`
alone does. Named gate roots can still tag twice under one key, and they are
the gate. The SPEC's "kept def that named importers reach" is this control at
def granularity, and N91 is the row that holds it at module granularity. Either
answer keeps O1 closed; which one is N54's and N91's design.

### Point 7: what "one-time" protects for the Poly1305 key

**What the bound needs.** FD-102's forgery bound is for a forger who does not
hold the session key, under an `(r, s)` that is uniform to that forger and keys
one sender message, with the receiver's recomputations priced as `q_v`.
RFC8439:771-772's *"unpredictable"* is unpredictable to the forger. A party
holding the session key seals any message under any nonce, so it is no forger in
this bound, and its knowing `(r, s)` costs nothing the bound counts. The bound
does not need the pair hidden from the key's holder.

**What breaks it.** The counter-0 block keying a second message, which puts two
tags under one `r` in an observer's hands, the repeat of RFC8439:1430-1433; or
the block's bytes reaching a party without the session key, after which that
party forges every message under that nonce. K1 is the second path: ChaCha20 at
counter 0 under the AEAD's key over a known plaintext hands out the MAC key. K2
is the first: the seal's tag recomputed from a raw block call. Neither needs the
bare kernel, since a module holding the bytes can write Poly1305's arithmetic
itself. Both are the session key reaching counter 0 outside the generator, a
misuse by the program holding the key, the class this row exists to refuse (O1
is the same class through the kernel).

**What the law as worded claims.** Rule 5 and the census hold of `Otk` values and
stay true. §2 settled point 4 claims one use per byte string and names its
condition, the input used once. Rule 1 and §3 item 2 then rest that input on
`K30`'s token alone. The token fixes the nonce at the seal that spends it, and
the nonce then goes on the wire. The byte string is a function of the session
key, the nonce and counter 0, so the token holds the claim only for keys the
generator makes. A second computation of the same block by any other path was
outside rule 1 while the design claimed the byte string. The claim keeps its
full strength here; its missing premise is now stated at settled point 4 and
rule 1.

**The premise.** The AEAD's session key reaches ChaCha20's counter 0 through
`otk-chacha0` and `otk-chacha0-open` alone, and its stream starts at counter 1.
With it, the block's bytes exist only inside an `Otk` or inside the receiver's
entry, rule 5 keeps them there, and both paths above lose their spelling.
The wrap refusal (`lib/crypto/chacha.chiral:59`, `2e20161`) already keeps the
stream from returning to block 0. The `ChaNonce` that `otk-chacha0` hands back
beside the key (E246 SPEC step 4) reaches `E253`'s entry at counter 0 with the
session key, so until the premise lands even the seal's own body is a path.

**Whose it is.** The premise is a property of the session key's type, and this
element defines no session key. `K57`'s `ChaKey` carries length only and hands
uniqueness to `K30` (`docs/arcs/parts/crypto-primitives-K57.md:171`); `K30`'s token
is the nonce's, and a key's separation across counter 0 is no nonce property;
`K58` owns the AEAD's key and both entries (`records/author-calls.md:714`). No
row holds it today. The natural home is `K58`: the AEAD's session key as a type
of its own whose one counter-0 path is this element's two entries and whose
stream entry takes counter 1 upward, with `K57`'s typed entry refusing it at
counter 0. That form is `K58`'s design and is not taken here. It joins this
design's build waits (`:398`) and is returned as FLAG K55-F1. ⚑ 2026-11-22: taken by `E253`'s audited SPEC and `docs/arcs/parts/crypto-primitives-K58.md:778-913`.

**What it needs from `:829`.** Nothing. No `Otk` generator draws at a per-use
position: `otk-chacha0` spends a counter-kept nonce token, `otk-derive` derives,
`otk-pwd` is `K34`'s, and `otk-draw` is a secret draw, which law 3 places at a
ceremony or off-path position and both options at `records/author-calls.md:829`
keep refused per use. The generator below the cap (CP-84) moves only
`otk-draw`'s tier line, which the E246 SPEC already writes from E215's R1.

### FLAGs

- **K55-F1.** The AEAD session key's counter-0 confinement has no row. `K57`
  disclaims it to `K30` (`K57.md:171`), and `K30`'s token covers the nonce alone.
  Owed: a home, `K58` recommended, with `K57`'s entry; this design's build waits
  on it. No author-tier question; the home is the orchestrator's to open.
- **K55-F2.** `enforcement/N91` (`docs/arcs/enforcement-arc.md:1698`) names `E206`,
  `E244` and `E249` as consumers and omits `E246`, whose kernel-keeping step
  needs its reach.

### Owed elsewhere, as text, none written by this run

- E246 SPEC: §2 `:100-107` calls the counter-0 recomputation "out of this
  element's reach"; under this design it is a premise steps 4 and 5 rest on,
  owed by `K58` with `K57`. Step 3 (`:162-164`), §2's kernel row (`:82`) and §5
  (`:302-303`, `:318-321`) rest the reach on N54's question (2) and name no
  `N91`. §5's design items at `:331-333` are done here.
- `crypto-primitives/K58`: the session key's counter-0 confinement (K55-F1).
  `crypto-primitives/K57` `:171`: the counter-0 path is a key property beside
  `K30`'s uniqueness.
- `enforcement/N91`: `E246` as a consumer, with its importer set (K55-F2).
- `key-custody/KC17`: custody's carrier with an import closure free of
  `ports/ports` and `ports/file`, as the E246 SPEC already owes.

**Prior art.** No `FD` row pins how a library keeps an AEAD's key away from raw
ChaCha20 at counter 0. From memory and unpinned: libsodium exposes
`crypto_aead_chacha20poly1305_ietf_*` and `crypto_stream_chacha20_ietf_xor_ic`
over the same 32-byte key type, so separation there is the caller's contract,
Shape A's form for this premise. Owed research: pin that, and whether any typed
library separates an AEAD key from a raw stream key. The design's earlier
queries (`:289-304`, `:507-511`) stand; this run ran none new.
