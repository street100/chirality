---
node: decision-extent-boundary-paired
layer: decision
related: [records/author-calls, records/findings, records/lenses/problems, arcs/crypto-primitives-arc, crypto-primitives-K76, certificate-discipline, decision-split-checker, decision-census-gates, banks/attack-position]
status: superseded
updated: 2026-11-22
---

# Decision: the provider opens and closes every extent, and every reader refuses a blob whose markers break that sequence

⚑ **Superseded 2026-11-22 by its adversarial check, which narrowed the call: `records/author-calls.md:830`, §6 below.** (f) as stated is broken: one author holding two adjacent modules leaves a list open at the end of the first, so the provider's closer and the next opener are read as data, and the second module writes a well-formed pair of its own. The strict sequence accepts that blob. Two options stand: (f-L), (f) with markers found as whole lines before any datum is read and each extent read complete on its own, and (g′), the escaped structured blob, revived because lexical isolation is the property (f) lacks. The text below is the reconcile run's, kept as it was.

Derived 2026-11-22 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:830`. `status: draft` until the adversarial check
runs; the author keeps a veto.

## 0. The fork

A resolved blob is the modules' texts concatenated. The provider writes
`(end-module "<k>")` after each module (`bin/chirality-resolve.sh:257`,
`lib/module/resolve.chiral:359`), and a reader files the forms before a marker
under its key (`lib/evidence/blob-owner.chiral:126-140`). Module text can spell
the same form. The loader treats one that closes nothing as a no-op
(`lib/surface/parse.chiral:1338-1341`, `:1352`), so the forms above it are filed
under a key the module chose, and `E219` reads 0 on a `User -> I64` def in a
`crypto/` module (`docs/arcs/parts/crypto-primitives-K76.md` §7, probe X4;
PRB-235). The question is where the boundary is held so module text cannot move
it.

| | option |
|---|---|
| (a) | the provider refuses an `end-module` form inside module text |
| (b) | each judge checks the keys it reads against the provider's own list |
| (c) | the loader refuses a marker that closes nothing, in place of R9's no-op |
| (d) | the provider writes a manifest beside the blob (key, offset, length or digest) and readers take it in place of in-band markers |
| (e) | the marker spelled with a byte no source may hold, split before the reader runs; the provider refuses the byte in module text |
| (f) | **paired markers under a strict sequence.** The provider writes an opener and a closer around every extent, the root's included. Every reader refuses a blob whose markers are not exactly opener-closer pairs with matching keys, no nesting, each key once, no form outside a pair |
| (f′) | the provider writes `(module <k>)` as the opener for every module, so every module is annotated and (c) can refuse a closer that closes nothing |
| (g) | length-prefixed frames: each extent a key and a byte length, its text opaque |
| (g′) | the blob as one structured datum: `(extent "<k>" "<text>")` per module, the text an escaped string read a second time |
| (h) | a marker bound to a nonce or a digest of the blob that module text cannot predict |
| (i) | each reader re-derives the key list from the blob's `import` forms and refuses a key that is not imported or appears twice |

The row listed (a) to (c). (d) to (i) are added here. Each is a complete answer
as stated; none ships a stand-in, so none is refused at step 1.

## 1. The ground

- **R9**, `docs/examples/E161-REQUIREMENTS.md:197`: *"Optional adoption: a module
  with no record compiles exactly as today."* The no-op is how `E161` met it
  (`parse.chiral:1338-1341`; `lib/module/loader.chiral:344-347`). R9 is about the
  kind record, the coordinate: a module without one charges nobody. It says
  nothing about the extent.
- **`E161`'s rejection of a pair**, `docs/elements/specs/E161-kind-identifier-SPEC.md:150-155`:
  a provider opener *"would be a second declaration of the same boundary start"*,
  the authored `(module …)` form being the first. That form is module text, absent
  from 94 of 115 `lib/` modules (§2), and X4 is module text writing a boundary.
  The rejection assumed module text does not forge one.
- **PRINCIPLES.** P1, `PRINCIPLES.md:29`, `:49`: every action named and gateable;
  the fix is *"never a longer denylist; it is a model that covers the whole
  surface"*. P3: the check sits at the crossing. P4, `:126-127`: the safe shape
  is the default one. P5, `:155-158`: *"A single source of truth is right when
  the thing is provable"*, and the T1 catch, `:173`, that copies need independent
  writers. §6, `:223`: every rule, tool and check must earn its keep. The row
  names *"PRINCIPLES §5 (the invariant in the substrate)"*; `PRINCIPLES.md` §5 is
  split truth, so the substrate question is tested here under P1, P3 and the
  certificate discipline.
- **Certificate discipline**, `docs/definitions/certificate-discipline.md:11-14`:
  trust concentrates in the checker, and producers are *"trusted for nothing"*;
  `docs/decisions/decision-split-checker.md:56-58` the same for the checker.
- **Census gates**, `docs/decisions/decision-census-gates.md:9`: a census blocks
  on anything it cannot account for.
- **The judge's closure**, `docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:202`:
  no `module/`, `lowering/`, `typing/` or `crypto/` import. `surface/` is
  admitted (`records/author-calls.md:545`, the SPEC's `:137-142`).
- **Sources.** FD-67 (`records/findings.md:2308`): a differential is two readers
  reading one input two ways (`:2320`); RFC 9112 names request smuggling as
  lenient parsing *"if there are multiple recipients"* and makes a message with
  both framings an error; RFC 9413, *"ignoring faulty or ambiguous input is
  almost always the incorrect solution"* (`:2332`); and the rules at
  `:2376-2383`: recognize the whole input before acting, keep the datum grammar
  deterministic context-free and parenthesized, refuse and never repair. FD-220
  (`:6414`) with `docs/banks/attack-position.md:356`: for a marker that untrusted
  text can spell, construction first, escaping second, and KTAP's refusal to let
  a line outside the grammar count.

## 2. Measured, 2026-11-22 at `b6da9e6b`

Probes in the session scratch `call830-reconcile/`, run with `bin/chirality-bin`
over `chirality_blob_file`.

| what | measured |
|---|---|
| writers of the marker | 2: `bin/chirality-resolve.sh:257`, `lib/module/resolve.chiral:359` |
| readers of extents | 4, in two grammars. Through the datum reader: the loader (`parse.chiral:1342-1363`, closed again at `:1579` and `lib/module/load-batch.chiral:82`) and `bo-split` (`blob-owner.chiral:126-146`, consumed by `prog/gate-user-refusal.chiral:94`, `E219`; specced for `E214` and `E407`). Line-anchored `sed`: `tools/test/shape-census.sh:187`, `tools/test/registration.sh:55` |
| `lib/` modules with no `(module …)` line | 94 of 115 |
| X4c: `(module k76h/forged (cat A) (alt upper)) (def forge-f …) (end-module "k76h/forged") (module crypto/c4x (cat A) (alt upper)) (def c4x-b I64 2)` in `crypto/c4x` | loads, runs, exit 2. Every marker closes a matching open coordinate. `bo-split` files `forge-f` under `k76h/forged` |
| the same with `crypto/c4x` closed early and its `(module …)` written again | refused: `module coordinate redeclared: crypto/c4x already declared its (module ...)` |
| a string literal spanning lines and holding the marker's text | loads (exit 30); the `sed` readers do not see it, since its quotes are escaped |

## 3. Eliminations

| option | removed by |
|---|---|
| (a) | **Certificate discipline** (`certificate-discipline.md:11-14`, `decision-split-checker.md:56-58`). Whether a blob carries a marker the provider did not write is decidable from the blob under (f), and (a) moves that check into the producer while every reader keeps honouring a stray marker: the loader keeps R9's no-op and `bo-split` keeps splitting at any marker. **FD-67.** One upstream sanitizer before several lenient recipients is RFC 9112's smuggling configuration (`findings.md:2328`), and RFC 9413's tolerance (`:2332`); every reader here acts on input it has not recognized. Before `E299` the live provider is bash, which has no datum reader: an exact refusal would be a third grammar, and a token refusal refuses `lib/module/resolve.chiral`, whose string at `:359` spells the token. `E299` removes that cost and leaves the two reasons above |
| (b) | **P1** (`PRINCIPLES.md:49`) and **P4** (`:126-127`): a check each new reader adds by hand is the denylist shape, and `E214` and `E407` would each owe it. It holds for one judge: the loader is a reader too, and X4c loads with a forged coordinate `k76h/forged` (§2). **P5** (`:155-158`): it keeps a second copy, the list, where the boundary is decidable from one artifact |
| (c) | **Measurement**: X4c closes a matching coordinate at every marker and loads (§2), so (c), which changes only the nothing-open case, does not refuse it. **R9**: the provider's own marker after each of the 94 unannotated modules closes nothing, so (c) refuses every one of them |
| (f′) | **Measurement**: a second `(module …)` for one key is refused (§2), so a provider opener of that form refuses every annotated module. A coordinate carries a category letter only its author states, which the provider cannot write. Reduces to (c) for the rest |
| (d) | **P5** (`:155-158`): two artifacts that must agree, where the boundary is provable in one. The compiler reads one input, `Str -> ELF` (`resolve.chiral:340-341`), so either the loader keeps in-band markers and stays forgeable or its input becomes two streams |
| (e) | as (a): the split happens before any reader can see the byte, so the reader cannot tell an injected split from a module, and the property sits in the producer |
| (g) | **FD-67** `records/findings.md:2377`: a length field takes the datum grammar out of the deterministic context-free, parenthesized class where two readers' agreement is decidable. It also adds a second layer under the reader |
| (g′) | **§6** (`PRINCIPLES.md:223`): it reaches the same refusal as (f), since a text escaped wrongly leaves a top-level form that is not an extent, and adds an encoding every reader decodes and a second read of each module. The extra layer buys no property (f) lacks |
| (h) | **The judge's closure** (`E219` SPEC `:202`): checking a digest puts a primitive in `bo-read`'s closure, and `crypto/` is barred. The loader gains a hash. **§6**: (f) refuses by structure with no primitive |
| (i) | **P5's T1 catch** (`:173`) and **FD-67** `:2320`: every reader re-implements the provider's key derivation (search roots, path canonicalization) from the same `import` forms, so readers and provider can disagree on a key, and agreement on a wrong canonicalization is invisible. (f) needs no knowledge of how keys are derived |

## 4. The surviving option, (f)

- **The sequence.** The provider writes an opener and a closer naming the key
  around every module's text, and around the root's under a reserved key
  (`<root>` today, `blob-owner.chiral` `bo-root-key`). End of input closes
  nothing. A blob with no marker at all is one implicit root extent, which keeps
  `B1 < file`.
- **Why it holds.** A module's text sits between its own opener and closer.
  Any marker it writes is refused. An opener is nesting. A closer with another
  key mismatches. A closer with its own key leaves the provider's closer with
  nothing open, unless the text opens again, and opening its own key again is a
  second use of the key, while opening any other key leaves the provider's closer
  mismatched. The argument holds for every key, fresh or real, and needs no list.
  X4 and X4c are both refused.
- **R9 still binds, as a reason.** The extent and the coordinate come apart: the
  closer always closes the extent, and closes the coordinate when one is open. A
  module with no record charges nobody and compiles as before. What changes is
  R9's mechanism: the no-op becomes a closer with no coordinate to close, and a
  closer with no extent open is refused. `E161`'s objection to a pair
  (`SPEC:150-155`) assumed module text does not forge a boundary.
- **One reader.** The sequence check is one function under `surface/`, which the
  loader and `bo-read` both import. That keeps `E219`'s closure
  (`SPEC:202`, `:137-142`), and `E214` and `E407` get it through `bo-read`. A
  reader that splits by hand is the costly path (P4).
- **The precedent.** FD-67's rules taken whole: each reader recognizes the
  sequence before acting and refuses, never repairs (`findings.md:2376-2379`),
  in a grammar that stays parenthesized (`:2377`). RFC 9112 makes ambiguous
  framing an error at each recipient, not one recipient upstream (`:2328`).
  KTAP's refusal to let a line outside the grammar count is the same move, and
  (f) goes further: a forged marker inside the marker grammar still breaks the
  sequence and is refused.

## 5. What it leaves open

- **The design.** Owed to a design row in the arc that owns the loader and the
  providers (the orchestrator homes it): the opener's spelling, the refusal
  texts, the root's pair and whether a root's own `(module …)` is name-checked
  against `<root>` (`chirality-resolve.sh:299-303` gives the root no marker
  today), both loader paths (`parse.chiral:1579`, `load-batch.chiral:82`), the
  fixed expected blob the two providers are pinned against
  (`resolve.chiral:348-350`), and every caller that appends a root to a blob
  without the provider.
- **The `sed` readers.** They read only the compiler blob, which loads under the
  sequence first, and §2 shows they agree with the datum reader on string
  content. Whether they move onto the shared reader is that design's.
- **A revisit of `E161`** against this note: its `SPEC:150-155` rejection and
  R9's mechanism at `parse.chiral:1338-1341` and `loader.chiral:344-347`.
- **`crypto-primitives/K76`'s redesign** cites this note for X4. Its census
  waits on the sequence check, and nothing stands in for it meanwhile.
- **`E299`.** The single provider changes with this; the order of the two builds
  is the dispatching session's.
- **Unpinned.** MIME multipart's rule that the producer picks a boundary absent
  from the content is the conventional form of (a), (e) and (h). It is not pinned
  and no elimination above leans on it.

## 6. The adversarial check, 2026-11-22

Run under `.planning/protocol/reconcile.md` §What keeps a dissolution honest.
Probes in the session scratch `call830-check/`: `run.sh` is the K76 audit's
harness copied, over fixtures in `fx/` and `roots/`, with `bin/chirality-bin`
and the K76 probe judge. No (f) reader exists, so `fsim.py` and `att1.py`
simulate it: the (f) provider's blob (`(begin-module "k")` as a stand-in
spelling for the opener), the lexer of `lib/surface/sexp.chiral` (lists,
strings with backslash escapes, `;` to newline, atoms), and §4's strict
sequence. Verdict: **NARROWED** to (f-L) and (g′).

### Attacks on (f)

| # | attack | what ran | outcome |
|---|---|---|---|
| 1 | a module closes its own extent and opens a fresh pair; variants close the fresh pair and reopen its own key, or open the next key | `att1.py` 1a, 1b, 1c | refused: closer mismatch, key twice, closer mismatch. §4's argument holds for every marker a module writes |
| 1x | **the swallow, found here.** Module A ends inside an open list, `(import "prelude/prelude"`, a form the loader accepts whatever its arguments (`lib/surface/parse.chiral:1408`). The provider's closer for A and opener for B become data inside it. B, next in the blob and by the same author, begins with `)`, then its hidden def, then writes `(end-module "A")` and the opener for B | today, through the resolver and the loader: `run.sh sw`, `fx/k76h/a.chiral`, `fx/crypto/cb.chiral`. Under (f): `fsim.py` | today it loads, and the judge's census of `crypto/cb` holds `I64` alone: `forge-f (-> User I64)` is filed under `k76h/a`. The closers `bo-split` sees are the provider's list exactly, each once, so (b) and (i) pass it too. Under (f) as stated: **accepted**, `forge-f` under `k76h/a`. A alone or B alone is refused (unclosed list, stray paren). (f) refuses markers a module writes and misses markers a module unmakes: the provider's pair is read in the same grammar as the module's text, so lexical state the text leaves open crosses the boundary. B can as well write a fresh key and file the hidden def there |
| 2 | markers in strings, comments, nested data; the `sed` readers | `att1.py`; `run.sh nd`, `fx/k76n/nd.chiral`: `(end-module "shape-census")` on its own line inside an open `(import …` form | inside a string a marker is data to every reader, and no line can carry it, since a quote inside a string is escaped. Nested in a datum on its own line it loads today: the datum reader sees data, and the `sed` of `tools/test/shape-census.sh:187` and `tools/test/registration.sh:55` reads a key `shape-census` that no module has. (f) as stated accepts that blob, because its rule reads top-level forms alone. §5's agreement on string content holds for strings and fails for nested data, so the line readers stay a reader of one input that disagrees |
| 3 | the root | `bin/chirality-resolve.sh:299-303`, §4 | the root takes a pair, and a blob with pairs and a raw tail has a form outside a pair and is refused: nothing is exempt. The cost is every caller that appends to a provider blob (117 lines in `tools/` and `bin/` call the provider; the K76 harness appends `compile-main` raw) moving inside the root's pair. The no-marker mode is reached only by a blob no provider built. Holds, under condition 1 below |
| 4 | the opener's exact spelling inside module text | `att1.py` 4 | refused as nesting at the marker. It holds when the sequence is recognized over the whole blob before any reader files a form (`records/findings.md:2376`); the loader today acts form by form (`parse.chiral:1342-1363`), so the order is condition 3 |
| 5 | who is trusted | `docs/arcs/parts/crypto-primitives-K76.md:166-167` | the adversary the tree states is the author of the crypto module under judgment, and one author can write two modules, which is 1x. Under every option the provider is trusted for one fact, which file a text came from, and no reader can see files. The certificate argument removes from the producer only what the blob can show, so it applies to (f) as it did to (a). This run found no line that puts a hostile provider in or out of scope beyond `docs/decisions/decision-full-enforcement.md:59`, which defers split providers to `goals/ownership-and-trust` |

### What closes 1x

Lexical state must not cross an extent boundary, and the reader must see that
from the blob alone.

- **(f-L).** (f), with every marker found as an exact whole line before any
  datum is read, each extent's text read as its own datum sequence and refused
  unless it reads complete, and a marker-shaped form inside an extent refused at
  any depth. `fsim.py` refuses the swallow (`extent k76h/a does not read
  complete`) and every case of attack 1. The `sed` readers read the same lines.
- **(g′).** Each extent an escaped string read a second time. Module text cannot
  leave the string, and any datum reader of the blob gets the provider's extents.
- **(f-D), eliminated.** (f) kept in the datum grammar, refusing a marker-shaped
  list at any depth and a string that holds a marker's head. It is sound for
  today's lexer, whose contexts are a list, a string and a `;` comment (the last
  cut by the provider's leading newline, `chirality-resolve.sh:257`), and it is a
  list of the contexts that can swallow: a new lexical form in the reader reopens
  it. P1 (`PRINCIPLES.md:46-49`) removes it, and its string rule refuses
  `lib/module/resolve.chiral:359` as written.
- **(j), unlisted, eliminated.** A provider header counting the extents. 1x
  swallows one provider closer and writes one, so the count holds; the probe's
  shape refuses it.

### The eliminations, re-tested

| option | ground in §3 | outcome |
|---|---|---|
| (a) | certificate discipline; FD-67 `:2328` | holds. 1x adds a case (a) cannot see: a module that swallows its closer into its neighbour's extent writes no marker at all |
| (b) | P1, P4, X4c | holds, and 1x passes a per-judge list |
| (c) | X4c, R9 | holds. X4c re-run: loads, exit 2, `forge-f` under `k76h/forged`, the census of `crypto/c4x` holding `I64` alone. Combined with refusing a coordinate opened by text the provider did not write: the loader can tell the provider's opening only if the provider writes an opener, which is (f) |
| (d) | P5, `PRINCIPLES.md:155-158` | the ground does not hold as written. P5 governs copies of one truth, and a manifest that is the only statement of the boundaries, in-band markers gone, is one source. (d) stays out on another ground: its offsets are (g)'s length framing moved out of band, beside a second input to a compiler that takes one (`resolve.chiral:340-341`), and (g′) dominates it |
| (e) | as (a) | holds as listed, the provider's refusal of the byte being its only defence. A byte split by the reader with pairs is (f-L) with another spelling, a design choice |
| (f′) | measurement | holds; not re-run |
| (g) | FD-67 `records/findings.md:2377` | holds as a reading (FD-67 §9 says it rules nothing). (f)'s own key match lies outside the context-free class as well, so the class argument bites on the frame: a length field makes the frame depend on data, RFC 9112's smuggling case. (g′) has the same isolation and stays parenthesized, so (g) is dominated |
| (g′) | §6, `PRINCIPLES.md:223`: buys no property (f) lacks | **does not hold.** It buys lexical isolation, the property 1x shows (f) lacks. **Revived** |
| (h) | `E219` SPEC `:202`; §6 | holds |
| (i) | P5's T1 catch; FD-67 `:2320` | holds, and 1x passes (i) too |

FD-67 is leaned on three times. For (a), `:2328` quotes RFC 9112 on lenient
parsing with multiple recipients, which is (a)'s shape. For (g), `:2377` sits in
§9, readings that rule nothing, so it serves as an inspiration under step 4. For
(i), `:2320` is the section on two readers of one input, which is (i)'s
re-derivation. Each use is supported at that weight.

### What stands, and what the author picks

(f-L) and (g′). P4 (`PRINCIPLES.md:126-127`) and FD-67 `:2377` lean to (g′):
every datum reader of a (g′) blob gets the provider's extents, so a reader that
skips the shared function cannot misfile, while under (f-L) a whole-blob datum
read is the X4 misread again and the reserved line is a token outside the datum
grammar. (f-L) keeps the blob verbatim: module text unescaped, positions native,
one read per extent, and the line readers and `B1 < file` unchanged. Neither
breaks a principle without a written reason, and the difference left is what the
author weighs.

Conditions either one's design carries:

1. Every module's text and the root's sit in exactly one provider-written
   extent, each key once, nothing outside; the root has no exemption, and a
   caller that appends to a provider blob writes inside the root's extent.
2. No lexical state crosses a boundary: each extent's text reads as a complete
   datum sequence on its own, or the blob is refused.
3. One reader under `surface/`, imported by both loader paths
   (`parse.chiral:1579`, `lib/module/load-batch.chiral:82`) and by `bo-read`; the
   whole blob is recognized before any form is filed or any key acted on.
4. A marker-shaped form inside an extent is refused at any depth.
5. The `sed` readers move onto the shared reader, or under (f-L) are shown to
   read the same lines.
6. The fixed expected blob and the gate's fixtures carry X4, X4c, 1x, the nested
   marker of attack 2, and attack 1's three cases.
7. The provider is trusted for attribution alone.
