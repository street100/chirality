---
node: decision-census-gates
layer: decision
related: [records/author-calls, arcs/enforcement-arc, arcs/errors-as-values-arc, decisions/decision-program-kinds, working-discipline]
status: settled
updated: 2026-10-03
---

# Decision: a census gate accounts for every site and blocks on anything unaccounted

## The fork

A census gate counts something across the tree and compares it to a pinned
reading. `tools/test/shape-census.sh:3` holds `E201`'s gate out of the suite
because its R2 pins all fourteen readings whole (`:20`), so a new `def`
anywhere turns the suite red. `enforcement/N12`'s TFn census and
`enforcement/N46`'s `.chiral` count face the same choice. The register row asked
whether a census pins the invariant its requirement gates or every reading
whole. Exact pins have already gone red unseen
(`docs/arcs/parts/enforcement-N12.md` §5 Q8).

## The ruling

Two options were put first: pin the gated invariant and print the other
readings, or pin every reading whole. The author rejected letting any site that
may be a problem pass unexamined: *"Were you suggesting ignoring something that
exists as a may or may not be an issue? That would be iffy and we'd want to
block outright and give convenient handling for if needed or give the reason
its iffy and why in a good view so fix is possible easy"*. The rule below was
put on that ground, and the author ruled 2026-10-03: *"Yes"*.

**Every site is accounted for.** For each count, every site the census finds is
either fixed or listed in a declared residue file. A residue entry names its
`file:line`, why it stands, and the roster row that owns its fix.

**The gate blocks on:**

| finding | why it is iffy |
|---|---|
| an unlisted site | new, or never classified |
| a stale entry | listed, and the site is gone. Usually an improvement; blocking it makes the residue shrink instead of rot |
| an entry with no reason or no owning row | an exception nobody owns |

**No number is edited by hand.** A fix makes its entry stale, and the gate names
the one line to delete. Adding an entry is the convenient handling: one line,
with its reason and its owner.

**The view.** On failure the gate prints a tree, directory then module then
`file:line`, holding only the blocking items, each with why it is iffy and the
exact fix: the code site to change, or the entry to add or delete. On a pass it
prints the full tree with each node's change since the last dated reading.

## Why

- **P4, the safe path is the cheap path** (`PRINCIPLES.md:123-131`): the
  convenient move, one reasoned entry, is also the honest one, and the
  dishonest one, rewriting a number, does not exist.
- **A check aimed at a guess passes by looking at nothing**
  (`.planning/protocol/dispatch.md` §Verifying a return): a pin rewritten by
  habit is that check. An entry with a reason and an owner is re-checkable.
- **Every class names a gate or the reason none can exist** (`enforcement/N21`):
  the residue file is that reason, per site.

## What it reaches

`E201`'s gate (phase 34, `tools/test/shape-census.sh`), `enforcement/N12`'s TFn
census, `enforcement/N46`'s `.chiral` count (its R8), and every counting gate
after them. Each owes a revisit against this note.
