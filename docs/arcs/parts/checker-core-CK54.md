---
row: checker-core/CK54
arc: checker-core
title: the comparison and the escape check visit each pair of shared cells once, keyed by stamps the evaluator threads, and accept a pair of closures with one body over convertible captured entries without evaluating either
kind: law
origin: new
req: 3
status: draft
updated: 2026-11-18
---

# checker-core/CK54: the comparison and the escape check visit each pair of shared cells once

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Read at `HEAD` `ef5a40c9`; `lib/` and `bin/` in the working tree are `HEAD`'s (`git status` lists
neither). Every probe is one `bin/chirality check` under its automatic 1024 MB containment and a
60 s stop, sources and generators under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck54/`.
Nothing was compiled to run.

**Question 1 ruled (b), stamps.** `records/author-calls.md:773`, ruled 2026-11-18: stamps threaded
by the evaluator key the memo, each an opaque identity whose one contract is distinctness, so a
keyed permutation of the counter (`key-custody/KC81`'s navigation under a key) replaces the plain
counter later without touching the checker. §3 to §6 carry Shape D. The counts of §4 and §5 are
taken at `HEAD` `53dcde30`, where `lib/typing/kernel.chiral` is `53898e2d`'s.

⚑ *2026-11-18: this design said "Blocked on one author call" and chose Shape C, a primitive
`cell-key` reading a cell's word. The call is ruled (b), and the chosen shape is D.*

**Revision after the DESIGN audit (§8), 2026-11-18, at `HEAD` `77c954cf`.** The audit's FLAG 1 is
settled by the orchestrator as form (ii), one counter that only rises for the whole run, recorded
in §5 question 11 with its two citations and open to the author's veto. §3's pieces 1 and 2, §4's
cost walk, §5 questions 10, 11, 12 and 14, a new question 17 for the row algebra's callbacks, §5a
and §6 are rewritten for it. The call graph was walked again at this `HEAD` over eight files (§4):
125 functions behind 332 call sites carry the counter. Ten probes at `00be4d5c`, whose `lib/` is
`77c954cf`'s, show what quantity 1 refuses and what it leaves to gate row O (§7). The
audit's FIXes stand where it applied them and are carried into the new text: `load-unit` has no
caller, parse.chiral and kernel-core.chiral are in the walk, `stamp-leaf` is one constant word in
both forms, `n-kcase` is stamped, `CK56`'s hp clause is in §1 and gate row HP, and the three
citations read as the audit fixed them. `lib/typing/kernel.chiral` is byte-identical at
`77c954cf` to `53dcde30`, so §4 and §5's line numbers into it hold. Next: `pipeline-audit` at
DESIGN level on this file; on PASS, `python3 tools/pack/pack.py checker-core/CK54 --mint`.
⚑ *2026-11-18: the re-audit (§9) BLOCKED on two FLAGs, a stamp copied onto a second value and the
origin's guard; its next step stands at the end of §9.*

**Revision after the re-audit (§9), 2026-11-18, at `HEAD` `7297844e`.** The eight files of §4's
walk, `lib/evidence/test-floor.chiral`, `lib/lowering/compile-emit.chiral` and `prog/` are unchanged
since `ca5bbc1b` (`git diff --stat`), so §4's, §5's and §9's lines hold. Both FLAGs take the form
that holds by construction. **FLAG 1:** `HASHCONS06`'s private record. A stamp lives only in a
`Tagged` record whose constructor the seat alone applies, built by one seat operation `tag` that
draws from the counter, so no stamp sits on a value the seat did not build for it (§5 question 18).
Chirality cannot keep a constructor in its module today: `lib/module/loader.chiral:201-209` exports
every constructor (GAP-28), and probes b1 and a9 (§7) forge a stamp and a counter. The row that
builds the capability exists, `enforcement/N54`, after `enforcement/N53`, so CK54 waits on it and
no census stands in. **FLAG 2:** the origin is a linear token handed to the root program's entry,
`(data Origin () (origin-tok (1 t Unit)))`, its constructor kept by the same `N54`; the seat's
`stamp-origin` takes it and nothing else can make one, so a second birth needs a second token,
which no code can build (§5 question 19). The entry form runs today (probe a8, exit 42); the
forgery `N54` refuses also runs today (a9, exit 7). It covers `run-src`, e256, e186 and e258 by
threading (question 19). `records/author-calls.md:780` is not leaned on. The audit's FIXes stand
where it applied them. §3 pieces 1, 2 and 4, §4's new subsection, §5 questions 10 to 14, 16, 18
and 19, §5a, §6 and §7 carry the revision. Nothing goes to the author. Next: `pipeline-audit` at
DESIGN level on this file; on PASS, `python3 tools/pack/pack.py checker-core/CK54 --mint`;
`design-to-spec` and the build at the point §5 question 10 names, after `enforcement/N54`.
⚑ *2026-11-18: the third audit (§10) PASSED with two FIXes of substance, the untagged arms typed to
hold no value and question 10's SPEC order made one; its next step stands at the end of §10.*

## 1. The obligation

- **The row:** a type comparison costs time linear in the shared graph of its two values, up to
  the map's logarithm, wherever the two values hold the same structure; and the escape check a
  branch's or a `let`'s inferred type passes costs the same. Today `conv` (`lib/typing/kernel.chiral:771-860`)
  and `subtype` (`:910-934`) walk a value graph as a tree, and `ensure-escapes` (`:1453-1459`) reads
  the graph back to a term, so a type linear in its source costs `2^N` on a path the rule accepts
  (§2, probes s, x, f, cs, es). What evaluation itself costs stays outside: §3 bounds it by
  `unknown-program/UP13`.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]] (`docs/arcs/checker-core-arc.md:155`), as
  the roster cell (`:672`) and PRB-183's claim read it: the observation runs the case against
  `bin/chirality check`, and cs26 and es22 are programs the rule accepts that end at the 1024 MB cap
  instead. The arc states no requirement on what an accepted program's check costs; requirement 3
  is the nearest, and the gap is the arc owner's to word.
- **The roster cell's second clause** (`docs/arcs/checker-core-arc.md:672`, ⚑ 2026-11-08): the memo
  also covers `CK56`'s route hp, a Pi type shared through `let` and compared with its twin by
  today's `subtype` (`docs/arcs/parts/checker-core-CK56.md:343-353`: 433 MB at 20, killed at 22).
  hp is `subtype`'s `v-pi` arm applying closures once per path, so pieces 2 and 3 of §3 reach it
  and gate row HP holds it. `CK56`'s own `fits-in` walk is unbuilt and its design is draft; if it
  walks values it threads the counter as every other walk does (§6, *Composition*).
  ⚑ *Added by the DESIGN audit, 2026-11-18: the design did not carry this clause.*
- **Goal:** [[goals/self-hosting]], condition 5 (the arc's own), and [[goals/enforcement]] through
  the arc's second line, as `CK51` serves them (`docs/arcs/parts/checker-core-CK51.md:35`). The
  [[arcs/unknown-program-arc]] row `UP13` (`docs/arcs/unknown-program-arc.md:164`) meters checking
  and names conversion; this row is what that meter stands behind.

## 2. What the tree holds

- **Bank:** none holds the judgment (`docs/arcs/checker-core-arc.md:68`, "No bank holds a
  refraction of the judgment itself"). The position is [[banks/attack-position]] Shard 8, swept
  2026-11-08: its checker-bomb row (`docs/banks/attack-position.md:162`) names "a type that doubles
  under normalization" and holds it by `v-fuel` and `N74`; Shard 1's growth row (`:76`) carries CWE
  407 and 1325. This row adds a memo to two walks and no concept a bank would hold, so no bank is
  built.

**The value graph.**

| what | where | reached by |
|---|---|---|
| `Value`, eleven arms; `Clos` is an environment and a `Term` | `lib/typing/kernel.chiral:25-37` | every judgment |
| a `let` evaluates its value once and pushes the cell | `:722` | `eval-term` |
| a variable reads its cell from the environment | `nth`, `:581-585` | `:717`, so `(nd a a)` holds one cell twice through `eval-args` (`:696`) |
| a closure's argument is pushed the same way | `clos-apply`, `:768-769` | `vapp` (`:761-766`), so a local function's parameter read twice shares its argument (probe f) |
| a case pushes the scrutinee's own field cells | `push-args`, `:699` | `eval-case`, `:706-712` |
| an identity test on values | none: `CK51` searched `lib/prelude`, `lib/typing` and `erase.chiral` for `ptr-eq`, `eq-ptr`, `phys-eq`, `same-ref` and `addr-of` (`docs/arcs/parts/checker-core-CK51.md:60`); the lowering's prim names hold no address of a value cell (`heapptr` and `nb-cell-i64` are the arena's own words) | |
| a pure identity peel in the lowering | `str->bytes`, `adopt-fd`, `backend-open` lower to `nb-id` | `lib/lowering/tal/erase.chiral:119-124` |
| an ordered persistent map, a total comparator supplied | `Map`, AVL, `m-lookup` and `m-insert` | `lib/prelude/map.chiral:19-21`, `:86-111`; importers `lib/prelude/set.chiral`, `lib/lowering/compile-back.chiral`, `lib/lowering/mach/asm-reloc.chiral` |

**The walks.**

| what | where | how it costs |
|---|---|---|
| `conv`: eta when either side is a lambda, else `conv-struct` | `:771-775` | a lambda pair is applied at a fresh level, so its bodies are evaluated (`:774`) |
| `conv-struct`, eleven arms; `conv-spine` over constructor and type-constructor arguments and spines | `:777-815`, `:854-860` | each argument per occurrence: a cell held twice is compared twice |
| `subtype`, the Pi arm contravariant and recursive, leaves to `conv` | `:910-934` | the same over Pi graphs |
| `and` is a prelude function, so both of its arguments are evaluated before it runs | `lib/prelude/prelude.chiral:169-170` | `E287` makes every step a `case` (`docs/elements/specs/E287-comparison-stops-at-first-failure-SPEC.md:25-27`) |
| rows: `row-veq` and `row-vle` hand `conv` to the generic algebra as a function | `:835-852` | an inclusion search, so a failed pair does not end a row comparison |
| public callers of `conv` and `subtype` | `subsume` `:1169`; `:1011`; `:1260`; `lib/module/loader.chiral:619`, `:631` | each a fresh comparison returning `Bool` |
| `ensure-escapes`: quote the branch type, test the binders, shift, evaluate again | `:1453-1459`, caller `:1492` | `quote-val` (`:865-880`) writes the graph out as a tree; `E276` adds the `let` site as a second caller and a dangling-level clause quoting above every level the value holds (`docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md:37-44`) |
| the fuel verdict | `v-fuel`, reserved: "conv is not fuel-threaded in this build" | `lib/typing/kernel-core.chiral:18-22`, `:43`; `UP13` wires it (`docs/arcs/unknown-program-arc.md:164`) |

**Measured, at `HEAD`.** Each pair is an extern of a type and a `def` checked at a second writing
of it (§7 lists the sources).

| route | shape | at `N` | means |
|---|---|---|---|
| s (`CK51`) | `(T aN)`, `aN` from `(nd a a)` under `N` lets, written twice | 0.47 s, 0.74, 2.56 at 20, 22, 24; 40 stopped after 428 s of CPU (`docs/arcs/parts/checker-core-CK51.md:316-317`) | the comparison, in time |
| x | s with one unused `let` on the second writing, so the two terms differ | 0.86 s, 2.12, 8.01 at 22, 24, 26; 13 to 17 MB | a check on the terms alone misses it |
| f | `(f (f … (lf)))` under one `let` of `(lam (y) (nd y y))`, no `let` per level | 0.85 s, 2.09, 6.64 at 22, 24, 26 | sharing through a closure's argument |
| cs | `CK51`'s c type, nested local closures, written twice | peak 71, 216, 794 MB at 20, 22, 24; **26 killed at 1024 MB in 2.3 s** | the lambda arm evaluates `2^N` applications |
| es | a case inferred under a `let`, each arm the extern of s's type | peak 40, 402 MB at 16, 20; **22 killed at 1024 MB in 2.0 s** | `ensure-escapes`' quote, on an accepted program |
| hp (`CK56`) | `(extern e (let (p0 I64) (let (p1 (-> p0 p0)) … pN)))`, `(mk e)` at `Bx` | 0.60 s, peak 433 MB at 20; **22 killed at 1024 MB** (`docs/arcs/parts/checker-core-CK56.md:349-353`) | `subtype`'s `v-pi` arm, a Pi shared through `let` |

Every one of the five is accepted at small `N` and none refuses. Forming each type alone is `OK`
at 13 to 15 MB (fe20, and `CK51`'s d0e and ce20).

**Prior art.** `records/findings.md` FD-177, pinned 2026-11-08. All three kernels read the host's
pointer identity first: Lean 4's `is_eqp`, Rocq's `==` (`ROCQCONSTR:969`), Agda's
`unsafeComparePointers` (`AGDASYNEQ:157`). Lean 4 alone memoizes across distinct cells: a pointer-pair
cache over shared nodes in structural equality, and pair sets of completed successes
(`LEANTC:1259`) and of failures where a failure does not end the comparison (`LEANTC:1012`,
`:1017`), with union-find refused because `is_def_eq` is incomplete and so not transitive
(`LEANTCH:36-39`). Rocq accepts two closures holding the same term under the same substitution
without reducing either (`ROCQCONV:311`). Agda fuels its syntactic check on failure
(`AGDASYNEQ:49`). Lean 4's budgeted equality records what a budget over a sharing-aware walk
costs: "pointer sharing can determine whether a comparison finishes within the budget.
Exhaustion must be handled as an inconclusive result." (`LEANEQFN:127-128`). Condoluci, Accattoli
and Sacerdoti Coen give the first linear-time algorithm for equality on λ-terms with sharing, as
bisimulation of DAGs (`SHAREQLIN:16`). Owed: that paper's algorithm read past its abstract; FD-177
names what else it did not settle.

**Prior art for stamps.** None of FD-177's three kernels numbers its values: each reads its host's
pointer. Rocq hash-conses its terms with an incremental hash (`ROCQCONSTR:1036`), a table, which
§4's Shape D sets aside as a map step per value built. Filliâtre and Conchon's hash-consing paper
is pinned, transcribed, as `HASHCONS06` in FD-184 item 6 (`records/findings.md:5751`): its library
tags each value with an integer drawn from one supply, because addresses are no key, and keeps the
tagged record a `private` type, which code outside the library may read and match and may not
build, so a tag never labels a value the library did not build for it; it also states that tags
lose their uniqueness when values are written out and read back. §9 reads both against this
design. Owed research, unpinned: Augustsson, Rittri and Synek's splittable name supply, the form
§5 question 11 sets aside; a search of `records/findings.md` for `Augustsson`, `Rittri`, `Synek` and
`splittab` at `ca5bbc1b` returns nothing. ⚑ *2026-11-18 re-audit: this paragraph said no row held
hash-consing and called the paper unpinned; the search was case-sensitive and missed FD-184.* The
nearest pinned row on state is FD-143 (`records/findings.md:4594`), on state in a pure language:
long-lived state fits "one seal around the whole run or a unique value threaded through pure
steps", which is the shape §5 question 11 takes for the counter, held at quantity 1. A search of
`records/findings.md` for `uniqueness typ`, `state monad` and `name supply` at `77c954cf` returned
nothing nearer.

**A constructor only one module applies, and a value only the entry receives.** Read at
`7297844e`; probes in §7.

| what | where | holds |
|---|---|---|
| every `data` constructor leaves its module | `def->export`, `lib/module/loader.chiral:201-209`, and `exports-of` `:210-215`, give `eh-data` an export and no visibility | no: GAP-28 (`records/lenses/gaps.md:383-394`), `open`; probe b1 rebuilds a `Tagged` under a stamp it chose, a9 forges an `Origin` |
| a module exports a type and keeps its constructors | `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`): "only the defining module builds a value of it or cases one open", a `Judg` arm at load, a gate refusing a forged value | rostered, `open`, `unminted`; blocking condition `N53`, since a hidden name still reaches every later extent while names scope by blob order (`:607`) |
| an opaque linear atom | `porttype`, no constructor (`lib/capability/secret.chiral:18-21`) | unusable here: a fresh porttype has no runtime carrier (probes a2, a3, "Origin has no runtime carrier"), a fresh extern minting one does not lower (a11), and `docs/decisions/decision-program-kinds.md:140` keeps both out of a `.chiral` file |
| the precedent for one capability per run | E168's `Builder`, built once at the floor's entry and threaded at quantity 1 (`lib/evidence/test-floor.chiral:60-80`, `:1002-1013`) | detection only: "a second construction anywhere would compile, which is why G8's grep exists" (`:1004-1006`) |
| what the entry receives | the native stub "zeroes the dummy arg0, calls the batch entry", once, and exits on its `i64` (`lib/lowering/compile-emit.chiral:22-25`) | one word, one call per process; an entry `(=> (1 g Origin) I64)` over a content-free token compiles and runs (a8, exit 42); dropping the token (a1) and using it twice (a10) are refused |
| reified capabilities to `main` | `E80` (`docs/elements/specs/E80-cap-to-main-SPEC.md:13-17`, NEEDS-REPLAN; ledger `design`) | unbuilt and unhomed (`docs/arcs/ownership-and-trust-arc.md:218`); this design needs none of it, since the token carries no authority and no content |

**Prior art for the binding.** `HASHCONS06` (FD-184 item 6, `records/findings.md:5751`) states the
fork in its own words: the type "could be made abstract (but then we would lose the
pattern-matching facility) or better a private datatype (where pattern-matching is allowed but
direct construction is not)" (`HASHCONS06:119-122`); "The private modifier
prevents the user from building values of type hash consed manually, yet allowing field access and
pattern matching" (`:148-150`); the record is `type α hash_consed = private { node : α; ... }`
(`:199`), generic over the node, with the variant inside it. `N54` as rostered gives the abstract
form; the seat then exports two readers, the paper's first option. For the origin: FD-143's second
fit, "a unique value threaded through pure steps" (`records/findings.md:4594`), with the unique
value handed in at the entry. Owed research, unpinned: Clean's `Start` rule, an entry receiving a
uniqueness-typed world, the published form nearest; a search of `records/findings.md` for
`Concurrent Clean`, `Clean's`, `Start ::` and `world token` at `7297844e` returns only an FD-184
quote on Perceus.

**The ledger.** `docs/definitions/status-ledger.md:216` records the kernel as the trusted judgment
and says nothing of what a comparison costs. No rung moves.

## 3. The delta

Built: nothing recognizes a cell met twice. `conv`, `subtype` and `ensure-escapes` each walk the
graph as the tree it unfolds to, and no identity test exists to do otherwise (§2).

**The delta is four pieces, one mechanism.**

1. **A stamp.** Every value with a child value is a `Tagged` record, a stamp and a node, built
   by the seat's one operation `tag`, which draws the stamp from the counter as it builds; a
   childless value is an untagged arm. The seat, `lib/typing/stamp.chiral`, alone applies the
   constructors of `Tagged`, `Stamp`, `StampCounter` and `Origin` (`enforcement/N54`), so two
   values that can meet carry one stamp only if they are one value, by construction: one `tag`
   yields one record, and a rebuild is a second `tag` (§5, questions 12, 13 and 18). Its one
   contract is distinctness. Nothing reads memory. The counter is born once per process, from the
   one `Origin` token the root program's entry receives, only rises, and is held at quantity 1:
   every function that reaches evaluation takes it and returns it beside its result, whatever
   that result's type, so the checker refuses a counter used twice or dropped (§5, questions 11
   and 19).
   ⚑ *2026-11-18 re-audit revision: the stamp was a field in seven `Value` arms, placed by the
   kernel, and the counter was born by a global `stamp-origin` in `front-load`; §9's FLAGs 1 and
   2.*
   ⚑ *2026-11-18: piece 1 was "a cell key", a primitive answering a cell's word through `nb-id`,
   and piece 3 memoized the body test by the terms' keys. `:773` ruled stamps.*
2. **A memo of completed successes per top-level comparison.** `conv` and `subtype` take the
   counter and answer `Bool` beside it; each starts an empty map, and their bodies thread the map and the
   counter together, keyed by the relation and the two stamps. A pair already proven answers
   `true` without a walk. A value with no child value (`v-type`, `v-primty`, the two literals, a
   neutral with an empty spine whose head holds no value, a constructor or data type with no
   arguments, a row with no entry and no variable) is an untagged arm whose fields hold no value by
   type (question 13), holds no stamp, is compared directly and never enters the map; the map's key is read by `tag-of`, which takes a `Tagged`
   alone. Every step of the conv family returns the counter beside
   its answer and its map: an entry keyed by a stamp drawn inside a step outlives that step, so a
   step that handed its caller back the counter it was given would let the next sibling draw the
   same stamp for a different value and meet the entry (gate row R10, mutant MS6). At quantity 1
   that step does not compile, since the counter it was given is used twice.
   A failure goes unrecorded: after `E287` a failure ends the conjunctive walk,
   and the one disjunctive site, a row's inclusion search, calls the public `conv` per entry pair
   with a fresh map, which is FD-177 §2's placement of Lean 4's failure cache; the counter crosses
   that search by the row algebra's counter-threading form (§5, question 17).
3. **A closure fast path.** Before applying two closures at a fresh level (`:774`, `subtype`'s Pi
   codomains, a Pi's row closures), compare their bodies as terms, by structural equality, and the
   captured entries each body references, through the memoized `conv`. Equal bodies over
   convertible referenced entries answer `true`, by congruence of evaluation; anything else falls
   through to the application, which is today's path. Rocq's `compare_under` is the precedent.
   A term carries no stamp, so the body test is unmemoized (§5, question 15).
4. **The escape check on the graph.** `ensure-escapes` walks the value once per stamp, memoized by
   it, returning which free levels it holds against the outer and inner context lengths; a
   closure is applied at a fresh level above every level its environment holds, as `E276`'s quote
   starts above every level held. A childless value is read directly, its level taken from the
   neutral's head, and never enters the walk's memo, since a variable neutral is an untagged arm
   with no stamp to key (row E5). The head is all such a value holds: an untagged arm has no field
   that can carry a value (question 13), so no spine or scrutinee sits unread beside it (row E6,
   mutant MS11). Each step returns the counter beside its memo, for the reason
   piece 2 gives (row E4, mutant MS7). Both of `E276`'s refusals keep their arms. A type that passes is
   returned as it is: levels are absolute, so a value naming only outer levels is already the
   outer context's value, and no shift or second evaluation is owed. That rests on the walk
   seeing every reference the read-back would, which holds once `E278`'s case neutral carries its
   arms (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:43-45`).

**What it bounds, and what stays outside.**

- Within one top-level comparison each pair of composite cells is walked at most once. Its work
  is the number `P` of distinct pairs reached times the map's `log P`, plus each closure pair's
  body comparison. Where the two sides hold the same structure (s, x, f, cs written twice) `P` is
  the size of the shared graph; for two unrelated DAGs `P` is at most the product of their sizes,
  polynomial. Union-find would make the structural part linear (`SHAREQLIN:16`); Lean 4's reason
  for refusing it (`LEANTCH:36-39`) is open here too, since nothing proves `conv` transitive,
  so the product bound is a named limit.
- **Evaluation stays unbounded.** When the fast path fails, a closure pair is applied and
  evaluated, and normalization of a typed term costs without an elementary bound; `infer`
  evaluates as well. That is `UP13`'s, whose fuel answers `v-fuel`. FD-177 §1 fixes the verdict
  it must give: exhaustion is inconclusive, a third answer, and never `type mismatch`, since under
  this row whether a comparison fits a budget depends on sharing.
- A row's entries are compared with a fresh map per pair, so a row of `e` entries over graphs of
  size `g` costs `e² g`. A named limit.
- Recursion depth follows the value's depth, which no step of this row changes; a value of depth
  `D` took at least `D` evaluation steps to build, so `UP13` bounds it.
- The stamps cost on every check, the ones that finish today included: one `Tagged` cell of two
  words around each value with a child value and one call to read its node, and the result of
  each of the 125 functions that reach evaluation travels beside the counter (§4), a two-field cell per call until `emitted-speed`'s product unboxing (`E264`, ledger
  `design`) returns the two words with no cell. A named cost, which the SPEC measures as the
  suite's wall time and the fixpoint's size before and after.
- No verdict moves on a program the check finishes today: the memo returns only answers already
  computed on the same two values, the fast path answers `true` only where application would, and
  the escape walk refuses exactly where the quote would. A stamp is read by nothing but the
  map's lookup. What the stamps and the token need beyond today's language is `enforcement/N54`
  alone; until it builds, the forgeries of probes b1 and a9 compile, so this row builds after it
  (§5, question 10). The programs that move are the ones the cap or the clock killed.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: fuel alone (`UP13`)
- **Form:** conversion and the escape quote spend fuel and answer `v-fuel` on exhaustion.
- **Costs:** nothing in `conv`; `UP13`'s threading.
- **Forbids:** an unbounded check. It refuses cs26 and es22, programs the rule accepts, and s at
  any depth the fuel does not reach. The author's ruling puts fuel behind the honest case
  (`records/author-calls.md:758`), and FD-177 §1 shows a budget over a tree walk making the verdict
  depend on how the source was written.

### Shape B: a syntactic check before evaluation, no identity
- **Form:** Agda's check (`AGDASYNEQ:15`) and Rocq's closure test (`ROCQCONV:311`) over terms: two
  types written alike compare as terms, linear in the source, and a closure pair with equal
  bodies compares captured entries.
- **Costs:** one term equality over seventeen `Term` arms; no primitive.
- **Forbids:** s, f and cs, each written twice. **It misses x** (8.01 s at 26): one unused `let`
  makes the terms differ while the values agree, and the fallback is the tree walk. Captured
  entries are values, so the closure test meets route s again inside them.

### Shape C: memo keyed by cell identity, with B's closure test (removed at `records/author-calls.md:773`)
- **Form:** §3's four pieces. One primitive, `cell-key`, bound by the kernel alone.
- **Costs:** the conv family threads a map (`conv`, `conv-struct`, `conv-neut`, `conv-spine`,
  `subtype`), over `E287`'s text; a term equality and a referenced-index walk for the fast path
  (`ub-at`, `:1389`, is the shape of the second); `ensure-escapes`' body replaced by the walk; one
  `extern` and one row of `prim2lib-table`. Per composite pair one `log P` map step, on every
  comparison.
- **Forbids:** a comparison or escape check re-walking a cell pair, on every route of §2's table.
  It admits a primitive that reads identity, which a program could use to observe allocation; the
  kernel's use is answer-invariant (§3), and the binding's scope is §5's question.
  The reconcile on `:773` removed it: a cell's word is a pointer that B names, under a pure arrow
  whose quarantine is a one-module binding nothing checks (`docs/decisions/decision-b-in-type.md:29`,
  `:37`), and under `checker-core/CK45`'s static free its soundness rests on a clause no type
  carries.

### Shape D: C's walks over stamps the evaluator threads (the delta of §3)
- **Form:** every value with a child value carries a stamp from one counter (or an interning
  table, Rocq's hash-consing, `ROCQCONSTR:1036`) threaded through evaluation; the memo keys on
  stamps. Pure, and no primitive. The counter, chosen over the table, is §5's questions 11 to 14.
- **Costs, counted at `53dcde30`.** The 46 evaluation sites in `kernel.chiral` are 29 `eval-term`
  and 17 `clos-apply` (the 32 and 19 occurrences `grep -o` returns, less the `declare`, the `def`
  and one comment line): 16 in the evaluator itself (`eval-term` 8, `eval-case` 2, `eval-args`,
  `eval-row-vars`, `fold-atoms`, `clos-apply`, `vapp`, `app-either` 1 each), 8 in the comparison
  (`conv-struct` 4, `subtype` 4), 4 in the read-back (`quote-val` 3, `normalize` 1), 18 in the
  judgments. What reaches them is wider.
  **The walk, re-taken at `77c954cf` for form (ii).** Every top-level `def` of eight files is
  parsed with comments stripped; a function is in the set when its body calls, at any depth, one of
  `eval-term`, `clos-apply`, `vapp` or the three builders outside evaluation (`row-add`, `vrow-of`,
  `narrow-side`); a site is a set member's name at the head of a form inside any `def` of the eight,
  counted in the file that holds it. **125 functions behind 332 call sites**, and under (ii) every
  one takes the counter and returns it:

  | file | functions | sites | of them, result holds neither a value nor a stamp |
  |---|---|---|---|
  | `lib/typing/kernel.chiral` | 82 | 248 | 36 at 118, the 9 steps of the conv family among them |
  | `lib/module/loader.chiral` | 16 | 39 | 15 at 25 |
  | `lib/surface/parse.chiral` | 13 | 22 | 13 at 17 |
  | `lib/lowering/compile-front.chiral` | 8 | 11 | 8 at 11 |
  | `lib/module/load-batch.chiral` | 3 | 7 | 3 at 5 |
  | `lib/lowering/compile-all.chiral` | 2 | 4 | 2 at 2 |
  | `lib/typing/kernel-core.chiral` | 1 | 1 | 1 at 0 |
  | `lib/typing/effect-row.chiral` | 0 | 0 | |

  Form (i) as the audit corrected it returned the counter from the 47 functions whose result holds
  a value (`TcR`, `Value`, `CaseR`, `Ctx`, `FtR`, `EscR` and four lists or options of values) and
  from the 9 steps of the conv family; **(ii) adds the other 69 functions at 140 sites**, whose
  results are `Bool`, `CkR`, `UR`, `LoadR`, `ChkR`, `StepR`, `Term` and its two lists,
  `Constraint`, `(Maybe I64)`, `Verdict`, `BatchR`, `FL`, `FR`, `CAllR` and the manifest and kind
  lists. The kernel's 82 at 248 match §4's count at
  `53dcde30`; the loader's 39 sites do not match the 101 this section gave at `53dcde30`, and none of
  the eight files has changed since, so 101 was a miscount. The revisit's 52 functions are this
  section's earlier counts of kernel and loader functions whose results hold no value (36 and 16);
  its 179 sites reproduce from neither count, and both are superseded by this table. Beyond the head
  sites, four calls sit inside a `lam` passed as a value, all to the row algebra: `vent-eq` and
  `conv` handed to `row-le` (`lib/typing/kernel.chiral:847`) and to `row-eq` (`:856`) as
  `(-> V V Bool)` (`lib/typing/effect-row.chiral:57-73`), which cannot return a counter. The
  namesakes `eval-term` in `lib/lowering/tal/eval.chiral:231` and `eval-args` in
  `lib/evidence/interp.chiral:107` are their own definitions and outside the walk.
  ⚑ *2026-11-18 re-audit: this read that no other file under `lib/` or `prog/` calls a member of
  the set. Eleven do. `compile-all` is called by `lib/evidence/test-floor.chiral:144`,
  `prog/compiler.prog:18`, `prog/wield.prog:42` and `prog/e265-self-heap.prog:20`;
  `compile-front` by `prog/e188-apply-spine.prog:59`, `prog/e185-apply-word.prog:117`,
  `prog/optimizer-census.prog:207` and `prog/e259-region-buffer.prog:143`; these keep their types
  under question 11 and do not change. `front-load` is called by `prog/e258-seal-probe.prog:55`,
  which matches `fl-ok`; `load-source-batched` by `prog/e256-closure-dispatch.prog:73` and
  `prog/e186-capture-fields.prog:283`; and `datas->n` by all three (`:60`, `:78`, `:288`). Those three
  are the probes of the seal, closure-dispatch and capture-fields phases
  (`tools/test/seal.sh:43`, `tools/test/closure-dispatch.sh:47`, `tools/test/capture-fields.sh:99`),
  and each must receive or end a counter: e258 ends the one `front-load` returns, and e256 and e186
  load without `front-load`, so each needs a counter born in its own `compile-main`, a second
  `stamp-origin` site (§9, FLAG 2). Under question 11 four of the 125 do not take and return the
  counter: `front-load` births it and returns it, `compile-front` and `compile-all` take none and
  return none, and `ca-round` takes it and ends it at each exit.*
  ⚑ *2026-11-18 re-audit revision: under question 19 all 125 take the counter and return it,
  `front-load`, `compile-front`, `compile-all` and `ca-round` included, and the counter is born and
  ended in each root's entry. So the eleven files above change, each by its entry: the ten roots
  `prog/compiler.prog:15`, `prog/wield.prog:34`, `prog/e265-self-heap.prog:16`,
  `prog/e188-apply-spine.prog:56`, `prog/e185-apply-word.prog:114`, `prog/optimizer-census.prog:204`,
  `prog/e259-region-buffer.prog:140`, `prog/e258-seal-probe.prog:52`,
  `prog/e256-closure-dispatch.prog:70` and `prog/e186-capture-fields.prog:280` take `(1 g Origin)`
  in place of the dummy `I64`; `lib/evidence/test-floor.chiral`'s `run-src` (`:142-144`) passes the
  counter its `Builder` carries; and `prog/test-runner.prog:126` births the one counter both of its
  `Builder` constructions share.*
  **Where the run starts and ends.** The compiler's one entry to loading is `front-load`
  (`lib/lowering/compile-front.chiral:511`), which both `compile-front` (`:521`) and `compile-all`
  (`lib/lowering/compile-all.chiral:65`) call; it loads through `load-source-batched`
  (`lib/module/load-batch.chiral`), whose loop calls `parse.chiral`'s `load-form` (`:1353`), which
  calls the loader's item functions directly and runs its own `infer` on a manifest requirement
  (`:894`). Evaluation continues after loading: `front-round` (`compile-front.chiral:519`) reaches
  `kind-univ?` (`:77`), which evaluates each data parameter's kind, and `compile-all`'s `ca-round`
  (`compile-all.chiral:34`) runs `front-round` once per round. `load-unit`
  (`lib/module/loader.chiral:809`), `parse.chiral`'s `load-source` (`:1518`) and
  `kernel-core.chiral`'s `recheck` (`:58`) have no caller in `lib/` or `prog/`; `compile-front` and
  `datas->n` have callers in `prog/` alone (the ⚑ above).
  `Value`'s seven composite arms (`lib/typing/kernel.chiral:25-37` at `7297844e`) move under one
  tagged arm, met at 58 arm patterns (`v-pi` 8, `v-lam` 6, `v-refine` 13, `v-ne` 8, `v-con` 5,
  `v-tcon` 7, `v-row` 11, by `grep -o` at `7297844e`) and 18 construction sites in `kernel.chiral`
  and 2 patterns in `compile-front.chiral` (`:73-74`); question 18 gives the layout. The lines of
  every pending kernel element move (§6, *Composition*). An interning table would cost a map step
  per value built on every compile.
- **Forbids:** what C forbids, with no identity read. A stamp at `let` alone misses f, whose
  sharing enters through `clos-apply`; a stamp on every value built covers it.

### The binding and the origin (§9's FLAGs)

Two facts carry distinctness: one draw labels one value, and one counter is born per process.
Quantity 1 holds the counter's use; these two need their own carrier.

| form | binding: one stamp, one value | origin: one birth | costs | forbids |
|---|---|---|---|---|
| **D1, census** (§9's (a)) | the stamp a field the kernel places; a census of every stamped construction, row R11, mutant MS10 | row O counts `stamp-origin` sites | nothing beyond §4; a residue entry per probe that births its own counter | nothing by construction: s1, s2 and q10 compile, and a process calling `front-load` twice passes row O (§9) |
| **D2, a counted grade** | as D1 | the checker holds `stamp-origin` to one use | waits on `records/author-calls.md:780`, `unreviewed` | a second use in one program; `run-src`'s per-fixture birth needs a residue all the same, since one use there runs once per fixture |
| **D3, the private record and the entry token** (chosen) | `Tagged`, its constructor kept to the seat, built only by `tag`, which draws (`HASHCONS06:199`) | `Origin`, its constructor kept to the seat; the root's entry receives the one token; `stamp-origin` takes it | `enforcement/N54` built first, and `N53` before it; one layer in every composite pattern (question 18); eleven entries retyped (§4's ⚑) | a stamp on a value `tag` did not build (s1, s2, b1); a counter from anything but the entry's token (q10, a9); a restart, since the counter cannot be cased open to recover its token (question 19) |

D3 is the one where the type holds both facts; D1 is the prose ground on which
`records/author-calls.md:773` removed `cell-key`, and D2 leans on an open call and still counts.
`porttype` would carry the token with no `N54` (it has no constructor), but a fresh one has no
runtime carrier (a2, a3) and E168 measured its mint and discharge externs not lowering
(`lib/evidence/test-floor.chiral:61-63`).

## 5. The call

- **Chosen:** Shape D, at `records/author-calls.md:773`, ruled (b), in form D3 of §4: the private record and the entry token. A is the fallback the ruling
  at `:758` orders after the honest case. B misses x. C was removed by the reconcile on `:773`.
  The memo, the fast path and the escape walk follow from the measured routes as before; the
  stamp seat, the counter's path, the row algebra's callbacks and the order are questions 10 to 17,
  the binding and the origin questions 18 and 19.
  ⚑ *2026-11-18: the call was "Shape C, blocked on question 1".*
- **The counter's form, FLAG 1 of §8: settled by the orchestrator as (ii), open to the author's
  veto.** The ruled option at `records/author-calls.md:773` reads "one counter threaded through
  evaluation for the whole run, the loader included". The same reconcile removed the plain
  `cell-key` because its one-module binding "is prose nothing checks" (`:773`); form (i)'s
  soundness rests on a list of result types no type checks, and falls on that ground. This design
  does not reopen it. Question 11 carries the form.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | may the kernel read a cell's identity through one primitive, `cell-key`, used only as a memo key | RESOLVED by the author: no; (b), stamps | `records/author-calls.md:773`, ruled 2026-11-18; below |
| 2 | the memo's lifetime | RESOLVED: one map per top-level `conv` or `subtype` call | the level argument stays local: a cell reached from the call's arguments holds only levels below the call's level, and a pair's answer is the same at every level above its free levels; a longer-lived map would also hold cells from closed scopes |
| 3 | successes, failures, or both | RESOLVED: successes | FD-177 §2: Lean 4 records failures only where a failure does not end the comparison; after `E287` that is the row search alone, which starts fresh per entry pair |
| 4 | union-find over proven pairs | RESOLVED: no; pair memo | `LEANTCH:36-39`; `conv`'s transitivity is unproven; the product bound is a named limit (§3) |
| 5 | the map | RESOLVED: `lib/prelude/map.chiral`, keyed by relation and the two stamps, lexicographic under `stamp-cmp` | the tree's ordered map (§2); no hash table exists, so the logarithm is a named limit; `lowering-and-emit/LE53`'s hashed map is the seat that would replace it, a change to the map alone |
| 6 | which captured entries the fast path compares | RESOLVED: those the body references | comparing every entry would send a pair with a differing dead entry to evaluation; gate row R3 |
| 7 | what `ensure-escapes` returns | RESOLVED: the type itself | levels are absolute (§3, piece 4); builds after `E278`, whose case neutral carries its arms |
| 8 | evaluation's own cost | DEFERRED(`unknown-program/UP13`) | `docs/arcs/unknown-program-arc.md:164`; exhaustion answers `v-fuel`, an inconclusive verdict apart from a mismatch (`LEANEQFN:127-128`) |
| 9 | rows' fresh map per entry pair | RESOLVED: a named limit, `e² g` | the row algebra takes `conv` as a `Bool` function (`:835-852`); threading the map through `lib/typing/effect-row.chiral` is outside this row |
| 10 | the order against the kernel elements in flight | RESOLVED: after `enforcement/N53` and `enforcement/N54` are built, which the binding and the origin need (questions 18 and 19), and after `E287`, `E278` with `E279`, and `E308`, which change text this row rewrites; and after every other kernel or loader element whose SPEC exists when this row's SPEC is written, at 2026-11-18 `E260`, `E269`, `E270`, `E271`, `E286`, `E289`, `E290`, `E291`, `E292`, `E293`, `E307` and `E311`, and after any element whose SPEC edits one of the other seven files of §4's walk. `design-to-spec` runs on this row after the last of them is promoted. ⚑ *2026-11-18 re-audit: read as every unbuilt element whose SPEC targets one of the eight files, whatever its ledger category, the rule also holds `E245`, `E247` and `E250` (`kernel.chiral`, `E245` changing `TcR` and `CkR`), `E262` (`loader.chiral`, `parse.chiral`'s `handle-extern`), `E274` (`loader.chiral`), `E184`, `E243` and `E296` (`compile-front.chiral`), `E82` (`compile-all.chiral`), and the newly minted `E315` (`compile-front.chiral`'s `peel-globals` and `compile-all.chiral`'s `ca-round`, where it adds a refusal arm, one more exit that ends the counter; `docs/elements/specs/E315-def-refused-unlowerable-SPEC.md:151`, `:259` at `ca5bbc1b`). `E314` targets none of the eight files and is outside the rule. Twenty-six elements in all; the cost the rationale weighs grows with them* ⚑ *2026-11-18 third audit: `E316`, minted since (`docs/elements/ledger.md:569`), edits `front-load` (`lib/lowering/compile-front.chiral:518` at `fb2bc15b`, where it calls `specialize-singletons`) and ends that pass in the loader's check, so the rule's last clause holds it, and `lib/lowering/upper/specialize-singleton.chiral` joins §4's walk once it builds. Twenty-seven elements* | `N54` is the substrate: until a module keeps its constructors, probes b1 and a9 forge a stamp and a counter (§7), so the build waits on it, and `N54` waits on `N53` (`docs/arcs/enforcement-arc.md:608`). This design may run before; its SPEC is written after `N54` is promoted, as the disposition says, since rows O1, O3 and O5 read the refusal arm `N54`'s design names and the seat keeps its constructors in the form `N54`'s open question 1 picks (`docs/arcs/enforcement-arc.md:608`). ⚑ *2026-11-18 third audit: this read "This design and its SPEC may run before; `implement` may not", against the disposition's own order.* The counter re-takes every line it reaches whichever goes first: last, one SPEC is written against the final text; first, twelve SPECs already written go back through `revisit` for their lines. The cost is time: the bombs of §2 stay live meanwhile, and `UP13`'s fuel is unbuilt too. §6, *Composition*. ⚑ *2026-11-18: this row read "after `E287`, and after `E276` and `E278`"; `E276` and `E277` have built since (`51641795`, `b95fdeef`)* |
| 11 | where the one counter lives and how it threads | RESOLVED by the orchestrator, 2026-11-18, open to the author's veto: **(ii), one counter that only rises for the whole run.** `StampCounter` holds a token at quantity 1 beside its index, so it is linear (`E242`; question 12). The counter is born from the one `Origin` token the root's entry receives (question 19): the entry calls `stamp-origin` on it, hands the counter to `compile-all`, `compile-front`, `front-load` or `load-source-batched`, receives it back, and ends it with `stamp-end`. `front-load` (`lib/lowering/compile-front.chiral:511`) hands it to `load-source-batched` and receives it back in `FL`; `compile-front` and `compile-all` hand it to `front-round` and `ca-round`, which take it on through every round and return it at each exit. ⚑ *2026-11-18 re-audit revision: `stamp-origin` was a global named at one site, `front-load`, and `ca-round` ended the counter at each exit.* Each of the 125 functions of §4's walk takes it at quantity 1 and returns `(WithK R)`, `R` its present result type, so no existing result type changes; the steps of the conv family and of the escape walk return it beside their answer and memo in carriers of their own, each a data with the counter at quantity 1. A `let` or `case` that binds a result binds it at 1. The three functions with no caller (§4) take the counter as a parameter like the rest; none is a second origin. ⚑ *2026-11-18 re-audit: this read "five"; `compile-front` and `datas->n` have callers in `prog/`, and three probes there need a counter of their own (§4, §9 FLAG 2).* The row algebra's callbacks take the counter-threading form of question 17 | `:773`'s ruled option (b): "one counter threaded through evaluation for the whole run, the loader included, since two counters restarting at zero would give two values one stamp". The reconcile on the same row removed `cell-key` because its confinement was "prose nothing checks"; form (i), the counter restarted at each judgment and dropped at every result holding neither a value nor a stamp, was sound on every route the audit tried, but only while a hand-kept list of result types stays true (§8, finding 1 and FLAG 1), and it falls on the same ground. Under (ii) distinctness needs two facts. No counter is used twice: at quantity 1 the usage rules refuse it, since `qfits` admits a declared 1 only for a computed 1 (`lib/typing/qtt.chiral:40`) and `strip-binder` and `close-binder` audit every binder (`lib/typing/kernel.chiral:681`, `:693`); the same rules refuse a counter dropped on one arm and kept on another, since `qjoin` of 0 and 1 is ω (`qtt.chiral:32`); the binder rule refuses a linear value at ω (`docs/definitions/status-ledger.md:199`, `:210`), and a linear value placed in an ω field of `Pair` is refused, which is why the carriers are data of their own. Each of these was run against the seat's own form at `00be4d5c` (§7, probes q1 to q9): a reuse, a drop, a drop on one arm, a capture by a `lam`, a `Pair` holding the counter and a `let` at ω are refused, and the carrier, `stamp-end` and a `let` at 1 are accepted. No counter is born twice: `stamp-origin` takes the `Origin` token at quantity 1, the root's entry receives the one token the process holds, and no code outside the seat builds one or cases a counter open to recover it (question 19, `enforcement/N54`). A global origin, counted by no quantity, admitted two births in one function (probe q10); under the token a second birth needs a second token, refused as a reuse (a10) or, once `N54` lands, as a forgery (a9); gate rows O2 and O3, mutant MS9. Prior art: FD-143 finds long-lived state in published systems kept as "one seal around the whole run or a unique value threaded through pure steps" (`records/findings.md:4594`); (ii) is the second. A splittable supply passed down and never returned halves an `I64` range per split and runs out at depth 63, or grows a path whose comparison costs its length; Augustsson, Rittri and Synek's form is owed research (§2). Cost: §4's walk, 69 functions at 140 sites beyond form (i), the carriers, and question 17. ⚑ *2026-11-18 audit: this row read RESOLVED, born once at `load-unit` (`lib/module/loader.chiral:809`), which has no caller, under the criterion "can hold a value"; then NEEDS-AUTHOR between (i) and (ii) (FLAG 1). Settled (ii) in this revision.* |
| 12 | what a stamp's type is | RESOLVED: `lib/typing/stamp.chiral` declares `(data Stamp () (mk-stamp (w I64)))`, `(data Origin () (origin-tok (1 t Unit)))`, `(data StampCounter () (mk-stamp-counter (1 t Origin) (i I64)))`, `(data Took () (took (s Stamp) (1 k StampCounter)))`, `(data Tagged ((A (type 0))) (tagged (s Stamp) (node A)))`, `(data TagK ((A (type 0))) (tag-k (t (Tagged A)) (1 k StampCounter)))` and `(data WithK ((A (type 0))) (with-k (a A) (1 k StampCounter)))`. It exports the types `Stamp`, `Origin`, `StampCounter`, `Tagged`, `TagK` and `WithK`, the constructors `tag-k` and `with-k`, and six names: `stamp-origin : (-> (1 g Origin) StampCounter)`, `stamp-end : (-> (1 k StampCounter) Unit)`, `tag : (-> (0 A (type 0)) A (1 k StampCounter) (TagK A))`, `tag-of : (-> (0 A (type 0)) (Tagged A) Stamp)`, `node-of : (-> (0 A (type 0)) (Tagged A) A)` and `stamp-cmp : (-> Stamp Stamp Ord)` (`lib/prelude/ord.chiral:14`). It keeps, under `enforcement/N54`, the constructors `mk-stamp`, `origin-tok`, `mk-stamp-counter`, `took` and `tagged`, so no other module builds or cases one open (question 18). Inside the seat, `stamp-take` is `(case k ((mk-stamp-counter t i) (took (stamp-at i) (mk-stamp-counter t (+ i 1)))))`, `tag` is `(case (stamp-take k) ((took s k2) (tag-k (tagged s n) k2)))`, and `stamp-end` cases the counter and then its token, `(case t ((origin-tok u) u))`: the token at quantity 1 passes through once, and the index, an ω field, is read as often as the body needs (probes q1, q2, a8 and b0, §7). `stamp-at`, the seat's own map from an index to a stamp, is the one operation `KC81`'s keyed permutation replaces, with the counter's layout, which then carries the key from the origin. The checker names the six exports, `tag-k` and `with-k`, and nothing else of the seat; no `I64` leaves a stamp and none becomes one. Plain form: `stamp-origin` builds `(mk-stamp-counter g 1)`, and `stamp-at` is the index. `KC81`'s form: `stamp-at` a keyed permutation of the index. No leaf stamp exists in either form: a childless value is an untagged arm (question 13) | `Stamp`, `Origin` and `StampCounter`'s word are one constructor and one field, so each erases to its word (`lib/lowering/tal/erase.chiral:94-98`); `Origin`'s field at quantity 1, and `StampCounter`'s token field, register both types linear whatever the field's type (`E242`, `prog/gate-linear-record.chiral:126`, row P7); the index sits in an ω field because a quantity-1 `I64` cannot feed both `stamp-at` and the successor (probe q0, §7); `TagK` and `WithK`, parameterised, are linear at every instance (row P4, `:122-123`). `Tagged` is generic so the seat imports no kernel type, as `HASHCONS06`'s `α hash_consed` is generic over its node (`HASHCONS06:199`). Distinctness in both forms: `stamp-take` is the one draw, reached only through `tag`, `stamp-at` is injective, and the index rises by one per take on the one counter of questions 11 and 19; a wrap needs more than 2^62 takes. `stamp-take` and `stamp-at` need not be kept, since a bare `Stamp` labels nothing without `tagged`; the seat keeps them unexported all the same. ⚑ *2026-11-18 audit: this read "the leaf its image at 0", which a constant cannot compute from a key the counter carries.* ⚑ *2026-11-18 revision: the exports were `stamp-at : (-> StampCounter Stamp)` and `stamp-after : (-> StampCounter StampCounter)`; at quantity 1 the two cannot both read one counter, so `stamp-take` returns both and `stamp-at` moves inside the seat.* ⚑ *2026-11-18 re-audit revision: the seat exported `stamp-origin : StampCounter`, a global, `stamp-take` and `stamp-leaf`, and gate row O counted constructor names and origin sites until `N54`; §9's FLAGs. `Tagged`, `TagK`, `Origin` and `tag` are new, `stamp-leaf` and the census are gone.* The order `stamp-cmp` gives means nothing, rows I and K. The origin is the one line where `KC81`'s key enters; how the key reaches it is `KC81`'s and `key-custody/KC62`'s |
| 13 | which values carry a stamp, and where | RESOLVED: a value with a child value: `v-pi`, `v-lam`, `v-refine` always, `v-ne` with a spine or with `E278`'s `n-kcase` head, which holds the scrutinee and an environment under an empty spine (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:293`, `:329`), `v-con` and `v-tcon` with arguments, `v-row` with an entry or a variable. Such a value is `(v-st t)`, `t : (Tagged VNode)`, where `VNode` holds the seven composite arms with today's fields, `vn-pi`, `vn-lam`, `vn-refine`, `vn-ne`, `vn-con`, `vn-tcon` and `vn-row`. `Value` keeps `v-type`, `v-primty`, `v-lit-i`, `v-lit-s`, and `v-ne`, `v-con`, `v-tcon` and `v-row` for their childless instances alone, each with no field that can hold a value: `v-ne` a head from a head type that holds none (`n-var`, `n-global`, `n-prim`, and `E278`'s `n-unresolved`) and no spine, `v-con` its two names, `v-tcon` its name, `v-row` its `top`. `E278`'s `n-kcase`, which holds the scrutinee and an environment, is a head of `vn-ne` alone; the SPEC spells the two head types. A construction with a child then has no untagged arm to land in, so the builder's choice is held by the type. `Value` gains `v-st`; `v-pi`, `v-lam` and `v-refine` leave it, being never childless. Of the 18 construction sites in `kernel.chiral` five are childless (`fresh` `:584`, `stuck` `:585`, `seat-none` `:606`, `t-global` `:730`, `t-prim` `:731`) and take no counter, so `env-of` and the constants need none; a construction whose children may be empty goes through one kernel builder per arm that picks the childless arm or `tag` by emptiness; twelve sites call `tag`. `conv-neut` (`:827`) rebuilds a neutral it destructured and passes the original `(v-st t)` instead, which is now the only way to keep the stamp | the variant sits inside the record, as `HASHCONS06`'s node does (`:199`): with the arm outside, one `Tagged` could sit under two arms and be two values under one stamp. The map and the escape memo key on `tag-of`, which takes a `Tagged` alone, so a childless value cannot enter either: gate rows R8 and E5 hold it, and the mutants MS3 and MS8 of the earlier form are retired, since no leaf stamp exists to admit. Cost: each of the 58 composite patterns moves under `v-st`'s inner case on `node-of`, and a pattern on `v-ne`, `v-con`, `v-tcon` or `v-row` whose body serves both instances keeps a childless twin, 31 patterns at most (§4). ⚑ *2026-11-18 audit: `n-kcase` added; §6's Composition already gave `eval-case`'s neutral arm a stamp, and "`v-ne` with a spine" left it the leaf.* ⚑ *2026-11-18 re-audit revision: the stamp was the first field of the seven arms, and a childless value carried `stamp-leaf`.* ⚑ *2026-11-18 third audit: the childless arms kept today's fields, so `vapp`'s `(v-ne h (snoc sp a))` (`kernel.chiral:771`) and `E278`'s `(v-ne (n-kcase sv env arms dflt) nil)` (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:329`) still compiled untagged, and piece 4's walk, reading a childless neutral by its head, would miss the spine's and the scrutinee's levels: emptiness held by builder discipline alone (§10, finding 1). Row E6 and mutant MS11 hold the typed form.* |
| 14 | a value built inside the row algebra | RESOLVED: `row-add` (`:758`) instantiates `row-lub`'s result at the row's parts and builds the row itself through `tag` | a value `row-lub`'s builder returned is a value: if it holds a `Tagged`, sharing it is sharing one value, and it cannot pair a stamp with a node of its own, since `tagged` is the seat's (question 18). The counter cannot be captured: a `lam` passed at ω whose body uses a quantity-1 variable charges it ω, which the usage rule refuses (question 11), so `row-lub`'s builder cannot draw. ⚑ *2026-11-18 re-audit revision: this rested on a SPEC rule, "a stamp is taken at the construction it labels, and no closure holds one", prose §9 finding 1 refused; the type now holds it.* |
| 15 | the closure test's body comparison with no identity on terms | RESOLVED: a structural term equality, unmemoized, run once per closure pair, since a pair's success is memoized under the two closures' stamps | terms are built by the reader and the loader, outside evaluation, and carry no stamp; Shape B's term check is linear in the source on s, f and cs written twice (§4). A named limit: a body whose term shares a subterm is walked per occurrence |
| 16 | what the gate reads of the seat | RESOLVED: rows O1 to O5, each a fixture refused by the substrate, `N54`'s load refusal or the usage rule, in place of a count of names; row I, the comparator reversed; row K, `stamp-at` a fixed bijection of the index | `KC81`'s form must leave every verdict where it was, and K builds the compiler once more to show it does. A fixture refused is a verdict on a program, so `docs/decisions/decision-census-gates.md` does not reach it. ⚑ *2026-11-18 re-audit revision: row O counted constructor names and `stamp-origin` sites, a census (§9 finding 2).* |
| 17 | how a counter crosses the row algebra's `Bool` callbacks | RESOLVED: `lib/typing/effect-row.chiral` gains `set-has-k`, `set-sub-k`, `row-le-k` and `row-eq-k`, generic over the counter's type `K` at quantity 0, with one carrier declared there, `(data RowK ((K (type 0))) (row-k (b Bool) (1 k K)))`, and the callbacks typed `(-> E E (1 k K) (RowK K))`; each threads `K` by `case` and stops at the first `false`, as `E287`'s steps do. The kernel's two calls (`lib/typing/kernel.chiral:847`, `:856`) pass `vent-eq` and `conv` wrapped to that type, and `row-vle` and `row-veq` return the counter. The plain forms stay for syntax and surface | the module imports the prelude alone so that syntax, surface and the kernel can each import it (`effect-row.chiral:16`), so it cannot name the seat, and a generic `K` keeps it from needing to; a kernel-local copy of `row-le` and `row-eq` over `VEnt` and `Value` would be a second statement of an algebra the module's header calls "one block over the three components" (`:7`). `row-lub`'s callbacks at `row-add` (`kernel.chiral:758`) are `vent-never` and `val-never`, which evaluate nothing, so it needs no form; question 14 holds its builder. §4's walk finds these four sites the only calls into the set from inside a `lam` passed as a value |
| 18 | what carries "one stamp, one value" (§9 FLAG 1) | RESOLVED, by the precedent §9 cites: `HASHCONS06`'s private record. A stamp sits only in a `Tagged`, whose constructor `tagged` the seat alone applies, built only by `tag`, which draws the stamp as it builds (question 12). The kernel reads a record through `tag-of` and `node-of`. Under `enforcement/N54` the seat keeps `mk-stamp`, `origin-tok`, `mk-stamp-counter`, `took` and `tagged`. Probe b0 runs the form (exit 12: a node at stamp 1, its rebuild through `tag` at stamp 2); probe b1, the forgery `N54` refuses, compiles today and keeps a destructured stamp on a rebuilt node (exit 1). CK54 builds after `N54` (question 10) | no type carries the fact while the kernel places the stamp: a quantity-1 stamp stored in an ω field is charged ω (§9, s4). The fact needs a constructor one module applies, which chirality lacks (`lib/module/loader.chiral:201-209`, GAP-28) and `enforcement/N54` builds (`docs/arcs/enforcement-arc.md:608`), so it is that row's, already rostered, and no census stands in. `N54` as rostered keeps a constructor from both building and casing, the abstract form; `HASHCONS06:119-122` prefers a private form, which reads and matches and does not build. CK54 works under either for `Tagged`, at one call per read under the abstract form. `StampCounter` and `Origin` need the abstract form: casing a counter open outside the seat would recover its token, and a second `stamp-origin` would restart it (row O5). For `N54`'s design, two consumer facts from this row: a kept constructor of a parameterised data (`Tagged`, `TagK` public beside it), and a type whose case must stay kept. §9's s1 needs nothing more: one `tag` is one record, and placing it twice is sharing one value. §9's route with `vapp` keeping its neutral's stamp cannot be written: `vapp`'s arm `(v-ne h (snoc sp a))` (`kernel.chiral:771`) becomes a `tag` of a new `vn-ne`, a fresh stamp; row R11 and mutant MS10 hold it |
| 19 | where the one counter is born, and what makes a second birth impossible (§9 FLAG 2) | RESOLVED: from a linear `Origin` token handed to the root program's entry. Each root whose run evaluates (§4's ⚑: ten in `prog/` and the test runner) declares its entry `(=> (1 g Origin) I64)` in place of `(=> I64 I64)`, calls `stamp-origin` once on the token, threads the counter through every call that reaches evaluation, and ends it with `stamp-end` before it answers its `I64`. `stamp-origin` is a function of the token and holds no counter of its own; no code outside the seat builds an `Origin` (`N54`) or cases a counter open to recover one (row O5), so a second counter needs a second token, which the process does not hold. `run-src` (`lib/evidence/test-floor.chiral:142-144`) compiles once per fixture: `Builder` (`:80`) carries the counter in a quantity-1 field, `run-src` hands it to `compile-all` and puts the returned one back in its `ObsR`, so its callers keep their types and the floor births once per process; `prog/test-runner.prog:126` births it and hands the first `Builder` to `test-main` (`test-floor.chiral:1011`), which builds none of its own. e256 and e186 (`prog/e256-closure-dispatch.prog:70`, `prog/e186-capture-fields.prog:280`) each birth in their own entry and hand the counter to `load-source-batched` and `datas->n`; e258 (`prog/e258-seal-probe.prog:52`) hands it to `front-load`. Programs that never reach evaluation keep `(=> I64 I64)` | the native stub calls the entry once per process with one word, the zeroed arg0 (`lib/lowering/compile-emit.chiral:22-25`), and `Origin` is a one-field data over a quantity-1 `Unit`, which erases to that word, so the entry receives the token with no change to the stub, the emitter or the loader: probe a8 runs it, exit 42; a1 refuses a token dropped and a10 one used twice; a11 refuses an extern minting one at lowering, since a fresh extern does not lower; a9, a forged `(origin-tok (unit))`, compiles and births a second counter today, which is what `N54` refuses. A per-fixture birth in `run-src` would be sound, since `compile-all` answers an ELF or a message and no value crosses compiles, but that is the hand-kept reasoning §5 set aside for form (i); threading needs none. FD-143's second fit (`records/findings.md:4594`) is the shape; Clean's world handed to `Start` is owed research (§2). `records/author-calls.md:780`'s counted grade (§4, D2) is not needed. `E80`, the grant of reified capabilities to `main`, is not needed either: the token carries no authority, and when `E80` lands `Origin` can ride in its grant |

**Question 1, as ruled.** Linear comparison of shared values needs to recognize a cell met twice.
In a pure language there are two ways: read the cell's identity from the runtime, or have the
evaluator number every value it builds. The author ruled the second (`records/author-calls.md:773`),
with the direction that identities, hashes and navigation be built as seats a keyed form replaces
later. Each value with a child value carries a stamp from one counter; the memo keys on stamps;
the stamp's type is opaque to the checker, whose code holds no arithmetic on it, so the plain
counter gives way to `KC81`'s keyed permutation by a change inside `lib/typing/stamp.chiral` and
the origin's one line. The clause Shape C needed, that the map hold every cell it keys under
`checker-core/CK45`'s static free, has no counterpart: a stamp is a number in the value, and the
memo never outlives the comparison that built it.
⚑ *2026-11-18: this paragraph put options (a), (b) and (c) and recommended (a), `cell-key`.*

### 5a. The position sweep

The comparison and the escape check read types built from source nobody trusted, so the row sits
in Shard 8 (`docs/banks/attack-position.md:142-176`) and draws Shard 1's growth class. CWE lines are
`CVCWECSV`'s.

| class | CWE | today, at `file:line` | held by, in this shape |
|---|---|---|---|
| a checker bomb: a type that doubles under comparison (Shard 8, `:162`) | 407 (`:352`), 1176 (`:804`) | s40 428 s, x26 8.0 s, f26 6.6 s (§2) | construction: each pair of stamped values walked once per comparison; gate rows S, X, F and mutant MC1 |
| a checker bomb through the escape check (Shard 8, `:162`) | 400 (`:345`), 770 (`:622`), 1325 (`:907`) | es22 killed at the cap (§2) | construction: the escape walk memoized and nothing read back; rows ES, EL, mutant MC6 |
| a checker bomb through closures compared (Shard 8, `:162`) | 400 (`:345`) | cs26 killed at the cap (§2) | construction where the bodies agree (row CS, mutant MC5); `UP13`'s fuel where they differ, a named limit |
| cost that grows faster than its input, polynomially (Shard 8, `:149`) | 407 (`:352`) | the product bound and the rows' `e² g` (§3) | limit, named with its reason; `UP13`'s fuel above it |
| a run that never halts or exhausts the host (Shard 8, `:148`) | 674 (`:575`), 400 (`:345`) | evaluation is unmetered (`lib/typing/kernel-core.chiral:18-22`); recursion follows value depth | `UP13`, exhaustion an inconclusive verdict; `tools/contain/contain.sh` around every check |
| a construct that triggers a soundness hole (Shard 8, `:161`): a memo answering `true` for a pair it never proved | none in the view for a cache; 697 (`:595`, incorrect comparison) is the nearest | none: no memo exists | construction: the key is both stamps and the relation, an entry is written only after a walk returns `true`, and two values that can meet share a stamp only if they are one value, since only the seat's `tag` builds a `Tagged` (§5, questions 11 to 14 and 18), and every function that reaches evaluation returns the counter, held at quantity 1, so a reuse or a drop does not compile, and an untagged arm holds no value by its type (question 13), so neither walk reads past a child; gate rows R4, R6, R7, R8, R9, R10, R11, E4, E5, E6 and mutants MC2, MC8, MS1, MS2, MS4, MS6, MS7, MS9, MS10, MS11; the fast path answers `true` only by congruence, row R2 and mutant MC4 |
| the same hole through a forged identity: a stamp placed on a value the seat did not build, a counter cased open, or a second counter born | 697 (`:595`), the nearest, as above | none: no stamp exists; the forgeries compile today (probes b1, a9) | construction: `tagged`, `mk-stamp-counter` and `origin-tok` kept to the seat by `enforcement/N54`, which this row builds after, and the one `Origin` token the entry receives at quantity 1 (§5, questions 18 and 19); gate rows O1 to O5, R11 and mutants MS5, MS9, MS10 |
| a different answer on a second run or another host (Shard 8, `:157`) | 1176 (`:804`) is cost only; the answer class has no CWE in the view | addresses differ per run | construction: the plain counter gives every run the same stamps, and the map is never iterated, so a stamp orders only lookups; gate row I runs every row under a reversed comparator and row K under a permuted `stamp-at`, `KC81`'s form, and both must stay green |

No class the sweep finds is missing from [[bug-classes]] beyond the two `CK51` already sent to the
register (unbounded growth on the checker's own inputs; control sequences to a terminal).

## 6. The mint packet

- **Elements:** one. The stamps, the memo, the closure test and the escape walk constrain each
  other: the escape walk and the comparison share the stamps and the map, and the closure test
  calls the memoized `conv`. The SPEC may take it in two steps, the seat and the threading first
  with every verdict of the suite unchanged, then the memo, the closure test and the escape walk.
- **Not `direct`:** the counter's threading over 332 call sites in eight files, its carriers, the
  memo's threading over `E287`'s text and a new gate are choices the SPEC makes. `design-to-spec` follows the mint, at the point §5
  question 10 names.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block (`docs/arcs/checker-core-arc.md:25`).
- **Catalog row:**
  `| E<NN> | **The comparison and the escape check visit each pair of shared cells once**: a stamp seat, lib/typing/stamp.chiral (Stamp, one field; Origin, a quantity-1 token; StampCounter, its index beside the token, so linear; Tagged, a stamp and a node, built only by tag, which draws as it builds; the carriers TagK and WithK; stamp-origin, stamp-end, tag, tag-of, node-of, stamp-cmp; the constructors of Stamp, Origin, StampCounter and Tagged kept to that module by enforcement/N54, so no stamp sits on a value the seat did not build); one counter per process, born from the one Origin token the root's entry receives, held at quantity 1, taken and returned by every function that reaches evaluation and ended by stamp-end in the entry; a counter-threading form of the row algebra's Bool callbacks in lib/typing/effect-row.chiral; each value with a child value is a Tagged node under one Value arm, a childless value an untagged arm with no field that can hold a value; conv and subtype take the counter and thread a map of completed successes keyed by relation and both stamps over lib/prelude/map.chiral, one map per top-level call, childless values outside it; a closure pair with equal bodies over convertible referenced captured entries answers true without application; ensure-escapes walks the value once per stamp against E276's two refusals and returns the type unshifted. A keyed permutation of the counter (key-custody/KC81) replaces stamp-at and the counter's layout inside the seat with no change to the checker. Evaluation's cost stays UP13's | law | how a kernel compares terms with sharing: Lean 4's pointer-pair cache and success and failure pair caches, Rocq's physical equality, hash-consing and closure fast test, Agda's pointer short cut and fuel (FD-177); linear sharing equality, Condoluci, Accattoli, Sacerdoti Coen (SHAREQLIN); tagged hash-consing under a private type, Filliâtre and Conchon (FD-184, HASHCONS06); a unique value threaded through pure steps (FD-143) | PAPER | PRB-183: conv, subtype and ensure-escapes walk the value graph as a tree; s40 428 s, x26 8.0 s, f26 6.6 s, cs26 and es22 killed at 1024 MB, each on a program the rule accepts | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | Shared cells compared once: lib/typing/stamp.chiral, the seat, its constructors kept by enforcement/N54; Value's seven composite arms under one Tagged arm (lib/typing/kernel.chiral:25-37); one counter at quantity 1, born from the Origin token each evaluating root's entry receives, through every function reaching eval-term, clos-apply and vapp (125 at 332 call sites at 77c954cf, in kernel.chiral, module/loader.chiral, surface/parse.chiral, module/load-batch.chiral, lowering/compile-front.chiral, lowering/compile-all.chiral, typing/kernel-core.chiral), Builder in evidence/test-floor.chiral and eleven entries in prog/; the row algebra's counter form (typing/effect-row.chiral); conv family and subtype thread a success map (kernel.chiral:777-942 at 53dcde30, after E287); closure fast path; ensure-escapes (:1525-1534 at 53dcde30, rewritten after E278) a memoized walk returning the type | checker-core/CK54 | SH |`
- **Size:** 8 source files and one new beside the gate. `lib/typing/stamp.chiral`, new: seven data
  declarations, six exported definitions and two of its own (`stamp-take`, `stamp-at`), about 50
  lines. `lib/typing/kernel.chiral`: `VNode` and the `v-st` arm; the 58 composite patterns moved
  under `v-st`'s inner case and at most 31 childless twins; 12 construction sites through `tag`
  and one builder per arm that may be childless, about 120 to 200 lines beyond the stamp in place; the counter in 82 signatures and their lambdas and at 248 call sites, every
  one unpacking a carrier; the memo, its comparator and wrappers, the term equality over seventeen
  arms and the referenced-index walk, and the escape walk as before (about 180 to 240 lines). About
  900 to 1,050 lines touched, growing by 650 to 800. `lib/module/loader.chiral`: 16 functions at 39
  sites, about 150 lines touched. `lib/surface/parse.chiral`: 13 functions at 22 sites, about 90.
  `lib/lowering/compile-front.chiral`: 8 functions at 11 sites, the two patterns at `:73-74` and
  `front-load` taking the counter in place of the origin, about 50. `lib/module/load-batch.chiral`: 3 functions at 7 sites, about
  25. `lib/lowering/compile-all.chiral`: `ca-round` and `compile-all` at 4 sites and the counter returned
  at `ca-round`'s exits, about 15. `lib/typing/kernel-core.chiral`: `recheck`, about 5.
  `lib/typing/effect-row.chiral`: the carrier and four functions, about 30 new. About 1,300 to 1,450
  lines touched in all before the layer, 1,420 to 1,650 with it; and beyond the eight files the
  eleven entries of §4's ⚑ and `lib/evidence/test-floor.chiral`'s `Builder`, `run-src` and
  `test-main`, about 5 to 8 lines each, about 90. Basis for the layer: one or two lines per
  pattern moved, up to three per twin, as b0's `swap` reads (§7). Basis: §4's walk at `77c954cf`, two lines per function for its signature and
  lambda, one per site, and two more per site that unpacks a carrier, which under (ii) is every site.
- **The gate:** a phase of typed-source rows compiled by the compiler under test at a 2 s deadline
  each, on `E289`'s Phase 88 form (`docs/elements/specs/E289-refusal-reads-back-what-built-SPEC.md:355-379`):

  | row | what | before | after |
  |---|---|---|---|
  | S | s at 40 | stopped past 428 s | `OK` |
  | X | x at 40 | past the deadline (x26 8.0 s) | `OK` |
  | F | f at 40 | past the deadline (f26 6.6 s) | `OK` |
  | CS | cs at 40 | killed at the cap | `OK` |
  | ES | es at 40 | killed at the cap | `OK` |
  | EL | es's type at a `let` site, at 40 (after `E276`) | killed at the cap | `OK` |
  | S2, X2, CS2, ES2 | each at 2 | `OK` | `OK` |
  | R1 | s at 40 against a second writing whose leaf is `(nd (lf) (lf))` (after `E292`) | killed in the refusal's quote (r22, §7) | `load: type mismatch` |
  | R2 | two closures with one body whose one referenced captured entry differs | `load: type mismatch` | `load: type mismatch` |
  | R3 | cs at 40 written twice with a captured entry the body never reads differing | killed at the cap | `OK` |
  | R4 | `(D a a)` wanted, `(D a′ b′)` got, `a′` agreeing with `a` and `b′` not | `load: type mismatch` | `load: type mismatch` |
  | R6 | a pair related by `subtype` and not by `conv`, asked both ways in one comparison | `load: type mismatch` | `load: type mismatch` |
  | E1 | a branch type naming a branch binder through a closure's captured entry (C26's form, `prog/gate-effect-row.chiral:262`) | refused, `case branch type mentions branch binders` | the same |
  | E2 | `E276`'s dangling form | refused under `jg-esc-dangling` | the same |
  | E3 | a branch type holding a closure that captures a branch binder its body never reads, then compared under a new binder at that level | `OK` | `OK` |
  | R7 | `(D (k 1) (k 2))` wanted, `(D (k 1) (k 1))` got | `load: type mismatch` | `load: type mismatch` |
  | R8 | two parameters `x` and `y`; `(D x x)` wanted, `(D x y)` got | `load: type mismatch` | `load: type mismatch` |
  | R9 | an application whose codomain builds a value beside its argument, `(D x (nd x (lf)))` at `(nd (nd (lf) (lf)) (lf))`, checked against a want sharing one cell in two places, `(D (nd p (lf)) p)` under `(let (p (nd (lf) (lf))) …)` | `load: type mismatch` | `load: type mismatch` |
  | R10 | `D` over two `(-> Tr Tr)` parameters; `(D (lam (z) (nd z (lf))) (lam (z) (nd z (lf))))` wanted, `(D (lam (z) (let (w 0) (nd z (lf)))) (lam (z) (nd (lf) z)))` got: the first pair differs as terms and converts, so it is applied and proven; the second is applied at the same level and does not convert | `load: type mismatch` | `load: type mismatch` |
  | E4 | a branch type holding two closures, the first body a composite over its own parameter alone, the second the same shape naming a branch binder | refused, `case branch type mentions branch binders` | the same |
  | E5 | a branch type `(T2 o l)`, `o` an outer variable read before `l`, a branch binder | refused, `case branch type mentions branch binders` | the same |
  | E6 | a `let` over a one-constructor case whose branch type is `(T (o l))`, `o : (-> Tr Tr)` a parameter, `l` a branch binder (§10, probe e6) | refused, `case branch type mentions branch binders` (e6) | the same |
  | HP | hp at 40 (`CK56`'s source, §2) | killed at the cap (hp22) | `OK` |
  | R11 | parameters `g : (-> Tr Tr Tr)`, `x`, `y`, `z`; want `(let (q (g x y)) (D q q))`, got `(let (p (g x)) (D (p y) (p z)))` (§9 finding 1) | `load: type mismatch` | `load: type mismatch` |
  | O1 | a module outside the seat builds `(tagged s n)` over a stamp it read, b1's form | `OK` (b1) | refused at load, `N54`'s arm |
  | O2 | an entry `(=> (1 g Origin) I64)` that calls `stamp-origin` on its token twice, a10's form | `load: linear binder usage mismatch` (a10) | the same |
  | O3 | a module outside the seat builds `(origin-tok (unit))` and births a second counter, a9's form | `OK`, exit 7 (a9) | refused at load, `N54`'s arm |
  | O4 | an `extern` declared to return an `Origin`, a11's form | refused, `extern does not lower` (a11) | the same |
  | O5 | a module outside the seat cases a `StampCounter` open and passes its token to `stamp-origin` | `OK` | refused at load, `N54`'s arm |
  | I | every row above under the map's comparator reversed | | each row's verdict unchanged |
  | K | every row above under a compiler built with `stamp-at` a fixed bijection of the index (the SPEC picks one, an odd multiplier modulo the word) | | each row's verdict unchanged |

  **The mutant that must redden:** **MC1**, the memo never consulted: S, X, F past the deadline.
  **MC2**, the key built from the wanted side alone: R4 `OK`. **MC4**, the fast path answering
  `true` on equal bodies alone: R2 `OK`. **MC5**, the fast path comparing every captured entry:
  R3 killed. **MC6**, the escape walk unmemoized: ES and EL killed. **MC7**, the escape walk not
  entering closures: E1 `OK`. **MC8**, the key without the relation: R6 `OK`. **MS1**, `stamp-take` returning the counter
  unadvanced, so every value takes one stamp: R4, R7 `OK`. **MS2**, `eval-args` evaluating every
  argument from one counter: R7 `OK`. **MS4**, `infer-app2` evaluating the codomain from the
  counter it handed the argument: R9 `OK`.
  **MS5**, the seat exporting `tagged`: O1 `OK`. **MS6**, the conv family's
  lambda arm handing back the counter it was given: R10 `OK`. **MS7**, the escape walk handing back
  the counter it was given at a closure: E4 `OK`. **MS9**, the restart: `clos-apply` ends the counter it is handed with
  `stamp-end` and births a new one; with no `Origin` in scope it cannot, so the mutated compiler's
  build is refused, which is the first red; built a second time with the seat exporting
  `origin-tok`, R10 `OK`, since each body of each pair takes the new counter's first stamp and the
  second pair meets the first pair's entry, and O3 `OK`. **MS10**, `vapp`'s neutral arm rebuilding
  `(tagged s (vn-ne h (snoc sp a)))` under the stamp it destructured: the build is refused at load
  by `N54`; built a second time with `tagged` exported, R11 `OK`. **MS11**, `vapp`'s neutral arm
  on a childless neutral building `(v-ne h (snoc sp a))` untagged: the childless arm has no spine,
  so the build is refused at load, the first red; built a second time with the spine field given
  back, E6 `OK`, since the escape walk reads `o`'s head alone. MS3 and MS8 of the earlier form
  are retired: no leaf stamp exists to admit (§5, question 13). A restart at a judgment's entry,
  form (i)'s birth, needs a token the judgment does not hold, so it does not build.
  MS2, MS4, MS6 and MS7 reuse a counter, so under quantity 1 the build of the mutated compiler
  refuses each with `usage`, and that refusal is the first red; each is built a second time with
  `StampCounter`'s field at ω, where its verdict row above reddens. Red sets are reasoned from the
  rows; the SPEC pins them by the first green run. About 200 to 260 lines of generator and judge,
  and one more compiler build for K.
- **Composition, in the build order on `kernel.chiral`.**

  | element | touches what this row reads or edits | this row re-takes |
  |---|---|---|
  | `enforcement/N53`, then `enforcement/N54` (rostered, `unminted`) | name scope by import, then a constructor kept to its module (`docs/arcs/enforcement-arc.md:607-608`) | **required first**: the seat keeps `tagged`, `mk-stamp`, `mk-stamp-counter`, `origin-tok` and `took`; rows O1, O3 and O5 read `N54`'s refusal. `N54`'s row names CK54 as a consumer since `d730cb59` (its ⚑ of 2026-11-18) |
  | `E276` (built, `51641795`) | `ensure-escapes`: a refusal parameter, the `let` site, the dangling clause quoting above every level held | the walk keeps both refusals and the parameter and replaces the quote, at `HEAD`'s text |
  | `E277` (built, `b95fdeef`) | `infer-app2`, a `Judg` arm | the counter through `infer-app2`'s two evaluations |
  | `E278` with `E279` | `n-kcase` and `n-unresolved`; `head-eq` takes the level; `fold-atoms` returns a `Maybe` | **required first**: `eval-case`'s neutral arm is one more construction taking a stamp; the conv family's neutral arms threaded; the escape walk enters `n-kcase`'s arms |
  | `E287` | every step of `conv-struct`, `conv-neut`, `vent-eq`, `conv-spine` and `subtype` becomes a `case` | **required first**: the map and the counter thread through `E287`'s text; Phase 58's ME and MH needles on those lines (`tools/test/effect-row.sh:143`, `:148`) re-taken, red sets kept |
  | `E308` | `vapp`'s `v-ne` arm folds closed arithmetic | **required first**: `vapp` is a site of the counter; a folded literal is childless, a kept neutral takes a stamp |
  | `E286`, `E291` | `check-against`, `con-with-targs` | builds first; the counter through both |
  | `E289`, `E292` | `subsume`'s refusal read-back and its budget | builds first; the refusal stays theirs, and its read-back meets the stamp in each arm pattern; the stamp is a revisit trigger for `CK51`'s Shape C, sharing kept in the printed term (`docs/arcs/parts/checker-core-CK51.md:184-190`) |
  | `E290` | `solve-slots`, whose result holds values | builds first; it returns the counter |
  | `E260`, `E269`, `E270`, `E271`, `E293`, `E307`, `E311` | specced kernel and loader rows (`docs/elements/specs/`) | build first; the line shift, and the counter through what each adds |
  | `E245`, `E247`, `E250`, `E262`, `E274`, `E184`, `E243`, `E296`, `E82`, `E315`, `E316` | SPECs at `design` that target `kernel.chiral`, `loader.chiral`, `parse.chiral`, `compile-front.chiral` or `compile-all.chiral` (§5 question 10, ⚑ of the re-audit and of the third audit) | build first; the line shift, and the counter through what each adds, `E315`'s refusal arm in `ca-round` ending it, and `E316`'s re-check of `specialize-singletons`' output in `front-load` taking it |
  | any unbuilt element whose SPEC edits `parse.chiral`, `load-batch.chiral`, `compile-front.chiral`, `compile-all.chiral`, `kernel-core.chiral` or `effect-row.chiral` | | builds first, as §5 question 10 orders; the counter through what each adds |
  | `E312`, and any kernel element specced after this row's SPEC | | written against the threaded text, after this row builds |
  | `checker-core/CK56` (draft, unminted) | `con-with-targs`' solved arm, a `fits-in` walk over values | written after this row: `fits-in` takes the counter, and a walk over shared values keeps a memo by stamp as piece 4 does |

  The build edits neither `diag.chiral` nor `pretty.chiral`.
- **Roster cell,** for the arc's owner: the scaffolder moved `docs/arcs/checker-core-arc.md:672`
  from `open` to `designed`. Its text names the comparison; the mint's catalog row adds the escape
  check, which PRB-183's owner line gives this row.
- **Related:** `UP13`, `E287` (`checker-core/CK44`), `E276` (`CK40`), `E278` (`CK42`), `E292`
  (`CK51`), `CK45`, `key-custody/KC81`, `enforcement/N54`, `lowering-and-emit/LE53`,
  [[banks/attack-position]], `records/findings.md` FD-177, `records/lenses/problems.md` PRB-183,
  `records/author-calls.md:773`.

## 7. Probes

At `HEAD` `ef5a40c9`, `bin/chirality-bin` as tracked. Each is one `bin/chirality check`, contained
at 1024 MB, stopped at 60 s; peaks are `contain.sh`'s. Sources in `ck54/p/`, generators `gen.py`,
`genc.py`, `gene.py`, `genr.py` beside them.

| # | source, abridged | verdict | means |
|---|---|---|---|
| x2 to x26 | `(extern e (T <s's lets>))`, `(def h (T (let (junk 0) <s's lets>)) e)` | `OK`; 0.55 s at 2; 0.58, 0.86, 2.12, 8.01 s at 20 to 26; 13 to 17 MB | the terms differ and the values agree; time quadruples per two levels |
| f2 to f26 | `(T (let (f (the (-> Tr Tr) (lam (y) (nd y y)))) (f (f … (lf)))))` written twice | `OK`; 0.47, 0.85, 2.09, 6.64 s at 20 to 26; 13 to 17 MB | sharing through `clos-apply` |
| fe20 | f20's extern beside `(def h I64 0)` | `OK`, 13 MB | forming it is linear |
| cs2 to cs26 | `CK51`'s c type, `(Tag (let (d1 …) … (lam (z) (dN z))))`, written twice | `OK` to 24, peak 13, 26, 35, 71, 216, 794 MB at 2 to 24; **26 killed, 1024 MB, 2.3 s** | the lambda arm evaluates `2^N` applications |
| es2 to es24 | `(def g (-> Tr I64) (lam (t) (let (y (case t ((lf) e) ((nd l r) e))) 0)))`, `e : (T aN)` | `OK` to 20, peak 17, 40, 402 MB at 2, 16, 20; **22 and 24 killed, 1024 MB** | `ensure-escapes`' quote on an accepted program |
| r2 to r26 | s's type against a writing whose `a0` is `(nd (lf) (lf))` | r2 `load: type mismatch`; **r22, r24, r26 killed, 1024 MB** | the refusal's quote, `CK51`'s route d, which `E292` bounds; R1 needs both rows |

**The counter's quantity, at `00be4d5c`** (`lib/` identical to `77c954cf`'s). One `bin/chirality
check` each, contained at 1024 MB, peaks 8 to 10 MB, sources in `ck54r/p/` beside the walk. Every
probe carries the seat's form: `Stamp`, `(data SC () (sc (1 t Unit) (i I64)))`, the carriers
`Took` and `(WK A)`, `origin`, `take` and `stamp-end` as §5 question 12 writes them.

| # | the body under test | verdict |
|---|---|---|
| q0 | the index itself at quantity 1, `(sc (1 i I64))`, read out by a function and bound by `let` for the stamp and the successor | `load: linear binder usage mismatch` |
| q1 | `take` the counter, return the next one in `(wk true k2)` | `OK` |
| q2 | `stamp-end` the counter | `OK` |
| q3 | `(pair 0 k)` | `load: linear field snd` |
| q4 | `take` the counter, return the one it was given | `load: field binder usage mismatch` |
| q5 | drop the counter, return `true` | `load: linear binder usage mismatch` |
| q6 | return the counter on one arm and `origin` on the other | `load: linear binder usage mismatch` |
| q7 | a `lam` passed as a value whose body returns the counter | `load: linear binder usage mismatch` |
| q8 | bind `take`'s result with `let` at ω | `load: let binds a linear value at quantity omega -- a linear value must be bound at 1` |
| q9 | the same `let` at 1 | `OK` |
| q10 | `take origin` twice in one body, each counter ended | `OK`: a global origin admits a second birth; question 19 removes the global |

**The walk of §4, at `77c954cf`.** A parser of top-level `def` forms over the eight files, its
method stated in §4 so it can be re-taken; the script sat in the scratchpad at
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck54r/walk.py`, which does
not persist. It ran under `tools/contain/contain.sh -m 1024`, peak 23 MB. A `grep -oE` of the
set's names at form heads in `loader.chiral` gives the same 39 sites.

**The binding and the origin, at `7297844e`** (§9's FLAGs). Each one `bin/chirality check` or
`run` under `tools/contain/contain.sh -m 1024 -t 900`, peaks 8 to 19 MB. Sources in the scratchpad
at `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck54b/`, which
does not persist; each carries the seat of question 12 written out in one file, with every
constructor public, since nothing can keep one yet.

| # | the body under test | verdict |
|---|---|---|
| a1 | `(porttype Origin)`; an entry `(=> (1 g Origin) I64)` that drops `g` | `load: linear binder usage mismatch` |
| a2 | the same porttype, the entry returning it in `(fin 42 g)` | `compile-main does not lower: parameter 1: Origin has no runtime carrier` |
| a3 | a2 with a counter holding the porttype as its token | the same, for `origin` and `finish` as well |
| a5 | `(the Origin n)` over an `I64` | `load: type mismatch` |
| a6 | an entry taking the existing `Env` porttype, closed by `env-close` | `extern does not lower: env-close` |
| a8 | the seat with `Origin` a data over a quantity-1 `Unit`; the entry `(=> (1 g Origin) I64)` calls `stamp-origin`, takes two stamps, ends the counter, answers 40 plus the second stamp's word | runs, exit 42 |
| a9 | a8's seat; the entry ends its own counter, then births a second from `(origin-tok (unit))` built by a `forge` def | runs, exit 7: the forgery `N54` refuses |
| a10 | the entry calls `stamp-origin` on its one token twice | `load: linear binder usage mismatch` |
| a11 | an `extern origin-mint (=> Unit Origin)` feeding `stamp-origin` | `extern does not lower: origin-mint` |
| b0 | the seat with `Tagged` and `tag`; a tree `(data Tr () (tlf) (tst (t (Tagged TrN))))` over `(data TrN () (tnd (l Tr) (r Tr)))`; one node tagged, then swapped and rebuilt through `tag` | runs, exit 12: stamps 1 and 2 |
| b1 | a node built by `(tagged (mk-stamp 1) …)` outside `tag`, and a swap that cases `tagged` open and rebuilds under the stamp it held | runs, exit 1: two values under stamp 1, the forgery `N54` refuses |

*Prior next step, kept:* `pipeline-audit` at DESIGN level on this file, question 11's reading of `:773` among
what it tests; then `python3 tools/pack/pack.py checker-core/CK54 --mint`; `design-to-spec` at the
point §5 question 10 names.

⚑ *2026-11-18 audit: `ck54/` is absent from the scratchpad, so none of these sources can be re-run
as written. The gate's generator rebuilds them; until then this table is the record.*

## 8. Design audit, 2026-11-18

At `HEAD` `d1285370`. `lib/typing/kernel.chiral` is byte-identical to `53dcde30`'s, where §4 and §5
counted. §2's citations were read against `ef5a40c9`, the commit §2 names, and §5's against
`53dcde30`. No compiler was built and no probe was run: every finding below is read from source.

**Verdict: BLOCKED** on FLAG 1. Nothing is minted; the roster row stays `designed`.

**Finding 1, soundness: two values with one stamp inside one comparison, under question 11 as
written.** Question 11 returned the counter only from a result that "can hold a value" and dropped
it at `Bool`. A step of the conv family returns its answer and its map, and the map holds stamps,
which the criterion did not count. Under it, R10's comparison goes: the first argument pair is two
closures whose bodies differ as terms, so both are applied at a fresh level, the bodies built at
stamps `c` and `c+1`, proven convertible, and `(c, c+1)` recorded; the step hands back `c`; the
second pair is applied at the same level, its bodies drawn at `c` and `c+1` again, and the map
answers `true` for two values that do not convert. The escape walk has the same hole between two
sibling closures (E4), and a second one of its own: piece 4 memoized "once per stamp", and every
variable neutral carries the one leaf stamp, so the first variable's levels answer for a branch
binder met after it (E5). Neither route goes through the loader or the global environment: a `Sig`,
a `DataDecl` and a `Reason` hold terms alone (`lib/typing/kernel.chiral:233-243`,
`lib/surface/data.chiral:34`, `lib/typing/diag.chiral:128-148`), a global evaluates to a childless
stuck neutral (`kernel.chiral:730`), and the loader's one value carried between judgments, the data
parameters' context, is built by `params-ctx` and handed on with the counter after it
(`lib/module/loader.chiral:677-680`, `:753`, `:779`). A closure's environment and `E278`'s case
neutral are built under the judgment's own counter. **FIX** applied: the criterion now reads "a value
or a stamp", piece 2 and piece 4 return the counter at every step, the escape memo admits no leaf,
and R10, E4, E5 with MS6, MS7, MS8 carry it. The corrected form holds on every route tried. It
still departs from `:773`'s text and rests on a list of result types no type checks, so question 11
goes to the author (FLAG 1).

**Finding 2, the counter's birth.** `load-unit` (`lib/module/loader.chiral:809`) has no caller.
The compiler loads through `lib/lowering/compile-front.chiral:513`, `load-source-batched`, and
`lib/surface/parse.chiral`'s `load-form`, which calls `load-def`, `load-finish`, `load-declare`,
`load-extern`, `load-data` and `load-data-group` directly and runs `infer` itself at `:894`;
`lib/typing/kernel-core.chiral:58` runs `infer` in `recheck`. §4's call-graph walk named neither
file. **FIX** in §4, §5 question 11 and §6's size.

**Finding 3, the seat.** `stamp-leaf : Stamp` takes no counter, so under `KC81`'s form it cannot be
"the key's image at 0" while the key rides in the counter. **FIX**: the leaf stays one constant word
in both forms, and soundness rests on no memo keying a leaf (rows R8, E5), which the plain form also
has. With that, the five operations hold: `Stamp` and `StampCounter` are one constructor and one
field each, so each erases to its word (`lib/lowering/tal/erase.chiral:94-98`, `E265`), the checker
names nothing else, and a keyed permutation replaces `stamp-at` and the counter's layout inside
`stamp.chiral` alone. `GAP-28` and `enforcement/N54` exist as cited.

**Finding 4, which values are stamped.** Question 13 stamped "`v-ne` with a spine", which leaves
`E278`'s `n-kcase`, built under an empty spine with a scrutinee and an environment
(`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:293`, `:329`), on the leaf,
against §6's Composition, which gives that construction a stamp. **FIX** in question 13 and piece 2.

**Finding 5, the roster cell's second clause.** `docs/arcs/checker-core-arc.md:672` says the memo
covers `CK56`'s hp; the design did not carry it. hp is `subtype`'s `v-pi` arm, which pieces 2 and
3 reach. **FIX**: §1, §2's table, gate row HP, and a Composition row for `CK56`.

**The gate.** MS1 to MS5 redden as stated: under MS1, R4's first argument pair is proven at one
stamp pair and the second meets it; under MS2, R7's two wanted arguments share a stamp; under MS3,
R8's `x` and `y` share the leaf; MS4 is R9's own shape; MS5 is a grep. MC3 and R5 are absent from
the numbering, which no row needs. Row K builds a second compiler with `stamp-at` permuted, which
tests only that the order means nothing.

**Build order.** The sixteen unbuilt elements question 10 names each have a SPEC under
`docs/elements/specs/` and stand at `design` in `docs/elements/ledger.md`; `E276` and `E277` are
built, and the order holds. None of their SPECs
adds a value to `Reason`, `CkR`, `ChkR` or `UR`, which form (i) needs. **Citations.** Fixed:
`:716` to `:717`, `erase.chiral:113-120` to `:119-124` (`backend-open` is at `:124`), the ledger
row's `ensure-escapes` lines dated to `53dcde30`. The rest resolve at the commit their section
names. The revisit's one-counter count, 52 functions at 179 sites, is not reproducible from §4's
per-file figures and was not re-counted.

**Prior art.** FD-177 pins the three kernels and SHAREQLIN. Owed research, unpinned: Filliâtre and
Conchon's hash-consing paper, the published form nearest a per-value tag drawn from one counter; and
Augustsson, Rittri and Synek's splittable name supply, the form question 11 sets aside. Either may
bear on FLAG 1, since both answer how a pure program keeps names distinct without threading one
counter everywhere.

**FLAG 1, blocking.** *`:773` ruled one counter threaded for the whole run, the loader included,
"since two counters restarting at zero would give two values one stamp". The design restarts the
counter at each judgment and drops it wherever a result holds neither a value nor a stamp. As first
written that was unsound (finding 1); corrected, it holds on every route the audit tried, but its
soundness depends on a hand-kept list of result types that nothing checks. Which form does the
counter take: (i) the design's, corrected, with the list stated in the SPEC and a gate row per
dropped kind; or (ii) `:773`'s text, one counter that only rises, which needs no list and can be
held at quantity 1 so the checker refuses a reused or dropped counter, at the cost of 52 more
functions at 179 sites in `kernel.chiral` and `loader.chiral`, `parse.chiral`'s driver and
`load-batch.chiral`, and a counter-threading form of the row algebra's `(-> V V Bool)` callbacks in
`lib/typing/effect-row.chiral`?*

**Next:** the author answers FLAG 1; this file takes the answer into §5 question 11, §3 and §6; then
`pipeline-audit` at DESIGN level again, and on PASS `python3 tools/pack/pack.py checker-core/CK54
--mint`.

## 9. Design re-audit, 2026-11-18

At `HEAD` `ca5bbc1b`. The eight files of §4's walk, `lib/typing/qtt.chiral` and
`lib/lowering/tal/erase.chiral` are byte-identical to `53dcde30`'s, so §4's and §5's line numbers
hold; §2's kernel citations hold at `ef5a40c9`, the commit §2 names. Scratch sources and the walk
sit in `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck54a/`,
which does not persist.

**Verdict: BLOCKED** on FLAG 1 and FLAG 2. Nothing is minted; the roster row stays `designed`.

**Re-taken.**

- **The walk.** A parser written fresh by §4's stated method (every top-level `def` of the eight
  files, comments and strings stripped; a function in the set when its body reaches a seed through
  calls at any depth; a site a member's name at a form head, counted in the file that holds it)
  gives 125 functions at 332 sites, each file's pair as §4's table gives it. It ran under
  `tools/contain/contain.sh -m 1024 -t 900`, peak 16 MB. Reading every atom in place of form heads
  gives the same 125 at 332. The count holds; two claims beside it did not (§4's ⚑).
- **The quantity probes.** Rebuilt from §7 under the seat's own names (`StampCounter`,
  `mk-stamp-counter`, `stamp-take`, `stamp-end`, `stamp-origin`, `Took`, `WithK`), each one
  `bin/chirality check` under `tools/contain/contain.sh -m 1024 -t 900`, peaks 8 to 19 MB: q4,
  `take` the counter and return the one it was given, `load: field binder usage mismatch`; q10, two
  draws from `stamp-origin` in one body, each counter ended, `OK`. Both as §7 records.
- **MS9.** Reddens R10 as stated: each body applied in `clos-apply` draws the restarted counter's
  first stamp, so the second pair meets the first pair's entry.

**Finding 1, soundness: one stamp on two values.** Quantity 1 holds the counter; nothing holds a
stamp. `Stamp` is an ordinary type (§5 question 12), `took`'s `s` is an ω field, and a value's stamp
is read by any pattern over it. With a test data `(data V () (vleaf) (vnode (s Stamp) (l V) (r V)))`
beside the seat:

| # | the body under test | verdict |
|---|---|---|
| s1 | one `stamp-take`, its `s` placed in three `vnode` constructions | `OK` |
| s2 | a `vnode` destructured and rebuilt with its children swapped, under the stamp it held | `OK` |
| s3 | s1 with `Took`'s field declared `(1 s Stamp)` | `load: field binder usage mismatch` |
| s4 | `Took`'s field at 1, `s` placed in one construction | `load: field binder usage mismatch` |

s4 shows the type cannot carry "one draw, one construction" while `Value` stays unrestricted: a
quantity-1 binder stored in an ω field is charged ω. The kernel's rebuilds are where the slip
comes naturally: `vapp`'s neutral arm `(v-ne h (snoc sp a))` (`lib/typing/kernel.chiral:771`),
`row-add`'s `(v-row tp es (snoc vs x))` (`:759`), and `conv-neut`'s neutral read as a row (`:827`),
which question 13 already settles by hand. A route, with `vapp` keeping the stamp it destructured:
parameters `g : (-> Tr Tr Tr)`, `x`, `y`, `z`; the want `(let (q (g x y)) (D q q))`, the got
`(let (p (g x)) (D (p y) (p z)))`. Both of the got's arguments carry `p`'s stamp, both of the want's
carry `q`'s; the first pair is walked, proven and recorded, and the second, `(g x z)` against
`(g x y)`, meets the entry and answers `true`. No row or mutant of §6 reaches this: MS1 to MS9
mutate the counter, the map, the leaf and the origin, and none keeps a destructured stamp. The
design's carrier for the fact is question 14's SPEC rule, "a stamp is taken at the construction it
labels", which is prose: the ground on which `records/author-calls.md:773` removed `cell-key` and §5
removed form (i). FD-184 item 6 (`records/findings.md:5751`) pins the precedent's answer:
Filliâtre and Conchon keep the tag and the node in one `private` record that the library alone
builds and any code may read and match, so a tag never sits on a value the library did not tag.
FLAG 1.

**Finding 2, the origin: row O is a census.** Row O reads the source at test time and counts the
sites that name `stamp-origin`. That is a census in [[decisions/decision-census-gates]]'s sense,
and it carries none of the residue that decision requires (`docs/decisions/decision-census-gates.md`,
*The ruling*). It counts sites where the invariant is births whose values can meet. `front-load` is
one site and births once per call, so a process that calls it twice births twice and row O passes.
One does today: `run-src` (`lib/evidence/test-floor.chiral:142-144`) calls `compile-all` once per
fixture it observes, so the test floor births once per fixture. No value crosses from one compile
to the next there, since `compile-all` answers an ELF or a message, and that reasoning is the
hand-kept kind §5 set aside for form (i).
And question 11's own threading needs births outside `front-load`: `prog/e256-closure-dispatch.prog`
and `prog/e186-capture-fields.prog` load through `load-source-batched` and call `datas->n`, both of
which take the counter (§4's ⚑), so each `compile-main` must draw from `stamp-origin`. Row O's
text refuses those sites if it scans `prog/` and never sees them if it scans `lib/` alone. It is the
only guard of the second distinctness fact (probe q10). Whether it is a stand-in: for the two
constructors the design names the successor, `enforcement/N54`; for the origin it names none and
keeps the count in row O for good, so a census stands where a type would. The substrate that
would carry it is a counted grade on a global's uses, which `records/author-calls.md:780`
(`unreviewed`, opened from `emitted-speed/X12`) is deciding; under its option (b), a site count, the
checker could hold `stamp-origin` to one use. FLAG 2.

**FIX, applied.**

- §2, prior art for stamps: the paragraph said `records/findings.md` held no hash-consing row and
  called Filliâtre and Conchon unpinned; FD-184 pins it as `HASHCONS06`. The search was
  case-sensitive. The catalog row of §6 cites FD-184 in place of "unpinned".
- §4: "no other file under `lib/` or `prog/` calls a member of the set" is false for eleven files;
  `compile-front` and `datas->n` have callers in `prog/`; four of the 125 do not take and return the
  counter. Corrected in place, question 11's "five functions with no caller" made three, and the
  three gated probes added to §6's size.
- §5 question 10: read as every unbuilt element whose SPEC targets one of the eight files, its rule
  also holds `E245`, `E247`, `E250`, `E262`, `E274`, `E184`, `E243`, `E296`, `E82` and the newly
  minted `E315`, whose SPEC edits `peel-globals` and `ca-round`
  (`docs/elements/specs/E315-def-refused-unlowerable-SPEC.md:151`, `:259` at `ca5bbc1b`). `E314` targets none of
  the eight files. The list and §6's Composition carry them; twenty-six elements now precede the
  SPEC, which lengthens the wait question 10's rationale accepted.

**Citations.** Read at `ca5bbc1b`: `front-load` at `compile-front.chiral:511`, its two callers at
`:523` and `compile-all.chiral:67`, `ca-round` at `:34`, `kind-univ?` at `:77`; `qjoin` at
`qtt.chiral:32`, `qfits` at `:40`; `strip-binder` and `close-binder` at `kernel.chiral:681`, `:693`;
`row-le` and `row-eq` handed `vent-eq` and `conv` at `:847`, `:856`; the row algebra at
`effect-row.chiral:57-73`, `row-lub`'s builder call at `:68`, the header at `:7` and `:16`; `Ord`
at `ord.chiral:14`; the childless constructions at `kernel.chiral:584`, `:585`, `:606`, `:730`,
`:731`; `params-ctx` at `loader.chiral:677-680`; `load-form` at `parse.chiral:1353`, its `infer` at
`:894`; P4 and P7 at `prog/gate-linear-record.chiral:122-127`; `data-class` at
`erase.chiral:94-98`; FD-143 at `records/findings.md:4594`; `n-kcase` at the E278 SPEC's `:293` and
`:329`. Each says what the design says. The roster cell at `docs/arcs/checker-core-arc.md:672` and
requirement 3 at `:155` hold after that file's one-line change since `77c954cf`.

**Prior art.** Hash-consing is pinned (FD-184, `HASHCONS06`). Its table, a lookup and an insert per
construction, is what §4 sets aside; its `private` record is what bears on finding 1; and it states
that tags lose their uniqueness when values are written out and read back, which touches no value
today, since a `Sig`, a `DataDecl` and a `Reason` hold terms (§8, finding 1), and is a named limit
for any later cache of values. Owed research, unpinned: Augustsson, Rittri and Synek's splittable
name supply. Question 11 sets it aside on a halving `I64` that runs out at depth 63, which is the
naive form; whether the published form answers question 11's cost, since a supply passed down need
not come back up through the 69 functions whose results hold no value, is untested.

**FLAG 1, blocking.** *Quantity 1 holds the counter and nothing holds a stamp: a stamp is an
ordinary value, so one draw can label two constructions and a rebuild can keep the stamp it
destructured (probes s1, s2), and with `vapp` keeping its neutral's stamp the check accepts
`(D (g x y) (g x z))` against `(D (g x y) (g x y))`. Which carries "one stamp, one construction":
(a) the design as written, with a census of every stamped construction under
decision-census-gates, a gate row R11 on the route above, and a mutant MS10 in which `vapp`'s
neutral arm keeps its stamp; or (b) `HASHCONS06`'s form, a stamped record whose constructor only
the seat names, built by one seat operation that takes the counter and the node, so no stamp can
sit on a value the seat did not build, at the cost of one layer in every composite arm and pattern
of `Value`, unmeasured?*

**FLAG 2, blocking.** *Row O counts the source sites that name `stamp-origin`; it is the only guard
against a second counter, and it counts sites where the invariant is births: a process calling
`front-load` twice passes it, and two gated probes, e256 and e186, need a birth of their own under
question 11. Which form does the origin's guard take: (a) row O as a census under
decision-census-gates, with a residue entry for each probe that births its own counter and a named
limit for a process that calls `front-load` twice; or (b) a counted grade on `stamp-origin`'s uses,
held by the checker, which waits on `records/author-calls.md:780`?*

**Next:** the two FLAGs answered; this file takes the answers into §3 piece 1, §5 questions 11 to 14
and 16, §5a and §6; then `pipeline-audit` at DESIGN level again, and on PASS
`python3 tools/pack/pack.py checker-core/CK54 --mint`.

## 10. Design audit, third, 2026-11-18

At `HEAD` `fb2bc15b`. The eight files of §4's walk, `lib/evidence/test-floor.chiral`,
`lib/lowering/compile-emit.chiral`, `prog/test-runner.prog` and the rest of `prog/` are unchanged
since `ca5bbc1b` (`git diff --stat` empty), so §4's, §5's and §9's lines hold. Each run below was
one command under `tools/contain/contain.sh -m 1024 -t 900`, sources in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck54b/` and
`.../scratchpad/ck54c/`, which do not persist.

**Verdict: PASS.** No FLAG. This run wrote this file alone; the mint is the next step.

**Re-taken.**

- **The walk.** §9's parser, re-run at `fb2bc15b`: 125 functions at 332 sites, each file's pair
  as §4's table gives it, peak 15 MB.
- **The origin.** a8 runs, exit 42, peak 15 MB; a10 is refused `load: linear binder usage
  mismatch`, peak 7 MB. Both as §7 records.
- **The untagged neutral.** e6, a `let` over a one-constructor case `(pp l r)` whose branch is
  `(the (T (o l)) mk)`, `o : (-> Tr Tr)` a parameter: `load: case branch type mentions branch
  binders`. e6ok, the same with `o` applied to an outer `t`: `OK`. Row E6 carries it.

**Soundness, with `enforcement/N54` built as its row states** (`docs/arcs/enforcement-arc.md:608`:
only the defining module builds a value of a kept type or cases one open).

- *A `Tagged` through a case and rebuilt.* `v-st` has one field and the variant sits inside the
  record, so `(v-st t)` rebuilt from the `t` a case bound is the same value. A changed node needs
  `tagged`, kept, or `tag`, which draws a fresh stamp. A homonym `tagged` in another module's data
  is refused at load (`E278`'s P2, `checked against a different data type`) and would be another
  type in any case.
- *A neutral arm.* `vapp`'s arm, `row-add`'s snoc, `vrow-of` reading a neutral as a row in
  `conv-neut` (`kernel.chiral:827`) and `E278`'s case neutral each build a new node and reach
  `tag`. No stamp survives a change on the tagged side. The untagged side did carry a residue,
  finding 1.
- *Two roots in one process.* The native stub calls the entry once with one word
  (`lib/lowering/compile-emit.chiral:22-25`); `origin-tok` is kept; `stamp-end` answers a `Unit`,
  from which nothing builds an `Origin`; and a token spent on `stamp-origin` cannot be handed to a
  second entry. `prog/test-runner.prog:126` births once and the counter rides `Builder` through
  `mk-suites`, `mut-run`, `run-suites` and `run-src` (`test-floor.chiral:142`, `:591`, `:941`),
  so the floor's per-fixture compiles share it. e256 and e186 are separate processes, each one
  birth threaded through `load-source-batched` and then `datas->n`. The in-process evaluators
  (`lib/evidence/interp.chiral`, `lib/lowering/tal/eval.chiral`) hold values of their own and no
  host stamp. No route found gives two live values in one comparison one stamp.
- *What still rests on something other than a type.* An `Origin` from an `extern` is refused by
  the lowering today, `extern does not lower` (a11), and row O4 holds that verdict; should a port
  binding later lower such an extern, O4 reddens. That is a gate on a verdict, outside
  [[decisions/decision-census-gates]]. For `N54`'s design, a consumer fact: an extern whose result
  type has kept constructors is the same forgery its arm refuses. Question 2's level argument and
  the fast path's congruence are arguments over the rules, gated by R2, R10 and E4.

**Finding 1, the untagged arms held emptiness by builder discipline. FIX.** Question 13 kept
`v-ne`, `v-con`, `v-tcon` and `v-row` for their childless instances with today's fields, so an
untagged arm could still hold a child: `vapp`'s `(v-ne h (snoc sp a))` (`kernel.chiral:771`) and
`E278`'s `(v-ne (n-kcase sv env arms dflt) nil)`
(`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:329`), written as they stand,
compile untagged. Piece 4's walk reads a childless neutral by its head, so either slip would miss
the spine's or the scrutinee's levels and accept a type naming a branch binder; "compared
directly" in piece 2 is open to the same reading. The guarantee rested on every construction
site calling the builder, the ground on which `records/author-calls.md:773` removed `cell-key` and
§9 refused question 14's SPEC rule. Applied: the untagged arms carry no field that can hold a
value, `n-kcase` is a head of `vn-ne` alone, and the builder's choice is held by the type
(question 13, pieces 2 and 4, §5a, the catalog row, row E6, mutant MS11).

**Finding 2, question 10 contradicted itself. FIX.** Its disposition runs `design-to-spec` after
the last listed element is promoted, `N54` among them; its rationale read "This design and its
SPEC may run before". Rows O1, O3 and O5 read the refusal arm `N54`'s design names, and the seat
keeps its constructors in the form `N54`'s open question 1 picks, so the SPEC waits. The rationale
now says so.

**FIX, applied.**

- §5 question 10 and §6's Composition: `E316`, minted since (`docs/elements/ledger.md:569`), edits
  `front-load` (`lib/lowering/compile-front.chiral:518`) and ends `specialize-singletons` in the
  loader's check, so it precedes this row's SPEC and adds
  `lib/lowering/upper/specialize-singleton.chiral` to §4's walk once it builds. Twenty-seven
  elements. `E312` and `E313` have no SPEC; `E310`'s edits none of the eight files.
- §6's Composition: `N54`'s row names CK54 as a consumer since `d730cb59`; the row read that it
  did not.
- §2 and §5: three citations into `.planning/sources/HASHCONS06.txt`, the agent tier, repointed to
  the pin id `HASHCONS06`; the private-form quote starts at `:119`, "could be made / abstract";
  `exports-of` spans `lib/module/loader.chiral:210-215`.

**Citations.** Read at `fb2bc15b`: `def->export` at `loader.chiral:201-209`; GAP-28 at
`records/lenses/gaps.md:383-394`; `N53` and `N54` at `docs/arcs/enforcement-arc.md:607`, `:608`,
`N54` at `open`, `unminted`; `Secret` at `lib/capability/secret.chiral:18-21`; the `.chiral` row
at `docs/decisions/decision-program-kinds.md:140`; `Builder` at `test-floor.chiral:80`, its comment
at `:58-79`, the mint-extern line at `:62`, `run-src` at `:142`, the entry comment at `:1002-1010`,
`test-main` at `:1011`; the stub at `compile-emit.chiral:22-25`; the E80 triage at
`docs/elements/specs/E80-cap-to-main-SPEC.md:13-17`; `E80`'s home at
`docs/arcs/ownership-and-trust-arc.md:218`; `:780` `unreviewed`; FD-184 item 6 at
`records/findings.md:5751`; `HASHCONS06:148-150` and `:199`; the ten entries at the lines §4's ⚑
gives, each `(=> I64 I64)`; `Value` at `kernel.chiral:25-35`, its seven arms at 58 patterns and 18
constructions by `grep -o`, as §4 counts; `front-load` at `compile-front.chiral:511`, the patterns at
`:73-74`. Each says what the design says. §6's band reads `UNASSIGNED`, the arc reserving none; the
catalog and ledger rows name no unminted `E#`, and `UP13`, `KC81` and `N54` are roster rows.

**Prior art.** FD-177 and FD-184 pin what the design leans on. Owed research, unpinned: Augustsson,
Rittri and Synek's splittable name supply (a search of `records/findings.md` for `augustsson`,
`rittri` and `splittab`, case-insensitive, finds only splittable keys in a PAKE row); Clean's
`Start` rule; and Haskell 2010's export of a type without its constructors, owed by `N54`'s own row.
None bears on a verdict here: the supply is a set-aside alternative, and the other two are
precedents for forms the design already takes.

**Next:** `python3 tools/pack/pack.py checker-core/CK54 --mint`; `design-to-spec` after
`enforcement/N54` and the rest of §5 question 10's list are promoted.
