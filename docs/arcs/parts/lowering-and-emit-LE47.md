---
row: lowering-and-emit/LE47
arc: lowering-and-emit
title: the x64 encoder takes the word a satisfied comparison writes, and the tag a fused branch tests against, from `Bool`'s declaration, and the erase writes no built-in constructor's tag by number
kind: law
origin: new
req: 1
status: audited
updated: 2026-11-09
---

# lowering-and-emit/LE47: the x64 encoder reads `Bool`'s tags from its declaration

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Code read at `HEAD` `89697e03` in the working tree. Probes ran through
`bin/chirality` under its own 1024 MB containment, each under 2 s; the subjects
are kept at this session's scratchpad `le47/`. No compiler build, suite or
census ran.

## 1. The obligation

- **The row:** the encoder holds no constructor tag. The setcc a comparison
  writes and the jcc a fused compare-branch skips on are chosen from the tag of
  `Bool`'s `true` constructor, read at compile from the declaration the compiler
  holds for `Bool`, and the emit is refused, naming the declaration, unless `Bool`
  is exactly two nullary constructors, `true` and `false`. The one other literal
  built-in tag outside the hand libraries, the `Unit` a bound crossing writes in
  erase, is resolved through `Unit`'s declaration. A phase builds a generation
  with `Bool`'s constructors swapped in its declaration and its pin and reads
  every comparison right. The generation is built in two steps, because a
  compiler refuses a program whose `Bool` differs from the pin compiled into it
  (§5 question 8).
- **Serves:** requirement 1 of [[arcs/lowering-and-emit-arc]], *"Every root that
  verifies an element of this arc is dispatched by a phase"*
  (`docs/arcs/lowering-and-emit-arc.md:179`), the row's own `req` cell at `:681`.
- **Goal:** [[goals/self-hosting]] condition 5 through the arc's `goals:` field
  (`docs/arcs/lowering-and-emit-arc.md:11-20`). The claim at risk is the one
  `LE41` names, *"A program the kernel checks runs as typed"*: a compiler whose
  `Bool` is reordered emits every unfolded comparison inverted (probes `f1`,
  `s1` below).

## 2. What the tree holds

- **Bank:** [[banks/erasure]] carries the refraction (a constructor is a tag and
  a form at the erase). No bank names the encoder's word for a comparison; the
  concept is one law over shards already in `erase.chiral`, `E262`'s pins and
  `E300`'s resolver, so no bank is owed for it.

### The census: every site in `lib/lowering/` that states a built-in constructor's tag, form or field position

Taken by grep over `lib/lowering/` for each built-in type and constructor name
as a string, for `op-eqi`, `op-lti`, `op-lei`, `setcc` and `tag 0`, then read.

| site | what it states | source of the fact |
|---|---|---|
| `lib/lowering/x64/mach.chiral:371`, `:373`, `:375` (`op-bytes`, `:355`) | register compare: `setne` (149), `setge` (157), `setg` (159), so a satisfied compare writes 0; `true` at tag 0 and `Bool` an immediate word | the comment at `:347`, *"Bool is tag 0 = true"* |
| `mach.chiral:1025`, `:1029`, `:1033` (`bini-body`, `:987`, shared by `x-bini` at `:1057` and `x-binir` at `:1562`) | immediate compare, the same three setcc bytes; the non-imm32 arms at `:1027`, `:1031`, `:1035` fall back to `op-bytes`. Nine arms over the three compares, six of them writing a setcc byte | the same. The row's text names `:371`, `:373` and `:1227-1229`; these three and `:375`, `:1231` are the rest |
| `mach.chiral:1221-1231` (`fjc-cc`) | fused branch: `(=i tag 0)` picks the negated jcc, any other tag the direct one | the comment at `:1218-1219`, *"(true = tag 0)"* |
| `lib/lowering/tal/erase.chiral:338` | a bound crossing typed `Unit` overwrites `dst` with `(n-con dst 0)`: `unit` at tag 0, `Unit` an enum | the comment at `:325`, *"declared Unit result (tag 0)"* |
| `lib/lowering/upper/seal-erase.chiral:37`, `lib/lowering/upper/lower.chiral:231` | `Unit`/`unit` by name | erase's lookup (`erase.chiral:309`, `ctor-tag`; under `E294`, `find-ddata` and `dctor-index`, `:51`, `:55`) |
| `lib/lowering/upper/optimize.chiral:59`, `:92` | a folded comparison builds `Bool`/`true` or `false` by name | the same lookup |
| `erase.chiral:331` (`is-unit-ty`) | tests the type's name, no tag | none needed |
| `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/bytes.chiral` | 68 constructions and 164 compare cases by number | `E300` (`docs/arcs/parts/lowering-and-emit-LE41.md` §2) |
| `lib/lowering/tal/eval.chiral:97-106` | no comparison at all: `=i` answers `(v-i64 0)`, a word no case reads | an evaluator with no importer, kept by name (`E294` SPEC `:74`) |

`Maybe`, `List` and `Ord` appear in no site of the lowering outside the hand
libraries. `Ord` (`lib/prelude/ord.chiral:14`) is built in source
(`lib/prelude/string.chiral:80`), so its tags come through erase's lookup.
No `Ordering` type exists. The fused-branch emitter passes each branch's own
tag, resolved at erase, into `fjc` (`lib/lowering/mach/emit-core.chiral:418`),
so the tag is declaration-derived and only the polarity `fjc-cc` maps it to is
assumed.

Every other reader of a compare result was checked for a polarity of its own.
`fused-of` admits a fused branch only for an `op-cmp?` instruction followed by
an unboxed case on its destination (`emit-core.chiral:385-399`), and every
fused jcc is `x-fjc`'s, which calls `fjc-cc` (`mach.chiral:1241-1245`); `e-jcc`
has no other producer (`lib/lowering/mach/asm-reloc.chiral:121`). The
materialized word is `setcc al; movzx` (`x-setcc`, `mach.chiral:153-155`), so it
is 0 or 1 and the dense-tag readers, the `cjne` chain and the lookup tables
(`emit-core.chiral:225`, `:233-256`), read it against tags erase resolved.
`x64-peep` matches store and load pairs only (`peep-hit`, `mach.chiral:1265`).
The optimizer's fold builds `true` or `false` from the host's own `=i` by name
(`bool->cn`, `optimize.chiral:59`; `fold-cmp`, `:69-73`), so it states no tag.

Two readers outside `lib/lowering/` apply `op-bytes` by its one-argument face:
`E284`'s probe (`tools/test/samples/e284/op-probe.prog:83`) and the mutant
needles of `tools/test/op-agree.sh:104-137`, which `edit` refuses when a needle
matches no line (`:51-57`).

### Where the declaration lives

| what exists | where | rung | reached by |
|---|---|---|---|
| `Bool`, `Unit`, `Maybe`, `List` declared | `lib/prelude/prelude.chiral:17`, `:18`, `:23-28` | built | every program importing the prelude |
| the compare externs typed `Bool` | `prelude.chiral:64-66` | built | `op-parse` at erase (`erase.chiral:143-145`) |
| `E262`: 16 op rows, `=i`, `<i`, `<=i` among them, and `Bool` pinned | `docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:151`, `:17-25`; `Bool` and `Unit` among the pins at `docs/arcs/parts/enforcement-N70.md:95-96`; `lib/lowering/tal/known-externs.chiral` does not exist yet | design (`docs/elements/ledger.md:515`) | nothing |
| `E294`: a constructor resolved inside its named type | `docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:59-65` | design (`ledger.md:547`) | nothing |
| `E265`: `data-class` reads a constructor list as carrier, enum, transparent or cell | `erase.chiral:79`, `:94` | built (`ledger.md:518`) | erase |
| `E300`: a resolver over `E262`'s `known-pins`, called in `emit-elf-m`, tag as the constructor's index | `docs/arcs/parts/lowering-and-emit-LE41.md:260-292` | design (`ledger.md:553`) | nothing |
| the `x64` Mach, one constant record | `mach.chiral:1700`; `fjc` at `:1768` | built | `lib/lowering/x64/emit.chiral:9`, `:12`, `:15` |

`E294` gives erase a lookup by `(dn, cn)` over the program's lowered
declarations. The encoder runs after erase and holds no declaration list, so
`E294` reaches the `Unit` site and does not reach the encoder.

### Probes

| # | subject | result |
|---|---|---|
| `b0` | prelude imported, `(case (=i 3 3) (true 42) (false 1))` | exit 42 |
| `b2` | prelude imported, then `(data Bool () (false) (true))` | refused at load, `data redeclared: Bool` |
| `f0` | no prelude; `(data Bool () (true) (false))`, `(extern =i (-> I64 I64 Bool))`, `(case (=i n n) (true 42) (false 7))` | exit 42 |
| `f1` | `f0` with `(data Bool () (false) (true))` | **exit 7.** The fused branch reads `n == n` as false |
| `s0` | `f0`'s `Bool`, the compare passed to `(pick b)`, a def casing `true` to 42 | exit 42 |
| `s1` | `s0` with the swapped `Bool` | **exit 7.** The materialized setcc word reads as `false` |
| `b3` | `f1` with `(=i 3 3)` in place of `(=i n n)` | exit 42: `optimize.chiral:92` folds the compare to `true` by name |
| `x3` | `f1` with a third constructor, `(data Bool () (false) (true) (maybe))`, and a `maybe` arm | **exit 7**, inverted |
| `x4` | `s1` with `(data Bool () (true (w I64)) (false))`, `pick` binding `w` | **exit 139.** The setcc word is read as a cell |
| `x6` | `f1` with the constructors renamed, `(data Bool () (no) (yes))`, arms `yes` 42 and `no` 7 | **exit 7**, inverted; with `(yes) (no)` it reads 42 |

`docs/arcs/parts/enforcement-N70.md:85` records P6, a swapped `Bool` with no
prelude, as reading right both ways and concludes *"A forged `Bool` is loud or
harmless today"*. `f1` and `s1` contradict that for every comparison the
optimizer does not fold; `b3` shows the folded case reads right, which is the
likely reading P6 took. With `E262` built the program-side route closes at load,
since `=i`'s row names `Bool` and a program's `Bool` must equal the pin
(`E262` SPEC `:17-25`); `x3`, `x4` and `x6` close the same way, each `Bool`
differing from the pin. `E262`'s gate carries no `Bool` row: its pin rows name
`Fd`, `BePeekR`, `Reap` and `Pool` (`E262` SPEC `:263-277`), so this element's
phase carries `f1`, `s1`, `x3`, `x4` and `x6` as refusals. The in-tree route
stays open: `prelude.chiral:18` and the pin reordered together load cleanly and
every compiled comparison inverts.

### Prior art

`records/findings.md` FD-151 (`:5026`) pins how GHC, Rust and OCaml fix a
compiler-known name's type, which is `E262`'s side. The fork here is how a code
generator learns which word a comparison writes for the language's `true`.
Queried over `records/findings.md`: `isTrue`, `tagToEnum`, `dataToTag`, `Int#`,
`wired-in`, `setcc`, none on that fork. GHC's comparison primops returning a
machine integer that `isTrue#` converts, and OCaml's fixed `false = 0`,
`true = 1` immediates, stay unpinned and owed to `research`; no decision below
leans on either.

## 3. The delta

1. **The encoder's polarity.** Nine setcc arms and one `fjc-cc` state `true` at
   tag 0 with no reader of `Bool` (`mach.chiral:371-375`, `:1025-1033`,
   `:1221-1231`). Nothing checks them against the declaration, and `f1`/`s1`
   show the inversion is silent.
2. **The encoder's form assumption.** A setcc word is a bare tag, so `Bool` must
   be an enum (`E265`'s `dc-enum`). A field added to either constructor makes
   every compare result a forged cell; nothing refuses it.
3. **The erase's `Unit` literal.** `erase.chiral:338` writes tag 0 and the enum
   form for `Unit` while every other construction of `Unit` goes through the
   lookup (`lower.chiral:231`).
4. **The source of the declaration at emit.** The encoder needs `Bool`'s
   declaration for every compile, including one whose program declares no `Bool`
   and links a hand routine that compares. `E262`'s pin is the one text present
   in every compile; `E300` builds its reader.

**Verdict:** a real delta, items 1 to 3, with item 4 supplied by `E262` and
`E300`.

## 4. The shapes

### Shape A: the polarity read from `Bool`'s pin at compile
- **Form:** `emit-elf-m` (`lib/lowering/compile-emit.chiral:376`) asks `E300`'s
  resolver for `Bool` in `E262`'s `known-pins`, refuses an `elf-err` naming the
  pin unless its constructors are exactly `true` and `false` and its class is
  `dc-enum`, and passes `true`'s index `bt` into `emit`. `x64` stays one
  constant record. `Mach`'s `bin`, `bini`, `binr`, `binir` and `fjc` slots
  (`lib/lowering/mach/mach.chiral:31-64`) take `bt` as their first argument, and
  `emit-core` carries `bt` beside the `Mach` from `emit-with`, `emit-with-peep`
  and `emit-with-param` (`lib/lowering/mach/emit-core.chiral:562-580`) through
  `emit-program`, `emit-fn`, `emit-code`, `emit-branches`,
  `emit-fused-branches` and `emit-instr` to the five slot calls (`:160-165`,
  `:418`); the listing instance (`lib/lowering/listing/mach.chiral`) takes `bt`
  and writes no byte from it. `op-bytes` and `bini-body` choose setcc by `(op, bt)`: `bt` 0 gives
  `setne`/`setge`/`setg` (today's), `bt` 1 gives `sete`/`setl`/`setle`
  (148/156/158). `fjc-cc` tests `(=i tag bt)`. The three `emit.chiral` entries
  and the two generators that call `emit` directly
  (`prog/zero-subject.chiral:99`, `prog/e273-i64str-subject.chiral:52`) pass the
  same `bt` from the same call, as `E300` question 10 has them call its
  resolver. `E284`'s probe passes `bt` where it applies `op-bytes`
  (`op-probe.prog:83`), and the three `op-agree.sh` needles that quote
  `(op-bytes op)` (`:104-137`) are respelled to match. `erase.chiral:338` builds
  `(i-con dst "Unit" "unit" nil ty)` and erases it through the `i-con` arm.
- **Costs:** about 125 lines over twelve files (§6). `Mach`'s interface grows by
  `bt` on five slots, and every emit entry takes it. Waits on `E262` and `E300`.
- **Forbids:** a tag written in the encoder; a `Bool` reorder that inverts
  comparisons, since the setcc and the pin read one text; a `Bool` with a field
  reaching the encoder; a `Unit` tag written in erase. Wanted, and the row's
  title. **Moves no program's image:** the pin places `true` at index 0, so `bt`
  is 0 and every setcc and jcc byte is today's; `unit` resolves to 0, so `:338`
  writes today's `n-con`. The compiler moves because its own source moves.

⚑ 2026-11-09: §4 A said "`x64` becomes `(x64-at bt)`", a function of one word.
`E309`'s SPEC §2 measured the lowering refusing it: `specialize-singleton` finds a
`Mach` only as a global whose body is the constructor
(`lib/lowering/upper/specialize-singleton.chiral:65-75`), and a record built under
a lambda fails with *"lambda stays upper"* (probe `sp1`). §5 question 11 takes the
slot arity, probe `sp3` exiting 42. Record `LE-10` in
`records/lowering-and-emit.md`.

### Shape B: the literal kept once, pinned and checked
- **Form:** one named constant `x64-true-tag 0` in `mach.chiral`, read by the
  nine setcc arms and `fjc-cc`; `emit-elf-m` refuses every emit whose `Bool` pin
  places `true` elsewhere or carries a field. `:338` as in A.
- **Costs:** about 30 lines. Needs `E262` and a pin reader.
- **Forbids:** the silent inversion. Leaves the number written by hand, now
  once, and makes a `Bool` reorder a refusal at every compile until the encoder
  is edited to match. This is `LE41`'s Shape C, which `LE41` declined because it
  leaves the number writable (`docs/arcs/parts/lowering-and-emit-LE41.md:324-330`).

### Shape C: comparisons materialized through constructors
- **Form:** erase lowers a compare whose result is stored as a fused branch
  writing `n-con dst` of `true`'s or `false`'s resolved tag; the encoder keeps
  only the fused branch, whose polarity is then read as in A.
- **Costs:** every materialized compare grows from `cmp`+`setcc` to
  `cmp`+`jcc`+two `mov`s+`jmp`. Moves every image that stores a comparison. The
  fused branch still needs `bt`, so C is A plus a slower encoding.
- **Forbids:** what A forbids, at the cost of every image.

## 5. The call

- **Chosen:** Shape A. It is the shape under which the encoder states no tag,
  it moves no program's image, and it reads the same text `E300` reads for the
  164 hand compare cases, so after both a `Bool` reorder moves the encoder, the
  hand routines and the program together. B leaves the number writable, the
  reason `LE41`'s call declined it. C costs every image and still needs A.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which declaration the encoder reads | RESOLVED: `E262`'s `Bool` pin, through `E300`'s resolver | the encoder runs for every compile, some with no `Bool` in the program and a comparing hand routine linked (§3 item 4); the pin is constant per binary and `E262` makes the program's `Bool` equal it wherever `=i`, `<i` or `<=i` loads (`E262` SPEC `:17-25`, `:151`). `LE41` took the pin for the same reason (`docs/arcs/parts/lowering-and-emit-LE41.md:335`) |
| 2 | Where `bt` is computed and refused | RESOLVED: in `emit-elf-m`, beside `E300`'s resolution, as an `elf-err` | every emit refusal is an `elf-err` there (`LE41` §5 question 2); `op-bytes` stays pure (`mach.chiral:351`) because `bt` arrives as a value and no arm halts |
| 3 | What `Bool` must be for the encoder | RESOLVED: exactly `true` and `false`, both nullary, class `dc-enum` | the setcc word is a bare tag (§3 item 2); `E265`'s `data-class` (`erase.chiral:94`) answers the form, and any other shape is refused naming the pin |
| 4 | The `Unit` literal at `erase.chiral:338` | RESOLVED: folded into this element | it is the census's one other built-in tag written outside the hand libraries, same law; three lines through the `i-con` arm `E294` rewrites (`E294` SPEC `:190-197`); a separate element would be ceremony over one constructor |
| 5 | The hand libraries' literals and the 164 compare cases | DEFERRED(`E300`) | `E300` question 4 (`LE41.md:338`) rewrites them as `Bool` dispatches against the same pin |
| 6 | `tal/eval`'s missing comparisons | RESOLVED: outside this row | `eval.chiral` states no tag (`:97-106`), has no importer, and `E294` keeps its dispatch by name (`E294` SPEC `:74`) |
| 7 | Order against `E294`, `E300`, `E265` | RESOLVED: after `E262`, `E294` and `E300`; `E265` is built | §6 |
| 8 | How the swapped generation is built | RESOLVED: two steps. G1 is the committed compiler run over source with only the pin swapped; G2 is G1 run over source with the pin and `prelude.chiral:18` swapped, and G2 rebuilt by itself equals itself | the load check compares a program's `Bool` with the table compiled into the running compiler (`E262` SPEC `:17-25`, `:150`), so the committed compiler refuses a swapped prelude. G1 holds the swapped pin and the unswapped prelude, which the committed compiler loads, and reads `bt` 1 from its own pin; a prelude-free subject whose `Bool` is `false` first is G1's program-side match. This is the stage split GHC uses for a change to a wired-in type, and it is unpinned and owed to `research` with §2's prior art; nothing here leans on it |
| 9 | Where the form refusal is reachable | RESOLVED: through the refusal function over a constructed pin list | a pin with a field, a third constructor or renamed constructors needs a prelude that agrees, and a compiler source whose cases over that `Bool` load (`x3` needed a third arm to load); the phase applies the refusal to a pin list built in the probe, the way `E284`'s probe applies `op-parse` and `op-bytes` |
| 10 | PRB-212's program-side repros | RESOLVED: rows of this element's phase | `E262` closes them at load and its gate has no `Bool` row (§2 Probes); the phase reads `f1`, `s1`, `x3`, `x4` and `x6` refused at load naming `Bool` under the unswapped compiler, and `f0`, `s0` refused under G1, where `f1`, `s1` and `b3` read 42 |
| 11 | How `bt` reaches the encoder's arms | RESOLVED: as an argument to `Mach`'s five comparing slots, threaded through `emit-core` from `emit` (R-a) | `x64` must stay a global whose body is the constructor (`specialize-singleton.chiral:65-75`; `sp0` 42, `sp1` refused). The other spelling that lowers, R-b, holds `bt` in a global computed from the pin (`sp2` 42); that global's answer for a refused pin has to be some word, which is a literal tag kept beside a check in `emit-elf-m` that every caller of `emit` must run first, and `emit-elf-m`'s refusal and the global read the pin twice. Under R-a `bt` exists only as the `bt-ok` value `emit-elf-m` cased, the value refused is the value encoded, and `emit` cannot be called without one, so `lib/` holds no tag literal and the two generators read the pin by construction. R-a costs more edited lines in `emit-core` and the `Mach` interface, each one an arity the checker holds at every call |

## 6. The mint packet

- **Elements:** one. The polarity, the form refusal and the `Unit` literal are
  one law, "the lowering writes no built-in constructor's tag", and the first
  two constrain each other: a `bt` read without the enum refusal hands the
  encoder a declaration it cannot encode.
- **Band:** `UNASSIGNED`. The arc reserves no block (the arc's preamble,
  *reserved element block: none*).
- **Catalog row:**
  `| E<NN> | **The encoder reads Bool's true tag from its declaration**: emit-elf-m reads Bool through E300's resolver over E262's pin, refuses unless it is exactly true and false, nullary, dc-enum, and passes true's index bt to emit; x64 becomes x64-at bt, op-bytes and bini-body choose setcc by op and bt, fjc-cc tests the branch tag against bt; erase's bound Unit crossing builds unit through the i-con arm | law | none | own | the encoder stated true at tag 0 in nine setcc arms and fjc-cc with no reader of Bool; a Bool declared (false) (true) inverts every unfolded comparison (probes f1, s1) | lowering-and-emit |`
- **Ledger row:**
  `| E<NN> | encoder | design | **The encoder reads Bool's true tag from its declaration.** bt from E262's Bool pin through E300's resolver in emit-elf-m, refused unless true and false nullary dc-enum; x64-at bt; op-bytes, bini-body, fjc-cc by bt; erase.chiral:338 through i-con. Check: a phase; under the unswapped compiler f0, s0, b0 at 42 and f1, s1, b3, x3, x4, x6 refused at load naming Bool; G1 (pin swapped) reads f1, s1, b3 at 42 and refuses f0, s0; G2 (pin and prelude swapped) rebuilds to itself and reads the same; the refusal over a pin list with a field, a third constructor, renamed constructors answers elf-err naming Bool; mutant MB, bt held at 0 in emit-elf-m, turns G1's f1 and s1 to 7; mutant MR, the refusal deleted, lets the fielded pin through; C1 == C2 unchanged | lowering-and-emit |`

  ⚑ 2026-11-09: both rows above minted with "`x64-at bt`"; §5 question 11
  replaced it with `bt` on five `Mach` slots, and the live rows
  (`docs/elements/catalog.md:740`, `docs/elements/ledger.md:562`) still carry the
  minted text.
- **Size:** about 125 lines over twelve files. `lib/lowering/x64/mach.chiral`
  about 35: nine setcc arms, `fjc-cc`, `bt` first in the five encoder functions
  and `x-fjc`, `x64`'s five comparing slots, and the two comments (`:347`,
  `:1218-1219`) restated; `emit.chiral` about 6 for three entries;
  `compile-emit.chiral` about 20 for `bt` and its refusal; the two generators
  about 2 each; `erase.chiral` about 5; `lib/lowering/mach/mach.chiral` about 10
  for five slot types and their accessors; `emit-core.chiral` about 40 for nine
  signatures, fifteen calls and five slot calls; `lib/lowering/listing/mach.chiral`
  about 5; `op-probe.prog` about 1, `op-agree.sh`'s six needle lines about 6, and
  `tools/bench/crypto-kernel.sh:274`'s `PEEPN`, which quotes `emit`'s body, about 1.
  The phase, its two swap overlays and the refusal probe about 90, scaled from
  `LE41`'s reorder phase. **Images:**
  no program image moves (§4 A). The compiler and every root whose closure holds
  `mach.chiral`, `emit-core.chiral`, `emit.chiral`, `compile-emit.chiral` or
  `erase.chiral` move
  because their own source moves, so the BUILD RULE converges at `C1 == C2`
  (`docs/definitions/working-discipline.md:35-41`).
- **Order:** after `E262` (blocking: the pin). After `E300`, whose resolver
  reads the pin; this tightens `LE41`'s "`LE47` in either order"
  (`LE41.md:406`) from this side only, and `E300` waits on nothing here. Between
  `E300` and this element the hand compare cases agree with the pin and the
  encoder with its literal, and the two agree while the pin holds `true` at 0.
  After `E294`, whose `i-con` arm the `Unit` step goes through. `E265` is built.
  Serial with every element editing `emit-elf-m` or `mach.chiral`, one build at
  a time.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE41`
  (`E300`), `lowering-and-emit/LE40` (`E294`), `enforcement/N70` (`E262`),
  `emitted-speed/X1` (`E265`), [[records/findings]] FD-151.

## 7. DESIGN audit, 2026-11-09

Measured at `HEAD` `3d8adcca`. Probes are single `bin/chirality run` calls under
`tools/contain/contain.sh -m 1024 -t 60`, run one at a time, subjects at this
session's scratchpad `le47/`. No compiler build, suite or census ran.

**Verdict: PASS.** No author-tier FLAG.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | `mach.chiral:347`, `:371-375`, `:1025-1035`, `:1218-1231`, `:1700`, `erase.chiral:143-145`, `:325-338`, `prelude.chiral:17-28`, `:64-66`, `compile-emit.chiral:376`, the two generator lines, `E262` SPEC `:17-25`, `:151`, `E294` SPEC `:59-65`, `:190-197`, `LE41.md:324-330`, `:335`, `:338`, `:406` read as stated. FIX: the immediate arms live in `bini-body` (`:987`), shared by `x-bini` and `x-binir`; `Bool`'s place among the pins cited at `enforcement-N70.md:95-96`; `tal/eval`'s dispatch by name is `E294` SPEC `:74`, which the design cited as `:73` |
| 2 | Phantom feature | nothing reads `Bool` in `lib/lowering/x64/` or `lib/lowering/mach/`; `f1`, `s1`, `x3`, `x6` invert and `x4` faults at `HEAD`. The delta is real. FIX: §2 now records the readers of a compare result checked for a polarity of their own (fused branch, `e-jcc`, `x-setcc`, `cjne`, lookup tables, `x64-peep`, the optimizer's fold) and found none outside the nine arms and `fjc-cc` |
| 3 | Shape honesty | three distinct shapes; B refused on `LE41`'s own ground, C as A plus every image |
| 4 | Decision discipline | #1 and #2 rest on `E262` SPEC and `LE41` §5; #5 defers to `E300`, minted. FIX: #8 to #10 added, each a consequence of a cited mechanism; none answers an author question |
| 5 | Mint packet | band `UNASSIGNED` matches the arc; every `E#` named is minted. FIX: the check read `f0` and `s0` at 42 under a generation whose pin is swapped, where `E262` refuses both at load; the generation as stated is unbuildable from the committed compiler in one step (#8); `E284`'s probe and `op-agree.sh`'s needles break on `op-bytes`' new arity and were missing from the file count; no mutant was named. The check now carries the two-step generation, PRB-212's repros as refusals, the refusal probe, and mutants MB and MR |
| 6 | Position sweep | the row builds no exposed-position primitive; it moves where an encoder constant comes from |

**Prior art.** FD-151 pins `E262`'s side. GHC's comparison primops and OCaml's
fixed immediates, and GHC's stage split for a wired-in change, stay unpinned and
owed to `research`; no decision leans on them.

