---
node: decision-bits-op-names
layer: decision
related: [records/author-calls, records/findings, arcs/crypto-primitives-arc, crypto-primitives-K66, goals/readable-surface, design-principles]
status: settled
updated: 2026-10-14
---

# Decision: the `Bits n` operations keep their names, and the colliding `I64` externs take the `i` suffix

Derived 2026-10-14 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:737`. The adversarial check ran 2026-10-14 and
held, with corrections applied; the author keeps a veto.

## 0. The fork

E245 adds sixteen operations, twenty-one names with the views and conversions, at `Bits n` under the names `K66` decision 6 gives
them (`docs/arcs/parts/crypto-primitives-K66.md:239`). Six of those names,
`bxor`, `band`, `bor`, `shl`, `shr` and `sar`, are already `I64` externs
(`lib/prelude/prelude.chiral:67-72`). What does a name mean when both families
want it, and what happens when a later extern binds a name the `Bits` table
holds, such as `emitted-speed/X8`'s planned `I64` `rotl`?

Options, with the ones no document wrote down:

| | option |
|---|---|
| (a) | shared names, the application dispatched on its first operand's type, with F3's annotation price at a `let` or `case` operand (the E245 SPEC, §2 at `:119-142`) |
| (d) | (a), with a `Bits`-qualified spelling also admitted for each shared operation |
| (e) | shared names with complete resolution: a `let` or `case` first operand is inferred, and the `I64` path re-checks it when inference fails |
| (e') | the three bitwise names shared, as (a) or (e); the three shifts distinct |
| (b) | six distinct names for the colliding `Bits` forms, the `I64` externs unchanged (the row's (b)) |
| (b') | every `Bits` operation carries a mark, all sixteen; every `I64` name stays plain |
| (c) | the `Bits` family keeps decision 6's twenty-one names; each `I64` extern whose name the `Bits` table holds takes the `i` suffix, as the compares at `prelude.chiral:64-66` already do; `load-extern` refuses an extern naming any `Bits` operation |

All seven are proper in the sense of the protocol: each is a complete answer.

## 1. The ground

- **FD-135** (`records/findings.md:4431`). Four of five languages share a
  bitwise or shift name between a word and a second integer family and resolve
  it by type: Cryptol and Haskell by class, Jasmin by an `op_kind` written into
  the node, Rust by a trait on the left operand. F\* qualifies by module. Every
  sharing language records the choice in the elaborated program, which E245
  step 1 supplies. Item 7: no source states a price like F3's. Items 1 and 2:
  Cryptol and Jasmin keep xor, and Jasmin the logical shift, at words only.
- **The SPEC.** F2 and F3 (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:507-516`):
  a shared operation whose first operand is a `let` or `case` of `Bits` type is
  refused *"type mismatch"* against `I64` until annotated (row L1). The shared
  set is read off `sig-prims` (`:139-142`, step 3 at `:312-322`), and checking
  an operand twice is priced as doubling per level of a nested chain
  (`:143-145`). The audit at `:557-569`: steps 1, 2 and 4 read the same under
  any answer. ⚑ *These line cites read the E245 SPEC before its revisit (`379e3702`); its §7 removed the shared dispatch they describe.*
- **The later extern.** `load-extern` refuses a name only when `sig-prims`
  holds it (`lib/module/loader.chiral:474-475`); the `Bits` table lives outside
  `sig-prims`, and `infer-prim` reads `sig-prims` first (SPEC `:312`).
- **The kernel.** `infer` has arms for `let` (`lib/typing/kernel.chiral:836`,
  `infer-let`) and `case` (`:845`, `check-case` with no want); `check-body`
  sends both to their check forms (`:970`, `:976`), which is why their check
  against `I64` differs from infer then subtype.
- **K66 decision 3** (`crypto-primitives-K66.md:236`): a shift or rotate count
  at `Bits` must be closed and pure; `I64`'s own shifts take any count, the
  route the decision names as outside its reach.
- **`:626`**, ruled: the spelled-width family exists so a bit pattern is a
  `Bits` value and a width mismatch is a type error, removing CERT INT17-C's
  short-spelling confusion; signedness lives in the operations; the session
  spells the names.

## 2. The principle and goal test

- **P4, the predicate** (`PRINCIPLES.md:125-128`): the well-behaved shape is
  the low-ceremony default, and the risky shape the one opted into loudly.
  **Its limit** (`:133-142`): where a conservative check cannot see safety, the
  tax lands on safe code. `docs/goals/readable-surface.md:17-21` cites that
  limit as the failure the goal exists to avoid.
- **Regularity**, the bridge from P4 to the reader's side (`PRINCIPLES.md:14-16`):
  `docs/definitions/design-principles.md:121-122`, *"make chirality behave as it
  looks"*, and `docs/goals/readable-surface.md:22-24` and condition 4 (`:50`),
  *"One shape, one meaning"*: things that behave differently look different.
  Condition 4 is observed on file kinds, syntax and the error vocabulary only,
  so it is cited as direction; the test is `docs/definitions/design-principles.md:22-27`,
  whose `==` disease is a comparison whose meaning depends on the operands' types.
- **UNS-55's direction** (`records/lenses/unspoken.md:759`, open, read as
  direction only): what may be produced is produced only at its declared place.

## 3. Eliminations

| option | removed by |
|---|---|
| (a) | **P4.** F3 lays an annotation on the safe family's `let` and `case` operands and prints a mismatch wanting `I64`. The limit at `PRINCIPLES.md:133-142` covers a check that cannot see safety; this one can (`kernel.chiral:836`, `:845`) and declines because the spelling is shared, and (c) carries no such tax. The SPEC's reason at `:143-145` is a reason for F3 inside (a), and none for (a) over the others. **The later extern.** The shared set grows at load (SPEC `:139-142`), so an `I64` `(extern rotl …)` moves `rotl` from the `Bits` rule to the dispatch, and `Bits` code with a `let` first operand to `rotl`, accepted before, is refused after, by a declaration in another file. **Regularity.** `shl`, `shr` and `sar` look alike at both families and carry decision 3's count rule at `Bits` only (`K66.md:236`), against `readable-surface.md:22-24`. That is the regularity test's `==` disease (`design-principles.md:22-27`): a shared name whose meaning depends on its operands' types. F3's annotation is also the noise `design-principles.md:82-85` names, an annotation forced by weak inference. **Precedent.** FD-135 item 7 finds no price like F3; the sharing languages resolve completely, and their shared shift carries one rule at every instance (`RUSTOPSBIT:518`, Haskell's `Bits` class at `GHCBITS:89`), the assumption decision 3 refuses at the count |
| (d) | Two spellings for one operation, against `docs/definitions/design-principles.md:115-116`, *"look different only where it behaves different"*: the qualified spelling is F3's annotation respelled (`PRINCIPLES.md:133-142`; `docs/goals/readable-surface.md:17-21`), and the shared spelling keeps every failure of (a) |
| (e) | Removes F3, and falls on shift regularity. The shifts still look alike and behave differently under decision 3, the regularity test's `==` disease (`design-principles.md:22-27`; `readable-surface.md:22-24`, with `:50` as direction, since condition 4 is observed on file kinds, syntax and the error vocabulary only), and the precedent behind sharing does not transfer for them, since each sharing language's shift carries one rule per instance. Its `I64` fallback re-checks a `let` or `case` first operand, the second check the SPEC prices at `:144-146` |
| (e') | Two naming rules where (c) has one (`design-principles.md:115-117`, a reader generalizes a surface form from one example): a reader must know which three are shared to know whether a name serves one family. The bitwise three behave differently too: width (`Bits 32` against `I64`) and `records/author-calls.md:626`'s expansion 4, the secrecy label on `Bits`, set them apart from the `I64` forms. The three shared names keep (a)'s F3 or (e)'s re-check, for nothing (c) lacks |
| (b) | **The later extern.** The next collision is `rotl`: X8's `I64` rotate against the `Bits` `rotl` that E205 reads (`K66.md:239`, SPEC audit `:562`). Renaming the `Bits` side again moves a name E205's SPEC is written against; renaming the `I64` side makes the rule depend on which family named first. Either way the naming rule stops being one rule (`design-principles.md:115-117`, a reader generalizes from one example; `readable-surface.md:50` as direction, condition 4 being observed on file kinds, syntax and the error vocabulary only) |
| (b') | Regular, and inverts **P4's predicate**, read by its own spelling-level example (`PRINCIPLES.md:144-147`): the mark goes on the risky case, and the default stays downhill. The risky shape here is `I64` bit operations, outside decision 3's reach (`crypto-primitives-K66.md:236`), while `records/author-calls.md:626`'s expansion 4 puts the secrecy label on `Bits`. (b') marks all sixteen `Bits` operations at every use and leaves the plain spelling to `I64` bit-pattern code, the shape `:626` replaced. (c) reuses the one family mark an `I64` extern carries today (`lib/prelude/prelude.chiral:64-66`, three of sixteen); (b') coins one. FD-135 items 1 and 2, where Cryptol and Jasmin give the bitwise names to words, are supporting only |

## 4. The surviving option, (c)

- The `Bits` family keeps decision 6's twenty-one names. `K66`, E205's SPEC and
  E245's steps 1, 2 and 4 stand unchanged.
- The six colliding `I64` externs take the `i` suffix of `=i`, `<i` and `<=i`:
  `bandi`, `bori`, `bxori`, `shli`, `shri`, `sari`. `mulhi` and `mulhu` have no
  `Bits` counterpart and keep their names. The `Op` sum keeps its constructors
  (`docs/decisions/decision-display-numerics.md:28-29` names constructors, as
  `op-eqi` already stands behind `=i`); only the surface strings in
  `lib/prelude/prelude.chiral:43-51` and `lib/lowering/tal/erase.chiral:95-110`
  move.
- No name serves two families, so there is no dispatch and no F3: a `let` or
  `case` of `Bits` type is an ordinary operand, and a plain `bxor` applied to an
  `I64` is refused by the `Bits` rule's mismatch (SPEC R14).
- **The later extern.** `load-extern` refuses an extern whose name the `Bits`
  operation table holds, beside its `sig-prims` refusal at `loader.chiral:474-475`,
  with a named reason. A `(extern rotl …)` is refused at load, and X8's `I64`
  rotates are spelled `rotli` and `rotri`. The `Bits` operations then have one declared
  place, the kernel table, and no extern produces one (UNS-55's direction).

**Measured, 2026-10-14.** `grep -row` over `lib`, `prog` and `tools` for the six
names as words, in `.chiral`, `.port` and `.prog` files: 395 matches
(`band` 121, `shr` 99, `shl` 64, `bor` 50, `bxor` 34, `sar` 27), plus 80 word
matches in `tools/**/*.sh` (embedded programs and `grep -cF`-guarded mutation
needles, e.g. `tools/test/crypto.sh:293-298`). It is an upper bound: it counts
comments and prose. The rename crosses the compiled compiler,
since `bin/chirality-bin` is built from the source whose `erase.chiral:95-110`
maps these strings, so the binary that compiles the renamed source must map the
suffixed strings first. The end state holds no alias; the order is the SPEC's.
(b) and (b') are cheaper in code, since both leave the `I64` externs as they
are. Cost decided no elimination: each one above names the principle line,
constraint or measurement that removed it (reconcile step 7,
`.planning/protocol/reconcile.md:79-83`), and a trade of regularity against
concision goes to regularity (`docs/definitions/design-principles.md:111-112`).

## 5. What it leaves open

- The E245 SPEC is amended at step 3: no shared dispatch, twenty-one names in
  `base-senv`, R3, R13, L1, A4, MD1 and MD2 rewritten or gone (audit `:557-561`),
  plus the rename with its order across the binary and the load refusal with its
  red row. Step 3's re-audit follows.
- `emitted-speed/X8` owes `rotli` and `rotri` for its `I64` rotates, by its own revisit. ⚑ *2026-11-07: discharged with no subject; X8 closed and `I64` keeps no rotate, [[decision-rotate-surface]].*
- The suffix's exact spelling is the session's, derived from `:64-66`, and sits
  under the author's veto with the rest of this note. One reading it invites:
  `mulhi` and `mulhu` sit beside `Bits`' `ltu` and `lts`, so `shri` and `sari`
  can be read as signedness letters.
- Crypto code that writes `I64` bitwise operations today is renamed with the
  rest or moves to `Bits` under its own row; this note decides neither.
