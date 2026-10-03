---
node: decision-program-kinds
layer: decision
related: [decisions/decision-profiles, decisions/decision-reflective-floor, records/author-calls, records/findings, arcs/surface-syntax-arc, arcs/file-types-arc]
status: settled
updated: 2026-10-02
---

# Decision: six kinds of program, each a declared type its file inhabits

## The fork

What structure a chirality file owes depends on what kind of program it is, and
today nothing states the kinds. Measured over 407 files, the tree holds 26 kinds
by role and the extension tells almost none of them apart
(`.planning/FORM-INVENTORY.md:651`). Every `.prog` holds one `compile-main` as
its last form and nothing checks it (`:786`); fields are stated twice and never
compared (`:815`); required structure is held by habit (`:840`). The grammar
work cannot draw required fields until the kinds are fixed
(`.planning/SYNTAX-REWORK.md` §The grammar order, step 2).

## The ruling

Put to the author 2026-10-01 as six kinds collapsed from the 26 by what a file
must declare. Ruled 2026-10-02, in session: *"Golden if we agree data is .m. and
it stays the canonical pattern to have multiple view"*.

| kind | must declare |
|---|---|
| module | its coordinate (category and altitude), its imports, its exports |
| port | crossings only, each effectful, no bodies |
| data | a declared type, and values built from constructors and literals only |
| program | its entry at a fixed entry type, and a profile naming its port set and target |
| check | what it checks, its expected verdict (accept, or reject with the judgment named), and the element it serves |
| profile | a frozen port set and a target requirement |

**Data is the `.m.` family, and `.m.` stays the canonical pattern for several
views of one thing.** The compound suffix `<name>.m.<facet>` was ruled
2026-09-23 (`records/author-calls.md:56`), and the manifest realm is its home
(`:60`). One datum carries several facets, each a view under the same name.

Demos, tools and the compiler are programs. Gate fixtures and samples are
checks, and a check's verdict and element replace the tag the tree now writes
in a filename, a header and a gate script at once. Prelude, lowering and the
other library directories are modules, told apart by their coordinate.

## Why

- **P1, express everything** (`PRINCIPLES.md:23-31`): a kind the language cannot
  state is a requirement nothing can check. Stating the kind as a type makes it
  gateable.
- **P4, the safe path is the cheap path** (`PRINCIPLES.md:123-131`): when the
  kind's type demands the fields, a well-formed file is the default shape and a
  missing field is a refusal naming the field.
- **Recognize the whole input first** (`records/findings.md` FD-67, `:2308`): a
  file's kind is part of its input, so it is checked before any form is acted on.
- **Profiles already conform by type** (`docs/decisions/decision-profiles.md:79-85`):
  a program's fit to its target is the same mechanism one level up.

## What this does not decide

- The surface spelling of each kind's fields. That is the coder grammar,
  `surface-syntax/SY3`.
- How a file names its kind: one extension per kind, or a kind stated inside the
  file. That is the next question of this design.
- The entry's fixed type. Today the 198 entries use five types
  (`.planning/FORM-INVENTORY.md:146`).
- Whether the six admit a seventh. The candidate kinds of
  `.planning/FILE-KIND-STRUCTURES.md:460-471` stay unruled.
