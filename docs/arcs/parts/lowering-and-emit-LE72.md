---
row: lowering-and-emit/LE72
arc: lowering-and-emit
title: a `str-sub` or `bslice` call the lower checker proves in range enters a slice entry with no internal range check, and the checked entry stays for every other call
kind: law
origin: new
req: 4
status: draft
updated: 2026-11-19
---

# lowering-and-emit/LE72: a proved slice call enters a check-free entry

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `951c14a3`, 2026-11-19. Every `lib/` line below was read with
`git show HEAD:<path>`; none of the cited `lib/` files differs from HEAD in the
working tree. `E176`, `E346` and `E363` are minted with SPECs audited and
unbuilt; `nb-bounds-fail`, `E176`'s fail routine, is absent from `lib/` (grep,
2026-11-19). `LE56` is designed and blocked on `records/author-calls.md:788`.
Paths stand under `lib/lowering/tal/`; `E330` moves them to
`lib/lowering/lower/`.

## 1. The obligation

- **The row:** a `str-sub` or `bslice` call whose three bounds (start
  `0 <= i`, order `i <= j`, end `j <= len s`) the lower checker proves at the
  call is lowered to a library entry that performs no range check, and every
  call the checker does not prove keeps the checked entry `E176` builds. The
  choice of entry is a claim that the call is in range; this row makes that
  claim name `ck-fn`'s verdict at the call, and makes removing a check
  impossible for any call that verdict does not cover.
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state
  claim over one of this arc's elements names code that says what the claim
  says" (`docs/arcs/lowering-and-emit-arc.md:204`), as `LE68` serves it for a
  `bx-proved` mark (`docs/arcs/parts/lowering-and-emit-LE68.md:40-46`). The
  roster cell reads 4 (`docs/arcs/lowering-and-emit-arc.md:713`).
- **Rulings:** `records/author-calls.md:97`, *"E: trap"*, the checked entry;
  `:98` (D), a site "sheds its check only where the language proves the index
  in range (`enforcement/N18` to `N22`)"; `:762`, the pattern for what cannot be
  proved, a trap, a census residue, the check discharged where proved,
  "Nothing is refused outright", with the author's direction the same day that
  these traps "need to be easy to produce and be proved in one place"; `:775`,
  the checker stays one forward walk. `:796` is unreviewed and is not settled
  here (§5 question 6).
- **Goal:** [[goals/self-hosting]], through the arc.

## 2. What the tree holds

### The banks

No bank refracts the bounds class whole. Its shards are rows in two arcs and
three banks hold parts of it; residue R2 names the bank owed.

- [[banks/text]] shard A is the byte and string floor, `str-sub`, `bslice`,
  `bget` among it, built, with "`str-sub` is unclamped, E176"
  (`docs/banks/text.md:47`).
- [[banks/attack-position]] Shard 6, the index into a table, is swept
  (`docs/banks/attack-position.md:131-134`); `LE64` §5b and `LE68` §5b answer it
  for the lower checker (`docs/arcs/parts/lowering-and-emit-LE68.md:505-536`).
  §5b below copies its classes and adds the ones a removed check brings.
- [[banks/erasure]]: "a refinement lowers as its base" (`docs/banks/erasure.md:80`),
  the drop `E363` undoes for signature seats.

### The checked entry, today and as specced

| piece | where | what it does |
|---|---|---|
| the two surface names | `lib/prelude/prelude.chiral:83`, `:98` | `(extern str-sub (-> Str I64 I64 Str))`, `(extern bslice (-> Bytes I64 I64 Bytes))`, unrefined |
| one routine for both | `erase.chiral:161` | `prim2lib-table` maps `"str-sub"` and `"bslice"` to `"nb-bslice"` |
| the routine today | `bytes.chiral:128-161` | `nb-bslice-t` clamps `j < i` to the empty slice and checks nothing else; "j > len still faults" (`:131`). Its comment demands every edit be built to gen3 (`:134-146`) |
| the copy it calls | `bytes.chiral:59-77` | `nb-copy-t(dst, src, doff, soff, n)`, a byte loop of `ti-bget` and `ti-bput` with no check |
| the routine as specced | `docs/elements/specs/E176-str-sub-bounds-SPEC.md:18-31` | `i < 0`, `j < i` or `j > len` ends the process with status 70 and one line naming the bound, through `nb-bounds-fail`; in-range requests return today's slice |
| hand callers | `sys.chiral:1979`, `:1987`, `:2374` | three `ti-call ... "nb-bslice"` sites in the hand library, below every check |
| the length prims | `prelude.chiral:78`, `:96`; `erase.chiral:276-279`, `:159` | `erase-prim` lowers `str-len` and `blen` both to the inline `n-blen` before the table is read; the table's rows route both to `nb-blen` |
| the label set at emit | `lib/lowering/compile-emit.chiral:453-476` | the image is `native-lib`, `link-lib`, `buf-lib` on use and the object, as `TIFn`s; `native-lib` is linked whole, E204 refuses a `native-lib` routine calling outside it (`:362-367`, `:455`), and a program def named like a linked label is refused (`:464-465`) |
| the labels a `TIFn` names | `lib/lowering/tal/ir.chiral:26-27`, `:60-77` | `ti-call` and `ti-calln` alone carry a label; no form loads one as a value, and the Mach calls only by label (`docs/arcs/parts/lowering-and-emit-LE54.md:74`) |
| an unknown prim | `erase.chiral:280-282` | a prim outside `prim2lib-table` and the crossings is refused, "prim not in native subset" |
| Str and Bytes at the floor | `lib/lowering/tal/ssa.chiral:22`; `check.chiral:72` | two `TalTy` constructors; `tal-ty=?` meets `tt-str` with `tt-str` and `tt-word` alone. `LE56`'s connector J reads them as one cell (`docs/arcs/parts/lowering-and-emit-LE56.md:427-429`) |

### What proves a call, as specced

- **The lower walk** (`E346`, design `docs/arcs/parts/lowering-and-emit-LE64.md:421-433`).
  `tt-rng` and `tt-len` seats; `tt-len k` only at a parameter whose position `k`
  holds `tt-bytes` or a carrier, and no `tt-len` result
  (`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md:210-213`). F2
  ties `d ~ len(p)` at `i-blen` and a typed `i-prim "blen"` alone, over
  `tt-bytes` or a carrier; a `tt-word` source makes no tie (`LE64.md:424`). F5
  records a comparison's facts on its branches, `c-sym-atom` against a
  non-constant register (`:427`). F7 meets each call argument by `tal-sub?`,
  "a `tt-len k` argument must be tied to the caller's argument at `k`" (`:429`).
  The symbolic meet is `refine.chiral`'s `entails`, whose symbolic half is a
  syntactic subset (`lib/typing/refine.chiral:86-89`, `:93-103`), so a fact
  `(s-lt, r)` does not meet a seat `(s-le, r)`.
- **The carried facts and the settle step** (`E363`, design `LE68.md:363-504`).
  S, between `opt-tfns` and `filter-erasable`, proposes every access proved,
  weakens "each failed atom of a callee parameter, a result and a constructor
  field" until a round weakens nothing, and keeps a mark only where the last
  walk accepted it (`docs/elements/specs/E363-upper-refinements-carried-into-lowered-SPEC.md:248-254`);
  `ck-fn` then checks the settled image on the shipping path through
  `enforcement/N8`. `LE68`'s question 15 hands this row "a proved call into a
  checking library routine": "the shed is a library entry with refined
  parameters and no internal check, which needs `N18`'s carrier, `LE56`'s typed
  library and `E176`" (`LE68.md:358`). Its T1 re-keys a symbolic fact to a
  lowered position and drops one naming no binder (`LE68.md:426`).
- **The typed library** (`LE56`, designed). A block is admitted by B1 to B9;
  B5, "`ck-fn` accepts the block under the image's environment"; B6, the label
  is "no compiler-known name", so "a program cannot stand in for a library
  routine" (`LE56.md:413-414`). J joins each `prim2lib-table` row's upper type
  to its block (`:421-431`); `E346`'s SPEC refuses a `tt-rng` or `tt-len` on a
  block J binds to an upper name (`E346 SPEC:298`).
- **The upper carrier.** `enforcement/N18` is designed; its element is owed
  behind `enforcement/N22`, open with no design, and would refine the three
  externs (`docs/arcs/parts/enforcement-N18.md:700-760`). A fact naming
  `(str-len s)` is a saturated application, `N22`'s operand, which keys to no
  lowered position, so `LE68`'s T1 as written drops it.

### `bget`

`(extern bget (-> Bytes I64 I64))` (`prelude.chiral:97`) reaches no library
entry once `E363` lands: `LE68`'s question 10 lowers it to `i-bget`, the node
the prim already erases to (`LE68.md:86`, `:353`), and its question 6 leaves an
unproved access `bx-open`, "before `N19` it accesses as today, after `N19` it
traps" (`LE68.md:349`). `E176`'s SPEC names `bget`'s inline read
`diagnostics/L7` among its non-goals (`E176 SPEC:41-50`).

### The consumers, counted

`records/bounds-census.md:20`: 433 sites, C1 80, C2 327, C3 26, 302 `str-sub`
and 131 `bslice`; the compiler's reach C1 8, C2 26, C3 1 (`:42-48`). Counted
2026-11-19 from `tools/bounds-census/census.tsv`'s text column by pattern, the
subject's identity unchecked: 141 sites end at a `(str-len x)` application, 20
at a `(blen x)`, and 70 slice a `pack-u32` or `pack-u16` result, a cell whose
length is a constant no lowered signature states.

### Prior art

- **The checked entry is the guard and then the unchecked one.** Rust's `str`
  range index: `get` runs `check_range` and then
  `RUSTSTRIDX:266 "            Some(unsafe { &*self.get_unchecked(slice) })"`;
  `get_unchecked`'s precondition is
  `RUSTSTRIDX:215 "            ) => end >= start && end <= len,"`, held by
  the caller, ``RUSTSTRIDX:218 "        // SAFETY: the caller guarantees that `self` is in bounds of `slice`"``.
  Rust leaves that guarantee to an `unsafe` caller; this row puts it in a seat
  `ck-fn` meets at every call.
- **The precondition as a seat.** F\*'s slice,
  `FSTARSEQ:64 "val slice:  #a:Type -> s:seq a -> i:nat -> j:nat{i <= j && j <= length s} -> Tot (seq a)"`
  (FD-26), the three bounds of `records/bounds-census.md:5-6` in one type.
- **The check separated from the access, then proved.** DTAL,
  `DTAL:68 "access is separated from array bound checks and the type"` (FD-214).
- **A proof discharges a check and leaves the semantics.** SPARK's absence of
  run-time errors beside Ada's `Constraint_Error` (FD-40,
  `records/findings.md:642`); FD-63 counts the halting check as enforcement
  and the static proof as what adds that the check never fires.
- **Not found.** Queries over `records/findings.md` for "get_unchecked",
  "check elimination", "bounds check elim", "range check elim", "BCE" and
  "prove pass" match nothing beyond the rows above. A compiler choosing the
  unchecked twin by its own proof (Go's prove pass, HotSpot's range-check
  elimination) is unpinned: owed research, residue R9.

## 3. The delta

1. **No check-free entry exists.** `nb-bslice` is the one routine for both
   names (`erase.chiral:161`), and `E176` puts its three compares inside it.
2. **No seat states a slice's precondition.** The externs are unrefined
   (`prelude.chiral:83`, `:98`), and no library block declares
   `0 <= i <= j <= len s` at the lower level.
3. **No producer chooses an entry.** `str-sub` and `bslice` stay `i-prim`s to
   `erase`, which maps both names to one label.
4. **A failed seat would be weakened.** `E363`'s S weakens the failed atom of
   any callee parameter (`E363 SPEC:249-250`); on a library precondition that
   strips the guarantee the body relies on and admits every caller.
5. **Nothing confines the entry to checked callers.** `E1` judges proved
   marks; no judge says which functions may call a label whose body assumes
   its seats.
6. **The common bounds are unreadable to the walk.** F2 ties no `str-len`
   (`LE64.md:424`), the 141 sites ending at `(str-len x)` included; a `tt-str`
   subject meets no `tt-bytes` seat (`check.chiral:72`); a seat atom
   `(s-le, k)` whose substituted register is the argument itself, as at
   `j = len` with `j` the tied register or at `i = j` with one register for
   both, finds no `(s-le, r)` fact on `r`, since no rule installs one and the
   symbolic meet is a syntactic subset (`refine.chiral:86-89`).

Out of the delta, cited: a strict guard meeting a non-strict seat, since
`E346` installs `(s-le, r)` beside every `(s-lt, r)` at F5, F6, F9 and F11
(`LE64.md:436-438`, `E346 SPEC:87`, `:242-243`); the trap and its routine
(`E176`); the walk and its forms (`E346`); the carried facts and the settle step (`E363`); `ck-fn` on the
shipping path (`enforcement/N8`); the typed library (`LE56`); the upper
carrier (`N18`, `N22`); the instruction trap and its shed (`N19`, with
`LE68`'s marks).

**Verdict:** a real delta, items 1 to 6.

## 4. The shapes

Four forks the tree does not settle: how the two entries relate, how the
check-free entry's seat names the length, what selects the entry, and what a
call that fails the seat does.

### How the two entries relate

#### Shape R1: one body, the checked entry a caller of the check-free one
- **Form:** `nb-bslice-in` is the slice body, typed with the precondition at
  its seats. `nb-bslice` is `E176`'s three compares, each failing to
  `nb-bounds-fail`, then a call to `nb-bslice-in` with the length its end
  compare loaded. Rust's `get` over `get_unchecked`.
- **Costs:** one call on the checked path, or the emitter's tail form where
  it has one (unmeasured; §6 measures it).
- **Forbids:** a guard weaker than the precondition: `ck-fn` checks the
  checked entry's call into `nb-bslice-in` by F5's branch facts under B5, so a
  dropped or inverted compare refuses the block.

#### Shape R2: two bodies
- **Form:** `nb-bslice-in` a copy of `nb-bslice` with the compares removed.
- **Costs:** no extra call; a second body kept equal to the first by gate rows
  alone.
- **Forbids:** nothing R1 permits; permits two bodies that drift, against
  `:762`'s "proved in one place".

#### Shape R3: the guard inlined at each unproven call
- **Form:** the library holds `nb-bslice-in` alone; each unproven call site
  carries `E252`'s inline four-compare chain.
- **Costs:** code at each of up to 433 sites; reverses `E176`'s audited
  out-of-line routine (`E176 SPEC:37-40`), which would take a revisit; the three
  hand callers need their own guard.
- **Forbids:** nothing R1 permits.

### How the seat names the length

#### Shape K: a kept length parameter
- **Form:** `nb-bslice-in (b tt-bytes) (i [0, ∞) ∧ (s-le, 2)) (j (s-le, 3)) (n tt-len 0) -> tt-bytes`.
  The caller passes a register the walk already ties to `len(b)`.
- **Costs:** one argument register per proved call; no new form, since
  `tt-len` at a parameter and F7's tied argument are `E346`'s as specced.
- **Forbids:** a call whose caller holds no register tied to the subject's
  length. At the lower level that is every call the walk cannot prove anyway:
  no symbolic fact keys to a length except through a tied register.

#### Shape G: a ghost length
- **Form:** `n` a ghost seat carrying a tie to `len(b)`, made by a new
  ghost-length instruction and dropped by `erase`.
- **Costs:** a ghost seat with a tie and an instruction neither `E346` nor
  `E363` holds, and an equality between two registers tied to one length.
- **Forbids:** nothing K permits; saves one register move per proved call.

#### Shape N: no length in the seat
- **Form:** the check-free entry keeps its end compare and sheds the start and
  order compares.
- **Forbids:** the end check, the one that faults (`bytes.chiral:131`), so
  the row's subject.

### What selects the entry

#### Shape P: the settle step proposes, `ck-fn` decides
- **Form:** after S settles, one pass rewrites each `i-prim "str-sub"` or
  `"bslice"` whose arguments the last walk proves against `nb-bslice-in`'s
  seats, with a register tied to the subject's length, to an `i-call` of
  `nb-bslice-in`; `ck-fn` checks the settled image.
- **Costs:** one pass over the pool's calls.
- **Forbids:** nothing a sound check permits.

#### Shape D: the kernel's verdict selects
- **Form:** where `N18`'s check proved the call, the lowering writes the
  check-free call and nothing re-checks.
- **Forbids:** the check `LE68` refused to skip for an access (`LE68.md:263-267`),
  and removes a check on a claim no lower checker reads.

#### Shape U: only upper-proved calls proposed
- **Form:** P restricted to calls `N18` proved.
- **Forbids:** every call proved by a local guard alone; the same soundness
  as P over a subset, and it waits on `N18` and `N22`.

### What a call that fails the seat does

#### Shape S-d: demote the call, the seat pinned
- **Form:** a declared library seat is pinned: S never weakens it, and a call
  failing it keeps the checked entry.
- **Forbids:** nothing a sound check permits.

#### Shape S-w: weaken the seat as S weakens a carried one
- **Forbids:** the precondition itself: one unproven caller strips it and
  every call enters the body unchecked.

#### Shape S-r: refuse the compile
- **Forbids:** programs the kernel accepted, against `:762`; it applies
  `:796`'s option (a) at the lower level, beyond that call's subject.

## 5. The call

- **Chosen:** R1 with K, P and S-d. R1 holds the guard to the precondition by
  the checker that holds every other call, and keeps one body; R2 keeps two;
  R3 reverses an audited SPEC for code size. K uses `E346`'s forms as
  specced and costs one register move where G costs two minted elements new
  forms; N leaves the faulting check. P proposes every call, as `LE68`
  proposes every access (`LE68.md:353`), and proves a superset of U at the
  same soundness; D removes a check on an unread claim. S-d keeps the seat
  the body relies on; S-w voids it and S-r refuses accepted programs.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | How the entries relate | RESOLVED: R1 | `:762`, "proved in one place"; `RUSTSTRIDX:266`; B5 checks the checked entry's call (`LE56.md:413`) |
| 2 | How the seat names the length | RESOLVED: K | `tt-len` at a parameter and F7's tie (`E346 SPEC:210-213`, `LE64.md:429`); every lower proof of `j <= len s` passes through a tied register (F2, F3) |
| 3 | What selects | RESOLVED: P, after S's last round, before `ck-fn` | `LE68.md:353`'s reasoning; FD-175 §1, the producer untrusted, as `LE68` cites it (`LE68.md:176-178`); a rewrite changes no fact (the call's result type is the prim's), so it runs once after the fixpoint |
| 4 | A call failing the seat | RESOLVED: S-d; neither T8's and T9's basing nor S's step 3 touches a seat a library block declares (`E363 SPEC:249-253`) | the body assumes its seats under B5; `:762`, nothing refused outright |
| 5 | Does `bget` belong in this row | RESOLVED: no | it reaches no library entry: `i-bget` (`LE68.md:353`), its proved mark `LE68`'s, its trap and its shed `N19`'s under `:98` (D), its inline trap `diagnostics/L7` (`E176 SPEC:41-50`) |
| 6 | `records/author-calls.md:796`, an unprovable `str-sub`, `bslice` or `bget` refused or kept in a census residue | DEFERRED(`records/author-calls.md:796`, unreviewed) | the forms, the entries, P, S-d, the judge and the proved rows read the same under every option; the table below names what each changes |
| 7 | A `Str` subject at a `Bytes` seat | RESOLVED: at a call to `nb-bslice-in`, a `tt-str` argument meets the `tt-bytes` seat and the `tt-bytes` result meets a `tt-str` destination; F2 ties `str-len` over `tt-str` as `blen` over `tt-bytes` | J's one-cell reading for the same rewritten prim (`LE56.md:427-429`); `str-len` and `blen` erase to one inline `n-blen` (`erase.chiral:276-279`) and `str->bytes` to the identity (`erase.chiral:165`) |
| 8 | A strict guard at a non-strict seat, and a seat naming the argument itself | RESOLVED: the strict guard is `E346`'s, which installs `(s-le, r)` beside each `(s-lt, r)` (`LE64.md:436-438`, `E346 SPEC:87`); this row adds M1, at a seat atom `(s-le, k)` an argument register that is the substituted `k` itself meets it, and nothing else; `entails` stays as the kernel reads it | `x <= x` holds of every integer; the kernel's syntactic subset unchanged (`refine.chiral:86-103`); without M1 the `j = len` and `i = j` edges demote |
| 9 | A constant-length result (`pack-u32`, `pack-u16`, 70 sites) | ROSTER ROW OWED (residue R4) | `E346` refuses a `tt-len` result by design (`E346 SPEC:212`); such calls demote, the census naming "no tie" |
| 10 | The blocking condition | RESOLVED: `N18` is no blocker | P proves from the walk's own facts; `N18` and `N22` widen what reaches it. Residue R3 |
| 11 | `nb-copy`'s byte accesses once `N19` traps them | out of this row, a limit | they are the same body under both entries; proving `soff + n <= len(src)` needs a sum of two registers, a linear sum of atoms `E346` defers to `E41` at both levels (`LE64.md:379`). Residue R5 |
| 12 | Other caller-indexed routines (`nb-unpack32`, `nb-unpack16`, `nb-brepeat`, `nb-bover`, `str-find-from`'s routine) | out of this row | each takes R1's pair once its own trap lands (`diagnostics/L8`, `E302`, `E176 SPEC:41-50`). Residue R6 |
| 13 | Speculation past the caller's guard | DEFERRED(`records/author-calls.md:656`, unreviewed) | as `LE68`'s question 14 (`LE68.md:357`) |
| 14 | Order | RESOLVED: after `E176` (the checked entry and its routine), `LE56` built (both entries typed blocks, B5, J) and `E363` built (S, `N8`'s check, `E1`'s widened set) | R1 needs `ck-fn` over both blocks, and P needs S |
| 15 | Bytes moved | RESOLVED: at each proved call, the call target and one argument register; the checked path gains one call. Emission changes, so the agreement is `C2 == C3` with gen3 built | `bytes.chiral:134-146` |

**What `:796` changes.** Under every option the checked entry stays: its
callers include the hand library and every function `N8` leaves unchecked,
and Shape D is refused.

| option | the checked entry's lowered callers | the census | gate |
|---|---|---|---|
| (a) refuse | calls the kernel proved and the lower walk did not (`E363`'s incompleteness), and callers outside `ck-fn` | each demoted call is a lower-walk gap, owner this element | an unproven fixture is `N18`'s refuse row, absent here |
| (b) residue | the same, plus every call the kernel did not prove | split per call: upper-unproved (the `E314` census row and its owner) or lower-demoted (this element) | the unproven fixture is a demoted row here |
| (c) (b), then (a) | (b)'s set, shrinking to (a)'s once `E314`'s residue reaches zero | as (b), then as (a) | as (b), then as (a) |

Before `N18` builds, every option leaves the externs unrefined, and P proves
from local facts alone.

No question is the author's.

### 5a. The design, specified

**Forms.** No new `TalTy` or `Instr`. `nb-bslice-in` is a typed library block
under `LE56`:

```
nb-bslice-in (b : tt-bytes) (i : tt-rng [0, +inf) (s-le, 2))
             (j : tt-rng (s-le, 3)) (n : tt-len 0) -> tt-bytes
```

Its body is today's in-range path of `nb-bslice-t` (`bytes.chiral:156-159`):
`j - i`, `i-bnew`, `nb-copy`, return; it never reads `n`. `nb-bslice` is
`E176`'s compares in its order, then `i-call nb-bslice-in (b i j n)` with the
`n` its end compare read by `i-blen`. Neither label is bound to an upper name
by J: `prim2lib-table`'s two rows keep naming `nb-bslice`, and no row,
crossing or extern names `nb-bslice-in`. Both blocks sit in `native-lib`,
which E204 requires of a routine `nb-bslice` calls (`compile-emit.chiral:362-367`)
and which is linked whole, so a program def of that name is refused as a
duplicate (`:464-465`) and B6 refuses it to a program block. A program's
`(extern nb-bslice-in T)` reaches no label: `erase` refuses a prim outside the
table and the crossings (`erase.chiral:280-282`), and J lowers a program's
extern only where it names a program block (`LE56.md:424-425`).

**The walk**, beside `E346`'s and `E363`'s in `check.chiral`, each name
`tck-`-prefixed:

| rule | fact |
|---|---|
| F2s | a typed `i-prim d "str-len"` over `p` at `tt-str` gives `d ~ len(p)`, as F2 at `"blen"` over `tt-bytes` |
| M1 | at a seat atom `(s-le, k)`, an argument register that is itself the substituted `k` meets it (`x <= x`); a strict fact needs no rule, `E346` installing `(s-le, r)` beside `(s-lt, r)` |
| J1 | at an `i-call` of `nb-bslice-in`, a `tt-str` argument at position 0 meets `tt-bytes`, and the destination may be annotated `tt-str` |

**The settle step**, `E363`'s S in `settle.chiral`:

- **S.3p**: a seat a library block declares is pinned. T8's and T9's basing
  before the first round and step 3's weakening skip it
  (`E363 SPEC:249-253`); a call in the pool failing a pinned seat of
  `nb-bslice-in` is rewritten to `i-call d "nb-bslice" (s i j)`, its fourth
  argument dropped, and the census records it against the failed bound. No
  producer writes such a call before S.6, which runs after the fixpoint, so
  the pin guards the seat against every producer that is not S.6, and its
  gate row is a hand-built pool. The pin is not trusted: `ck-fn` meets a call
  into a library block against the seats of the block B5 admitted, never a
  copy S rewrote, so a weakening that reached one refuses the call and the
  compile fails closed.
- **S.6**, after step 5: for each `i-prim d op (s i j)`, `op` `"str-sub"` or
  `"bslice"`, in a function `N8` checks, read the last walk's state at the
  call; where some register `r` holds `r ~ len(s)` and `i`, `j`, `r` meet
  `nb-bslice-in`'s seats (F7, M1, J1), rewrite to
  `i-call d "nb-bslice-in" (s i j r)`. Record per function the calls rewritten,
  and each call kept with the first failing bound (start, order, end, no tie),
  keyed by def and ordinal as `census.tsv` keys its rows.

`ck-fn` then checks the settled image; a refusal at a rewritten call is a
defect of S.6 and fails the compile closed.

**Judge at emit**, U1, beside `E1` and the G-judge in `emit-elf-m`, over the
whole image (`compile-emit.chiral:453`), the library included: every
reference to the label `nb-bslice-in` is a `ti-call` from a function in `E1`'s
admitted set (`LE68`'s question 13) or from a block B5 admitted; a `ti-calln`
naming it, or a reference from any other function, is refused naming the
function. A `TIFn` holds no other form that names a label (`ir.chiral:60-77`).

### 5b. Position sweep

A slice indexes a cell: [[banks/attack-position]] Shard 6
(`docs/banks/attack-position.md:131-134`), with `LE68` §5b's rows
(`LE68.md:513-532`). Each class is answered for what this element adds; a class
`E346` or `E363` answers unchanged is cited to its row.

| class | CWE (`CVCWECSV`) | today at `file:line` | held by |
|---|---|---|---|
| an index not validated against its table | 129 (`:112`) | `nb-bslice` checks `j < i` alone (`bytes.chiral:150-154`) | gate: `E176`'s trap on every call S.6 does not rewrite; type: F7 at each rewritten call, `ck-fn` on the settled image |
| a range compared with no minimum | 839 (`:675`) | none | type: `i`'s seat floor `[0, +inf)`; refuse row at `i = -1` |
| a read or write past either end | 125 (`:108`), 787 (`:639`) | "j > len still faults" (`bytes.chiral:131`) | type: `j`'s seat `(s-le, n)` with `n ~ len(b)`; rows at `j = len` accepted and `j = len + 1` demoted, its run exiting 70 |
| an inverted range | 839 (`:675`) | clamped to empty (`bytes.chiral:150-154`) | type: `i`'s seat `(s-le, j)`; row at `i = j + 1` demoted, exiting 70 on `order` |
| off by one at the bound | 193 (`:168`) | none | type: the seat is `s-le` at `j`; a strict guard meets it by `E346`'s install alone, and M1 admits the substituted register itself and nothing wider; edge rows |
| an offset that wraps before the comparison | 190 (`:165`), 680 (`:578`) | none | construction: the seats compare registers with no sum; the body's `j - i` lies in `[0, len]` under the seats |
| a callee precondition some caller never proved | 345 (`:303`), 20 (`:12`) | none | type: F7 at every call into `nb-bslice-in`; `ck-fn` re-checks S.6's output |
| a check-free entry reached from code no checker read | 345 (`:303`) | none | gate: U1 over the whole image, the library and `buf-lib` included; construction: no J row, crossing or extern names the label, and the three hand callers stay on `nb-bslice` until B5 admits their blocks |
| the label named from a program | 345 (`:303`) | `erase` refuses an unknown prim (`erase.chiral:280-282`) | construction: a program's `(extern nb-bslice-in T)` lowers to nothing, since J binds a program's extern only to a program block (`LE56.md:424-425`) and B6 keeps library labels from program blocks; a program def of that name collides with `native-lib` (`compile-emit.chiral:464-465`); refuse row. An extern that did lower would be met by `ck-fn` as an `i-prim` at its base and pass U1, so this row rests on the construction |
| the label taken as a value | 345 (`:303`) | none | construction: a `TIFn` names a label only in `ti-call` and `ti-calln` (`ir.chiral:26-27`, `:60-77`), the Mach calls only by label (`LE54.md:74`), a function value is a defunctionalized tag dispatched by a direct call in an `$applyn` arm, and `nb-bslice-in` has no upper name for an arm to call; a prim is never a value (`prelude.chiral:80-82`), so a `str-sub` reached through a function value sits in a wrapper whose parameters T8 bases, and demotes; gate: U1 refuses a `ti-calln` |
| a (cat B) block reaching the entry | 345 (`:303`) | none | type: B5 runs `ck-fn` over every block, program blocks included, so F7 meets each of its calls into `nb-bslice-in` (`LE56.md:413`); U1 admits a block only where B5 did |
| a program supplying its own check-free entry | 345 (`:303`) | none | type: B6, a library label refused to a program block (`LE56.md:414`) |
| a precondition weakened to admit a caller | 345 (`:303`) | `E363`'s S weakens any failed callee seat (`E363 SPEC:249-250`) | construction: S.3p pins declared library seats; a mutant weakening one reddens the demoted row |
| a guard weaker than the precondition it guards | 129 (`:112`) | none | type: R1, `nb-bslice`'s call into `nb-bslice-in` checked by B5; a mutant dropping a compare is refused at admission |
| two bodies that drift | none pinned | none | construction: R1, one body |
| a length fact outliving a write to the length word | 367 (`:322`) | `bbuf-used` stores through slot `-1` (`lib/memory/buf.chiral:64`) | type: F8 kills a tie on its register's redefinition; no checked instruction writes a `tt-bytes` length word (`E346`'s B3, every `i-sput` index `lo >= 0`, `E346 SPEC:291-296`); `seal-bytes` consumes its `Bbuf` continuation before the cell is `Bytes` (`buf.chiral:68`); limit: a function `N8` leaves unchecked, which S.6 never rewrites; limit: once `LE56` lands, a `(cat B)` block's `i-rput` stores at a raw address with no length word skipped (`LE56.md:390-393`) and can move a length word under a live tie, between a caller's `i-blen` and its call; that store already reaches every byte the removed check guarded, B3 confines it to `(cat B)` (`LE56.md:411`), and `enforcement/N75`'s battery reads such blocks |
| a handle that is an integer at a cell's type | 843 (`:678`) | PRB-74 (`check.chiral:68-77`) | type: F2 and F2s make no tie from `tt-word` (`LE64.md:424`), so a wildcard subject is never rewritten; limit: a `tt-word` value passed into a parameter declared `tt-bytes` passes `ck-fn` (`LE56.md:475`) and is tied there to the word at its offset 0, the word `nb-bslice`'s end compare would read, so the check-free entry reads no byte the checked one would refuse on that cell; the wildcard's repair is `enforcement/N15` |
| `Str` met as `Bytes` | 843 (`:678`) | `str->bytes` is the identity (`erase.chiral:165`) | construction: one cell layout, J's reading (`LE56.md:427-429`); J1 applies it at one label |
| the kernel's proof trusted with no lower check | 345 (`:303`) | none | construction: Shape D refused; S.6 reads the walk alone |
| a slice read under speculation | 1342 (`:922`) | no barrier under `lib/lowering` | limit until `records/author-calls.md:656` (question 13); the rewrite removes the callee's branches and leaves the caller's guard |
| a secret index used as an address | 208 (`:182`) | none | limit: `LE64` §5b's row; the rewrite changes no index |

**For [[bug-classes]]**, three classes the register may lack: a precondition
weakened to admit a caller; a checked twin whose guard is weaker than its
unchecked twin's precondition; a check-free entry reached from code no checker
read.

## 6. The mint packet

- **Elements:** one. The entry, its seats, the pinned weakening, S.6 and U1
  constrain each other: a check-free entry with no pin loses its seat to S, a
  rewrite with no U1 can be called from unchecked code, and R1's checked entry
  is the first caller its own seats are tested against.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A proved slice call enters a check-free entry**: nb-bslice-in is the slice body as a typed library block whose seats state 0 <= i <= j <= len s (i at [0, +inf) and (s-le, j), j at (s-le, n), n a tt-len of the subject), and nb-bslice is E176's three compares followed by a call into it, so the checker holds the guard to the precondition; after E363's settle step a pass rewrites each str-sub or bslice call the last walk proves against those seats to call nb-bslice-in with a register tied to the subject's length, S never weakens a declared library seat, a failing call keeps the checked entry and the census names its bound, and a judge at emit admits a reference to the label only as a direct call from a function ck-fn admitted; F2 ties str-len, a register meets a non-strict seat naming itself, and a Str subject meets the Bytes seat by J's one-cell reading | law | Rust's str get over get_unchecked (RUSTSTRIDX); F*'s refined slice (FSTARSEQ); DTAL's separated check (DTAL); FD-26, FD-63, FD-175, FD-214 | published-pattern | records/author-calls.md:98's shed half for the slice routine: a call the language proves in range drops E176's check, every other call keeps it, and nothing the kernel accepted is refused (:762). Designed by lowering-and-emit/LE72 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Check-free slice entry: nb-bslice-in as a typed block with pinned seats and nb-bslice as E176's guard calling it (bytes.chiral under LE56); S.3p and S.6 in settle.chiral; F2s, M1, J1 in check.chiral; judge U1 at emit; a per-function census of rewritten and kept calls | lowering-and-emit/LE72, E176, E363, records/author-calls.md:98, :762 | SH |`
- **The gate**, a new phase numbered at SPEC, every judgment native, every
  row a run mutant:
  - **Proved rows** (rewritten, `ck-fn` admits, the run returns today's
    slice): a call guarded by `(<=i 0 i)`, `(<=i i j)` and `(<=i j (blen b))`;
    the same with `str-sub` and `(str-len s)` (F2s, J1); `(str-sub l k n)`
    with `n` let-bound to `(str-len l)` and `k` guarded `(<=i 0 k)` and
    `(<i k n)` (F2s, `E346`'s install, M1 at `j = n`); a strict end guard
    `(<i j r)` (`E346`'s install); the edges `j = len` with `j` the tied
    register and `i = j` with one register for both (M1).
  - **Demoted rows** (kept on `nb-bslice`, the census naming the bound): an
    unguarded call; `i = -1`; `i = j + 1`; `j = len + 1`, each run exiting 70
    with `E176`'s line; a call guarded against another cell's length; a slice
    of a `pack-u32` result (no tie); a call in a function `N8` leaves
    unchecked; a callee slicing at its carried seats with one unproven
    caller beside a proven one, S weakening the callee's seat and its slice
    kept; `(str-sub l k (str-len l))` guarded by a second `(str-len l)`
    application, two registers each tied to `len(l)`, kept on `order` (a
    limit: no rule equates two ties to one length).
  - **Refuse rows**, hand-built TFns through `ck-fn`, each naming its rule: a
    call to `nb-bslice-in` with `i` unproved non-negative, with `j` above `n`,
    with `n` tied to another cell, with a `tt-word` subject; an `nb-bslice`
    block whose `order` or `end` compare is dropped, refused at B5; a
    program block calling `nb-bslice-in` unguarded, refused at B5.
  - **Pin row:** a hand-built pool holding a direct `i-call` of
    `nb-bslice-in` with `i` unproved and `-1` at run time, run through S and `ck-fn`: S keeps the
    seat, rewrites the call to `nb-bslice`, and the run exits 70 on `start`.
  - **Image rows:** U1 refuses a reference to `nb-bslice-in` from a function
    outside the admitted set, from a hand-built `TIFn` handed to `emit-elf-m`
    outside every block B5 admitted, and a `ti-calln` naming it; a program declaring
    `(extern nb-bslice-in (-> Bytes I64 I64 I64 Bytes))` and calling it is
    refused before emit, and one defining a def of that name is refused as a
    duplicate label; the
    corpus of `tools/test/samples/e39/corpus.tsv` moves only at rewritten
    calls, each listed; the build rule converges at `C2 == C3`, gen3 built.
  - **Census:** per function rewritten and kept with the bound, for the
    corpus and the self-compile, joined to `census.tsv` by def and ordinal;
    under `:796` (b) the kept calls split into upper-unproved and
    lower-demoted. The self-compile's time and a slice loop's time measured
    before and after, no bar set (unrun here).
  - **Mutants:** S.3p dropped (S weakens the pin row's seat, `ck-fn` reading
    the admitted block refuses the call, the compile fails closed); `ck-fn`
    reading S's copy of a library seat with S.3p also dropped (the pin row
    compiles and its run exits 0 past the start); S.6 keeping a call the
    walk refused (`ck-fn` refuses, the compile fails closed); U1 admitting
    every function (the outside-the-set image row passes); F2s dropped (the
    `str-len` row demotes); M1 dropped (the `j = len` and `i = j` edges
    demote); M1 meeting any argument at an `(s-le, k)` atom (the `j = len + 1`
    row rewrites, `ck-fn` sharing the mutant admits it, and its run no
    longer exits 70); J1 dropped (the `str-sub` row
    demotes); `nb-bslice`'s
    end compare removed (B5 refuses); S.6 run in a function `N8` leaves
    unchecked (U1 refuses).
- **Size:** about 175 lines of compiler code: S.6 70 and S.3p 15 in
  `settle.chiral`; F2s, M1 and J1 30 in `check.chiral`; U1 30; the two blocks
  and R1's split 20 in `bytes.chiral` under `LE56`'s form; `erase` and the
  label set 10. The census about 50, outside the compiler. The gate about
  420: fixtures 200, judge and script 140, mutants 80. The basis: `E363`'s
  counts for its settle step (170), `E1` (10) and the G-judge (30)
  (`LE68.md:615-624`), and `nb-bslice-t` at 15 lines (`bytes.chiral:147-161`).
- **The trusted checker's growth:** F2s, M1, J1, U1 and a library block's
  seats read from its admitted text, about 65 lines. S.6, S.3p and the census
  stay outside: a wrong rewrite or a weakened library seat fails a seat at
  `ck-fn`, and a call U1 or `ck-fn` did not see never reaches bytes.
- **Steps**, each under the BUILD RULE: (1) the two blocks with R1's split,
  every call still on `nb-bslice`, the checked path's bytes moved by one
  call; (2) F2s, M1, J1, S.3p, S.6, U1 and the census, the proved calls
  moved. Both after `E176`, `LE56` built and `E363` built.
- **Residue**, for the orchestrating session:
  - **R1.** Discharged 2026-11-19: the roster cell reads 4
    (`docs/arcs/lowering-and-emit-arc.md:713`).
  - **R2.** A bank refracting the bounds class: `E176`, `E314`,
    `diagnostics/L7`, `L8`, `E302`, `enforcement/N18` to `N22`, `E346`, `E363`
    and this row, none of them reading the others from one place.
  - **R3.** Discharged 2026-11-19: the blocking condition reads `LE56`,
    `E176` and `E363` built (`docs/arcs/lowering-and-emit-arc.md:713`), as
    question 10 gives.
  - **R4.** A roster row owed: a library block's constant-length result
    (`pack-u32` 4 bytes, `pack-u16` 2), stated where `E346` refuses a `tt-len`
    result, so the 70 slices of such cells can prove.
  - **R5.** A note for `enforcement/N19`: `nb-copy`'s accesses, under both
    entries, need `soff + n <= len(src)`, a sum outside `E346`'s domain, so
    once `N19` traps open accesses the check-free entry still pays a trap per
    byte unless `E41`'s sum reaches the lower walk.
  - **R6.** A note for `diagnostics/L8` and `E302`: R1's pair applies to each
    caller-indexed routine once its trap lands.
  - **R7.** A note for `E363`: its S step 3 weakens every failed callee seat;
    once `LE56` puts library blocks under `ck-fn`, every declared library seat
    needs S.3p's pin, this element's included.
  - **R8.** A note for `enforcement/N22` and `E363`'s T1: a carried fact
    naming `(str-len s)` keys to no lowered position and is dropped, so an
    upper proof resting on a length atom reaches S.6 only where the caller
    re-derives it.
  - **R9.** Research owed: a compiler choosing the unchecked twin by its own
    proof (Go's prove pass, HotSpot's range-check elimination), pinned with an
    `FD` row against Shape P. ⚑ *2026-11-19: done, [[records/findings]] FD-234: no surveyed compiler checks its own removal (Go's prove, HotSpot C2's RCE, V8 before 2019); Go issue 34802 removed a needed check.*
  - **R10.** The three classes of §5b for [[bug-classes]].
- **Related:** [[arcs/lowering-and-emit-arc]] `LE56`, `LE64` (`E346`), `LE68`
  (`E363`), `LE71` (`E368`, element facts, which can feed an index this row
  then proves), `LE51` (`E330`); [[arcs/enforcement-arc]] `N8`, `N18`, `N19`,
  `N22`; [[arcs/diagnostics-arc]] `L5` (`E176`), `L6` (`E314`), `L7`, `L8`;
  `E252`; `records/findings.md` FD-26, FD-63, FD-175, FD-214;
  [[banks/text]], [[banks/attack-position]], [[banks/erasure]].

Every `E#` named here is minted. `LE56` is a row, designed and blocked on
`records/author-calls.md:788`; `N18`, `N19`, `N22`, `L7` and `L8` are rows.
