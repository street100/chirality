---
row: lowering-and-emit/LE95
arc: lowering-and-emit
title: the `c9` record `E384`'s census leaves in P and M is `lowering-and-emit/LE91`'s redex, a lambda head `seal-erase` leaves after placing a literal block; `E400` lowers it, so the row closes into `E400` and mints nothing
kind: form
origin: new
req: 8
status: closed
updated: 2026-11-22
---

# lowering-and-emit/LE95: the `c9` record `E384`'s census leaves

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Read at HEAD `41c4d927`, 2026-11-22, from `E384`'s build archive
(`records/probes/session-5ac3cc62-e384-build.tar.xz`, `e384-work/`) and the
inventory archive (`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`),
both extracted under the session scratchpad's `le95/`. No probe was built: the
census logs answer the row's question, and the element that lowers `c9` is
unbuilt, so no build today can show it lower. The scaffold was written by hand:
`pack.py --start` moves the roster row's state in the arc file, which this run
does not edit.

## 1. The obligation

The def `E384`'s census still reports skipped in both populations
(`records/lowering-and-emit.md:390`, LE-42's census; element line `:393`, "`c9`
(a roster row owed)") lowers, and a row in this arc owns that lowering. It
serves requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`) under the
direction at the end of the arc (`:736`): a skip, a refusal or a census residue
is no answer.

## 2. What the tree holds

**The record.** `E384`'s census filed one line per population for `c9`, the
same on the base side (`13bcabae`) and the `E384` side
(`e384-work/census.log:69`, `:313`, `:890`, `:900`):

| population | root | probe output, both sides |
|---|---|---|
| P | `tools/test/samples/e39/c09_seal_pure.prog` | `EMIT-OK round 1`, `GLOBALS 13`, `PEELED 13`, `LOWER c9 \| higher-order application`, `KEPT 12` |
| M | `tools/test/samples/e39/mods/e39-c09.chiral` | `ROUND-FRONT-ERR no such def: compile-main`, `GLOBALS 12`, `PEELED 12`, `LOWER c9 \| higher-order application`, `KEPT 11` |

`LOWER` is the census probe's tag for `compile-fn`'s `le-skip`, filed as
`sk-extern` at `compile-back` (`e384-work/skip-census.prog:13`). The probe
lowers every peeled global of the round, reached or not, so the P root emits
(its `compile-main` never names `c9`, `c09_seal_pure.prog:6`) and still carries
the record.

**The root and the construct.** `c9` is
`tools/test/samples/e39/mods/e39-c09.chiral:8`:
`(lam (n) ((seal (=> I64 I64) (row) (lam (s u) (lam (x) (+ x 1)))) n))`.
`seal-erase` places the block's body in place of the saturated `seal`
(`lib/lowering/upper/seal-erase.chiral:4-10`), which leaves
`((lam (x) (+ x 1)) n)`: an application whose head is a bare lambda. `expr-app`
has no arm for that head and falls to its default,
`(_ (er-skip "higher-order application"))`
(`lib/lowering/upper/lower.chiral:336`). The module's own header says the
literal is one the closure pass declines (`e39-c09.chiral:2-4`).

**Why the census calls it C6a.** Both classifiers file every
`higher-order application` record that no special rule names as C6a
(`e384-work/classify.py:22-25`; the inventory's `scripts/classify.py:22-25`),
so `c9` sat in C6a's count, which `LE79` owned. C6a is an arrow-typed parameter
applied with no closure family; `c9`'s head is a literal, carries no arrow type
at that point, and `E384`'s dispatcher never sees it. The inventory's named C6a
list omits it (`INVENTORY.md:65`).

**The row that already owns it.** `lowering-and-emit/LE91`
(`docs/arcs/lowering-and-emit-arc.md:732`) is this construct by name: "after
`seal-erase` places a literal block, `c9` ... is `((lam (x) ...) n)`, refused at
lowering". Its design (`docs/arcs/parts/lowering-and-emit-LE91.md:25-31`) cites
the same def at the same line and the same refusal (its probe `r0`, `:65`). It
is minted `E400`, `direct`, no SPEC (`docs/elements/catalog.md:831`,
`docs/elements/ledger.md:653`, state `design`): `sle-block` places a lambda
body as `(the A body)` and `sle-rw` hands a head so annotated, or a let over
one, to `E323`'s `etd-app`, whose R1 binds the argument by a let. Its check:
fixture `r0` (`c9` reached) exits 42, with `r5` to `r7` and two mutants.
`E400`'s blocking condition is `E323` built, after `LE86`'s build
(`ledger.md:653`).

**The other candidates read.** None of them reaches `c9`:

| row, element | why it does not lower `c9` |
|---|---|
| `LE79`, `E384` (built, `20c7b184`) | dispatches an arrow-typed head; a literal head is not one (census above) |
| `LE83`, `E395` | C6b, an arrow that arrived through a dispatcher |
| `LE82`, `E387` | lifts a lambda literal stored or passed; leaves a literal in head position alone (`arc:732`) |
| `LE57`, `E323` | its R1 needs an annotated head, and it runs before `seal-erase` (LE-36, `records/lowering-and-emit.md:332`), so it never sees the placed block (`LE91.md:160-161`) |
| `LE86`, `E396` | a `seal` not in redex form; `c9`'s seal is a redex and is placed |
| `LE80`, `E383`; `LE84`, `E392` | porttype carriers and native externs; no seal, no head |

**Prior art.** GHC's CorePrep beta-reduces a lambda argument of `runRW#`, so no
redex is left at a head (GHCCOREPREP:1101-1113, FD-143), the precedent `E400`'s
catalog row already cites. No new query: the fork is `LE91`'s and was searched
there (`LE91.md:96-99`).

**The ledger rung.** `E384` built; `E400` design, minted, unbuilt; `E323` design,
SPEC audited (`ledger.md:576`).

## 3. The delta

Empty. The construct `c9` fails on is the one `E400` lowers, and its gate
fixture `r0` is `c9` itself. What `E384`'s element line called "a roster row
owed" exists as `LE91`; the census filed the record under C6a by its reason
text, which hid the owner. Until `E323` and then `E400` build, `c9` keeps the
record in both populations.

Two facts in `LE91`'s design are wrong against this census, and go to residue:
its §2 says the census puts `c9` in no record (`LE91.md:85-88`), and its order
says `E367`'s ledger 1 holds no `c9` entry since no root reaches it
(`LE91.md:168`). The census lowers unreached globals, so `c9` is a record in an
emitting P root and in its M module.

## 4. The shapes

Closed by §3.

## 5. The call

Closed by §3: the row closes into `E400` (`LE91`). No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** none. `E400` carries the work.
- **Size:** nothing of this row's own. `E400`'s gate gains one census line
  (residue 2).

## Residue

1. **Roster (arc session).** `LE95` goes to `closed`, element `E400`, with a
   note: "the `c9` record is `LE91`'s redex; closed into `E400`
   (`docs/arcs/parts/lowering-and-emit-LE95.md`)". `LE79`'s residue note
   (`arc:720`) "`c9`, which lowers under no row yet: `LE95`" then reads
   "`c9` to `E400` (`LE91`)". `LE91`'s row cites
   `tools/test/samples/e39/e39-c09.chiral:8`; the file is
   `tools/test/samples/e39/mods/e39-c09.chiral:8`.
2. **`E400`'s check (a `revisit` of `LE91`'s design and `E400`'s ledger row,
   trigger this design).** Fixture `r0` shows `c9` lowers when reached; the
   census record is the unreached def. Add: the census probe over
   `c09_seal_pure.prog` and `mods/e39-c09.chiral` reads no `c9` line. Correct
   `LE91.md:85-88` and `:168` per §3.
3. **`E367`'s ledger 1.** If it lands before `E400`, it carries `c9` in both
   roots, owned by `LE91`.
4. **`E384`'s census classifier.** `classify.py:22-25` files any
   `higher-order application` record as C6a by its text. `E388`'s ledger-1
   reader (`LE87`) inherits the inventory's probe; a reader that keys owners by
   reason text alone repeats this misfiling. Noted for `LE87`'s build, no row.
