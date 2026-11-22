---
element: E82
slug: alloc-region-named-scope-reset
title: "**`alloc-region`: a named scope reset at its boundary**"
design: arcs/parts/memory-discipline-M2.md
status: audited
updated: 2026-11-22
---

# E82 SPEC: **`alloc-region`: a named scope reset at its boundary**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/memory-discipline-M2.md` made the design decisions and an audit gated
> them before this element minted (§9, PASS). An implementation run follows THIS file.
>
> This SPEC first stopped on one row: `Pool`, which design §4 put in the word row, is an arena
> cell (§2). The `revisit` that row triggered is design §10, verdict AMEND: `Pool` copies as
> the byte cell it is, the classifier reads every porttype by the lowering's own carrier,
> an index argument is erased, and `scope` takes its block at quantity 1. The plan below
> carries all four. The build cannot start before step 0's preconditions hold. ⚑ *`E383` deletes the lowering's two carrier sets; the classifier reads its own reset table instead, design §11, 2026-11-22.*

## 1. Deliverable

- **After this runs:** a program that imports `memory/scope` and writes
  `(scope A (lam (u) body))` compiles, and at the block's exit the arena cursor returns to
  where it stood at entry, with every byte the block allocated zeroed, except what the result
  type carries out. A word result crosses in a register. A first-order result, a pool among
  them, crosses by a generated double copy with a window and a forward. Every other result type, a block held in
  a variable, an unsaturated `scope`, and a declaration of `scope` at another type are refused
  at compile, each by name. `prog/prose-lint.prog` runs its default scope with one scope per
  path, and the compiler runs `front-load`, `front-round` and `back-program-x` each in a scope
  and still reproduces itself. Every program that holds no `scope` emits the same bytes as
  before.
- **Chosen shape:** Shape B, a block fenced by its result type with a generated copy (design
  §4 `:162-194`, the call at §5 `:225-229`), with the classifier refusing constructorless
  carriers (§9.4) and reading each porttype by its carrier (§10.3; ⚑ *by `scope-gen`'s reset table, design §11*), the block at quantity 1
  (§10.2), the walk shared with `E258` (§9.3), the forward of §7 and FD-146, the zero
  invariant of question 5, `scope`'s fixed type as a row of `enforcement/N70`'s table (§8.2,
  §8.4), and the native gate of `records/author-calls.md:546`.
- **Non-goals:** a per-object free (design §5, the open question after the table). Selecting a
  discipline per runtime or per phase, `memory-discipline/M5`. Backends other than x64,
  `memory-discipline/M7` (question 9). `alo-drop` and `mem-region`, `memory-discipline/M3` and
  `M6` (question 10). A checkpoint inside a seal, `memory-discipline/M8` (question 12). Threads
  and a continuation resumed after a reset, `E26` and `concurrency/CC1` (question 15). The type
  table itself, which is `enforcement/N70`'s: this element adds rows to it and owes no loader
  check of its own (question 25). A deep survivor past the native stack, question 18's limit.

## 2. What the code forces

Read at `a3a95f25`, every `lib/` and `prog/` file through `git show HEAD:`. The promoted
compiler is `bin/chirality-bin`, sha256 `ee5f9269…`, 1,659,256 B, the compiler design §9 probed.
`E258`'s code is not in the tree. Its SPEC, `docs/elements/specs/E258-sandboxed-seal-SPEC.md`,
was read, and so was its build's draft of the pass at
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e258-impl/draft/lib/lowering/upper/seal-erase.chiral`
(the draft's `sle-sub`, `sle-redex`, `sle-rw` and `seal-erase` match the SPEC's §3 step 1).
`E259`'s SPEC was read; its code does not exist. `enforcement/N70` was read in the working
tree at `docs/arcs/parts/enforcement-N70.md`, in DESIGN audit, uncommitted edits included.
One probe ran, J1, below: one compile on the promoted binary and one run, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e82-spec/`.
The rows design §10 moved were read again at `2e3c2491`, with that revisit's probes A1, B1,
C1 to C3 and S1 to S5 on the same binary.

The SPEC audit read the tree again at `c599e1fe`, 2026-11-07. `E258` is built at `93399ac8`
(`records/memory-discipline.md` MD-11). Its committed `seal-erase.chiral` is byte-identical to
the draft read above, and `bin/chirality-bin` is its promotion, sha256 `de80e2ba…`,
1,675,640 B. Its import at `lib/lowering/compile-front.chiral:22` moves every later line of that
file down one, and the citations into it below are repointed to `c599e1fe`. `N70` and `E259`
are not built. The audit's probes ran on the committed `ee5f9269…` binary over
`git archive HEAD`, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e82-audit/`:
CY, BK1, BK2, RV and RU, cited at the rows they move.

### J1: compile-all's joins on `E256`'s rounds

`joins.prog` imports `lowering/compile-all` and `ports/process`, reads a blob on stdin, and
reads `heap-allocated` (`lib/ports/process.port:36`) before and after each of the joins
`compile-all` runs in one round (`lib/lowering/compile-all.chiral:34-39`, `:51`, `:67`). It
also sums an unfolded size model of the `Sig` that `front-load` returns, over its globals,
prims and datas, at 8 B of tag plus 8 B per field for a boxed constructor, nothing for a
nullary one, and 8 B plus the payload rounded to 8 for a `Str`. Input: `prog/compiler.prog`'s
blob, 955,878 B, from `git archive HEAD`. Run under `ulimit -s unlimited`, as
`bin/chirality:124` runs the compiler.

| join | allocated |
|---|---|
| reading the blob, before the first join | 9,841,992 B |
| `front-load` | **91,002,304 B** |
| the size walk | 0 B |
| `front-round` | **27,415,112 B** |
| `back-program-x` | **139,797,464 B** |
| `emit-elf-m` | **166,164,496 B** |
| the `Sig` front-load returns, unfolded model | 3,649,704 B of globals (1,696 of them), 28,056 of prims, 184,720 of datas: **3,862,480 B** |
| the round's ELF | 1,659,256 B, the promoted binary's length |
| peak | 477,516 KiB, 2.46 s. Design §9.5 read 477,568 KiB |

**The projection, on these figures.** `front-load`'s survivor is the `Sig`, which `ca-round`'s
retry reads (`compile-all.chiral:61`), so it stays below every later mark. `front-round`'s and
`back-program-x`'s survivors are the design's two measured joins, 3,289,872 B and 3,310,976 B
(design §2, the survivors table), taken at `6bdc4d38`, where those two results had the same
types. The largest phase is now the unscoped emit, so the heap peaks at
9.84 + 3.86 + 3.29 + 3.31 + 166.16 = **186.5 MB**, the scoped phases each peaking lower
(`back-program-x` at 9.84 + 3.86 + 3.29 + 139.80 + 3.31 = 160.1 MB, its first copy included).
J1's peak less its heap total of 434.2 MB leaves 54.8 MB of stack and image, so the scoped
self-compile projects at about **241 MB against 489 MB**. Design P5 read 224 MB on the earlier
shape, where emit allocated 155.2 MB. The `Sig` figure is a model and counts a shared subterm
at each reference, so it bounds the survivor from above. Step 2 measures the real figure.

### Targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| **`Pool` in the word row** | `Pool` crosses as a word, "a mapping's base (P4)" (design §4 `:171`) | `nb-pool-create` puts `base` and `size` in a 16-byte byte cell on the arena, `(ti-const 17 16)` and `(ti-bnew 18 17)`, "reg18 = [base\|size] cell" (`lib/lowering/tal/sys.chiral:1123-1124`), and `nb-pool-write` "Returns the pool cell (threaded)" (`:1140-1142`). `lib/lowering/compile-front.chiral:40` reads "`Pool n` is indexed (t-tcon, a cell carrier)". A `(Pool n)` created inside a block and passed out as a word points into the span the reset zeroes, so the next `pool-write` reads `base` as 0. P4 measured a pool created before the mark, which the window would leave in place under either arm | refused the word row; design §10 settles it: the mapping is a separate `memfd` mapping and only the 24 B cell is on the arena (§10.1, A1), so `Pool` takes the copy row as a byte cell |
| the porttypes beside `Pool` | `Fd` a word, `Backend` and "any other porttype" refused (design §4) | `term->ntalty` erases `porttype-word?`'s six, `Fd`, `Sock`, `LSock`, `Clock`, `Timer`, `Env`, to `nt-i64` and `porttype-str?`'s `Backend` to `nt-str` (`lib/lowering/compile-front.chiral:42-59`, `:91-96`); an indexed porttype loads as a constructorless linear data (`lib/surface/parse.chiral:785-794` at `c599e1fe`, `:803-812` at `2a1e7793`) | constrains, design §10.3 rule 1: the classifier reads the two sets; `Pool` is tested by name before the constructorless refusal; `Backend` and `Pool` copy as byte cells; a porttype with no carrier, `Pty` and `Secret`, is refused. ⚑ *Re-read against `E383`, which deletes both sets: the classifier reads `scope-gen`'s reset table, `Fd`, `Sock` and `LSock` as `word`, `Backend` and `Pool` as `cell`, each row resting on the routine that mints that porttype, and every porttype with no row refused, `Clock`, `Timer`, `Env`, `Pty` and `Secret` at `1eff9b30`, design §11, 2026-11-22* |
| the copy of a byte cell | `Str` and `Bytes` by `str-sub` and `bslice` (this SPEC's first draft) | `bslice` is typed at `Bytes` (`lib/prelude/prelude.chiral:98`), so a generated `def` at `(Pool n)` or `Backend` cannot apply it; `nb-bslice (b i j)` copies `[i, j)` into a fresh cell (`lib/lowering/tal/bytes.chiral:147-160`) | constrains, design §10.3 rule 2: one textless row `"scope dup"` at `lib nb-scope-dup` copies any of the four byte-cell carriers over its own length |
| an index argument | a `t-var` anywhere is an open type (this SPEC's first draft) | P4's `go` is over `(0 n I64)` (`tools/bench/neuron-loop.sh:49`); an argument at a parameter whose kind is a value type lowers to `nt-word` whatever fills it (`compile-front.chiral:110-119`, the flag from `kind-flags`, `:63-79`) | constrains, design §10.3 rule 3: an index argument is instantiated at `0` and is no part of the key or the growth test |
| the block's quantity | `(=> Unit A)` at `ω` (design §4) | P4's tick under that type reads `load: linear binder usage mismatch`; at `(1 b (=> Unit A))` it loads to the pass-off text (design §10.2, C1, C2) | constrains: `scope` is `(=> (0 A (type 0)) (1 b (=> Unit A)) A)`, and `N70`'s row text with it |
| the pass's seat, `lib/lowering/compile-front.chiral:511-518` | the arm sits in `E258`'s pass in `front-load`, after `specialize-singletons` (design §9.3) | `front-load` ends `((tot-proven) (fl-ok (seal-erase (specialize-singletons sig))))` (`:518`), `E258` as built at `93399ac8` (its SPEC §3 step 1, `:142-147`) | agrees |
| the walk's type | either the walk takes the `Sig` and returns the defs it owes, or a second pass classifies marked sites (§9.3 item 2) | `E258`'s `sle-rw` is `(-> Term Term)` and `seal-erase` `(-> Sig Sig)` (its SPEC `:137`, `:142`; built, `lib/lowering/upper/seal-erase.chiral:100`, `:148`). A second pass would be a second defaultless walk over the same 17 `Term` arms, which question 17 refused | constrains: the first option. `sle-rw` takes the `Sig` and returns `(Pair Term Owed)`, `Owed` holding the ground types the copy owes and the refusals met, and `seal-erase` returns `(sle-ok Sig)` or `(sle-err Str)`. `front-load`'s `:518` gains an arm, `(sle-err m)` to `(fl-err m)`. `E258`'s and `E259`'s arms stay as they are: `sle-redex` answers a `Term` and the arms thread `Owed` past it |
| the order of the match | children first, then the node, so an inner seal is placed before the outer substitution walks it (`E258` SPEC `:137-141`) | children first reaches the `(t-prim "scope")` leaf under `(t-app (t-prim "scope") A)` before the saturated node, and a refusal of every remaining `scope` (the row below) would fire on a literal site | constrains: the `t-app` arm tests the unrewritten node against the `scope` site first; on a hit it walks the block's body alone, then builds the site. An inner scope is still rewritten before the outer one's substitution, which is what the order exists for |
| a `scope` the arm does not match | refused at lowering, as `E258`'s variable block is | `N70` puts `scope` at `cross <wrap>` so H8 can admit it (`docs/arcs/parts/enforcement-N70.md` §5 row 7), and `erase` routes a crossing name to a call into its wrapper. A `scope` left in a body would lower as a call to the mark's wrapper, with a closure for an argument, and return a cursor typed `A` | constrains: the walk refuses every `(t-prim "scope")` it reaches outside a matched site, by name, through `Owed`. The gate's mutant MV turns that refusal off |
| the substitution | one binder, cutoff at `d` alone (§9.3 item 1) | the site becomes `(t-let qw mark (t-let qw body …))`, one binder removed and one `let` added above the body | constrains: `scp-sub` at cutoff `d` puts `(t-con "Unit" "unit" nil)` at `d` and leaves every other index, since the removed `u` and the added `m` cancel. Its other arms are `sle-sub`'s with no `d + 1` case |
| the classifier's input, `A` | `A`'s normal form under the `Sig` (§4) | the kernel's `normalize` is `(quote-val 0 (eval-term nil t))` (`lib/typing/kernel.chiral:896`), and a `t-global` evaluates stuck (`:720`), so a type alias stays a `t-global`. A data declaration's parameter `p` is index `(len params) - 1 - p` in its field types (`lib/surface/data.chiral:29-34`) | constrains: the classifier reads `normalize A`; a `t-global` is refused by the closed list; a field type is instantiated at ground arguments by `eval-term` over the arguments' values and `quote-val`, the kernel's own path |
| "an arrow at any depth" | refused (§4 table, third row) | `data-has-fn` reads only each field's head (`any-fn-field`, `lib/lowering/upper/specialize-singleton.chiral:50-58`), so `(List (-> I64 I64))` passes it | constrains: the classifier walks the closure of ground types reachable from `A` itself and refuses an arrow wherever it meets one. It does not reuse `data-has-fn` |
| the word row's enum | an enum with at least one constructor (§9.4) | `is-enum` answers `all-nullary`, true on an empty list (`lib/lowering/tal/erase.chiral:70`, `:74-75`) | agrees with §9.4. The classifier tests the constructor list itself |
| `Unit` in the substitution | the block's `u` becomes `unit` | a program's own `(data Unit () (unit (x I64)))` makes that a field-less cell a `case` reads past, `E258`'s F2 (its SPEC `:166`) | agrees: `scope`'s `N70` row names `Unit` in its text, so `N70`'s data pin reads `Unit`'s declaration (`enforcement-N70.md` §5 row 5) |
| the mark and the zero at the SSA | their own arms, so `fold-instr` and its neighbours refuse until they hold one (question 21) | an extern application lowers to one `i-prim` (`E259` SPEC `:55`); the shipping path runs `fold` alone (`lib/lowering/compile-back.chiral:243-247`), which folds an `i-prim` only over two constant sources (`lib/lowering/upper/optimize.chiral:82-93`, `:99`); `dead` drops an `i-prim` whose result is unused (`:166-170`) and reaches the shipping path through `specialize` (`E259` SPEC `:55`) | constrains: the front-introduced prims are `i-prim`s with no new SSA arm, and each one whose effect matters returns a value the next step reads: the zero returns the result it is handed and the forward store returns the copy. No pass can drop one without dropping a use. The CSE hazard question 21 names is the gate's mutant MC |
| H8 and the mark | `scope` keeps one `crossing-wraps` row and the mark lowers through that wrapper (question 8) | H8 reads a `ti-call` into a wrapper in the object program's own fns (`lib/lowering/compile-emit.chiral:205-211`, `:232-238`) and names the refused port by the first row whose wrapper matches (`:216-219`); a crossing whose wrapper issues no syscall exists, `heap-allocated` to the `fin` label `nb-heap-allocated` (`lib/lowering/tal/crossing-wraps.chiral:57`, `lib/lowering/x64/mach.chiral:565-579`); two keys at one wrapper is `poll` and `nb-poll` (`crossing-wraps.chiral:23-24`) | agrees, as `N70` §5 row 7 states: `scope` at `cross nb-scope-mark` with its text, then `"scope mark"`, textless, at the same wrapper |
| where the routines live | hand TAL in `lib/lowering/tal/sys.chiral` (design §6) | `emit-elf-m` links `native-lib ++ link-lib ++ obj` whole into every image (`compile-emit.chiral:349`), so a routine added to either list moves every program's bytes and every recorded census row. `E259` meets the same and links `buf-lib` after `obj` only when `obj` calls one of its names, with E204's check over `native-lib ++ buf-lib` (its SPEC `:54`, `:208`) | constrains: `scope-lib` in `lib/lowering/tal/bytes.chiral` beside `buf-lib`, linked by `E259`'s on-use walk and read by E204's check. So `E259` is built first, step 0 |
| the forward's store | a negated address in the cell's first word (§4) | `x-bln` loads `[p]` (`E259` SPEC `:57`), so `ti-blen` reads the first word; no committed instruction stores a word there. `E259`'s `ti-sput` at width `sw64` and index `-1` is that store (its SPEC `:57`, `bbuf-used`) | constrains: `ti-sput`'s index is a register (`(ti-sput (w SlotW) (ptr I64) (idx I64) (val I64))`, its SPEC `:159`), and `bbuf-used` loads `-1` by an `i-const` first (`:166-167`), so the forward store is `(ti-const k -1)` then `(ti-sput (sw64) p k v)`. Another reason `E259` is built first |
| the reset's primitives | two `Mach` primitives, a cursor read and a span zero (question 9) | `Mach` is one positional constructor, 37 fields at `HEAD` (`lib/lowering/mach/mach.chiral:26-62`), 39 after `E259` | constrains: fields `crd (-> I64 (List Asm))` and `zsp (-> I64 I64 (List Asm))` after `E259`'s two, every accessor pattern given the two names. One span zero serves the word reset and both zeros of the double copy only if it moves the cursor down and never up: `zsp lo hi` zeroes `[lo, hi)` and sets the cursor to `lo` when `lo` is below it. At the first zero of a copy the cursor is `t2` and `lo` is `m`, so it moves; at the last it is at most `t` and `lo` is `t`, so it stays |
| the `Alloc` hooks, `lib/memory/alloc.chiral:18-24` | `renter` and `rexit` go into both instances, and the data sequence's span zero moves `rexit`'s arity (question 6) | `renter (-> Mach I64 (List Asm))`, `rexit (-> Mach I64 (List Asm))`, both instances nil at two binders (`lib/memory/alloc-growing.chiral:22-23`, `lib/memory/alloc-fixed.chiral:21-22`), and both instances' existing hooks are bare global refs whose curried types match the field (`alloc-growing.chiral:14-17`) | constrains: `rexit` becomes `(-> Mach I64 I64 (List Asm))`; both instances read `mach-crd` and `mach-zsp`. The four overlays under `tools/test/samples/e255/` move their `rexit` lambda to three binders |
| the TAL arms, `lib/lowering/mach/emit-core.chiral` | two `TInstr` arms at the three sites `ti-bptr` holds (§6) | `cenv-step` (`:46-60`), `res-def-kill` (`:111-125`), `emit-instr` (`:146-172`); the only exhaustive `TInstr` matches in `lib/` (a grep of `ti-bptr`) | agrees: `(ti-rmark dst)` and `(ti-rexit lo hi)`, keys `"rmk"` and `"rxt"` |
| the clobber table | the row at `:1444` (§6) | `x64-clobbers` (`lib/lowering/x64/mach.chiral:1443-1464`) falls to `clb-rcx` for an unlisted key; `rep stosq` writes `rdi`, `rcx` and `rax` | constrains: `"rxt"` takes a list of indices 0 and 3; `"rmk"` writes `rax` alone and joins `clb-clean?`'s keys |
| the copy's names | one generated `def` per ground type (§4) | two co-blobbed modules cannot define one name (`tools/test/diag.sh:296-299`, E154), and `E259`'s audit found a `$` name reachable from source (its SPEC `:50`). An atom ends at whitespace (`lib/surface/sexp.chiral:72-78`) | constrains: each generated `def` is `"scope copy <key>"`, the key the normal form printed, so no source can declare or call one. `N70` §5 row 11 admits a textless row only when its name holds a space, for the same reason |
| the phase scopes, `lib/lowering/compile-all.chiral` | `front-load` at `:68`, `front-round` and `back-program-x` at `:36`, `:39`; `ca-round`'s arrow is the SPEC's (question 14) | `ca-round` is declared `=>` (`:33`); `compile-all` is `=>` (`:65`); `front-load` and `front-round` are `->` (`compile-front.chiral:511`, `:519`), so the scopes sit at the three call sites | agrees |
| bootstrapping those scopes | one build (§6) | the promoted compiler holds no `scope` pass, so it cannot compile a `compile-all` that calls `scope`: a literal block with no pass reads `extern does not lower: lambda stays upper` (design §9.1). `records/findings.md:107` is the tree's own two-generation precedent | constrains: two promotions. Step 1 builds the machinery with `compile-all` unscoped; step 2 adds the three sites and builds with step 1's compiler |
| `prog/prose-lint.prog` | one line at `do-path` (`:228`, question 2) | `do-path` is `(=> Str I64)` (`:228`), called from `do-paths` at `:242` in `(+ (do-path h) (do-paths t))` | agrees: the scope wraps that call, `A := I64` |
| the zero statement, `lib/lowering/x64/mach.chiral:649-655` | gains question 5's invariant | it reads that a policy handing back used bytes owes the zeros itself, and names Phase 56 | agrees. A comment edit in `lib/`, so it rides step 1's promotion |
| the phase number | numbered by `tools/test/run-tests.sh` (question 6) | 56 to 58 and `E258`'s 60 are registered at `c599e1fe` (`:402-405`). `E257` claims 59, `E259` 61 (their SPECs), `N70` 62 (`enforcement-N70.md:315`); a grep for `Phase 63` and `run_phase 63` over `docs/`, `records/`, `.planning/` and `tools/` returns nothing, re-run at the audit. The working file holds another lane's uncommitted Phase 46 line | constrains: Phase 63, `tools/test/scope.sh`, its line staged alone |
| the order | `E82`'s build waits on `N70` and on `E258` (§8.4, §9.3) | `E258` is built at `93399ac8`; `E259` is not, and `N70` has no SPEC | constrains: step 0 is a stop until `N70`, `E258` and `E259` are built |
| where `scope-gen` reads what it shares | `scope-gen` reads `porttype-word?`, `porttype-str?` and `kind-flags` as built (design §10.3 rule 1); `scope-arm` builds the site with `scp-sub` and answers `Owed` | the three live in `compile-front.chiral:33-79`, and `compile-front` imports `seal-erase` (`:22`), which imports `scope-gen`. The resolver dedups a repeated key and so ends the walk on a cycle (`lib/module/resolve.chiral:36-37`), which loads `scope-gen` before the file that defines the names it reads. Probe CY, two scratch modules importing each other, one calling the other's `def`: `load: unknown name fa`. `Owed` and `scp-sub` in `seal-erase` meet the same cycle from `scope-gen` | constrains: `porttype-word?`, `porttype-str?`, `kval-index?`, `kind-univ?` and `kind-flags` move unchanged into a leaf, `lib/lowering/carrier.chiral`, that `compile-front` and `scope-gen` import, so the classifier reads the lowering's own sets and the tree keeps one copy of each. `Owed` and `scp-sub` are declared in `scope-gen`, which `seal-erase` imports. ⚑ *`porttype-word?` and `porttype-str?` stay in `compile-front` for `E383` to delete; the leaf takes `kval-index?`, `kind-univ?` and `kind-flags` alone (`compile-front.chiral:71-80` at `1eff9b30`), and the classifier reads its own reset table, design §11, 2026-11-22* |

- **Constraints carried into §3:** the walk threads `Owed` and `seal-erase` returns a result,
  with `front-load`'s new arm; the `scope` site tested before its children; every unmatched
  `scope` refused; `scp-sub` at one cutoff; the classifier on `normalize`, on the kernel's
  instantiation, over the whole ground closure; porttypes by the lowering's carrier sets (⚑ *by `scope-gen`'s reset table, design §11*), with
  `Pool` named before the constructorless refusal; index arguments erased from the key; the
  block at quantity 1; prims with no SSA arm, each effect returning
  what the next step reads; `scope` and `"scope mark"` at one wrapper, in that order;
  `scope-lib` on `E259`'s on-use walk; one byte-cell copy routine; the forward through
  `ti-sput` at a register holding `-1`; the carrier sets in a leaf both modules import (⚑ *the kind functions alone, design §11*), and
  `Owed` and `scp-sub` in `scope-gen`; `crd` and
  `zsp`, the zero moving the cursor down only; `rexit` at three binders and the overlays with
  it; the `"rxt"` clobber list; generated names holding a space; two promotions; Phase 63
  staged alone; step 0 stops until `N70`, `E258` and `E259` are built.
- **Refusals: none.** This SPEC's first draft refused design §4's `Pool` row: a pool's value
  points at a 16-byte byte cell on the arena. The revisit, design §10, measured the mapping
  apart from the arena and took route (a): `Pool` copies as a byte cell, and P4's pool, made
  before the mark, is an older cell the window leaves, so P4 keeps 0 B a tick (§10.4). The same
  read fixed three more rows, in the targets above: the porttypes by carrier, the index
  argument, and the block's quantity. `PoolR` and `PoolReadR` hold a `(Pool n)` field, so the
  copy reaches them through the field's own `def`.

### Prior art

The design pins the shape: FD-145 §6's three routes and MLKit's reset and double copy
(`records/findings.md:4708`), FD-146's forward (`:4833`), FD-147's zero above the cursor
(`:4905`), and FD-151's intrinsic table for the fixed type (`:5026`). FD-145 also records that
no pinned source runs a real compiler on regions alone (`:4748`); step 2 is a bump-allocated
compiler resetting at three phase joins, which is neither a region system nor a collector.
The code raised three forks the design did not meet. **Two promotions for a compiler that uses
a primitive it introduces:** the tree's own precedent is `records/findings.md:107`; GHC's
stage-1 and stage-2 build and rustc's `cfg(bootstrap)` meet the same order and are not pinned.
**An effect kept alive by a threaded result instead of an IR arm:** GHC threads a `State#`
token through its primops for that purpose; not pinned. **Linking a runtime routine only when
the object names it:** `E259` found no pin either. Queried over `records/findings.md`:
`bootstrap`, `State#`, `on use`, `archive member`; the first returns `:107` and FD-145's MLKit
line, the rest nothing. Owed research, none blocking: GHC's bootstrap stages and its `State#`
primop convention, one linker's archive-member extraction (shared with `E259`). ⚑ *Design §11's reset table: FD-16, a representation class at a named IR, owned by the compiler; GHC's primitive types carrying their representation in its wired-in definitions is the nearest published form, unpinned and owed.*

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-69`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, a stop at `C4`. A comment-only edit counts. Step 1 touches emission and
> the compiler's own source holds no `scope` call and links no `scope-lib`, so it should
> converge at `C1 == C2`; a `C2 == C3` agreement is reported with sizes and the first
> differing byte. Step 2 changes no emitter and scopes the compiler's own phases, so its first
> agreement is `C1 == C2`, `C1` built by step 1's binary.

### Step 0: the preconditions and the baseline
- **Check:** `N70` is built: its leaf exists, `crossing-wraps` and `prim2lib-table` are its
  projections, `load-extern` compares a row's declaration, Phase 62 is green. `E258` is
  built: `lib/lowering/upper/seal-erase.chiral` and `lib/memory/seal.chiral` exist, Phase 60
  is green. `E259` is built: `buf-lib` and its on-use walk in `emit-elf-m`, `ti-sput` with
  `SlotW`, Phase 61 green. Save the `gate-check` baseline at that commit.
- **If any is not built:** stop and report, with nothing written.
  Without `N70` the fence decides on a type a program can falsify (design §8.2, Q1 to Q4).
  Without `E258` there is no walk to join. Without `E259` the routines move every program's
  bytes and the forward has no store. On 2026-11-07 `E258` is built (`93399ac8`) and
  `N70` and `E259` are not.
- **Re-read on the built tree**, each a fact §3 depends on: the form `N70` gives a row and a
  textless row, the TAL signature a textless row carries (its §5 row 11), and how the walk
  reads its names from rows (its Shape B); the text of `sle-rw`'s `t-app` arm and of
  `sle-redex` as built, since `E259` and `N70` each edit them; the needles Phase 60's MS1 to
  MS5 and Phase 61's seal-arm mutants patch in `seal-erase.chiral`; `Mach`'s field count;
  `E259`'s on-use walk's name. A difference from §2 is recorded beside the row it moves.
  A built shape that refuses this plan is a code-forces refusal: stop and report it. ⚑ *Also read: whether `E383` is built, which moves `compile-front`'s lines and nothing this plan reads; and each reset-table row against the routine `prim2lib-table` or `crossing-wraps` routes its porttype's minting extern to, a row added for a porttype a routine now mints, design §11.2 rule 2.*
- **Rerun on that binary**, single compiles of scratch roots: `scope` declared at
  `(=> (0 A (type 0)) (1 b (=> Unit A)) A)` loading under `check`; the same at
  `(=> (0 A (type 0)) (1 b (=> Unit A)) I64)` refused with `N70`'s `r-fixed-type` text, which
  §4's row D pins; design §9.2's S1, refused with `effectful application outside the ambient
  row`; `(extern nb-heap-allocated (=> Unit I64))` called, refused with
  `extern does not lower: nb-heap-allocated`. Each answer is a row text of §4.
- **Size:** 0 lines.

### Step 1: the scope, its pass, its routines and Phase 63, one promotion
- **Why one commit:** the extern without the pass cannot run, the pass without the routines
  emits calls to labels that do not exist, the routines without the fence are §2's
  `OTHER-thing` read with a clean exit, and the gate is the evidence for all of them. `E258`
  and `E259` land their judges in the promotion they check.
- **Targets and change:**
  - `lib/memory/scope.chiral`, new, about 10 lines: imports `prelude/prelude`, declares
    `(extern scope (=> (0 A (type 0)) (1 b (=> Unit A)) A))`, the block at quantity 1 since
    the pass runs it once and a block consuming a linear value is refused at `ω` (design
    §10.2), a header naming the pass, the routines, `N70`'s row and Phase 63.
  - `N70`'s leaf, about 9 lines in the form step 0 read: `scope` at `cross nb-scope-mark`
    with the declaration's text; then the textless rows `"scope mark"` at
    `cross nb-scope-mark`, `"scope zero"` at `lib nb-scope-zero`, `"scope win"` at
    `lib nb-scope-win`, `"scope fwd"` at `lib nb-scope-fwd`, `"scope setfwd"` at
    `lib nb-scope-setfwd`, `"scope dup"` at `lib nb-scope-dup`, each with the TAL signature `N70` reads for a textless row:
    `"scope mark"` from `Unit` to `tt-i64`; `"scope zero"` from `tt-i64`, `tt-i64`,
    `tt-word` to `tt-word`; `"scope win"` from `tt-i64`, `tt-i64`, `tt-word` to `Bool`;
    `"scope fwd"` from `tt-word` to `tt-i64`; `"scope setfwd"` from `tt-word`, `tt-word` to
    `tt-word`; `"scope dup"` from `tt-word` to `tt-word`. `scope` is listed before `"scope mark"`, so H8's refusal names `scope`.
  - `lib/lowering/carrier.chiral`, new, about 50 lines moved and 5 added:
    `porttype-word?`, `porttype-str?`, `kval-index?`, `kind-univ?` and `kind-flags`, moved
    unchanged from `lib/lowering/compile-front.chiral:33-79` with their comments, and its
    imports (`typing/kernel` for `Value` and `eval-term`). `compile-front.chiral` imports it
    in their place. No program's bytes move, since every name and body is the same (§2, where `scope-gen`
    reads what it shares). ⚑ *Read: `kval-index?`, `kind-univ?` and `kind-flags` alone, about 11 lines from `compile-front.chiral:71-80` at `1eff9b30`; the two porttype sets stay for `E383` to delete, design §11.3, 2026-11-22.*
  - `lib/lowering/upper/seal-erase.chiral` (`E258`'s), about 25 lines changed and added:
    - `sle-rw` becomes `(-> Sig Term (Pair Term Owed))`, and its five helpers the same with
      their list types. Every arm threads `Owed` from its children in order. The `t-app` arm
      first tests the unrewritten node with `scope-site?`, which answers `A` and the body `b`
      for `(t-app (t-app (t-prim "scope") A) (t-lam b))` and nothing else; on a hit it walks
      `b` and answers `scope-arm`'s result; otherwise it walks both children and calls
      `sle-redex` as built. The `t-prim` arm adds `"scope: a block held in a variable or an
      unsaturated scope"` to `bad` when its name is `scope`. The name tests read their rows,
      in the form step 0 read.
    - `seal-erase` becomes `(-> Sig SleR)`, `(data SleR () (sle-ok (sig Sig)) (sle-err (msg Str)))`:
      it walks every global's body, then calls `scope-gen` on the collected `tys`. A non-empty
      `bad`, or a refusal from `scope-gen`, answers `sle-err` with the first text and the
      global's name; otherwise `sle-ok` of the `Sig` with the rewritten bodies and the
      generated `def`s appended to `sig-globals`.
  - `lib/lowering/upper/scope-gen.chiral`, new, about 145 lines, imported by
    `seal-erase.chiral` and importing `lowering/carrier` and `module/loader`, holding
    `Owed`, `scp-sub`, `scope-arm`, the classifier and the generator, since they read the
    `Sig` and emit `def`s (design §9, the size line). `seal-erase` reads `Owed` and
    `scp-sub` from here, since the cycle in §2 loads neither the other way (⚑ *and the reset table, `(data RClass () (rc-word) (rc-cell))` and `porttype-reset (-> Str (Maybe RClass))`, rows `Fd`, `Sock`, `LSock` at `rc-word` and `Backend`, `Pool` at `rc-cell`, each with a comment naming its minting routine, about 12 lines, design §11.2*):
    - `(data Owed () (owed (tys (List Term)) (bad (List Str))))`, with `owed-nil` and
      `owed-cat`.
    - `scp-sub (-> I64 Term Term)`: `sle-sub`'s arms and cutoffs, the `t-var` arm
      answering `(t-con "Unit" "unit" nil)` at `d` and `(t-var i)` otherwise.
    - `scope-class (-> Sig Term SClass)`, `(data SClass () (sc-word) (sc-copy (tys (List Term))) (sc-no (why Str)))`,
      over `normalize A`, its tests in this order. `normalize` runs under an empty
      environment, so a free variable of `A` reads `stuck` and quotes back as `(t-var -1)`
      (`lib/typing/kernel.chiral:575-581`, `:886`), still a `t-var`. **An index argument**,
      one at a parameter `kind-flags` reads as a value type (`kind-flags` as moved, at
      `lib/lowering/compile-front.chiral:63-79` before the move), is set to `(t-lit-i 0)`
      before any test and before a key is printed, since it lowers to `nt-word` whatever fills
      it (`:110-119`); so `(Pool n)` keys as `(Pool 0)` and a variable there is not open
      (design §10.3 rule 3). **Word:** `I64`; a `t-primty` that `porttype-word?` answers true
      for, called as built (`:42-49`: `Fd`, `Sock`, `LSock`, `Clock`, `Timer`, `Env`; ⚑ *read: a `t-primty` whose `porttype-reset` row is `rc-word`, `Fd`, `Sock`, `LSock`, design §11*); a data
      type with at least one constructor, all nullary. **A refinement** takes its base's class
      (`:98`). **Byte cell**, a copy class whose member is its own key: `Str`, `Bytes`, a
      `t-primty` that `porttype-str?` answers true for (`:57-59`, `Backend`; ⚑ *read: whose row is `rc-cell`*), and a
      `(t-tcon "Pool" …)` whose data has no constructor (⚑ *read: whose name's row is `rc-cell`, `Pool`*), tested before the constructorless
      refusal, since an indexed porttype loads as a constructorless linear data
      (`lib/surface/parse.chiral:785-794` at `c599e1fe`, `:803-812` at `2a1e7793`); a data named `Pool` with constructors is ordinary
      data. **Copy:** a ground `t-tcon` whose data is found in `sig-datas`, has at least one
      constructor, and whose closure of field types at the ground arguments holds only word,
      byte-cell, copy and recursion-at-its-own-parameters members; `tys` is that closure.
      Refused, each by name: `t-pi` anywhere in the closure ("a closure crosses no reset");
      any `t-var` left once the index arguments read 0, which is `A` itself or a type
      argument at any depth ("an open type"); `t-type` and `t-row`
      ("a universe"); any other data with no constructor ("a constructorless carrier"); a data
      whose own field mentions it at type arguments other than its type parameters, and a
      closure past 4,096 ground keys ("a type that grows"), index arguments read by neither;
      a `t-primty` in neither set, `Pty` and `Secret` at `HEAD` (⚑ *read: a `t-primty` with no row, `Clock`, `Timer`, `Env`, `Pty`, `Secret` and every fixture atom*), and an unknown `t-tcon`
      ("a porttype"); a `t-global` ("an alias"). Every refusal reads
      `"scope: <A> does not cross a reset, <why>: "`.
    - `scope-arm (-> Sig Term Term (Pair Term Owed))`, over `A` and the walked body `b2`.
      With `mk` for `(t-app (t-prim "scope mark") (t-con "Unit" "unit" nil))` and `cp K lo hi x`
      for an application of `(t-global "scope copy K")`, the site becomes nested `t-let qw`
      binders in this order, named here, de Bruijn in the code:
      word, `m := mk; r := (scp-sub 0 b2); t := mk; (scope zero m t r)`;
      copy, `m := mk; r := (scp-sub 0 b2); t := mk; r1 := (cp K m t r); t2 := mk;
      z := (scope zero m t r1); r2 := (cp K t t2 z); (scope zero t t2 r2)`.
      It answers `sc-no`'s text in `bad`, and `sc-copy`'s `tys` in `tys`.
    - `scope-gen (-> Sig (List Term) (Pair (List (Pair Str (Pair Term Term))) (List Str)))`:
      one `def` per distinct key, `"scope copy K"` at `(-> I64 I64 T T)`, body
      `(lam (lo hi x) …)`: `(scope win lo hi x)` false answers `x`; true reads
      `f := (scope fwd x)`, and `f` not 0 answers `f`; 0 answers
      `(scope setfwd x y)` with `y` the value rebuilt: a byte-cell member, `Str`, `Bytes`,
      `Backend` or `Pool`, by `(scope dup x)`, which copies the cell over its own length
      (design §10.3 rule 2); a data value by a `t-case` over its constructors, each rebuilt with every non-word
      field through its own `cp` and every word and erased field as bound.
  - `lib/lowering/compile-front.chiral`: `:518`'s `seal-erase` call cased, `(sle-err m)`
    giving `(fl-err m)`, and `:33-79` replaced by the import of `lowering/carrier` (⚑ *`:71-80` at `1eff9b30`, the kind functions alone, design §11*). 3 lines
    and the move.
  - `lib/memory/alloc.chiral`: `rexit (-> Mach I64 I64 (List Asm))` and `alo-rexit`'s type.
    `lib/memory/alloc-growing.chiral`, `lib/memory/alloc-fixed.chiral`: `renter` is
    `mach-crd`, `rexit` is `mach-zsp`. About 6 lines.
  - `lib/lowering/mach/mach.chiral`: `crd` and `zsp` after `E259`'s fields, `mach-crd` and
    `mach-zsp`, every accessor pattern given the two names. About 45 changed lines.
  - `lib/lowering/tal/ir.chiral`: `(ti-rmark (dst I64))` and `(ti-rexit (lo I64) (hi I64))`.
    2 lines.
  - `lib/lowering/mach/emit-core.chiral`: `cenv-step` deletes `dst` at `ti-rmark` and keeps
    `c` at `ti-rexit`; `res-def-kill` the same with `res-kill-vreg`; `emit-instr` emits
    `((alo-renter disc) m dst)` at key `"rmk"` and `((alo-rexit disc) m lo hi)` at `"rxt"`.
    6 lines.
  - `lib/lowering/x64/mach.chiral`, about 30 lines: `x-crd dst`, `heapptr` loaded by
    `(a-rel 7 e-ldheap "heapptr")` as `nb-heap-allocated` loads it (`:577`), stored to `dst`;
    `x-zsp lo hi`, `rdi := lo`, `rcx := (hi - lo) >> 3`, `eax := 0`, `rep stosq`, then
    `heapptr := lo` when `lo` is below it; `"rxt"` in a list of 0 and 3 and `"rmk"` in
    `clb-clean?`; two instance entries after `E259`'s; the zero statement at `:649-655`
    gains *"a reset zeroes the span it hands back, so every byte at or above the cursor
    reads zero"* and names Phase 63 beside Phase 56.
  - `lib/lowering/listing/mach.chiral`: two entries, `r<d> = mark` and `zero r<lo> r<hi>`.
    About 4 lines.
  - `lib/lowering/tal/bytes.chiral`, about 45 lines: `scope-lib (List TIFn)`, six routines
    of hand TAL with no `ti-sys`: `nb-scope-mark` is `(ti-rmark 1)` then its return;
    `nb-scope-zero (lo hi r)` is `(ti-rexit 0 1)` and returns `r`; `nb-scope-win (lo hi p)`
    answers `lo <= p` and `p < hi` as a `Bool`; `nb-scope-fwd (p)` reads the first word by
    `ti-blen` and answers its negation when negative, else 0; `nb-scope-setfwd (p q)` negates `q`,
    loads `-1` into a register `k` by `ti-const`, stores by `(ti-sput (sw64) p k …)` and
    returns `q`; `nb-scope-dup (p)` reads the length by
    `ti-blen` and returns `nb-bslice`'s copy of `[0, len)`, `(ti-call r "nb-bslice" (p 0 len))`
    in its `(b i j)` order (`lib/lowering/tal/bytes.chiral:147-160`).
  - `lib/lowering/compile-emit.chiral`: `E259`'s on-use walk also links `scope-lib` when
    `obj` calls one of its names, and E204's check reads `scope-lib` beside `buf-lib`. About
    6 lines.
  - `prog/prose-lint.prog:242`: `(+ (scope I64 (lam (u) (do-path h))) (do-paths t))` and the
    import of `memory/scope`. 2 lines.
  - `tools/test/samples/e255/alloc-fill.chiral`, `alloc-past.chiral`, `alloc-rewind-zero.chiral`,
    `alloc-rewind.chiral`: `rexit` at three binders. 1 line each.
  - `tools/test/apply-word.sh:147`: the design names its pin as moving with the compiler
    (§6); read at the step whether R6's baseline reads this compiler's bytes, and move it only
    if it does.
  - Phase 63. `prog/gate-scope.chiral`, new, the judge, about 345 lines, entry
    `gate-scope-main`, on `prog/gate-effect-row.chiral`'s input lines (`cc`, `tmp`, `fx`,
    `probe`, `mut`) as `E258`'s judge reads them. `tools/test/scope.sh`, new, the front end,
    about 145 lines with the mutants, after `tools/test/effect-row.sh` with
    `tools/test/closure-dispatch.sh`'s `edit` and `mutant` (`:109-143`); it builds and judges
    nothing itself. `prog/e82-scope-probe.prog`, new, about 60 lines, on
    `prog/e256-closure-dispatch.prog`: it runs `front-load` over a root and prints the
    generated `def` names and the rewritten site of `compile-main`. About 35 roots under
    `tools/test/samples/e82/`, about 300 lines.
  - `tools/test/run-tests.sh`: one line after the last `run_phase` line,
    `run_phase 63 "a named scope reset at its boundary (E82)"   scope.sh`, added to the
    working file after its last `run_phase` line and staged alone by `E258`'s index-only
    method (its SPEC `:189-201`): `git show HEAD:tools/test/run-tests.sh` to a scratch file,
    the one line added there,
    `git update-index --cacheinfo 100755,"$(git hash-object -w <scratch>)",tools/test/run-tests.sh`,
    `git diff --cached tools/test/run-tests.sh` showing that line alone, and `git commit -i`
    over the step's other paths, `run-tests.sh` not among them. `git diff --cached --name-only`
    lists this commit's files alone first.
  - The needles of Phase 60's and Phase 61's mutants in `seal-erase.chiral` follow the new
    text, with their red sets unchanged, and `registration.sh --record` if the new judge and
    front end move its census.
- **Byte census:** `E39`'s (`docs/elements/specs/E39-effect-row-SPEC.md:132-137`). Every root
  agrees: no root names `scope` (a grep of `(scope ` over `tools/test/samples`, `prog` and
  `lib` at `a3a95f25` finds none), no image without a scope links `scope-lib`, and the pass
  rewrites nothing in a program with no site. `prog/prose-lint.prog` moves, with its cause in
  the commit. A further mover is a defect of this step.
- **Size:** L. About 340 lines of compiler source added in 16 files (`scope-gen` 145,
  `seal-erase` 25, `mach` 45, `bytes` 45, `x64` 30, `scope` 10, `alloc` three files 6,
  `emit-core` 6, `compile-emit` 6, `carrier` 5, `listing` 4, `compile-front` 3, `ir` 2, `N70`'s
  leaf 9; the first draft's line read 265 over parts summing to 315, and the audit moved
  `Owed` and `scp-sub` from `seal-erase` to `scope-gen` and added the leaf), about 50 moved
  from `compile-front` into `carrier` (⚑ *about 11, the kind functions, and `scope-gen` about 12 more for the reset table, design §11*), 2 in
  `prose-lint.prog`, 4 in the overlays, about 550 of gate across the judge, the front end and
  the probe, 1 in `run-tests.sh`, and about 35 roots. Promotion. Commit 1.

### Step 2: the compiler's phases in scopes, the second promotion
- **Target:** `lib/lowering/compile-all.chiral`: the import of `memory/scope`;
  `compile-all`'s `(front-load src)` at `:67`, `ca-round`'s `(front-round sig entry ex)` at
  `:36` and its `(back-program-x defs datas prims dsk)` at `:39` each become
  `(scope <its result type> (lam (u) <the call>))`, at `FL`, `FR` and
  `(Pair BR (List (Pair Str (Pair I64 Str))))`. Each is a copy-arm type; a refusal names the
  field that refused it, and that is a stop. `prog/gate-scope.chiral` gains row SC and
  `tools/test/scope.sh` the line that passes the step's binary. About 8 lines of compiler
  source, 30 of gate.
- **Build:** with step 1's promoted binary as `C0`. `C1` and `C2` from the same blob, a
  non-empty check before the `cmp`; `C1 == C2` is the agreement.
- **Measure:** the self-compile's peak, twice, by `wait4`, beside step 1's unscoped figure;
  and J1 rerun on `C1`, so each join's allocation and the bytes each copy moved are recorded.
  The projection in §2 is 241 MB, about 235,600 KiB. A figure above 280,000 KiB, or any join whose copy moves more
  than 8 MB, is reported with the join before the commit.
- **Size:** S in source, M in the measurement. Promotion. Commit 2.

### Step 3: the tree reads the change
- **Target:** `E82`'s ledger row, `docs/elements/ledger.md:173`, to `built` with Phase 63
  named and its check rewritten against §4's rows: `Backend` leaves the refusals for the copy
  rows, the porttype refusal names `Pty` (⚑ *and `Env`, design §11*), the rows PC0, PC1, PW, SK and BK join it, and the
  allocation pair reads "an allocation inside a block and an equal one after it staying
  distinct" (row E). Design §6's ⚑ on that row (design §10.6) is then discharged. `E82`'s
  catalog row, `docs/elements/catalog.md:332`, its self-compile figure of 224 MB against
  450 MB replaced by step 2's measurement beside the unscoped figure.
  `docs/definitions/status-ledger.md`, `E82`'s rung; the roster row `memory-discipline/M2`
  (`docs/arcs/memory-discipline-arc.md:101`) to `built`; a row in
  `records/memory-discipline.md` with step 2's figures and J1's; the drift design §6 and
  §9.7 list (`docs/elements/catalog.md:323-327`, `docs/arcs/parts/memory-discipline-M10.md:252`,
  `docs/elements/specs/E255-zero-contract-pinned-SPEC.md:529`,
  `docs/arcs/parts/memory-discipline-M9.md:372-373`, `docs/benchmarks/neuron-loop-allocation.md:209`),
  each through a `doc-audit` where the doc is not this element's. `docs/banks/memory.md` gets
  the reset under its arena shard through a `doc-audit`, not here.
- **Size:** S, docs only. Commit 3.

**Totals:** three commits, two promotions. About 32 files beside the roots: 17 under `lib/`
(step 1's 16 and `compile-all`), `prose-lint.prog`, the judge, the front end and the probe,
the four overlays, `run-tests.sh`, `apply-word.sh` if it moves, and step 3's five docs. About
935 lines with the gate and 50 moved (⚑ *about 947 with the reset table and 11 moved, design §11*), against design §6's 23 files and 830 lines and §10.6's
925. The code's additions against that list: `scope-gen.chiral` holds what §6 sized inside a
separate `scope-erase`; `compile-emit.chiral` and `listing` are the on-use link and the second
instance; `carrier.chiral` is the import cycle's leaf (§2); `apply-word.sh` is read at the
step before it moves. `sys.chiral` drops out, since the routines sit
beside `buf-lib`.

## 4. Conformance gate

- **Baseline:** the step 0 `gate-check` baseline, Phases 56, 58, 60, 61 and 62 green. Phase
  59 is `E257`'s, which this element does not wait on.
  `tools/test/scope.sh`, `prog/gate-scope.chiral` and `lib/memory/scope.chiral` absent.
- **Expected:** Phase 63 green on one line, every row `ok`, every mutant's red set as pinned.
  Phase 56 green with its rows unchanged and its four overlays moved. Phases 60, 61 and 62
  green with any moved needle named. The registration witness green. Every other phase as the
  baseline. The census as step 1 states it.
- **Named phase:** 63, `run_phase 63 "a named scope reset at its boundary (E82)"   scope.sh`.
- **Form:** each verdict is a row of `prog/gate-scope.chiral`, built by `judge_build` with the
  promoted binary and run as `scope.sh`'s last command. The front end passes each root's blob,
  the probe's blob, each mutant compiler and each overlay as lines. The judge compiles each
  root with the compiler under test (`CHIRALITY_COMPILE` when set, else the promoted binary),
  runs every ELF through `gj-run`, and reads the exit, stdout, peak and refusal text. A row
  whose verdict quotes no text pins the text its first run measures, and a refusal of any
  other text is red. A child inherits the judge's stack limit and the spawn path sets none
  (`lib/evidence/gate-judge.chiral:135-138`), and the judge runs under `ulimit -s unlimited`
  as every judge does (`tools/test/effect-row.sh:155`), so L50K runs through `gj-run-argv`
  as `/bin/sh -c 'ulimit -s 8192; exec "$0"' <elf>`, the form
  `prog/gate-closure-dispatch.chiral:257` uses for a shell-wrapped child and
  `tools/test/matcher.sh:131` for the limit.

**Run, and read back whole** (roots import `prelude/prelude`, `memory/scope` and `ports/stdio`):

| row | form | verdict |
|---|---|---|
| W | a block allocating 1,000 strings and returning their total length, `A := I64`, in a loop of 1,000 | the sum, and the loop's `heap-allocated` delta under 64 KiB |
| S | `A := Str`, the block building `(str-cat "OTHER-" "thing")` | prints `OTHER-thing`, length 11, after a second `str-cat` beside it |
| T | a tree of 1,000 `(data Tr () (lf (v I64)) (nd (l Tr) (r Tr)))` nodes with `Str` leaves, `A := Tr` | its fold reads the value built outside a scope |
| D20, D26 | design §7's DAG, `(node d d)` at depth 20 and 26 | depth 20 and 26, the delta 488 B and 632 B |
| L1M | a `(List I64)` spine of 1,000,000 cells, under `ulimit -s unlimited` | its length and sum |
| L50K | the same at 50,000 cells under the default 8 MiB | killed by signal 11 (question 18's limit) |
| O | a block returning a literal `Str`, and one returning a `Str` built before the mark | each printed; the delta for the second is the block's own allocation alone, 0 B kept |
| E | `a` and `b` bound to `"OTHER-"` and `"thing"` before the mark; a block at `A := I64` answering `(str-len (str-cat a b))`, then the same `(str-cat a b)` after the scope, printed. No equal allocation sits before the mark, since a merge keeping the earlier cell would land the later one there and hide the hazard | 11, then `OTHER-thing` whole. Merged onto the block's cell, the later one reads the zeroed span |
| N | a scope inside a scope, the inner at `Str`, the outer at `(List Str)` | the list printed whole |
| K | `(app Str mk-str 1)` beside a closure through a variable returning `I64` inside a block (design §8.1 R2) | 42, then `OTHER-thing` |
| Z1, Z2 | dirty 64 B of `0xA5`, close a scope, allocate a 1-byte cell and read its padding by `bget`; the same past an arena growth; each under both `Alloc` instances, by overlay | 0 each (design §2: 165 with no fill) |
| Z3 | a 2.4 MB byte sum above a fresh cell after a scope whose result took the copy | 0 (design §7: 230,413,246 with `[t, t2)` unfilled) |
| PL | `prog/prose-lint.prog` over the default scope, against one process per path | rows and `TOTAL` equal, peak below `MemTotal` (design P1: 662,052 KiB) |
| P | the probe over a root holding a `Str` scope and a `(List Str)` scope | the generated names `scope copy (List Str)` and `scope copy Str`, and no other |
| PC0 | `A := (PoolR 64)`, the block calling `pool-create 64`; after the scope, `OTHER-thing` written at 0 by `pool-write` and read back by `pool-read`, then `pool-close` and `fd-close` | prints `OTHER-thing` (design §10.1: the word row exits 234 here) |
| PC1 | PC0 with a 16-byte `str-cat` between the scope and the write | prints `OTHER-thing`, and the string prints whole |
| PW | P4's `rmw` at 100,000 ticks over a `(Pool 64)` made before the loop, in a `go` over `(0 n I64)` whose tick is a scope at `(Pool n)` around `pool-read` and `pool-write` (design §10.2 C1, §10.4) | the final pool sum equal to the unscoped run's; the loop's `heap-allocated` delta 0 B, the unscoped delta pinned at first run; the wall recorded beside P4's 0.52 to 0.70 s |
| SK | `A := SockPairR`, `socketpair` inside the block; after it, 5 bytes sent on one `Sock` and received on the other | the 5 bytes, the two `Sock` fields crossing as words inside the copied cell |
| BK | `A := Backend`, importing `prapanca/backend`: `backend-open` over a `str-cat` built in the block; after it, the handle bound at `1`, `be-peek`'s `base` printed, then `backend-close` of the handle `be-peek` hands back. `be-base` and `backend-close` each take the handle at `1` (`prog/prapanca/backend.chiral:38`, `:44`), so `be-base` then `backend-close` is refused `load: let binder usage mismatch` (probe BK1), and the `be-peek` form prints and exits 0 (BK2) | the string, whole |
| SC (step 2) | the compiler's blob under step 2's binary | `C1 == C2`, the ELF equal to the binary's own output, and the peak below 280,000 KiB |

**Refused** (verdict a text pinned at first run unless quoted):

| row | form | verdict |
|---|---|---|
| RA | `A := (-> I64 I64)` | `scope: … a closure crosses no reset` |
| RA2 | `A := (List (-> I64 I64))` | the same text |
| RV | `run` passing its block parameter to `scope` | `scope: a block held in a variable or an unsaturated scope` |
| RU | `(let (f (scope I64)) (f (lam (u) 7)))` | the same text |
| RO | a scope at `A := (List B)` inside a polymorphic def | `scope: … an open type` |
| RG | design question 22's `Nest` at `I64` | `scope: … a type that grows` |
| RC | a scope at `(Arr Str n)` from `seal-arr`, and at `(Buf s)` (design §9.2 S4) | `scope: … a constructorless carrier` |
| RP | `A := Pty`, from `adopt-pty` (`lib/ports/pty.port:36`) (⚑ *and RE beside it, `A := Env` from `env-open` (`lib/ports/clock.port:39`), which `porttype-word?` held as a word, design §11.2*) | `scope: … a porttype` (⚑ *each*) |
| RT | `A := (type 0)` | `scope: … a universe` |
| RS | design §9.2's S1, a buffer read inside a scope inside a seal | `effectful application outside the ambient row` |
| D | `scope` declared at `(=> (0 A (type 0)) (1 b (=> Unit A)) I64)` | `N70`'s `r-fixed-type` text for `scope` |
| X | `(extern nb-heap-allocated (=> Unit I64))` called | `extern does not lower: nb-heap-allocated` |
| H | a root with `(profile …)` omitting `scope` | `E76 profile REFUSED emit: crossing scope (nb-scope-mark) is outside the declared profile port set` |
| HC | the same root with `scope` in its port set | compiles and runs |

**The mutants.** Each is a literal patch to a scratch `lib/`. An edit is refused unless its
needle occurs once and the file changed (`tools/test/zero-contract.sh:51-60`). Each mutant
compiler is built from `prog/compiler.prog` over its scratch `lib/`, the judge checks it
differs from the base binary, and it runs over every row but PL, and the probe. PL runs under
the compiler under test alone: with the reset off, under MR and ND, it allocates the
15,015 MB design §2 measured and never ran unscoped (P1), past this host's 7.8 GiB with no
swap, and W carries the reset's red under each. The first green run
records each FULL red set, and a set that differs from the prediction is reported with each
row's cause before it is pinned. A mutant whose red set is empty fails the phase.

| mutant | patch | predicted red set |
|---|---|---|
| MF0, no fill | `x-zsp` emits no `rep stosq` | Z1, Z2, Z3 |
| MF1, the cell's length alone | `x-zsp` zeroes 8 B from `lo` | Z1, Z2, Z3: the 8 B are the old cell's length word, and the new cell's padding from byte 9 reads `0xA5` |
| MF2, `[t, t2)` unfilled | `scope-arm`'s last `scope zero` returns its result with no zero | Z3 |
| MF3, `[m, t)` unfilled | `scope-arm`'s first `scope zero` of the copy passes `hi := m`, so it zeroes nothing and still moves the cursor to `m`. `lo := t` would move the cursor to `t`, the second copy would allocate over the first, and the last zero would clear the result | Z3, on a block that leaves garbage past the survivor |
| MR, no reset | `x-zsp` leaves `heapptr` | W, D20, D26, PW, every row that pins a delta; PL is not run |
| MW, no window | `nb-scope-win` answers true | O, the older cell copied and its delta past 0 B; PW, whose pool cell is older than every mark and is copied each tick; and any row whose result reaches a literal, whose forward store lands in read-only data |
| MD, no forward | `nb-scope-fwd` answers 0 | D20 (depth 0, 33,554,408 B copied), D26 |
| MV, the leftover `scope` | the `t-prim` arm adds nothing to `bad` | RV, RU, each compiling |
| MK, the classifier | `scope-class` answers `sc-word` for every `A` | S, T, D20, D26, L1M, N, PC0, PC1, SK, BK; L50K, since no copy recurses; P, since no `def` is generated; and the classifier's refusals RA, RA2, RO, RG, RC, RP, RE, RT, RP and RE each refused at lowering by another text, since neither `adopt-pty` nor `env-open` lowers |
| MC, a merge across the mark | one patch at `fold`'s definition (`lib/lowering/upper/optimize.chiral:140`) prepends a helper that, per block, drops a second `i-prim` `str-cat` whose sources are an earlier one's registers and maps its `dst` onto the earlier register through `rmap-instrs` (`:210-211`), `E259`'s MB10 (its SPEC `:375`). `fold-instr` reads one instruction and a constant map (`:95-99`) and `Instr` holds no move, so a patch at `:99` alone cannot alias | E |
| MP, the pass off | `seal-erase` skips `scope-arm` | every run row but PL, and P; the text the first run reads is pinned |
| MO, the order | `scope` listed after `"scope mark"` in `N70`'s leaf | H names `scope mark` |
| MPW, `Pool` as a word (⚑ *and MBW, `Backend`'s reset-table row at `rc-word`, design §11*) | `scope-class` answers `sc-word` for `Pool` (⚑ *MBW: the `Backend` row patched to `rc-word`*) | PC0, exit 234; PC1 (⚑ *MBW: BK, its string built in the block and read from the zeroed span*) |
| MNR, a missing row read as a word | `scope-class`'s refusal of a `t-primty` with no `porttype-reset` row answers `sc-word`, `Str` and `Bytes` tested before it | RP and RE, each passing the classifier and refused at lowering by another text, since neither `adopt-pty` nor `env-open` lowers |
| MI, the index as a type | `scope-class` leaves an index argument in place | PW, refused `scope: … an open type`, since its `n` is a variable; RC also, at the same text, if its root's `Arr` index is a variable |
| MQ, the block at `ω` | `scope`'s declaration and its `N70` row at `(=> Unit A)` | PW, refused `load: linear binder usage mismatch` |
| ND, the `nil rexit` differential | both overlays' `rexit` nil | every output row reads the same and W's peak is restored. It is the design's differential, so its expected red set is the rows that pin a delta or a peak: W, D20, D26, PW; PL is not run |

- **Done when:** Phase 63 is green with MF0 to MQ pinned and ND's set read, Phase 56 green
  with its rows unchanged and its overlays moved, Phases 60 to 62 green, the registration
  witness green, the suite matches the step 0 baseline elsewhere, the census shows no mover
  beyond `prose-lint.prog`, both promotions agreed, and step 2's peak is recorded beside the
  unscoped figure.

## 5. Residue and links

- **Deliberately unbuilt:** a per-object free, the open question after design §5's table;
  per-runtime and per-phase selection, `memory-discipline/M5`; every backend but x64,
  `memory-discipline/M7`; `alo-drop` and `mem-region`, `memory-discipline/M3` and `M6`; a
  checkpoint inside a seal and `M8`'s boxed write, `memory-discipline/M8`; threads and a
  continuation resumed past a reset, `E26` and `concurrency/CC1`; a survivor deeper than the
  native stack, design question 18, a `revisit` when a consumer names one; an `Arr` leaving a
  scope, design §9.4, a `revisit` when a consumer names one; a survivor per iteration in a
  tail loop, design question 11; a scope around `emit-elf-m`, design question 2.
- **Owed outside this SPEC:** the owed research of §2's prior art. The copy's routines take and give
  `tt-word`, which the TAL checker's word reads as a wildcard today; when
  `records/author-calls.md:540-541`'s one-directional word lands, `fwd`'s answer read as a
  data value is a downward move that owes its written cast. ⚑ *Under `E383` a `Backend` slot is `tt-data "Backend" nil`, so `scope dup`'s word answered into it is the same move, as into `tt-str` today, design §11.3.*
- **Follow-on:** `memory-discipline/M5`, which reads `scope`'s port row (design question 8);
  `memory-discipline/M3`, whose reuse meets question 5's invariant.
- **Related:** [[arcs/parts/memory-discipline-M2]], [[arcs/memory-discipline-arc]],
  [[arcs/parts/enforcement-N70]], `docs/elements/specs/E258-sandboxed-seal-SPEC.md`,
  `docs/elements/specs/E259-region-indexed-buffer-SPEC.md`, `E255`, `E256`, `E39`, `E204`,
  [[records/findings]] FD-145, FD-146, FD-147, FD-151, [[records/author-calls]] `:546`,
  [[decisions/decision-census-gates]], [[working-discipline]].
