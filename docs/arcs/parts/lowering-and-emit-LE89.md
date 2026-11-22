---
row: lowering-and-emit/LE89
arc: lowering-and-emit
title: a case with a default and no constructor arm over a word-typed scrutinee lowers to its default, after its scrutinee
kind: form
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE89: a default-only case over a word scrutinee lowers to its default

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `d1de68cc`, 2026-11-22. `git status --short lib/` was empty, so
no file this design cites under `lib/` differs from HEAD. Every probe ran through
`tools/contain/contain.sh`, one job at a time. Sources and logs are in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le89-90/`
(`probes/` for the programs, `sb/` for the scratch build), archived without
binaries in `records/probes/session-5ac3cc62-le89-90.tar.xz` (`le89-90/`,
`le89-90/sb/`); the archive holds `probes/`' files flat under `le89-90/`, so
`probes/w1.c1.log` is `le89-90/w1.c1.log` there. The scaffold was
written by hand: `pack.py --start` moves the roster row's state in the arc file,
which this run does not edit.

## 1. The obligation

A `case` that the kernel accepts, with a default and no constructor arm, lowers
to its scrutinee evaluated and then its default, whatever type the lowering
gives the scrutinee. Today, when that type is the word, both case walkers refuse
it as `"case on non-data"` (`lib/lowering/upper/lower.chiral:365` in
`expr-case`, `:414` in `tail-case`).

It serves requirement 8, *"Every def that loads lowers, or the refusal names
why"* (`docs/arcs/lowering-and-emit-arc.md:245`), under the direction at the end
of the arc: *"Make everything lower properly dont leave it for more enforcement
work"* (`docs/arcs/lowering-and-emit-arc.md:736`). The form has a meaning below
the check, so a refusal does not answer it. The row comes from `LE87`'s residue 8
(`docs/arcs/parts/lowering-and-emit-LE87.md:596-597`), and `LE87`'s debt table
names it as the owner of the no-arm code at those two sites (`:104`).

## 2. What the tree holds

**The bank.** [[banks/erasure]] holds the drop of a data parameter's type to the
word. No bank names the case walkers. The concept is no phantom: the walkers,
the default lowering and the recovery are built, and the gap is one arm in each
walker.

**What the kernel accepts.** `check-case` requires a data-typed scrutinee,
`(v-tcon dname targs)`, or refuses `jg-scrut-nondata`
(`lib/typing/kernel.chiral:1734-1747`). With a default, `finish-case` runs
`dflt-walk` and `case-with-default`, which infers or checks the default, joins
its usage with the arms' (none here), and `finish-join` adds that to the
scrutinee's usage, `(uadd us j)` (`:1748-1770`). With no arm and no default, the
case is `jg-nonexhaustive` over a data type with a constructor (`:1755-1756`)
and `jg-empty-case` over one with none (`:1757-1758`, `:1770`). So every case that reaches
lowering with no constructor arm has a default, and its meaning is: evaluate the
scrutinee, charged as the kernel charged it, then the default. The default binds
nothing.

**How the lowering types a scrutinee.** Both walkers lower the scrutinee with no
expected type (`lower.chiral:361`, `:404`). A nested case in that position is
outlined at the word, by `B4`: *"no expected type from context -> the result is
one uniform WORD"* (`:358-360`). A value out of a polymorphic field is the word,
because the front flattens a data parameter's type variable (`:171-172`). An
annotation does not help: `expr`'s `lc-ann` arm discards the type
(`:305`). `case-sty` then recovers a data type from the first arm's constructor,
on the ground its comment states: *"the kernel already type-checked the case, so
the data type is exactly the one the arm ctors belong to"* (`:171-191`). With no
arm, it returns the word unchanged (`:187`), and both walkers refuse.

**How a default lowers today.** `tail-default` lowers the default in the
enclosing environment with no binder (`lower.chiral:428-431`). On the data path
a default-only case is outlined with no branches and that default (`outline`,
`build-outline`, `:367-389`).

**Probes**, today's binary (`bin/chirality`, rc and exit read from each log):

| probe | form | result |
|---|---|---|
| `w1` | `LE87` audit probe `b5` verbatim: `(case (case b (true p) (false p)) (_ 7))`, `p : KK` | `compile-main <- f: extern does not lower: case on non-data` |
| `w2` | `(case (unbx KK b) (_ 7))`, `unbx` returning a `(Bx A)` field at `A` | `case on non-data` |
| `w5` | `w1` with the inner case under `(the KK …)` | `case on non-data` |
| `w6` | `w1` as a let's value, so `expr-case` (`:365`) and not `tail-case` | `case on non-data` |
| `w7` | `w1`'s shape at the entry, the inner case's arms calling `g`, which prints `s` | `case on non-data` |
| `w9` | `w1` with a `(k1 x)` arm beside the default (control) | exit 7 |
| `w10` | `(case (g true) (_ 7))`, `g` printing, scrutinee typed as data (control) | prints `s`, exit 7 |
| `w8` | `w1` written as `(let (s (case b (true p) (false p))) 7)` | exit 7 |
| `w3`, `w4` | a default-only case on `I64`, and on a type variable | `load: case scrutinee has a non-data type` |

`w9` shows `case-sty`'s recovery working with one arm. `w10` shows the data path
evaluates an effectful scrutinee of a default-only case, so the word path must
too. `w3` and `w4` show the kernel refuses every scrutinee that is not data, so
the word here is always the lowering's loss of a data type the kernel had. `w8`
is the hand-lowered form.

**The inventory.** `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`,
`INVENTORY.md:89`, files `:365` and `:414` under S5, compiler-fault reasons, at
0 P and 0 M records. No root in the tree writes the form. `LE87`'s audit found
the site reachable by a legal program (`b5`) and split it: the no-arm code is a
debt, the with-arm code is a cascade of a dropped type (`b1`,
`docs/arcs/parts/lowering-and-emit-LE87.md:104-105`, `:131-135`).

**The scratch build.** `lib/` at HEAD copied to `sb/lib`, with the two arms of
§5 added to `lower.chiral` (`sb/le89.diff`, 6 lines). Results in §5.

**The ledger rung.** The upper pipeline, `lower.chiral`, is IMPLEMENTED
(`docs/arcs/lowering-and-emit-arc.md:97`; `E16`, `docs/elements/ledger.md:134`). `E388` (`LE87`)
is minted at design, no SPEC (`docs/elements/ledger.md:641`); it gives these two
sites `LWhy` codes and keeps a debt arm for the no-arm case
(`lowering-and-emit-LE87.md:442-448`). `E367` is specced; its ledger 2 lists
skip sites in `lower.chiral` (`docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:476-498`).

### Prior art

- **GHC.** A Core `case` whose only alternative is `DEFAULT` still evaluates its
  scrutinee; that is what `case` means in Core. The simplifier's case
  elimination drops the case only when the scrutinee is already evaluated.
  Unpinned: no `FD` row quotes GHC's `Simplify` or the case-elimination note,
  and the pinned `GHCCOREPREP` does not state it. Owed to a `research` run; the
  call below rests on the kernel's own rule (`kernel.chiral:1748-1767`), not on
  this.
- **Queries run**: `records/findings.md` for `case elimination`, `DEFAULT`; no
  row.

## 3. The delta

One missing arm in each of `expr-case` and `tail-case`: when `case-sty` finds no
data type and there is no constructor arm, the default is lowered after the
scrutinee's instructions. Nothing else: the scrutinee already lowers (its
instructions are in hand at the refusal), and the default lowers by the walkers
the data path uses.

Not in the delta:
- The with-arm case at the same sites (`b1`): a constructor whose data type
  `datas->n-k` dropped. That cascade is `LE80`'s and `LE85`'s, carried by
  `E388`'s drop records.
- A default-only case on data (`b6`, `w10`): it lowers today, outlined. Lowering
  it straight to its default as well would move the bytes of programs that lower
  today, for speed, and requirement 8 does not ask it.
- Giving the lowering the kernel's scrutinee type. Nothing here needs it.

## 4. The shapes

**The tree settles the shape.** `case-sty` already trusts the kernel to have
typed the case and reads from the arms only what the dispatch needs
(`lower.chiral:171-174`). A case with no constructor arm dispatches on nothing,
so it needs nothing recovered. The default lowers as `tail-default` lowers it,
in the same environment with no binder (`:428-431`), and the scrutinee's
instructions are kept, as the data path keeps them (`w10`). The defect is the
blueprint.

Two other forms were weighed and are not taken:

- **Carry the kernel's data name on `lc-case`.** The front would fill it where
  the type is known and `case-sty` would read it. It changes `LCore`, its
  producer (`ncore->core`, `lib/lowering/compile-back.chiral:51`) and every
  consumer, to recover a name this case has no use for.
- **Rewrite a default-only case to a let before lowering.** It would insert a
  binder and shift the default, and a linear scrutinee would become an unused
  quantity-1 let binder that no pass re-checks. The lowering already holds the
  scrutinee's register and needs no binder.

## 5. The call

**The arm in both walkers, `direct`.** In `expr-case` (`lower.chiral:365`) and
`tail-case` (`:414`), the `_` arm of `case-sty`'s answer becomes: with no
constructor arm and a default `d`, lower `d` after the scrutinee's instructions,
`(expr ce env d instrs2 expected st2)` in `expr-case` and
`(tail ce env d expected instrs2 st2)` in `tail-case`; otherwise the refusal
stands. With no arm and no default the kernel has refused
(`jg-nonexhaustive` or `jg-empty-case`), so that refusal is unreachable and is
`E388`'s fault code.

**The scratch build** (`sb/build.log`, `probes/*.c1.log`, contained, peak 607
MB). `C0`, built by `bin/chirality-bin` from HEAD's blob, equals
`bin/chirality-bin`. The compiler built from `sb/lib` reaches C1 == C2 at
2,183,551 B, the base's size; its bytes differ from the base's, since
`lower.chiral` is part of the compiler. With `C1` as the compiler, `w1`, `w2`,
`w5` and `w6` exit 7, and `w7` prints `s` and exits 7. The controls `w8`, `w9`
and `w10` emit ELFs byte-identical to the base compiler's. The archived logs
carry each probe's size alone, and every ELF here is 74,111 B, so size proves
nothing; the DESIGN audit rebuilt `C1` from HEAD `ec56be72` with this diff
(`lib/` unchanged since `d1de68cc`; C1 == C2 at 2,183,551 B, peak 604 MB) and
ran `cmp`: `w8`, `w9` and `w10` equal the base's bytes, `w7` prints `s` once
and exits 7. Audit sources and log in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le89-91-audit/`
(`sb/build.sh`, `sb/build.log`).

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the shape | RESOLVED: the arm, `direct` | `case-sty`'s ground (`lower.chiral:171-174`); `tail-default` (`:428-431`); the kernel's meaning (`kernel.chiral:1748-1767`) |
| 2 | the scrutinee | RESOLVED: evaluated once, its instructions kept ahead of the default's | the kernel adds its usage to the default's (`kernel.chiral:1760-1770`); the data path runs it (`w10`); `w7` prints `s` once under the arm |
| 3 | a default-only case on data | RESOLVED: unchanged | it lowers today; moving it is a speed change no row asks for |
| 4 | the result type with no expected type | RESOLVED: the default's own | there is no sibling arm to agree with; `B4`'s word is for an outlined call's single return (`:358-360`) |

No NEEDS-AUTHOR.

### Order against the siblings

- **`E388` (`LE87`)** edits the same two sites, giving them `LWhy` codes, with a
  debt arm for exactly this case. Build `LE89` first: `E388`'s SPEC, not yet
  written, then gives `:365` and `:414` the cascade code alone and the no-arm
  debt code never exists. If `E388` lands first, this build deletes that debt
  arm. The two edit `lower.chiral` and land one at a time.
- **`E384` (`LE79`), `E387` (`LE82`)**: no dependency and no shared file;
  both edit `closconv.chiral` and its driver.
- **`E367`**: no ledger 1 entry clears, since no root in the tree writes the
  form (`INVENTORY.md:89`, 0 / 0). The ledger 2 entries for `:365` and `:414`
  stay: the with-arm cascade still reaches them. Their owner moves from this
  row to the cascade's (`LE80`, `LE85`).
- **`LE90`**: no shared file; independent.

## 6. The mint packet

- **Elements:** one. The two arms are one rule at the two walkers.
- **Mode:** `direct`, no SPEC (`docs/definitions/working-discipline.md:168-171`:
  where §4 finds the shape forced, the row is `direct`, *"it mints and goes to
  implement with no SPEC"*; the tree settles the shape, §4). `PRB-233`
  (`records/lenses/problems.md:3074`) records two other documents reading
  `direct` otherwise; `LE74` minted `E375` under this meaning, and the build
  rule's own document is the authority this row follows.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A default-only case lowers to its default**: expr-case and tail-case in lib/lowering/upper/lower.chiral, where case-sty finds no data type for the scrutinee and the case has no constructor arm, lower the default after the scrutinee's instructions instead of refusing case on non-data; the scrutinee still runs; a default-only case on data is unchanged | law | the kernel's own rule: a case with a default and no arm is its scrutinee's usage plus its default's (kernel.chiral finish-case, case-with-default, finish-join) | IMPL | requirement 8 under the 2026-11-22 direction: LE87's residue 8, its audit probe b5. Designed by lowering-and-emit/LE89 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | A default-only case lowers to its default: the _ arm of case-sty's answer in expr-case (lower.chiral:365) and tail-case (:414) lowers the default after the scrutinee's instructions when the case has no constructor arm. Check: fixtures w1 (LE87's b5, a nested case scrutinee, exit 7), w2 (a scrutinee out of a polymorphic field, exit 7), w5 (the scrutinee under the, exit 7), w6 (in expr-case, a let's value, exit 7), w7 (an effectful scrutinee prints s, exit 7); w8, w9 and w10 byte-identical to the base compiler's output; mutant: the scrutinee's instructions dropped reddens w7's stdout; the BUILD RULE at C1 == C2 (the scratch build: 2,183,551 B, the base's size). Order: before E388, or delete E388's no-arm debt arm | lowering-and-emit/LE89, LE87, E388 | SH |`
- **Size:** 6 lines changed in `lib/lowering/upper/lower.chiral`, measured by
  the scratch build's diff. Gate about 60 lines: five fixtures of 5 to 7 lines
  and their rows in a phase script, with the mutant. Basis: `sb/le89.diff` and
  the probes, which fix every fixture's text.
- **Blocking condition:** none.
- **Related:** [[arcs/parts/lowering-and-emit-LE87]], [[banks/erasure]].
- **Residue for the orchestrating session.**
  - The GHC case-elimination precedent is unpinned, owed to a `research` run.
  - `LE89` and `LE90` are not one element: they share no file and no mechanism
    (`LE90` is a front-end rename to a compiler-made global; this is two arms in
    the case walkers).
