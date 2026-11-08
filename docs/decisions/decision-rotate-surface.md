---
node: decision-rotate-surface
layer: decision
related: [decision-bits-op-names, decision-primitive-with-consumer, arcs/parts/emitted-speed-X8, arcs/parts/crypto-primitives-K66, arcs/parts/crypto-primitives-K71, arcs/emitted-speed-arc, goals/emitted-speed, design-principles, working-discipline, records/author-calls, records/findings]
status: settled
updated: 2026-11-07
---

# Decision: the rotate has one surface, `E245`'s `rotl` and `rotr` at `Bits`, and `I64` keeps none

Derived 2026-11-07 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for F1 of the `emitted-speed/X8` design audit
(`docs/arcs/parts/emitted-speed-X8.md:443-448`), which no register row in
`records/author-calls.md` carries. The derivation is the design's §7 at
`:533-608`, re-stated here with each citation read against the tree at
`4c7d05d6`, on files with no uncommitted hunk. The adversarial check ran in the
same run and revived no option; the author keeps a veto.

## 0. The fork

`records/author-calls.md:668` was ruled 2026-10-14 to (a): "The `Bits n` family
owns the 64-bit rotate as one of its operations". `E245` types `rotl` and
`rotr` at `(Bits n)` and rotates "by the least non-negative residue mod n"
(`docs/elements/catalog.md:676`). `E247` lowers them, "rotl and rotr are rol and
ror at both widths" (`:678`), and lists "an `I64` rotate extern" among its
non-goals (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:38`).
`crypto-primitives/K71` decision 18 leaves to X8's revisit "whether `I64` keeps
a rotate extern beside the family" (`docs/arcs/parts/crypto-primitives-K71.md:361`).

The question F1 asks: with the family naming the rotate and lowering it at 64
and 32, does `I64` keep a rotate of its own, `rotli` and `rotri`, beside it?

| | option |
|---|---|
| (1) | `I64` keeps `rotli` and `rotri` as externs taking any count, lowered onto `E247`'s `op-bits` constructor, and X8 is redesigned to that surface |
| (1') | (1), with `K66` decision 3's closed pure count rule laid on the `I64` count |
| (3) | `rotli` and `rotri` as prelude defs over the views, `(bits->i64 (rotl (i64->bits x) n))` |
| (2) | no `I64` rotate: X8 closes, `C1` and `C2` read as operations `E245` names, and `C35` reads as X8 decision 5 reads it |

(1') and (3) were written down nowhere before the reconcile run.

## 1. The ground

- **`:668`'s subject.** The ruled row is "Which row builds the 64-bit rotate
  the permutation module calls", on the ground that "the rotate is an operation
  on a spelled-width value" (`records/author-calls.md:668`). It is cited here
  for that subject alone. The instruction's constructors and encoders are
  `E247`'s, and the `I64` surface is outside the ruling's words.
- **`K66` decision 3** (`docs/arcs/parts/crypto-primitives-K66.md:236`). A shift
  or rotate count at `Bits` is a closed pure term. Its cost, in its words: "a
  def that takes a count as a parameter cannot hand it to a shift or rotate".
  What it does not reach: "`I64`'s own shifts take any count, so
  `(i64->bits (shl (bits->i64 x) k))` moves a lane by an open `k` through the
  views; the rule holds for operations at `Bits`, and closing the views is the
  label's (`K68`)".
- **`K66` decision 4** (`:237`) defers a run-time public count, such as a loop
  index, to `crypto-primitives/K68`'s label.
- **`:626` expansion 4** puts "a secrecy label on bits, so a secret cannot drive
  a branch, an index or a variable-time operation" on the family
  (`records/author-calls.md:626`).
- **[[decision-bits-op-names]].** `load-extern` refuses an extern naming a
  `Bits` operation, so an `I64` rotate would be spelled `rotli` and `rotri`
  (`docs/decisions/decision-bits-op-names.md:111-115`). Its `:138`, "X8 owes
  `rotli` and `rotri` for its `I64` rotates", stands under its §5, "What it
  leaves open" (`:132`). Its fork at `:17-22` names X8's *planned* `I64` `rotl`
  as a collision case, and whether `I64` keeps a rotate was outside that fork.
- **[[decision-primitive-with-consumer]]** rejects "A primitive minted alone,
  with no named consumer." (`docs/decisions/decision-primitive-with-consumer.md:100`).
- **The consumer census, measured 2026-11-07.** `grep -rnwE
  'rotl|rotr|rotli|rotri|rotl32|op-rot|x-rol|x-ror'` over `lib` and `prog`, in
  `.chiral`, `.port` and `.prog` files, finds `rotl32` at
  `lib/crypto/chacha.chiral:28-29` and its four calls in `qround` at `:76-79`,
  and nothing else. A grep for `rot` as a word prefix adds the AVL rotations of
  `lib/prelude/map.chiral:46-83`, which turn no word. `crypto-primitives/K2`'s
  lanes are `Bits 64`
  (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:18`, `:25`), and
  ChaCha20's rotate moves onto `Bits 32` (`crypto-primitives-K71.md:361`). The
  tree names no consumer of an `I64` rotate.

## 2. Eliminations

| option | removed by |
|---|---|
| (1) | **No consumer.** [[decision-primitive-with-consumer]] refuses a primitive minted alone (`:100`). X8's own call priced its names as landing "ahead of a built consumer" against `K2` (`docs/arcs/parts/emitted-speed-X8.md:295-298`), and `K2` now reads `Bits 64` through `E205`. ChaCha20 gains nothing from a 64-bit rotate, since `rotl32` stays at four operations (`X8.md:290-294`), and its rotate moves onto `Bits 32`. The census in §1 finds no other. **P4's predicate** (`PRINCIPLES.md:127-129`): the well-behaved shape is the default, "and the risky shape the one you opt into loudly". A rotate by any count sits outside decision 3, whose text names the `I64` route through the views as the one it does not reach (`K66.md:236`), and outside the secrecy label `:626` expansion 4 puts on `Bits`. (1) gives that shape the plain spelling. **Proper or not at all** (`.planning/protocol/reconcile.md:119-124`). The one use for a count decision 3 refuses is a public run-time count, which decision 4 (`K66.md:237`) defers to `K68`'s label. An `I64` rotate serving that use now stands in for the label |
| (1') | Two spellings for one operation with one behaviour. The regularity test asks whether a surface form looks "different only where it behaves different" (`docs/definitions/design-principles.md:115-116`), the line [[decision-bits-op-names]] used to remove its own option (d) (`decision-bits-op-names.md:91`). (1') also keeps (1)'s missing consumer |
| (3) | Unconstructible. Decision 3 prices it in its own words, "a def that takes a count as a parameter cannot hand it to a shift or rotate" (`K66.md:236`), so a `rotli` def taking `n` is refused at load |

## 3. The surviving option, (2)

`I64` keeps no rotate. The rotate's one surface is `E245`'s `rotl` and `rotr` at
`Bits`, lowered by `E247`, and X8 mints nothing.

| test | (2) |
|---|---|
| goal condition 6 (`docs/goals/emitted-speed.md:115`) and requirement 6's first half (`docs/arcs/emitted-speed-arc.md:292-296`) | both ask for a rotate a program can write. `E245` names it (`catalog.md:676`) and `E247` emits `rol` and `ror` at 64 and 32 (`:678`). Both ledger rows read `design` (`docs/elements/ledger.md:498`, `:500`), so until they build, `C1` and `C2` read under the requirement's second half (`emitted-speed-arc.md:296-298`) as rows scheduled by name under another condition |
| `docs/definitions/working-discipline.md:134-142` | an idiom recognized in the emitter is "an implementation detail underneath a named primitive". `C35` reads beneath `E245`'s names, as X8 decision 5 (`X8.md:311`) read it beneath X8's own |
| `records/author-calls.md:668` (a) | (2) is the ruling's own placement: the rotate is the family's operation, and no second row owns it |
| `decision-bits-op-names.md:111-115` | the load refusal of an extern naming a `Bits` operation stands, and (2) adds no extern for it to meet |
| `E189`'s `mulhi` and `mulhu` | they stay `I64` externs because they have no `Bits` counterpart (`decision-bits-op-names.md:102-103`). The rotate has one |

## 4. Precedent

Read under `docs/decisions/decision-inspiration-policy.md`. FD-135
(`records/findings.md:4431`) items 1 and 2 (`:4434-4435`): Cryptol and Jasmin,
the two pinned languages with a word type beside a separate integer, keep their
bitwise operations at words only. Jasmin's logical right shift is word-only too
(JASMINOPS:83), while its left and arithmetic shifts take an `op_kind` shared
with `int` (JASMINOPS:84-85). ⚑ 2026-11-08, corrected by FD-173
(`records/findings.md:5540`): the FD-135 pins did cover a rotate (CRYPTOLPRELUDE:888,
JASMINOPS:86-87), and FD-173 pins the rest. Rust's `i64::rotate_left` casts to `u64`
and back, no precedent; Zig's `std.math.rotl` refuses a signed integer at compile
time; Cryptol's `<<<` takes any finite sequence and never `Integer`; Jasmin's
`#ROL` takes machine words only, the closest precedent, though Jasmin words also
add. The verdict stands on the tree's own grounds, as §3 says.

The audit's nearest case, Rust's `i64::rotate_left` beside `u64::rotate_left`
(`X8.md:526-528`), is pinned since at FD-173 (RUSTINTMAC:458): `i64::rotate_left`
casts to `u64`, rotates, and casts back, so Rust keeps one rotate and spells it on
both types. The verdict leans on it in neither direction. FD-135 item 3 (`:4436`) pins Rust's bitwise and shift
operations on every signed and unsigned width (RUSTOPSBIT:395, RUSTOPSBIT:518).
That is Rust's integer types doubling as its bit patterns, the assumption
`:626` refused when it put bit patterns on `Bits` and signedness in the
operations. A rotate on Rust's `i64` rests on that assumption, so it does not
transfer.

## 5. The adversarial check

Five revivals tried, each against the note's own ground. None held.

1. *The `I64` shifts stay beside the family, so regularity asks for an `I64`
   rotate.* The shifts stayed as an existing surface renamed in place, 395
   uses measured (`decision-bits-op-names.md:117-119`). That note mints no new
   `I64` bit operation, and it leaves the future of `I64` bit-pattern code to
   its own rows (`:143-144`). The regularity test asks one spelling per
   operation, which (1') fails.
2. *`E189` earned `I64` externs from condition 6 alone.* `mulhi` had no other
   name. Condition 6 is met for the rotate by `E245`.
3. *The compiler's own blob as consumer.* It "uses no `Bits` operation"
   (`crypto-primitives-K71.md:363`), and the census in §1 finds no rotate in
   it. A later consumer with a literal count reaches `rotl` through the views.
4. *The views' cost.* `K71` decision 12 (`:355`) makes a view "a TAL
   instruction, so it is typed and costs its load and store", a pair an `I64`
   rotate would save. No workload and no consumer exercises it, so reconcile
   step 5 has nothing to measure and the cost decides nothing.
5. *`decision-bits-op-names.md:138` read as settled text.* That note's ruling
   is its §0 fork (`:15-36`) and §4 survivor (`:97-115`). §5 (`:132`) lists
   what it leaves open, and `:138` is one entry there.

## 6. Consequences and what it leaves open

- **X8 is closed with nothing minted.** Its frontmatter reads `status: closed`
  (`docs/arcs/parts/emitted-speed-X8.md:8`) and its roster cell reads `closed`
  and `unminted` (`docs/arcs/emitted-speed-arc.md:334`). Findings F2 to F5
  (`X8.md:469-484`) fall with the row. The moves left to the session are listed
  at `X8.md:609-626`: requirement 6's 32-bit lane, the needed-and-unrostered
  rows at `crypto-primitives-K66.md:305` and `crypto-primitives-K71.md:474`
  that this outcome discharges, and the `E115` slot at `docs/elements/ledger.md:362`.
- **`decision-bits-op-names.md:138` now names an owed item with no subject.**
  X8 owes no `rotli` or `rotri`. The refusal at `:111-115` stands, so
  `(extern rotl …)` is still refused at load, and `:113-114`'s spelling reads as
  the form an `I64` rotate would take if one were ever admitted. The pointer at
  `:138` leads here.
- **A later `I64` rotate consumer re-opens this note, and that is the author's**
  (`.planning/protocol/reconcile.md:45`, a settled note). It would have to
  bring what (1) lacked: a named consumer, and a reason `rotl` through the views
  cannot serve it. Two reasons exist in the tree's terms. A run-time count is
  `K66` decision 4's, deferred to `K68`'s label (`K66.md:237`), and a rotate at
  `I64` that carries it ahead of the label is the stand-in §2 removed. A
  measured cost of the views' load and store on a named workload (`K71.md:355`)
  is the measurement check 4 found absent. It would also meet P4 against an
  any-count rotate outside decision 3 and the secrecy label, and the
  regularity test against a second spelling. Its spelling would be `rotli` and
  `rotri` (`decision-bits-op-names.md:113-114`), lowered onto `E247`'s
  `op-bits` as (1) wrote.
- **The author's veto.** A veto supersedes this note and returns F1 to X8's
  revisit (`X8.md:443-448`). There is no register row to rule.
