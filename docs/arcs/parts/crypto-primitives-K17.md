---
row: crypto-primitives/K17
arc: crypto-primitives
title: the user-naming refusal: the crypto modules carry no identity, principal or permission type, and something checks it
kind: law
origin: new
req: 6
status: audited
updated: 2026-10-04
---

# crypto-primitives/K17: the user-naming refusal: the crypto modules carry no identity, principal or permission type, and something checks it

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** no crypto module declares or names a type that records a
  person, a principal or an access-list entry, and a native gate refuses any
  crypto module that does, by every route a name can reach it.
- **Serves:** requirement 6 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:142-144`), "Nothing in this arc names a
  user. Observable: the crypto modules carry no identity, principal or
  permission type." The requirement cites `.planning/CRYPTO-TRANSLATION.md` §15
  for why, and that file's decision `T17` names this row: "the refusal that
  keeps §15's loop broken, and where it is enforced"
  (`.planning/CRYPTO-TRANSLATION.md:598`, ST).
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-04. Citations into `.planning/` are session-tier, and this
design rests on them only where marked (ST).

- **Bank:** [[banks/capability]]. Its refraction is the row's premise: "A
  capability IS a [[banks/port]] held ... There is no permission record to
  consult" (`docs/banks/capability.md:54-55`). The shard this row touches is a
  negative one. Nothing in the tree is a permission record, and requirement 6
  stops the crypto layer from growing one. No bank names a user or a principal,
  and none is built here: the row refuses a concept and builds none.

### Why the refusal exists, and what "user" means here

| what exists | where | rung | reached by |
|---|---|---|---|
| the stratification: "the crypto layer knows keys and never knows users. A key names no person"; layers 0 primitives, 1 custody, 2 identity, 3 capability, 4 user model, each reading only those below (ST) | `.planning/CRYPTO-TRANSLATION.md:536-546` | DESIGNED | requirement 6 |
| "An access list asks who the holder is ... A capability asks whether the token is held, which needs nothing above the token" (ST) | `.planning/CRYPTO-TRANSLATION.md:548-551` | DESIGNED | requirement 6 |
| "nothing in the crypto layer names a user", which "belongs as a stated refusal" (ST) | `.planning/CRYPTO-TRANSLATION.md:567` | DESIGNED | this row |
| ruled: "A person is a user, and a user holds nothing ... A user is its own access layer: a typed verifier of what that user may use, checked beside possession" | `records/author-calls.md:614` | ruled | `docs/arcs/key-custody-arc.md:598` |
| ruled: "A capability is the yes that a typed key match returns ... It names no holder, and no holder identity enters the check" | `records/author-calls.md:620` | ruled | `crypto-primitives/K31`; `docs/arcs/key-custody-arc.md:599` |
| prior art: "No surveyed model names whose a capability is", across nine published capability models | `records/findings.md:2703` (FD-71 §2.9) | pinned | `:620` |
| rows that cite requirement 6 as their bound: the grant (`K31`), shares over disjoint routes (`K40`), a key through a relationship (`K41`), the published key's name, "a mark or a route and never a user" (`K42`), the check at unlock (`K60`) | `docs/arcs/crypto-primitives-arc.md:232`, `:563`, `:564`, `:565`, and `:1255` in its text (its requirement column reads 1, 7, 8) | open; `K42` designed | none |

### The modules the refusal reads

| what exists | where | rung | reached by |
|---|---|---|---|
| three crypto modules, 469 lines: ChaCha20 (163), Poly1305 (245), Keccak-p (61) | `lib/crypto/chacha.chiral`, `lib/crypto/poly1305.chiral`, `lib/crypto/keccak-p.chiral` (`wc -l`, 2026-10-04) | built; Keccak-p building as E205 | phases 31 and 38 |
| their imports: `prelude/prelude` in all three, and `crypto/chacha` in Poly1305 | `lib/crypto/chacha.chiral:11`, `lib/crypto/keccak-p.chiral:10`, `lib/crypto/poly1305.chiral:16-17` | built | — |
| the types they declare: `St`, `Q4`, `F`, `OpenR` | `lib/crypto/chacha.chiral:42`, `:48`; `lib/crypto/poly1305.chiral:46`, `:219` | built | — |
| a grep for `user`, `principal`, `identity`, `permission`, `holder` and `owner` over the three files | `lib/crypto/*.chiral` | no match | — |
| the custody carrier, layer 1: `porttype Secret` | `lib/capability/secret.chiral:21` | SEEDED, does not lower | E215's law 4 returns a secret draw into it (`docs/arcs/parts/crypto-primitives-K18.md:292-293`); E214's Q7 defers the key's carrier to custody (`docs/arcs/parts/crypto-primitives-K36.md:241`) |

### What refuses a name in a module today

| what exists | where | rung | refuses a type name? |
|---|---|---|---|
| the membrane, E171: a `->` body applying a `=>` callee is refused | `docs/definitions/status-ledger.md:192`; `docs/elements/ledger.md:121` | ENFORCED, phase 36 | no. It reads a seat, pure or process, and never what a type is or where it came from |
| extern honesty, E204: a pure-declared extern reaches no crossing | `docs/elements/ledger.md:122` | built, phase 37 | no. It reads externs, and a user type would be a `data` |
| module scope: a name is visible to every form after it in the blob, whatever the module imports | PRB-112, `records/lenses/problems.md:1574-1585` | OPEN | no. It is why an import check alone misses a name |
| export: every def and data constructor leaves its module | GAP-28, `records/lenses/gaps.md:383-391`; `lib/module/loader.chiral:199` | open | no. An upper layer cannot keep its constructors from a crypto module |
| the module extent: one `(end-module "<key>")` after each module in the blob | `bin/chirality-resolve.sh:257`; `lib/module/loader.chiral:115-121` | IMPLEMENTED | no. It is what lets a reader say which module a form sits in |
| the top-level reader | `read-all-str`, `lib/surface/sexp.chiral:272` | IMPLEMENTED | — |
| the symbol scan of a form, `scan-syms`, and the def-body call graph built on it, `scan-calls` | `scan-syms` at `lib/module/sig-derive.chiral:53`; `scan-calls` declared at `lib/module/sig-derive.chiral:100` | SEEDED | no caller |
| `K33`'s census over each root's resolved blob split at `(end-module ...)`, as a native judge on E208's floor | `docs/arcs/parts/crypto-primitives-K33.md:146-167`; its Q11 defers to this row "Whether `K17`'s refusal rides the same judge" (`:243`) | designed; blocked on `records/author-calls.md:694-695` | — |
| LIM-27: the call graph misses a call made through a parameter | `records/lenses/limits.md:369` | accepted | — |
| E214's check carrier left to its SPEC: "`K17` and `K33` are the same shape" | `docs/arcs/parts/crypto-primitives-K36.md:244` | designed | — |
| every gate is chirality, and no new gate is written in shell | `records/author-calls.md:546` | ruled | E208, `docs/elements/ledger.md:479`, state `design` |
| a native judge is `.chiral` logic plus the `.port` crossings it imports, and no judge is a `.prog` | `records/author-calls.md:698` | ruled | E208 |

### Probes, 2026-10-04

Scratch files under `/root/.claude/hermes/cache/scratch/k17/`, outside the tree.

| # | probe | result |
|---|---|---|
| P1 | one root importing `surface/sexp` and `module/sig-derive` reads a four-form source: `(data User ...)`, a def whose **signature** takes `User`, a `data` whose **field** is `User`, and a def whose body calls the constructor. It counts `User` in `scan-calls`'s output and in `scan-syms` over every whole form | compiles to 446,840 bytes and runs, exit 3. The probe counts the symbol `User`, which occurs 3 times: the declaration, the signature and the field. The body names the constructor `user` and is not counted. `scan-calls` finds **0** of the 3, and `scan-syms` over whole forms finds all 3. `def-form?` keeps only a def's last item, its body (`lib/module/sig-derive.chiral:95`), and skips every `data` form, so `K33`'s reader as designed never sees a type in a signature or a field |
| P2 | the resolved blob of a root importing `crypto/poly1305` and `crypto/keccak-p`: 29,873 bytes in four extents, `prelude/prelude`, `crypto/chacha`, `crypto/poly1305`, `crypto/keccak-p`. The blob is split at `(end-module ...)`, each declared name is mapped to its extent, and every symbol in each crypto extent is resolved to its owner. The reader is scratch Python, used to measure and not as a gate | every symbol in the three crypto extents resolves into `prelude/prelude` or `crypto/*`, and none matches `user`, `principal`, `identit`, `permission` or `holder`. The refusal has no live target today |

A third probe, a crypto module naming an upper module's type by blob order
alone, was not run because the harness's approval step refused the command.
That route rests on PRB-112's own measurement (`records/lenses/problems.md:1582`).

## 3. The delta

§2 holds the reason (ST) and two rulings that fix what a user is. It holds three
crypto modules that name nothing above the prelude (P2), a module extent in
every blob, a reader and a symbol scan that run natively (P1), and a sibling
design that reads the same blob. What is missing:

1. **No refusal.** Nothing in the tree refuses a type name by the module it
   sits in. E171 and E204 read seats and externs. Scope is by blob order
   (PRB-112), so no import check and no existing gate stops a crypto module
   from naming an upper layer's type.
2. **No line between a user type and a crypto type.** The requirement names
   three kinds, and no rule says which modules hold them. The custody carrier
   sits at layer 1, and E215 and E214 already put it into crypto signatures.
3. **The sibling reader misses types.** `K33`'s census reads def bodies, and a
   type is named in a signature or a field (P1).
4. **No gate and no mutant.** Nothing would redden.

As with `K33`, the refusal has nothing to refuse today (P2). Until an upper
layer exists, its evidence is its mutants.

**Verdict:** a real delta.

## 4. The shapes

The claim is about every name a crypto module carries. Four forms carry it.

### Shape A: a word list

- **Form:** refuse any symbol in a crypto module that matches `user`,
  `principal`, `identity`, `permission`, `holder` or `acl`.
- **Costs:** a dozen lines over P1's scan.
- **Forbids:** the honest spelling only. A `Who` record evades it. And
  `identity` already means other things in the tree, among them a declaration's
  identity (`lib/prelude/prelude.chiral:13`). The check refuses a spelling,
  and the requirement refuses a kind.

### Shape B: a provenance census over the resolved blob

- **Form:** a native judge reads each root's resolved blob and splits it at
  `(end-module ...)`, as `K33` does. It maps every declared name to the extent
  that declares it: each `def`, `extern`, `porttype`, `data` type and data
  constructor. A name declared twice resolves to its nearest earlier
  declaration, which is the loader's blob-order scope. For each extent whose
  key starts `crypto/`, and for each `.port` the arc names, it runs `scan-syms`
  over **every whole form**, which covers signatures, fields and bodies (P1). It
  refuses any symbol owned by an extent outside an allowed set: `prelude/*`,
  `crypto/*` and `capability/secret`, plus E215's entropy port by its own key
  once E215's SPEC names it. The refusal names the module, the symbol and the
  symbol's owner.
- **Costs:** the judge; the allowed set, held as the judge's own data and
  widened only by an edit that carries its reason; and false refusals where a
  local binder shadows an upper layer's global name, fixed by a rename.
- **Forbids:** a crypto module naming an upper layer's type in a signature, a
  field or a body, whether it arrives by import, by blob order with no import
  (PRB-112), or through a constructor that GAP-28 leaves exported. It does not
  judge what a type the crypto module declares **itself** means: to the census,
  a local record of `Bytes` called `Who` looks the same as one called `Key`.

### Shape C: an import allow-list in the loader

- **Form:** a `crypto/` module's imports are checked against the allowed set at
  load. This needs PRB-112's load refusal first, so that blob order no longer
  leaks.
- **Costs:** a change inside the compiler closure, and a wait on PRB-112's fix,
  which no roster row holds (`docs/arcs/parts/crypto-primitives-K36.md:240`).
- **Forbids:** what B forbids, at every compile, including programs outside the
  gated roots. It shares B's blind spot for local declarations, and it states
  in a second place a rule B already states.

### Shape D: a frozen registry of declared types

- **Form:** the judge holds the list of types and constructors each crypto
  module declares, today `St`, `Q4`, `F` and `OpenR`. A new declaration reddens
  the gate until someone enters it with its reason.
- **Costs:** one registry line per new crypto type, and a person reads each one.
- **Forbids:** an unreviewed type. It triggers a review, so what refuses `Who`
  is still the reviewer.

## 5. The call

- **Chosen:** Shape B, with A's word list kept as a tripwire on the names a
  crypto module **declares**: its types, constructors and fields. A name
  matches when one of its `-`-separated segments equals a listed word, case
  folded, so `oracle` and `placeholder` do not match `acl` and `holder`. A
  match the judge's exemption list names, with its reason, is accepted; an
  exemption is an edit to the judge read at that judge's audit, as a widening
  of the allowed set is. B is the
  shape whose refusal matches the requirement's kind. §15's table puts a user
  type above layer 1 (`.planning/CRYPTO-TRANSLATION.md:540-546`, ST), and
  provenance by owning extent checks that layer mechanically. B resolves names
  over the blob the way the loader does, so it covers PRB-112 and GAP-28 and
  waits on neither. C states the rule a second time inside the compiler and
  waits on an unrostered fix. D adds a person, not a check. One residue no
  shape reaches: a holder type declared locally under a neutral name. It is
  stated as a limit, and the word list catches its honest spelling.

**It rides `K33`'s reader and not `K33`'s rule.** Both judges read each root's
resolved blob split at `(end-module ...)`, on E208's floor
(`docs/arcs/parts/crypto-primitives-K33.md:153-158`). That reader, the blob
split plus the owner map, becomes one module that both judges import. The rules
differ. `K33` runs a closure over def bodies from frequent positions. This row
reads every symbol of every form in one extent, with no closure. It needs no
closure because the requirement concerns what a module carries, not what a
path reaches. So LIM-27's missed call through a parameter does not bite here: a
crypto function generic over a type that a caller fills with a user type
carries no user type itself. The shared reader has to scan whole forms, which
P1 shows `scan-calls` does not. `K33`'s census is unaffected, since its leaves
are defs. This row is not blocked by `records/author-calls.md:694-695`, so it
can be built first and build the shared reader.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What a "user" is | RESOLVED | a person is a user, and a user holds nothing (`records/author-calls.md:614`). A user is a typed verifier at its own access layer above possession, which is above the crypto layer |
| 2 | What a "permission type" is | RESOLVED | a record of who may do what: an access-list entry. A capability "names no holder, and no holder identity enters the check" (`records/author-calls.md:620`), and "An access list asks who the holder is" (`.planning/CRYPTO-TRANSLATION.md:548-549`, ST). So a key whose type names the lock it opens, as in `K31`'s typed key match and `E214`'s key-and-domain index, is not a permission type, and the refusal leaves those alone |
| 3 | Whether the custody carrier, at layer 1, is allowed | RESOLVED | yes. The requirement's observable names identity, principal and permission (`docs/arcs/crypto-primitives-arc.md:142-143`), and custody is none of the three. §15's table says layer 0 reads "nothing above" (ST), which would refuse custody, but E215's law 4 and E214's Q7 already put the custody carrier in crypto signatures (§2). The requirement's text governs, and the stricter session-tier reading is not taken |
| 4 | The allowed set | RESOLVED | `prelude/*`, `crypto/*`, `capability/secret`, and E215's entropy port by its key once E215's SPEC names it. These are the measured imports (P2) plus the two carriers designed rows need: custody's `Secret` and E215's entropy cap. `ports/*` as a whole is not allowed: P2 measures no crypto import of it, E215's law 2 already refuses `ports/file` and the registry to every crypto module (`docs/arcs/parts/crypto-primitives-K18.md:286`), and a crossing that returns an operating-system user id would be a user type the set let in. The next widening is already in view: `key-custody/KC17`'s opened key (`docs/arcs/key-custody-arc.md:298`), built over `Secret` at layer 1, which E214 hands to its brand callback (`docs/arcs/parts/crypto-primitives-K36.md:242`) and E215 waits on. It enters by that edit once its module exists, under Q3's principle. A refusal names the owner, and widening the set is an edit to the judge that carries its reason and is read at that judge's audit |
| 5 | What counts as a "crypto module" | RESOLVED | every extent whose key starts `crypto/`, plus each `.port` an element of this arc declares, listed in the judge. E215's entropy cap is the first such `.port` |
| 6 | Which blobs the census reads | RESOLVED | the blob of every root in the tree that holds a crypto extent, plus the gate's fixtures. Blob-order leakage happens there, which is `K33`'s choice too (`docs/arcs/parts/crypto-primitives-K33.md:153-154`) |
| 7 | A holder type declared locally under a neutral name | RESOLVED, as a limit | no mechanical check decides what a type means. The word list catches the honest spelling. No standing check reads the types a crypto element declares: `pipeline-audit`'s design charter has no such row, so a reviewer catching `Who` is a hope and not a gate. The catalog row states the limit, and a `LIM-` row is owed in `records/lenses/limits.md` (`records/lenses/README.md:19`, `:103`), at `author: unreviewed`, written by the orchestrator at mint since this run's write surface is this file |
| 8 | A reader shared with `K33` | RESOLVED for this row | `K33`'s Q11 defers to this row "Whether `K17`'s refusal rides the same judge" (`docs/arcs/parts/crypto-primitives-K33.md:243`). This row's side of it: the refusal does not ride `K33`'s judge or rule, and this row builds the blob split and owner map as a module `K33` may import. Whether `K33` imports it is `K33`'s, at a revisit or at its SPEC, since `K33`'s Shape B builds its own reader (`:153-156`) and this run does not write that artifact |
| 9 | The gate's tier | RESOLVED | native on E208's floor (`records/author-calls.md:546`), as `.chiral` plus imported `.port` (`:698`) |
| 10 | Binder names that shadow an upper layer's global | DEFERRED(the SPEC) | the judge either skips `lam`, `let` and `case` binders or accepts the false refusal. The SPEC measures which, on the corpus as it stands then |
| 11 | What "identity" and "principal" mean in the observable | RESOLVED | a person's identity, the user kinds requirement 6's headline names (`docs/arcs/crypto-primitives-arc.md:142`). The arc reads it so where a row of its own binds a public identity to its key: "The name is a mark or a route and never a user, requirement 6" (`:565`, `K42`). So a key, its mark or a route is no identity type, and `identity` in its other senses, the mathematical identity a field or a permutation check names among them, is a word-list match settled by an exemption with its reason |

No question here needs the author.

**Prior art.** FD-71 §2.9 (`records/findings.md:2703`), pinned: no surveyed
model, among them seL4, Capsicum, Zircon, E, Pony and Macaroons, names whose a
capability is, and Macaroons reaches a principal only through a third-party
caveat to an identity provider. That is the published shape this refusal
keeps. Layering checks over a module graph, such as import-linter's layer
contracts and ArchUnit's layer rules, are from memory and unpinned. A search of
`records/findings.md` for `archunit` and `import-linter` found nothing. The
design does not rest on them, so no research is owed for it.

## 6. The mint packet

- **Elements:** one. The law and its check are one element, as for `K33`, `K36`
  and `K18` (`docs/arcs/parts/crypto-primitives-K18.md:339-340`). The shared
  reader belongs to whichever element is built first, `K33`'s or this one. It
  is not a third element, since on its own it refuses nothing.
- **Band:** `UNASSIGNED`. The arc holds no reserved block, so the mint takes the
  next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The user-naming refusal: no crypto module names a type from above custody, and a census over each resolved blob refuses one that does.** A native judge splits each root's blob at its end-module markers, maps every declared def, extern, porttype, data type and constructor to its owning extent by blob order, and reads every symbol of every whole form in each crypto/ extent and each .port the arc names. A symbol owned outside prelude/*, crypto/*, capability/secret and E215's entropy port is refused, naming the module, the symbol and its owner; the set widens only by an edit carrying its reason. A word list over the names a crypto module declares refuses a name segment equal to user, principal, identity, permission, holder or acl, unless an exemption with its reason names it. A locally declared holder type under a neutral name is a stated limit. | law | OURS | OURS | Requirement 6 refuses a kind of type, and the layer a type lives at fixes its kind. Provenance over the resolved blob checks that layer mechanically and covers names reached by blob order and exported constructors. A word list alone refuses a spelling, and a load-time import list waits on PRB-112 and states the rule twice. | SH |`
- **Ledger row:**
  `| E<NN> | user-refusal | design | the shared blob reader and owner map, the allowed set, the whole-form symbol census over crypto extents and the arc's ports, the declared-name word list and its exemptions, the refusal naming module, symbol and owner | E208 | SH |`
- **Size:** the shared reader at about 40 to 60 lines, based on P2, whose split
  and owner map took 12 lines of Python, and on the 25-line read, scan and closure core of `K33`'s sixth probe
  (`docs/arcs/parts/crypto-primitives-K33.md:277`). The census, the allowed set
  and the word list at about 60 to 100 lines, based on P1's 12-line scan core.
  Six to eight fixtures of about 15 lines each, based on P1. In files: one
  judge, one reader, the fixtures and one gate registration. All `unmeasured`.
- **Gate rows:** an upper module's type named in a crypto def's signature,
  refused; the same type in a crypto `data` field, refused; its constructor in
  a body, refused; the same type reached by blob order with no import
  (PRB-112), refused; a `.port` the arc names, naming an upper module's type in
  a crossing's signature, refused; a crypto module declaring
  `(data Principal ...)`, refused by the word list; a crypto module declaring
  `ro-oracle`, accepted; a crypto module naming `Secret`, accepted; the three
  built modules, accepted. **Mutants:** the reader scanning def bodies alone, as
  `scan-calls` does, convicted by the signature and field rows (P1); the
  allowed set widened to every extent, convicted by the signature row;
  ownership read from imports instead of blob order, convicted by the PRB-112
  row; the word list removed, convicted by the `Principal` row; the arc's ports
  left unscanned, convicted by the `.port` row; the word list matched as a
  substring, convicted by the `ro-oracle` row.
- **Waits on:** E208's floor, at `design`. It does not wait on GAP-28, GAP-29
  or PRB-112, which the census covers, nor on `records/author-calls.md:694-695`,
  nor on `K33`, which is why the ledger row names E208 alone.
- **Related:** [[arcs/crypto-primitives-arc]], `K33`, `K36` (`E214`), `K18`
  (`E215`), `K31`, `K42`, [[records/author-calls]] `:614`, `:620`.
