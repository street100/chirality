---
row: crypto-primitives/K36
arc: crypto-primitives
title: the key-and-context index: a keyed module's ciphertext, tag or derived key is a datum indexed by erased key and domain terms, so decryption under the wrong key or in the wrong context does not construct, and something shows every keyed module carries it. The same shape as `K17` for requirement 6 and `K33` for requirement 7, and the law and its check are one row here as they are there. `.planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md:371-375` applies its §3 witness move to ciphertext and calls key confusion and cross-context decryption *"most of the real CVEs"*. Two things this row settles before any design. **The index equates terms, not bytes**: two live keys bound through one variable are one key to the checker, so the refusal is over provenance and the row states that rather than inheriting the document's phrasing. **The carrier is new work**: `lib/` holds `(0 _ (type 0))` and `(0 _ I64)` and no erased binder over a data term anywhere, so `(Pool n)` at `lib/memory/mem-linear.chiral:15` is a precedent for the shape and not for the content. It carries the dependency `.planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md:375` names, §3.3's rule that an erased position must be effect-free or 0 is not erasure, which is `E12`'s effect membrane and not this arc's to enforce
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# crypto-primitives/K36: the key-and-context index

The full row is the frontmatter's `title`, at `docs/arcs/crypto-primitives-arc.md:237`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every output a keyed module emits (a sealed message, a tag, a
  keystream, a wrapped key, a derived key) carries two erased indices, a term
  naming the key binding that produced it and the use label it was produced
  under. A use of that output under another key binding or another label fails
  to load. Each keyed module states which of these refusals its index carries,
  and a check shows that every keyed module carries one.
- **Serves:** requirement 8 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:162`), "A keyed module's output is
  indexed by the key and the context that produced it, so use under the wrong
  key or in the wrong context does not construct." Its observable has three
  parts: the indices on each keyed output, a gate row refusing a different key
  binding or domain at type-check, and a stated guarantee per module.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).
- **Three designs already ask of it.** `E212` (`K27`) reads a keyed output's
  length from its use label and makes that label `K36`'s domain index
  (`docs/arcs/parts/crypto-primitives-K27.md:250`). `E207` (`K23`) fixes three
  closed label sums (`docs/elements/specs/E207-domain-separator-SPEC.md:96-98`).
  `E206` (`K4`) returns a derived key whose key and context are `K36`'s
  (`docs/arcs/parts/crypto-primitives-K4.md:283`, `:310`).

## 2. What the tree holds

Measured 2026-10-04 at `cbeccad`, by reading and by scratch compiles deleted
afterwards.

- **Bank:** [[banks/erasure]] is the home. The index is shard A, a `q=0` binder
  with no runtime presence (`docs/banks/erasure.md:78`), and the row's
  dependency is shard B, a `q=0` position must be pure (`:79`). The erased
  capacity bound of [[banks/memory]] is the nearest built customer: A applied
  to an `I64` size index (`docs/banks/erasure.md:127`). No bank names a key
  index, a ciphertext type or a use label. ⚑ **The bank is stale on shard B.**
  It reads E171 as `design` and unbuilt (`docs/banks/erasure.md:79`, `:250`);
  the ledger rates E171 `built` (`docs/elements/ledger.md:121`) and the status
  ledger puts the one-bit membrane at ENFORCED, gated by phase 36
  (`docs/definitions/status-ledger.md:192`). A `doc-audit` of the bank is owed.

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| an erased `I64` index on a linear port type, threaded back unchanged by each operation | `lib/ports/pool.port:13`, `:27`; `lib/memory/mem-linear.chiral:15` | IMPLEMENTED | `lib/protocol/grid.chiral:28-30` |
| a runtime binder named in a result type | `pool-create (=> (w n I64) (PoolR n))`, `lib/ports/pool.port:26` | IMPLEMENTED, extern only | the pool registry |
| an erased position runs at the pure seat, so an effectful term there is refused | `seat-at`, `lib/typing/kernel.chiral:571`, under E171's comment at `:565-567` | ENFORCED (`docs/definitions/status-ledger.md:192`) | every erased argument and `let` value, phase 36 ⚑ *2026-11-22, at `9fe77c9b`: `seat-at` is at `lib/typing/kernel.chiral:635`, under E171's comment at `:621-627`; this read `:571` and `:565-567`.* |
| the custody key: an opaque linear port type with a seal, one reveal and a wipe | `lib/capability/secret.chiral:21`, `:36-45` | SEEDED (`docs/arcs/key-custody-arc.md:108`) | `prog/demo/passman-min` |
| the three use-label sums: `DigestUse`, `DeriveUse` with `d-slice (aud Aud)`, `DuplexUse` with `x-tag (tlen TagLen)` | `docs/elements/specs/E207-domain-separator-SPEC.md:96-98` | specced (`E207`) | `E206`, `E212` by design |
| a label's length read by a total function of the label | `duplex-bits`, `derive-bits`, `digest-bits`, `docs/elements/specs/E207-domain-separator-SPEC.md:102` | specced | `E212` |
| export: every def and data constructor leaves its module by kind | `lib/module/loader.chiral:198-206` | built, and the cause of GAP-28 | every import |
| a data term as a type index | none in `lib/` or `prog/` (`docs/arcs/crypto-primitives-arc.md:162` onward); probed below | checks; lowers only at generic sites ⚑ *2026-11-22: also lowers at a concrete index in a signature and at a constructor over an erased variable, since `lowering-and-emit/LE34` (`E243`) steps 1 and 2 (`aff047bc`, `e81a2950`); `E243`'s gate, phase 46, is uncommitted and its ledger row `design` (`docs/elements/ledger.md:496`)* | nothing |

### Probes, 2026-10-04

Twelve scratch programs, compiled and run with `bin/chirality run` and
`bin/chirality check`, deleted afterwards. The common head declares
`(data KeyIx () (kr) (kd (p KeyIx) (d DeriveUse)))`, a key
`(data Key ((i KeyIx)) (key (kb Bytes)))`, an output
`(data Ct ((i KeyIx) (u DuplexUse)) (ct (cb Bytes)))`, `seal` and `open`
generic in `(0 i KeyIx)` and `(0 u DuplexUse)`, `derive` from `(Key i)` to
`(Key (kd i d))`, and a root introduction whose callback is generic in the
brand: `with-root (=> Bytes (-> (0 i KeyIx) (=> (Key i) I64)) I64)`, which
calls the callback at `kr`. `DeriveUse` and `DuplexUse` are two-arm stand-ins
for `E207`'s sums.

| # | form | result |
|---|---|---|
| Q1 | seal and open inside one `with-root` callback, at `x-seal` | lowers and runs, exit 6 |
| Q2 | two nested roots: sealed under the outer brand `i`, opened under the inner `j` | `load: type mismatch` |
| Q3 | sealed at `x-seal`, opened at `x-tag`, one brand | `load: type mismatch` |
| Q4 | sealed under `(kd i d-link)`, opened with the key derived under `d-route` | `load: type mismatch` |
| Q5 | the same under `d-link` on both sides | loads and does not lower: `call target not lowered: derive` ⚑ *2026-11-22 at `9fe77c9b`: runs, exit 6 (`E214` SPEC §2, probe q5)* |
| Q6 | `open` handed the bare constructor `(ct <2 bytes>)` | lowers and runs, exit 2 |
| Q7 | an output returned out of the callback through a result type `R` instantiated at `(Ct i x-seal)` | `load: unknown name i` |
| Q8 | a record packing the brand with its key, `(some-key (0 i KeyIx) (k (Key i)))` | `load: data-group: unknown name i` |
| Q9 | a def whose signature names the concrete brand, `(Key kr)` | loads and does not lower: `call target not lowered` ⚑ *2026-11-22 at `9fe77c9b`: runs, exit 9 (probe q9)* |
| Q10 | a record field naming `(Ct kr x-seal)` | `load: data-group: unknown name kr` |
| Q11 | the index is the runtime key binder itself: `(data CtB ((k Bytes)) …)`, `sealb (=> (w k Bytes) Bytes (CtB k))`, opened with `k` | lowers and runs, exit 4. Opened with `(bcat k k)`: `load: type mismatch` |
| Q12 | a record parameterized by the brand, `(data Sess ((i KeyIx)) (sess (k (Key i)) (n I64)))`, built and read by defs generic in `i` | lowers and runs, exit 5 |

Re-verified from the lenses:

- **GAP-29** (`records/lenses/gaps.md:397`) holds as written. A data-term index
  checks and refuses a mismatch (Q2, Q3, Q4); a def generic over a bare index or
  a whole label lowers (Q1); a concrete index in a signature (Q9) and a
  constructor over an erased variable (Q5) do not lower, at
  `lib/lowering/upper/lower.chiral:45-49`; a record field cannot name a
  data-term index (Q10). Q12 adds a case the row does not state: a field whose
  index is the record's own parameter loads and lowers. ⚑ *2026-11-22: Q5 and Q9 lower on `bin/chirality` under `E243` steps 1 and 2; the record field at a concrete term index (Q10) is out of `E243`'s scope and owed elsewhere (`docs/arcs/parts/crypto-primitives-K27.md:251`, CP-81). The lens row still reads `open`.*
- **GAP-28** (`records/lenses/gaps.md:383`) holds: Q6 forges an output at any
  brand and any label. Q6 ran in one file, where no export is crossed; the audit reran it from a module importing the head, which built `(key …)` and `(ct …)` at `kr` and `x-tag` and exited 2, so `kr` reaches every importer too.
- **PRB-112** (`records/lenses/problems.md:1574`) holds. A scratch module `lk/b`
  importing only `prelude/prelude` built `lk/a`'s constructor `ct` and called
  its def, and the root importing `lk/a` then `lk/b` compiled and exited 44.
  Hiding a constructor from its importers would leave it reachable by blob
  order.
- **PRB-113** (`records/lenses/problems.md:1588`) holds on an indexed record. A
  `(data SKey ((i KeyIx)) (skey (1 s Secret)))` taken at ω and cased twice,
  each arm wiping the `Secret`, passes `chirality check`. A bare `Secret` at ω
  is refused at load. ⚑ *FIXED 2026-10-10 by `E242` (`checker-core/CK31`, phase 45, `records/lenses/problems.md:1590-1597`): a record with a quantity-1 field is registered linear at load, so such a record at ω is refused.*

### What the probes settle

1. **A fresh brand per opened root is spellable and lowers today.** The
   callback's own binder is rigid inside it, so two roots opened in nested
   scopes are two terms (Q2), and a brand cannot leave its scope (Q7). Q8 shows
   there is no packed form: the callback is the only way a fresh brand enters.
2. **The derivation path refuses and does not lower.** Q4 is the refusal the
   row asks for below one root; Q5 is GAP-29's constructor case. ⚑ *2026-11-22: the path lowers now, Q5 exit 6 under `E243`.*
3. **Indexing by the key binder itself works for a key held at ω** (Q11). The
   refusal is by term: `(bcat k k)` is a different term from `k` whatever its
   bytes.
4. **The outputs are forgeable** (Q6, PRB-112), and **a key record holding a
   `Secret` can be used twice** (PRB-113). ⚑ *2026-11-22: the second half no longer holds, `E242`; the outputs stay forgeable.*
5. **The erased-position rule is in force.** `seat-at` runs every `q=0`
   position at the pure seat (`lib/typing/kernel.chiral:571`), so an effectful
   term in a brand or label position is refused today under E171. The row's
   dependency on `E12` is met at the one bit, and this row adds nothing to it. ⚑ *2026-11-22: `seat-at` is at `lib/typing/kernel.chiral:635`.*

## 3. The delta

Missing once §2 is subtracted:

1. **The key term.** No type names a key binding. The brand-and-path sum, its
   root introduction and the derivation constructor have no module.
2. **The domain term's position.** No keyed output type exists to carry
   `DuplexUse` beside a key term, and `E212`'s `(Tag k (x-tag t128))`
   (`docs/arcs/parts/crypto-primitives-K27.md:198-199`) has no definition.
3. **The two named exits.** An output must leave as bytes for the wire and a
   received message must enter at a brand and a label. Neither exit is named,
   so neither can be counted.
4. **The per-module guarantee and the check.** No keyed module exists to state
   one, and nothing reads signatures for the index.
5. **The refusal over provenance.** It holds for an output a keyed module
   makes. It fails for one built by a bare constructor (GAP-28, PRB-112), the
   derivation path does not lower (GAP-29), and a key record over a `Secret`
   can be used twice (PRB-113). These four belong to the language and lowering
   lanes, and this row waits on three of them (§5, question 6). ⚑ *2026-11-22: two of the four are gone. The derivation path lowers (`E243` steps 1 and 2) and PRB-113 is FIXED (`E242`). Forgery (GAP-28, `enforcement/N54`) and blob-order scope (PRB-112, `enforcement/N53`, `E331`) remain, and the row waits on those two.*

**Verdict:** a real delta. The carrier is new, and its refusal is measured to
check today and to lower only at generic sites. ⚑ *2026-11-22: it lowers at every site this row writes (Q1, Q5, Q9, r2a, r2b, r7).*

## 4. The shapes

What term names the key in the index. The domain term is settled in §5,
question 2.

### Shape A: a brand per opened root, and the derivation path below it

- **Form:** one sum `(data KeyIx () (kr) (kd (p KeyIx) (d DeriveUse)))`, its
  `kr` to stay inside the module once GAP-28 allows it; today every importer names it (§2). A root key enters only through a callback
  generic in its brand, Q1's `with-root`, so each opening is a fresh rigid
  term. ⚑ The root opens as `E216`'s `(Node i)`, and `derive` reads from `(Node i)`: `derive-node` gives `(Node (kd i d))` and `derive-key` gives `(Key (kd i d))`, so a derived key's index records its parent's index and the derivation label. The probes ran the root and `derive`'s input as `(Key i)`; `E216` splits them (`docs/arcs/parts/crypto-primitives-K35.md:156-168`), 2026-10-04.
  A keyed output is indexed `(… i u)`, the key
  term first and the `DuplexUse` label second. A session or keyed state that
  holds a key is a record parameterized by `i` (Q12).
- **Costs:** a root key lives inside one callback scope; an output kept past
  that scope leaves as bytes and comes back through the receive exit, where the
  tag check refuses a wrong key at run time. The derivation path waits on
  GAP-29's constructor case (Q5). ⚑ With the root a `Node`, every keyed output sits below a `derive-key`, so every seal waits with it (`E216`'s P5, `docs/arcs/parts/crypto-primitives-K35.md:112`). Callers write in continuation style at every
  root opening. Whether a callback generic in its result type lowers is
  unmeasured: Q7 failed at load, before lowering. Two roots in use together do not lower today, measured by the audit: an inner root's callback that uses an output of the outer root loads, and fails as a partial application of a def generic in the outer brand (`con: unknown data`) and as an inline closure (`lambda stays upper`). An inline closure under one root lowers (exit 4). ⚑ *2026-11-22, at `9fe77c9b` by the `E214` SPEC's probes, re-run: the derivation path lowers (Q5, exit 6, the form of `E216`'s P5), so a seal below a `derive-key` waits on `E243`'s gate landing and not on GAP-29; a root introduction generic in its result type, `(0 R (type 0))`, lowers, with an output sent out of one opening as a wire record and received into a second (r7, exit 6); and two roots in use together lower, as a partial application (r2a) and as an inline closure (r2b), exit 18 each. The sentences above that read "waits on GAP-29", "unmeasured" and "do not lower today" are the 2026-10-04 measurement.*
- **Forbids:** an output of one opened root used under another (Q2); an output
  of a key derived under one label used under a sibling derived under another
  (Q4); an output under one use label used under another (Q3); a brand or a
  branded output leaving its scope typed (Q7).

### Shape B: the key binder as the index

- **Form:** Q11. An output's type names the runtime variable the key was bound
  to, `(Ct k u)` with `k` the key itself.
- **Costs:** the key must be bound at ω, so a custody key, linear at
  `lib/capability/secret.chiral:21`, cannot be the index: a `(1 k Secret)`
  consumed by `seal` is gone before `open`, and a key threaded back out of a
  call is a new term, as `(bcat k k)` is in Q11. A derived key's index would be
  a call term in a type position. Every reopening of a stored key is a new
  binder, so its scope is no wider than Shape A's.
- **Forbids:** an output under another key variable. It lowers today.

### Shape C: a static path from a fixed root per role

- **Form:** Shape A's sum used at closed terms only, `(kd kr d-link)`, with no
  brand: each key is named by its place in the hierarchy.
- **Costs:** two keys at one place, two peers' link keys, share an index, so
  the refusal reaches roles and two instances of one role pass. Every site names a concrete
  index and waits on GAP-29's concrete case (Q9).
- **Forbids:** confusion across roles and across labels.

### Shape D: opaque indexed port types for keyed outputs

- **Form:** `(Pool n)`'s shape in full: `(porttype Sealed (i KeyIx) (u DuplexUse))`
  with `seal` and `open` as externs. A port type has no constructor, so GAP-28
  does not reach it.
- **Costs:** the cipher runs on the host side of a crossing. Goal condition 4
  makes the crypto chirality's own (`docs/goals/own-web.md:46`), and a `.port`
  holds no `def` (`docs/decisions/decision-program-kinds.md:137-140`), so the
  duplex `K19` builds cannot sit behind it.
- **Forbids:** forgery, at the cost of the goal.

Comparing key bytes at run time is ruled out by the row
(`docs/arcs/crypto-primitives-arc.md:237`, "the index equates terms, not
bytes") and is no shape.

## 5. The call

- **Chosen:** Shape A. It is the only shape whose refusal reaches provenance at both
  levels the row names, once GAP-28 and PRB-112 close (question 6): the binding (a brand per opening, Q2) and the domain
  (the label, Q3, and the derivation path, Q4). The row asks that refusal be
  over provenance (`docs/arcs/crypto-primitives-arc.md:237`), and requirement 8
  reads it as "refusal on the binding a ciphertext was produced under"
  (`docs/arcs/crypto-primitives-arc.md:162` onward). Shape B refuses by binding
  but excludes the custody key; Shape C refuses by role only; Shape D gives up
  goal condition 4. Shape A's root and generic sites lower today (Q1, Q12); its
  derivation path waits on GAP-29, as Shape C's every site does. ⚑ Q1 sealed under the root itself; under `E216` a root is a `Node` that keys nothing, so a keyed output lowers only below a `derive-key`, once GAP-29 closes. ⚑ *2026-11-22: it lowers there now (Q5), under `E243` steps 1 and 2.*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The key term | RESOLVED | Shape A: `KeyIx`, the brand introduced by a callback generic in it, `kd` for each derivation. The row's provenance reading, `docs/arcs/crypto-primitives-arc.md:237` |
| 2 | How the use label rides, `E212`'s condition (`docs/arcs/parts/crypto-primitives-K27.md:250`) | RESOLVED | the label is the domain index, the second position, a `DuplexUse` term on every duplex output: `x-seal`, `x-tag t`, `x-keystream`, `x-wrap`. It is never folded into the key term, so `E212` reads the length from one term (`duplex-bits`, `docs/elements/specs/E207-domain-separator-SPEC.md:102`) and `K4`'s table lists the label beside the key term (`docs/arcs/parts/crypto-primitives-K4.md:283`). `DeriveUse` rides inside the key term, as `kd`'s second field, which is `K23`'s "a key per use derived through `derive` under a `DeriveUse` arm, which puts the use in the key `K36` indexes" (`docs/arcs/parts/crypto-primitives-K23.md:229-231`). `K23` leaves that placement, against the label as the session's opening associated data, to `K19` (`:231-232`); this row indexes a derived key's label and every duplex output's label either way, and takes no side. `DigestUse` labels unkeyed output and takes no key position: a digest or commitment is outside this row, and its type is `E206`'s and `K50`'s |
| 3 | Run-time context: a nonce, associated data, `derive`'s context bytes (`docs/arcs/parts/crypto-primitives-K4.md:251`) | RESOLVED | not indexed. They are run-time bytes absorbed by the duplex, and a mismatch fails its tag. Indexing them would be Shape B, which §4 refuses. The label is the domain, since `K23` is the domain separator |
| 4 | The wire | RESOLVED | two named exits per keyed module: one hands an output's bytes out, one takes received bytes in at a brand and a label the receiving code names. A value that entered through the receive exit is refused at run time by the tag, since a different key or label changes it (`E207`'s label is absorbed). The static index covers values made in the program. Requirement 8 asks each module to state this (`docs/arcs/crypto-primitives-arc.md:162` onward), and the exits are counted by the check, as `secret-reveal` is the one greppable exit at `lib/capability/secret.chiral:38-41` |
| 5 | The guarantee each module states | RESOLVED | one of four, by requirement 8's observable: `brand` (another opened root is refused), `path` (a sibling derived under another label is refused), `label` (another use is refused), and `tag` (at the receive exit, refused at run time). A duplex module states all four; a module with no derivation states three |
| 6 | Forgery, scope by blob order, and lowering | owed, unrostered | The refusal holds over provenance only once a module keeps its constructors (GAP-28) and an unimported module cannot reach them (PRB-112); the derivation path and every strict site lower only once GAP-29 closes. GAP-28's suggested owner is the language lane after PRB-112 (`records/lenses/gaps.md:383`); PRB-112's is [[arcs/enforcement-arc]] beside `enforcement/N46`; GAP-29's is the lowering arc, where `K27`'s question 7 already owes a row (`docs/arcs/parts/crypto-primitives-K27.md:251`). No roster row holds any of the three. This row builds nothing before them, since an index any importer can forge proves no provenance ⚑ *2026-11-22: all three are rostered, and one is discharged. GAP-29's signature forms lower on `bin/chirality` under `lowering-and-emit/LE34` (`E243`, steps 1 and 2 committed, phase 46 uncommitted, ledger `design`), so what rests here is `E243`'s gate landing. GAP-28 is `enforcement/N54`, `open`, `unminted`, no design (`docs/arcs/enforcement-arc.md:608`); PRB-112 is `enforcement/N53`, `specced` as `E331` (`:607`). "No roster row holds any of the three" and "lower only once GAP-29 closes" are the 2026-10-04 reading. This row still builds nothing before `N54` and `E331`.* |
| 7 | The key's carrier | DEFERRED(`E206` and `key-custody/KC17`) | whatever carries a key carries `i`. A record over `Bytes` needs GAP-28; a record over a `Secret` also needs PRB-113, since §2's PRB-113 re-check shows such a record cased twice. This row leans on neither answer to `records/author-calls.md:675` ⚑ *2026-11-22: PRB-113 is FIXED by `E242`, so a record over a `Secret` needs only `N54`, as one over `Bytes` does.* |
| 8 | Where a root brand is introduced | DEFERRED(`key-custody/KC17`) | the opened key (`docs/arcs/key-custody-arc.md:298`) is handed to a callback generic in its brand, ⚑ as `E216`'s `(Node i)` (`docs/arcs/parts/crypto-primitives-K35.md:273`). A condition on `KC17`'s design |
| 9 | The erased-position rule | RESOLVED | in force under E171 (`lib/typing/kernel.chiral:571`, `docs/definitions/status-ledger.md:192`). This row adds no seam ⚑ *2026-11-22: `seat-at` is at `lib/typing/kernel.chiral:635`. Shard A at the callback: the peel keeps an erased argument at a local head (`lowering-and-emit/LE60`, `E325`, `docs/arcs/lowering-and-emit-arc.md:701`), so `with-root`'s call of its callback at `kr` passes the brand as a word until `E325` lands. The refusal does not rest on it; the zero run-time claim does, at that one site.* |
| 10 | The check's carrier | RESOLVED in rule | the rule is fixed here (§6, check 6). Its carrier is the SPEC stage's, per `docs/decisions/decision-design-before-mint.md`: a source scan as `prog/prose-lint.prog` reads files, or a signature walk over the loaded blob, is the SPEC's to measure. `K17` and `K33` are the same shape and unminted, and this row takes no position for them ⚑ *2026-11-22: the `E214` SPEC picks a native judge over `lib/evidence/blob-owner.chiral`, reading surface forms. The rule's reach and its reading of type heads are amended at §6, check 6.* |

No NEEDS-AUTHOR question opens here. The waits in question 6 are scheduling.
Nothing ships before them, since an index any importer can build at any term
proves no provenance (`docs/arcs/parts/crypto-primitives-K23.md:246-249`).

## 6. The mint packet

- **Elements:** one: the index, its two exits, the guarantee line and the check
  over every keyed module. The law and its check are one row
  (`docs/arcs/crypto-primitives-arc.md:237`), and the check reads nothing but
  the law's signatures, so splitting them leaves a check with no subject.
- **Band:** `UNASSIGNED`; the arc reserves none
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the
  next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The key-and-context index: every keyed output carries an erased key term and its use label, so an output used under another opened root, another derivation label or another use fails to load.** The key term is a brand per opened root, introduced by a callback generic in it, and kd for each derivation below it; the domain term is the DuplexUse label, from which E212 reads the length. An output leaves and a received message enters through two named exits, where the tag refuses at run time. Each keyed module states its guarantee, and a check reads every keyed module's signatures for the index. The refusal is over provenance and holds once GAP-28 and PRB-112 close; the derivation path lowers once GAP-29 closes. | law | OURS | Not built | the erased index of (Pool n), lib/ports/pool.port:13; E207's label sums | SH |`
- **Ledger row:**
  `| E<NN> | keyix | design | the key-and-context index: KeyIx with a private root and kd per derivation, the brand by a callback generic in it, DuplexUse as the domain index, the send and receive exits, the per-module guarantee line, and the signature check over every keyed module | E207 | SH |`
- **The gate**, one phase, each check with the mutant it convicts:
  1. **brand:** an output sealed under a key derived from one opened root and opened under one derived alike from a
     second nested root fails to load; the twin under one root runs (Q1, Q2). ⚑ Both seal below a `derive-key`, since a root is `E216`'s `Node`, so the twin waits on GAP-29. ⚑ *2026-11-22: it lowers (Q5); the twin rests on `E243`'s gate landing.*
     Mutant: the brand made a parameter of the introduction, so a caller names
     one term for both roots.
  2. **label:** an `x-seal` output at an `x-tag` site fails to load (Q3).
     Mutant: `open` given a second label variable, decoupled from the
     output's.
  3. **path:** an output under `(kd i d-link)` opened with the `d-route` key
     fails to load (Q4); the twin under one label runs. Mutant: ⚑ `derive-key`
     returning `(Key i)` from `(Node i)`. The positive twin waits on GAP-29. A `Node` and a `Key` at one path share the index and both load (`E216`'s probe 6); `E216`'s check 3 convicts that pair, and this check does not. ⚑ *2026-11-22: the positive twin lowers (Q5) and rests on `E243`'s gate landing.*
  4. **scope:** an output returned out of its root's callback fails to load
     (Q7). Mutant: the callback's result type allowed to name the brand.
  5. **forgery:** a module that imports the keyed module and builds an output
     by its constructor fails to load; so does one that does not import it and
     sits later in the blob. Mutant: the constructor exported. Waits on GAP-28
     and PRB-112.
  6. **census:** in every module that imports `KeyIx`, each def whose domain
     names a key returns an indexed keyed output, an indexed `Key` or ⚑ `E216`'s `Node`, `Unit`, or
     one of the module's two named exits; and each such module states its
     guarantee line (§5, question 5). Mutant: a fixture keyed module given a
     def from a key to `Bytes`. ⚑ **AMENDED 2026-11-22 against the `E214` SPEC (CP-82).** As written the check reads only importers of `KeyIx`, so a keyed module that imports none passes unread, and the law ("something shows every keyed module carries it", `docs/arcs/crypto-primitives-arc.md:237`) is not met: `lib/crypto/chacha.chiral`, `poly1305.chiral` (the AEAD) and `shamir.chiral`, keyed modules under this index by CP-32, import nothing of it. The rule reads three things more. **(a) Reach.** The census reads every extent under `crypto/` beside every importer of `crypto/keyix`. Each `crypto/` extent states a guarantee line, the empty one for a module no key enters (the permutation, the label sums); one with no line is named a non-carrier. The gate pins today's non-carrier set whole, each name beside the row that moves it onto the index (`K55` to `K59`, and `K62` for `crypto/shamir-refresh` (`E221`; ⚑ added 2026-11-22 from the `E214` SPEC audit) for the keyed ones), so a new keyed module outside the index reddens the pin and a module moved onto it shrinks the set. Outside `crypto/`, key bytes reach a module only through a `Key` or `Node`, whose constructors `N54` keeps in `keyix`, so a module that reads them imports `keyix` and is read; `keyix`'s byte reader is counted as a third named exit beside send and receive. A key passed as bare `Bytes` today is the pinned set's own input, and goes when the set empties. **(b) Heads.** A type in a read extent is classified by its head, and a head that is neither a data type, `Unit` nor a bound type variable, such as a def standing for a type, is named and never passed. Measured 2026-11-22 at `9fe77c9b`: a def of type `(type 0)` does not unfold in conversion, so `(def Out (type 0) I64)` as a result fails `load: type mismatch`, and a def over `(Key i)` fails `type mismatch` at a call and `case scrutinee has a non-data type` at a case. No alias carries a key past the census today, and the head rule keeps that true if one ever unfolds. A bound type variable is parametric and cannot read a key. **(c) Openers.** "Names a key" reads any occurrence of `Key`, `Node` or a `KeyIx`-indexed type within a domain. An unindexed result, a plaintext or a verify's `Bool`, is admitted only where the domain also holds an indexed output at the same key term, whose index match is the refusal; a def from a key alone to unindexed data is the leak. The check reads signatures, so a body that returns key bytes under an opener's signature is outside it, stated as the tag's run-time refusal is. Mutants: (a) the reach cut back to importers, under which a fixture `crypto/` module with no line and a def from `Bytes` key to ciphertext passes; (b) the head rule dropped, under which a fixture naming a type-level def in a domain passes (the census reads the blob, not the checked program, so the fixture need not load); (c) the original mutant.
- **Waits on:** GAP-28 and PRB-112 for check 5 and for the refusal to mean
  provenance; GAP-29 for ⚑ the positive twins of checks 1 and 3, the derivation path and every
  strict site; PRB-113 where the key carrier holds a `Secret`; `K19` for the
  first real keyed module; `key-custody/KC17` for the root introduction; ⚑ `E216` for the `Node` a root opens as and for `derive-key`, so `KeyIx` builds first and the SPEC names which module holds `with-root`; `E208` for the gate's floor. ⚑ *2026-11-22: GAP-29's wait is discharged on `bin/chirality` and rests on `E243`'s gate landing; PRB-113's is discharged by `E242`. The waits are `N54` and `E331` (check 5 and provenance), `E207` (the label sums), `E216`, `K19` (`E244`), `KC17` and `E208`. The module: the SPEC puts `KeyIx`, `with-root` and `E216`'s `Node`, `derive-node` and `derive-key` in one `lib/crypto/keyix.chiral`, and this design agrees. `kr` kept in its module puts `with-root` there; `with-root` builds the root `Node`, so `Node`'s constructor is visible there; a separate `Node` module importing `keyix` is a cycle. An `N54` form letting a kept constructor reach one named module would widen who builds a `Node`, and this row asks `N54` for no such form. `E216`'s "beside `E214`'s module" (`docs/arcs/parts/crypto-primitives-K35.md:312`) reads as the same file.*
- **Size:** M. A `lib/crypto/` module of about 60 lines (the sum, the
  introduction, the exits), by Q1's head at 20 lines plus `E207`'s module form;
  a gate of about 150 lines and eight fixtures of about 20 lines each, sized
  by `K27`'s gate (`docs/arcs/parts/crypto-primitives-K27.md:272-288`); the
  census at about 150 lines, unmeasured until the SPEC picks its carrier. The gate is a native judge on
  `E208`'s floor, since no new gate is written in shell (`records/author-calls.md:546`).
- **Rows this run would add, and did not:**
  - [[arcs/lowering-and-emit-arc]]: lowering at a constructor over an erased
    variable, `(Key (kd i d))`, and at a concrete data-term index in a
    signature; the row `K27`'s question 7 already owes; and at an inner root's callback that uses an outer root's output (§4, Shape A's costs); ⚑ *2026-11-22: the first, the second and the inner-root case lower now (Q5, Q9, r2a, r2b) and no row is owed for them; the concrete-term record field (Q10) stays owed outside `E243` (`docs/arcs/parts/crypto-primitives-K27.md:251`, CP-81);*
  - the language lane: GAP-28's export control and PRB-113's `linear-ty` call,
    both suggested there, neither rostered; ⚑ *2026-11-22: GAP-28 is `enforcement/N54`; PRB-113 is FIXED by `E242`;*
  - [[arcs/enforcement-arc]]: PRB-112's import scope, beside `enforcement/N46`; ⚑ *2026-11-22: rostered as `enforcement/N53`, `E331`;*
  - a GAP-29 note: a record field indexed by its own record's parameter loads
    and lowers (Q12);
  - a `doc-audit` of [[banks/erasure]]: shard B and §5 item 5 read E171 as
    unbuilt (`docs/banks/erasure.md:79`, `:250`), against
    `docs/definitions/status-ledger.md:192`;
  - a condition on `key-custody/KC17`: the opened key is handed to a callback
    generic in its brand, ⚑ as `E216`'s `(Node i)`.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K4` (`E206`), `K17`, `K19`,
  `K23` (`E207`), `K27` (`E212`), `K33`, `K44`, `K50`;
  [[arcs/key-custody-arc]] `KC17`; [[banks/erasure]].
