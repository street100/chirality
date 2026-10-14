---
element: E245
slug: spelled-width-family-bits-n
title: "**The spelled-width family: (Bits n) as one kernel type former over an admitted literal width, 64 built**"
design: arcs/parts/crypto-primitives-K66.md
status: draft
updated: 2026-10-14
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
  width outside the admitted set, a mixed width, an `I64` where `Bits` is
  expected and the reverse, an open, impure or out-of-range shift or rotate
  count, and an operation applied to fewer operands than it takes are each
  refused at load by a named reason. Phase 47 shows every refusal and every
  acceptance, and each of its mutants is red there.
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
  `docs/arcs/parts/crypto-primitives-K71.md:348`); the hex and binary literal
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
| the term sum | a type former *"in the kernel's term and value sums"* (`docs/arcs/parts/crypto-primitives-K66.md:193`) | `Term` is declared in `lib/surface/syntax.chiral:18-34`, imported by the kernel (`lib/typing/kernel.chiral:19`); `Value` is the kernel's (`:24-33`). The surface's own sum `Core` is a third (`lib/surface/surface.chiral:50-66`), and closure conversion matches it exhaustively (`lib/lowering/upper/closconv.chiral:79`, `:158`, `:244`) | constrains: `t-bits` in `syntax.chiral`, `c-bits` in `surface.chiral`, `v-bits` in the kernel, and an arm at every exhaustive match: `eval-term` (`kernel.chiral:681-699`), `conv-struct` (`:717-744`), `quote-val` (`:771-784`), `infer` (`:828-846`), `sc-at` (`:1228-1246`), `core->term` (`lib/module/loader.chiral:32-50`), `term->core` (`lib/lowering/upper/closconv-driver.chiral:42-57`), `pp-free-names` and `pp-term` (`lib/surface/pretty.chiral:116-134`, `:306`), and closconv's three. A missing arm is refused at build, "non-exhaustive case" (probe p5). `ub-at` (`kernel.chiral:1203-1215`), `term->ntalty` (`lib/lowering/compile-front.chiral:100`) and the totality check (`lib/typing/totality-check.chiral:103`) end in a default arm and need none |
| the type form | `(Bits n)` admitted *"beside :452"* (`K66.md:273-274`) | `(Bits 64)` parses as an application of the symbol `Bits` (`lib/surface/parse.chiral:173-192`) and elaboration resolves its head as a name (`lib/surface/surface.chiral:183-196`): today *"load: unknown name Bits"* (probe p1). `base-senv` lists atoms, which elaborate to `c-primty` (`:118-132`), and an atom takes no argument | constrains: `elab-app` reads the head `Bits` with one integer literal argument as `c-bits`, and any other argument is refused by a named message. A width is a literal by construction, so a def generic over width has no spelling, which is decision 11 |
| the admitted set | *"an admitted set, 64 the one built"* (`K66.md:185`) | nothing holds one | agrees: one def, `bits-widths`, in the kernel; `t-bits` at a width outside it is refused at `infer` |
| the operation names | each operation declared once in a new `lib/prelude/bits.chiral` (`K66.md:274-275`) | six of decision 6's names are bound: `bxor`, `band`, `bor`, `shl`, `shr` and `sar` are `I64` externs (`lib/prelude/prelude.chiral:67-72`), and an extern redeclared is refused, *"load: extern redeclared: bxor"* (probe p3). An `extern` binds one type (`lib/surface/parse.chiral:659-680`), passes `E204`'s honesty check against the crossing registry (`lib/module/loader.chiral:463-482`) and `compile-front`'s extern table, where `E247` refuses one naming `Bits 32` (`docs/arcs/parts/crypto-primitives-K71.md:347`) | constrains: the operations are a kernel table and no extern; their fifteen unbound names enter `base-senv`'s prims (`lib/surface/parse.chiral:452`), and no `bits.chiral` is written. The six bound names are shared: an application of one dispatches on its first operand's type (step 3). A global of the same name still shadows a prim, since `resolve` reads globals first (`lib/surface/surface.chiral:118-132`; probe p4 exits 7) |
| the carrier | the kernel's typing rule *"having read the operand width, hands the application to the seam as a prim whose name carries the width"* (`docs/arcs/parts/crypto-primitives-K71.md:236-240`), and *"the kernel already reads the width to type the application"* (`:282-283`) | the judgment returns a type and a usage and no term: `(tc-ok (ty Value) (use (List Qty)))`, `(ck-ok (use (List Qty)))` (`lib/typing/kernel.chiral:411-412`). The loader stores the body it elaborated from `Core` and checks it unchanged (`lib/module/loader.chiral:389-402`, `:432-441`), and `compile-front` lowers that stored body (`lib/lowering/compile-front.chiral:145-151`) | constrains, at a cost neither design priced: the judgment returns the elaborated term, so the resolved name the check computes is the name the loader stores (step 1). Settled by principle below, FLAG F1 |
| a bare extern | a value of its declared type (`K66.md:236`, `kernel.chiral:839`) | holds: `(ap bxor 6 3)` loads, and the def is skipped at lowering, *"extern does not lower: prim stays upper"* (probe p2) | agrees: a bare Bits-only name is refused `jg-bits-unapplied`; a bare shared name stays the `I64` value and reaches no `Bits` operand (refusal R13) |
| the pure seat | the count checked at `seat-none` refuses a crossing (`K66.md:236`) | an erased argument `(bget (read 0 8) 0)` in a `=>` body is refused *"effectful application at a pure seat (use => not ->)"* (probe p6, `kernel.chiral:572`, `:901`) | agrees: the count is checked by `check` at `seat-none` (`:569`) |
| the closed clause | `ub-at` over the elaborated count (`K66.md:236`) | `ub-at b depth t` is true when `t` mentions an index in `[depth, depth + b)` (`kernel.chiral:1206`); a top-level def's body is checked in the empty context (`loader.chiral:399`), so every context binder is the def's own | agrees: `(ub-at (ctx-len c) 0 k)` true is an open count |
| an unlowered def | load rows observe acceptance with no lowering built | a def that does not lower and that `compile-main` does not reach is skipped and the compile succeeds (probe p8 exits 5); an unused extern whose type does not lower is skipped too (probe p9 exits 5), since the peel drops it with a record (`compile-front.chiral:349-351`) | agrees: every acceptance row compiles a fixture whose `Bits` defs `compile-main` does not call |
| the compiler's closure | none of it uses `Bits` | `grep -rn Bits lib` matches no source line before this element (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:57`). The compiler blob is 904,072 bytes, and the tracked `bin/chirality-bin`, 1,544,568 bytes, compiles it to itself byte for byte in 0.845, 0.861 and 0.882 s, peak resident 428,220 kB sampled from `VmHWM` | constrains: every step's fixpoint is `C1 == C2`, since no step touches emission (`docs/definitions/working-discipline.md:35-41`); step 1 is measured against these figures |
| the gates over these files | none | `tools/test/arity.sh:548` pins `Judg` at 38 arms and its M7 at 39 (`:571`); its needle at `:567` is `lib/typing/diag.chiral:113`'s text. `tools/test/diag.sh:286-288` pins eight `(why Reason)` containers in the kernel and loader. `tools/test/mutant.sh:282`, `:287` and `tools/test/linear-mint.sh:491`, `:500` replace a needle with a `ck-ok` of today's arity. `tools/test/membrane.sh:233`, `:239`, `:248` and `:260` edit kernel lines by exact text | constrains: the new `Judg` arms go on a line of their own after `(jg-pure-crossing)` (`diag.chiral:111`); each step moves `arity.sh`'s two pins by the arms it adds; no step adds a `(why Reason)` container; step 1 gives the four replacement strings the new field; no new line repeats a `membrane.sh` needle |

**Probes.** p1 `(def f (-> (Bits 64) (Bits 64)) …)`. p2 `bxor` passed as a
value. p3 a second `(extern bxor …)`. p4 a `(def band …)` after the prelude,
called. p5 a `case` on `Bool` with one arm. p6 `(g (bget (read 0 8) 0) 5)`
with `g`'s first binder at quantity 0. p7 `(rotl 1 2)`, *"unknown name rotl"*.
p8 an uncalled def applying `bxor` as a value. p9 an unused
`(extern gq (-> (type 0) I64))`. p10 `(band (case b …) 255)` on `I64`, exit 44,
the form the shared dispatch leaves on today's path.

### Why the judgment returns the term

Three ways put the resolved name in the stored body, and only one keeps a
single derivation of the width.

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

The tree ruled this fork once. `records/author-calls.md:85`, decision 3,
ruled 2026-09-10: *"RETYPE THE PRODUCER"*, after FD-25 found that the pure
second walk *"has exactly one surveyed occupant and its two walks are published
as disagreeing"* (the same row). Ways 2 and 3 are second walks, so way 1 is
taken. Its cost is the judgment's result types and every site that builds or
matches them, 50 in the kernel and 9 outside it (step 1), against `K71`'s
reading that the kernel half *"saves nothing"* (`K71.md:282-283`). `K71`'s call
stands on the ruling, since Shape C would move the width's derivation below the
kernel, and its sentence is owed a fix (FLAG F1).

The elaborated term rides as `(Maybe Term)`, `none` when the term elaborates to
itself. No compiler def holds a `Bits` application, so every node of the
compiler's own blob answers `none`, the loader stores the term it stores today,
and the self-build allocates no rebuilt term.

### The shared names

`bxor`, `band`, `bor`, `shl`, `shr` and `sar` name both an `I64` extern and a
`Bits` operation. An application whose head is one of them, with at least two
operands, reads its first operand's type. The rule is exact on the `I64` side
only where `check` against `I64` equals `infer` then `subtype`, which
`check-body` does for every form except `lam`, `let`, a constructor, a type
application and `case` (`kernel.chiral:958-977`, `subsume` at `:980-989`). So:

- first operand of a `subsume` form: `infer` it once. `v-bits w` takes the
  `Bits` rule. Any other type continues `infer-app2`'s path with that one
  inference (`:896-911`), giving the type, usage and mismatch `Reason` the
  `check` would give, so every `I64` verdict is unchanged and no operand is
  checked twice;
- first operand of another form: today's path unchanged. A `Bits`-typed `let`,
  `case` or constructor there is refused *"type mismatch"*; `(the (Bits 64) …)`
  is a `subsume` form and passes. Row L1 pins the limit (FLAG F3).

Checking such an operand twice instead, once to classify and once on the `I64`
path, doubles the cost at each level of a nested chain, which the compiler's
own encoders hold.

### The carrier, E245's side

Each row is a point `E247`'s SPEC meets or cites.

| # | the point | where E245 builds it |
|---|---|---|
| C1 | **The type.** `(t-bits (w I64))`, appended to `Term` after `t-refine` (`lib/surface/syntax.chiral:34`); `(c-bits (w I64))` appended to `Core` (`lib/surface/surface.chiral:66`); `(v-bits (w I64))` appended to `Value` (`lib/typing/kernel.chiral:33`). `w` is the decimal width and is admitted in every type that loads. `E247`'s `term->ntalty` arm reads `(t-bits w)` (`lib/lowering/compile-front.chiral:88-100`) | step 2 |
| C2 | **The admitted set.** `(def bits-widths (List I64) (cons 64 nil))` in `lib/typing/kernel.chiral`, its one statement. Width 32 becomes admissible when `E247`'s build edits that line to `(cons 32 (cons 64 nil))`, inside `E247`'s BUILD RULE cycle and after E245's step 4; no other E245 line changes for 32. `E247`'s `BitsW` constructors and this list agree, and `E247`'s gate holds the row that fails when they differ | step 2 |
| C3 | **The resolved names.** For each `w` in `bits-widths`: `"<op> <w>"` for `op` in `bxor band bor bnot add sub eq ltu leu lts les shl shr sar rotl rotr`; `"bits->i64 64"` and `"i64->bits 64"` when 64 is admitted; for each admitted pair `s < t`, `"zext <s> <t>"` and `"sext <s> <t>"`, and `"trunc <t> <s>"`. Source width first, then target, so a conversion names both and a third width needs no new spelling. One space between fields, decimal widths. One generator, `bits-resolved`, produces the list from `bits-widths`; at 64 alone it holds 18 names and no conversion | steps 3, 4 |
| C4 | **Their types**, every binder at quantity ω and seat pure: `bxor band bor add sub` `(-> (Bits w) (Bits w) (Bits w))`; `bnot` `(-> (Bits w) (Bits w))`; `eq ltu leu lts les` `(-> (Bits w) (Bits w) Bool)`; `shl shr sar rotl rotr` `(-> (Bits w) I64 (Bits w))`; `bits->i64 64` `(-> (Bits 64) I64)`; `i64->bits 64` `(-> I64 (Bits 64))`; `zext s t`, `sext s t`, `trunc s t` `(-> (Bits s) (Bits t))`. `Bool` is the prelude's (`lib/prelude/prelude.chiral:18`). `E247`'s generated TAL table gives each name in C3 a signature over these, and its gate holds the row that every C3 name has one | step 3 |
| C5 | **The stored form.** The body under `sig-global-body` (`kernel.chiral:384`) holds each `Bits` application as a saturated spine `(t-app … (t-app (t-prim "<name>") a1) … an)`, `n` the arity C4 gives. A conversion's literal width argument is gone, so `(zext 64 x)` stores one operand. `term->ncore` makes the head `nc-prim "<name>"` (`compile-front.chiral:149`), and no erased position is dropped, since `emap-get` finds no entry for a resolved name (`:131`, `:159-160`). A name with a space has no source spelling (`lib/surface/sexp.chiral:74-78`) | steps 1, 3 |
| C6 | **Unchanged names.** An application of a shared name to `I64` operands, and a bare shared name, reach the seam under the bare name as today. Every bare name that reaches the seam is an `I64` extern | step 3 |
| C7 | **The count.** The second operand of a resolved shift or rotate is an `I64` term mentioning no binder of its def and checked at the pure seat. A literal count is in `[0, w)`. A closed non-literal count takes any `I64` value, negative and at or past `w` included, and its meaning is K66 decision 5's (`docs/arcs/parts/crypto-primitives-K66.md:238`), which `E247`'s decisions 7 and 9 lower (`K71.md:350`, `:352`) | step 3 |
| C8 | **The views and the narrowing entry.** `bits->i64` and `i64->bits` are admitted at 64 alone and refused `jg-bits-conv` at any other width, so a word reaches a narrower width only through `trunc`, the entry `E247`'s R1 assumes (`K71.md:347`) | step 4 |
| C9 | **An extern naming `Bits`.** Load admits an extern whose type names an admitted `(Bits w)`: `load-extern` requires a universe and passes the type to `E204`'s honesty check and `E159`'s linear-result rule (`lib/module/loader.chiral:464-491`), none of which reads a `Bits` type, and `t-bits` infers `Type 0`. An extern naming an unadmitted width is refused at load, `jg-bits-width`, so `Bits 32` in an extern is refused at load until C2's edit. After it, `E247` refuses that extern where its signature lowers (`lib/lowering/compile-back.chiral:140-141`, `K71.md:347`), a lowering rule in the refusal table below, owned and gated by `E247`. At 64 no refusal applies | steps 2, 3 |
| C10 | **A view of a literal.** `(i64->bits <lit>)` stores as `(t-app (t-prim "i64->bits 64") (t-lit-i v))`, the form `E247`'s decision 12 lowers to a typed constant (`K71.md:355`) | step 3 |
| C11 | **The run rows.** K66's run rows (`K66.md:286-292`) are `E247`'s gate's at width 64, beside its rows at 32 (`K71.md:433-447`). Three of K66's mutants are red only there: conv ignoring the width (a mixed-width row at 32), `rotl` and `rotr` swapped (offset 1), and `i64->bits` read as sign extension below 64. One more is E245's and red only there: the elaboration dropped, so a body stores its bare names (any run row) | §4 |
| C12 | **The fixpoint premise.** No compiler def holds a `Bits` application or type, so no compiler def's stored body changes, which `E247`'s decision 20 rests on (`K71.md:363`) | steps 1 to 4 |

### The refusal set

| # | refused | where | reason, as printed | owner |
|---|---|---|---|---|
| R1 | a `(Bits 64)` value where `I64` is expected | `subsume` (`kernel.chiral:987`) | `type mismatch` | E245 |
| R2 | an `I64` where `(Bits 64)` is expected | `subsume` | `type mismatch` | E245 |
| R3 | `(bxor i b)`, `i : I64`, `b : (Bits 64)` | the `I64` path, `b` against `I64` | `type mismatch` | E245 |
| R4 | `(bxor b i)`, the operands reversed | the `Bits` rule, `i` against `(Bits 64)` | `type mismatch` | E245 |
| R5 | `(Bits 3)`, `(Bits 128)`, `(Bits 0)`, `(Bits 16)` | `infer`'s `t-bits` arm | `jg-bits-width`, "Bits width outside the admitted set" | E245 |
| R6 | `(Bits n)` with `n` bound, `(Bits)` and `(Bits 64 64)` | `elab-app` | "(Bits w) takes one integer literal width" | E245 |
| R7 | a count mentioning a binder of its def, `(rotl x k)` with `k` a parameter | the `Bits` rule | `jg-bits-open-count`, "shift or rotate count mentions a bound variable" | E245 |
| R8 | a literal count of 64 or of −1 | the `Bits` rule | `jg-bits-count-range`, "literal shift or rotate count outside [0, width)" | E245 |
| R9 | a closed count applying a crossing, `(bget (read 0 8) 0)`, in a `=>` body | the count checked at `seat-none` | `effectful application at a pure seat (use => not ->)` (`lib/typing/diag.chiral:470`) | E245 |
| R10 | `rotl` as a value; `(rotl x)` | `infer-prim`, both | `jg-bits-unapplied`, "a Bits operation applied to fewer operands than it takes" | E245 |
| R11 | `(zext 64 x)` and `(sext 64 x)` at `x : (Bits 64)`; `(trunc 16 x)` | the `Bits` rule | `jg-bits-conv`, "no Bits conversion between these widths"; `jg-bits-width` for 16 | E245 |
| R12 | `(bits->i64 i)` at `i : I64` | the `Bits` rule | `type mismatch` | E245 |
| R13 | `(shl b)`, a shared name partly applied to `(Bits 64)` | the `I64` path | `type mismatch` | E245 |
| L1 | a `case` of type `(Bits 64)` as the first operand of `bxor` | the `I64` path (the shared-name limit) | `type mismatch` | E245, FLAG F3 |
| X1 | an extern whose type names `Bits 32`, once 32 is admitted | `nprims->table` (`lib/lowering/compile-back.chiral:140-141`) | `E247`'s named reason | `E247`, a lowering rule (C9) |

### Prior art

Pinned and already read by the design: Cryptol's `[n]` with its rotates
(HXCRYPTOL:337, :268, FD-76 at `records/findings.md:3045`) and Jasmin's sized
words by size alone (JASMINCCS:1320, :3858, FD-49 at `:1030`), which the
design reads as one operation set across widths (`K66.md:218-222`). Whether a
published language shares an operation's name between a sized word and an
unbounded integer, F2's question, is unpinned. For the
carrier the authority is in-tree: FD-25 and `records/author-calls.md:85`. How a
checker records a type-directed operator resolution, an elaborated output term
or a side table keyed by node, is unpinned: queries over `records/findings.md`
for `operator resolution` (0), `typeck` (1, unrelated), `side table` (1,
unrelated) and `elaborat` (6, none on resolution) found no row. It is owed
research (§5); the step rests on the ruling and cites no outside system.

- **Constraints carried into §3:** step 1 retypes the judgment before any
  `Bits` arm lands; `t-bits`, `c-bits` and `v-bits` in three files with an arm
  at each exhaustive match; the operations as a kernel table with their names in
  `base-senv`; the shared names' dispatch exact on the `I64` side; the gates'
  pins and needles moved with each step.
- **Refusals:** none. The live code admits Shape B and `E247`'s carrier, at the
  cost step 1 states.

## 3. Change plan (ordered, commit-sized)

Every step edits `lib/typing/kernel.chiral` or a file in the compiler's
closure, so each owes the build rule
(`docs/definitions/working-discipline.md:15-72`): build-new from the blob, the
suite, promote, a non-empty check before every `cmp`, `(ulimit -s unlimited; …)`
on every build, and a stop at `C4`. No step touches emission and the
compiler's own blob holds no `Bits` site, so each expects `C1 == C2`
(`:35-41`); a differing `C2` is a finding against the step, reported with the
sizes and the first differing char. Each step's gate rows land in its commit.

### Step 1: the judgment returns the elaborated term
- **Target:** `lib/typing/kernel.chiral`: `TcR` and `CkR` (`:411-412`), `UR`
  (`:415`), `CaseSt` (`:417`), and every function building or matching them,
  the lines naming them, 33 with `tc-ok`, 17 with `ck-ok`, 5 with `u-ok`, 3
  with `cr-ok` and 5 with `cst`;
  `lib/module/loader.chiral:394`, `:401`, `:422`, `:440`, `:480`, `:525`,
  `:536`; `lib/surface/parse.chiral:809`; `lib/typing/kernel-core.chiral:59`.
  The replacement strings at `tools/test/mutant.sh:282`, `:287` and
  `tools/test/linear-mint.sh:491`, `:500`.
- **Change:** `(tc-ok ty use el)` and `(ck-ok use el)`, `el : (Maybe Term)`,
  `none` when the term elaborates to itself. A node is rebuilt only where a
  child answers `(some t)`: an application in `infer-app2` (`:896-911`), `let`
  in `infer-let3` and `check-let3`, `the`, `lam` in `check-body` (`:958-963`),
  `case` through `case-branches` (each arm's `el` threaded in `CaseSt`) and
  `case-with-default`, and a constructor's arguments through
  `check-con-args`. A type position answers `none`: `infer-pi`, `check-tcon`,
  `check-refine` and an annotation's type. `strip-binder` and `close-binder`
  keep their usage role and answer `none`. `load-def` stores the elaborated
  body in place of `bodyt` through `sig-set-global-body`
  (`lib/module/loader.chiral:90`), and `load-finish` the same. No container
  gains a `(why Reason)` (`tools/test/diag.sh:286-288`). The four gate
  replacements gain the field, `(ck-ok (drop-last u) none)` and its sibling,
  so each mutant still builds and is convicted.
- **Build:** the cycle above, `C1 == C2`. The self-build of the 904,072-byte
  blob is timed three times and its `VmHWM` sampled, against 0.845 to 0.882 s
  and 428,220 kB (§2); a rise past 10% in either stops the step as a finding.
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
  `lib/surface/pretty.chiral` beside `:128` and `:306`.
- **Change:** C1 and C2. `elab-app` reads head `Bits` with one `c-lit-i w`
  argument as `(c-bits w)` and refuses every other shape with R6's message.
  `(t-bits w)` evaluates to `(v-bits w)`; two `v-bits` convert iff their widths
  are `=i`; quote inverts eval; `infer` answers `(v-type 0)` when
  `bits-admitted? w` and `jg-bits-width` otherwise; `sc-at` and `term->core`
  carry it; the printer writes `(Bits w)`, which re-elaborates to the same
  term. `jg-bits-width` goes on a new line after `(jg-pure-crossing)`
  (`lib/typing/diag.chiral:111`). `tools/test/arity.sh:548` moves 38 to 39 and
  `:571` 39 to 40. Phase 47 lands: `tools/test/bits.sh`, `prog/gate-bits.chiral`
  and the fixtures under `tools/test/samples/e245/`, and the line
  `run_phase 47 "the Bits n family typed at the width (E245)"   bits.sh` after
  `tools/test/run-tests.sh:401`, which this run does not write. 47 is the first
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
  - **The spine hook.** `infer-app` reads the application's spine. A head
    `t-prim` naming a Bits-only operation takes the `Bits` rule when the spine
    holds its arity; a shorter spine takes today's path, where `infer-prim`
    refuses the bare head, the one site of `jg-bits-unapplied`; operands past
    the arity apply to the result through `infer-app2`. A head naming a shared
    operation takes the dispatch of §2's shared names. A head naming a resolved
    name takes the `Bits` rule at that name's width, so an elaborated body
    checks again to itself. Every other head takes today's path, unchanged.
  - **The `Bits` rule.** The width is the first operand's `v-bits w`, read by
    one `infer`, or 64 for `i64->bits`. A second `Bits` operand is checked at
    `(v-bits w)`. A shift or rotate count `k` is refused `jg-bits-open-count`
    when `(ub-at (ctx-len c) 0 k)` holds (R7), `jg-bits-count-range` when
    `unann-lit k` (`kernel.chiral:1440-1441`) gives a value outside `[0, w)`
    (R8), and is checked against `I64` at `seat-none` (`:569`), its usage
    scaled in at ω (R9). The answer is C4's result type and the spine rebuilt
    under `"<op> <w>"` as `el`.
  - **The names.** `base-senv`'s prims list gains the fifteen Bits-only names
    (`lib/surface/parse.chiral:452`). `jg-bits-unapplied`,
    `jg-bits-open-count` and `jg-bits-count-range` join `jg-bits-width`'s line;
    `tools/test/arity.sh:548` moves to 42 and `:571` to 43.
- **Rows:** R3, R4, R7 to R10, R12, R13, L1, A1 to A6. **Mutants:** MO,
  MS, MR, MP, MI, MD1, MD2.
- **Build:** the cycle, `C1 == C2`.
- **Size:** L, about 130 kernel lines, 6 in `diag.chiral`, 2 in
  `parse.chiral`, and the gate's next 250.

### Step 4: the conversions and the views' width
- **Target:** `lib/typing/kernel.chiral`, the `Bits` rule and `bits-resolved`;
  `lib/typing/diag.chiral`.
- **Change:** `(zext t x)`, `(sext t x)` and `(trunc t x)` take an integer
  literal target `t` and a `Bits` operand at `s`. `t` outside the set is
  refused `jg-bits-width`; `zext` and `sext` with `t <= s`, and `trunc` with
  `t >= s`, are refused `jg-bits-conv`. The answer is `(v-bits t)` and the spine
  rebuilt as `(t-app (t-prim "<op> <s> <t>") x)`, the literal dropped (C5).
  `bits-resolved` generates the conversion names over admitted pairs, none at
  64 alone, so every conversion is refused until C2's edit, decision 6's *"at
  one width every instance is refused or the identity"* (`K66.md:239`). The
  views refuse a width other than 64 `jg-bits-conv` (C8). `jg-bits-conv` joins
  the line; `arity.sh:548` moves to 43 and `:571` to 44.
- **Rows:** R11. **Mutant:** MC.
- **Build:** the cycle, `C1 == C2`.
- **Size:** S, about 30 kernel lines.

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

**Rows.** R1 to R13 and L1 refuse as §2's table prints. Acceptance rows each
compile with exit 0, their `Bits` defs uncalled:

| # | accepted |
|---|---|
| A0 | `(def id64 (-> (Bits 64) (Bits 64)) (lam (x) x))` |
| A1 | one def per operation at `(Bits 64)`: the sixteen of C3 with literal counts 0, 1 and 63, `i64->bits` of a literal and of a parameter, `bits->i64` |
| A2 | `(rotl x (rho-off 1 2))`, the fixture importing `crypto/keccak-p` (`lib/crypto/keccak-p.chiral:31`): a closed pure count |
| A3 | closed non-literal counts `(- 0 1)` and `(+ 32 32)` |
| A4 | a run row: `compile-main` returns `(+ (bxor 6 3) (+ (band 12 10) (shl 1 2)))`, 17, on `I64`, so the shared names keep their `I64` path through the dispatch |
| A5 | a `Bits` value through `let` from a global `(def K (Bits 64) (i64->bits 7))`, through a `case` on a record of two `(Bits 64)` fields, through a `lam` passed to a def of type `(-> (-> (Bits 64) (Bits 64)) (Bits 64) (Bits 64))`, and as a constructor argument |
| A6 | `(extern bx (-> (Bits 64) (Bits 64)))` loads, unused (C9) |

**Mutants**, each a one-edit compiler:

| # | the edit | convicting row |
|---|---|---|
| MW | `bits-admitted?` answers true | R5 |
| MB | `elab-app` reads `Bits` with any argument as width 64 | R6 |
| MO | the closed clause dropped | R7 |
| MS | the count checked at the ambient seat in place of `seat-none` | R9 |
| MR | the literal-range clause dropped | R8 |
| MP | a `Bits` rule's second operand checked at `I64` | R4, A1 |
| MI | `infer-prim` types a bare Bits-only name from `bits-resolved` at 64 | R10 |
| MD1 | the shared dispatch off, every shared name on its `I64` path | A1 |
| MD2 | the shared dispatch always takes the `Bits` rule | A4 |
| MC | the conversion direction clauses dropped | R11 |

Four mutants need a lowering or a second width and are `E247`'s (C11).

- **Baseline:** no `tools/test/bits.sh`; the last registered phase is 45 and
  46 is uncommitted (`tools/test/run-tests.sh:400-401`).
- **Expected:** after step 2 phase 47 prints R1, R2, R5, R6 and A0 `ok` with MW
  and MB red; after step 4 every row `ok` and every mutant red at its set.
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
    (FLAG F1).
- **Needed and unrostered:**

  | need | why | where it would sit |
  |---|---|---|
  | how published checkers record a type-directed operator resolution, an elaborated output term as here or a side table keyed by node, and whether they share an operator's name between a sized word and an unbounded integer | §2's prior art; step 1 rests on `records/author-calls.md:85` and F2 on no outside system | `research`, an `FD` row |
  | an author-call row for the shared names | the tree's first name serving two type families (FLAG F2) | `records/author-calls.md`, a new row at the end |
  | `K71` decision 2 read against C3's two-width conversion names | `K71.md:345` spells one width (FLAG F4) | `E247`'s SPEC, or a `revisit` of `K71` |

- **Follow-on:** `E247`, whose build follows step 4; `E205` steps 2 to 5 and
  `E248`, through `E247`.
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
- **F2.** *Six operations share their names with `I64` externs
  (`lib/prelude/prelude.chiral:67-72`), and their application dispatches on the
  first operand's type. No name in the tree serves two type families today; the
  `I64` compares carry a suffix (`:64-66`). Whether published languages share
  such a name is unpinned (§5). The alternative is six distinct names, which
  changes decision 6's spelling. For the author's veto.*
- **F3.** *Under F2, a shared operation whose first operand is a `let`, `case`
  or constructor of `Bits` type is refused "type mismatch" until annotated (L1),
  the price of leaving every `I64` verdict exact without checking an operand
  twice.*
- **F4.** *A conversion's resolved name carries both widths, `"zext 32 64"`,
  where `K71` decision 2 spells one (`K71.md:345`). One width names a
  conversion only while two widths are admitted; with `K51`'s 8 it would not.*

**Next step.** `pipeline-audit` at SPEC level on this file, then `E247`'s SPEC,
which cites §2's carrier rows C1 to C12.
