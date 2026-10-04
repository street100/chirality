---
row: crypto-primitives/K33
arc: crypto-primitives
title: the position declaration and the forwarding-path refusal: each module states one of `.planning/REACH-MODEL.md` §11's five position classes, and something shows the per-hop and per-parcel entry points reaching no public-key call. The same shape as `K17`, for requirement 7 instead of 6
kind: law
origin: new
req: 7
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K33: the position declaration and the forwarding-path refusal: each module states one of `.planning/REACH-MODEL.md` §11's five position classes, and something shows the per-hop and per-parcel entry points reaching no public-key call. The same shape as `K17`, for requirement 7 instead of 6

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every crypto module states where on the path it may run, and a
  build-time check shows that no entry declared per hop or per parcel reaches a
  public-key operation by any route, direct or through helpers.
- **Serves:** requirement 7 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:145-161`), "Every primitive carries its
  position on the path, and no asymmetric operation is reachable from a per-hop
  or per-parcel position." Its observable (`:150-153`): "each module declares
  one of §11's five position classes, a gate shows the per-hop and per-parcel
  entry points reaching no public-key call". The amendment at `:154-161` adds
  **off-path** for a module whose consumers are install, boot and login. CP-23
  (`records/crypto-primitives.md:220`) amended the per-layer costs at `:161`
  and left the observable unchanged. The wire-budget clause of the same
  observable is `K34`'s (`docs/arcs/crypto-primitives-arc.md:249`).
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-04. Citations into `.planning/REACH-MODEL.md` are session-tier,
and this design rests on them only where marked (ST).

- **Bank:** no bank names a position on the path. The bundle's twelve banks
  name `position` only as a binder position (`docs/banks/erasure.md`, shard B)
  or as a module's port set (`docs/banks/capability.md`). The concept is
  requirement 7's and §11's alone, so no bank is built for it here: the row
  declares a frequency class and checks reach, and both halves have homes
  below.

### The classes the declaration reads

| what exists | where | rung | reached by |
|---|---|---|---|
| five path classes with their frequency: per pairing "once per relationship, ever", per ceremony "once per route, until rotation", per message creation "once per message", per hop "once per hop per message", per parcel "every parcel" (ST) | `.planning/REACH-MODEL.md:507-513` | DESIGNED | requirement 7 |
| the axis: "no public-key operation sits on the forwarding path" (ST) | `.planning/REACH-MODEL.md:504-505` | DESIGNED | requirement 7 |
| public-key work is admitted at pairing and ceremony alone (ST) | `.planning/REACH-MODEL.md:509-510` | DESIGNED | `K10`, `K12` |
| a primitive table that gives some modules two classes: the KEM "per pairing, per ceremony", the KDF "per creation and per hop" (ST) | `.planning/REACH-MODEL.md:518`, `:520` | DESIGNED | none |
| positions the table uses outside the five: the signature "per claim", entropy per identity (since narrowed by E215), the constant-time judgment "a compile-time property" (ST) | `.planning/REACH-MODEL.md:522-524` | DESIGNED | none |
| off-path, with a stated frequency, for install, boot and login | `docs/arcs/crypto-primitives-arc.md:154-161` | DESIGNED | requirement 7 |

### The consumers already designed that read the position

| consumer | what it reads | where |
|---|---|---|
| E215 law 3 | "A draw is reachable only from a per-pairing, per-ceremony, per-open or off-path position, and from none of per-message, per-slot, per-hop or per-parcel. Read against `K33`'s position declaration." | `docs/arcs/parts/crypto-primitives-K18.md:288-290`; Q6 DEFERRED to this row at `:313` |
| E215's gate | "a per-hop entry reaching a draw, refused under `K33`", and the mutant "a per-parcel entry that draws" | `docs/arcs/parts/crypto-primitives-K18.md:354-358` |
| E215's consumer table | draws per open of a link key (`K30` R2) and per custody open; cover selection per slot, zero draws | `docs/arcs/parts/crypto-primitives-K18.md:253`, `:256`, `:259` |
| E214's two exits | one hands an output's bytes out, one takes received bytes in at a brand and a label; both are entries of a keyed, symmetric module | `docs/arcs/parts/crypto-primitives-K36.md:238` |
| E214's check carrier | "a source scan ... or a signature walk over the loaded blob, is the SPEC's to measure. `K17` and `K33` are the same shape and unminted, and this row takes no position for them" | `docs/arcs/parts/crypto-primitives-K36.md:244` |
| `K47`'s per-packet work | on a lossy link each packet opens its own 12-round duplex session from key, direction and counter; a ceremonial route's per-hop key material is re-derived from the route key and the counter | `docs/arcs/parts/crypto-primitives-K47.md:338`, `:144` |

### The modules that would declare

| what exists | where | rung | reached by |
|---|---|---|---|
| three crypto modules, all symmetric: ChaCha20, Poly1305, Keccak-p | `lib/crypto/chacha.chiral`, `lib/crypto/poly1305.chiral`, `lib/crypto/keccak-p.chiral` (listed 2026-10-04) | built; Keccak-p building as E205 | phase 31 and phase 38 |
| no public-key module: the KEM, the signature and the PAKE are open rows | `docs/arcs/crypto-primitives-arc.md:210`, `:211`, `:213` | none | none |

### The checking machinery

| what exists | where | rung | reached by |
|---|---|---|---|
| the syntactic call graph: for each `def`, every symbol its body names | `scan-calls`, `lib/module/sig-derive.chiral:100`, described at `:47-50` | SEEDED | nothing; no root imports `module/sig-driver`, `module/sig-derive` or `typing/row-infer` beyond each other (grep 2026-10-04) |
| the transitive closure from one def to a set of leaf names, with a fuel bound that terminates it | `irow` and `infer-row`, `lib/typing/row-infer.chiral:111`, `:135` | SEEDED | nothing; no phase gates it |
| the module extent: the resolver writes `(end-module "<key>")` after each module in the blob | `bin/chirality-resolve.sh:257`; the loader reads it at `lib/module/loader.chiral:121` | IMPLEMENTED | every compile |
| a top-level reader returning the blob's forms | `read-all-str`, `lib/surface/sexp.chiral:272` | IMPLEMENTED | the compiler |
| the effect row: set containment over port crossings, three refusing rules with no caller | `lib/typing/effects.chiral`; `docs/definitions/status-ledger.md:222` | SEEDED | nothing; E39 is enforcement/N25 |
| the row's leaves are crossings: an extern is a port iff an arrow in its type is effectful | `prim-is-port`, `lib/module/sig-derive.chiral:32` | SEEDED | nothing |
| the one-bit membrane: a `->` body applying a `=>` callee is refused | E171, `docs/definitions/status-ledger.md:192` | ENFORCED | phase 36 |
| a data-term index refuses a mismatch at load, and a def naming a concrete index does not lower | GAP-29, `records/lenses/gaps.md:397-408` | load only | none in `lib/` |
| a constructor is visible to every importer, so no module can keep a witness to itself | GAP-28, `records/lenses/gaps.md:383` | open | none |
| a module names another's defs without importing it, by blob order | PRB-112, `records/lenses/problems.md:1574` | open | none |
| every new gate is written in chirality on the judge floor | `records/author-calls.md:546`; E208 at `docs/elements/ledger.md:479`, state `design` | DESIGNED | none |

### Probes, 2026-10-04

Six scratch roots compiled with `bin/chirality compile` in the scratchpad and
deleted afterwards.

| # | probe | result |
|---|---|---|
| P1 | `infer-row` over a hand-built call graph: `hop-open` reaches a duplex and a hash, `bad-hop` reaches a KEM decapsulation through a helper, `ceremony` reaches a KEM encapsulation; the leaves are the two KEM names | compiles to 57,720 bytes and runs, exit 110: rows of size 0, 1 and 1. The closure is native today and finds the transitive reach |
| P2 | `(data Pos () ...)`, `(data At ((p Pos)) (at))`; a KEM entry taking `(At p-cer)` handed a hop entry's `(At p-hop)` | `load: type mismatch` |
| P3 | the same hop entry building its own witness, `(kem (at) x)` | loads; fails to lower, `call target not lowered: hop-open`. The witness is forged at will, and the concrete index stops the lowering (GAP-29) |
| P4 | a position capability as a `porttype` minted by an extern with no binding | `extern does not lower: cer-drop`. A capability needs a lowering binding for its mint before anything can hold it |
| P5 | one root importing `module/sig-derive` and `typing/row-infer` together | compiles to 459,128 bytes and runs. The clash `lib/module/sig-driver.chiral:16-19` warns of no longer occurs |
| P6 | the full census over parsed source: `read-all-str`, then `scan-calls`, then `infer-row` with the KEM decapsulation as the one leaf, from four roots | exit 242, which is 1010 mod 256: `hop-open` 0, `bad-hop` 1, `ho-hop` 0, `router` 1. `ho-hop` applies a function parameter and `router` passes it the KEM, so the closure from `ho-hop` alone misses a call made through a parameter |

## 3. The delta

What §2 holds: the classes on paper (ST), a native call graph and closure that
run (P1, P5, P6), the module extents in every blob, and the judge floor
designed. What is missing:

1. **No declaration.** No module states a position, and no type names one.
2. **No rule between declarations.** §11 lists what may sit at each class and
   gives some modules two classes (`.planning/REACH-MODEL.md:518`, `:520`, ST),
   while the observable asks each module for one. Nothing says which callee a
   caller at a given class may reach.
3. **Classes without a home.** E215 reads per open and per slot
   (`docs/arcs/parts/crypto-primitives-K18.md:288-290`), and §11's table holds
   per claim (`:522`, ST). None of them is one of the six.
4. **No census.** The closure exists and has no caller. It reads a hand-built
   graph, does not split the blob by module, has no leaf set drawn from
   declarations, and misses a call through a parameter (P6).
5. **No gate.** Nothing refuses, and nothing would redden on a mutant.

The refusal has nothing to refuse today: no public-key module and no
forwarding-path module exists in `lib/`. The gate's evidence until they land is
its mutants.

**Verdict:** a real delta.

## 4. The shapes

The claim is about every path reaching an entry point. Four forms carry it.

### Shape A: a position index each entry takes

- **Form:** `(data Pos () ...)` and a witness `(At p)`. A public-key entry
  takes `(At p-cer)` or `(At p-pair)`; a hop entry holds `(At p-hop)`.
- **Costs:** a witness threaded through every path entry. Every public-key
  entry names a concrete index, which does not lower (P3, GAP-29).
- **Forbids:** handing a hop's witness to a ceremony entry, at load (P2). It
  forbids nothing else. The hop entry builds the witness it needs (P3), since
  no module can keep a constructor to itself (GAP-28), and an unindexed helper
  between the hop entry and the KEM breaks the chain. The refusal reaches the
  honest mistake and misses the transitive one the observable names.

### Shape B: a declaration per module and a census over the resolved blob

- **Form:** a closed sum `Pos` of six classes and a record
  `(data PosDecl () (pos-decl (key Str) (at Pos)))`. Each crypto module holds
  one `(def <name> PosDecl (pos-decl "<its key>" <class>))`. A `.port` holds no
  `def` (`docs/decisions/decision-program-kinds.md:137-140`), so a port is
  declared by the `.chiral` module that owns its contract, by key; the entropy
  port is declared in E215's module. A native judge on E208's floor reads the
  resolved blob of every root, splits it by `(end-module ...)`, reads the
  declarations, builds `scan-calls`, and runs the closure from every `def` in a
  module declared creation, hop or parcel. It refuses when the closure reaches
  a `def` in a module declared at a rarer class, and names that `def` and the
  path's root.
- **Costs:** the judge, about 120 to 180 lines; one declaration line per crypto
  module; the `Pos` module; an escape rule for calls through a parameter (§5,
  item 6); a gate phase with mutants. No compiler change: the loader already
  accepts a `def` of a data type, and the census reads source.
- **Forbids:** a path module reaching a rarer module by any first-order route,
  direct, through helpers, or by blob order without an import (PRB-112), since
  the census resolves names over the blob as the loader does. With the escape
  rule it also forbids the route P6's `ho-hop` takes. It does not run inside the
  checker: a program outside every gated root is unchecked.

### Shape C: both

- **Form:** B's census, with A's index on the public-key entries as a second
  statement at load.
- **Costs:** A's lowering wall on every public-key entry until GAP-29 closes.
  The KEM, signature and PAKE entries are unbuilt, so they would be born
  unlowerable.
- **Forbids:** what B forbids, plus the honest mis-wiring at load, which B
  already refuses at build. The second statement is forgeable (P3), so it adds
  an earlier report of a subset of B's refusals and a second place the rule is
  written.

### Shape D: a position capability

- **Form:** a linear `porttype` per rare class, minted by a runtime crossing at
  the pairing or ceremony entry; every public-key operation takes it and hands
  it back. A hop entry that is never handed one cannot call the KEM, by
  linearity, with no census.
- **Costs:** a minting crossing and its lowering binding per class (P4); every
  pure public-key operation threads a linear port; no runtime holds a pairing
  or ceremony entry for the mint to sit in. The tree uses this move for custody
  (`lib/capability/secret.chiral:21`) and for entropy (E215), and nowhere for a
  position.
- **Forbids:** a public-key call from any code not handed the capability,
  transitively, inside the checker. It forbids nothing for a module declared
  creation that the rule also constrains (E215 law 3 on draws is already a
  linear cap), and it does not state a position for a symmetric module at all,
  so the observable's "each module declares" stays unmet without B's
  declaration beside it.

## 5. The call

- **Chosen:** Shape B. The observable is a claim about every path, and the
  closure over the call graph is the form that reaches every path. Its machinery
  is in the tree and runs natively (P1, P5, P6). A and C state the rule a second
  time in a form that is forgeable and does not lower today, and a second
  statement of a rule drifts from the first. D carries an idea the tree holds
  for custody and entropy and not for position, and it needs B's declaration
  anyway, so it is no shape to choose here. The declaration is a typed value:
  the closed sum checks the class at load, and the census checks reach at
  build. That is the answer to "type, census, or both": the class by the type,
  the reach by the census.

**The rule.** The five classes are ordered by §11's "how often" column,
pairing, ceremony, creation, hop, parcel, from rarest to most frequent
(`.planning/REACH-MODEL.md:507-513`, ST). Off-path sits outside the order and
counts as rarer than every path class. A module declares the most frequent
class it may run at. A `def` in a module declared at class `p` may reach a
`def` in a module declared at `q` only if `q` is `p` or more frequent. An
undeclared module, such as the prelude, is traversed and gives no verdict. Every
module under `lib/crypto/` must declare.

Read against the consumers:

| consumer | declaration it implies | fits |
|---|---|---|
| the KEM and the PAKE | per ceremony, the more frequent of §11's two (`:518`, `:521`, ST) | yes: a hop or parcel root reaching either is refused |
| the KDF, the sponge, the duplex, ChaCha20, Poly1305, Keccak-p | per parcel: `K47` derives a session per packet (`docs/arcs/parts/crypto-primitives-K47.md:338`), and §11 puts the hash per parcel (`:517`, ST) | yes |
| E214's two exits | per parcel, inside each keyed module (`docs/arcs/parts/crypto-primitives-K36.md:238`) | yes. E214 leaves its check's carrier to its SPEC (`:244`); the same judge can carry it, and that is E214's SPEC's to take |
| E215 law 3 | the entropy port declared per ceremony by E215's module, so a creation, hop or parcel root reaching a draw is refused; an off-path root is no census root, so boot and provisioning draw freely | yes for per pairing, per ceremony and off-path; per open and per slot by rows 3 and 4 below |
| `K47`'s per-packet frame work | per parcel; the pairing it prices (`docs/arcs/parts/crypto-primitives-K47.md:118-120`) sits at per pairing and is no census root | yes |

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | One class per module, while §11 gives the KEM and the KDF two | RESOLVED | the classes are ordered by frequency (`.planning/REACH-MODEL.md:507-513`, ST), so "one of" reads as the most frequent class a module may run at, and §11's pairs collapse to their more frequent member. Requirement 7's "one of" (`docs/arcs/crypto-primitives-arc.md:150-151`) stands |
| 2 | Where off-path sits in the order | RESOLVED | rarer than every path class: a path root reaching an off-path module would put that module on the message path, and `docs/arcs/crypto-primitives-arc.md:155-159` places such a module off it |
| 3 | E215's per slot | RESOLVED | per message creation: a cover message is a message created at its slot, by a total function of schedule and queue (`docs/arcs/parts/crypto-primitives-K18.md:256`). E215 forbids a draw at both, so the reading changes no verdict |
| 4 | E215's per open | split | a custody open at login is off-path by the requirement's own list (`docs/arcs/crypto-primitives-arc.md:157-159`), RESOLVED. An open of a link key under `K30`'s R2 (`docs/arcs/parts/crypto-primitives-K18.md:253`) is NEEDS-AUTHOR, row A2 below |
| 5 | Where a signed claim sits, §11's "per claim" (`.planning/REACH-MODEL.md:522`, ST) | NEEDS-AUTHOR | row A1 below. It decides `K9`'s declaration and nothing in this row's mechanism |
| 6 | A call through a function parameter (P6) | RESOLVED | the escape rule: a closure that applies a parameter also reaches every `def` the blob names outside head position. Over-approximation keeps the refusal sound, which the observable needs; a false refusal names its `def` and is fixed by restructuring. The precise escape set is the SPEC's to measure |
| 7 | The declaration's carrier | RESOLVED | a typed `def` of `PosDecl` in the module, read by the census. In the module, closed by the sum, and no compiler change. A new top-level form would put the parser and loader in the compiler closure for no added refusal |
| 8 | Census roots: creation, hop and parcel, or hop and parcel alone | RESOLVED | all three: the closure costs the same, and E215 law 3 refuses a draw per message (`docs/arcs/parts/crypto-primitives-K18.md:288-290`) |
| 9 | The gate's tier | RESOLVED | native on E208's floor, `records/author-calls.md:546` |
| 10 | Widening §11's table to hold off-path | DEFERRED(requirement 7, `docs/arcs/crypto-primitives-arc.md:159-161`) | the arc reports it and leaves it outside its write surface; `Pos` carries off-path because the requirement does |
| 11 | Whether `K17`'s refusal rides the same judge | DEFERRED(`K17`) | `docs/arcs/crypto-primitives-arc.md:218`, open |

**Author calls owed:**

- **A1. Where a signed claim sits.** §11 puts the signature on the mutable
  pointer layer, "per claim", and says it never touches the fetch path
  (`.planning/REACH-MODEL.md:522`, ST); none of the six classes is "per claim".
  Recommended: off-path, with its frequency stated as per claim, which is the
  amendment's own move for a consumer off the message path
  (`docs/arcs/crypto-primitives-arc.md:157-159`). The other reading, per message
  creation, puts a public-key operation at a class §11 limits to symmetric
  derivation (`:511`, ST).
- **A2. Where an open of a link key sits.** E215 draws a 16 B epoch at each
  open under `K30`'s R2 and allows a draw "per open"
  (`docs/arcs/parts/crypto-primitives-K18.md:253`, `:288`). A link open is
  driven by a link coming up and by no message. Recommended: off-path, with its
  frequency stated as per link open; per ceremony is the alternative, and either
  keeps E215's draw legal. Placing it at creation or more frequent would make
  R2's draw a refusal.

## 6. The mint packet

- **Elements:** one. The declaration and the census constrain each other: the
  census reads the declarations, and a declaration means nothing without the
  rule the census enforces. `E215`'s design counts the law and its check as one
  element for this row (`docs/arcs/parts/crypto-primitives-K18.md:338-340`).
- **Band:** `UNASSIGNED`. The arc holds no reserved block, so the mint takes the
  next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The position law: each crypto module declares the most frequent position on the path it may run at, and a census over the resolved blob refuses a creation, hop or parcel module that reaches a rarer one.** Six classes as a closed sum, pairing, ceremony, creation, hop, parcel and off-path, ordered by frequency with off-path rarest. One typed declaration per module, and per port by key from the module owning its contract. A native judge splits each root's blob by module, builds the syntactic call graph, and runs the closure from every def in a creation, hop or parcel module; a closure that applies a parameter also reaches every def the blob names as a value. Every module under lib/crypto declares. | law | OURS | OURS | Requirement 7's observable is a claim about every path to an entry point, and only a closure over the call graph reaches every path. A witness index is forgeable and does not lower at a concrete position. The syntactic call graph and its closure are in the tree and run natively. | SH |`
- **Ledger row:**
  `| E<NN> | position-law | design | the Pos sum and PosDecl, one declaration per crypto module and per port by key, the frequency order, the census over each root's resolved blob from every creation, hop and parcel module with the escape rule, the refusal naming the reached def and its root | E208, E215, K30 | SH |`
- **Size:** about 15 lines for `Pos` and `PosDecl`; one line per declaring
  module, three today; the judge at 120 to 180 lines, on the basis of P6, whose
  read, scan and closure core took 25 lines, and E215's estimate of 100 to 150
  for a gate of its kind (`docs/arcs/parts/crypto-primitives-K18.md:349-350`);
  six to eight fixtures of about 15 lines each, on P6's basis. All
  `unmeasured`.
- **Gate rows and mutants:** a parcel module reaching a ceremony module
  directly; the same through a helper; the same by blob order with no import
  (PRB-112); the same through a parameter (P6); a crypto module with no
  declaration; a module with two; an off-path module reached from a hop root;
  and a ceremony module reaching a parcel one, accepted. Judge mutants: a
  closure cut at depth one (the helper row convicts it), the escape rule
  removed (the parameter row), and the order compared backwards (the accepted
  row).
- **Waits on:** E208's floor, at `design`; A1 for `K9`'s declaration and A2 for
  E215's R2 draw. The refusal has live targets once `K10`, `K12` and the
  forwarding-path modules exist. Nothing here waits on GAP-29 or GAP-32.
- **Related:** [[arcs/crypto-primitives-arc]], `E215`, `E214`, `K17`, `K47`.
