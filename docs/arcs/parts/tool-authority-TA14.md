---
row: tool-authority/TA14
arc: tool-authority
title: no linear capability minted from a raw word outside an open or a receive. `adopt-fd` (`lib/ports/fd.port:32`) mints an `Fd` from any `I64`, and two mints over one descriptor check. Re-run 2026-10-01: two `adopt-fd` over one `open-rw` result, each consumed by `fd-close`, passes `bin/chirality check`, a double close of one descriptor and the aliasing [[bug-classes]] `:45` names. `load-extern-linear` (`lib/module/loader.chiral:484-491`) asks only that a linear result enter through a `=>` crossing, which `adopt-fd` meets by construction (`fd.port:25-31`); the boxed-result hole is `checker-core/CK18`'s. **Wanted**: the mint rule as a refusal with a judgment arm and an assertion, the double mint as its case, and `adopt-fd` retired once `TA13` and `TA6` carry the two mints the rule admits. The four `prog/samples/e124_*` fixtures mint through `adopt-fd` and move with it. **Design question**: how the loader tells an open or a receive from any other `=>` crossing, a mint class declared in the port or a closed name list. **Blocking condition**: retirement waits on `TA13` and `TA6`; the refusal does not
kind: law
origin: new
req: 1, 3
status: blocked
updated: 2026-10-03
---

# tool-authority/TA14: no linear capability minted from a raw word outside an open or a receive. `adopt-fd` (`lib/ports/fd.port:32`) mints an `Fd` from any `I64`, and two mints over one descriptor check. Re-run 2026-10-01: two `adopt-fd` over one `open-rw` result, each consumed by `fd-close`, passes `bin/chirality check`, a double close of one descriptor and the aliasing [[bug-classes]] `:45` names. `load-extern-linear` (`lib/module/loader.chiral:484-491`) asks only that a linear result enter through a `=>` crossing, which `adopt-fd` meets by construction (`fd.port:25-31`); the boxed-result hole is `checker-core/CK18`'s. **Wanted**: the mint rule as a refusal with a judgment arm and an assertion, the double mint as its case, and `adopt-fd` retired once `TA13` and `TA6` carry the two mints the rule admits. The four `prog/samples/e124_*` fixtures mint through `adopt-fd` and move with it. **Design question**: how the loader tells an open or a receive from any other `=>` crossing, a mint class declared in the port or a closed name list. **Blocking condition**: retirement waits on `TA13` and `TA6`; the refusal does not

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a value of a linear `porttype` comes into existence only through
  an extern its porttype's declaration admits, as an open or a receive, and the
  loader refuses every other extern whose result holds one. `adopt-fd` leaves
  the tree, and two `Fd`s over one descriptor stop checking.
- **Serves:** requirement 1 of [[arcs/tool-authority-arc]], "Every
  name-to-descriptor crossing is declared inside `lib/ports/`", whose boundary
  holds only if a descriptor cannot also be minted from a word; and
  requirement 3, a descriptor handed to a peer (`docs/arcs/tool-authority-arc.md`
  §Requirements item 3), whose
  receive half (`TA6`) is the second mint the rule admits.
- **Goal:** [[goals/enforcement]], condition 1, through the [[bug-classes]] row
  "a capability forged from a raw value" (`docs/definitions/bug-classes.md:394`,
  property P1.f at `:271`, sourced at
  `docs/decisions/decision-tool-capability.md:146-150`), owner cell naming
  `TA14` for the rule and its refusal. [[goals/coding-agent]], condition 1,
  for the grant a held `Fd` is supposed to prove.

## 2. What the tree holds

Measured 2026-10-03 at `4b5c675`.

### The probe, reproduced first

`bin/chirality check` on scratch programs, each importing `prelude/prelude`:

| probe | program | result |
|---|---|---|
| P1, TA-01's | `ports/fd`, `ports/file`; `open-rw` once, `adopt-fd` twice over the one raw result, each `Fd` closed by `fd-close` | **OK**. One descriptor, two linear `Fd`s, two closes. TA-01 reproduces |
| P2 | `ports/fd`; a program-declared `(extern my-adopt (=> I64 Fd))`, its result closed | FAILED at emit, `extern does not lower: my-adopt`. The type check accepted it |
| P3 | `ports/fd`; `(data Two () (two (1 a Fd) (1 b Fd)))` and `(extern fd-dup2 (=> (1 f Fd) Two))`, both `Fd`s closed | FAILED at emit, `extern does not lower: fd-dup2`. One `Fd` in, two out, accepted by the type check |
| P4 | a program-local `(porttype Cap)` with `(extern cap-from (=> I64 Cap))` | FAILED at emit on `cap-drop`. Accepted by the type check |
| P5 | `ports/sock`; `(extern adopt-fd (=> I64 Sock))` | FAILED at load, `extern redeclared: adopt-fd`, because `ports/sock` loads `ports/fd` |
| P6 | the `e124_*` pattern: a program-local `(porttype Fd)`, `adopt-fd` and `fd-close`, two `adopt-fd` over one word, both closed | **OK** |

The only refusals any probe met are incidental: the lowering is keyed by name
(`lib/lowering/tal/erase.chiral:120`, `lib/lowering/tal/crossing-wraps.chiral`),
so a mint whose name no table holds fails at emit, and a name already declared
fails as a redeclaration (`lib/module/loader.chiral:475`). Neither judges a
mint. P1 and P6 pass outright.

### The bank

- **[[banks/capability]] Shard B** (`docs/banks/capability.md:131-164`):
  non-forgeability is four mechanisms, and the first is "the porttype has no
  constructor ... the only way to obtain one is a host-bound `extern`" (`:135-139`).
  The bank names no rule on **which** extern. Any module may declare one, and
  P2 to P6 show the type check accepts every such declaration. Tier 1 is whole
  against a constructor and open against an extern.
- **[[banks/port]]**: a crossing is a typed `extern`; the registry is a naming
  boundary (`lib/ports/fd.port:9-12`).
- **FD-71 §design hints** (`records/findings.md:2722`): "Mint only in the
  declaring module", after WASI `resource.new` and CHERI provenance; `:2723`,
  attenuation consumes its source.
- **Settled ground.** A `porttype` is declared only in a `.port`
  (`docs/decisions/decision-program-kinds.md:139-140`), unenforced until
  `enforcement/N46`. Possession is a linear port value
  (`docs/decisions/decision-effect-facets.md:32-33`).
  `docs/decisions/decision-grade-factors.md:58` and `:165` state the root grant,
  authority minted only from a linear port value the profile hands down. That
  note is reopened (`:11`) and ruled superseded 2026-10-02 (`:25`); this design
  leans on it for nothing the other two do not already settle.

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| a linear result must enter through `=>` | `load-extern-linear`, `lib/module/loader.chiral:484-491` | ENFORCED | every extern load |
| the result read at its head only; a porttype in a data field is unseen | `ty-result-linear`, `lib/typing/kernel.chiral:367-372` | IMPLEMENTED | `loader.chiral:486`. The boxed hole is `checker-core/CK18`'s |
| porttypes install globally, before data, unique by name | `install-porttypes`, `lib/surface/parse.chiral:1414-1426`; `load-atom`, `loader.chiral:502-508` | ENFORCED | `load-source`, `lib/module/load-batch.chiral:103` |
| the porttype form, a name and optional index binders | `handle-porttype`, `lib/surface/parse.chiral:688-710`; `(porttype Pool (n I64))`, `lib/ports/pool.port:13` | IMPLEMENTED | the hoisted phase |
| per-module mint set, read from the charge | `mints-of`, `loader.chiral:234-247` | IMPLEMENTED | `build-sheet`. A `.port` carries no `(module ...)` coordinate (0 of 9, measured), so nothing is charged to any port and its sheet is never built |
| a load-time refusal over a module's content | `cat-fenced`, `loader.chiral:295-300` | ENFORCED | coordinate close |
| the evidence-bearing refusal precedent | `r-arrow (what Subject) (result Str)`, `lib/typing/diag.chiral:133` | ENFORCED | `loader.chiral:491` |
| `Judg`, 38 evidence-free arms | `lib/typing/diag.chiral:99-113` | ENFORCED | `checker-core/CK19`'s denominator |
| the forged mint | `(extern adopt-fd (=> I64 Fd))`, `lib/ports/fd.port:32`, lowered `nb-id` at `erase.chiral:120` | IMPLEMENTED | 13 call sites in 11 files, below |
| the forgery named as a zero | `pe-forge-fd`, `tools/test/samples/e170_port_zeros.prog:94`, header `:23-28` | SEEDED | no assertion refuses it |

### Every mint in the tree today

A mint is an extern whose result, in some arm, holds more values of a porttype
than its quantity-1 parameters of that porttype. Census over every `porttype`
and every extern returning one:

| porttype | declared | mint | from | lowered | callers |
|---|---|---|---|---|---|
| `Fd` | `fd.port:16` | `adopt-fd` | `I64`, the descriptor word itself | `nb-id` | 13 |
| `Fd` | | `pool-create`, in `PoolR`'s second field (`pool.port:15`, `:26`) | a size | `crossing-wraps`, memfd | 3 |
| `Pool` | `pool.port:13` | `pool-create` | a size | `crossing-wraps` | 3 |
| `Sock` | `sock.port:16` | `sock-connect`, `nb-sock-connect-in` (`:54`, `:60`) | an address | `crossing-wraps` | 9, 1 |
| `Sock` | | `socketpair` (`:63`), two per call | nothing | `crossing-wraps` | 6 |
| `Sock` | | `sock-accept` (`:65`), consuming an `LSock` and returning it with a new `Sock` (`:28-30`) | a held listener | none found | 1 |
| `LSock` | `sock.port:17` | `sock-listen` (`:64`) | an address | none found | 1 |
| `Pty` | `pty.port:14` | `adopt-pty` (`:36`) | `I64`, the master word | none found | 1, `lib/capability/session.chiral:46` |
| `Env` | `clock.port:19` | `env-open` (`:39`), commented as deleted when the profile hands caps (`:36-38`) | `Unit` | none found | 6 |
| `Clock`, `Timer` | `clock.port:17-18` | none | | | held only from a root grant |
| `Secret` | `lib/capability/secret.chiral:21` | `secret-seal` (`:36`) | `Bytes` | none found | 1 |
| `Backend` | `prog/prapanca/backend.chiral:32` | `backend-open` (`:37`) | `Str`, a base URL | `nb-id` (`erase.chiral:124`) | 42 in 25 files |

Every other extern taking a porttype hands it back at most once per arm:
`sock-send-fd`'s error arm returns the `Fd` it took (`sock.port:50-52`),
`poll2` two `Sock`s for two (`:27`), `pool-write` and `be-peek` one for one.
Conservation per porttype separates the mints above from these by type alone.
"none found" means no `"<name>"` key in `lib/lowering/`.

### `adopt-fd`'s callers

`prog/shilpa/tools-fs.chiral:32`, `prog/scriba/file-io.chiral:37`,
`prog/samples/prapanca-flow-conform.prog:52`,
`prog/samples/prapanca-run-conform.prog:49`,
`tools/test/samples/e141_conformance.prog:47`,
`tools/test/samples/e170_port_zeros.prog:94`, the four `prog/samples/e124_*`
fixtures (each declaring its own `porttype Fd` and `adopt-fd`, e.g.
`e124_reject_double_close.prog:8-10`, `:25`), and three inline programs in
`tools/test/linear-mint.sh:256`, `:261`, `:262`. Every one adopts the result of
an `open-rw` or an integer literal. **None adopts a received descriptor**, and
no receive exists to adopt from.

### Compiler closure

`chirality_blob_file "lib:prog" prog/compiler.prog` holds `typing/diag`,
`typing/kernel`, `module/loader`, `surface/parse` and all nine `ports/*`
modules, measured 2026-10-03. The compiler calls `adopt-fd` nowhere; the name
appears only as the lowering's table string.

## 3. The delta

1. **No judgment on mints.** The loader asks a linear result to enter through
   `=>` and asks nothing about which extern may produce it. P1 and P6 check.
2. **No home for the admission.** Nothing records which externs a porttype
   admits as mints, and nothing could: ports carry no coordinate, so the
   per-module `mints-of` reading is never built for them, and porttypes install
   globally before any extent is known.
3. **Mint detection reads one level.** `ty-result-linear` sees `Fd` and misses
   `PoolR`'s `Fd`, `ConnR`'s `Sock`, and P3's two `Fd`s. Every descriptor mint
   in the census returns its porttype inside a data result.
4. **`adopt-fd` and `adopt-pty` exist** and are the only mints whose input is
   the referent's own word.
5. **No assertion and no mutant** on any of it; `pe-forge-fd` records the zero
   and refuses nothing.

**Verdict:** a real delta.

## 4. The shapes

Every shape needs §3 item 3, the per-porttype count read through data fields.
They differ in where admission lives.

### Shape A: a closed name list in the checker
- **Form:** a compiler-source table of `(extern, porttype)` pairs beside
  `crossing-wraps`, read by `load-extern-linear`; any mint not in it refused.
- **Costs:** the authority set for every port lives in the compiler; a new port
  needs a compiler edit and a fixpoint build. The table and the `.port` text
  are two statements of one fact.
- **Forbids:** any unlisted mint. Says nothing about open versus adopt unless
  the table carries a class.

### Shape B: the porttype names its mints, with a class
- **Form:** the `porttype` form gains a mint clause naming each admitted extern
  and its class from a closed vocabulary, `open` or `receive`. A mint whose
  extern the clause does not name is refused at load. A porttype with no clause
  is minted by no extern.
- **Costs:** a parse change in `handle-porttype`, a field holding the clause
  beside the linear-atom registry, a clause on seven porttypes. The surface
  must not collide with an index binder (`(porttype Pool (n I64))`).
- **Forbids:** every mint the declaring port did not name. Because `load-atom`
  refuses a second `porttype` of one name (`loader.chiral:502-508`), the clause
  is the single authority tree-wide, and a module that cannot redeclare the
  porttype cannot widen its mints. Needs no extent identity. An admitted class
  word is a claim the checker cannot test; the census in §5 accounts it.

### Shape C: mint only in the declaring module (FD-71, WASI)
- **Form:** any extern charged to the same extent as `(porttype P)` may mint
  `P`; any other is refused.
- **Costs:** extent identity for uncoordinated modules, which does not exist
  (§2: 0 of 9 ports carry a coordinate, and the close is a no-op without one).
- **Forbids:** P2, P5. Admits `adopt-fd`, since `fd.port` declares both, so it
  does not meet the row. Refuses `pool-create`'s `Fd`, a real memfd open
  declared in `pool.port`.

### Shape D: the mint must lower to a syscall
- **Form:** an admitted mint must name a `crossing-wraps` key; an `nb-id` peel
  is refused.
- **Costs:** none at parse. Reads the lowering at load, which `E204` already
  does (`loader.chiral:469-471`).
- **Forbids:** `adopt-fd` and `backend-open`. Admits any syscall declared as
  returning `Fd`, so a `write` re-declared to return an `Fd` passes. Too weak
  alone, and five mints in the census lower nowhere yet.

## 5. The call

- **Chosen: Shape B.** It is FD-71's declaring-module hint placed where the tree
  can hold it: the porttype's own declaration, unique by name, installed before
  any extern loads. It meets the row's design question with a mint class
  declared in the port, and refuses `adopt-fd` where C admits it. A keeps the
  authority out of the port that owns the type.

**The rule.** At every extern load, for each porttype `P`, count `P` in each arm
of the result, read through data fields, against the quantity-1 parameters of
type `P`. Where some arm holds more, the extern mints `P`, and it loads only if
`P`'s clause names it. Otherwise `ld-err (r-mint (subj-extern name) P)`.

**The probe cases under the rule.** P1: `adopt-fd` is in no clause, so
`fd.port` itself no longer declares it, and the program is refused at its own
`adopt-fd` declaration. P2, P3, P4, P6: refused at load by name, before emit. P5:
refused as now.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which sites may produce a value of a porttype | RESOLVED: the externs its clause names, of class `open` or `receive` | Shape B. `docs/decisions/decision-program-kinds.md:139-140` puts the porttype in its `.port`; FD-71 (`records/findings.md:2722`) |
| 2 | How the checker knows an extern is a mint | RESOLVED: per-porttype conservation, read through data fields | structural, from the type alone; §2's census separates every mint from every hand-back. The field walk closes `checker-core/CK18`'s boxed hole by the same reading, so `CK18`'s wanted shrinks to its assertion, which this element's gate supplies for the porttype case |
| 3 | `adopt-fd` | RESOLVED: retired. Removed from `fd.port`; its 13 call sites move to `TA13`'s `Fd`-returning opens or become negative fixtures | no class admits a mint whose input is the referent's word. `e170`'s `pe-forge-fd` and the double mint become refusal fixtures; the `e124_*` four take their `Fd` from `open-rw` |
| 4 | The row's blocking line: retirement waits on `TA13` and `TA6`, the refusal on neither | RESOLVED, deviating: both wait on `TA13`, neither on `TA6` | measured: no caller adopts a received descriptor (§2). The refusal cannot land while `adopt-fd` stands, since a clause admitting it is the forgery the rule exists to refuse. The row is session-written and quotes no author |
| 5 | `adopt-pty` | RESOLVED: retired with `adopt-fd` | same reason. Its one caller, `lib/capability/session.chiral:46`, wraps an `open-rw` result that `TA13` retypes; the `Pty` mint it then needs is unrostered, below |
| 6 | `pool-create` minting `Fd` from `pool.port` | RESOLVED: `Fd`'s clause names it, class `open` | a clause names externs by name, which `load-extern` keeps unique (`loader.chiral:472-475`); memfd is a kernel open |
| 7 | A clause name re-declared by a module that never loads its home port | DEFERRED(`tool-authority/TA12`) | P5 shows redeclaration refused when the port is loaded. A module that skips the port and declares a clause name at its own type is an extern outside the floor, which `TA12` refuses |
| 8 | A program-local porttype with its own clause | DEFERRED(`enforcement/N46`) | the `.prog` porttype is N46's refusal. Without N46, a program can admit its own mint for its own atom, and no capability of the tree's is reached |
| 9 | The refusal's arm | RESOLVED: a `Reason` arm `r-mint (what Subject) (cap Str)` | it carries evidence, the porttype, on `r-arrow`'s precedent (`diag.chiral:133`). It adds one refusal to `checker-core/CK19`'s count. `CK19` as written counts the 38 `Judg` arms, which already misses `r-arrow`; its census owes the `Reason` refusals, and this design hands it that measurement |
| 10 | Mutant | RESOLVED: one run mutant, this element's own | `checker-core/CK26` is owed a mutant per arm; this arm arrives with one, so `CK26`'s backlog does not grow. Ruled register row `records/author-calls.md:549`: every gate owes a run mutant, cost picks the tier |
| 11 | Compiler source | RESOLVED: in the closure; the BUILD RULE applies | §2: `typing/diag`, `typing/kernel`, `module/loader`, `surface/parse` and the nine ports are in the compiler's blob. `build-new → test → promote`, generations to a byte-identical pair (`docs/definitions/working-discipline.md:15-45`). The compiler's own ports must pass the rule; it calls no `adopt-fd` |
| 12 | The admitted set, accounted | RESOLVED: a census over every clause entry, blocking on anything unaccounted | ruled register row `records/author-calls.md:551`, [[decisions/decision-census-gates]]: each admitted mint listed with `file:line`, its kernel act as the reason, and its owning row; unlisted, stale or unreasoned entries block |
| 13 | The three porttypes minted from a plain value with no kernel act: `Env` (`env-open`, `Unit`, 6 callers), `Backend` (`backend-open`, `Str`, 42 calls in 25 files), `Secret` (`secret-seal`, `Bytes`, 1 caller) | **NEEDS-AUTHOR** | the row's two classes refuse all three. Recommendation below |

**NEEDS-AUTHOR Q13.** *In plain words:* three capability types are made today
from an ordinary value, and the rule as the row states it would refuse all
three and break 49 call sites. `Env` is grabbed from nothing, and its own port
says the grab is temporary until the profile hands it down. `Backend` wraps a
URL string and exercises nothing itself; its connections go through
`sock-connect`, an admitted open. `Secret` wraps bytes the program already
holds, so holding it grants nothing the bytes did not.
**Recommended:** the vocabulary gains a third word, `seal`, for a porttype whose
mint wraps a plain value the program already holds; `Secret` and `Backend`
take it. `env-open` takes `open`, since the environment block is a referent the
kernel placed at exec and the program holds as no word; who may call it is the
frozen port set's question (Shard B tier 2), and the root grant that retires it
is unrostered, below. **Alternatives:** (a) refuse all three now, which waits
the element on an unbuilt root grant and moves 42 `Backend` calls; (c) scope
the rule to descriptor porttypes, which leaves four porttypes ungoverned.

## 6. The mint packet

Held: `status: blocked` on Q13, and the build waits on `tool-authority/TA13`.

- **Elements:** one. The rule refuses `adopt-fd` at its declaration, so the
  refusal and the retirement constrain each other and land together. The census
  is the rule's account and ships in its gate.
- **Band:** `E240-E259` per [[decisions/decision-lane-split]]; none drawn yet.
- **Catalog row:**
  `| E<NN> | **A linear capability mints only where its porttype admits it.** Each porttype names its admitted mints, class open or receive; an extern whose result holds more of a porttype than it consumes, read through data fields, loads only if that porttype's clause names it, else r-mint. adopt-fd and adopt-pty retired | law | WASI resource.new (FD-71) | external | bug-classes :394, P1.f; Shard B tier 1 named which extern nowhere; probe P1 and P6 check today | SH |`
- **Ledger row:**
  `| E<NN> | module/loader, surface/parse, typing/kernel, typing/diag, ports/* | design | **The mint rule.** A porttype's clause is the only admission of a mint; adopt-fd retired. | tool-authority/TA14, TA-01 | SH |`
- **The gate.** A new phase, `tools/test/mint-rule.sh`, at the next free number.
  - Positive: `open-rw` returning `Fd` (after `TA13`) and `sock-connect`
    returning `ConnR` load and run; `sock-send-fd`, `poll2` and `pool-write`
    load as hand-backs; a porttype with no clause and no mint loads.
  - Negative, each asserting `r-mint` and the porttype in the message: the
    double mint, a program declaring `(extern adopt-fd (=> I64 Fd))` beside
    `ports/fd` and adopting one word twice; P3's dup; a boxed mint through a
    `->` data result; P6's local porttype with no clause; `pe-forge-fd`, moved
    from `e170` into the phase as a refusal.
  - Census: every clause entry tree-wide read from the loaded clauses, compared
    to an account file of `porttype extern class file:line reason owner`, on
    [[decisions/decision-census-gates]]'s three blocking findings and its view.
  - Mutant, run: a compiler built with the admission returning `ld-ok`; every
    negative above must turn OK against it. Expensive tier, since it costs a
    compiler build.
- **Size:** about 25 files and 450 lines. Rule and walk 80 lines over
  `loader.chiral`, `kernel.chiral`, `parse.chiral`; diag arm and render 10;
  clauses on 7 porttypes; 13 `adopt-fd` sites and 1 `adopt-pty` site rewritten
  over 12 files, most shrinking once `TA13`'s opens return `Fd`; 6 fixtures,
  a gate script and an account file about 200. Basis: §2's census, `E204`'s
  phase 37 (`tools/test/extern-honesty.sh`) as the nearest built analogue.
- **Related:** [[arcs/tool-authority-arc]], [[banks/capability]],
  [[decisions/decision-census-gates]], `checker-core/CK18`, `CK19`, `CK26`,
  `enforcement/N46`, `tool-authority/TA6`, `TA12`, `TA13`.

### Needed and unrostered

| need | why | where it would sit |
|---|---|---|
| the pty master opened as a linear `Pty` | `adopt-pty` retires; `session.chiral:46` then needs a mint, either a `pty.port` open of `/dev/ptmx` returning `PtyAcqR`, or a class that consumes the master `Fd` (FD-71 `:2723`, attenuation consumes its source) | `tool-authority`, G4, beside `TA7` |
| the root grant: a profile handing a porttype down to `main` | `Clock` and `Timer` have no mint, so nothing obtains one; `env-open` is marked temporary at `clock.port:36-38` | `ownership-and-trust` or the profile arc; not `TA` |
| `CK19`'s census counting `Reason` refusal arms | `r-arrow`, `r-linear`, `r-usage` and `r-mint` refuse and sit outside `Judg`'s 38 | an amendment to `checker-core/CK19`, carried by its revisit |
| five mints that lower nowhere | `sock-accept`, `sock-listen`, `adopt-pty`, `env-open`, `secret-seal` have no lowering entry; the gate's positive set cannot run them | `TA5` covers `sock-send-fd` alone; `sock-listen` and `sock-accept` are named at `tool-authority-arc` §3 G3 and held by no row |
