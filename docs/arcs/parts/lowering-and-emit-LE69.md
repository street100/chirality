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
  and again at emit today (§2 fact 1). ⚑ The roster row's `req` cell reads `4`
  (requirement 4, state claims naming their code). That does not fit, and §7
  hands it back to the session.
- **Goal:** [[goals/self-hosting]], condition 5 (the arc's own). Through
  requirement 7, [[goals/emitted-speed]] condition 4, short of its gate, as
  requirement 7 itself states.
- **The ruling it carries:** `shrednet/SN42` decision 11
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
(`docs/banks/attack-position.md:224-252`), is swept, and §5a carries it.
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
(`lib/lowering/tal/reify.chiral:24-38`, `n-call` at `:30`). Only reify reads
`NInstr`, and only erase writes it. The `n-sput` and `n-blen` arms occur
only in `erase.chiral`, `reify.chiral` and `erased-nf.chiral`, and no program
under `prog/` builds an `n-call` to an entry or wrapper label (git grep at HEAD).
`emit-elf-m` receives the `(List NFn)`
(`compile-emit.chiral:450`), reifies it into `obj` (`:452`), and appends
`(cross-entries obj)` to the image (`:453`). It calls
`manifest-offender ports obj` on the object functions alone (`:461`). The
`NFn` list flows to it from
`filter-erasable` and the prune (`lib/lowering/compile-back.chiral:183-215`)
through `back-program-x` to `ca-round`
(`lib/lowering/compile-all.chiral:51`). The prune drops whole functions, so
any per-program side list would have to be pruned in step with them.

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
(`tools/test/syscall-manifest.sh:291-292`), and E295's R5, which takes the
crossing's name from H8.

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

Byte identity holds. Each crossing call still reifies to the same `ti-call`
with the same entry label. The entries are built in the same first-call order,
because `reify` maps one to one and the walk order over `NCode` is the walk
order over `TCode`. Every program this compiler emits keeps its bytes. Only
the compiler's own binary changes, because its code does.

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
  calls `route-next` on each first-seen `onward`: `rn-last w` builds the
  entry by `cw-entry-fn entry w k`, now taking the entry label rather than
  re-spelling it, and `rn-step` is an emit refusal, because an entry
  tail-jumps to exactly one target (`sys-linkage.chiral` `cw-entry-fn`'s
  header). The allow keys become `cw-entry` over the ports with no table
  read. A port with no row gives a key no entry ever carries, so it still
  permits nothing, as the `ports->keys` comment states (`:278-279`).
  `cw-lookup` and `cw-entry-of` are deleted.
- **Costs:** an `NInstr` arm and one reify line. `erased-nf`'s header claim
  that its shape is "EXACTLY the subset of tal-ir a lowered pure function can
  reach" (`:22-24`) gets a named exception: `n-cross` reifies to a `ti-call`
  and drops two fields. `cross-entries` and the H8 walk move from `TCode` to
  `NCode` (`n-call`, `n-calln`, `n-cross`). `cross-entries` gains an error
  channel. `cw-entry-fn` changes signature in a file other lanes edit often.
- **Forbids:** a route decided twice. A label inverted to the wrong key, the
  class the leaf's own header warns of. A route out of step with its call
  site, because a pruned function takes its `n-cross` with it.
  - **A1: H8 judges the carried entry, the executed target, and names the
    crossing field in its message.** The two fields agree because erase
    alone builds them from one route. A hand-built `n-cross` that made them
    disagree could only mislabel a refusal. It could never admit a call
    outside the set.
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
| 2 | What `n-cross` holds | RESOLVED: dst, the crossing, the entry step, the onward route, the args | the entry is reify's call target; the onward route is what emit's entry function jumps to; the crossing is H8's message text, pinned at `prog/gate-n-ary-return.chiral:212-213` and `tools/test/syscall-manifest.sh:291-292`, and E295's R5 takes it from H8 |
| 3 | Who takes the first step | RESOLVED: erase, by `route-next` | SN42 decision 11; erase has an error channel (`XC`), and reify has none (`reify.chiral:16`, total `NInstr -> TInstr`) |
| 4 | `rn-last` from the router at erase | RESOLVED: a compile refusal naming the crossing | the entry carries the crossing's identity (E261, `docs/elements/catalog.md:692`); a call reaching a wrapper around its entry is "a lowering defect" (`compile-emit.chiral:228-229`); the only constructor builds two steps, so a gate mutant reaches this arm |
| 5 | `rn-step` on the onward route at emit (a route longer than two steps) | RESOLVED: an emit refusal | an entry tail-jumps to one target (`sys-linkage.chiral` `cw-entry-fn`); the route's length is not in its type, because SN42 rejected the length-indexed `Route S n` (`docs/arcs/parts/shrednet-SN42.md:257`). This is a named limit, held by the refusal |
| 6 | Which field H8 judges | RESOLVED: the entry (A1) | E261 keys H8 on the entry (`docs/elements/catalog.md:692`); judging the executed target means a disagreeing `n-cross` mislabels a message and admits nothing |
| 7 | A plain `n-call` or `n-calln` to an entry label | RESOLVED: refused under a profile as reached around its entry, beside the wrapper rule | at HEAD `cw-entry-of` would judge it as a crossing, so the class is held. Under A the entry set is the names `cross-entries` built, so the around set is wrappers plus entries. Without a profile it passes, as a wrapper call passes today (`manifest-offender`, `:332-335`) |
| 8 | The two whole-table reads | RESOLVED: they stay on the table | SN42 decision 5: no table in the primitive, and each router keeps its own lookup (`docs/arcs/parts/shrednet-SN42.md:288`); an enumeration of rows answers no request |
| 9 | Where the router lives | RESOLVED: `crossing-route` in the leaf, which imports `prelude/route` | SN42 decision 4 placed the route so the leaf can import it (`docs/arcs/parts/shrednet-SN42.md:287`); the leaf's prelude-only constraint holds (its header) |
| 10 | The loader's lookup | RESOLVED: re-pointed to `crossing-route` now | SN42 decision 11 names the six; E274 (`design`, `docs/elements/ledger.md:527`) later moves it onto E262's leaf, and its SPEC re-aims from `cw-lookup` to `crossing-route`. The SPEC orders the two both ways |
| 11 | The entry label's spelling | RESOLVED: `cw-entry` stays and has two callers, the router and the allow keys; the inverse is deleted | after this row E310 (`design`, `:563`) re-spells one function and inverts nothing |
| 12 | `erased-nf`'s 1:1 claim | RESOLVED: amended in its header | the module's own claim (`lib/typing/erased-nf.chiral:22-24`) must match the code (requirement 4) |

No NEEDS-AUTHOR.

## 5a. Position sweep: [[banks/attack-position]] Shard 7, the crossing

This row routes a crossing's call, so it stands at Shard 7's position
(`docs/banks/attack-position.md:224-252`). The values crossing, the wrappers'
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
| the memfd rows (shrink, check before seal, hole punch, peer size, late seal, exec inheritance, peer offset) | 367, 400, 770, 403, 617 | `shrednet/SN4`, `memory-discipline/M15`, `sys-face/SF12` | untouched |

| routing class (not in Shard 7) | CWE (`CVCWECSV`) | today | under Shape A |
|---|---|---|---|
| a call resolved to another crossing's routine, a label inverted to the wrong key | 706 (`:600`) | `cw-entry-of` cuts a suffix and confirms the spelling. A key holding a space would invert wrongly (the leaf's header), held today only because the reader allows no space in a name | **construction:** nothing is inverted. The router spells the label once, and emit reads the route the call carries |
| one label defined twice, an object def taking a wrapper's or entry's name | 694 (`:592`) | `first-dup-go` (`compile-emit.chiral:190-197`), called at `:464` | untouched |
| a crossing reached without the gate judging it, around its entry or by a plain call to the entry | 862 (`:679`) | H8's around rule for wrappers. An entry reached by a plain call is judged as a crossing by inversion | **gate:** the around set is wrappers plus the entries built (§5 row 7) |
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
  `| E<NN> | **E70's crossing routing decides once: one router answers a two-step route, and the erased call carries it to emit.** crossing-route (-> Str (Maybe (Route Str))) in lib/lowering/tal/crossing-wraps.chiral, importing prelude/route (E350), answers (route-of (cw-entry c) (cons wrapper nil)) or none; it replaces cw-lookup at seam-lowered?, erase's crossing arm and load-extern-honest, and cw-lookup and cw-entry-of are deleted. Erase takes the entry by route-next and writes n-cross (dst, crossing, entry, onward route, args), a new arm of erased-nf that reify rebuilds as the same ti-call; rn-last is a compile refusal. emit-elf-m's cross-entries and H8 walk the NFns: each entry is built from the carried onward route (rn-step an emit refusal), H8 judges the carried entry against cw-entry over the ports and names the carried crossing, and a plain call to a wrapper or an entry under a profile is refused as around. The two whole-table reads (cw-wrappers, sys-bindings) stay on the table. Every emitted program's bytes are unchanged | law | E350's route (lib/prelude/route.chiral); WebAssembly resolving an import by name once and carrying its index (FD-154 point 6, WASMSYNMOD:321, :334); the ELF PLT stub and a resolved-callee call operand owed research | OURS | lowering-and-emit/LE69 under shrednet/SN42 decision 11: SN42 §2 fact 1's double decision removed, and requirement 7's "each piece of work once" for the crossing route | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | crossing-route in the leaf over prelude/route; n-cross in erased-nf and reify; erase's crossing arm and seam-lowered? and load-extern-honest on the router; cross-entries and H8 over the NFns, cw-entry-fn taking the entry label, cw-lookup and cw-entry-of deleted. Check: the Phase 58 corpus pins and every other emitted-program pin unmoved, C1 == C2; Phase 4, Phase 5 and Phase 65's W1 at their pinned texts; new rows on hand-built NFns through emit-elf-m: an n-cross outside (ports ...) refused with H8's text, an n-cross with a permitted crossing field and an unpermitted entry refused, a plain n-call to an entry label under a profile refused as around, an n-cross whose onward route has two steps refused at emit, one n-cross per crossing linking one entry in first-call order; a census row (cw-lookup and cw-entry-of absent from lib/, crossing-route the leaf's one router, erase's crossing arm calling route-next); run mutants: H8 judging the crossing field, the around set without entries, cross-entries re-reading the table, crossing-route answering a one-step route, the rn-step refusal dropped | lowering-and-emit/LE69, shrednet/SN42, E350, E261, E70, E262, E274, E310, E295, E300 | SH |`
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
  e263 probe's size for hand-built NFns through `emit-elf-m`.
- **Ordering, for the SPEC:** a promotion, serialised with every other build
  that touches `lib/`. It touches the files of E262, E274, E310, E300 and
  E295 (all `design`). It also touches any unbuilt element that adds an
  `NInstr` arm or edits `emit-elf-m`'s join; the SPEC enumerates these from
  the ledger at its HEAD. Where E274 lands first, the loader site is already
  off this table, and this row's step drops it.
- **Related:** [[arcs/shrednet-arc]] `SN42`, [[banks/port]],
  [[banks/attack-position]], `E350`, `E261`, `E70`.

Every `E#` named is minted. No follow-on element is owed.

## 7. Residue for the orchestrating session

This run wrote only this file and the roster row's state, so these are named
for homing:

1. **The roster row's `req` cell** (`docs/arcs/lowering-and-emit-arc.md:710`)
   reads `4`. The requirement served is `7` (§1).
2. **One `research` row** pinning the ELF PLT stub (the System V gABI / psABI
   procedure linkage table) and LLVM's `call` instruction with its callee
   operand, for §2's prior art.
3. **For the register:** two routing classes have no [[bug-classes]] row. One
   is a call resolved to another routine by an inverted label (CWE-706, which
   `docs/definitions/bug-classes.md:506` holds only as path traversal). The
   other is a decision taken at one stage and acted on at another, which has
   no CWE in the pinned view. [[banks/attack-position]] Shard 7 might take
   both as routing rows.
4. **SN42's line cites for E70** (`docs/arcs/parts/shrednet-SN42.md:80-90`)
   name `compile-emit.chiral:235`, `:271` and `:289`, which at HEAD are
   `cw-wrappers`'s declaration, `cross-entries` and an `xw-code` declaration.
   The lookups sit at `:247`, `:283` and `:301` (§2 table).
