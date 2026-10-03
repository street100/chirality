---
node: decision-program-kinds
layer: decision
related: [decisions/decision-profiles, decisions/decision-reflective-floor, records/author-calls, records/findings, arcs/surface-syntax-arc, arcs/file-types-arc]
status: settled
updated: 2026-10-02
---

# Decision: five kinds of program, each a declared type its file inhabits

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

## Amended 2026-10-02: five kinds, raw is the module

Worked further with the author the same day.

**Raw `.chiral` is the module kind and the standard for modularity.** The
author: *"We want raw .chiral to reflect module split and modulary perfectly
naturally and have that set as the standard for how to make programs modular."*
A module's key is already its root-relative path (`MAP.md` §The module key), so
one raw file is one module. ⚑ *The session added here that every other kind
translates to a raw module, the kind being the declared type that module
inhabits. The author corrected it the same day; see §Each kind has its own job.* The `.chiral` files that hold
another kind today move to it: 14 define an entry, 5 meet the profile test, 6
hold data only (`.planning/FORM-INVENTORY.md:651` onward).

**A check is data, the facet `<name>.m.case`.** `check` stays the brokering facet
it was ruled as on 2026-09-23 (`records/author-calls.md:57`). The author, on
folding checks in: *"Just case."* A case declares its subject, its expected
verdict and the element it serves.

**`.profile` stays its own kind: the typed compiler entrypoint, to be expanded.**
The author: *"Just case. .profile stays .profile."* and *"It sounds like its a
typed compiler entrypoint that needs to be expanded on"*. Today the built
`(profile ...)` form carries a port set the emit gate reads, a totality flag the
totality gate reads, a target looked up once and read by nothing after, and a
memory clause read by nothing (`.planning/FORM-INVENTORY.md:146-176`). The
conformance check `docs/decisions/decision-profiles.md:79-85` states is unbuilt.

| kind | file | must declare |
|---|---|---|
| module | `.chiral`, raw | its coordinate, its imports, its exports |
| program | `.prog`, the coder view | a module with an entry |
| port | `.port` | crossings only, no bodies. ⚑ *"Each effectful" was the 2026-10-02 first-turn reading; the raw-layer ruling below puts the prelude's pure `->` primitives in a port too* |
| profile | `.profile` | the typed compiler entrypoint: the entry def and its type, the target, the modules, the port set, the guarantees |
| data | `<name>.m.<facet>` | a declared type and literal values; facets `conf`, `check` (brokering), `type`, `gram`, `case` (checks) |

The six-kind table above stands as the ruling of 2026-10-02's first turn and is
superseded by this one.

**The profile owns the entry.** Put to the author: the profile names the entry
def and its type, the target, the modules it assembles, the port set and the
guarantees, so a build always compiles a profile, a program is a module defining
the def the profile points at, two programs can share a profile and one program
can build under two. The author: *"Yes exactly the picture"*. It retires the
entry name fixed in three places today (`prog/compiler.prog:18`,
`bin/chirality:88-96`, the CLI help; `.planning/FORM-INVENTORY.md:146-176`).

## Amended 2026-10-02: each kind has its own job

The author, verbatim, correcting the session's reading that every kind
translates into every other:

> "i think its that you think everything should translate to everything ? but
> it wouldnt be able to work that way. Like, the point of .port is that a port
> is used by a program so you separate. .profile is a way to get a functional
> thing out of the language by telling the compiler what to put together. .prog
> would be the language form that uses a parser to turn a more specified
> language into .chiral parts which become machine code. .m.whatever would be a
> bunch of things that translate to some things and not others and the bit is
> making them work together easy so building a program is more semantically
> obvious. The other end of this is being able to do things like putting
> .chiral under the hood so you can code in whatever until you have functional
> moving parts and directly the full lowering steps happen under the hood. (we
> can minimize the language a fucking shit ton using this stuff)"

| kind | its job |
|---|---|
| `.chiral` | raw, under the hood. The modular parts the lowering steps run on |
| `.prog` | the language form: a more specified language a parser turns into `.chiral` parts, which become machine code |
| `.port` | a port, kept separate because programs use it |
| `.profile` | tells the compiler what to put together to get a functional thing; it owns the entry |
| `<name>.m.<facet>` | each facet translates to some things and not others; the point is that they work together easily, so building a program reads by meaning |

**Translation is directed and partial.** A kind lowers into the raw parts its
job needs, and a facet feeds only the things it is for. **The payoff is a small
raw core:** the views carry the domain forms, so raw `.chiral` can shrink to
what the lowering needs.

## Amended 2026-10-02: the raw layer is two shapes

Put to the author: `.port` is declared a port and only declares crossings,
`extern` and `porttype`, holding no `def` or `lam`; `.chiral` is individual
modules that use `.port` files and may hold no `extern` or `porttype`. `def`,
`data` and `declare`, the forward signature, stay in `.chiral`. The prelude's
primitives move to a `.port` too: a primitive is bound at link time like any
crossing, and `enforcement/N27` keeps a `->` extern honest about issuing no
syscall. The author: *"This is 100% the rule and makes this so much simpler
because this can just be the whole raw layer and we can choose to offload it in
full to parsing that verifies something higher can lower to this and lower
further. Need to pre-mint these parts and home in enforcement"*.

| raw file | must hold | may not hold |
|---|---|---|
| `.port` | at least one `extern` or `porttype` | any `def` or `lam` |
| `.chiral` | a module's code, using ports by import | any `extern` or `porttype` |

**A port keeps the types its own crossings use.** Measured 2026-10-02: 18 `data`
forms sit in 5 of the 9 `lib/ports/*.port` files, each a shape a crossing in
the same file takes or returns (`RecvR` and `Poll2R` in `sock.port`, `PtyReadR`
in `pty.port`), and every port file imports. ⚑ *Corrected 2026-10-03 by the `enforcement/N46` design (`76aee00`): 14 of the 18 are such shapes. `PtyAcqR` (`lib/ports/pty.port:19`) is returned by an ordinary function in `lib/capability/session.chiral:31`, and `Key`, `KeySeq`, `Keymap` (`lib/ports/tty.port:13-23`) are the editor's key types, used only under `prog/scriba/`. The session put the rule on a premise false for four forms.* Put to the author: a `.port` may
hold `import` and a `data` that one of its own crossings names in its
signature, and nothing else; a `data` no crossing in the file uses is refused.
The author: *"you get it"*.

**The four move out, and the clause reads transitively.** Put to the author on
2026-10-03 with the four named: hold the rule and move them, admit any `data`,
or gate the clause off. The author: *"A"*. `PtyAcqR` moves beside its producer
in `capability/session`; `Key`, `KeySeq` and `Keymap` move to a module of their
own. A port's `data` is one a crossing in the file names, or one named by the
fields of such a `data` (`docs/arcs/parts/enforcement-N46.md` §2 Reading 4).

| raw file | must hold | may also hold | may not hold |
|---|---|---|---|
| `.port` | at least one `extern` or `porttype` | `import`; `data` a crossing in the file names | `def`, `lam`, any other `data` |
| `.chiral` | a module's code, using ports by import | | `extern`, `porttype` |

**The raw layer is these two shapes, and nothing more.** Every higher view is a
parser that verifies its input lowers to this layer, and the lowering chain runs
from here down.

Measured 2026-10-02 at `cdfc3d1`: 51 externs sit in `lib/ports/*.port`; 80 sit
in 24 files elsewhere, 35 of them the prelude's `->` primitives in
`lib/prelude/prelude.chiral`; `porttype` appears outside `lib/ports/` in
`lib/capability/secret.chiral`, `prog/prapanca/backend.chiral` and six samples
and fixtures. Nothing checks either half today
(`.planning/FORM-INVENTORY.md:840`).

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
