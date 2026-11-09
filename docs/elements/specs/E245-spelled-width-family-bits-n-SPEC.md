---
element: E245
slug: spelled-width-family-bits-n
title: "**The spelled-width family: (Bits n) as one kernel type former over an admitted literal width, 64 built**"
design: arcs/parts/crypto-primitives-K66.md
status: audited
updated: 2026-10-15
---

# E245 SPEC: **The spelled-width family: (Bits n) as one kernel type former over an admitted literal width, 64 built**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K66.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program can write `(Bits 64)` as a type beside `I64`
  and apply sixteen operations, the two views and the three conversions to it.
  Each application is typed at its operands' width, and the def body the
  loader stores carries every such application under a resolved name, the
  operation and its width (`"rotl 64"`), which `E247`'s lowering reads. A
  width outside the admitted set, a conversion's non-literal target, a mixed width, an `I64` where `Bits` is
  expected and the reverse, an open, impure or out-of-range shift or rotate
  count, an operation applied to fewer operands than it takes, and an extern
  or any other declaration naming a `Bits` operation are each refused at load by a named reason,
  the six colliding `I64` externs read `bandi` to `sari`, and `Ord`'s verdicts read `less`, `equal` and `greater`, so `eq` is the compare beside `prelude/ord` (A1). Phase 47 shows all.
- **Chosen shape:** Shape B, the design's call (`docs/arcs/parts/crypto-primitives-K66.md:218-225`):
  one type former over a literal width from an admitted set, 64 the one built,
  each operation declared once and typed at its operands' width (`:184-191`).
  The count is K66 decision 3's closed pure `I64` term (`:236`), its meaning at
  or past the width and below zero decision 5's (`:238`), the operation set
  decision 6's (`:239`). The carrier to erase is `E247`'s decisions 1 to 3, a
  resolved name on the kernel's application whose space no source symbol can
  spell (`docs/arcs/parts/crypto-primitives-K71.md:344-346`).
- **Non-goals:** the lowering of every operation, the representation of a
  `Bits 32` word and width 32's admitted-set entry (`E247`,
  `docs/arcs/parts/crypto-primitives-K71.md:347-348`); the hex and binary literal
  until `surface-syntax/SY6` carries the radix and digit count in the datum
  (step 5 waits on it); byte order at a load or store (`crypto-primitives/K67`);
  the secrecy label and a public run-time count (`K68`, K66 decision 4 at
  `:237`); multiplication and division (decision 7, `:240`); a width-generic
  user def (decision 11, `:244`), which the type former's literal index makes
  unwritable (§2).

## 2. What the code forces

Measured 2026-10-14 at `0e58ae1`. Probes ran as `bin/chirality run` on scratch
files under `.scratch/e245-spec/`, which `.gitignore:15` excludes, each with a
`compile-main` def.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the term sum | a type former *"in the kernel's term and value sums"* (`docs/arcs/parts/crypto-primitives-K66.md:193`) | `Term` is declared in `lib/surface/syntax.chiral:18-34`, imported by the kernel (`lib/typing/kernel.chiral:19`); `Value` is the kernel's (`:24-33`). The surface's own sum `Core` is a third (`lib/surface/surface.chiral:50-66`), and closure conversion matches it exhaustively (`lib/lowering/upper/closconv.chiral:79`, `:158`, `:244`) | constrains: `t-bits` in `syntax.chiral`, `c-bits` in `surface.chiral`, `v-bits` in the kernel, and an arm at every exhaustive match: `eval-term` (`kernel.chiral:681-699`), `conv-struct` (`:717-744`), `quote-val` (`:771-784`), `infer` (`:828-846`), `sc-at` (`:1228-1246`), `core->term` (`lib/module/loader.chiral:32-50`), `term->core` (`lib/lowering/upper/closconv-driver.chiral:42-57`), `pp-free-names` and `pp-term` (`lib/surface/pretty.chiral:116-134`, `:306`), and closconv's three. A missing arm is refused at build, "non-exhaustive case" (probe p5). `ub-at` (`kernel.chiral:1203-1215`), `term->ntalty` (`lib/lowering/compile-front.chiral:100`) and the totality check (`lib/typing/totality-check.chiral:103`) end in a default arm and need none. `kval-index?` (`compile-front.chiral:70-74`) ends in one too, so a data parameter whose kind is `(Bits 64)` reads as a type argument and its def refuses to lower, the safe answer its comment gives an unknown kind (`:65-68`); no consumer declares such a parameter, and none is built here. Two test sources outside the suite also match these sums exhaustively: `tools/test/samples/e170_infer_arms.prog`'s `ia-tag` and `ia-tsame?` over `Term` (`:153`, `:573`), a Phase 12 fixture the suite names as unported (`tools/test/run-tests.sh`, the Phase 12 line of its "not ported" block) and which compiles today (`bin/chirality check`, exit 0, at audit) |
| the type form | `(Bits n)` admitted *"beside :452"* (`K66.md:273-274`) | `(Bits 64)` parses as an application of the symbol `Bits` (`lib/surface/parse.chiral:173-192`) and elaboration resolves its head as a name (`lib/surface/surface.chiral:183-196`): today *"load: unknown name Bits"* (probe p1). `base-senv` lists atoms, which elaborate to `c-primty` (`:118-132`), and an atom takes no argument | constrains: `elab-app` reads the head `Bits` with one integer literal argument as `c-bits`, and any other argument is refused by a named message. A width is a literal by construction, so a def generic over width has no spelling, which is decision 11 |
| the admitted set | *"an admitted set, 64 the one built"* (`K66.md:185`) | nothing holds one | agrees: one def, `bits-widths`, in the kernel; `t-bits` at a width outside it is refused at `infer` |
| the operation names | each operation declared once in a new `lib/prelude/bits.chiral` (`K66.md:274-275`) | six of decision 6's names are bound: `bxor`, `band`, `bor`, `shl`, `shr` and `sar` are `I64` externs (`lib/prelude/prelude.chiral:67-72`), and an extern redeclared is refused, *"load: extern redeclared: bxor"* (probe p3). An `extern` binds one type (`lib/surface/parse.chiral:659-680`), passes `E204`'s honesty check against the crossing registry (`lib/module/loader.chiral:463-482`) and `compile-front`'s extern table, where `E247` refuses one naming `Bits 32` (`docs/arcs/parts/crypto-primitives-K71.md:347`) | constrains: the operations are a kernel table and no extern; all twenty-one names of decision 6 enter `base-senv`'s prims (`lib/surface/parse.chiral:452`), and no `bits.chiral` is written. The six bound names leave the `I64` externs: by `records/author-calls.md:737`'s (c) they become `bandi`, `bori`, `bxori`, `shli`, `shri` and `sari` (steps 2a to 2c), so no name serves two families. `resolve` reads binders, atoms, constructors, data types and globals before prims (`lib/surface/surface.chiral:118-132`), so a declaration of any of those kinds named for a prim shadows it in every importer (probe p4 exits 7). `Ord`'s constructor `eq` (`lib/prelude/ord.chiral:14`) was one (FLAG F5, §8): step 2d renames `Ord`'s verdicts `less`, `equal` and `greater`, and step 3b refuses a porttype, data type, constructor, def or declare named for a `Bits` operation (§9; `docs/decisions/decision-ord-verdict-names.md` §3). A local binder shadows inside its own form and stays admitted. `load-extern` refuses a name only when `sig-prims` holds it (`lib/module/loader.chiral:474-475`), so a later `(extern rotl …)` loads today; step 3a refuses an extern naming any `Bits` operation (R16). ⚑ *Until 2026-10-14 this cell shared the six, an application dispatching on its first operand's type, the shared set read off `sig-prims`* ⚑ *Until 2026-10-14 it also read that a constructor or a global of a `Bits` name still shadows the prim, `Ord`'s `eq` left standing; `records/author-calls.md:739` dissolved to (b3)* |
| the carrier | the kernel's typing rule *"having read the operand width, hands the application to the seam as a prim whose name carries the width"* (`docs/arcs/parts/crypto-primitives-K71.md:236-240`), and *"the kernel already reads the width to type the application"* (`:282-283`) | the judgment returns a type and a usage and no term: `(tc-ok (ty Value) (use (List Qty)))`, `(ck-ok (use (List Qty)))` (`lib/typing/kernel.chiral:411-412`). The loader stores the body it elaborated from `Core` and checks it unchanged (`lib/module/loader.chiral:389-402`, `:432-441`), and `compile-front` lowers that stored body (`lib/lowering/compile-front.chiral:145-151`) | constrains, at a cost neither design priced: the judgment returns the elaborated term, so the resolved name the check computes is the name the loader stores (step 1). Settled by principle below, FLAG F1 |
| a bare extern | a value of its declared type (`K66.md:236`, `kernel.chiral:839`) | holds: `(ap bxor 6 3)` loads, and the def is skipped at lowering, *"extern does not lower: prim stays upper"* (probe p2) | agrees: a bare `Bits` name is refused `jg-bits-unapplied` (R10, R13); a bare `I64` extern, `bxori` among them, stays the `I64` value as today |
| the pure seat | the count checked at `seat-none` refuses a crossing (`K66.md:236`) | an erased argument `(bget (read 0 8) 0)` in a `=>` body is refused *"effectful application at a pure seat (use => not ->)"* (probe p6, `kernel.chiral:572`, `:901`) | agrees: the count is checked by `check` at `seat-none` (`:569`) |
| the closed clause | `ub-at` over the elaborated count (`K66.md:236`) | `ub-at b depth t` is true when `t` mentions an index in `[depth, depth + b)` (`kernel.chiral:1206`); a top-level def's body is checked in the empty context (`loader.chiral:399`), so every context binder is the def's own | agrees: `(ub-at (ctx-len c) 0 k)` true is an open count |
| an unlowered def | load rows observe acceptance with no lowering built | a def that does not lower and that `compile-main` does not reach is skipped and the compile succeeds (probe p8 exits 5); an unused extern whose type does not lower is skipped too (probe p9 exits 5), since the peel drops it with a record (`compile-front.chiral:349-351`) | agrees: every acceptance row compiles a fixture whose `Bits` defs `compile-main` does not call |
| the compiler's closure | none of it uses `Bits` | `grep -rn Bits lib` matches one comment, `lib/crypto/keccak-p.chiral:7`, a module outside the compiler's closure; the resolved compiler blob holds no `Bits` (`grep -c`, 0, at audit). The blob is 904,072 bytes, and the tracked `bin/chirality-bin`, 1,544,568 bytes, compiles it to itself byte for byte in 0.845, 0.861 and 0.882 s, peak resident 428,220 kB sampled from `VmHWM`. The audit's five runs, wall clock with `VmHWM` polled every 10 ms, read 0.869 to 0.933 s and 432,736 to 436,576 kB: a polled `VmHWM` misses the growth after its last read, so each figure belongs to its method | constrains: every step's fixpoint is `C1 == C2`, since no step touches emission (`docs/definitions/working-discipline.md:35-41`); step 1 is measured by one method on both binaries in one session (step 1) |
| the gates over these files | none | `tools/test/arity.sh:548-549` pins `Judg` at 38 arms and its M7 at 39 (`:571-572`); its needle at `:567` is `lib/typing/diag.chiral:113`'s text. `tools/test/diag.sh:286-288` pins eight `(why Reason)` containers in the kernel and loader. `tools/test/mutant.sh:282`, `:287` and `tools/test/linear-mint.sh:491`, `:500` replace a needle with a `ck-ok` of today's arity. `tools/test/membrane.sh:233`, `:239`, `:248` and `:260` edit kernel lines by exact text, and `tools/test/diag.sh:185` and `arity.sh:569` edit two more; no needle sits on a line holding `tc-ok`, `ck-ok`, `u-ok`, `cr-ok` or `cst` (checked at audit). `tools/test/pretty.sh:159-175` (G1) lists every `Term` former by hand, sixteen | constrains: the new `Judg` arms go on a line of their own after `(jg-pure-crossing)` (`diag.chiral:111`); each step moves `arity.sh`'s two pins, both lines of each, by the arms it adds; no step before step 4 adds a `(why Reason)` container, and step 4's `WdR` moves `diag.sh`'s eight to nine (§12); step 1 gives the four replacement strings the new field; no step rewrites a needle's own text, and no new line repeats one; step 2 gives G1 its seventeenth former |

**Probes.** p1 `(def f (-> (Bits 64) (Bits 64)) …)`. p2 `bxor` passed as a
value. p3 a second `(extern bxor …)`. p4 a `(def band …)` after the prelude,
called. p5 a `case` on `Bool` with one arm. p6 `(g (bget (read 0 8) 0) 5)`
with `g`'s first binder at quantity 0. p7 `(rotl 1 2)`, *"unknown name rotl"*.
p8 an uncalled def applying `bxor` as a value. p9 an unused
`(extern gq (-> (type 0) I64))`. p10 `(band (case b …) 255)` on `I64`, exit 44,
today's `I64` path, which `bandi` keeps after step 2b.

### Why the judgment returns the term

Four ways put the resolved name in the stored body, and only one keeps a
single derivation of the width at the cost of one walk.

1. **The judgment returns the elaborated term.** Every arm of `infer` and
   `check` returns its term beside its type, and an application of a `Bits`
   operation returns itself under its resolved name. The check and the stored
   body are one derivation.
2. **A second typed walk** after the check, rebuilding each context from the
   expected types and calling `infer` at each operand. It duplicates the
   kernel's binder discipline for `lam`, `let`, `case` and constructor fields
   (`kernel.chiral:958-963`, `:913-931`, `:1280-1302`, `:1105-1128`).
3. **Resolution in `lower`** from each register's `tt-bits w`, which is
   `E247`'s rejected Shape C without its field (`K71.md:276-286`): a second
   derivation of the width below the kernel.
4. **A side table** the judgment fills, each resolved name keyed by the
   node's position, and a structural pass that writes the names into the
   body. The table rides the same result types way 1 retypes, so it costs
   step 1's sites, and the writing pass must address nodes in the kernel's own
   walk order through `lam`, `let`, `case` arms and constructor fields, a second
   copy of the order way 2 copies. It is dominated by way 1.

`records/author-calls.md:85`, decision 3, ruled the same fork 2026-09-10 on
another subject, `E184`'s lowering producers (`term->ntalty`, `term->ntalty-list`
and `term->ncore`): *"RETYPE THE PRODUCER"*, the separate classifier refused.
Its words do not reach the kernel. Its reasons do, and they settle this fork by
principle: the row reads the regularity test
(`docs/definitions/design-principles.md:25-26`) as *"two functions casing over
one `Term` with no way to tell whether they agree"*, which is way 2 and way 4, and FD-25 found the pure second walk *"has exactly one
surveyed occupant and its two walks are published as disagreeing"* (the same
row). Way 3 is refused by `K71`'s audited call. So way 1 is taken. Its cost is
the judgment's result types and every site that builds or matches them, 50 in
the kernel and 9 outside it (step 1), against `K71`'s reading that the kernel
half *"saves nothing"* (`K71.md:282-283`). That premise is false, since the
kernel returns no term, and `K71`'s call still stands on its other two costs
and on the principle above: Shape C derives the width a second time in `lower`
and puts a field on every prim. Its sentence is owed a fix, and `K71` a
`revisit` against this trigger (FLAG F1).

The elaborated term rides as `(Maybe Term)`, `none` when the term elaborates to
itself. No compiler def holds a `Bits` application, so every node of the
compiler's own blob answers `none`, the loader stores the term it stores today,
and the self-build allocates no rebuilt term.

### The names: one family each

`records/author-calls.md:737` dissolved 2026-10-14 to (c),
`docs/decisions/decision-bits-op-names.md` §4, under the author's veto. The
`Bits` family keeps decision 6's twenty-one names, sixteen operations, two
views and three conversions (`K66.md:239`), and every one enters `base-senv`.
The six `I64` externs holding six of them take the suffix the `I64` compares
carry (`lib/prelude/prelude.chiral:64-66`): `bandi`, `bori`, `bxori`, `shli`,
`shri`, `sari`. `mulhi` and `mulhu` keep theirs and the `Op` constructors
stay; the strings at `prelude.chiral:44-51`, `:67-72` and
`lib/lowering/tal/erase.chiral:90-108` move with their callers (steps 2a to 2c).
No name serves two families, so no application dispatches on its operand. A
`let` or `case` of `Bits` type is an ordinary first operand, read by one
`infer` (`kernel.chiral:836`, `:845`), and A5 accepts both. `(bxor i i)` at
`i : I64` is refused by the `Bits` rule's mismatch (R14), and `(bxori b i)` at
`b : (Bits 64)` by the `I64` extern's own (R3).

**A later extern.** `load-extern` refuses a name only when `sig-prims` holds
it (`lib/module/loader.chiral:474-475`), and the `Bits` table lives outside
`sig-prims`. Step 3a adds a second refusal beside it: an extern naming any
`Bits` operation is refused at load, `jg-extern-bits-op` (R16). A
`(extern rotl …)` never loads, and `emitted-speed/X8`'s `I64` rotates are
spelled `rotli` and `rotri`. The kernel table is the one place a `Bits` name is declared.

⚑ *Until 2026-10-14 this section shared the six, the application reading its
first operand's type, a `Bits`-typed `let` or `case` first operand refused
until annotated (L1, F3), the shared set read off `sig-prims`; the note's §3
removes that option, (a), by P4 and the regularity test.*

### The carrier, E245's side

Each row is a point `E247`'s SPEC meets or cites.

| # | the point | where E245 builds it |
|---|---|---|
| C1 | **The type.** `(t-bits (w I64))`, appended to `Term` after `t-refine` (`lib/surface/syntax.chiral:34`); `(c-bits (w I64))` appended to `Core` (`lib/surface/surface.chiral:66`); `(v-bits (w I64))` appended to `Value` (`lib/typing/kernel.chiral:33`). `w` is the decimal width and is admitted in every type that loads. `E247`'s `term->ntalty` arm reads `(t-bits w)` (`lib/lowering/compile-front.chiral:88-100`) | step 2 |
| C2 | **The admitted set.** `(def bits-widths (List I64) (cons 64 nil))` in `lib/typing/kernel.chiral`, its one statement. Width 32 becomes admissible when `E247`'s build edits that line to `(cons 32 (cons 64 nil))`, inside `E247`'s BUILD RULE cycle and after E245's step 4; no other E245 line changes for 32. `E247`'s `BitsW` constructors and this list agree, and `E247`'s gate holds the row that fails when they differ | step 2 |
| C3 | **The resolved names.** For each `w` in `bits-widths`: `"<op> <w>"` for `op` in `bxor band bor bnot add sub eq ltu leu lts les shl shr sar rotl rotr`; `"bits->i64 64"` and `"i64->bits 64"` when 64 is admitted; for each ordered pair of admitted widths, source `a` and target `b`, `"zext <a> <b>"` and `"sext <a> <b>"` where `a < b`, and `"trunc <a> <b>"` where `a > b`, so `"zext 32 64"` and `"trunc 64 32"`. Source width first, then target, so a conversion names both and a third width needs no new spelling (`K66.md:195-196`). One space between fields, decimal widths. One generator, `bits-resolved`, produces the list from `bits-widths`; at 64 alone it holds 18 names and no conversion | steps 3, 4 |
| C4 | **Their types**, every binder at quantity ω and seat pure: `bxor band bor add sub` `(-> (Bits w) (Bits w) (Bits w))`; `bnot` `(-> (Bits w) (Bits w))`; `eq ltu leu lts les` `(-> (Bits w) (Bits w) Bool)`; `shl shr sar rotl rotr` `(-> (Bits w) I64 (Bits w))`; `bits->i64 64` `(-> (Bits 64) I64)`; `i64->bits 64` `(-> I64 (Bits 64))`; `zext s t`, `sext s t`, `trunc s t` `(-> (Bits s) (Bits t))`. `Bool` is the prelude's (`lib/prelude/prelude.chiral:18`). `E247`'s generated TAL table gives each name in C3 a signature over these, and its gate holds the row that every C3 name has one | step 3 |
| C5 | **The stored form.** The body under `sig-global-body` (`kernel.chiral:384`) holds each `Bits` application as a saturated spine `(t-app … (t-app (t-prim "<name>") a1) … an)`, `n` the arity C4 gives. A conversion's literal width argument is gone, so `(zext 64 x)` stores one operand. `term->ncore` makes the head `nc-prim "<name>"` (`compile-front.chiral:149`), and no erased position is dropped, since `emap-get` finds no entry for a resolved name (`:131`, `:159-160`). The other readers of a stored body read a `t-prim` name as an opaque string: the totality check (`lib/typing/totality-check.chiral:91`), `build-sigv` (`lib/lowering/upper/closconv-driver.chiral:92`) and `find-con-global` (`lib/lowering/upper/specialize-singleton.chiral:90`). A name with a space has no source spelling (`lib/surface/sexp.chiral:74-78`) | steps 1, 3 |
| C6 | **Unchanged names.** An application of an `I64` extern, `bxori` to `sari` among them, and a bare extern reach the seam under the bare name as today. Every bare name that reaches the seam is an `I64` extern, and none is a `Bits` operation's name (step 3a). ⚑ *Until 2026-10-14 C6 read a shared name; the six are renamed, `:737` (c)* | steps 2b, 3, 3a |
| C7 | **The count.** The second operand of a resolved shift or rotate is an `I64` term mentioning no binder of its def and checked at the pure seat. A literal count is in `[0, w)`. A closed non-literal count takes any `I64` value, negative and at or past `w` included, and its meaning is K66 decision 5's (`docs/arcs/parts/crypto-primitives-K66.md:238`), which `E247`'s decisions 7 and 9 lower (`K71.md:350`, `:352`) | step 3 |
| C8 | **The views and the narrowing entry.** `bits->i64` and `i64->bits` are admitted at 64 alone and refused `jg-bits-conv` at any other width, so a word reaches a narrower width only through `trunc`, the entry `E247`'s R1 assumes (`K71.md:347`) | step 4 |
| C9 | **An extern naming `Bits`.** Load admits an extern whose type names an admitted `(Bits w)`: `load-extern` requires a universe and passes the type to `E204`'s honesty check and `E159`'s linear-result rule (`lib/module/loader.chiral:464-491`), none of which reads a `Bits` type, and `t-bits` infers `Type 0`. An extern naming an unadmitted width is refused at load, `jg-bits-width`, so `Bits 32` in an extern is refused at load until C2's edit. After it, `E247` refuses that extern where its signature lowers (`lib/lowering/compile-back.chiral:140-141`, `K71.md:347`), a lowering rule in the refusal table below, owned and gated by `E247`. At 64 no refusal applies | steps 2, 3 |
| C10 | **A view of a literal.** `(i64->bits <lit>)` stores as `(t-app (t-prim "i64->bits 64") (t-lit-i v))`, the form `E247`'s decision 12 lowers to a typed constant (`K71.md:355`) | step 3 |
| C11 | **The run rows.** K66's run rows (`K66.md:286-292`) are `E247`'s gate's at width 64, beside its rows at 32 (`K71.md:433-447`). Three of K66's mutants are red only there: conv ignoring the width (a mixed-width row at 32), `rotl` and `rotr` swapped (offset 1), and `i64->bits` read as sign extension below 64. C8's 64-only clause on the views is reachable only with a second width, so its mutant, the views admitted at any width, is red only there too, at `bits->i64` applied to a `Bits 32` refused. E245's own row on the stored name, R15, reads the skip that lowering prints today; `E247`'s lowering makes R15 compile, so `E247`'s build retires it, and its mutant ME, the elaboration dropped, is then red at any run row | §4 |
| C12 | **The fixpoint premise.** No compiler def holds a `Bits` application or type, so no compiler def's stored body changes, which `E247`'s decision 20 rests on (`K71.md:363`) | steps 1 to 4 |

### The refusal set

| # | refused | where | reason, as printed | owner |
|---|---|---|---|---|
| R1 | a `(Bits 64)` value where `I64` is expected | `subsume` (`kernel.chiral:987`) | `type mismatch` | E245 |
| R2 | an `I64` where `(Bits 64)` is expected | `subsume` | `type mismatch` | E245 |
| R3 | `(bxori b i)`, `b : (Bits 64)`, `i : I64`, the renamed `I64` extern given a `Bits` operand | the extern's own spine, `b` against `I64` | `type mismatch` | E245 |
| R4 | `(bxor b i)`, the operands reversed | the `Bits` rule, `i` against `(Bits 64)` | `type mismatch` | E245 |
| R5 | `(Bits 3)`, `(Bits 128)`, `(Bits 0)`, `(Bits 16)` | `infer`'s `t-bits` arm | `jg-bits-width`, "Bits width outside the admitted set" | E245 |
| R6 | `(Bits n)` with `n` bound, `(Bits)` and `(Bits 64 64)` | `elab-app` | "(Bits w) takes one integer literal width" | E245 |
| R7 | a count mentioning a binder of its def, `(rotl x k)` with `k` a parameter | the `Bits` rule | `jg-bits-open-count`, "shift or rotate count mentions a bound variable" | E245 |
| R8 | a literal count of 64 or of −1, at `rotl` | the `Bits` rule | `jg-bits-count-range`, "literal shift or rotate count outside [0, width)" | E245 |
| R9 | a closed count applying a crossing, `(rotl x (bget (read 0 8) 0))`, in a `=>` body | the count checked at `seat-none` | `effectful application at a pure seat (use => not ->)` (`lib/typing/diag.chiral:470`) | E245 |
| R10 | `rotl` as a value; `(rotl x)` | `infer-prim`, both | `jg-bits-unapplied`, "a Bits operation applied to fewer operands than it takes" | E245 |
| R11 | `(zext 64 x)`, `(sext 64 x)` and `(trunc 64 x)` at `x : (Bits 64)`; `(trunc 16 x)` | the `Bits` rule | `jg-bits-conv`, "no Bits conversion between these widths"; `jg-bits-width` for 16 | E245 |
| R12 | `(bits->i64 i)` at `i : I64` | the `Bits` rule | `type mismatch` | E245 |
| R13 | `(shl b)` and `bxor` as a value, a name the `I64` externs held before step 2b, partly applied and bare | `infer-prim`, both | `jg-bits-unapplied` | E245 |
| R14 | `(rotl i 1)`, `(bnot i)` and `(bxor i i)` at `i : I64`, a `Bits` operation whose first operand is no `Bits` type | the `Bits` rule, the want quoted as `(Bits w0)`, `w0` the first entry of `bits-widths` | `type mismatch` | E245 |
| R15 | `(def f (-> I64 I64) (lam (x) (bits->i64 (i64->bits x))))`, which `compile-main` calls | the compile, at lowering's skip: the blame chain names the skipped prim (measured at audit on an unlowerable extern: *"compile-main <- f: extern does not lower: zork"*) | `extern does not lower: bits->i64 64`, the stored resolved name | E245 until `E247`'s lowering, which retires it (C11) |
| R16 | `(extern rotl (-> I64 I64 I64))` and `(extern bxor (-> I64 I64 I64))`, an extern naming a `Bits` operation | `load-extern`, beside its `sig-prims` refusal (`lib/module/loader.chiral:474-475`) | `jg-extern-bits-op`, "extern names a Bits operation" | E245, step 3a. ⚑ *Until 2026-10-14 this line held L1, a `Bits` `let` or `case` refused as `bxor`'s first operand; A5 now accepts both* |
| X1 | an extern whose type names `Bits 32`, once 32 is admitted | `nprims->table` (`lib/lowering/compile-back.chiral:140-141`) | `E247`'s named reason | `E247`, a lowering rule (C9) |

### Prior art

Pinned and already read by the design: Cryptol's `[n]` with its rotates
(HXCRYPTOL:337, :268, FD-76 at `records/findings.md:3045`) and Jasmin's sized
words by size alone (JASMINCCS:1320, :3858, FD-49 at `:1030`), which the
design reads as one operation set across widths (`K66.md:218-222`). Whether a
published language shares an operation's name between a sized word and an
unbounded integer, F2's question, is FD-135's (`records/findings.md:4431`). For the
carrier the precedent is in-tree: FD-25 and `records/author-calls.md:85`, on another subject (§2). How a
checker records a type-directed operator resolution, an elaborated output term
or a side table keyed by node, is FD-135's too: each surveyed language records
it in the elaborated program, as a dictionary, a type argument, a width tag on
the operator node or a resolved definition in a side table. The queries this
SPEC first ran found no row; FD-135 landed after them (§5), and step 1 rests on the principle that ruling applied.

- **Constraints carried into §3:** step 1 retypes the judgment before any
  `Bits` arm lands; `t-bits`, `c-bits` and `v-bits` in three files with an arm
  at each exhaustive match; the operations as a kernel table with their names in
  `base-senv`; the six `I64` externs and `Ord`'s verdicts renamed before step 3, and an extern or any other declaration naming
  a `Bits` operation refused; the gates' pins and needles moved with each step.
- **Refusals:** none. The live code admits Shape B and `E247`'s carrier, at the
  cost step 1 states.

## 3. Change plan (ordered, commit-sized)

The build order is 1, 2, 2a, 2b, 2c, 2d, 3, 3a, 3b, 4, 5; steps 2a to 2c and 3a are
written in §7, steps 2d and 3b in §9. Every step edits a file in the compiler's closure, so each owes
the build rule (`docs/definitions/working-discipline.md:15-72`): build-new, the
suite, promote, a non-empty check before every `cmp`, `(ulimit -s unlimited; …)`
on every build, a stop at `C4`. No step touches emission, and the compiler's
blob holds no `Bits` site and applies none of the six renamed names, so each
expects `C1 == C2` (`:35-41`); a differing `C2` is a finding against the step,
with the sizes and first differing char. Each step's gate rows land in its commit.

### Step 1: the judgment returns the elaborated term
- **Target:** `lib/typing/kernel.chiral`: `TcR` and `CkR` (`:411-412`), `UR`
  (`:415`), `CaseSt` (`:417`), and every function building or matching them,
  the lines naming them, 33 with `tc-ok`, 17 with `ck-ok`, 5 with `u-ok`, 3
  with `cr-ok` and 5 with `cst`;
  `lib/module/loader.chiral:394`, `:401`, `:422`, `:440`, `:480`, `:525`,
  `:536`; `lib/surface/parse.chiral:809`; `lib/typing/kernel-core.chiral:59`.
  The replacement strings at `tools/test/mutant.sh:282`, `:287` and
  `tools/test/linear-mint.sh:491`, `:500`. Outside the suite,
  `tools/test/samples/e170_infer_arms.prog`'s 26 lines matching `tc-ok` or
  `ck-ok` (20 and 6), so the fixture keeps its compile outcome, as `E171`'s
  SPEC kept it (`docs/elements/specs/E171-membrane-enforced-at-call-seam-SPEC.md:51`);
  no gate compiles it, so the step checks it by hand once, `bin/chirality check`
  on the new binary.
- **Change:** `(tc-ok ty use el)` and `(ck-ok use el)`, `el : (Maybe Term)`,
  `none` when the term elaborates to itself. A node is rebuilt only where a
  child answers `(some t)`: an application in `infer-app2` (`:896-911`), with
  the head's `el` threaded in from `infer-app` (`:891-895`), `let`
  in `infer-let3` and `check-let3`, `the`, `lam` in `check-body` (`:958-963`),
  `case` through its scrutinee and `case-branches` (each arm's `el` threaded in
  `CaseSt`) and `case-with-default`, and a constructor's arguments through
  `check-con-args`. A type position answers `none`: `infer-pi`, `check-tcon`,
  `check-refine` and an annotation's type. `strip-binder` and `close-binder`
  keep their usage role and answer `none`. `load-def` stores the elaborated
  body in place of `bodyt` through `sig-set-global-body`
  (`lib/module/loader.chiral:90`), and `load-finish` the same. No container
  gains a `(why Reason)` (`tools/test/diag.sh:286-288`). The four gate
  replacements gain the field, `(ck-ok (drop-last u) none)` and its sibling,
  so each mutant still builds and is convicted.
- **Build:** the cycle above, `C1 == C2`. Then the cost: the tracked
  `bin/chirality-bin` and `C1` each compile the new blob five times,
  interleaved in one session, each run timed by wall clock with `VmHWM`
  polled at one fixed interval; the step stops as a finding when `C1`'s median
  exceeds the tracked binary's by more than 10% in time or in `VmHWM`. Both
  sides read one input by one method, so the figures in §2, taken by another
  poll, are context and are compared with nothing. The 10% is a tripwire with
  no settled bar under it: crossing it reports the medians and decides
  nothing. Each `tc-ok` and `ck-ok` cell gains one field, so the self-build
  allocates no rebuilt term and a slightly larger cell per judgment.
  The suite is the gate: every phase reads as it did, since every verdict and
  every stored body is unchanged.
- **Size:** L, about 120 lines changed, none of them adding behaviour.

### Step 2: the type former and the admitted set
- **Target:** `lib/surface/syntax.chiral:34`; `lib/surface/surface.chiral:66`
  and `elab-app` (`:183-196`); `lib/module/loader.chiral` `core->term`
  (`:32-50`); `lib/typing/kernel.chiral` `Value` (`:33`), `eval-term`,
  `conv-struct`, `quote-val`, `infer`, `sc-at`, new `bits-widths` and
  `bits-admitted?`; `lib/typing/diag.chiral` `Judg` and `dg-judg-msg`;
  `lib/lowering/upper/closconv.chiral` beside `:79`, `:158`, `:244`;
  `lib/lowering/upper/closconv-driver.chiral` beside `:55`;
  `lib/surface/pretty.chiral` beside `:128` and `:306`. Tests:
  `tools/test/pretty.sh` G1 (`:159-175`) and its fixture
  `tools/test/samples/e181_pretty.prog`; outside the suite,
  `tools/test/samples/e170_infer_arms.prog`'s `ia-tag` (`:153`), `ia-tsame?`
  (`:573`), its family and its counts of sixteen (`:300`, `:635`, `:639`).
- **Change:** C1 and C2. `elab-app` reads head `Bits` with one `c-lit-i w`
  argument as `(c-bits w)` and refuses every other shape with R6's message.
  `(t-bits w)` evaluates to `(v-bits w)`; two `v-bits` convert iff their widths
  are `=i`; quote inverts eval; `infer` answers `(v-type 0)` when
  `bits-admitted? w` and `jg-bits-width` otherwise; `sc-at` and `term->core`
  carry it; the printer writes `(Bits w)`, which re-elaborates to the same
  term. `jg-bits-width` goes on a new line after `(jg-pure-crossing)`
  (`lib/typing/diag.chiral:111`). `tools/test/arity.sh:548-549` moves 38 to 39
  and `:571-572` 39 to 40. G1 gains the seventeenth former, `(t-bits 64)`
  printing `(Bits 64)` byte-exact, and its header's "sixteen" reads seventeen.
  The `e170` fixture's family gains `(t-bits 64)`, its two exhaustive cases an
  arm each, and its sixteens read seventeen; the step checks it by hand once,
  as step 1 does. Phase 47 lands: `tools/test/bits.sh`, `prog/gate-bits.chiral`
  and the fixtures under `tools/test/samples/e245/`, and the line
  `run_phase 47 "the Bits n family typed at the width (E245)"   bits.sh` after
  `tools/test/run-tests.sh:401`, phase 46's line, and before E248's phase 50 at `:402`; this run writes neither. 47 is the first
  number free in `run-tests.sh`, `.planning/`, `docs/` and `records/`: 46 is
  `peel-index.sh`'s, uncommitted in another lane, and 39 and 40 are claimed by
  `docs/elements/specs/E206-keccak-sponge-SPEC.md:133` and
  `docs/elements/specs/E207-domain-separator-SPEC.md:83`.
- **Rows:** R1 and R2 at an identity def's signature, R5, R6, A0. **Mutants:**
  MW, MB.
- **Build:** the cycle, `C1 == C2`.
- **Size:** M, about 45 `lib/` lines and the gate's first 150.

### Step 3: the operations and the count rule
- **Target:** `lib/typing/kernel.chiral`: new `bits-op-class`, `bits-resolved`
  and `bits-op-ty`; `infer-prim` (`:855-859`); `infer-app` (`:891-895`);
  `lib/surface/parse.chiral:452`; `lib/typing/diag.chiral`.
- **Change:**
  - **The table.** `bits-op-class` maps each source name of decision 6 to its
    class: binary, unary, compare, shift or rotate, view, conversion.
    `bits-resolved` generates C3's names from `bits-widths`, each with C4's
    type as a `Term`. `infer-prim` looks a name up in `sig-prims` first, then in
    `bits-resolved`, and refuses a bare Bits-only name `jg-bits-unapplied`
    (R10).
  - **The spine hook.** `infer-app` walks `f` to the application's head, and
    reads the spine only when the head is a `t-prim` this hook names. A head
    naming a `Bits` operation takes the `Bits` rule when the spine holds its
    arity; a shorter spine takes today's path, where `infer-prim` refuses the
    bare head, the one site of `jg-bits-unapplied`; operands past the arity
    apply to the result through `infer-app2`. After step 2b no extern binds
    such a name, and step 3a refuses one at load, so the hook has no dispatch.
    A head naming a resolved name takes the `Bits` rule at that name's width,
    so an elaborated body checks again to itself. Every other head takes
    today's path, unchanged. ⚑ *Until 2026-10-14 a head `sig-prims` bound took
    §2's shared dispatch; `:737` settled (c), and step 2c precedes this step.*
  - **The `Bits` rule.** The width is the first operand's `v-bits w`, read by
    one `infer`, or 64 for `i64->bits`, whose operand is checked against
    `I64`. A first operand of any other type is refused `type mismatch`, its
    want quoted as `(Bits w0)`, `w0` the first entry of `bits-widths` (R14;
    R12 is its view case). A second `Bits` operand is checked at
    `(v-bits w)`. A shift or rotate count `k` is refused `jg-bits-open-count`
    when `(ub-at (ctx-len c) 0 k)` holds (R7), `jg-bits-count-range` when
    `unann-lit k` (`kernel.chiral:1440-1441`) gives a value outside `[0, w)`
    (R8), and is checked against `I64` at `seat-none` (`:569`), its usage
    scaled in at ω (R9). The answer is C4's result type and the spine rebuilt
    under `"<op> <w>"` as `el`.
  - **The names.** `base-senv`'s prims list gains decision 6's twenty-one
    names (`lib/surface/parse.chiral:452`), after step 2d has renamed `Ord`'s `eq`, so the compare is reachable where `prelude/ord` is in scope. `jg-bits-unapplied`,
    `jg-bits-open-count` and `jg-bits-count-range` join `jg-bits-width`'s line;
    `tools/test/arity.sh:548-549` moves to 42 and `:571-572` to 43.
- **Rows:** R3, R4, R7 to R10, R12 to R15, A1 to A6. **Mutants:** MO,
  MS, MR, MP, MI, MD1, MD2, ME. R15 is the first row that reads the stored
  name, so it lands here, where steps 1 and 3 together produce it.
- **Build:** the cycle, `C1 == C2`. The head walk runs at every application,
  so step 1's cost measurement runs again, `C1` against step 2's promoted
  binary, with the same tripwire.
- **Size:** L, about 130 kernel lines, 6 in `diag.chiral`, 2 in
  `parse.chiral`, and the gate's next 250.

### Step 4: the conversions and the views' width
- **Target:** `lib/typing/kernel.chiral`, the `Bits` rule, `bits-resolved`, new `WdR` and `bits-lit-width`;
  `lib/typing/diag.chiral`, `Judg` and `dg-judg-msg`; `tools/test/arity.sh:548-549` and `:571-572`; `tools/test/diag.sh:285-288`, whose count of `(why Reason)` containers `WdR` moves from eight to nine, and the kernel's comment naming the re-wrap closure (`kernel.chiral:406-410`), six to seven (§12).
- **Change:** `(zext t x)`, `(sext t x)` and `(trunc t x)` take an integer
  literal target `t` and a `Bits` operand at `s`. The target passes `bits-lit-width` before the operand's `infer` (§11): a `t` that is no bare `(t-lit-i w)`, an annotated literal among them, is refused `jg-bits-width-arg`, "a Bits width argument is an integer literal" (R22), and a literal `t` failing
  `bits-admitted?` is refused `jg-bits-width`, both inside the helper, the one literal-width reader `E250`'s load calls; `zext` and `sext` with
  `t <= s`, and `trunc` with `t >= s`, are refused `jg-bits-conv`. The answer
  is `(v-bits t)` and the spine rebuilt as `(t-app (t-prim "<op> <s> <t>") x)`,
  the literal dropped (C5); it is built from the two widths and looks nothing
  up. `bits-resolved` generates the conversion names over admitted pairs, none
  at 64 alone, and at 64 alone every admitted target equals its source, so the
  direction clauses refuse every conversion until C2's edit, decision 6's *"at
  one width every instance is refused or the identity"* (`K66.md:239`). The
  views refuse a width other than 64 `jg-bits-conv` (C8), a clause no row
  reaches until a second width is admitted (C11). `jg-bits-conv` and `jg-bits-width-arg` join the
  line; `arity.sh:548-549` moves to 46 and `:571-572` to 47, after step 3b's. ⚑ *Until 2026-10-14 this read 44 and 45, after step 3a's; step 3b (§9) adds an arm before it.* ⚑ *Until 2026-10-15 this read 45 and 46, `jg-bits-conv` the step's one arm, and the step named no refusal for a non-literal target (§11)*
- **Rows:** R11, R22 (§11, §12). **Mutants:** MC, MT (§11), MA (§12).
- **Build:** the cycle, `C1 == C2`.
- **Size:** S, about 40 kernel lines, 2 in `diag.chiral` and 3 in `tools/test/diag.sh`. ⚑ *Until 2026-10-15: about 30 kernel lines, before the helper (§11)*

### Step 5: the hex and binary literal. Waits on `surface-syntax/SY6`
- **Target and change:** where `SY6` refuses a radix-prefixed literal at
  type-check with a named reason, this step types it `(Bits (* 4 digits))` for
  hex and `(Bits digits)` for binary, leading zeros counted, refused
  `jg-bits-width` at an unadmitted width (decision 10, `K66.md:243`). `SY6` is
  `designed` and unminted (`docs/arcs/surface-syntax-arc.md:195`), so its datum
  and its refusal site do not exist, and this step's targets are named when
  they do. Until then constants enter through `i64->bits` (C10), which E205's
  fixture plans (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:67`).
- **Size:** S, estimated.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

The gate is native on E208's floor, in the form E205's SPEC opens with
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:135`): a raw entry
module `prog/gate-bits.chiral`, entry `gate-bits-main`, importing
`evidence/gate-judge` and `evidence/expect`, no `extern` and no `porttype`,
every child run through `gj-run` under a written `Deadline`, rows `gj-row` or
`ex-has`, ending in `gj-tally`. The front end `tools/test/bits.sh` builds and
never judges, in `tools/test/linear-record.sh`'s form: each fixture resolved
under `lib:prog` with a `compile-main` appended unless it defines one
(`:72-78`), handed to the judge as `fx <row> <blob>`; each refusal row compiles
its blob with `$CC` as a child and reads the needle with `ex-has`, as
`prog/gate-linear-record.chiral:105` does. Each compiler mutant is
`prog/compiler.prog` resolved over a scratch `lib/` copy with one edit, the
copy named by `JB_LIB` and resolved under `CHIRALITY_NO_CACHE=1`
(`bin/chirality-resolve.sh:81`), built by `$CC` and handed in with its base and
edited source (`tools/test/linear-record.sh:90-106`). An edit whose needle does
not match once, or that changes nothing, is refused (`:49-57`), and the judge
reads a mutant source equal to its base as red. Each mutant runs over every row
and pins its whole red set; an empty red set reads red as a survivor
(`prog/gate-shamir.chiral:649`). No row uses width 32, so `E247`'s C2 edit moves
no row of this phase.

**Rows.** R1 to R16 fail as §2's table prints and R17 to R21 as §9's and R22 as §11's, R15 at the compile's
skip and every other at load. Acceptance rows each compile with exit 0, their
`Bits` defs uncalled:

| # | accepted |
|---|---|
| A0 | `(def id64 (-> (Bits 64) (Bits 64)) (lam (x) x))` |
| A1 | one def per operation at `(Bits 64)`: the sixteen of C3 with literal counts 0, 1 and 63, `i64->bits` of a literal and of a parameter, `bits->i64`; the fixture imports `prelude/ord`, so `eq` is read as the compare where `Ord`'s verdicts are in scope (F5, step 2d) |
| A2 | `(rotl x (rho-off 1 2))`, the fixture importing `crypto/keccak-p` (`lib/crypto/keccak-p.chiral:31`): a closed pure count |
| A3 | closed non-literal counts `(- 0 1)` and `(+ 32 32)`, each at `shl` and at `rotl` |
| A4 | a run row: `compile-main` returns `(+ (bxori 6 3) (+ (bandi 12 10) (shli 1 2)))`, 17, on `I64`, and `(+ (bori 1 2) (+ (shri 8 1) (sari (- 0 8) 1)))`, 3, so the renamed externs lower to their `Op` (step 2b) |
| A5 | a `Bits` value through `let` from a global `(def K (Bits 64) (i64->bits 7))`, through a `case` on a record of two `(Bits 64)` fields, through a `lam` passed to a def of type `(-> (-> (Bits 64) (Bits 64)) (Bits 64) (Bits 64))`, and as a constructor argument; and a `let` and a `case` of type `(Bits 64)`, each as `bxor`'s first operand, unannotated |
| A6 | `(extern bx (-> (Bits 64) (Bits 64)))` loads, unused (C9) |

**Mutants**, each a one-edit compiler:

| # | the edit | aimed row | the red set the gate pins, read from the rules above |
|---|---|---|---|
| MW | `bits-admitted?` answers true | R5 | R5; R11 from step 4 (`(trunc 16 x)` passes the width clause and is accepted) |
| MB | `elab-app` reads `Bits` with any argument as width 64 | R6 | R5, R6 |
| MO | the closed clause dropped | R7 | R7 |
| MS | the count checked at the ambient seat in place of `seat-none` | R9 | R9 |
| MR | the literal-range clause dropped | R8 | R8 |
| MP | a `Bits` rule's second operand checked at `I64` | R4 | R4, A1, A5 (its `bxor` takes a second `Bits` operand) |
| MI | `infer-prim` types a bare Bits-only name from `bits-resolved` at 64 | R10 | R10, R13 (no `sig-prims` entry holds `bxor` or `shl` after step 2b) |
| MD1 | the six names step 2b freed left out of `bits-op-class` | A1 | A1, A3 (its `shl` defs), A5, R4, R13, R14 at `(bxor i i)`; R8 and R9 are written at `rotl`, so they stay out; R16 at `(extern bxor …)` from step 3a and R20 at `band` from step 3b, whose refusals read the same table |
| MD2 | the `Bits` rule reads its first operand's width only from a `subsume` form, a `let` or `case` refused (F3's limit back) | A5 | A5 |
| MC | the conversion direction clauses dropped | R11 | R11 |
| ME | `load-def` stores `bodyt` in place of the elaborated body | R15 | R15 |

A set is pinned on the step that lands its mutant and moves as later steps
add rows. A measured set that differs from this column is a finding reported
with both sets, and the column changes only with its reason written beside it.
Four mutants need a lowering or a second width and are `E247`'s, and so is
C8's views clause (C11). Step 3a's mutant ML is in §7, with R16 its red set, step 3b's MN in §9, with R17 to R21, and step 4's MT in §11 and MA in §12, each with R22.

- **Baseline:** no `tools/test/bits.sh`; the committed phases end at 45 and 50 (E248,
  `7c3b9a76`), and 46 is uncommitted (`tools/test/run-tests.sh:400-402`).
- **Expected:** after step 2 phase 47 prints R1, R2, R5, R6 and A0 `ok` with MW
  red at R5 and MB at R5 and R6; after step 4 every row `ok` and every mutant
  red at its set.
- **Named phase:** 47, "the Bits n family typed at the width (E245)",
  `bits.sh`.
- **Done when:** `prog/gate-bits.chiral`'s `gj-tally` exits 0 through
  `tools/test/bits.sh` with every row `ok` and every mutant red, the suite
  shows phase 47 green with every other phase as before, and each step's
  fixpoint held at `C1 == C2`.

## 5. Residue and links

- **Deliberately unbuilt:** every operation's lowering, width 32's
  admitted-set entry and its arms, the representation below 64 and the extern
  refusal at 32: `E247` (C2, C9, C11). The literal rule: step 5, on
  `surface-syntax/SY6`. Byte order: `crypto-primitives/K67`. The label and a
  public run-time count: `K68`. Compile-time evaluation of a closed count:
  `enforcement/N32` (`docs/arcs/enforcement-arc.md:586`). The reference
  interpreter's arms: `E218`, through `E247`'s owed revisit. The bank for words:
  owed by K66 decision 12 (`K66.md:245`).
- **Owed outside this file:**
  - E205's SPEC, step 2 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:164-178`):
    ι's seven positions 0, 1, 3, 7, 15, 31 and 63 written as literals. Step 3
    (`:180-189`): each ρ count `(rho-off x y)` at literal coordinates, through
    no helper taking them (`K66.md:431-435`). E248's counts are literals below
    32 (`docs/arcs/parts/crypto-primitives-K24.md:334-338`) and pass R7 and R8
    once C2's edit admits 32.
  - `K71`'s sentence at `docs/arcs/parts/crypto-primitives-K71.md:282-283`
    (FLAG F1), and a `revisit` of `K71` against the trigger that the kernel
    returns no term.
  - `E247`'s SPEC: its resolved-name parse reads a conversion's two widths
    (C3), so `K71`'s `(op-bits BitsOp BitsW)` (`K71.md:410`) carries a
    conversion's second width (FLAG F4); its gate retires R15 when its
    lowering lands and holds ME's conviction at a run row, and holds C8's
    views clause at `Bits 32` (C11).
- **Needed and unrostered:**

  | need | why | where it would sit |
  |---|---|---|
  | how published checkers record a type-directed operator resolution, an elaborated output term as here or a side table keyed by node, and whether they share an operator's name between a sized word and an unbounded integer | §2's prior art; step 1 rests on the principle `records/author-calls.md:85` applies | landed: FD-135 (`records/findings.md:4431`), items 6 and 7 |
  | the names, settled | `records/author-calls.md:737` dissolved 2026-10-14 to (c), `docs/decisions/decision-bits-op-names.md`, the author keeping a veto; F2 and F3 lapse | steps 2a to 2c and 3a (§7); `emitted-speed/X8`'s `rotli` and `rotri` by its own revisit |
  | `K71` decision 2 read against C3's two-width conversion names | `K71.md:345` spells one width (FLAG F4) | `E247`'s SPEC, or a `revisit` of `K71` |

- **Follow-on:** `E247`, whose build follows step 4; `E205` steps 2 to 5 and
  `E248`, through `E247`; `E250`, whose step 1 adds four names per width to `bits-op-class`, `bits-resolved`, C4 and `base-senv` after step 4 builds, so C3's count at 64 reads 22 once `E250` builds, and whose load reads its width through step 4's `bits-lit-width` (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md` §5).
- **Related:** [[arcs/crypto-primitives-arc]],
  [[arcs/parts/crypto-primitives-K66]], [[arcs/parts/crypto-primitives-K71]],
  [[definitions/working-discipline]], [[records/author-calls]],
  [[records/findings]].

**FLAGs.**

- **F1.** *The judgment returns the elaborated term (step 1), which neither
  design priced. `K71` rejected its Shape C partly because the kernel half
  "saves nothing, since the kernel already reads the width to type the
  application" (`K71.md:282-283`); the kernel reads it and returns no term
  (`lib/typing/kernel.chiral:411-412`). This SPEC takes the producer retyped on
  `records/author-calls.md:85`'s ruling against a second walk, which also
  stands against Shape C's resolution in `lower`. The audit should test that
  reading hardest, and `K71`'s sentence is owed a fix.*
- **F2.** *Lapsed 2026-10-14: `records/author-calls.md:737` dissolved to (c),
  `docs/decisions/decision-bits-op-names.md` §4. ⚑ It read: six operations
  share their names with `I64` externs (`lib/prelude/prelude.chiral:67-72`),
  their application dispatching on the first operand's type, no name in the
  tree serving two families, the `I64` compares suffixed (`:64-66`); six
  distinct names the alternative. (c) keeps decision 6 and suffixes the six.*
- **F3.** *Lapsed 2026-10-14 with F2. ⚑ It read: under F2, a shared operation
  whose first operand is a `let` or `case` of `Bits` type is refused "type
  mismatch" until annotated (L1). With no shared name, A5 accepts both
  unannotated, and MD2 convicts the limit's return.*
- **F4.** *A conversion's resolved name carries both widths, `"zext 32 64"`,
  where `K71` decision 2 spells one (`K71.md:345`). One width names a
  conversion only while two widths are admitted; with `K51`'s 8 it would not.*

**Next step.** `pipeline-audit` at SPEC level on this file, then `E247`'s SPEC,
which cites §2's carrier rows C1 to C12. ⚑ Run 2026-10-14, §6.

## 6. SPEC audit, 2026-10-14

`pipeline-audit` at SPEC level, read at `536f6f8`, from
`python3 tools/pack/pack.py E245 --audit spec` and the live files it names.
Probes and measurements ran in the session's scratch directory; no `lib/` was
mutated, so no build ran.

**Verdict, per step.** Step 1: PASS. Step 2: PASS. Step 3: BLOCKED on
`records/author-calls.md:737`, `unreviewed`. Step 4: PASS; its text holds
under either answer to `:737`, and it extends step 3's `Bits` rule, so its
build follows step 3's. Step 5 waits on `surface-syntax/SY6` as written. The
file as a whole is BLOCKED, so `--mark audited` does not run.

**F1, the judgment returns the term.** `:85`'s subject is `E184`'s three
lowering producers and its words do not reach the kernel; §2 claimed it ruled
this fork and now says it ruled the same fork on another subject. Its reasons
reach it: the regularity test as the row reads it, and FD-25's two published
walks that disagree, refuse way 2. A fourth way, a side table keyed by node,
was missing; it costs step 1's sites and adds a second copy of the walk order,
so it is dominated. Way 3 is refused by `K71`'s audited call, whose premise
that the kernel half "saves nothing" is false; the call stands on its two
other costs and the same principle, and `K71` owes a `revisit` against that
trigger, a pipeline stage and no author call. Every consumer of the result
types was counted: the 63 kernel lines and 9 outside it that §3 names, the
four replacement strings, which are the right lines, and one more,
`tools/test/samples/e170_infer_arms.prog`, 26 lines, which no gate compiles;
step 1 and step 2 now name it. No gate needle sits on a line step 1 rewrites.
The stop line was unsound as written: three runs against figures from one
poll, read against a build of a different blob by a different binary, and the
audit's five runs read 0.869 to 0.933 s and 432,736 to 436,576 kB, above §2's
`VmHWM`. It now compares medians of five, both binaries on one blob in one
session, and the 10% decides nothing. Not blocking.

**F2, the shared names.** Author-tier: decision 6's spelling is the session's
(`:626` names the operations and spells none), and the precedent is unpinned.
Under (b) step 3 changes: no dispatch, 21 names in `base-senv`, and R3, R13,
L1, A4, MD1 and MD2 rewritten or gone. Steps 1, 2 and 4 read the same under
both answers. The ruling also covers an extern that later binds a Bits name,
such as an `I64` `rotl` from `emitted-speed/X8`: step 3 now reads the shared
set off `sig-prims`, so under (a) such a name is shared by the same rule, and
under (b) the ruling must say whether such an extern is refused.

**F3.** The refusal is as stated for `let` and `case`, at the body or arm
checked against `I64`, printed `type mismatch` (`lib/typing/diag.chiral:361`).
A constructor never has a `Bits` type, so the FLAG and §2 drop it; L1 now
holds a `let` beside its `case`. It stands with F2.

**F4.** The SPEC's form is right. `K66`'s Shape B adds a width with *"no new
operation names"* (`K66.md:195-196`), and one width names a conversion only
while two are admitted. `E247`'s SPEC follows it: its name parse reads two
widths for a conversion and its `(op-bits BitsOp BitsW)` carries the second.
It is settled by `K66`, so it blocks no step.

**The carrier contract.** C1 to C12 each name a line `E247`'s SPEC can cite,
checked against `K71` §5 and §6. Fixed: C3's pair notation, which swapped its
letters for `trunc`; C5 now names the stored body's three other readers; C11
now holds C8's views clause, unreachable at 64 alone, and R15's retirement.

**Phase 47.** Free: `run_phase` lines stop at 46, uncommitted; 34, 35, 39 and
40 are claimed in `docs/`; nothing claims 47 or 48. The registration witness
counts dispatch lines when it runs (`prog/gate-registration.chiral:576-578`),
so phase 47 moves no pin there. The `arity.sh` pins move at steps 2, 3 and 4
and are named, now on both lines of each pin.

**FIXES.** §1's `K71.md:348` to `:347-348`. §2: the `grep -rn Bits lib`
claim (one comment matches); the audit's re-measurement; `kval-index?` and
the `e170` fixture under the term sum; `load-extern`'s redeclare test and the
shared set read off `sig-prims`; the needles, pins and G1 under the gates row;
way 4 and `:85`'s scope; L1's scope. §3: step 1 names the `e170` fixture, the
head's and the scrutinee's `el`, and the two-sided cost check; step 2 names G1,
`tools/test/samples/e181_pretty.prog` and the `e170` fixture; step 3 reads the shared set off
`sig-prims`, refuses a non-`Bits` first operand (R14), lands R15 and ME, and
repeats the cost check; step 4's width clause calls `bits-admitted?` and its
answer looks nothing up, so MC convicts. §2's refusal table gains `(trunc 64 x)`
in R11, which convicts the `trunc` clause alone, and R14, R15. §4: each mutant's
whole red set, ME, A3's operations, A5 applying no shared operation. §5: `:737`,
the owed `K71` revisit and the edits owed to `E247`'s SPEC.

**Prior art.** No new source. The SPEC's queries stand, and its research row
is returned as owed: how published checkers record a type-directed resolution,
and whether a language shares an operator's name between a sized word and an
unbounded integer. F2 cannot be settled by principle until that row lands.

**Next step.** The author rules `:737`, or a `reconcile` run takes it once the
research row lands; a re-audit of step 3 follows. Steps 1 and 2 can build
before it if the orchestrator sequences them so.

## 7. Revisit against `:737`, 2026-10-14: the rename and the load refusal

**Trigger.** `records/author-calls.md:737`, dissolved 2026-10-14 to (c) and
checked (`8ef73d17`), `docs/decisions/decision-bits-op-names.md` §4, the author
keeping a veto. **Verdict: AMEND.** The shape stands: steps 1, 2 and 4 read as
audited, step 3 loses the shared dispatch, and four steps are added. Lines 1 to
609 were edited in place, so every citation into them, C1 to C12 at `:154-165`
among them, still lands on its line.

**Measured, 2026-10-14, at `8ef73d17`.** The note's count holds: 395 word
matches of the six names in `.chiral`, `.port` and `.prog` under `lib`, `prog`
and `tools`, and 80 in `tools/**/*.sh`. Both are upper bounds, since `grep -w`
splits at `-` (`op-band`) and counts comments and prose. Bounded as a symbol and
read outside comments, the rename's surface is 274 applications in 20 files,
plus the six externs (`lib/prelude/prelude.chiral:67-72`), six `op-name` strings
(`:49-51`) and six `op-parse` strings (`lib/lowering/tal/erase.chiral:102-107`),
the only string literals. By file: `lib/crypto/poly1305.chiral` 84,
`prog/gate-shamir.chiral` 45, `lib/protocol/utf8.chiral` 22,
`prog/e189-widening-multiply.prog` 19, `lib/crypto/chacha.chiral` 17,
`prog/gate-shamir-refresh.chiral` 13, `lib/protocol/grid.chiral` 13,
`lib/crypto/prim.chiral` 12, `prog/samples/e200-coverage-composite.prog` 11,
`lib/protocol/term.chiral` 6, `lib/protocol/render.chiral` 5, four each in
`tools/test/samples/e220_shamir_fixture.chiral`,
`tools/test/samples/e221_refresh_fixture.chiral`, `prog/samples/e108_shift.prog`,
`lib/crypto/shamir.chiral` and `lib/crypto/keccak-p.chiral`, 3 in
`lib/protocol/apc.chiral`, 2 in `lib/crypto/shamir-refresh.chiral`, one each in
`tools/test/samples/e121_fcntl.prog` and `prog/scriba/key-parser.chiral`. The
`.sh` side is 57 applications in five files: 36 in `tools/test/span-over.sh`,
12 in `tools/bench/crypto-kernel.sh`, 4 in `crypto.sh`, 4 in `mul-widen.sh` and
1 in `face.sh`. Among them are two needles, `tools/test/crypto.sh:293` with its
`sed` at `:298`, and `tools/test/face.sh:450`, anchored on
`lib/protocol/render.chiral:375`, which is `face.sh`'s one application. A raw
`(band ` match reads 64, and the other seven are not applications. Six are
calls of `face.sh`'s own shell function `band` (`:229`), and one is a comment
(`mul-widen.sh:16`). The rename leaves all seven alone. No
extern, `def` or `declare` in the tree binds any other of decision 6's
twenty-one names. The resolved compiler blob, 904,072 bytes, holds each of the
six three times, its extern, its `op-name` string and its `op-parse` string,
and applies none. Outside the build, 206 applications sit in 43 files under
`docs/`, settled SPECs and `docs/examples/` among them; no gate compiles them.

**The order, and why it takes three promotions.** The compiler applies none of
the six, so the tracked binary compiles a renamed blob and `C1 == C2` holds on
a one-step rename. The suite does not: `tools/test/judge.sh:44` builds every
native judge with the promoted `bin/chirality-bin`, not the candidate, and
`prog/gate-shamir.chiral` and `prog/gate-shamir-refresh.chiral` are built so
(`tools/test/shamir.sh:90`, `tools/test/shamir-refresh.sh:119`). Renamed, they
compile only under a promoted binary whose `op-parse` knows the suffixed
strings. So the binary learns both spellings and is promoted, the source is
renamed and promoted, and the old spelling is dropped. Only the first promotion
is forced. Once step 2b drops the plain externs, the plain arms are dead,
because an `op-parse` arm is reached only by a prim an extern declares. So 2c
could ride in 2b's commit. It is kept apart so that 2b's diff is the rename
alone. The three base binaries
fetched by `tools/test/apply-word.sh:147`, `apply-spine.sh:122` and
`defunc-blame.sh:152` compile fixtures that apply none of the six; they read
the renamed externs as unused, which step 2b's suite run confirms.

### Step 2a: `op-parse` learns the suffixed spellings
- **Target:** `lib/lowering/tal/erase.chiral`, `op-parse` (`:90-108`).
- **Change:** six arms, `"bandi"`, `"bori"`, `"bxori"`, `"shli"`, `"shri"`,
  `"sari"`, each to the `Op` its plain spelling gives. Nothing else moves; no
  source spells the new names yet, so no compiled site reaches the arms.
- **Rows:** none, and every phase reads as before.
- **Build:** the cycle, `C1 == C2`; promote, since step 2b's judges are built
  by the promoted binary.
- **Size:** S, 6 lines.

### Step 2b: the rename
- **Target:** `lib/prelude/prelude.chiral:67-72`, the six externs, and
  `op-name`'s six strings at `:49-51`; every application in the files the
  measurement above lists; the embedded programs of `span-over.sh`,
  `crypto.sh`, `mul-widen.sh` and `tools/bench/crypto-kernel.sh`; the needles
  `tools/test/crypto.sh:293` and `:298`, and `tools/test/face.sh:450`, renamed
  with the line each matches, so each mutation still matches once.
  `face.sh`'s shell function `band` (`:229`) is no application and keeps its
  name. `op-name`'s strings also feed the emit key `"bin:<op>"`
  (`lib/lowering/mach/emit-core.chiral:156-161`) and the listing
  (`lib/lowering/listing/mach.chiral:63`). The clobber table matches none of
  the six and gives each `clb-rcx` (`lib/lowering/x64/mach.chiral:1440-1462`),
  so the emitted bytes do not move, and the listing prints the suffixed
  spelling.
- **Change:** `band` to `bandi`, `bor` to `bori`, `bxor` to `bxori`, `shl` to
  `shli`, `shr` to `shri`, `sar` to `sari`, as applications and externs only;
  comments and prose that name the operation keep their words. The `Op`
  constructors stay (`docs/decisions/decision-display-numerics.md:28-29`).
  `mulhi` and `mulhu` keep their names. A head the measurement counted but no
  rename reaches is a finding against the step.
- **Rows:** A4 lands at step 3 with the phase's run rows; before it, the suite
  is the gate, every phase reading as before, the crypto, Shamir, UTF-8, grid
  and render phases among them.
- **Build:** the cycle from step 2a's promoted binary, `C1 == C2`: the blob's
  externs and `op-name` strings change and no compiled site applies one. Then
  promote.
- **Size:** M, about 300 lines changed across 26 files (the 20 above, the
  prelude, five `.sh`), none adding behaviour.

### Step 2c: the plain spelling dropped
- **Target:** `lib/lowering/tal/erase.chiral`, `op-parse`.
- **Change:** the six plain arms removed, so `op-parse` again holds sixteen,
  each `I64` operation under one spelling. A plain `band` is already an
  unknown name from step 2b until step 3, and from step 3 a `Bits` operation
  (R14).
- **Rows:** none can see a spelling no source declares, so the step's check is
  once, by hand: no `"band"`, `"bor"`, `"bxor"`, `"shl"`, `"shr"` or `"sar"`
  literal left in `lib/` (`grep -c`, 0). From step 3a, R16 refuses the extern
  that would bring one back.
- **Build:** the cycle, `C1 == C2`; promote.
- **Size:** S, 6 lines.

### Step 3a: an extern naming a `Bits` operation is refused at load
- **Target:** `lib/module/loader.chiral`, `load-extern` (`:474-475`);
  `lib/typing/diag.chiral`, `Judg` and `dg-judg-msg`.
- **Change:** after the `sig-prim-ty` test and before the type is inferred,
  a name `bits-op-class` (step 3) answers is refused
  `(ld-err (r-judged (subj-extern name) (jg-extern-bits-op)))`, printed "extern
  names a Bits operation", so the reason is the name and never the type. A
  resolved name holds a space and no source can spell it
  (`lib/surface/sexp.chiral:74-78`), so the table's source names are the whole
  set. `jg-extern-bits-op` joins the `Bits` arms' line; `tools/test/arity.sh:548-549`
  moves to 43 and `:571-572` to 44. No container gains a `(why Reason)`.
- **Order:** after step 3, whose table it reads, and after step 2c, so the
  prelude declares none of the names it refuses. The other declaration kinds,
  porttype, data type, constructor, def and declare, are step 3b's (§9), under `docs/decisions/decision-ord-verdict-names.md` §3.
  ⚑ *Until 2026-10-14 this read that a `def` of a `Bits` name still shadows the prim and that the decision reached externs only; `records/author-calls.md:739` dissolved to (b3).*
- **Rows:** R16. **Mutant:** ML, the clause dropped, red at R16.
- **Build:** the cycle, `C1 == C2`; no compiler extern names a `Bits`
  operation after step 2c.
- **Size:** S, about 6 loader lines and 2 in `diag.chiral`.

**Re-audit.** Step 3 as amended, and steps 2a to 2c and 3a, owe a SPEC-level
`pipeline-audit` before step 3 builds. Steps 1 and 2 stand PASS, and step 4's
one edit is its `arity.sh` numbers.

**Owed outside this file.** `docs/decisions/decision-bits-op-names.md:17`,
`:99` and `records/author-calls.md:737` count "fifteen" names where decision 6
lists sixteen operations and twenty-one names (`K66.md:239`). `E247`'s SPEC
says this SPEC's "step 3 and its step 4 … carry the rename"
(`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:126`): it
is steps 2a to 2c, and `op-parse` moves at 2a and 2c. `E248`'s SPEC cites `:57`
for a `lib/prelude/bits.chiral` this SPEC refuses to write
(`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:46`), and reads the
note as `draft` (`:48`). `K66` decision 6 (`K66.md:239`) and its file row
naming `bits.chiral` (`:274-275`). `emitted-speed/X8` chose `rotl` and `rotr`
as `I64` externs (`docs/arcs/parts/emitted-speed-X8.md:274`), so it owes
`rotli` and `rotri`; the note names `rotli` alone.

## 8. SPEC re-audit, 2026-10-14: steps 2a to 2c, 3 as amended, 3a

`pipeline-audit` at SPEC level, read at `c45780f0`, from
`python3 tools/pack/pack.py E245 --audit spec` and the live files it names.
The scope is §7's: step 3 as amended and steps 2a, 2b, 2c and 3a. Steps 1, 2
and 4 were not re-audited. No `lib/` was mutated and no build ran. Probes ran
as `bin/chirality check` and `run` under `.scratch/e245-reaudit/`.

**Verdict, per step.** Step 2a: PASS. Step 2b: PASS after fixes. Step 2c:
PASS. Step 3: BLOCKED on F5, which `records/author-calls.md:739` closed 2026-10-14 (§9). Step 3a: PASS. The file is BLOCKED, so
`--mark audited` does not run. Steps 2a to 2c do not depend on F5 and can
build before it is ruled. Step 3a reads step 3's table, so it follows step 3.

**The bootstrap order.** `op-parse` (`lib/lowering/tal/erase.chiral:90-108`)
holds sixteen arms. The resolved compiler blob is 904,072 bytes, and each of
the six names occurs in it three times: its extern, its `op-name` string and
its `op-parse` string. It applies none of them; the shift matches past those
three are comments on byte encoders. So each step's `C1` is built by the binary
the step before it promoted and compiles no site of the six, and `C1 == C2`
holds at 2a, 2b and 2c. The suite builds judges with the promoted binary
(`tools/test/judge.sh:44`), and each phase script compiles with
`CHIRALITY_COMPILE`, else the promoted binary (`tools/test/crypto.sh:70-71`). At 2b both binaries know both spellings.
At 2c the candidate knows the suffixed spelling alone, the promoted binary
knows both, and every source is suffixed. No alias survives 2c. Only the first
promotion is forced: once 2b drops the plain externs, the plain arms are dead.
§7 now says so and keeps 2c apart so that 2b's diff is the rename alone. `op-name`
also keys the emitter's clobber lookup. `x64-clobbers` names none of the six
and answers `clb-rcx` for each (`lib/lowering/x64/mach.chiral:1440-1462`),
so no emitted byte moves. The three pinned base binaries (`apply-word.sh:147`,
`apply-spine.sh:122`, `defunc-blame.sh:152`) compile scripts that apply none
of the six.

**The reach, re-measured.** The `.chiral`, `.port` and `.prog` files under
`lib`, `prog` and `tools` hold 274 applications in 20 files, with comments and
strings blanked. Every use is a head, so no bare value use is hidden. The
per-file counts match §7's, and the untracked files in the tree add none. The
extern declarations are the six at `prelude.chiral:67-72`. The `.sh` side was
wrong. A raw `(band ` match reads 64, but six of those are calls of
`face.sh`'s shell function `band` (`:229`) and one is a comment
(`mul-widen.sh:16`). The true count is 57: span-over 36, crypto-kernel 12,
crypto 4, mul-widen 4, face 1, the last being the needle at `:450`. The needles
at `crypto.sh:293`, `:298` and `face.sh:450` land on `chacha.chiral:76` and
`render.chiral:375`. No file outside these extensions applies the six. `docs/`
holds them only in prose, and no gate compiles prose.

**3a.** `load-extern`'s first test is `sig-prim-ty` (`lib/module/loader.chiral:474-475`).
The new test sits in its `none` arm, before `infer`, so the name alone decides
the refusal. Two externs are refused at R16. `(extern rotl …)` is the `X8`
case. `(extern bxor …)` is the plain spelling, which after 2b no `sig-prims`
entry holds. ML drops the clause, both load, and R16 goes red. No other row
declares an extern with a `Bits` name, so ML's red set is R16 alone.

**R3, R13, L1, A4, MD1, MD2.** R3 now reads the renamed extern's own spine.
R13 reads `infer-prim`. L1 is gone, and its line holds R16. A4's sums check
out: 5 + 8 + 4 = 17, and 3 + 4 − 4 = 3. MD2 convicts the limit coming back. No
live text still assumes shared dispatch. The surviving mentions are the ⚑
history notes and §6. C1 to C12 still sit at `:154-165`, along with every line
the tree cites in this file (`:18-27`, `:57`, `:79`, `:223-264`, `:293`,
`:437`, `:507-516`).

**F5, `eq` is shadowed by `Ord`.** `resolve` reads constructors before prims
(`lib/surface/surface.chiral:124-131`). `(data Ord () (lt) (eq) (gt))`
(`lib/prelude/ord.chiral:14`) is in the compiler's own blob, and
`prelude/list`, `prelude/string` and `prelude/map` import it. A probe
importing `prelude/list` and applying `(eq a b)` is refused *"load: eq checked
against a non-data type"*. So decision 6's `eq` would enter `base-senv` and be
unreachable from almost every real module. A1 would pass only when its fixture
leaves `ord` out, a row aimed at a guess. Resolving prims first breaks
`lib/typing/ty-cmp.chiral`'s 9 `(eq)` sites, 7 of them value positions, and Ord's `eq` stands at 26 value positions under `lib` (§9). That leaves a rename on one side. Renaming
`Ord`'s three verdicts means 107 constructor uses in 7 files, 87 of them in 6 files under `lib`, 45 of them `eq`, `lib/typing/ty-cmp.chiral`
and `lib/text/matcher.chiral` among them (§9). ⚑ *Until 2026-10-14 this read "the compiler's own 9 `(eq)` sites" and "about 56 symbol uses in 9 files", some of them local binders: the 9 are `grep -c '(eq)'` over `ty-cmp.chiral` alone, a file outside the resolved compiler blob that nothing imports, and the 56 counted `eq` alone with 11 binder-scope uses that belong to no constructor.*
Renaming the `Bits` compare departs from the note's twenty-one names, and the
author holds the veto on those names. `eq` has no consumer today: E205, E248
and ChaCha compare no words. The regularity test the note rests on refuses the
shadowing outright, but it does not say which side to rename. Author-tier. Closed 2026-10-14: `records/author-calls.md:739` dissolved to (b3), `docs/decisions/decision-ord-verdict-names.md`, the author keeping a veto; steps 2d and 3b (§9).

**FIXES.** §2: the `erase.chiral` and `op-name` ranges at `:129`. The prior art
paragraph now cites FD-135 (`records/findings.md:4431`), which landed after it
said the question was unpinned. The operation-names cell now notes that a
constructor shadows a prim, and that `Ord`'s `eq` is one. §4: MP's red set
gains A5, whose `bxor` takes a second `Bits` operand. MI's gains R13, since no
`sig-prims` entry holds `bxor` or `shl` after 2b. MD1's gains A3, its `shl`
defs. R8 and R9 are now written at `rotl`, which pins them outside MD1's set.
§7: the `.sh` count, 57 applications. Step 2b's target now names the four
embedded programs and the `face.sh` function the rename skips, along with the
emit key and the listing that `op-name` feeds. Its size is now 26 files. Step
2a's range is `:90-108`. Step 2c now says the plain name is unknown from 2b
on. The three-promotion paragraph now says which promotion is forced.

**Owed outside this file, as of `c45780f0`.** The `E247` SPEC at `:126` and the
`E248` SPEC at `:46` already read the rename. The note's "fifteen" is gone,
and the note now names `rotli` and `rotri` (`decision-bits-op-names.md:114`,
`:138`). Still owed:
- `E248`'s E245 row, which says step 3 is BLOCKED on `:737`. It is now
  BLOCKED on F5.
- A ⚑ on `K66` decision 6 (`K66.md:239`) for the six suffixed `I64` externs.
- `X8`'s own revisit for `rotli` and `rotri` (`emitted-speed-X8.md:274`).
- `E247`'s rows at `eq`, whichever way F5 is ruled.

**Prior art.** FD-135 is the outside precedent for the name and the carrier.
For a constructor shadowing a type-directed operator, the tree holds no row,
and none is owed: F5 is a collision inside this tree.

**Next step.** ⚑ *It read: the author rules F5.* F5 is closed (§9); step 3, A1, 2d and 3b get the
re-audit §9 names, and then `--mark audited` runs. Steps 2a, 2b and 2c can build first if
the orchestrator sequences them so. Step 3a waits for step 3, since it reads step 3's table.

**F5.** *Closed 2026-10-14 by `records/author-calls.md:739`, (b3), §9. ⚑ It asked: The `Bits` compare `eq` is shadowed by `Ord`'s
constructor `eq` in every module that imports the list, string or map prelude.
Should the `Bits` compare be spelled differently, or should `Ord`'s
constructors be renamed? Renaming them touches about 56 uses in 9 files (measured since: 107 constructor uses in 7 files, §9),
inside the compiler.*

## 9. Revisit against `:739`, 2026-10-14: `Ord`'s verdicts renamed, a declaration naming a `Bits` operation refused

**Trigger.** `records/author-calls.md:739`, dissolved 2026-10-14 to (b3),
`docs/decisions/decision-ord-verdict-names.md` (`status: settled`), its
adversarial check holding at `9571a092`, the author keeping a veto.
**Verdict: AMEND.** Step 3's shape stands. It gains a precondition, step 2d, and
a successor, step 3b. Steps 1, 2, 2a to 2c and 3a read as audited, and step 4's
one edit is its `arity.sh` numbers. Lines 1 to 869 were edited in place, so C1
to C12 at `:154-165` and every line the tree cites here (`:18-27`, `:57`, `:79`,
`:223-264`, `:293`, `:437`, `:507-516`, `:733-735`, `:818-830`) still land on
their lines. Whether a declaration may shadow any other prim or an `I64` extern
is `records/author-calls.md:740`, open, and beyond this step.

**Measured, 2026-10-14, at `b4c63b40`.** An s-expression scan of the 504
`.chiral`, `.port` and `.prog` files under `lib`, `prog` and `tools`, comments
and strings set apart, each `eq`, `lt` and `gt` classed by scope: a `lam`, `let`
or case-field binder in scope, else `Ord`'s where the file's import closure
holds `prelude/ord`. The scratch script is `e245-revisit-739/scan.py`. It reads
the note's count.

| file | in the compiler blob | declaration | value | pattern | uses |
|---|---|---|---|---|---|
| `lib/prelude/ord.chiral:14-20` | yes | 3 | 3 | 0 | 6 |
| `lib/prelude/list.chiral:128-182` | yes | 0 | 0 | 6 | 6 |
| `lib/prelude/map.chiral:93-155` | yes | 0 | 0 | 12 | 12 |
| `lib/prelude/string.chiral:80-88` | yes | 0 | 5 | 0 | 5 |
| `lib/typing/ty-cmp.chiral:18-40` | no | 0 | 15 | 6 | 21 |
| `lib/text/matcher.chiral:162-241` | no | 0 | 25 | 12 | 37 |
| `tools/test/samples/e151_string_stdlib.prog:31-71` | no | 0 | 8 | 12 | 20 |
| | | 3 | 56 | 48 | 107 |

So 107 uses in 7 files, 87 of them in the 6 files under `lib`; 45 are `eq`, 31
`lt` and 31 `gt`. `Ord`'s `eq` stands at 26 value positions under `lib` and 28
with the sample. The 11 binder-scope `eq` uses
(`lib/prelude/alist.chiral:17-38`, `prog/scriba/scriba-test-b1.prog:19-27`) and
the `lt` and `gt` binders of `lib/typing/totality.chiral:147-287` and
`prog/prapanca/contract/golden.chiral:46-50` belong to no constructor. No string
literal spells `eq`, `lt`, `gt`, `less`, `equal` or `greater`, and no symbol
`less`, `equal` or `greater` occurs. No `.sh` file under `tools` holds an `Ord`
constructor form or a needle over one (`grep`).

Three facts past the note's count, which step 2d carries:

- **The blob.** The resolved compiler blob (`chirality_blob_file lib:prog
  prog/compiler.prog`, 904,072 bytes) holds four of the six `lib` files,
  `prelude/ord`, `list`, `map` and `string`, with 29 of the uses, and `Ord`'s
  `eq` at 2 value positions (`ord.chiral:18`, `string.chiral:80`).
  `ty-cmp.chiral` is imported by no file in `lib`, `prog` or `tools`.
  `matcher.chiral` is imported by `prog/prose-lint.prog` and
  `tools/test/samples/e173_matcher.prog`, which phase 19's `tools/test/matcher.sh`
  builds. The note's "6 compiler files" are the six under `lib`, each owing the
  build rule, and its 26 value positions are `lib`'s. (c)'s elimination stands
  on regularity, its first ground.
- **Two files no gate compiles.** `ty-cmp.chiral` and the `e151` sample appear
  in no `tools/test/*.sh` (`grep`). Each passes `bin/chirality check` today.
- **The comments.** Sixteen comment lines in seven files name a verdict, where
  the note names `list.chiral:115-166` and `set.chiral:35`:
  `lib/prelude/list.chiral:114`, `:115`, `:148`, `:155`, `:158`, `:159`, `:166`;
  `lib/prelude/set.chiral:35`; `lib/prelude/map.chiral:97`;
  `lib/typing/row-infer.chiral:97`, `:99`; `lib/typing/ty-cmp.chiral:19`;
  `tools/test/samples/e151_string_stdlib.prog:12`;
  `tools/test/samples/e156_dedup_adj.prog:9`, `:14`, `:39`.

**The refusal's reach.** The declarations in the tree named for any of the
twenty-one are `Ord`'s constructor `eq` and the six `I64` externs
(`lib/prelude/prelude.chiral:67-72`), which steps 2d and 2b rename. No porttype,
data type, def or declare holds one, and no program embedded in a `.sh` file
declares one (`grep`). `docs/examples/E96-bitwise-ops.md:144-147` declares four
in prose that nothing compiles.

**A missed use is loud.** Probes on the tracked binary, `bin/chirality check`
on scratch files: over a data type spelled `less`, `equal`, `greater`, a case
arm naming `eq` is refused *"load: branch names a non-constructor"* in either
pattern form, and a value `lt` *"load: unknown name lt"*. From step 3 a missed
value `eq` is the compare, refused bare `jg-bits-unapplied`. A missed use in a
file the build or a gate compiles fails there, and step 2d's checks by hand
cover the two that none compiles.

### Step 2d: `Ord`'s verdicts renamed
- **Target:** `lib/prelude/ord.chiral:14-20`; `lib/prelude/list.chiral:114-182`;
  `lib/prelude/map.chiral:93-155`; `lib/prelude/string.chiral:80-88`;
  `lib/typing/ty-cmp.chiral:18-40`; `lib/text/matcher.chiral:162-241`;
  `tools/test/samples/e151_string_stdlib.prog:12-71`; the comment lines above in
  `lib/prelude/set.chiral`, `lib/typing/row-infer.chiral` and
  `tools/test/samples/e156_dedup_adj.prog`.
- **Change:** `(data Ord () (less) (equal) (greater))`, and each of the 107
  uses, declaration, value or pattern, `lt` to `less`, `eq` to `equal`, `gt` to
  `greater`. Each of the sixteen comment lines takes the new word: `(eq)` to
  `(equal)`, `(lt)` to `(less)`, `lt/eq/gt` to `less/equal/greater`, `non-eq`
  to `non-equal`, `on eq` to `on equal`. Binders named `eq`, `lt` or `gt` keep
  their names. A use the measurement counted and no rename reaches is a finding
  against the step.
- **Order:** before step 3, so A1's `eq` reaches the compare in a fixture that
  imports `prelude/ord`; before step 3b, which would refuse `Ord`'s `eq` at
  `grp-add` and stop the compiler's own load. It reads nothing from steps 2a to
  2c and can build before them.
- **Rows:** none in phase 47. The suite is the gate, every phase reading as
  before, phase 19 among them. By hand once, on the new binary, as step 1
  checks the `e170` fixture: `bin/chirality check` on `lib/typing/ty-cmp.chiral`
  and on `tools/test/samples/e151_string_stdlib.prog`; and the scan re-run,
  reading no `Ord` use spelled `lt`, `eq` or `gt` and none of the sixteen
  comment lines unchanged.
- **Build:** the cycle, `C1 == C2`. No string spells a constructor, so the
  tracked binary compiles the renamed blob, with no binary-first order; promote.
- **Size:** M, about 100 lines in 10 files, none adding behaviour.

### Step 3b: a declaration naming a `Bits` operation is refused at load
- **Target:** `lib/module/loader.chiral`: `load-def` (`:389`), `load-declare`
  (`:417`), `load-atom` (`:502`), `load-data` (`:582`) and `grp-add` (`:601`),
  and one new def beside them; `lib/typing/diag.chiral`, `Judg` and
  `dg-judg-msg`; `tools/test/arity.sh:548-549` and `:571-572`.
- **Change:** a new `decl-bits-op?` answers true for a name `bits-op-class`
  (step 3) holds. Each of the five sites tests it first, before its redeclare
  test or its type's inference, and refuses
  `(ld-err (r-judged <subject> (jg-decl-bits-op)))`, printed
  `(str-cat "declaration names a Bits operation: " n)`. The subject is
  `subj-atom` at `load-atom`; `subj-def` at `load-def` and `load-declare`, the
  subject their present refusals carry (`jg-def-ty-nontype`,
  `jg-declare-ty-nontype`); `subj-data` at `load-data` and `grp-add`; and at
  `grp-add`, for a data type whose name passes, `subj-ctor` for the first of its
  constructors the table holds. An indexed porttype reaches `load-data` with no
  constructor (`lib/surface/parse.chiral:704`). `load-finish` installs no name.
  The name alone decides, as at step 3a. A local binder stays admitted:
  `resolve` reads it first and it shadows inside its own form
  (`lib/surface/surface.chiral:119-120`), as `eq` does at
  `lib/prelude/alist.chiral:17`. The five kinds share one check and one
  message, so they share one arm, and the subject's tag names the kind
  (`dg-subject-tag`, `lib/typing/diag.chiral:179-194`). Step 3a's arm stands
  as audited: the tree already words a refusal per declaration family,
  `jg-extern-nontype` beside `jg-def-ty-nontype` and `jg-declare-ty-nontype`
  (`:463-466`). Step 3a's clause reads `bits-op-class` directly, so ML and MN
  convict disjoint sets. `jg-decl-bits-op` joins the `Bits` arms' line;
  `arity.sh:548-549` moves to 44 and `:571-572` to 45. No container gains a
  `(why Reason)` (`tools/test/diag.sh:286-288`).
- **Order:** after step 3, whose table it reads; after step 2d, so no compiler
  declaration names a `Bits` operation; after step 3a, so 3a's `arity.sh`
  numbers stand.
- **Rows:** R17 to R21, A7. **Mutant:** MN.
- **Build:** the cycle, `C1 == C2`. After steps 2b and 2d the compiler blob
  declares none of the twenty-one (measured above).
- **Size:** S, about 20 loader lines and 2 in `diag.chiral`.

| # | refused | where | reason, as printed | owner |
|---|---|---|---|---|
| R17 | `(porttype rotl)` and `(porttype rotl (n I64))`, a porttype atom and an indexed porttype | `load-atom`; `load-data` | `jg-decl-bits-op`, "declaration names a Bits operation: rotl" | E245, step 3b |
| R18 | `(data sub () (s0))`, a data type | `grp-add` | the same, naming `sub` | E245, step 3b |
| R19 | `(data V () (lt) (eq) (gt))`, a constructor, `Ord`'s old shape | `grp-add` | the same, naming `eq` | E245, step 3b |
| R20 | `(def band (-> I64 I64) (lam (x) x))`, probe p4's def | `load-def` | the same, naming `band` | E245, step 3b |
| R21 | `(declare rotr (-> I64 I64))` with `(def rotr (lam (x) x))` | `load-declare` | the same, naming `rotr` | E245, step 3b |

| # | accepted |
|---|---|
| A7 | one def binding `add` by `lam`, `eq` by `let` and `rotl` as a case field binder, each named for a `Bits` operation and each used in its own form |

| # | the edit | aimed row | the red set the gate pins |
|---|---|---|---|
| MN | `decl-bits-op?` answers false | R19 | R17 to R21 |

**Re-audit.** A SPEC-level `pipeline-audit` of step 3 with A1's fixture, steps
2d and 3b with R17 to R21, A7 and MN, and step 4's `arity.sh` numbers, before
step 3 builds. Steps 1, 2, 2a to 2c and 3a stand PASS. Then `--mark audited`.

**Owed outside this file.**
- `docs/decisions/decision-ord-verdict-names.md`: §3's "6 compiler files" and
  §2's (c) row, "26 value positions in 4 compiler files", count files under
  `lib`, two of them outside the resolved blob, where `Ord`'s `eq` stands at 2
  value positions; §4's comment list names 7 of the 16 lines. The same words
  sit in `records/author-calls.md:739`.
- `K66` decision 6 (`docs/arcs/parts/crypto-primitives-K66.md:239`): a ⚑
  citing the note, `eq` kept and `Ord`'s verdicts renamed, beside the ⚑ §8
  owes it for the six suffixed externs.
- `E247`: nothing. §8's "rows at `eq`, whichever way F5 is ruled" is
  discharged, since its lowering of `eq` stands.
- `E248`'s E245 row: step 3 waits on step 2d and this re-audit, and `E248` on
  step 3's build.
- A doc audit of the built-element prose quoting `(data Ord () (lt) (eq) (gt))`:
  `docs/examples/E27-dict-set-to-maps.md:100`,
  `docs/examples/E151-ord-dedup.md:89`, `:236`,
  `docs/examples/E173-total-matcher.md:259`,
  `docs/elements/specs/E27-dict-set-to-maps-SPEC.md:78`,
  `docs/elements/specs/E151-ord-dedup-SPEC.md:76`, `:178`,
  `docs/elements/specs/E173-total-matcher-SPEC.md:68`.

**Prior art.** FD-136 (`records/findings.md:4453`) pins the spelling, Rust's
`Less`, `Equal` and `Greater` (RUSTCMP:423, :426, :429). The refusal's
precedent is in-tree, the loader's taken-name refusals
(`lib/module/loader.chiral:494-505`, `:474-475`). No row pins how a published
language treats a top-level declaration named for a built-in operator
(`grep -n shadow records/findings.md` finds none); that research belongs to
`:740`'s reconcile.

## 10. SPEC re-audit, 2026-10-14: steps 2d, 3 with A1, 3b, and step 4's pins

`pipeline-audit` at SPEC level, read at `82301d09`, from
`python3 tools/pack/pack.py E245 --audit spec` and the live files it names. The
scope is §9's. Steps 1, 2, 2a to 2c and 3a stand PASS and were read only where
2d or 3b moves their ground. No `lib/` was mutated and no build ran. Probes ran
as `bin/chirality check` on scratch files outside the tree.

**Verdict, per step.** Step 2d: PASS. Step 3 with A1: PASS. Step 3b: PASS after
one fix to §4. Step 4: PASS, its pins measured. Step 5 waits on
`surface-syntax/SY6` as written. No FLAG blocks, so `--mark audited` is right
for the file.

**2d under the build rule.** The resolved compiler blob, 904,072 bytes at
`82301d09`, holds `prelude/ord`, `list`, `map` and `string`, and none of `set`,
`row-infer`, `ty-cmp` or `matcher`. No string literal spells a verdict, and the
compiler reads its own constructors as tags in declaration order, which the
rename keeps. So the tracked binary compiles the renamed blob, its `C1`
computes what the old compiler computes, and `C1 == C2` holds with no
binary-first order. §9's scan, re-run at this commit, prints its recorded output
unchanged: 107 uses in 7 files, `eq` 45, `lt` 31, `gt` 31, 29 in the blob. The
script sits in a session's scratch directory outside the tree, so §9's table is
the record a reader re-derives. The probe re-ran on the tracked binary over
`(data Ord () (less) (equal) (greater))`. A case arm `((eq) 2)` and an arm
`(eq 2)` are each refused *"load: branch names a non-constructor"*, and so is a
missed `(gt)` beside a default arm. A value `lt` is *"load: unknown name lt"*,
and a value `(eq)` before step 3 is *"load: unknown name eq"*. A `lam` binder
`eq` and a `let` binder `lt` load. `lib/typing/ty-cmp.chiral` and
`tools/test/samples/e151_string_stdlib.prog` each pass `bin/chirality check`
today. Phase 44 resolves the `e151` sample into a blob and reads it as text
(`tools/test/user-refusal.sh:62`) and compiles it nowhere, so §9's claim that no
gate compiles it holds.

**The sixteen comment lines.** No script under `tools/` names `set.chiral`,
`list.chiral`, `map.chiral`, `row-infer.chiral`, `ty-cmp.chiral` or either
sample, and none holds `(eq)`, `(lt)`, `(gt)`, `lt/eq/gt`, `non-eq` or `on eq`
(`grep`). `matcher.sh`'s needles (`tools/test/matcher.sh:313-435`) hold no
verdict, and `ord-then` and `i64-cmp`, the names two of them carry, keep their
spelling. Ledger-lint's check L counts `^\(data Ord \(\)` against its baseline
(`tools/ledger-lint/ledger-lint.py:789`), and the renamed declaration still
matches it once. No check-U quote attributes a verdict to a step-2d file. The
comments break no needle.

**The order.** `:214-215` reads 1, 2, 2a, 2b, 2c, 2d, 3, 3a, 3b, 4, 5, and every
order clause in the file agrees: 2d before 3 and 3b (`:963-966`), step 3's names
after 2d (`:338`), 3a after 3 and 2c (`:732-733`), 3b after 3, 2d and 3a
(`:1005-1007`), step 4's pins after 3b's (`:365`). 2d may build before 2a, which
is another order under the same constraints.

**The refusal sites.** `resolve`'s lists grow at five adders and nowhere else
(`lib/surface/parse.chiral:454-465`). Globals grow at `handle-def4` and
`handle-declare` (`:574`, `:621`), each of which calls `load-def` or
`load-declare` before its step returns. Atoms grow at `handle-porttype` (`:697`)
after `load-atom`. Data names grow at an indexed porttype (`:708`) after
`load-data`, and at `senv-add-datanames` (`:1442`,
`lib/module/load-batch.chiral:108`). Constructors grow at `add-all-ctors`
(`parse.chiral:1460`, `load-batch.chiral:122`). Both data paths then pass
`load-data-group`, whose first act is `grp-add`
(`lib/module/loader.chiral:621-623`), and a refusal there stops the load before
the linear pass reads a def. Prims grow at `handle-extern` (`parse.chiral:676`)
after `load-extern`, step 3a's site. `load-finish` and the `target`, `profile`,
`module` and `end-module` heads return the `SEnv` they were given (`:598`,
`:847`, `:983-986`, `:1219`, `:1253`), and `import` returns its state
(`:1303`). `load-items` reaches `load-data` with constructors, but nothing calls
it or `load-unit` (`grep`) and it builds no `SEnv`. A data type's parameters and
an indexed porttype's indices enter the field context through `build-params`
(`parse.chiral:479`), as binders, admitted as A7's are. The five sites cover
every path. An s-expression scan of the 504 `.chiral`, `.port` and `.prog` files
under `lib`, `prog` and `tools`, and a pattern scan of every `.sh` under
`tools`, find no declaration named for any of the twenty-one past the seven §9
names, so no gate fixture and no embedded program loses its load at 3b.

**R17 to R21, A7, MN.** Each refusal row loads today and is refused by 3b alone,
at its own site: R17 at `load-atom` and at `load-data`, R18 at `grp-add` on the
data name `sub`, R19 at `grp-add` on the constructor `eq`, the first of `V`'s the
table holds, R20 at `load-def`, R21 at `load-declare`. Under MN each loads and
compiles, its needle absent, so each is red. A7's binders resolve at
`ctx-find` before any list (`lib/surface/surface.chiral:119-120`), and an
applied binder is a `c-var`, which step 3's head walk does not read, so A7 is
green under every mutant and goes red only if a refusal reaches binders. No
other row declares a `Bits` name, so MN's red set is R17 to R21 exactly. ML
drops 3a's clause, which reads `bits-op-class` directly, and 3b's sites never
see an extern, so ML's set stays R16 and the two are disjoint. The needles are
disjoint too: "extern names a Bits operation" and "declaration names a Bits
operation: " share no substring that either row reads. `dg-judg-msg` binds the
subject's name before its case (`lib/typing/diag.chiral:431-433`), so 3b's
`str-cat` has its `n`.

**MD1, fixed.** MD1 leaves the six names 2b freed out of `bits-op-class`, the
table 3a and 3b both read. `(extern bxor …)` then passes 3a and loads, so R16 is
red, and `(def band …)` passes 3b and loads, so R20 is red. §4's MD1 set gains
R16 from step 3a and R20 from step 3b, each pinned on the step that adds its
row. No other mutant reads the table at a declaration.

**Step 4's pins.** Measured at `82301d09`: `tools/test/arity.sh:548-549` read 38
and `:571-572` read 39, on both lines of each. Step 2 adds one arm, step 3
three, 3a one, 3b one and step 4 one, so the pins read 39 and 40, 42 and 43, 43
and 44, 44 and 45, 45 and 46, as the steps say (⚑ *2026-10-15, §11: step 4 adds `jg-bits-width-arg` beside `jg-bits-conv`, so its pins read 46 and 47*). M7's needle (`:567`) is
`lib/typing/diag.chiral:113`, and every new arm goes on the line after
`(jg-pure-crossing)` (`:111`), so the needle keeps its one match.

**Citations.** C1 to C12 sit at `:154-165`. Every line the tree cites in this
file still lands: `:18-27`, `:25-27`, `:26`, `:57`, `:79`, `:154-165`, `:156`,
`:161`, `:162`, `:163`, `:223-264`, `:252-261`, `:266`, `:293`, `:370`,
`:388-407`, `:437`, `:450-451`, `:507-519`, `:531-535`, `:733-735`, `:818-830`.
The fixes below edit lines in place, and this section is appended. The loader,
parser, diag and `arity.sh` lines §9 and step 3 cite carry what they are cited
for.

**FIXES.** §1: the rename's evidence in phase 47 is A1, which reads `eq` as the
compare beside `prelude/ord`; the line now says so. Step 2: phase 50 is
registered (`7c3b9a76`, E248), so the phase-47 line goes after phase 46's
`:401` and before phase 50's `:402`. §4: the baseline now reads the committed
phases 45 and 50 and the uncommitted 46 (`tools/test/run-tests.sh:400-402`), and
MD1's set gains R16 and R20.

**Not blocking.** `records/author-calls.md:740`, open, asks whether a
declaration may shadow any other prim. Either answer leaves 3b standing: a rule
over every prim contains the `Bits` set, and a `Bits`-only rule is 3b.

**Owed outside this file, as of `82301d09`.** `82301d09` discharged §9's count
words in the note and in `records/author-calls.md:739`, and `E248`'s E245 row;
`K66` decision 6 carries both ⚑ (`K66.md:239`). Still owed:
- `docs/decisions/decision-ord-verdict-names.md:162-163`: its comment list names
  `list.chiral:115-166` and `set.chiral:35`, where §9 measures sixteen lines in
  seven files.
- The doc audit §9 lists, of the built-element prose quoting `Ord`'s old shape.
- `X8`'s revisit for `rotli` and `rotri` (§8).

**Prior art.** FD-135 (`records/findings.md:4431`) and FD-136 (`:4453`) pin the
names. The refusal's precedent is in-tree, the loader's taken-name refusals.
How a published language treats a top-level declaration named for a built-in
operator is unpinned: `grep -in shadow records/findings.md` finds ten lines and
none on the question. It is owed to `:740`'s reconcile and blocks nothing here,
since `:739` ruled the refusal for the `Bits` set.

**Next step.** `python3 tools/pack/pack.py E245 --mark audited`. Step 5 holds no
named target and cannot build until `SY6` mints; when it does, a `revisit` of
step 5 against `SY6`'s SPEC names the targets and a SPEC-level audit of that
step follows before it builds. Steps 1 to 4 can build in `:214-215`'s order.

## 11. Revisit against `E250`'s SPEC audit F1, 2026-10-15: a conversion's non-literal target refused by name

**Trigger.** `docs/elements/specs/E250-byte-order-at-every-load-SPEC.md` §5, F1,
settled at that SPEC's audit (§6, marked audited 2026-10-14). Step 4 took *"an
integer literal target `t`"* (`:353-358`) and named no refusal for any other
target, and the refusal set (`:169-187`) held no row for it; R6 refuses a
non-literal width at the type former alone. The owner column names `E245` for
every conversion row, so the refusal is `E245`'s, and an `E245` built with it
unnamed would ship a contract `E250` relabels later.
**Verdict: AMEND.** Step 4's shape stands: the conversion clause, the direction
clauses, the views' width and the stored name read as audited. It gains one
helper, one reason, one row, one mutant, and its `arity.sh` pins move by one.
Steps 1 to 3b and 5 are untouched.

**Measured, 2026-10-15, at `4daef47e`.** `tools/test/arity.sh:548-549` read 38
on both lines and `:571-572` read 39 on both, as §10 measured at `82301d09`.
`Judg` holds 38 arms (`lib/typing/diag.chiral:99-113`). Step 2 adds one arm,
step 3 three, 3a one, 3b one, and step 4 two, `jg-bits-conv` and
`jg-bits-width-arg`, so the pins read 39 and 40, 42 and 43, 43 and 44, 44 and
45, then 46 and 47. Both new arms go on the line after `(jg-pure-crossing)`
(`:111`), so M7's needle at `:113` keeps its one match.

**The helper.** `(data WdR () (wd-ok (w I64)) (wd-err (why Reason)))` beside
`EscR` (`lib/typing/kernel.chiral:419`), the kernel's form for a result that is
a value or a refusal. `bits-lit-width (-> Term WdR)` reads its term as a bare
`(t-lit-i w)`, never through `unann-lit` (§12): any other term answers
`(wd-err (r-judged (subj-none) (jg-bits-width-arg)))`; `(t-lit-i w)` answers
`(wd-ok w)` when `bits-admitted? w` holds and `jg-bits-width` otherwise. The
`Bits` rule's conversion clause calls it on the first operand before it infers
the second, so a non-literal target is refused whatever the operand. It is the
one reader of a literal width argument in the rule; `E250`'s load calls it for
its first operand (`E250` SPEC step 1). `dg-judg-msg` prints
`((jg-bits-width-arg) "a Bits width argument is an integer literal")`.

| # | refused | where | reason, as printed | owner |
|---|---|---|---|---|
| R22 | `(def f (-> I64 (Bits 64) (Bits 64)) (lam (n x) (zext n x)))`, a conversion's target a parameter; `(zext (the I64 64) x)` at `x : (Bits 64)`, an annotated literal target (§12) | the `Bits` rule, `bits-lit-width` | `jg-bits-width-arg`, "a Bits width argument is an integer literal" | E245, step 4 |

| # | the edit | aimed row | the red set the gate pins |
|---|---|---|---|
| MT | `bits-lit-width` reads a non-literal as width 64 | R22 | R22 |

Under MT, R22 reaches the direction clause at `s = t = 64` and is refused
`jg-bits-conv`, so its needle is absent. No other row of phase 47 applies a
conversion to a non-literal target, and R11's targets are literals, so MT's set
is R22 alone. Every other set holds: MW leaves the non-literal clause in place,
MC drops clauses that run after it, and no other mutant reads the helper or a
conversion at a non-literal. MT is the edit `E250`'s M-LIT makes, pinned here at
the conversion and there at the load.

**Prior art.** The rule is the tree's own: a width is a literal from the
admitted set (C2), and R6 already refuses any other width at the type former.
§2's precedents, Jasmin's sized words (FD-49, `records/findings.md:1030`) and
Cryptol's `[n]` (FD-76, `:3045`), bear on one operation set across widths and
are not read here for how a width is written. No published fork is chosen. `grep -n -i "non-literal\|literal width\|width argument"
records/findings.md` finds no row on the question; none is owed.

**Citations.** Every line edited sits where it stood, and this section is
appended. C1 to C12 at `:154-165` and every line the tree cites here
(`:18-27`, `:25-27`, `:26`, `:36-40`, `:57`, `:79`, `:156`, `:161`, `:162`,
`:163`, `:164`, `:185`, `:214-215`, `:223-264`, `:252-261`, `:266`,
`:267-273`, `:293`, `:353-358`, `:365`, `:370`, `:388-407`, `:420`, `:437`,
`:450-451`, `:507-519`, `:531-535`, `:546-547`, `:611-738`, `:708-719`,
`:721`, `:733-735`, `:818-830`, `:870-1060`, `:977-996`, `:1156-1159`) land on
their lines. `:353-358` and `:365` carry the corrected step 4, its ⚑ at `:365`
and `:368`, and §10's pin line at `:1159` carries a ⚑. §1 (`:23`), §4 (`:409`,
`:443`) and §5 (`:491`) were extended in place.

**Re-audit.** A SPEC-level `pipeline-audit` bounded to step 4 as amended and
this section's R22, MT and pin sequence, before step 4 builds.

**Owed outside this file.** `E250` SPEC: step 1's wait on this revisit
(`:155-158`) clears once the re-audit passes, and §5's owed line (`:392-401`)
is discharged, its parenthesis reading this file's `:365` and `:1156-1159` at
45 and 46, which now read 46 and 47; its §5 link to C3's 22 (`:402-404`) is
written here at `:491`.

**Next step.** The bounded re-audit above. Steps 1 to 3b can build in
`:214-215`'s order meanwhile; step 4 builds after it.

## 12. SPEC re-audit, 2026-10-15: step 4 as amended and §11

`pipeline-audit` at SPEC level, read at `6154c7bc`, from
`python3 tools/pack/pack.py E245 --audit spec` and the live files it names. The
scope is §11's: step 4 as amended (`:351-368`), `WdR` and `bits-lit-width`,
`jg-bits-width-arg` and its `dg-judg-msg` arm, R22, MT, the pin sequence and
§5's `E250` link (`:491`). Steps 1 to 3b were read only where the helper
reaches them. No `lib/` was mutated and no build ran. Probes ran as
`bin/chirality check` on the tracked binary, on scratch files outside the tree.

**Verdict.** Step 4: PASS after three fixes. No FLAG blocks, so `audited`
stands.

**The literal test.** `unann-lit` (`lib/typing/kernel.chiral:1440-1441`)
answers `(some k)` for `(t-lit-i k)` and for any `t-ann` around one, and `none`
otherwise. A negative literal lexes as one (`lib/surface/sexp.chiral:173`;
probe, `(def a I64 -1)` loads), so `(zext -1 x)` reads `-1`, fails
`bits-admitted?` and is refused `jg-bits-width`, the right reason. A `let`-bound
or global literal is a `t-var` or a `t-global`, refused `jg-bits-width-arg`, as
R6 refuses `(Bits n)` with `n` bound. The annotated literal is the defect. The
target is dropped from the stored spine (C5) and never inferred or checked, so
through `unann-lit` the annotation's type is read by nothing:
`(zext (the Str 64) y)` would load once 32 is admitted, and `E250`'s
`(load-le (the Str 64) bs off)` would load at 64. The probe shows that
annotation is refused only where it is checked: `(def b I64 (the Str 64))` is
*"load: type mismatch"*, and `(the I64 64)` loads. R6 reads the type former's
width as a bare `c-lit-i` (`:279-280`), so `(Bits (the I64 64))` is refused,
and K66 decision 6 types the conversions *"to a literal width"*
(`docs/arcs/parts/crypto-primitives-K66.md:239`). One literal, one reading.
**Fixed:** `bits-lit-width` reads a bare `(t-lit-i w)`, never through
`unann-lit` (`:354`, `:1227-1230`). R22 gains the annotated instance,
`(zext (the I64 64) x)` (`:1239`). Step 3's count keeps `unann-lit` (`:333`):
the count stays in the spine and is checked against `I64` at `seat-none`, so
its annotation is checked there.

**The container.** `WdR`'s `(wd-err (why Reason))` is a ninth `(why Reason)`
container in the kernel and loader. `tools/test/diag.sh:285-288` counts them
with `grep -c` and pins eight, so step 4 as written turns phase 13 red, and §2's
gates row read that no step adds one (`:64`). `WdR` is the kernel's form for a
value or a refusal, and its caller re-wraps the payload, `((wd-err m) (tc-err
m))`, so it joins E157's re-wrap closure (`kernel.chiral:406-410`). No `lib`
sum carries a bare `Judg` payload, so there is no other form to take.
**Fixed:** step 4 names `tools/test/diag.sh:285-288`, eight to nine, and the
kernel comment, six to seven (`:352`); §2's row now says step 4 adds the one
container (`:64`); the size names the three gate lines (`:368`).

**The order.** The target passes `bits-lit-width` before the operand's `infer`,
so the target's reason wins whatever the operand. R11 reads as before:
`(zext 64 x)`, `(sext 64 x)` and `(trunc 64 x)` pass the helper at 64, infer
`x` at 64 and are refused `jg-bits-conv` by the direction clauses;
`(trunc 16 x)` is refused `jg-bits-width` inside the helper, before the
operand. Under MW, 16 passes the helper, `trunc` at `t < s` passes the
direction clause, and R11 goes red as §4 pins. The views' clause and the stored
name are untouched. The rebuilt spine drops the target, and a resolved head
reads its widths from its name, so an elaborated body never reaches the helper
again.

**The red sets.** MT reads a non-literal as 64. R22's two instances then reach
the direction clause at `s = t = 64` and are refused `jg-bits-conv`, whose
message holds no substring of R22's needle, so R22 is red. No other row writes
a conversion, R11's targets are bare literals, and A1 holds none, so MT's set
is R22. **Added:** MA, the bare-literal clause's mutant.

| # | the edit | aimed row | the red set the gate pins |
|---|---|---|---|
| MA | `bits-lit-width` reads its term through `unann-lit` | R22 | R22, at `(zext (the I64 64) x)` |

Under MA the annotated instance reads 64 and is refused `jg-bits-conv`; the
parameter instance is still refused by name, so MA and MT are told apart by
which instance moves. The other mutants: MB edits the type former alone and
R22's signature is `(Bits 64)`; MO, MS and MR read a shift or rotate count; MP
a second `Bits` operand, which a conversion has none of; MI bare names; MD1 the
six freed names; MD2 a first operand's width, past which R22 is refused; MC the
direction clauses, which run after the helper; ME the stored body, which R22
never reaches; ML and MN declarations. Each leaves R22 green, and each set §4
and §9 pin holds.

**The pins.** At `6154c7bc`: `tools/test/arity.sh:548-549` read 38 on both
lines and `:571-572` read 39 on both, M7's needle at `:567` is the text of
`lib/typing/diag.chiral:113`, and `Judg` holds 38 arms (`:99-113`, the
declaration at `:99`, its arms on `:100-113`; fixed from `:101-113` at
`:1219`). Plus one, three, one, one and two reads 39 and 40, 42 and 43, 43 and
44, 44 and 45, 46 and 47, as `:286`, `:340`, `:731`, `:1003` and `:365` say.
`dg-judg-msg`'s arms run from `:436`, beside `(jg-pure-crossing)`'s at `:470`;
the new message shares no needle another row reads.

**`E250`'s reuse.** `E250` step 1's load sits in the same `Bits` rule and calls
the helper on its first operand (`E250` SPEC `:190-192`); its wait at
`:152-158` clears with this pass. Its §2 cell names `unann-lit` as the literal
reader (`E250` SPEC `:58`), which is now the bare literal; `M-LIT` (`:342`) is
MT's edit and stands.

**Citations.** C1 to C12 at `:154-165` and their live lines open on what they
claim (`syntax.chiral:34`, `surface.chiral:66`, `kernel.chiral:33`, `:384`,
`:569`, `:987`, `compile-front.chiral:88-100`, `:131`, `:149`, `:159-160`,
`totality-check.chiral:91`, `closconv-driver.chiral:92`,
`specialize-singleton.chiral:90`, `sexp.chiral:74-78`, `prelude.chiral:18`,
`loader.chiral:464-491`, `compile-back.chiral:140-141`), as do `kernel.chiral:419`,
`:1440-1441`, `diag.chiral:111`, `:113`, and `E250` SPEC `:152-158`, `:392-401`
and `:402-404`. The fixes edit lines in place; the file still holds 1281 lines
above this section, so every citation §11 lists lands.

**Owed outside this file.** `E250` SPEC `:58`: `unann-lit` read as the
helper's literal test; it is the bare `(t-lit-i w)`, an annotated width refused
`jg-bits-width-arg`. `E250`'s own row at the load may add the annotated
instance; MA convicts it there too.

**Prior art.** No new source. The rule is the tree's: R6's bare literal at the
type former and K66 decision 6's literal width. `grep -n -i "annotated
literal\|literal width\|width argument" records/findings.md` finds two lines,
GHC's zero-width coercion arguments (`:176`) and a UI column width (`:491`),
neither on how a width is written; none is owed.

**Next step.** Step 4 builds after step 3b, in `:214-215`'s order.
