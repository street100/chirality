---
row: lowering-and-emit/LE78
arc: lowering-and-emit
title: two registers each tied to one subject's length read as one value, so a seat relating two positions meets where the walk proved the bound on one tie and the call passes another
kind: law
origin: new
req: 4
status: draft
updated: 2026-11-19
---

# lowering-and-emit/LE78: two ties to one subject's length read as one value

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `9e5f9aec`, 2026-11-19, by reading, plus one regex census over `lib/`
and `prog/` (§2e); nothing was compiled or run. `git status --short lib/` is empty there.
`E346` (`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md`), `E363`
(`docs/elements/specs/E363-upper-refinements-carried-into-lowered-SPEC.md`), `E369`
(`docs/elements/specs/E369-proved-slice-call-enters-check-SPEC.md`) and `E372`
(`docs/elements/specs/E372-walks-facts-carried-across-outlined-SPEC.md`) are SPEC
`audited` and unbuilt, so their forms are cited from those files; none exists under `lib/`.
`E363`'s SPEC is under revisit by another run; its lines here are the file at this HEAD.
This run did not use `pack.py --start`, because that write moves the arc's state cell and
the orchestrating session holds the arc file; the six sections were written by hand.

## 1. The obligation

- **The row:** two registers each tied to `len(l)` by separate `(str-len l)` applications
  are never equated, so `E369`'s row D9 stays on the checked `nb-bslice` though both hold
  `len(l)` (`docs/arcs/lowering-and-emit-arc.md:719`; `E369 SPEC:331`; `docs/banks/bounds.md`
  §5 item 8).
- **What must become true.** Where `ck-fn`'s walk holds two registers `x ~ len(p)` and
  `y ~ len(p)` for one subject register `p` whose length word no checked instruction writes
  after allocation, every rule that compares a symbolic key or matches a register by
  identity reads `x` and `y` as one value. A fact proved against one tie then meets a seat
  that names the other. Nothing else moves: an access, a fact, or a tie the walk does not
  already hold is never produced, and a call that still fails a seat keeps its check
  (`records/author-calls.md:762`).
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], as `LE72` and `LE76` do
  (`docs/arcs/parts/lowering-and-emit-LE76.md:51-54`): a call rewritten to `nb-bslice-in`
  is a state claim that its bounds hold, and this row lets that claim follow the value the
  walk holds where today it follows register identity. The roster cell reads `4`
  (`docs/arcs/lowering-and-emit-arc.md:719`); its rows serve requirement 1 as every gated
  row does.
- **Rulings:** `records/author-calls.md:775`, `ck-fn` stays one forward walk; `:762`,
  nothing the kernel accepted is refused; `:98` (D), a site sheds its check only where the
  language proves it.

## 2. What the tree holds

### 2a. The bank

[[banks/bounds]] Shard B is `E346`'s walk with its `tt-len` seats and ties
(`docs/banks/bounds.md:77`); Shard I is `E369`'s check-free entry (`:84`); Shard E is
`E372`'s K (`:80`). §5 item 8 names this gap with no row: "Two registers each tied to
`len(l)` by separate `(str-len l)` applications are not equated, so `E369`'s row D9 stays
kept on `order` (`E369 SPEC:331`), with no row to lift it" (`docs/banks/bounds.md:221-223`).
§3's cross-cut puts the length word in memory Shard 6, "and `tt-len` ties a register to that
length word" (`:121-122`).

### 2b. The tie, its kills, and where a key is compared

| piece | holds | where |
|---|---|---|
| the tie | `d ~ len(p)` at `i-blen d p` and a typed `i-prim d "blen"`, `p` at `tt-bytes` or a constructor-less carrier; a `tt-word` source makes no tie (F2) | `docs/arcs/parts/lowering-and-emit-LE64.md:424`; `E346 SPEC:217-219` |
| the string tie | F2s, a typed `i-prim d "str-len"` over `tt-str` ties `d ~ len(p)` | `E369 SPEC:90`, `:231-232` |
| the cell's own tie | F3, `i-bnew p n` gives `n ~ len(p)` | `LE64.md:425` |
| the seat tie | F6 seeds a `tt-len k` parameter as tied to the register at position `k`; F7 checks each `tt-len k` argument against the tie table | `LE64.md:428-429`; `E346 SPEC:222-223` |
| the walk state | register file, facts `(List (Pair I64 Constraint))`, ties, comparison records | `E346 SPEC:215-218` |
| the kill | F8 at any definition of `r` and at each branch bind drops every tie naming `r`, on either side | `LE64.md:430`; `E346 SPEC:223-226` |
| the key | `Constraint`'s `sym` is `(List (Pair SymOp I64))`, keyed by a bare `I64`; `entails` meets symbolic facts by `sym-subset`, which is `fact-mem` by tag and key | `lib/typing/refine.chiral:14-18`, `:77-89`, `:93` |
| the seat meet | `ck-args` reads a register's facts and ties at a `tt-rng` or `tt-len` seat and calls `tal-sub?`; it serves F7 at a call, F10 at a return, F9 at a jump | `E346 SPEC:76`, `:227-228` |
| identity match 1 | M1: in F7, after substitution and before `entails`, drop from a seat each `(s-le, r)` whose `r` is the argument's own register number. "register identity, nothing inferred" | `E369 SPEC:91`, `:130` |
| identity match 2 | F7q: a `tt-cmp` seat met by the caller's comparison record, operands matched by register | `E372 SPEC:187`, rows PQ4 and RQ4a at `:278` |
| identity match 3 | K's projection re-keys a symbolic key from a parent register to a position that passes it; every other key is dropped and counted `unprojectable` | `E372 SPEC:220-224` |
| the alias precedent | G2 enters `g = r` in the tie table for a ghost copy; F7, F7c, F7e, F7k and the `tt-ix` substitution read an aliased ghost as `r`; C3 drops the alias when `r` is redefined | `E363 SPEC:208-213`, `:71` |
| accesses | A2 accepts an index holding `(s-lt, r)` with any `r ~ len(p)` | `LE64.md:458` |

So an access already needs no equality: any tied register serves A2. The gap is confined to
the three identity matches and to `entails` at a seat whose atom names a position: a
relation between two arguments, one of them a tie.

### 2c. The length word that moves

`bbuf-used` stores a `Bbuf`'s used length into its length word, `(i-sput (sw64) p t i)`
with `t` at `-1` (`lib/lowering/upper/lower.chiral:240`), refined `(<= n)`
(`lib/memory/buf.chiral:64`). `E346` question 9 lets a `Bbuf` tie read before that write
stand, because "a bound read before the fall still lies inside the allocation"
(`LE64.md:382`, question 9). A tie on a `Bbuf` is therefore an upper bound, and two ties to
one `Bbuf` on either side of a `bbuf-used` hold different values. Every other tie source,
`tt-bytes`, `tt-str`, `Buf`, `Hbuf`, `Arr`, `Harr`, has its word written once at allocation
(`x-bnw`, `lib/lowering/x64/mach.chiral:671`; read by `x-bln`, `:757`).

### 2d. The row D9 holds, read through

D9: `(str-sub l k (str-len l))` under `(<=i 0 k)` and `(<i k n)`, `n` a second
`(str-len l)` let-bound before the guards (`E369 SPEC:331`). Write `m` for the inner
application's register, above `n`. The walk holds `k : [0, +inf)`, `(s-lt, n)`, `(s-le, n)`
(F5 with the install, `LE64.md:436-441`), `n ~ len(l)`, `m ~ len(l)`. `nb-bslice-in`'s seats
are `(b tt-bytes) (i tt-rng [0, +inf) (s-le, 2)) (j tt-rng (s-le, 3)) (n tt-len 0)`
(`E369 SPEC:51`).

| candidate `r` | seat `i`: `k <= m` | seat `j`: `m <= r` | first failing |
|---|---|---|---|
| `m` (j tied, tried first, `E369 SPEC:88`) | fails: `k` holds `(s-le, n)` | met by M1 | `order` |
| `n` | fails: the same | fails: `m` holds no fact naming `n` | `order` |
| either, `n` and `m` read as one | met | met | none: rewritten |

⚑ The second line contradicts `E369`'s own reading. `E369 SPEC:88` says "with `r` the guard's
register the end seat fails", and D9's mutant MS4, candidates in ascending order, expects
"kept, `end`" (`:331`). Seat `i`'s atom names position 2, which substitutes to `m` under
every candidate, so `order` fails first under both, and MS4 leaves D9 where it was. By
reading; unverified by a run. Residue R1.

### 2e. How often the shape occurs

Census by regex, 2026-11-19, over `lib/**/*.chiral`, `prog/**/*.prog` and
`prog/**/*.chiral`: a `str-sub` or `bslice` whose end argument is an inline `(str-len X)` or
`(blen X)` of its own subject, 98 sites; of these, 25 in 23 top-level defs hold a further
length read of the same subject elsewhere in the def. That is an upper bound on D9's shape.
Whether the further read guards the slice, and whether the guard reaches F5 (an `and` of
two comparisons is not a `tt-case` on one), is unread. A live instance:
`lib/protocol/wire.chiral:41-47`, guard `(<=i size (blen buf))`, slice
`(bslice buf size (blen buf))`, two `blen` applications. The optimizer folds constants and
drops dead code and holds no common-subexpression pass (`lib/lowering/upper/optimize.chiral:100-146`,
`:184-200`), and the shipping path runs `fold` alone (`opt-tfns`,
`lib/lowering/compile-back.chiral:251-254`), so the two reads stay two registers there.

### 2f. The ledger rung

`E346`, `E363`, `E369`, `E372`: `design` in `docs/elements/ledger.md` (`:599`, `:616`,
`:622`, `:625`), SPECs audited, unbuilt. `ck-fn` is on no shipping path until
`enforcement/N8` (`docs/banks/verification.md:814-815`).

## 3. The delta

One reading is missing: an equivalence over registers that the tie table already implies,
`x ≡ y` iff `x = y`, or `x ~ len(p)` and `y ~ len(p)` for one register `p` whose file type is
not `Bbuf`, closed transitively. The closure is needed because a register can carry two
ties: F3 ties `i-bnew p n`'s size register to `p` (`LE64.md:425`) where F2 may already have
tied `n` to `q` (`:424`), so `x ~ len(p)`, `n ~ len(p)`, `n ~ len(q)` and `y ~ len(q)` give
`x = n = y` with no subject shared by `x` and `y`. Nothing produces a new fact or a new tie; the delta is the three identity matches
of §2b and the seat meet in `ck-args` reading keys through it. Measured consequences: D9
rewritten; a carried `E363` seat `(s-lt, k)` naming a `tt-len` position met by a caller that
guarded against another tie to the same cell; `E372`'s F7q met where the record names one
tie and the seat substitutes another; K re-keying a fact whose key is not passed but a
register equal to it is.

**Verdict:** a delta, small, in the trusted checker.

## 4. The shapes

Each shape is costed on the checker's lines, what joins the trusted base, and what it
forbids.

**Shape U, union-find at the tie.** F2, F2s, F3 and F6, installing `d ~ len(p)` where a live
tie `r ~ len(p)` exists, enter `d = r` as a class edge, G2's alias generalized
(`E363 SPEC:210-213`); every reader resolves a register to its class root. *Costs:* a
second table beside the ties, and F8 must re-root a class whose root is redefined, since
C3's rule (drop the alias) would split `d` from a third member `e` that still equals it.
About 45 trusted lines. *Forbids:* nothing more than Shape R; it stores what Shape R
computes. The classes it builds are exactly the components of the tie table that Shape R
reads, since ties are the only source, so the structure buys no reach.

**Shape R, a canonical representative per class, read from the tie table.** No new
state. `tck-rep x` answers the least register of `x`'s class: the registers reached from
`x` by joining, until nothing is added, any two registers tied to one subject `p` whose file
type is not `Bbuf` (§3's closure); `x` itself where it holds no such tie. The closure runs
over the tie table at one instruction, a few entries. Every identity match reads through it: `ck-args`
maps the held and the seat `Constraint`'s symbolic keys through `tck-rep` before `entails`;
M1 compares `tck-rep` of the atom's key with `tck-rep` of the argument; F7q compares
operands the same way. An aliased ghost resolves through G2's alias first, then `tck-rep`.
Kills need nothing: F8 already drops the ties, so the next read sees the smaller class.
*Costs:* about 33 trusted lines (`tck-rep` 20, the closure 8 of them; the key map 6,
`ck-args` 3, M1 2, F7q 2) and a scan of the tie table per key read, repeated until the
class stops growing, over a table of a few entries per function.
*Forbids:* equating two ties to one `Bbuf`; equating through anything but a tie.
Go's `prove` takes this shape for slice lengths: GOPROVE:1436 "// Set all len Values for the
same slice as equal in the poset.", keyed on the slice's value id with the first `OpSliceLen`
as representative (`GOPROVE:1432-1442`; pinned under FD-234, `records/findings.md:6705`).

**Shape M, at the comparison, in M1 and the slice seat alone.** Widen M1 to accept an
argument tied to the same subject as the atom's key, and give `ck-args` a fallback that,
where `entails` fails a symbolic atom `(op, x)`, searches the held facts for `(op, y)` with
`x` and `y` tied to one `p`. *Costs:* about 20 trusted lines. *Forbids:* nothing at the slice
seat, and leaves F7q and K matching by identity, so a guard outlined by `E372` loses the
equality at the block that `ck-args` grants at a direct call. Two rules for one value inside
one checker is the drift `CLAUDE.md`'s preface names for doctrine; here it is a verdict
that depends on whether a call crosses an outline.

**Shape L, a named limit.** D9 stays kept on `order`; the bank's §5 item 8 stays. *Costs:*
none in the compiler. *Forbids:* every proof of the 25 candidate sites of §2e that rests on
two reads, and leaves `E369`'s S.6 candidate search, about a third of its 70 lines
(`E369 SPEC:265`), choosing among registers that hold one value.

**Prior art.** Go equates every length of one slice in the `prove` poset before any check
is removed (GOPROVE:1436, above). eBPF links registers by an id given at a register copy:
LXBPFVERC:4538 "/* Ensure that src_reg has a valid ID that will be copied to", and on a
compare LXBPFVERC:15302 "/* For all R in linked_regs, copy known_reg range into R", Shape U
at the producing instruction, covering copies alone (FD-214 cites the same pin,
`records/findings.md:6262`). In-tree, `E363`'s G2 alias is the same reading at the ghost
seats (`E363 SPEC:211-213`). Queries "congruence", "union-find", "representative" and
"equat" over `records/findings.md` and the `LE64`, `LE68`, `LE72`, `LE76` designs returned
nothing beyond `LE72.md:460`, the limit itself; Click's GVN stays unpinned
(`records/findings.md:5755`), and is not needed: Shape R equates by the tie, which the
checker already proves, where GVN equates by recomputation.

## 5. The call

**Shape R.** Reason: it is the only shape that reaches every identity match from one
function, so the equality holds the same at a direct call, a carried seat, a jump, a
return and an outlined block; it adds no state, so F8 maintains it with no new kill; and it
is the precedent of both Go's `prove` and the tree's own G2 alias. Shape U stores the same
classes at a higher cost, Shape M splits the verdict at an outline, Shape L leaves a
measured shape unproved for a rule of about 33 lines.

| # | decision | disposition |
|---|---|---|
| 1 | Where the equality lives | RESOLVED, Shape R, read through `tck-rep` at every identity match (§4) |
| 2 | Which subjects | RESOLVED: every tie source but `Bbuf`, whose length word `bbuf-used` lowers to a write (`lower.chiral:240`) and whose tie `E346` question 9 reads as an upper bound (`LE64.md:382`, question 9) |
| 3 | The representative | RESOLVED: the least register of the class, the class closed transitively over shared subjects because a register can hold two ties (F3 over a register F2 already tied, `LE64.md:424-425`; §3), as Go's poset closes its length equalities, GOPROVE:1437 "// The poset handles transitive relations, so Values related to"; only equality of representatives is read, so any total choice over the class gives the same verdicts, and the least is deterministic |
| 4 | Soundness | RESOLVED: each tie holds the word at offset 0 of its subject and each register holds one value, so two registers joined by a chain of ties hold one value. A non-`Bbuf` word is written once, at allocation (§2c); after it a length word moves only by `bbuf-used`'s store (a `Bbuf`, excluded) or by a write below index 0, which `LE64` questions 4 and 9 leave to `(cat B)` code (`LE64.md:377`, `:382`), the boundary `E346`'s own ties take. The exclusion reads the subject's file type, and the one retype of a `Bbuf` cell to `tt-bytes` is the seal's exit (`lib/lowering/compile-back.chiral:70`), which in lowered code follows every `bbuf-used` on that cell, since no `Bbuf` outlives its block (`lib/memory/buf.chiral:9-13`). F8 drops a tie at any redefinition of either side; a verdict under `tck-rep` is one the walk would reach had the call passed the guard's own register |
| 5 | Monotonicity, for `E363`'s S (`E363 SPEC:80`) | RESOLVED: fewer ties give a finer equivalence, so every verdict that fails under the held facts fails under fewer; no rule reads a tie's absence |
| 6 | The walk stays one pass (`records/author-calls.md:775`) | RESOLVED: `tck-rep` reads the state at one instruction; no fixpoint, no second walk |
| 7 | Trusted-base growth | RESOLVED: about 33 lines join `check.chiral`, as `E369`'s F2s, M1 and J1 joined it (`E369 SPEC:268-269`); an equality used in a verdict cannot sit outside the checker |
| 8 | M1's justification | RESOLVED: M1 stays identity, of representatives; FD-234's ask was identity and the forward path, never an inferred direction (`E369 SPEC:126-130`), and `tck-rep` maps keys and never a `SymOp`, so D11 and D12 do not move |
| 9 | Equality beyond ties: an `=i` guard, a register copy, two registers holding one cell | RESOLVED as a named limit of this element: no tie, no equality, and the call keeps its check, `records/author-calls.md:98` (D)'s shed only where the language proves it. The lowering binds a `let` to the value's own register (`lib/lowering/upper/lower.chiral:311-313`), so copies are rare; no row is opened (residue R5) |
| 10 | One element, or folded into `E369` by revisit | RESOLVED, one element: the rule reaches `E363`'s carried seats and `E372`'s F7q and K, past `E369`'s scope, and `E369`'s audited SPEC builds first (§6) |

No NEEDS-AUTHOR.

### What changes in `E369` and `E372`

- **`E369`**, at this element's build, which follows `E369` step 2:
  - D9 (`E369 SPEC:331`) moves from "kept, `order`" to rewritten, `ck-fn` admits, the run
    prints the slice; its mutant becomes this element's MR1 (`tck-rep` unread: kept,
    `order`).
  - MS4 (`:88`, `:331`) retires: under `tck-rep` every tied candidate gives the same verdict
    at every seat, so no row can kill it.
  - §2's S.6 row (`:88`) collapses: S.6 passes `j` where `j` is tied, else the least tied
    register at or above 0; the search for a candidate under which every seat meets goes.
  - §2's M1 row (`:91`) reads "the argument's own register, or one `tck-rep` maps to the same
    representative".
  - §5's "two registers tied to one length read as equal (D9 pins it)" (`:362-363`) leaves the
    deliberately-unbuilt list.
  - The census pin `tools/test/samples/e369/census.tsv` and every corpus ELF holding a
    D9-shaped call move: such a call now names `nb-bslice-in`.
  - P1 to P6, D1 to D8, D10 to D12, R5, PN1, U1 to U3, X1, X2 hold. D5 holds because `n` is
    tied to `len(c)`, another subject.
- **`E372`**: no existing row moves. PQ4, RQ4a, PK3a and PK6 (`E372 SPEC:278`, `:302`,
  `:305`) hold one tie each. F7q and K's projection gain the `tck-rep` read: two rows are
  added (a record naming `n` met at a seat substituting `m`; a fact keyed `n` re-keyed to the
  position passing `m`), and K's `unprojectable` count in `tools/test/samples/e372/census.tsv`
  falls where the corpus holds such a block. If `E372` step 2 lands after this element, its
  SPEC carries both reads; if before, this element's SPEC does.
- **`E363`**: S's weakening keeps a carried seat `(s-lt, k)` at a `tt-len` position where the
  caller guarded against a second tie to the same cell, so Phase 164's census lines move
  where the corpus holds one. No `E363` row is written against two ties.

### The position sweep

The position is an index into a table, [[banks/attack-position]] Shard 6, swept across
`LE64`, `LE68`, `LE72` and `LE76` and read in [[banks/bounds]] §3. The classes this rule
touches:

| class | CWE | today | how Shape R holds it |
|---|---|---|---|
| an unsound range transfer, or a fact re-keyed to the wrong position | 190 | gate: `E275`'s rules; re-key mutants in `E363` and `E372` (`docs/banks/bounds.md` §3 table) | type: `tck-rep` equates only registers joined by ties to one non-`Bbuf` subject register, closed transitively; MR4 (ties to two unjoined cells equated) and MR5 (`Bbuf` equated) are run mutants, and MR6 (the closure dropped) pins the join |
| a read or write past either end | 125, 787 | type: the access below the tied length (`LE64.md:458`) | unchanged: A2 already takes any tie; a seat met under `tck-rep` is met by a value equal to the one the guard compared |
| a fact outliving its register | 367 | type: F8 kills a fact or tie naming a redefined register (`LE64.md:430`) | type: `tck-rep` reads the tie table after F8, so a killed tie equates nothing; row MR-K |
| a fact a callee assumes that some caller never proved | 345, 20 | type: F7 at every call; `ck-fn` re-checks the settled image | type: F7 meets the seat through `tck-rep`, which is inside `ck-fn`; S.6 and K stay untrusted proposers |
| a precondition weakened to admit a caller | 345 | construction: S.3p pins a library seat (`E369 SPEC:50-56`) | unchanged |
| an off-by-one at the bound | 193 | type: `(s-lt, r)` only on the `<i` branch | unchanged: `tck-rep` maps a key and never its `SymOp` |

No class lacks an answer, and none is new to [[bug-classes]].

## 6. The mint packet

- **Elements:** one. `tck-rep` and its four readers constrain each other: a reader left out
  is Shape M's split.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **Two ties to one subject's length read as one value**: ck-fn's walk reads two registers each tied to the length of one subject register, whose length word no checked instruction writes after allocation (every tie source but Bbuf), as one value through tck-rep, the least register joined to it by ties to one such subject, the join closed transitively since F3 can tie one register to two cells; ck-args maps held and seat symbolic keys through it before entails, M1 compares representatives, E372's F7q matches a comparison record's operands by representative and K re-keys a fact to a position passing an equal register; no fact or tie is produced; F8's kills maintain it; E369's D9 becomes a proved row and S.6's candidate search collapses | law | Go's prove equating every length of one slice in its poset (GOPROVE); eBPF's linked scalar ids (LXBPFVERC); E363's G2 alias; FD-214, FD-234 | published-pattern | records/author-calls.md:98's shed half where the walk proved a bound on one length read and the call passes another of the same subject: E369's row D9 enters the check-free entry, and a carried or outlined seat naming a length position meets a caller guarded on a second read; nothing the kernel accepted is refused (:762). Designed by lowering-and-emit/LE78 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Ties read as one value: tck-rep in check.chiral (least register joined by ties to one non-Bbuf subject, closed transitively), read by ck-args before entails, by M1 and by F7q; K's projection in settle.chiral re-keying through it; S.6's candidate search reduced to j-if-tied, else the least tied register | lowering-and-emit/LE78, E346, E369, E372, records/author-calls.md:98, :762, :775 | SH |`
- **The gate**, rows added to `E369`'s Phase 168 (`tools/test/slice-entry.sh`), hand-built
  rows through its subject's `check` and `settle`, end-to-end fixtures under the promoted
  compiler; every row but the image rows carries a run mutant:
  - **Proved:** D9 re-pinned rewritten, run prints the slice, mutant MR1 `tck-rep` unread:
    kept, `order`. A carried seat: callee `(p tt-bytes) (n tt-len 0) (i (s-lt, 1))`, caller
    guarding `i <i n1` and passing `n2`, both `blen p`: accepted; MR1: refused, or S weakens
    the seat and the census moves. A join through a register tied to two cells: `w` and `n`
    from `(blen q)`, then `i-bnew p n` (F3 ties `n` to `p` as well), `m` from `(blen p)`, `i`
    guarded `i <i w`, a call at `(c tt-bytes) (k tt-len 0) (i (s-lt, 1))` passing `p`, `m`,
    `i`: accepted, `m` and `w` joined through `n`; MR6 `tck-rep` reading one subject per
    register, the closure dropped: refused at F7 (`m` resolves to `n`, `w` to `w`).
  - **Refused or kept:** two ties to two cells: `bslice b i j` under `(<=i 0 i)`,
    `(<=i i j)`, `(<=i j n)` with `n` from `(blen c)`, `c` longer than `b`, and a register
    `m` from `(blen b)` in scope; `j` at run time between `len b` and `len c`: kept, `end`,
    the run exits 70; MR4 `tck-rep` ignoring the subject: rewritten, `ck-fn` sharing the
    mutant admits, the run reads past `b` and exits 0. `Bbuf`: `r1 = blen p`, `i <i r1`,
    `bbuf-used` shrinks `p`, `r2 = blen p`, a call at `(p Bbuf) (n tt-len 0) (i (s-lt, 1))`
    passing `r2`: refused at F7; MR5 `tck-rep` admitting `Bbuf`: accepted. MR-K: D9's
    pattern over `bslice` with `n` from `(blen b)`; after the guards, `b` redefined by a
    smaller `i-bnew`, `m` read from `(blen b)` and the call `bslice b k m`, so `k`'s `(s-le, n)` survives and `n`'s tie
    dies at `b`'s redefinition (F8, cell side): kept, `order`, and with `k` between the two
    lengths the run exits 70 on `order`; `E346`'s cell-side tie-kill mutant (its row R7,
    `E346 SPEC:372-373`, `:408-409`): rewritten, `ck-fn` sharing the mutant admits, the run
    no longer exits 70. Redefining `n` itself would kill `k`'s fact by F8 and leave the row
    unmoved by the tie kill.
  - **Rows for `E372`'s reads**, in Phase 170 (`tools/test/outline-facts.sh`) once it exists:
    a record `(<i, i, n)` met at a `tt-cmp` seat whose operands substitute to `i` and `m`,
    `n` and `m` tied to `len(b)`: accepted; MR3 F7q by identity: refused. A guard
    `(<i i n)` in a non-tail case whose block is passed `m` and not `n`: the access proved;
    MR2 K re-keying by identity: `unprojectable`, demoted.
  - **Retired:** `E369`'s MS4, an equivalent mutant under `tck-rep`.
  - **Image rows:** every corpus ELF byte-identical to the base except rows holding a call
    this rule rewrites, each listed with its count; `e369/census.tsv` re-pinned; the
    self-compile converges at `C2 == C3`.
- **Size:** about 33 lines into the trusted `check.chiral` (`tck-rep` 20, the closure 8 of
  them; the key map 6, `ck-args` 3, M1 2, F7q 2); `settle.chiral` about minus 15 net (S.6's search removed, about
  20, against K's re-key through `tck-rep`, about 5); fixtures and rows about 140. Basis:
  `E369`'s step 2 sizes, F2s, M1 and J1 at 30 and S.6 with its order at 70
  (`E369 SPEC:265-266`), and `E372`'s F7q at 25 (`E372 SPEC:204`).
- **Files:** `lib/lowering/tal/check.chiral`, `lib/lowering/settle.chiral`,
  `tools/test/slice-entry.sh` and its gate program and subject, `tools/test/samples/e369/`,
  `tools/test/outline-facts.sh` and `tools/test/samples/e372/` where `E372` has landed;
  Phases 25, 58, 61 and 164 re-pinned where they move.
- **Blocking condition:** for the mint, none beyond the row's (`E369` specced, met). For the
  build: `E369` step 2 (F2s, M1, S.6, the census), so `E346`, `E363` and `enforcement/N8`
  beneath it; `E372` step 2 for the F7q and K rows, whichever lands second carrying them.

## Residue for the orchestrating session

- **R1.** A defect in `E369`'s SPEC, for a `revisit` with this file as trigger: under
  `E369` as written, D9's mutant MS4 does not move D9 (§2d). Seat `i`'s `(s-le, 2)`
  substitutes to `m` under every candidate, so the first failing bound is `order` under
  both orders, against `E369 SPEC:88` ("with `r` the guard's register the end seat fails")
  and `:331`'s "kept, `end`". Phase 168 fails on a surviving mutant at `E369`'s own build,
  which precedes this element. By reading; unverified by a run. The DESIGN audit of
  2026-11-19 re-read `E369 SPEC:51`, `:88` and `:331` and concurs: seat `i` precedes seat
  `j`, its `(s-le, 2)` substitutes to `m` whichever candidate fills position 3, and S.6
  records the first candidate's first failing seat, so MS4's ascending order records
  `order` as the unmutated order does.
- **R2.** The roster cell at `docs/arcs/lowering-and-emit-arc.md:719` moves `open` to
  `designed`.
- **R3.** `docs/banks/bounds.md` §5 item 8 (`:221-223`) reads "with no row to lift it"; it
  can name this row, and Shard B or I can point at it.
- **R4.** FD-234 pins GOPROVE and does not quote `GOPROVE:1432-1442`, the length equating;
  an append to `records/findings.md` quoting it, with LXBPFVERC's linked ids, would give §4's
  prior art an FD row of its own.
- **R5.** Equality from an `=i` guard, a register copy, or two registers holding one cell
  stays unread (§5 decision 9). No row opened; if wanted, it is a `lowering-and-emit` row
  beside this one.
- **R6.** A note for `E372`'s SPEC and `E363`'s revisit in flight: F7q, K's projection and
  S's census read through `tck-rep` once this element builds (§5).

⚑ *2026-11-19, from `E369`'s revisit (LE-29): `E369`'s D9 is now two rows. D9a is the old shape (kept on `order`), and this design's §2d table and change list mean D9a where they say D9; D9b passes `m` unmutated and `n` under MS4. `E377`'s SPEC reads D9a and D9b separately.*
