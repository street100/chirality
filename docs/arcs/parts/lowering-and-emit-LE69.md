---
row: lowering-and-emit/LE69
arc: lowering-and-emit
title: E70's crossing routing re-points onto the route primitive (E350): one router answers a two-step route, erase takes the entry, and the onward route rides to emit inside the erased instruction
kind: law
origin: new
req: 7
status: draft
updated: 2026-11-19
---

# lowering-and-emit/LE69: E70's crossing routing re-points onto the route primitive

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes. Measured by
> reading at HEAD `e94aa8ac`, whose `lib/` equals `3e3fb61c`'s
> (`git diff --stat 3e3fb61c e94aa8ac -- lib prog` is empty). No probe compile
> was run. `pack.py --start` scaffolded this file and left the roster row at
> `open`; the row was moved to `designed` by hand
> (`docs/arcs/lowering-and-emit-arc.md:710`).

## 1. The obligation

- **The row:** the crossing table answers one question through one router,
  `crossing-route`, of type `(-> Str (Maybe (Route Str)))`: a served crossing
  gets a two-step route (its entry label, then its wrapper), anything else
  `none`. Erase takes the first step by `route-next`. The onward route travels
  with the erased call to emit, so emit builds each entry and runs H8 without
  asking the table again or inverting a label.
- **Serves:** requirement 7 of [[arcs/lowering-and-emit-arc]], "A compile does
  each piece of its work once, finds a name without scanning a list, and lowers
  only what the entry reaches." The routing decision happens at erase
  and again at emit today (§2 fact 1). ⚑ The roster row's `req` cell read `4`
  (requirement 4, state claims naming their code) when this was written. At
  HEAD `470a296b` it reads `7` (`docs/arcs/lowering-and-emit-arc.md:710`).
- **Goal:** [[goals/self-hosting]], condition 5 (the arc's own). Through
  requirement 7, [[goals/emitted-speed]] condition 4, short of its gate, as
  requirement 7 itself states.
- **The decision it carries** (a design decision of SN42, not an author
  ruling): `shrednet/SN42` decision 11
  (`docs/arcs/parts/shrednet-SN42.md:294`): *"One `crossing-route` answering
  `(some (route-of entry (cons wrapper nil)))` or `none` replaces `cw-lookup`
  and `cw-entry` at the six lookups; erase takes the entry by `route-next` and
  the onward route rides to emit, so emit stops re-asking ... The two
  whole-table reads are that row's design."*

## 2. What the tree holds

**Banks.** [[banks/port]] Shard 2, the extern (`docs/banks/port.md:116-134`),
puts the binding seam in `lib/lowering/tal/sys-linkage.chiral`, and this
table is the routing half of that seam. [[banks/wire]] lists `route` as
absent (`docs/banks/wire.md:96`). That line is stale now that E350 is built,
and SN42's residue 2 already owes it a doc-audit
(`docs/arcs/parts/shrednet-SN42.md:383-385`). [[banks/erasure]] has no shard
for the crossing arm. [[banks/attack-position]] Shard 7, the crossing
(`docs/banks/attack-position.md:224-258`), is swept, and §5a carries it.
No bank is missing.

**The primitive (E350, built 2026-11-19 at `c1005f2e`,
`docs/elements/ledger.md:603`).** `lib/prelude/route.chiral` defines `Route`
with the single constructor `route-of (first S) (rest (List S))` (`:21-22`),
`RouteNext` with arms `rn-last (step S)` and `rn-step (step S) (onward (Route S))`
(`:24-26`), and `route-next` (`:28-34`), the one eliminator. The module imports
`prelude/prelude` alone (`:17`) and declares `(cat A) (alt upper)` (`:19`).
Nothing in `lib/` outside it defines `Route`, `RouteNext`, `route-of`,
`route-next`, `rn-last`, `rn-step`, `crossing-route` or `n-cross` (git grep
-w at HEAD, empty). Importing it brings no collision into the flat namespace.

**The table (E70's header, E261's entry).** In `lib/lowering/tal/crossing-wraps.chiral`,
cited by symbol: `crossing-wraps`, a `(List (Pair Str Str))` of 47 rows
mapping a crossing to its wrapper. Several crossings share one wrapper:
`close`, `sock-close`, `lsock-close` and `fd-close` all map to
`nb-sys-close`, and `poll` and `nb-poll` both map to `nb-sys-poll`. Then
`cw-lookup`, a linear scan answering `(Maybe Str)`. Then `cw-entry`,
`(str-cat c " entry")`. Then `cw-entry-of`, the inverse: it tests for a
space, cuts the six-character suffix, confirms the spelling and calls
`cw-lookup` again. Its own header warns that a key holding a space would
invert to the wrong key. The file imports `prelude/prelude` alone, so the
erase image can import it.

**The six lookups by name and the two whole-table reads.** SN42 §2 fact 1
counted these against an older tree. Re-measured at HEAD:

| site | what it asks | today | under this row |
|---|---|---|---|
| `seam-lowered?`, `lib/lowering/tal/erase.chiral:237-239` | is this extern lowered by a hand routine | `cw-lookup`, the wrapper discarded | `crossing-route` some/none |
| `erase-instr-onto`'s `i-prim` arm, `erase.chiral:343-349` | where does this crossing's call go | `cw-lookup`, `(some wrapper)` bound and **unused**, then `cw-entry op` | `crossing-route`, `route-next`, the step and the onward route kept |
| `xe-instr`, `lib/lowering/compile-emit.chiral:245-252` | which entry functions to link, and the wrapper each entry jumps to | `cw-entry-of` on every `ti-call` label, inverting the label and running a second `cw-lookup` | reads the carried route; no table read |
| `ports->keys`, `compile-emit.chiral:280-285` | which entry labels a profile permits | `cw-lookup` per port, dropping a port with no row | `cw-entry` per port, a spelling with no table read |
| `xw-instr`, `compile-emit.chiral:297-306` | is this call a crossing, and which | `cw-entry-of` on every callee under a profile | reads the carried entry and crossing |
| `load-extern-honest`, `lib/module/loader.chiral:472` | does this pure-spined extern name a crossing | `cw-lookup` some/none | `crossing-route` some/none |
| `cw-wrappers`, `compile-emit.chiral:235-237`, called by `manifest-offender` `:335` | every wrapper label, for H8's around rule | whole-table read | unchanged |
| `sys-bindings`, `lib/lowering/tal/sys-linkage.chiral` (symbol `cw->binds`) | the linkage table derived from the rows | whole-table read | unchanged |

The row cites `compile-emit.chiral:235`, which at HEAD is the line declaring
`cw-wrappers`. The second lookup it means is `xe-instr` at `:247`.

**The seam between erase and emit.** Erase writes `NFn` from
`lib/typing/erased-nf.chiral`. The header explains why this neutral form
exists: `tal-ssa` and `tal-ir` reuse constructor names, so no one module can
import both (`:3-23`). The form uses prelude types and `n-` constructors only
(`:15-16`). It holds thirteen `NInstr` arms (`:28-41`), among them
`n-call (dst I64) (fname Str) (args (List I64))` (`:33`). The crossing arm
erases to `n-call dst (cw-entry op) srcs`, plus an `n-con dst 0` for a Unit
crossing (`erase.chiral:345-348`).
`reify-instr` rebuilds each arm one to one in `tal-ir`
(`lib/lowering/tal/reify.chiral:24-38`, `n-call` at `:30`). In `lib/`, only
reify reads `NInstr`, and `reify-instr` is the one exhaustive match over it;
only erase writes it. Outside `lib/`, `prog/e265-transparent.prog`'s
`g-cnt-instr` reads it with a `_` arm, so it needs no new arm, and the
probes `prog/e263-n-ary-return.prog`, `prog/e266-tail-stack.prog` and
`prog/e266-tail-listing.prog` write hand-built NFns. No program under `prog/`
builds a call to an entry label. Two build a call straight to a wrapper label,
both in `e263-n-ary-return.prog`: W1's `n-calln "wrap-put"` (`:156`) and an
unprofiled `n-call 5 "nb-heap-allocated"` (`:186`). Both stay on the wrapper
rule, unchanged by this row (git grep at HEAD).
`emit-elf-m` receives the `(List NFn)`
(`compile-emit.chiral:450`), reifies it into `obj` (`:452`), and appends
`(cross-entries obj)` to the image (`:453`). It calls
`manifest-offender ports obj` on the object functions alone (`:461`). The
`NFn` list flows to it from
`filter-erasable` and the prune (`lib/lowering/compile-back.chiral:183-215`)
through `back-program-x` to `ca-round`
(`lib/lowering/compile-all.chiral:51`). The prune drops whole functions, so
any per-program side list would have to be pruned in step with them.

**Every caller of what this row changes, outside the seven `lib/` files.**
By git grep at HEAD for `cw-lookup`, `cw-entry-of`, `cross-entries`,
`seam-lowered?` and the erase arm's text:

| caller | what it reads | phase |
|---|---|---|
| `prog/e266-tail-stack.prog:216` | `(cross-entries obj)` over `(reify-all nfns)`, the image `emit-elf-m` builds | Phase 66, `tail-stack.sh` |
| `prog/tail-area-census.prog:59` | the same expression | none, run by hand (`tools/test/census/gate-reach.chiral:36`) |
| `tools/test/syscall-manifest.sh:284-288`, mutant M6 `h8-keyed-on-wrapper` | a sed whose replacement calls `cw-lookup crossing-wraps c` | Phase 5 |
| `tools/test/syscall-manifest.sh:295-305`, mutant M7 `erase-calls-wrapper` | a sed whose needle is `(let (tgt (cw-entry op))` | Phase 5 |
| `tools/test/transparent.sh:105`, mutant MQ, labelled at `prog/gate-transparent.chiral:368` | a needle holding `seam-lowered?`'s `(cw-lookup crossing-wraps op)` | Phase 90 |
| `tools/bounds-census/census.tsv:43` | the generated census row for `cw-entry-of`'s `str-sub` | none; the file is generated against a `lib/` tree hash (`census.tsv:1`) and drops the row when it is next generated |

Once `cw-lookup` is deleted, M6 builds no mutant (`mut_blob` scores
`BUILD:fail`, `syscall-manifest.sh:265`). M7 finds no needle and scores
`INERT` (`:268-269`). MQ finds no needle, and `transparent.sh`'s `m` then
hands the judge an empty generator (`:87-92`). Each one has to be re-aimed at
the new text in the same step.

**The entry function.** `cw-entry-fn c w k`, cited by symbol in `sys-linkage.chiral`,
builds `(ti-fn (cw-entry c) k (+ k 1) ...)`. The body tail-calls `w` with
the `k` parameters, where `k` is the argument count of the first call that
reached it.

**H8 at HEAD.** `xw-instr` sorts every callee in an object function three
ways. An entry label is judged against the allow keys and its crossing named
in the refusal. A wrapper label is refused as reached around its entry. Any
other label passes. `h8-msg` (`:289-295`) prints the crossing name, and that
text is pinned: Phase 65's W1 at `prog/gate-n-ary-return.chiral:212-213`
(`"... wrapper wrap-put (in w1-main) is called around its crossing's
entry"`, from a hand-built `n-calln "wrap-put"`,
`prog/e263-n-ary-return.prog:156`), Phase 5's rows
(`tools/test/syscall-manifest.sh:193`, and the wrapper-alias rows at `:226`
and `:232`, which name `fd-close` and `poll`, crossings that share a wrapper),
and E295's R5, which takes the crossing's name from H8.

**Ledger rungs.** E350 is built (`docs/elements/ledger.md:603`) and E261 is
built (`:514`). E70's ledger row reads `design` (`:119`). Its catalog title
is effectful lowering (`docs/elements/catalog.md:264`), but this table carries
E70's name in its header. Unbuilt elements touching the same ground: E262 at
`design` (`:515`), whose leaf sits beside this one; E274 at `design` (`:527`),
which moves the loader lookup onto E262's leaf; E310 at `design` (`:563`),
which re-spells every invented label, the entry label among them; and E300 at
`design` (`:553`), whose resolver runs before H8 in `emit-elf-m`.

**Prior art.** WebAssembly resolves each import by name once, at
instantiation, and from then on the module refers to it by index, one index
per import even when names repeat (FD-154 point 6, `records/findings.md:5156`:
WASMSYNMOD:321, :334, WASMEXECMOD:172). That is the fork this row takes: decide
by name once, then carry the result. An entry that tail-jumps to a shared
target is the shape of an ELF PLT stub. A compiler IR whose call instruction
holds the resolved callee as an operand (LLVM's `call`) is the carried form.
Neither is pinned. Both are owed to a `research` row (§7) and neither changes
the call.

## 3. The delta

Every piece exists except the three joins this row makes:

1. **No router.** The table has a lookup and an inverse, and no function
   answers a route. `crossing-route` is 5 to 7 lines in the leaf, plus its
   import of `prelude/route`.
2. **No carrier.** No erased form can hold a route. `n-call` carries a label,
   and emit must recover the wrapper by inverting it. Without the carrier,
   re-pointing just puts `Route` on the six lookups and leaves emit asking
   the question again.
3. **The emit readers still use labels.** `xe-instr` and `xw-instr` decide
   from label spelling and a table lookup. They have to read the carried
   value instead. `cw-entry-of` and `cw-lookup` then have no caller left.

Byte identity holds for what the compiler emits from a program it does not
contain. Each crossing call still reifies to the same `ti-call` with the same
entry label. The entries are built in the same first-call order, deduplicated
by entry label as `xe-has` does today, because `reify` maps one to one and the
walk order over `NCode` is the walk order over `TCode`. A program whose import
closure holds a changed module changes, because its code does: the compiler
itself, the probes that import `lowering/compile-emit`, and any program that
imports `lowering/compile-all`. One of those is pinned.
`prog/prose-lint.prog:42` imports `lowering/compile-all`, so Phase 58's
`prose-lint` row (`tools/test/samples/e39/corpus.tsv:37`, its `blob-sha256`
and `elf-sha256` cells) re-pins. E362's revisit settled that same re-pin as
its B3a (`docs/elements/specs/E362-lowerings-constant-envs-copy-only-SPEC.md:255`). Every other Phase 58 row
and every other emitted-program pin stays.

**Verdict:** a real delta. It spans seven files and is small. It is a
promotion, so it serialises with every other build that touches `lib/`.

## 4. The shapes

Two forks. Where does the route live between erase and emit (A, B, C)? And
inside A, which field does H8 judge (A1 against A2)?

### Shape A: the erased call carries the route
- **Form:** `erased-nf` imports `prelude/route` and gains one arm,
  `n-cross (dst I64) (crossing Str) (entry Str) (onward (Route Str)) (args (List I64))`.
  Erase calls `crossing-route op`, and `route-next` on the answer:
  `rn-step entry onward` writes `n-cross dst op entry onward srcs`, followed
  by the Unit overwrite as today. `rn-last` is an erase refusal, because a
  crossing route without an entry step would lose the crossing's identity,
  which E261 keyed on the entry (`docs/elements/catalog.md:692`). Reify
  rebuilds `n-cross` as `ti-call dst entry args`. `cross-entries` and H8 walk
  the `NFn` list, which is `obj` before reify, one to one. `cross-entries`
  keys its first-seen test on the carried `entry` label, as `xe-has` keys on
  the label today. It never keys on `onward`, because four crossings share
  the onward route to `nb-sys-close` and each needs its own entry. On each
  first-seen entry it calls `route-next` on that call's `onward`: `rn-last w`
  builds the entry by `cw-entry-fn entry w k`, now taking the entry label
  rather than re-spelling it, and `rn-step` is an emit refusal, because an entry
  tail-jumps to exactly one target (`sys-linkage.chiral` `cw-entry-fn`'s
  header). The allow keys become `cw-entry` over the ports with no table
  read. A port with no row gives a key no entry ever carries, so it still
  permits nothing, as the `ports->keys` comment states (`:278-279`).
  `cw-lookup` and `cw-entry-of` are deleted.
- **Costs:** an `NInstr` arm and one reify line. `erased-nf`'s header claim
  that its shape is "EXACTLY the subset of tal-ir a lowered pure function can
  reach" (`:22-24`) gets a named exception: `n-cross` reifies to a `ti-call`
  and drops two fields. `cross-entries` and the H8 walk move from `TCode` to
  `NCode` (`n-call`, `n-calln`, `n-cross`). `cross-entries` takes `(List NFn)`
  and gains an error channel, so its two callers under `prog/` change with it
  (§2, the caller table). `cw-entry-fn` keeps its type, `(-> Str Str I64 TIFn)`,
  and its first argument becomes the entry label, in a file other lanes edit
  often. Phase 5's M6 and M7 and Phase 90's MQ are re-aimed (§2).
- **Forbids:** a route decided twice. A label inverted to the wrong key, the
  class the leaf's own header warns of. A route out of step with its call
  site, because a pruned function takes its `n-cross` with it.
  - **A1: H8 judges the carried entry, the executed target, and names the
    crossing field in its message.** The two fields agree because erase
    alone builds them from one route. A hand-built `n-cross` whose crossing
    field disagrees with its entry could only mislabel a refusal. One whose
    `onward` names another crossing's wrapper is a different case: H8 admits
    the entry, and the entry built from that `onward` jumps to the other
    wrapper. At HEAD the table derives the wrapper, so this cannot happen.
    Under A it is a named limit. In `lib/`, only erase writes an `NInstr`,
    and it builds every `n-cross` from `crossing-route`. Nothing reads an
    `NFn` from outside the compiler. The probes under `prog/` that build
    `NFn`s by hand are trusted test code. The `NInstr` constructors are
    public, as `route-of` is (`lib/prelude/route.chiral:11-12`,
    `enforcement/N54`).
  - **A2: H8 judges the carried crossing name directly against the ports.**
    One spelling fewer. But the gate then judges a label that is not the
    target executed, so a disagreeing `n-cross` would be admitted under the
    wrong name.

### Shape B: a per-program side list beside the `NFn`s
- **Form:** erase returns its NFn plus the `(crossing, route)` pairs it took.
  `filter-erasable`, the prune, `back-program-x`, `ca-round` and
  `emit-elf-m` all thread the list. `n-call` stays as it is.
- **Costs:** signature changes in four modules on the main compile path
  (`compile-back`, `compile-all`, `compile-emit`, `erase`), and the prune
  has to filter the list in step with the functions it drops. Without that
  filter, an entry for a pruned caller still links, and every affected
  program's bytes move.
- **Forbids:** nothing A does not. It leaves the call site holding a label and
  the route held somewhere else, so the two can drift, and H8 would still
  have to decide which callees are entries, by inversion or by consulting the
  list.

### Shape C: the route at every site, and emit asks again
- **Form:** `crossing-route` replaces `cw-lookup` at the six sites, and emit
  recovers the crossing from the label and calls `crossing-route` again.
- **Costs:** the least code.
- **Forbids:** nothing new. It is the re-ask SN42 §2 fact 1 names and decision
  11 removes, so it fails the row's own text.

### Rejected without a column: erase writes the entry functions itself
Erase could write each entry as an `NFn`. But `erase-fn` works one function
at a time and cannot deduplicate across the program. `filter-erasable` keeps
`(TFn, NFn)` pairs, and an entry has no `TFn`. And H8 scans `obj`, where each
entry calls its wrapper and would be refused as reaching it around the entry
(`compile-emit.chiral:233-234`).

## 5. The call

- **Chosen:** Shape A, with H8 as A1. The row and SN42 decision 11 require the
  onward route to ride to emit. A carries it on the call, where the prune
  cannot separate it from its call site and reify can drop it after use. A1
  keeps E261's key, the entry (`docs/elements/catalog.md:692`), on what
  executes.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where the route travels from erase to emit | RESOLVED: on the call, `n-cross` | the row's text and SN42 decision 11 (`docs/arcs/parts/shrednet-SN42.md:294`); the prune drops whole functions (`lib/lowering/compile-back.chiral:183-215`), so a carrier inside the function needs no separate pruning |
| 2 | What `n-cross` holds | RESOLVED: dst, the crossing, the entry step, the onward route, the args | the entry is reify's call target; the onward route is what emit's entry function jumps to; the crossing is H8's message text, pinned at `prog/gate-n-ary-return.chiral:212-213` and `tools/test/syscall-manifest.sh:193`, `:226`, `:232`, and E295's R5 takes it from H8 |
| 3 | Who takes the first step | RESOLVED: erase, by `route-next` | SN42 decision 11; erase has an error channel (`XC`), and reify has none (`reify.chiral:16`, total `NInstr -> TInstr`) |
| 4 | `rn-last` from the router at erase | RESOLVED: a compile refusal naming the crossing | the entry carries the crossing's identity (E261, `docs/elements/catalog.md:692`); a call reaching a wrapper around its entry is "a lowering defect" (`compile-emit.chiral:228-229`); the only constructor builds two steps, so a gate mutant reaches this arm |
| 5 | `rn-step` on the onward route at emit (a route longer than two steps) | RESOLVED: an emit refusal | an entry tail-jumps to one target (`sys-linkage.chiral` `cw-entry-fn`); the route's length is not in its type, because SN42 rejected the length-indexed `Route S n` (Shape D, `docs/arcs/parts/shrednet-SN42.md:255-258`; decision 10, `:293`). This is a named limit, held by the refusal |
| 6 | Which field H8 judges | RESOLVED: the entry (A1) | E261 keys H8 on the entry (`docs/elements/catalog.md:692`); judging the executed target means a disagreeing `n-cross` mislabels a message and admits nothing |
| 7 | A plain `n-call` or `n-calln` to an entry label | RESOLVED: refused under a profile as reached around its entry, beside the wrapper rule | at HEAD `cw-entry-of` would judge it as a crossing, so the class is held. Under A the entry set is the names `cross-entries` built, so the around set is wrappers plus entries. Without a profile H8 passes it, as a wrapper call passes today (`manifest-offender`, `:332-335`). Where no `n-cross` built that entry, profile or not, H8 does not see it as an entry, no entry is linked, and the assembler halts on `asm: unknown label` (`lib/lowering/mach/asm-reloc.chiral:88`). At HEAD the inversion linked one. This is a named limit, reachable only by a hand-built `NFn`, and the compile still fails closed |
| 8 | The two whole-table reads | RESOLVED: they stay on the table | SN42 decision 5: no table in the primitive, and each router keeps its own lookup (`docs/arcs/parts/shrednet-SN42.md:288`); an enumeration of rows answers no request |
| 9 | Where the router lives | RESOLVED: `crossing-route` in the leaf, which imports `prelude/route` | SN42 decision 4 placed the route so the leaf can import it (`docs/arcs/parts/shrednet-SN42.md:287`); the leaf's prelude-only constraint holds (its header) |
| 10 | The loader's lookup | RESOLVED: re-pointed to `crossing-route` now | SN42 decision 11 names the six; E274 (`design`, `docs/elements/ledger.md:527`) later moves it onto E262's leaf, and its SPEC re-aims from `cw-lookup` to `crossing-route`. The SPEC orders the two both ways |
| 11 | The entry label's spelling | RESOLVED: `cw-entry` stays and has two callers, the router and the allow keys; the inverse is deleted | after this row E310 (`design`, `:563`) re-spells one function and inverts nothing. This narrows SN42 decision 11's "replaces `cw-lookup` and `cw-entry` at the six lookups" (`docs/arcs/parts/shrednet-SN42.md:294`): no lookup site calls `cw-entry` on a call's path any more, and `ports->keys` keeps it because the allow keys spell a port's entry with no table read. Answering them through `crossing-route` would add a table read per port, which requirement 7 removes |
| 12 | `erased-nf`'s 1:1 claim | RESOLVED: amended in its header | the module's own claim (`lib/typing/erased-nf.chiral:22-24`) must match the code (requirement 4) |
| 13 | A hand-built `n-cross` whose `onward` names another crossing's wrapper | RESOLVED as a named limit, stated in `erased-nf`'s header beside row 12's exception | in `lib/` only erase writes `NInstr`, every `n-cross` from `crossing-route`; no `NFn` enters from outside the compiler; the constructors are public as `route-of`'s are (`lib/prelude/route.chiral:11-12`, `enforcement/N54`). Checking the onward step at emit would ask the table again, which is the re-ask this row removes |

No NEEDS-AUTHOR.

## 5a. Position sweep: [[banks/attack-position]] Shard 7, the crossing

This row routes a crossing's call, so it stands at Shard 7's position
(`docs/banks/attack-position.md:224-258`). The values crossing, the wrappers'
code and the kernel side are not changed by it. Each class Shard 7 holds is
listed with what this row does to its holder. Four routing classes the shard
does not name follow.

| class (Shard 7) | CWE | held today by | this row |
|---|---|---|---|
| kernel writes past the cell it was handed | 787, 120 | `memory-discipline/M16` | untouched: the wrapper and its arguments are unchanged; `n-cross` passes `srcs` exactly as `n-call` did |
| kernel writes into an immutable or shared cell | 471 | `M16` | untouched |
| extern declared at a type the routine does not implement | 686, 843 | `E262`, `enforcement/N70` | untouched: routing reads only the name |
| a handle forged from an integer | 822, 843 | `E262`'s atom pin, `E260`, `checker-core/CK31` | untouched |
| an argument truncated at the crossing | 197, 681 | the per-row width gate | untouched |
| a string without its terminator, or with an interior NUL | 170, 158 | the counted-string type | untouched |
| an error code read as a value | 393, 252 | the `errors-as-values` arc | untouched |
| a double fetch from shared memory | 367 | open, `memory-discipline/M15` | untouched |
| a call the program's effect row did not grant | 862 | `E39`, the port gate (E261), H8 | **moved:** H8 now reads the carried entry in place of an inverted label (§5 rows 6 and 7). Gate rows: an `n-cross` for a crossing outside `(ports ...)` is refused with the same text; an `n-cross` whose crossing field is permitted and whose entry is not is refused; a plain call to an entry label under a profile is refused as around |
| the far side builds the wrong tag or field order | 843 | `lowering-and-emit/LE41` | untouched |
| socket rows (stale file, abstract namespace, failed accept, leaked handle, `MSG_CTRUNC`, extra descriptors, empty data, `CLOEXEC`, flags, `SCM_PIDFD`, descriptor kind, sender's fd) | 459, 284, 400, 772, 775, 770, 403, 393, 843 | `sys-face/SF5`, `SF15`, `SF19`, `shrednet/SN3`, `SN4`, `E199` | untouched: each lives in a wrapper or its caller, not in the routing |
| the memfd rows (shrink, check before seal, hole punch, peer size, late seal, exec inheritance, peer offset), crossing rows that sit after Shard 11's text (`docs/banks/attack-position.md:313-319`) | 367, 400, 770, 403, 617 | `shrednet/SN4`, `memory-discipline/M15`, `sys-face/SF12` | untouched |

| routing class (not in Shard 7) | CWE (`CVCWECSV`) | today | under Shape A |
|---|---|---|---|
| a call resolved to another crossing's routine, a label inverted to the wrong key | 706 (`:600`) | `cw-entry-of` cuts a suffix and confirms the spelling. A key holding a space would invert wrongly (the leaf's header), held today only because the reader allows no space in a name | **construction** for every `n-cross` the compile path writes: nothing is inverted. The router spells the label once, and emit reads the route the call carries. **Named limit** for a hand-built `n-cross` whose `onward` names another crossing's wrapper: H8 admits its entry and the entry jumps to that wrapper (§4, A1). Only erase writes `NInstr` in `lib/`, and no `NFn` enters from outside the compiler |
| one label defined twice, an object def taking a wrapper's or entry's name | 694 (`:592`) | `first-dup-go` (`compile-emit.chiral:190-197`), called at `:464` | untouched |
| a crossing reached without the gate judging it, around its entry or by a plain call to the entry | 862 (`:679`) | H8's around rule for wrappers. An entry reached by a plain call is judged as a crossing by inversion | **gate:** the around set is wrappers plus the entries built (§5 row 7). A plain call to an entry label that no `n-cross` built links nothing, and the assembler halts on it (§5 row 7, a named limit) |
| the routing decided at one stage and acted on at another, so the two can differ | no CWE in the pinned view. It is SN42 §2 fact 1's class | erase decides, discards the wrapper, and emit decides again | **construction:** decided once at erase. The route rides in the instruction, so neither the prune nor a later stage can separate it from its call |

The first and fourth routing classes have no row in [[bug-classes]].
`docs/definitions/bug-classes.md:506` carries CWE-706 as path traversal only.
§7 names both for the register.

## 6. The mint packet

- **Elements:** one. The router, the carrier and the two emit readers
  constrain each other. Without the carrier the router re-asks, which is
  Shape C. Without the readers the carrier is dead weight. So they mint as
  one element.
- **Band:** `UNASSIGNED`. The arc holds none
  (`docs/arcs/lowering-and-emit-arc.md`, frontmatter of the bundle: "reserved
  element block: none"). The next free number tree-wide at mint, per
  [[decisions/decision-lane-split]] (`docs/decisions/decision-lane-split.md:47-60`).
- **Catalog row:**
  `| E<NN> | **E70's crossing routing decides once: one router answers a two-step route, and the erased call carries it to emit.** crossing-route (-> Str (Maybe (Route Str))) in lib/lowering/tal/crossing-wraps.chiral, importing prelude/route (E350), answers (route-of (cw-entry c) (cons wrapper nil)) or none; it replaces cw-lookup at seam-lowered?, erase's crossing arm and load-extern-honest, and cw-lookup and cw-entry-of are deleted. Erase takes the entry by route-next and writes n-cross (dst, crossing, entry, onward route, args), a new arm of erased-nf that reify rebuilds as the same ti-call; rn-last is a compile refusal. emit-elf-m's cross-entries and H8 walk the NFns: each entry is built from the carried onward route (rn-step an emit refusal), H8 judges the carried entry against cw-entry over the ports and names the carried crossing, and a plain call to a wrapper or an entry under a profile is refused as around. The two whole-table reads (cw-wrappers, sys-bindings) stay on the table. Every program the compiler emits keeps its bytes, except one whose import closure holds a changed module (prose-lint's Phase 58 row re-pins) | law | E350's route (lib/prelude/route.chiral); WebAssembly resolving an import by name once and carrying its index (FD-154 point 6, WASMSYNMOD:321, :334); the ELF PLT stub and a resolved-callee call operand owed research | OURS | lowering-and-emit/LE69 under shrednet/SN42 decision 11: SN42 §2 fact 1's double decision removed, and requirement 7's "each piece of work once" for the crossing route | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | crossing-route in the leaf over prelude/route; n-cross in erased-nf and reify; erase's crossing arm and seam-lowered? and load-extern-honest on the router; cross-entries and H8 over the NFns, cw-entry-fn taking the entry label, cw-lookup and cw-entry-of deleted. Check: the Phase 58 corpus pins unmoved except prose-lint's two hash cells (corpus.tsv:37), re-pinned as E362's B3a was, every other emitted-program pin unmoved, C1 == C2; Phase 4, Phase 5 and Phase 65's W1 at their pinned texts; Phase 5's M6 and M7 and Phase 90's MQ re-aimed at the new text and each still reddening its pinned set; Phase 66 green with prog/e266-tail-stack.prog's image on the new cross-entries, and prog/tail-area-census.prog compiling; new rows on hand-built NFns through emit-elf-m: an n-cross outside (ports ...) refused with H8's text, an n-cross with a permitted crossing field and an unpermitted entry refused, a plain n-call to an entry label under a profile refused as around, an n-cross whose onward route has two steps refused at emit, one n-cross per crossing linking one entry in first-call order; a census row (cw-lookup and cw-entry-of absent from lib/, crossing-route the leaf's one router, erase's crossing arm calling route-next); run mutants: H8 judging the crossing field, the around set without entries, cross-entries re-reading the table, cross-entries deduplicating on the onward route, crossing-route answering a one-step route, the rn-step refusal dropped | lowering-and-emit/LE69, shrednet/SN42, E350, E261, E70, E262, E274, E310, E295, E300, E297, E362 | SH |`
- **Size:** seven `lib/` files. `crossing-wraps.chiral`: about +8 and -19
  (the router in, the lookup and inverse out). `typing/erased-nf.chiral`:
  +3 (import, arm, header line). `tal/reify.chiral`: +1.
  `tal/erase.chiral`: about 10 changed (`seam-lowered?`, and the crossing
  arm with its `rn-last` refusal). `compile-emit.chiral`: about 60 changed
  (`xe-*` and `xw-*` re-walked over `NCode`, the error channel in
  `cross-entries`, `ports->keys` without the lookup, two calls in
  `emit-elf-m`, the header comments). `sys-linkage.chiral`: 2 (`cw-entry-fn`).
  `module/loader.chiral`: 1. Net about +85 and -75 in `lib/`. A probe
  program in the style of `prog/e263-n-ary-return.prog`, plus its judge and
  phase script, adds about 250. Basis: the HEAD bodies quoted in §2, and the
  e263 probe's size for hand-built NFns through `emit-elf-m`. Outside `lib/`
  and the probe: `prog/e266-tail-stack.prog` and `prog/tail-area-census.prog`,
  a few lines each, for `cross-entries`' new type; Phase 5's M6 and M7 and
  Phase 90's MQ with its judge label, one sed each; the `prose-lint` row of
  `tools/test/samples/e39/corpus.tsv`, two cells.
- **Ordering, for the SPEC:** a promotion, serialised with every other build
  that touches `lib/`. It touches the files of E262, E274, E310, E300 and
  E295 (all `design`). It also touches unbuilt elements whose audited SPECs
  read this ground: E297 adds an `NInstr` arm, `n-kref`, and a `kc-table`
  walk over `NCode` in `compile-emit.chiral`, so whichever lands second gives
  the other's walk the new arm. E319 adds terminator arms to `NCode` and
  `TCode` and lists `xe-code` and `xw-code` among the `TCode` walkers it
  extends (`docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md:69`),
  and this row moves both walks onto `NCode`. E334 reads `cross-entries`. E340,
  E343 and E352 read `cw-lookup`. The SPEC confirms these from the ledger at
  its HEAD and orders each both ways. Where E274 lands first, the loader site is already
  off this table, and this row's step drops it.
- **Related:** [[arcs/shrednet-arc]] `SN42`, [[banks/port]],
  [[banks/attack-position]], `E350`, `E261`, `E70`.

Every `E#` named is minted. No follow-on element is owed.

## 7. Residue for the orchestrating session

This run wrote only this file and the roster row's state, so these are named
for homing:

1. **The roster row's `req` cell** (`docs/arcs/lowering-and-emit-arc.md:710`)
   read `4`. It reads `7` at HEAD `470a296b`, so nothing is owed.
2. **One `research` row** pinning the ELF PLT stub (the System V gABI / psABI
   procedure linkage table) and LLVM's `call` instruction with its callee
   operand, for §2's prior art.
   ⚑ *2026-11-19: closed by [[records/findings]] FD-230. Both resolve the
   target once and carry it to the use; MLIR's `func.call`, which looks its
   callee up in a symbol table, is Shape C's re-ask. Shape A stands.*
3. **For the register:** two routing classes have no [[bug-classes]] row. One
   is a call resolved to another routine by an inverted label (CWE-706, which
   `docs/definitions/bug-classes.md:506` holds only as path traversal). The
   other is a decision taken at one stage and acted on at another, which has
   no CWE in the pinned view. [[banks/attack-position]] Shard 7 might take
   both as routing rows.
4. **SN42's line cites for E70** (`docs/arcs/parts/shrednet-SN42.md:80-90`)
   name `compile-emit.chiral:235`, `:271` and `:289`, which at HEAD are
   `cw-wrappers`'s declaration, `cross-entries` and `h8-msg`'s declaration.
   Its `:323` for `cw-wrappers` is inside `xw-branches` at HEAD; `cw-wrappers`
   is at `:235-237`. The lookups sit at `:247`, `:283` and `:301` (§2 table).
5. **A bank placement defect.** Shard 7's memfd rows sit after Shard 11's
   closing paragraph (`docs/banks/attack-position.md:313-319`), outside the
   Shard 7 table (`:224-251`). A `doc-audit` of [[banks/attack-position]]
   moves them.
   ⚑ *2026-11-19: moved. The seven rows close the Shard 7 table at
   `docs/banks/attack-position.md:252-258`; the cites into Shards 9 to 11
   moved down seven lines, and the whole-table cites read `:224-258`.*
6. **SPECs that cite what this row deletes.** E295's SPEC R5 names
   `cw-extern-of crossing-wraps` (`docs/elements/specs/E295-refusals-text-carries-no-control-SPEC.md:98`),
   which E261 retired. E262, E274, E297, E310, E319, E334, E340, E343 and
   E352's audited SPECs cite `cw-lookup`, `cw-entry-of`, `cross-entries` or
   `NInstr`. Whichever of them builds after this row takes a `revisit`
   against it.
