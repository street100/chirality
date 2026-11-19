---
node: banks/bounds
layer: bank
tier: depth
related: [banks/INDEX, banks/attack-position, banks/erasure, banks/memory, banks/text, banks/verification, banks/register-placement, banks/effect-and-alarm, decisions/decision-bounds-trap-form, decisions/decision-census-gates, arcs/lowering-and-emit-arc, arcs/enforcement-arc, arcs/diagnostics-arc, bug-classes, records/author-calls, status-ledger]
status: draft
updated: 2026-11-19
---

# Bank: bounds

> The monolith this refracts: **the bounds check**, one compare-and-panic the
> compiler inserts at each index and removes where its optimizer can. Here it is
> two properties, proved at two levels, carried across three kinds of boundary,
> trapped at three kinds of site, skipped at one entry, and counted in censuses
> that say which calls still trap and why.

**Why this bank exists.** Three designs found no place that reads the class
whole. `lowering-and-emit/LE72`'s residue R2: `E176`, `E314`, `diagnostics/L7`,
`L8`, `E302`, `enforcement/N18` to `N22`, `E346`, `E363` and `E369` read none of
each other from one place (`docs/arcs/parts/lowering-and-emit-LE72.md:513-515`).
`LE76`'s R7: no bank names the state at a boundary the compiler invents, an
outlined block's parameters (`docs/arcs/parts/lowering-and-emit-LE76.md:395-396`),
now `E372`. `LE77`'s R6: no bank names the missing one-byte cell, the 70 slices
of a packed integer (`docs/arcs/parts/lowering-and-emit-LE77.md:410-412`).

**Build state.** Measured by reading at HEAD `3086e335`, 2026-11-19; `git status
--short lib/` is empty there, so every `lib/` line below is HEAD's. Of the
elements this bank keys, `E314` alone is `built` (`docs/elements/ledger.md:567`).
`E176`, `E302`, `E346`, `E363`, `E368` and `E369` have SPECs `audited` and are
unbuilt; `E372`'s SPEC is `draft` and under audit. `nb-bounds-fail`, the class's
fail routine, is absent from `lib/` (grep, 2026-11-19). ⚑ `records/conformance-map.md`
has rows for `E9` (`:83`) and `E22` (`:151`) and none keyed to an element this
bank names (its only numbers above E171 are `E318` and `E320`, in row text at
`:108-110`), so every other state here is measured against the ledger, the SPECs
and the tree.

---

## 1. The concept in chirality

**The one-sentence truth.** A bounds check is two properties, *no access leaves
its buffer* and *no reachable call traps* (`records/author-calls.md:96`, ruled
2026-10-01, *"(c) Two properties"*), and every shard below holds one of them at
one level.

**What bounds IS.**

- **A trap on every access path**, holding the first property at run time: an
  out-of-range request stops the program and never returns a wrong value
  (`:97`, *"E: trap"*). The byte instructions trap by construction and a site
  sheds its check only where the language proves the index (`:98`, ruled D).
- **A proof that discharges the trap**, holding the second property where it
  reaches: the kernel's refinement at the upper level, `ck-fn`'s walk at the lower
  level, the facts carried between them, and a check-free entry chosen only by
  the lower verdict.
- **A census of what stays a trap**, each unproved site listed with its reason
  and owner (`docs/decisions/decision-census-gates.md`), the pattern `:762`
  states for what cannot be proved, *"Nothing is refused outright"*.

**What bounds IS NOT.** A clamp: `:97` ruled it out at `nb-bslice`, and
`docs/arcs/parts/diagnostics-L5.md` Shape A's own Forbids reads "Silent truncation
replaces silent over-read" (quoted at `records/author-calls.md:96`). An
optimizer's private judgment: no surveyed compiler checks its own removal of a
bounds check, and Go issue 34802 removed a needed one ([[records/findings]]
FD-234, `records/findings.md:6692`); here a removal is a rewrite `ck-fn`
re-checks. A compile-time refusal of every unproved call: whether cell J
refuses or keeps the trap as residue is `:796`, `unreviewed` (§5 item 1).

---

## 2. The refraction: the shards, their homes, their build-state

| | shard | home | state |
|---|---|---|---|
| **A** | **proved at the upper level**: a refinement the kernel entails | `lib/typing/refine.chiral`, `entails` at `:93`, its symbolic half a syntactic subset (`sym-subset`, `:86-89`); `operand-ok?`, `lib/typing/kernel.chiral:1830-1834`, admits a literal or a bare variable alone, refused at `:1868-1869` as `jg-refine-opnd-form`; the one built bounds seat is `mem-put-checked`, `lib/memory/mem-linear.chiral:26-28`, `(refine I64 (>= 0) (< n))` against an erased capacity | **built for `I64` against literals and variables** (`E9` ledger `built`, `docs/elements/ledger.md:102`; `E22`'s literal and guarded slice `CONFORMS`, `records/conformance-map.md:151`). **No byte extern carries a bound**: `str-sub`, `bget`, `bslice` are bare (`lib/prelude/prelude.chiral:83`, `:97-98`). `E302` refines `str-find-from`'s start `(>= 0)` and pins it at load (`docs/elements/catalog.md:733`), SPEC audited, unbuilt; `prelude.chiral:85` is still bare. `enforcement/N22` widens the operand admission to a saturated application such as `(str-len s)` and a `=>` binder's scope, `open` (`docs/arcs/enforcement-arc.md:576`); `N18` refines the three externs on it, `designed`, blocked on its question 10 (`:572`; `docs/arcs/parts/enforcement-N18.md:457`) |
| **B** | **proved at the lower level**: `ck-fn`'s one forward walk proves each byte access | `E346`: `Bx` marks (`bx-open`, `bx-proved`) on the four byte forms, `tt-rng` and `tt-len` seats, facts F1 to F12, access rules A1 to A3, judge `E1` at emit (`docs/elements/catalog.md:777`) | **designed, SPEC audited, unbuilt** (`docs/elements/ledger.md:599`). Today every lower byte access is unchecked and typed from constants (`docs/arcs/parts/lowering-and-emit-LE64.md:489`). The checker itself is built and unadopted: no module under `lib/` calls `ck-fn` (`docs/banks/verification.md:814-815`); `enforcement/N8` owns the call site, `open` (`docs/arcs/enforcement-arc.md:562`) |
| **C** | **carried from upper to lower**, at a def's seats | `E363`: T1 to T9 re-key each refinement at a parameter, a result, a loader-fixed prim's result and a constructor field into `tt-rng`, carrier indices into `tt-ix`, erased indices into ghost registers; the settle step S proposes, weakens and keeps (`docs/elements/catalog.md:794`) | **designed, SPEC audited, unbuilt** (`docs/elements/ledger.md:616`). It undoes [[banks/erasure]] Shard C for signature seats: at HEAD a refinement lowers as its base (`lib/lowering/compile-front.chiral:98`). ⚑ A fact naming `(str-len s)` keys to no lowered position and T1 drops it (`LE72` R8, registered on `N22`, `docs/arcs/enforcement-arc.md:576`) |
| **D** | **carried into a carrier's element** | `E368`: a `Buf` or `Arr` element's refinement at the seats and five producers, `tt-ro`, element rules beside `E363`'s walk (`docs/elements/catalog.md:799`) | **designed, SPEC audited, unbuilt** (`docs/elements/ledger.md:621`). Feeds an index read from a table, which Shard H then proves |
| **E** | **carried across a boundary the compiler invents** | `E372`: before S's first round, at each call to an outlined `#(case:k:name)` block, K writes the block's parameters from the facts the walk holds about each argument, the scrutinee's comparison as a new `tt-cmp` seat, and the block's result as what every return holds (`docs/elements/catalog.md:803`) | **designed, SPEC draft** (`docs/elements/ledger.md:625`). At HEAD `outline` gives a block the env's types and the scrutinee's (`lib/lowering/upper/lower.chiral:367-377`), every one base; `E363`'s T7 carries only the TFn's own binders and bases the rest (`LE76.md:93`). §2a below |
| **F** | **trapped at a routine**: one fail routine, one line, one status | `E176`: `nb-bslice`, reached by `str-sub` and `bslice` through one table row (`lib/lowering/tal/erase.chiral:161`), traps `i < 0`, `j < i`, `j > len` with status 70 and `bounds: nb-bslice start`, `order` or `end` through `nb-bounds-fail` (`docs/elements/specs/E176-str-sub-bounds-SPEC.md:20-26`); the form for the class is (a) of `docs/decisions/decision-bounds-trap-form.md:100-149` | **SPEC audited, unbuilt.** At HEAD `nb-bslice-t` clamps `j < i` to the empty slice (`lib/lowering/tal/bytes.chiral:150-154`) and "j > len still faults" (`:131`). ⚑ The ledger and catalog still read "designed and blocked" on the clamp-or-trap fork (`docs/elements/ledger.md:318`, `docs/elements/catalog.md:495`), which `:97` ruled 2026-10-01. Siblings: `bget` lowers to an inline `n-bget` (`erase.chiral:272-274`), so `E176` misses it, `diagnostics/L7`, `open` (`docs/arcs/diagnostics-arc.md:281`); `nb-unpack32`, `nb-unpack16`, `nb-brepeat`, `nb-bover`, `L8`, `open` (`:282`), `nb-bfind-from`'s negative start moved to `E302`'s type; the crypto `Bits` load (`E250`) and `E252`'s `range-guard` jump to the same routine (`docs/arcs/parts/enforcement-N76.md:144-148`) |
| **G** | **trapped at the instruction** | `enforcement/N19`: `i-bget` and `i-bput` check the cell's length and trap, `:98`'s D | **open, unminted** (`docs/arcs/enforcement-arc.md:573`). An `E346` `bx-proved` mark is what sheds it; `E363` carries the proof that sets the mark (`docs/elements/catalog.md:794`, "sheds N19's check there") |
| **H** | **trapped by one primitive**: the guard | `enforcement/N76`: `(guard class P BODY [else V])`, typed with `P` as a hypothesis, proved sound once, discharged where entailment or the cost grade proves `P`, failing through one routine (`docs/arcs/enforcement-arc.md:1676`) | **designed, blocked** on `records/author-calls.md:809` (how an unhandled guard's alarm is typed) and `:810` (which classes may take a written fallback), both `unreviewed` (`docs/arcs/parts/enforcement-N76.md:22`). It answers `:762`'s direction that traps *"be easy to produce and be proved in one place"*. Its census counts 701 bounds call sites whose check lives or will live in three primitives (`enforcement-N76.md:136-141`) |
| **I** | **skipped at a check-free entry** | `E369`: `nb-bslice-in` holds the slice body with seats `0 <= i <= j <= len s`; `nb-bslice` is `E176`'s three compares then a call into it; S.6 rewrites a call the last walk proves; S.3p pins a library seat against S's weakening; U1 at emit admits a reference only as a direct call from a function `ck-fn` admitted (`docs/elements/specs/E369-proved-slice-call-enters-check-SPEC.md:50-60`) | **SPEC audited, unbuilt** (`docs/elements/ledger.md:622`); blocked for the build on `LE56`, `E176` and `E363` built (`docs/arcs/lowering-and-emit-arc.md:713`). The other caller-indexed routines take the same split once their traps land (`LE72` R6, registered on `L8`, `docs/arcs/diagnostics-arc.md:282`) |
| **J** | **counted: what stays a trap and why** | `E314`'s census, every `str-sub` and `bslice` call on its three bounds, C1 in range by structure, C2 by a guard a reader verifies, C3 unguarded or wrong (`docs/arcs/parts/diagnostics-L6.md:119-122`); `E198`, the caller-indexed census over the prelude's externs (`N20`); `N21`, every class at `none` or `partial` naming its gate; `E369`'s and `E372`'s per-function censuses | **`E314` built**: C1 80, C2 327, C3 26 over 433 sites (`records/bounds-census.md:20-24`), Phase 116; 24 C3 rows rest on `scriba/S13` to `S15`, so its step 6 does not clear `E176` step 3 (`docs/elements/ledger.md:567`). `E198` `specced` (`docs/arcs/enforcement-arc.md:574`); `N21` `open` (`:575`). `bget`'s 268 sites are unclassified (`enforcement-N76.md:137`), `L7`'s to owe |
| **K** | **refused at compile time**: cell J | `N18` to `N22`, the second property's static half (`records/author-calls.md:96`; `docs/definitions/bug-classes.md:55`) | **open.** Whether an unprovable call is refused or keeps its trap as census residue is `:796`, `unreviewed` (§5 item 1). `jg-refine-unproved` can say the refusal (`bug-classes.md:55`); nothing says it for a byte extern |
| **L** | **a cell's constant length**, and the missing one-byte cell | `LE77`: `pack-u32` answers 4 bytes and `pack-u16` 2, and `E346` refuses a `tt-len` result (`E346 SPEC:210-213`), so 70 slices of such cells demote with "no tie" (`E369 SPEC:328`, row D6) | **designed to a fork, blocked** on `records/author-calls.md:813`, `unreviewed`: (a) Shape D, a one-byte-cell primitive and the 70 sites rewritten so no slice remains, recommended; (b) Shape A, a constant-length cell type at a library result, about 130 compiler lines (`LE77.md:8-9`). The census already holds the constant in Python no compile reads (`tools/bounds-census/census.py:144-145`, cited at `LE77.md:88-90`) |

### 2a. The state at a boundary the compiler invents

A bound proved before a boundary survives it only if the boundary's declared
state can say it. FD-19 names the two routes, "the boundary declaration is a frame
per block or a type per definition" (`records/findings.md:192`); this tree took
the second, so every boundary the lowering invents has a declared type that
starts at base and is written only by a named rule.

| boundary | invented by | its state at HEAD | what writes the facts | state |
|---|---|---|---|---|
| an outlined block's parameters and result | `expr-case` and `outline` for every non-tail data `case` (`lower.chiral:357-377`); 69 such blocks on the compiler (`LE76.md:85-87`) | base: the env's types, then the scrutinee's; the result `expected` or `tt-word` | `E363`'s T7 for the TFn's own binders (`LE76.md:93`); `E368`'s T7' into an element (`:96`); `E372`'s K for every fact a seat can state, with `tt-cmp` for a guard's comparison (`docs/elements/catalog.md:803`), retiring T7's type half | all unbuilt; K is the only writer that reaches a `let`-bound cell or a non-tail guard |
| a continuation entry | `E320`, a non-tail case as an `E319` continuation once `E280`'s switch is on (`LE76.md:99`) | not built | K7 of `LE76`, deferred to `E320`'s SPEC (`LE76.md:270`, `:390`) | `E320` SPEC audited, unbuilt |
| the program entry, an escaping def, a function `N8` leaves unchecked | the lowering's interface | base | none by design: `E363` bases them (`docs/elements/ledger.md:616`), so a caller no checker read cannot forge a seat | designed |
| a function value's wrapper | closure conversion and defunctionalization ([[banks/erasure]] Shard E) | base | none: T8 bases its parameters, so a `str-sub` reached through a function value demotes (`LE72.md:414`) | designed |
| a library block's seats | `LE56`'s typed library; `E369`'s `nb-bslice-in` its first refined one | none: hand-written below the check | declared once and pinned against weakening by S.3p (`E369 SPEC:50-56`) | `LE56` designed, blocked on `records/author-calls.md:788` |

What the walk holds that no seat states drops at the boundary and is named in
the census: a comparison record had no seat until `tt-cmp`, and a ghost alias
`g = r` is read through `F7k` (`LE76.md:111-120`). A fact keyed to an unpassed
temporary is dropped by design (`LE76.md:280`, decision 4).

---

## 3. Cross-cuts: where a bounds shard IS another concept's shard

- **Shard C is [[banks/erasure]] Shard C undone at the seats.** "A refinement
  lowers as its base" (`docs/banks/erasure.md:80`) is why every lowered seat is
  base today; `E363` re-keys the dropped refinement into `tt-rng` at signature
  seats and `E372` at invented ones. The erasure stays for the emitted bytes: no
  element here moves an emitted byte (`docs/elements/catalog.md:794`, `:803`).
- **Shard A's one built seat is [[banks/memory]] Shard 3.** `mem-put-checked`
  is the class's only bounds refinement that runs, against an erased capacity
  (`docs/banks/memory.md:118-133`). The byte cell's `[len][payload]` layout is
  memory Shard 6 (`docs/banks/memory.md:173-180`), and `tt-len` ties a register
  to that length word.
- **Shards F, I and L are [[banks/text]] shard A's limits.** "`str-sub` is
  unclamped, E176" (`docs/banks/text.md:47`). The one-byte cell of Shard L is a
  text-floor primitive under `:813`'s (a), and a limit of this bank under (b)
  (`LE77.md:410-412`).
- **Every proving shard answers [[banks/attack-position]] Shard 6**, the index
  into a table (`docs/banks/attack-position.md:131-134`). The table below this
  list reads its classes across the sweeps.
- **Shard B is [[banks/verification]] §8's checker given a judgment to hold.** A
  proved mark is a state claim only where `ck-fn` runs, and it runs nowhere on
  the shipping path (`docs/banks/verification.md:814-815`). `E1` refuses a
  `bx-proved` mark in any function `ck-fn` did not admit (`docs/elements/catalog.md:777`).
- **Shard 2a is [[banks/register-placement]]'s boundary question for facts.**
  That bank states where a value sits at each boundary; 2a states what is known of
  it there. Both meet at the block grain, `LE56` (`docs/banks/register-placement.md:181-190`).
- **Shards F and H are [[banks/effect-and-alarm]]'s alarm with one fail routine.**
  `N76` makes the bounds trap one class of the guard; the open question is how an
  unhandled guard's alarm is typed (`records/author-calls.md:809`).
- **Shard F's fallback is `:810`'s question.** `:97` ruled out a silent clamp at
  `nb-bslice`; `N76`'s `else V` is a written fallback at the guard, and whether a
  bounds guard may take one is `unreviewed`.

### The attack-position classes, read across the sweeps

| class | CWE (`CVCWECSV`) | held by | sweep |
|---|---|---|---|
| an index not validated against its table | 129 (`:112`) | type: A1 to A4 at a proved access, F7 at a rewritten call; gate: `E176`'s trap elsewhere | `LE64.md:489`, `LE68.md:514`, `LE72.md:405` |
| a range compared with no minimum | 839 (`:675`) | type: `lo >= 0` demanded by A2 to A4; `i`'s seat floor at `nb-bslice-in` | `LE64.md:490`, `LE68.md:515`, `LE72.md:406` |
| a read or write past either end | 125 (`:108`), 787 (`:639`) | type: the access below the tied length or capacity; edge rows at `len` | `LE64.md:491`, `LE68.md:516`, `LE72.md:407` |
| an inverted range | 839 (`:675`) | type: `i`'s seat `(s-le, j)`; gate: `E176`'s `order` | `LE72.md:408` |
| off by one at the bound | 193 (`:168`) | type: `(s-lt, r)` only on the `<i` branch; `E346` installs `(s-le, r)` beside it | `LE64.md:492`, `LE68.md:517`, `LE72.md:409` |
| an offset or product that wraps before the comparison | 190 (`:165`), 680 (`:578`) | construction: F11's overflow test; no sum in a slice seat | `LE64.md:493`, `LE68.md:518`, `LE72.md:410` |
| an unsound range transfer, or a fact re-keyed to the wrong position | 190 (`:165`) | gate: `E275`'s rules in one module; re-key mutants in `E363` and `E372` | `LE64.md:494`, `LE68.md:519`, `LE76.md:298` |
| a fact a callee assumes that some caller never proved | 345 (`:303`), 20 (`:12`) | type: F7 at every call; S weakens; `ck-fn` re-checks the settled image | `LE68.md:526`, `LE72.md:411`, `LE76.md:297` |
| a precondition weakened to admit a caller | 345 (`:303`) | construction: S.3p pins a declared library seat | `LE72.md:417` |
| a check-free entry reached from code no checker read | 345 (`:303`) | gate: U1 over the whole image | `LE72.md:412` |
| a proof mark no checker verified reaching bytes | 345 (`:303`) | gate: `E1` | `LE64.md:503`, `LE68.md:533` |
| a fact outliving its register | 367 (`:322`) | type: F8 kills a fact naming a redefined register | `LE64.md:501`, `LE68.md:532`, `LE76.md:301` |
| a handle that is an integer at a cell's type | 843 (`:678`) | type: `tt-word` makes no tie; limit until `enforcement/N15` | `LE64.md:497`, `LE68.md:522`, `LE72.md:421` |
| an index read under speculation past its check | 1342 (`:922`) | limit until `records/author-calls.md:656`, `unreviewed` | `LE64.md:495`, `LE68.md:520`, `LE72.md:424` |
| a secret index used as an address | 208 (`:182`) | limit: a proof changes no timing; secrets are `E336`'s | `LE64.md:496`, `LE68.md:521`, `LE72.md:425` |

---

## 4. Native to chirality translation (the misfire, the correction)

- **"Add bounds checks, then let the optimizer remove the redundant ones."** The
  removal here is a claim with a verdict behind it: `E369`'s S.6 rewrites only
  what the last walk proved, and `ck-fn` re-checks the result; a wrong rewrite
  fails the compile closed (`LE72.md:386-387`). FD-234 found no surveyed compiler
  that checks its own removal (`records/findings.md:6692`).
- **"The type checker proved it, so the lowered code is safe."** The kernel's
  proof stops at the lowering today (`compile-front.chiral:98`). It reaches the
  bytes only through `E363`'s carriage and `ck-fn`'s re-proof, and Shape D of
  `LE72`, trusting the kernel with no lower check, was refused (`LE72.md:263`, `:320`, `:423`).
- **"A clamp is the friendly version of a trap."** `:97` ruled the trap; a clamp
  returns a wrong value for every caller that never meant the edge. A written
  fallback at the guard is `:810`'s open question.
- **"Unproved means rejected."** Under `:762` an unproved site keeps its trap and
  sits in a census with its owner. Whether bounds follows that or `:96`'s
  "compile-time refusal" is `:796`, open.
- **"The compiler's own helpers are below the type system."** `outline`'s blocks,
  continuations and library blocks are boundaries with declared types (§2a), and
  a bound crosses one only where a named rule writes it.
- **"Slicing a packed integer is how you get one byte."** 66 of the 70 such sites
  build one byte, under about 30 helper names (`LE77.md:79-87`); the tree says why,
  "no pack-u8 in the pure fragment" (`docs/examples/E150-argv.md:279`).

---

## 5. What is genuinely unbuilt: the honest residue

1. **Cell J or residue. `records/author-calls.md:796`, `unreviewed`.** When the
   checker cannot prove a `str-sub`, `bslice` or `bget` call, (a) refuse it, as
   `:96`'s wording reads; (b) keep the trap and list the call as census residue,
   as `:762` reads; (c) (b) now and refuse once the residue is zero. The row
   recommends (b); the `N18` revisit recommended (c). `N18` is blocked on it
   (`enforcement-N18.md:457`, `:592`). Under (b) `E369`'s kept calls split into
   upper-unproved and lower-demoted (`LE72.md:479-480`).
2. **The one-byte cell. `records/author-calls.md:813`, `unreviewed`.** `LE77`
   is designed to the fork (Shard L). Under (a) a row is owed in the arc owning
   the prelude's byte externs (`LE77.md:399-402`, R3); under (b) `E346`'s Q15 and
   `LE56`'s J each owe a revisit (`:403-405`, R4).
3. **The traps themselves.** `E176` (`nb-bslice`), `L7` (`bget`'s inline
   read), `L8` (four routines), `N19` (the instructions). None is built; `E176`
   is first, and its fail routine lands as a commit of its own that `E250` and
   `E252` wait on (`E176 SPEC:26-29`).
4. **The guard primitive. `N76`, blocked on `:809` and `:810`.** Until it lands,
   each trap is written by hand at its site.
5. **The lower proof and its carriage.** `E346`, `E363`, `E368`, `E372`, all
   unbuilt; `ck-fn` on the shipping path is `N8`'s, `open`.
6. **The upper proof of a byte bound.** `N22` (`open`, no design), then `N18`.
   A length atom `(str-len s)` the kernel proves is dropped at T1 until `N22`'s
   term-keyed fact reaches a lowered position (`LE72` R8).
7. **The check-free entry. `E369`**, after `LE56`, `E176` and `E363`; `LE56` is
   blocked on `:788`.
8. **Named limits with no row.** A speculated read past a check: `:656`
   `unreviewed`, and `docs/definitions/bug-classes.md:475` reads it
   "unrostered", suggested `lowering-and-emit` after the trap. Two registers each
   tied to `len(l)` by separate `(str-len l)` applications are not equated, so
   `E369`'s row D9 stays kept on `order` (`E369 SPEC:331`), with no row to lift
   it. The pool's bounds end by `-22` with no line (`decision-bounds-trap-form.md`
   §5), owed to a revisit of `L8` that no record holds; `N76` counts them among
   its guards (`enforcement-N76.md:129`).

**Gradient, stated once.** `E314`'s census is built and running as Phase 116.
The upper proof is built for `I64` against literals and variables and reaches no
byte extern. Every trap, the lower proof, the carriage, the guard and the
check-free entry are designed and unbuilt. Two author calls, `:796` and `:813`,
and two of `N76`'s, `:809` and `:810`, stand open; the bank settles none of them.

---

## 6. Relational anchors: thin notes that should link INTO this bank

- [[banks/attack-position]]: Shard 6 is answered across the sweeps in §3.
- [[banks/erasure]]: Shard C is what Shards C and E undo at the seats; LE76's R7
  pointed there.
- [[banks/memory]]: Shard 3's `mem-put-checked` is Shard A's one built seat;
  Shard 6's length word is what `tt-len` ties.
- [[banks/text]]: shard A's "`str-sub` is unclamped" line is Shard F; the
  one-byte cell is Shard L.
- [[banks/verification]]: §8's unadopted checker is Shard B's precondition.
- [[banks/register-placement]]: Shard 5, the block grain, beside §2a.
- [[banks/effect-and-alarm]]: the fail routine and `N76`'s alarm.
- [[decisions/decision-bounds-trap-form]]: the ending, one routine for the class.
- [[decisions/decision-census-gates]]: the residue form for what stays a trap.
- [[bug-classes]]: `:54` and `:55`, the two properties as rows; `:475`, speculation.
- [[arcs/lowering-and-emit-arc]]: `LE64` (`E346`), `LE68` (`E363`), `LE71`
  (`E368`), `LE72` (`E369`), `LE76` (`E372`), `LE77`, `LE56`.
- [[arcs/enforcement-arc]]: `N8`, `N15`, `N18` to `N22`, `N76`.
- [[arcs/diagnostics-arc]]: `L5` (`E176`), `L6` (`E314`), `L7`, `L8`.
- [[records/author-calls]]: `:96`, `:97`, `:98`, `:762` ruled; `:656`, `:796`,
  `:809`, `:810`, `:813` open.
- [[status-ledger]]: build state for `E9`, `E22`, `E176`, `E302`, `E314`,
  `E346`, `E363`, `E368`, `E369`, `E372`.
