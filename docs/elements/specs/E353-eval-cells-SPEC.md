---
element: E353
slug: eval-cells
title: "**The region-buffer allocators in the reference evaluator: tal-eval answers buf-, hbuf- and bbuf- new, grow and snapshot and buf- and …"
design: arcs/parts/enforcement-N86.md
status: audited
updated: 2026-11-19
---

# E353 SPEC: **The region-buffer allocators in the reference evaluator: tal-eval answers buf-, hbuf- and bbuf- new, grow and snapshot and buf- and …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N86.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written 2026-11-19 against `67943ded`, `bin/chirality-bin` `efb42830…`
(2,150,776 B). The design was measured at `c2265a6a` and audited at `622b3c4e`;
no file it cites for this element moved since. Every measurement below is one
`bin/chirality` call, or one run of the ELF it built, under
`tools/contain/contain.sh`, `ulimit -s unlimited`, from scratch probes outside
the tree. No generation was built, the suite was not run, and nothing in the
tree was written but this file.

`E218`, `E343`, `E348` and `E352` are audited and unbuilt. `E218` builds
ahead of this element (design Q16); the design orders none of the other three
against it, and `E352` lands in either order, never in flight beside it
(`E352-eval-crossing-SPEC.md:445-447`). So §2 reads the live file for what it
holds today and each of those SPECs for what its build adds, and step 0
re-reads every name from the landed tree, each of the three on its own branch.

Probes: `e353p1` runs today's `tal-eval` on an allocator; `e353p2` lowers every
definition of a program through `compile-fn`, as `prog/optimizer-census.prog:153-163`
does, and prints each buffer instruction; `e353p3` is a fixture using all
eleven allocators, both byte exits and `bbuf-used`, lowered by `e353p2` and run
natively.

## 1. Deliverable

- **After this runs:** a `Store` cell is either word slots holding values (`Buf`,
  and `Arr` through `seal-arr exit` and `buf-snapshot`) or byte slots with a
  length word (`Hbuf`, `Bbuf`, `Harr`, and every `i-bnew` cell). `tal-eval`
  answers the eleven allocators, `buf-`, `hbuf-` and `bbuf-` `new`, `grow` and
  `snapshot`, `buf-from-arr` and `hbuf-from-arr`, from their `buf-lib`
  routines, each making a fresh cell. `i-sget` and `i-sput` at `sw64` index a
  word cell's values; on a byte cell they read and write bytes as today. Slot -1
  of a byte cell is its length word, which `i-blen` reads and `bbuf-used` writes
  within the capacity. A `Bbuf`'s grow copies the bytes its length word covers.
  `seal-bytes exit` and `bbuf-snapshot` answer the `v-bytes` of those bytes. A
  cell passes a cast to `tt-word` or to its own carrier and is blamed at any
  other. `E218`'s eleven `not modelled` rows become a modelled class in Phase 142
  with op vectors, sequence vectors and nine run mutants, and Phase 140 checks a
  rewrite of a TFn that allocates a buffer.
- **Chosen shape:** the design's Axis 3 call, A-K, own arms over typed cells
  (`enforcement-N86.md:235-245`), with questions 10 to 13 (`:256-259`) and the
  audit's amendment: `bbuf-snapshot` answers `Bytes`, and a `Bbuf` grows and
  snapshots by its length word while `i-bget` and `i-bput` test the capacity
  (`:266`).
- **Non-goals:** the crossing trace (`E352`, the same design's first element);
  a crossing that receives a cell (`E352` answers it `ev-err`, design Q2); the
  routines run as the definition (Shape A-L, refused: a second IR in the oracle,
  `enforcement/N50`'s subject); `tal-eval` against a native run (unrostered,
  `E218-eval-ops-SPEC.md:442-443`); moving `buf.chiral`'s externs to a `.port`
  (PRB-227, `memory-discipline/M18`); `buf.chiral`, `bytes.chiral`, `erase.chiral`
  and `lower.chiral` (each read as the definition, none edited). Residue lives
  in §5.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| 1. the eleven names and their operands, `lib/lowering/tal/erase.chiral:194-199`; the routines `lib/lowering/tal/bytes.chiral:899-997`; the declarations `lib/memory/buf.chiral:41-63` | each arm follows its routine: `new (n, fill)`, `grow (m, b, fill)`, `snapshot (b)`, `from-arr (n, a)` (Q10) | `prim2lib-table` routes each name to its routine at `:194-199`. Probe `e353p2` over `tools/test/samples/e259/g_grow.prog` and `e353p3`: every allocator lowers to one `i-prim`, `buf-new`, `hbuf-new`, `bbuf-new`, `buf-from-arr` and `hbuf-from-arr` with 2 sources, the three grows with 3, the three snapshots with 1; typed `data:Buf`, `data:Hbuf`, `data:Bbuf`, `data:Arr`, `data:Harr`, and `bbuf-snapshot` `bytes`. The routines' arities agree (`ti-fn "nb-buf-new" 2`, `"nb-buf-grow" 3`, `"nb-buf-snap" 1`, `"nb-buf-from" 2`) and their register 0 is the first source | agrees |
| 2. what a cell holds at the floor, `bytes.chiral:899-997` | word slots as values, byte slots with a length word (Q10, `buf.chiral:4-8`) | every cell is `[len][payload]` and `len` counts bytes: `nb-buf-new` allocates `n << 3` (`:902-904`), `nb-hbuf-new` `n << 1` (`:910-912`), `nb-bbuf-new` `n` (`:918`). Grow and snapshot read the length word with `ti-blen` and shift it back to slots (`:929-930`, `:940-941`, `:959-962`, `:968-971`); `nb-bbuf-grow` and `nb-bbuf-snap` copy `ti-blen` bytes (`:949-951`, `:977-980`). Probe `e353p3` natively: `bbuf-new 4 65`, `bbuf-put 1 66`, `bbuf-used 3`, `bbuf-snapshot`, `bbuf-grow 8 0`, `bbuf-put 7 (blen snap)`, `seal-bytes` prints `41 42 41 00 00 00 00 03`, so the grow copied 3 bytes and lost the fourth; `hbuf-new 3 70000` then `hbuf-grow 6 1` reads slot 1 as 4464 (exit status 112, 4464 mod 256) | **constrains**: a byte cell carries its capacity bytes and its length word apart, the length word starting at the cell's byte count; `i-blen` on a word cell answers eight times its slot count, the floor's length word, since `buf-lib` reads it so. Lowered code writes no `i-blen` (`grep i-blen lib/lowering/upper/lower.chiral` finds none) |
| 3. the evaluator's store, `lib/lowering/tal/eval.chiral:33`, `:59-64`, `:186-231` | the cell becomes a sum and every store reader cases on it (A-K costs) | `Store` is `(st-cons (id I64) (b Bytes) (rest Store))` (`:33`); `store-get`, `store-set` and `store-count` (`:59-64`) are read by `i-bnew` (`:186-188`), `i-bget` (`:189-195`), `i-bput` (`:196-206`), `i-blen` (`:207-211`), `i-sget` (`:212-220`) and `i-sput` (`:221-231`). `i-bget` tests no bound and calls the host `bget` at any index (`:195`); `i-bput` tests the cell's length (`:202`); `i-sput` refuses a non-`v-i64` (`:229-230`); `slot-off` refuses index -1 (`:123-124`). Probe `e353p2`: `bbuf-used` lowers to `(i-const t (tt-i64) -1)` then `(i-sput (sw64) p t u)` (`lib/lowering/upper/lower.chiral:240`) | **constrains**: `i-bget` gains the capacity test `i-bput` already has, so no host read leaves a cell and the audit's "`i-bget` and `i-bput` keep testing the capacity" holds (`enforcement-N86.md:266`). `i-sput` at `sw64` and index -1 on a byte cell is the length word and nothing else is |
| 4. where an allocator's arm sits, `E218`'s `eval-prim` (`E218-eval-ops-SPEC.md:205-208`) | "each allocator answered by its own arm in `eval-prim`" (A-K form, `enforcement-N86.md:194-197`) | `E218` makes `eval-prim` `(-> Str (List Val) EvP)`, pure over values, with no `Store` in or out; an allocator makes a cell and grow, snapshot and from-arr read one | **constrains** the placement and leaves the shape: the eleven arms and `seal-bytes exit` sit in `ev-alloc : Str (List Val) Store -> EvA`, a dispatch beside `eval-prim` that the `i-prim` arm reaches before it, as `E352`'s crossing test is reached (`E352-eval-crossing-SPEC.md` §2 row 3). Each arm is still the routine's own definition, the A-K call |
| 5. `seal-bytes exit`, `erase.chiral:200`; `E218`'s C12 (`E218-eval-ops-SPEC.md:261`) | dereferences a byte cell to the `v-bytes` of its used bytes (Q10, A-K form) | erase writes `nb-id`, a retype of the `Bbuf`'s `[len][payload]` as `Bytes`, so the floor's `Bytes` is the length-word prefix. `E218` puts the three exits in C12 as identity on one operand. Probe `e353p1`: today `"seal-bytes exit"` over a cell answers the cell (`ok cell0`); `buf-new` over `4, 7` and `bbuf-snapshot` over a cell answer `ok i0` | **constrains**: `seal-bytes exit` leaves C12 for `ev-alloc`; `E218`'s C12 table row for it is re-expected (step 2). `seal-arr exit` and `seal-harr exit` stay C12 identity: an `Arr` or `Harr` is the cell itself |
| 6. a cell at a cast, `E348`'s `ev-cast-ok` (`E348-preserve-t1-SPEC.md:182-191`) | the cell passes to `tt-word` or the carrier its kind names and is blamed elsewhere; the arm goes in `E348`'s deep test (Q13) | `ev-cast-ok : (List EvData) TalTy Val -> EvC` holds no `Store`; it recurses into an `ev-con`'s fields, and a `v-cell` answers `evc-err "cast: a cell value"` (`:189`). A carrier lowers to `tt-data` of its name: `term->ntalty` maps `t-tcon dn` to `nt-data dn` (`lib/lowering/compile-front.chiral:98`), and probe `e353p2` prints `data:Buf`, `data:Arr`, `data:Hbuf`, `data:Harr`, `data:Bbuf`. No carrier has a constructor (`buf.chiral:34-38`), so none is in `datas` | **constrains**: `ev-cast-ok` takes the `Store` after `datas`, so a cell nested in a constructor's field is tested too; the carrier test reads the target's name before `datas` is consulted |
| 7. the slot widths lowered code reaches, `lower.chiral:237-240`, `:251-253` | `sw64` on word cells, bytes otherwise (catalog row) | `buf-get`/`arr-get` and `buf-put` lower to `sw64`; `hbuf-get`/`harr-get` and `hbuf-put` to `sw16`; `bbuf-get`/`bbuf-put` to `i-bget`/`i-bput`; `bbuf-used` to `sw64` at -1. Probe `e353p3` prints each form | **constrains**: a word cell answers `sw64` alone, and `sw16`, `i-bget` or `i-bput` on it is an `e-err` no typed program reaches. A byte cell keeps today's face at both widths (`i-bnew` cells and `e314_eval.prog` use it) |
| 8. the consumers of `eval.chiral`'s store | `E218`'s table, generator and judge; `E343`'s renderer; `E348`'s cast arm and class table (size table, `enforcement-N86.md:333-338`) | `tools/test/samples/e314/e314_eval.prog:16` builds `(st-cons 1 (str->bytes "abcde") (st-nil))`; `M23.old` and `M23.new` are `eval-instr` whole, differing in `i-bput`'s capacity test (`tools/test/samples/e314/mut/M23.new:38-42`, applied by `tools/test/guard-audit.sh:144`); `prog/e263-n-ary-return.prog:97` passes `(st-nil)` only. `E343` renders a cell as `c<hex>` "dereferenced through its own side's store" (`E343-rewrite-check-SPEC.md:168-171`) | **constrains**: `e314_eval.prog`, both `M23` texts and `E343`'s renderer move in step 1; `e263` does not. Step 0 greps every landed consumer for `st-cons`, `store-get` and `v-cell` |
| 9. `E218`'s gate, `E218-eval-ops-SPEC.md:281-290`, `:300-320`, `:398-399` | its eleven `n86` rows become a modelled class with vectors (Q11); the audit: the generator is one instruction per row with no cell operand or print form, so this SPEC adds a multi-instruction row form or a cell operand and print form (`enforcement-N86.md:272`) | operands `i:`, `s:`, `b:`, `cover:`, `pix:`; print forms `i`, `s`, `b`, `c <cn>`, `halt`, `err`; the generator runs `tal-eval` over `(st-nil)` at fuel 10; G2 equates the table's op set with `prim2lib-table`'s keys, `op-parse` and `lowerable-prim?` (`:399`) | **constrains**: both forms land. Cell operands `cw:` and `cb:` build an initial `Store` the generator hands `tal-eval`, so each op row stays one instruction; a cell result prints dereferenced through the returned store. Sequence rows, op field `seq:<name>`, name a TFn the generator holds, for the slot face and the length word, which are instructions and no op. G2 skips `seq:` rows |
| 10. `E343`'s classes and residue, `E343-rewrite-check-SPEC.md:172-177`, `:263-268`, `:454-458` | `E353`'s landing empties the `vacuous-alloc` entries (the seam named in the dispatch) | `rc-err-class` reads `not modelled: <op>` as `alloc <op>`; `vacuous-alloc` is a residue class owned by `N86`; "No corpus member reaches one today ... so no entry is owed now" (`:457-458`). The corpus holds no buffer program | **constrains**: the `alloc` answer and the class leave with the `not modelled` line; the census gate refuses any stale entry (`docs/decisions/decision-census-gates.md:32-51`). With no corpus member allocating, Phase 140 would check no buffer rewrite, so a fixture is owed for the design's obligation, "a rewrite of a TFn that allocates a buffer is judged too" (`enforcement-N86.md:27-29`) |
| 11. `E348`'s class table, `E348-preserve-t1-SPEC.md:84`, `:328-329` | `vacuous-other`'s length word and `v-cell` lines move with this element (Q12, Q13) | `vacuous-other`: "a target error `E218` lists as a model gap (the slot face's length word, a `v-cell` at a cast)", owners `N35` and `N86` for the cell. `vacuous-alloc` (`:328`): "one of the eleven region-buffer allocators", owner `N86`, keyed on `E343`'s class. Population: the compiler blob holds no allocator (design §2, `with-alloc=0`) | **constrains**: both parenthesised gaps retire; `vacuous-other` keeps any other trigger the landed judge lists and leaves the list if none. `vacuous-alloc` can no longer arise once `rc-err-class` loses its `alloc` answer, so it leaves `E348`'s judge and `t1-residue.chiral`'s header where they list it, as `E352` retires `vacuous-crossing` (`E352-eval-crossing-SPEC.md` §2 row 12). No `E348` pin moves, since no target run of its population reaches a cell |
| 12. `E352`'s seams, `E352-eval-crossing-SPEC.md` §2 rows 3, 4, 10 | the two never in flight together, one writer of `eval.chiral` (Q16) | `E352` threads a `Tape` after `store` in every inner function and on `e-ok`/`e-halt`, tests a crossing in the `i-prim` arm before `eval-prim`, adds `rc-val-of` refusing `c` (a world never answers a cell), and reads "`E353` landed first" as a branch of its step 0 | **constrains**: where `E352` landed, every arm here takes and returns the tape it receives and `rc-val-of` refuses `w` too; the `i-prim` arm tests the crossing, then `ev-alloc`'s names, then `eval-prim`. The crossing names and the allocators are disjoint (`E352` row 1) |
| 13. a used-length bound, `buf.chiral:64` | a `bbuf-used` beyond the capacity answers `ev-err` (Q10) | `bbuf-used`'s length is `(refine I64 (>= 0) (<= n))` | agrees |
| 14. the compiler closure | `eval.chiral` outside it (`enforcement-N86.md:48-52`) | `E218` measured 0 occurrences of `(def tal-eval` and `(def eval-prim2` in the compiler blob (`E218-eval-ops-SPEC.md:73`) | agrees: no generation is owed; the blob hash, non-empty-checked, is each step's evidence |
| 15. the bounds census, `E218-eval-ops-SPEC.md:266-270` | (not in the design) | `E218` step 3 runs `tools/bounds-census/census.py` read-only and requires each new `str-sub` and `bslice` site in `eval.chiral` classed C2 | **constrains**: the used-prefix slice `seal-bytes exit` and `bbuf-snapshot` take is guarded by `0 <= used <= blen b`, an invariant every writer of the length word keeps, and tested at the slice again; step 2 runs the same census check |
| 16. the phase | `E218`'s Phase 142 (Q11) | `run_phase 142` is `E218`'s (`E218-eval-ops-SPEC.md:358-359`); `E343` 140, `E348` 146, `E352` 149 | agrees: no new phase |
| 17. `E330`'s rename (`records/author-calls.md:782`) | either order (Q16) | `lib/lowering/tal/` to `lib/lowering/lower/`, `tal-eval` to `lower-eval` (`E343-rewrite-check-SPEC.md:75-79`) | **constrains**: whichever lands second takes the other's names; no name or message added here carries `tal` |
| 18. the declarations' home, PRB-227 (`records/lenses/problems.md:2972-2979`) | `buf.chiral` as the type authority | the 23 externs sit in `buf.chiral:41-69`, owned by `memory-discipline/M18` to move to a `.port` | agrees: this element reads them and edits none; a moved declaration is re-read at its new line at step 0 |

**Names this element adds**, each counted with `grep -rnw` over `lib/`, `prog/`
and `tools/test/` at `67943ded`, 0 occurrences each: `EvCell`, `ec-words`,
`ec-bytes`, `EvA`, `eva-val`, `eva-err`, `ev-alloc`, `ev-store-ops`,
`ev-cell-get`, `ev-new-cell`, `ev-used-bytes`, `ev-carrier-ok`. Step 0 repeats
the count over the resolved closure of `E343`'s subject, the scan `E218` and
`E343` used (`E218-eval-ops-SPEC.md:80-87`).

- **Constraints carried into §3:** step 0 stops unless `E218` is built; the cell
  sum and the slot face move with no allocator answered (step 1), so every
  phase reads as before; the allocators sit in `ev-alloc` beside `eval-prim`
  (row 4); `seal-bytes exit` leaves C12 (row 5); `i-bget` gains the capacity
  test (row 3); `ev-cast-ok` takes the `Store` (row 6); `E218`'s gate gains cell
  operands, a cell print form and `seq:` rows, which G2 skips (row 9); the
  allocator behaviour and Phase 142's re-expected rows land in one commit, so no
  commit leaves a phase red; `E343` gains a buffer fixture (row 10); the tape
  threads through every new arm where `E352` landed (row 12).
- **Refusals:** none. Every target admits A-K and the design needs no revisit.
  Row 4 places the arms and keeps the shape.
- **`E218`'s SPEC needs no revisit.** Its residue hands the eleven rows to
  `N86` (`E218-eval-ops-SPEC.md:439-441`) and this element builds after `E218`,
  so step 2 re-expects the built table, generator, judge and front end in place,
  as the audit found (`enforcement-N86.md:272`). The C12 row for `seal-bytes
  exit`, G2's `seq:` skip and `MU7`'s re-pin are further edits to built files,
  owned here: `E218`'s `MC7` (`blen` answers one more, `E218-eval-ops-SPEC.md:417`)
  also reddens `S-CELLS`, since `used-seal` writes `(blen snap)`, so its pin
  moves in step 2. A built element's pins are taken at its own step 5 and
  re-taken by the element that adds rows, as `E352` re-pins `E343`'s `M-dead`
  (design, size-table correction (3), `enforcement-N86.md:315`); `E218`'s SPEC
  stays the record of its own build.
- **`E343`'s and `E348`'s SPECs, if this element lands first.** Neither step 0
  reads an `N86` landing (`E343-rewrite-check-SPEC.md:106-137`,
  `E348-preserve-t1-SPEC.md:124-142`): built as written over this element,
  `E343` would render a cell as bytes and add the `alloc` class, and `E348`
  would answer a cell `cast: a cell value`. So where either has not landed,
  step 3's part for it is carried by a `revisit` of that SPEC against this
  element built, owed before it builds (step 4).

### Prior art

- **A byte-addressed reference memory holds a pointer as a value.** CompCert's
  memory interface stores a `val` (`CCMEMTYPE:121`, `Parameter store: ... (v: val),
  option mem`) and a load answers "[Vundef], [Vint] or [Vptr] for an integer
  quantity" (`CCMEMTYPE:296-297`), pinned under FD-214
  (`records/findings.md:6287`). A pointer read back from memory is the abstract
  value that was stored, the A-K reading of a boxed slot in a word cell. How
  CompCert's byte-level `memval` keeps a pointer's fragments is in
  `common/Memdata.v`, unpinned (`records/findings.md` grepped for `memval` and
  `Fragment`: no row). **Owed research, not blocking**: it joins the design's
  owed run (`enforcement-N86.md:95-101`, residue `:346-347`). Nothing here
  quotes it.
- **An evaluator per pass's language as the rewrite check:** FD-55 §1 and §4
  (`records/findings.md:1475`), the ground `E218` and `E343` stand on.
- **An own arm written from the routine where the host has none:** `E218`'s W3
  rule (`E218-eval-ops-SPEC.md:34-38`); `buf-lib`'s routines are TIFns with no
  host op of their name, so every allocator takes the own arm.

## 3. Change plan (ordered, commit-sized)

Every step edits `eval.chiral`, `E218`'s, `E343`'s or `E348`'s files outside
the compiler closure, or files outside `lib/` (§2 row 14), so the build rule's
generations are not owed. The compiler blob's hash, equal to step 0's after
each step, is the evidence. A hash that moves stops the step: the closure has
grown, and [[working-discipline]]'s generations come first.

### Step 0: base, order, re-reads (no edit)

- Build in a worktree of HEAD where other lanes hold uncommitted `lib/`, `prog/`
  or `tools/test/` hunks. Record HEAD and `bin/chirality-bin`'s hash.
- **`E218` built, or stop.** Read from the landed files: `Val`, `Store`, `RunR`,
  `ER`, `EvP`, `eval-prim`'s C12 arm, `ev-unmodelled` and its `not modelled`
  line, the `i-prim` arm; `tools/test/samples/e218/eval-ops.tsv`'s row form, its
  C12 `seal-bytes exit` rows and its eleven `n86` rows; `prog/e218-eval-ops.prog`'s
  operand reader, print function and fixed rows; `prog/gate-eval-ops.chiral`'s
  `N86` and `G2` rows and mutant input list; `tools/test/eval-ops.sh`'s mutant
  edits. A landed spelling that differs from its SPEC is taken as landed.
- **Order-conditional reads**, each on the landed tree:
  - `E352` landed: the `Tape` after `store`, the four outcomes carrying it, the
    crossing test in the `i-prim` arm, `rc-val-of`; every arm below threads the
    tape it receives.
  - `E343` landed: `rewrite-check.chiral`'s `rc-run-text`, `rc-err-class`,
    cell rendering; `tools/test/samples/e343/trap.prog` and `corpus.txt`;
    `tools/test/census/rewrite-residue.chiral`'s `vacuous-alloc` entries (none
    expected, `E343-rewrite-check-SPEC.md:457-458`); the judge's row list and
    each mutant's pin. Not landed: step 1's renderer move and step 3's `E343`
    part are carried by a `revisit` of `E343`'s SPEC (§2, the note after the
    refusals), owed at step 4.
  - `E348` and `E345` landed: `ev-cast-ok`, its `v-cell` arm, the `i-cast` arm,
    `t1-bridge.chiral`, `gate-t1-agree.chiral`'s class list, `t1-residue.chiral`'s
    header. Not landed: step 3's cast part is carried into `E348`'s build (design
    Q13) by a `revisit` of `E348`'s SPEC, owed at step 4, and the two cast
    sequence rows and `MA9` wait with it.
  - `E330` landed: every path and name takes its new spelling.
  - `E264`, `E334`, `E294` landed: their consumer file and `ssa.chiral` forms are
    taken as landed.
  - `M18` landed: `buf.chiral`'s declarations are re-read at their new home.
  - `E266`, `E310`, `E176`, `E315` b to d, `E328`, `E283`, `E331`, `E332`,
    `E335`, `E337`, `E333`, `E344`, `E345`: re-read every `file:line` in §2; a
    change to `buf-lib`, `prim2lib-table`'s eleven rows, `lower.chiral:232-258`
    or `eval.chiral`'s slot face re-derives its row before step 1.
- Take the compiler blob's hash with a non-empty check:
  `chirality_blob_file "lib:prog" prog/compiler.prog > B && [ -s B ] && sha256sum B`.
- Re-run probe `e353p3` natively and `e353p2` over it: the operand counts of §2
  row 1 and the native bytes of row 2. A moved reading is recorded and carried
  forward. Re-run the closure name scan for every name above.

### Step 1: the cell sum and the slot face, no allocator answered (one commit)

- **Target:** `lib/lowering/tal/eval.chiral` `Store` (`:33`), `store-get`,
  `store-set` (`:61-64`), the six cell arms (`:186-231`), the header (`:12-15`);
  `tools/test/samples/e314/e314_eval.prog:16`; `M23.old` and `M23.new`;
  `rewrite-check.chiral`'s cell rendering where `E343` landed.
- **Change:**
  - `(data EvCell () (ec-words (slots (List Val))) (ec-bytes (b Bytes) (used I64)))`
    after `Val`. `Store` becomes `(st-cons (id I64) (c EvCell) (rest Store))`;
    `store-get` answers `(Maybe EvCell)` and `store-set` takes one.
    `ev-new-cell : Store EvCell -> Val`'s pair with the grown store allocates at
    `store-count`, as `i-bnew` does (`:188`).
  - `i-bnew` makes `(ec-bytes (ev-zeros n) n)`.
  - `i-bget`: a byte cell with `0 <= ix < blen b` reads the byte, else
    `e-err "bget: index outside the cell"`; a word cell answers
    `e-err "bget: a word cell"`.
  - `i-bput`: a byte cell keeps today's capacity test and write, `used`
    unchanged; a word cell answers `e-err "bput: a word cell"`.
  - `i-blen`: a byte cell answers `used`; a word cell answers 8 times its slot
    count (§2 row 2).
  - `i-sget`: a word cell at `sw64` and `0 <= ix < length` answers the slot's
    value of any kind; `sw16` answers `e-err "sget: a 16-bit slot of a word cell"`;
    outside answers today's message. A byte cell reads as today.
  - `i-sput`: a word cell at `sw64` writes any value (a boxed value included) at
    `0 <= ix < length`; `sw16` and outside answer `e-err` as `i-sget` does. A byte
    cell at `sw64` and index -1 is the length word: a `v-i64` with
    `0 <= u <= blen b` sets `used`, otherwise
    `e-err "sput: a used length beyond the capacity"`; any other index writes
    bytes as today, `used` unchanged.
  - The header paragraph `:12-15` is rewritten for the cell sum, the length word
    and the boxed slot; "a `v-cell` value ... and the length word ... are
    e-err here" goes. The `tal.py` sentences stay `E330`'s.
  - Consumers: `e314_eval.prog:16` builds `(st-cons 1 (ec-bytes (str->bytes "abcde") 5) (st-nil))`,
    R23's golden unchanged; `M23.old` and `M23.new` carry the new `eval-instr`
    text and differ exactly in `i-bput`'s capacity test, so the needle matches
    once. `rc-run-text` renders a byte cell `c<hex>.<used>`, the hex over every
    capacity byte, and a word cell `w(<v>,...)`, each slot in the module's own
    value form, dereferenced through its side's store to a depth of the store's
    size, `w?` beyond it (a typed program builds no cycle; the bound keeps the
    renderer total).
- **Check:** blob hash equal to step 0's; Phases 65, 116 (`M23` on its pinned
  red set), 140, 142, 146 and 149 read exactly as before, since no allocator is
  answered and no pinned output holds a cell (step 0 greps the pins for a `c`
  value); a scratch probe reads `i-bnew 4`, `sput sw64 -1 := 2`, `i-blen` as
  `i 2`, the same with `5` as the `sput` error, and `i-bget` at 4 as the `bget`
  error with the probe alive.
- **Size:** M. About +45 to +60 lines in `eval.chiral`; about 25 over the
  consumers.

### Step 2: the eleven allocators, `seal-bytes exit`, and Phase 142 re-expected (one commit)

- **Target:** `eval.chiral`'s `i-prim` arm, `E218`'s C12 and `ev-unmodelled`;
  `tools/test/samples/e218/eval-ops.tsv`, `prog/e218-eval-ops.prog`,
  `prog/gate-eval-ops.chiral`, `tools/test/eval-ops.sh`.
- **Change, in `eval.chiral`:**
  - `(data EvA () (eva-val (v Val) (st Store)) (eva-err (msg Str)))` and
    `ev-store-ops`, the eleven names and `"seal-bytes exit"`.
  - `ev-alloc : Str (List Val) Store -> EvA`, one arm per name, each from its
    routine (`bytes.chiral:899-997`). Every operand misfit, a wrong count or
    kind, a length below 0 or at or above 2^59 (`buf.chiral:41`), a cell of the
    other kind, a dangling id, a grow below the source's slots, a from-arr source
    holding fewer than `n` slots, answers
    `(eva-err (str-cat "eval-prim: operands do not fit " op))`, `E218`'s line:
    - `buf-new (n, fill)`: `(ec-words <n copies of fill>)`, `fill` any value;
    - `hbuf-new (n, fill)`: `fill` a `v-i64`, `2n` bytes, each slot `le-write`
      of 2 bytes of `fill`, `used` `2n`;
    - `bbuf-new (n, fill)`: `fill` a `v-i64`, `n` bytes of `fill`'s low byte,
      `used` `n`;
    - `buf-grow (m, b, fill)`: `b`'s `k` slots then `m - k` copies of `fill`,
      `m >= k`;
    - `hbuf-grow (m, b, fill)`: `j = used >> 1` slots copied from `b`, slots
      `j` to `m - 1` filled, capacity and `used` `2m`, `m >= j`
      (`nb-hbuf-grow`, `:935-945`);
    - `bbuf-grow (m, b, fill)`: `b`'s first `used` bytes, bytes `used` to
      `m - 1` of `fill`'s low byte, capacity and `used` `m`, `m >= used`
      (`nb-bbuf-grow`, `:946-953`);
    - `buf-snapshot (b)`: a fresh `ec-words` of `b`'s slots;
    - `hbuf-snapshot (b)`: a fresh cell of capacity `used`, `used >> 1` slots
      copied, `used` `used` (`nb-hbuf-snap`, `:966-974`);
    - `bbuf-snapshot (b)` and `seal-bytes exit (b)`: `(v-bytes (ev-used-bytes c))`,
      the first `used` bytes, no cell made;
    - `buf-from-arr (n, a)`: a fresh `ec-words` of `a`'s first `n` slots;
    - `hbuf-from-arr (n, a)`: a fresh cell of `a`'s first `2n` bytes, `used` `2n`,
      `2n <= blen` of `a`'s bytes.
  - `ev-used-bytes` slices with `bslice b 0 used` after testing
    `0 <= used <= blen b` (§2 row 15).
  - The `i-prim` arm, after `gather` (and after `E352`'s crossing test where
    landed): `(str-mem op ev-store-ops)` goes to `ev-alloc`, `eva-val` binding
    `dst` and taking the store, `eva-err` to `e-err`; every other name to
    `E218`'s `eval-prim` unchanged.
  - `E218`'s `ev-unmodelled` list and its `not modelled` line are deleted;
    `"seal-bytes exit"` leaves C12's identity arm.
  - A header paragraph after the last landed one: the allocators, their
    routines, the two byte exits.
- **Change, in `E218`'s gate:**
  - `eval-ops.tsv`: the eleven `n86` rows become class `cells`, law ids
    `cells-<routine>` whose header lines cite each routine at `file:line`, and
    the C12 `seal-bytes exit` rows move into the class. New operand forms
    `cw:<v>,...` (a word cell of the listed values, each value in the
    operand form without its colon prefix, `i5` or `s78`; `cw:` alone is empty)
    and `cb:<hex>/<used>`. New print forms `cw (<v> ...)` and
    `cb <hex> <used>`. Op rows, at least, each written from its routine:

    | op | operands | expect |
    |---|---|---|
    | `buf-new` | `i:2 s:78` | `cw (s 78 s 78)` |
    | `buf-new` | `i:0 i:7` | `cw ()` |
    | `buf-new` | `i:-1 i:7` | `err eval-prim: operands do not fit buf-new` |
    | `hbuf-new` | `i:3 i:70000` | `cb 701170117011 6` |
    | `bbuf-new` | `i:4 i:321` | `cb 41414141 4` |
    | `buf-grow` | `i:5 cw:i1,i2 i:9` | `cw (i 1 i 2 i 9 i 9 i 9)` |
    | `buf-grow` | `i:1 cw:i1,i2 i:9` | `err eval-prim: operands do not fit buf-grow` |
    | `hbuf-grow` | `i:3 cb:01000200/4 i:7` | `cb 010002000700 6` |
    | `bbuf-grow` | `i:8 cb:41424143/3 i:0` | `cb 4142410000000000 8` |
    | `bbuf-grow` | `i:4 cw: i:0` | `err eval-prim: operands do not fit bbuf-grow` |
    | `buf-snapshot` | `cw:i1,i2` | `cw (i 1 i 2)` |
    | `hbuf-snapshot` | `cb:0100020003/4` | `cb 01000200 4` |
    | `bbuf-snapshot` | `cb:41424344/2` | `b 4142` |
    | `buf-from-arr` | `i:2 cw:i1,i2,i3` | `cw (i 1 i 2)` |
    | `buf-from-arr` | `i:3 cw:i1` | `err eval-prim: operands do not fit buf-from-arr` |
    | `hbuf-from-arr` | `i:2 cb:0100020003000400/8` | `cb 01000200 4` |
    | `seal-bytes exit` | `cb:41424344/3` | `b 414243` |
    | `seal-bytes exit` | `i:3` | `err eval-prim: operands do not fit seal-bytes exit` |

    Sequence rows, class `cells-seq`, op `seq:<name>`:

    | name | the TFn the generator holds | expect | must redden under |
    |---|---|---|---|
    | `boxed` | `buf-new 2 0`, `sput sw64 1 := s:6869`, `sget sw64 1` | `s 6869` | `MA4` |
    | `snap-isolated` | `buf-new 2 1`, `buf-snapshot`, `sput` the source's slot 0 `:= 9`, `sget` the snapshot's slot 0 | `i 1` | `MA2` |
    | `grow-get` | `buf-new 2 7`, `sput 0 := 5`, `buf-grow 4 b 9`, return the cell | `cw (i 5 i 7 i 9 i 9)` | `MA1` |
    | `used-blen` | `bbuf-new 8 65`, `sput sw64 -1 := 3`, `i-blen` | `i 3` | `MA3` |
    | `used-over` | `bbuf-new 4 65`, `sput sw64 -1 := 5` | `err sput: a used length beyond the capacity` | `MA7` |
    | `used-seal` | probe `e353p3`'s `fx-b` body: `bbuf-new 4 65`, `bput 1 := 66`, `sput sw64 -1 := 3`, `bbuf-snapshot`, `bbuf-grow 8 b 0`, `bput 7 := (blen snap)`, `seal-bytes exit` | `b 4142410000000003` (rank 4, the native bytes of §2 row 2, 2026-11-19) | `MA5`, `MA6`, `MA8` |
    | `hbuf-mask` | `hbuf-new 3 70000`, `hbuf-grow 6 h 1`, `sget sw16 1` | `i 4464` (rank 4, native, §2 row 2) | none: a definition row |
    | `bget-capacity` | `bbuf-new 4 65`, `sput sw64 -1 := 2`, `bget 3` | `i 65` | none: the capacity bound |
    | `bget-outside` | `bbuf-new 4 65`, `bget 4` | `err bget: index outside the cell` | none |
    | `word-sw16` | `buf-new 2 0`, `sget sw16 0` | `err sget: a 16-bit slot of a word cell` | none |

    A sequence TFn's integers are `tt-i64` `i-const`s and every other value
    (`s:6869`) is an operand, since the generator passes `lits` nil
    (`E218-eval-ops-SPEC.md:307-308`), so `E218`'s `M-lit` reaches no
    sequence row.

  - `e218-eval-ops.prog`: the operand reader decodes `cw:` and `cb:` into cells
    of an initial `Store`, ids from 0 in operand order, and hands that store to
    `tal-eval`; the print function dereferences a `v-cell` result through the
    returned store; a `seq:<name>` row runs the named TFn over its operands.
  - `gate-eval-ops.chiral`: row `N86` becomes `V-CELLS` (every `cells` row) and
    `S-CELLS` (every `cells-seq` row); `G2`'s op set skips `seq:` rows and the
    eleven stay in it; eight mutant lines `MA1` to `MA8` (§4) join the input
    list after `E218`'s seventeen; the header names the rows and the pins.
  - `eval-ops.sh`: the eight edits, each needle matching once in the scratch
    copy's `eval.chiral`.
- **Check:** blob hash unchanged; Phase 142 green with `V-CELLS`, `S-CELLS` and
  `MU18` to `MU25` on their pins (step 4); `E218`'s seventeen pins unmoved
  but `MU7`'s, which gains `S-CELLS` (`MC7`'s `blen` reaches `used-seal`'s
  `(blen snap)`) and is re-pinned at step 4;
  Phases 65, 116, 140, 146 and 149 as before; a read-only run of
  `tools/bounds-census/census.py` over the worktree in scratch classes each new
  `bslice` site in `eval.chiral` C2 and none C3, the result in the commit
  message (`E218-eval-ops-SPEC.md:266-270`).
- **Size:** L. About +80 to +110 lines in `eval.chiral`; table +30 to +40 rows;
  generator +50 to +80; judge +30 to +50; front end about +30.

### Step 3: the cell at a cast, and `E343`'s buffer rewrite (one commit)

- **Target:** `E348`'s `ev-cast-ok` and `i-cast` arm, `gate-t1-agree.chiral`'s
  class list, `tools/test/census/t1-residue.chiral`'s header;
  `rewrite-check.chiral`, `tools/test/samples/e343/trap.prog`,
  `corpus.txt`, `tools/test/census/rewrite-residue.chiral`,
  `prog/gate-rewrite-check.chiral`; `E218`'s table, judge and front end for two
  rows and one mutant.
- **Change, in `E348`'s files:**
  - `ev-cast-ok` takes `(st Store)` after `datas`; its callers pass the store
    they hold. A `v-cell` reads its cell: `tt-word` passes; `tt-data dn _`
    passes when `dn` is `"Buf"` or `"Arr"` for an `ec-words` and `"Hbuf"`,
    `"Bbuf"` or `"Harr"` for an `ec-bytes` (`ev-carrier-ok`), and is
    `evc-blame` otherwise; every other target is `evc-blame`; a dangling id is
    `evc-err "cast: dangling cell"`. The `"cast: a cell value"` line goes.
  - `gate-t1-agree.chiral`'s `vacuous-other` loses the length word and the cell,
    and `vacuous-alloc` leaves its class list and `t1-residue.chiral`'s header
    (§2 row 11).
- **Change, in `E343`'s files:**
  - `rc-err-class` loses the `not modelled: <op>` key and its `alloc` answer;
    `vacuous-alloc` leaves the header's class list and any entry of it the
    census names stale is deleted. Where `E352` landed, `rc-val-of` refuses
    `w` as it refuses `c`.
  - `trap.prog` gains `e343-buf (=> I64 I64)` =
    `(arr-get I64 2 (seal-arr I64 2 (row) (lam (s u) (let (b (buf-new s I64 2 a)) (case (<i 3 4) (true (case (buf-put s I64 2 b 1 (+ a 1)) ((unit) b))) (false b))))) 1)`,
    a `fold` rewrite of a TFn that allocates; measured natively (one contained
    `bin/chirality run`, 16 MB peak, 2026-11-19) it answers 6 at `5` and 0 at `-1`. `corpus.txt` gives it entries `5`
    and `-1`. The step's first run reads which lowered TFn `fold` changes (the
    seal block lifts to `<name>$0`, probe `e353p2`); if none, the `(<i 3 4)`
    case moves into the lambda's first `let` and the run is repeated.
  - The judge: new row `XB`, `e343-buf`'s rewrite agrees at both entries, each
    run answering `i6` and `i0`.
- **Change, in `E218`'s gate:** two `cells-seq` rows, `cast-carrier`
  (`buf-new 2 0` cast to `(tt-data "Buf" nil)`, then to `(tt-word)`, returning
  the cell: `cw (i 0 i 0)`) and `cast-wrong` (`buf-new 2 0` cast to
  `(tt-data "Bbuf" nil)`: `blame`), and mutant `MA9` (§4). The generator
  prints an `ev-blame` result as `blame`, a new print form compared whole, its
  payload dropped as a halt's is (`E218-eval-ops-SPEC.md:199-202`); where
  `E348`'s consumer move gave the generator another `ev-blame` arm, that arm is
  rewritten to this form.
- **Check:** blob hash unchanged; Phase 140 green with `XB`; `MF`'s pin gains
  `XB` (`MF` flips `fold`'s `<i`, so the fixture's `(<i 3 4)` folds to `false`
  and the output side answers `i5` and `i-1`), and every other pin is as
  before: `MD`'s `dead` keeps a slot write and a used allocation
  (`droppable?`, `lib/lowering/upper/optimize.chiral:174-182`), so a further
  change to a red set is a defect in the fixture; Phase 146 as before; Phase
  142 green with the two rows and `MU26` on
  its pin.
- **Size:** M. `E348` about +15; `E343` about +10 module, fixture and corpus
  about 8, judge about +10; `E218` about +10.

### Step 4: measure, pin, record

- Run Phase 142, then Phase 140, each alone through `tools/contain/contain.sh`,
  one heavy job on the machine. Probe `e353p2`'s closure compiled at a 274 MB
  peak and its runs at 6 MB; `E218` measured a generator leg at 0.83 s and
  77 MB (`E218-eval-ops-SPEC.md` step 5), so nine more legs add about 8 s.
  Record wall time and peak in the commit message.
- Pin each mutant's red set from the run, each a subset of the family §4
  predicts; a red outside its family is a defect in the arm or the mutant, fixed
  before the pin.
- On the way out: `docs/elements/ledger.md` E353 to `built` naming Phase 142;
  the catalog row's state column; `docs/definitions/status-ledger.md` at its
  rung; the roster row `enforcement/N86` to `built` when `E352` is built too,
  else a note that `E353` is; `E218`'s catalog row, where its "11 `N86`'s" now
  read modelled; a `records/enforcement-arc.md` row, six fields, for §2 rows 3,
  4, 5, 9 and 10 against the design's text, naming the `revisit` of `E343`'s or
  `E348`'s SPEC owed where either had not landed (§2, the note after the
  refusals).
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no phase evaluates an allocator. At HEAD `buf-new` over `4, 7`
  and `bbuf-snapshot` over a cell answer `ok i0`, and `seal-bytes exit` answers
  its cell (probe `e353p1`); under `E218` each of the eleven answers
  `err eval-prim: not modelled: <op>` (Phase 142's `N86` row) and a boxed slot
  or the length word is an `e-err` (`eval.chiral:12-15`).
- **Named phase:** Phase 142, `tools/test/eval-ops.sh` (`E218`'s), re-expected;
  Phase 140 gains `XB`.
- **Rows** (counts pinned at step 4):

  | row | checks |
  |---|---|
  | V-CELLS | every `cells` op row agrees, the eleven and `seal-bytes exit` |
  | S-CELLS | every `cells-seq` row agrees: the boxed slot, isolation, grow, the length word, the capacity bound, the native `used-seal` and `hbuf-mask` bytes, the casts |
  | G2 | the table's op set, `seq:` rows skipped, equals `prim2lib-table`'s keys with `op-parse` and `lowerable-prim?` (`E218`'s row, unchanged in kind) |
  | MU18 to MU26 | each mutant's red set equals its pin; `MU7`, `E218`'s, re-pinned with `S-CELLS` |
  | XB (Phase 140) | a `fold` rewrite of a TFn that allocates agrees at both entries |

- **Mutants**, one edit each in a scratch copy of `eval.chiral` (`MA9` in
  `E348`'s cast arm), the generator rebuilt over it:

  | mutant | edit | must redden |
  |---|---|---|
  | MA1 | `buf-grow` fills all `m` slots with `fill`, no copy | V-CELLS (`buf-grow`), S-CELLS (`grow-get`) |
  | MA2 | `buf-snapshot` answers its operand's cell | S-CELLS (`snap-isolated`) |
  | MA3 | `i-blen` on a byte cell answers `blen b`, the capacity | S-CELLS (`used-blen`) |
  | MA4 | `i-sput` on a word cell refuses a non-`v-i64` | S-CELLS (`boxed`) |
  | MA5 | `ev-used-bytes` answers every capacity byte | V-CELLS (`seal-bytes exit`, `bbuf-snapshot`), S-CELLS (`used-seal`) |
  | MA6 | `bbuf-snapshot` answers a fresh cell | V-CELLS (`bbuf-snapshot`), S-CELLS (`used-seal`: `blen` over a cell errs) |
  | MA7 | the length word's write drops `u <= blen b` | S-CELLS (`used-over`) |
  | MA8 | `bbuf-grow` copies every capacity byte | V-CELLS (`bbuf-grow`), S-CELLS (`used-seal`) |
  | MA9 | `ev-carrier-ok` passes every target | S-CELLS (`cast-wrong`) |

  The design's six (`enforcement-N86.md:257`) are `MA1` to `MA6`; `MA7` and
  `MA8` hold the audit's two length-word rules (`:266`); `MA9` holds Q13.
- **Expected:** `eval-ops: N passed, 0 failed`, N pinned at step 4; Phase 140
  `0 failed` with `XB`.
- **Done when:** `bash tools/test/eval-ops.sh` and `bash tools/test/rewrite-check.sh`,
  each run contained, print `0 failed` with every MU row green, the eleven names
  answer from their routines with no `not modelled` line left in `eval.chiral`,
  Phases 65, 116, 146 and 149 read as before, and the compiler blob's hash
  equals step 0's.

## 5. Residue and links

- **Deliberately unbuilt:**
  - an allocation's size is bounded only by the refinement (`< 2^59`), so a
    hand-written vector or corpus entry with a large `n` can exhaust the
    evaluator's memory; vectors stay small, and drawn sizes are
    `enforcement/N43`'s when `tal-eval` enters every compile
    (`records/author-calls.md:117`), when the position sweep is owed too
    (`enforcement-N86.md:359`);
  - `common/Memdata.v`'s byte-level pointer fragments pinned: the design's owed
    `research` run (§2 prior art);
  - `buf.chiral`'s externs in a `.port`: `memory-discipline/M18` (PRB-227);
  - the routines run as the definition, an evaluator over the erased form:
    `enforcement/N50` (Shape A-L);
  - `tal-eval` against a native run over these rows: unrostered
    (`E218-eval-ops-SPEC.md:442-443`).
- **Follow-on:** `E352` (same design, the crossing trace; its step 0 carries
  "`E353` landed first"); `E343` loses `vacuous-alloc`; `E348` passes a cell at a
  cast; `enforcement/N43` draws worlds and sizes in each compile; a `doc-audit`
  of [[banks/verification]] adds the evaluator's cells beside the crossing shard
  the design owes (`enforcement-N86.md:348-349`).
- **NEEDS-AUTHOR:** none. Every disposition rests on the design's audited call,
  the routines' own definitions, or a SPEC already audited.
- **Related:** [[arcs/parts/enforcement-N86]] · [[arcs/enforcement-arc]] rows
  `N86`, `N35` (`E218`), `N23` (`E343`), `N13` (`E348`), `N43`, `N50` ·
  `memory-discipline/M18` · [[banks/verification]] · [[records/findings]] FD-55,
  FD-214 · E218, E259, E330, E343, E345, E348, E352.
