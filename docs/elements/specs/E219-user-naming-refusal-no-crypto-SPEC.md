---
element: E219
slug: user-naming-refusal-no-crypto
title: "**The user-naming refusal: no crypto module names a type from above custody, and a census over each resolved blob refuses one that does**"
design: arcs/parts/crypto-primitives-K17.md
status: implemented
updated: 2026-10-08
---

# E219 SPEC: **The user-naming refusal: no crypto module names a type from above custody, and a census over each resolved blob refuses one that does**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K17.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

**The reader and the rule can be built today. The gate cannot.** Steps 1 and 2
write two pure `lib/evidence/` modules, which wait on nothing. Step 3 is the
native judge, its fixtures and its phase. It waits on E208's floor, because
every gate is chirality (`records/author-calls.md:546`) and no new gate is
written in shell. Until step 3 lands, E219 is `built` and not `enforced`.

- **After this runs:**
  - `lib/evidence/blob-owner.chiral` is the shared reader. It splits a resolved
    blob at its `(end-module "<key>")` markers and maps every defined name to
    the extent that defines it. It also gives the symbols each form
    references, with binders skipped. `crypto-primitives/K33` may import it.
  - `lib/evidence/user-refusal.chiral` is the rule, as data and pure
    functions:
    - the allowed set;
    - the list of the arc's ports;
    - the word list and its exemptions;
    - the census, which returns a list of refusals.
    Each refusal names the module, the symbol and the symbol's owner, or the
    module, the declared name and the matching segment.
  - A native judge on E208's floor reads the resolved blob of every root in
    the run set, plus E219's fixtures:
    - it accepts the three built crypto modules and every live root;
    - it refuses each fixture route by name;
    - each judge mutant in §4 turns at least one named row red.
- **Chosen shape:** Shape B with Shape A's word list as a tripwire on declared
  names. This is the design's §5 call (`docs/arcs/parts/crypto-primitives-K17.md:176-204`).
  The rule rides `K33`'s reader and not `K33`'s rule. This element builds the
  reader, because it is built first (`:192-204`, Q8 at `:215`).
- **The calls the design handed to this SPEC, taken here on measurement (§2):**
  - **Q10, binders: skipped.** These binders are not references:
    - the parameters of `lam`;
    - the names bound by `let`;
    - the variables in a `case` arm's pattern;
    - the binder of an arrow's quantity triple;
    - the name a `do` statement binds.
    The constructor at a pattern's head **is** a reference. Probe P5 measured
    24 false refusals without skipping on a root that compiles, and 0 with it.
  - **Ownership is read from the whole blob, by the defining form.** The
    design's *"nearest earlier declaration"* (`:137-138`) is replaced by the
    defining form wherever it sits, because the loader accepts two routes that
    reach forward:
    - a `data` type defined after the crypto module that names it, because
      `data` is hoisted;
    - a `declare` in the crypto module whose `def` sits in a later module.
    Both compile and run (P6, P7). A `declare` owns nothing. A second
    definition of one name is refused by the loader, so the owner is unique in
    any loadable blob.
  - **Word segments split at `-`, `_` and a lower-to-upper case boundary,**
    then case folded. The design's `-` alone (`:178-179`) would never split a
    compound type name, and 172 of the 365 `data` names in `lib/` are
    compound CamelCase. Under this split a declared `KeyHolder` or `UserAcl`
    is caught, and `ro-oracle` and `placeholder` still pass. P8 measured the
    `-` split passing both. P5's word check splits at `-` alone
    (`p3-word` over `str-split "-"`), so the case-boundary split is read off
    the name list and not yet run natively. Step 2's check owes that reading.
  - **The word list reads every name a crypto module declares:** each `def`,
    `extern`, `porttype`, `data` type, constructor and field. The design names
    types, constructors and fields (`:177`). Its own gate row *"a crypto module
    declaring `ro-oracle`, accepted"* (`:255`) is a `def`, and the catalog row
    reads *"the names a crypto module declares"*, so defs are in scope.
- **Non-goals:**
  - deciding what a locally declared type under a neutral name means. That is
    LIM-28 (`records/lenses/limits.md:383`);
  - a load-time import check (Shape C), and PRB-112's load refusal;
  - `K33`'s position classes and its closure. Whether `K33` imports this
    reader is `K33`'s to decide;
  - E215's entropy port. It enters the allowed set and the port list by an
    edit once E215's SPEC names its key;
  - `key-custody/KC17`'s opened key, which enters by the same kind of edit
    (design Q4, `:211`).

## 2. What the code forces

Measured 2026-10-04 at `46bfe80`. The probes are scratch files under
`/root/.claude/hermes/cache/scratch/e219/`. Each is a raw `.chiral` with a
`compile-main` def, built with `bin/chirality compile FILE -o ELF` and run on a
blob given on stdin. None is in the tree.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/module/sig-derive.chiral:53` `scan-syms` | the reader reuses `scan-syms` over whole forms (design §2 P1, `:88`) | `sig-derive` imports `lowering/upper/closconv` and `lowering/tal/sys-linkage` (`:14`, `:16`). Its resolved blob is 206,965 B in 14 extents, 8 of them `lowering/`. A judge importing it carries compiler modules for a 13-line function | constrains: the reader carries its own symbol walk under the `bo-` prefix and imports nothing under `module/` or `lowering/` |
| `lib/surface/sexp.chiral:269` `read-all` | the top-level reader (design §2, `:74`) | the blob of `surface/sexp` is 28,036 B: `prelude/prelude`, `prelude/ord`, `prelude/list` and `surface/sexp`. P3 reads every blob it was given with it, the 857,342 B compiler blob included | agrees. §2's last paragraph records that the module is in the compiler's closure |
| `lib/surface/parse.chiral:181-191` | binders are `lam`, `let` and `case` (design Q10, `:217`) | the surface heads are `type`, `->`, `=>`, `lam`, `let`, `case`, `do`, `cond`, `the` and `refine`. `do` binds a name (`try-do-bind` at `:100`, called by `parse-do-stmt` at `:345-349`), and an arrow's `(q name T)` triple binds one | constrains: the binder set is lam, let, case-arm variables, arrow triples and do-bind. P5 handles all of them except do-bind, which is unmeasured and is owed by step 1 |
| the owner rule | *"a name declared twice resolves to its nearest earlier declaration"* (`:137-138`) | P6: a crypto module names `User`, defined after it in the root. It compiles and runs, exit 4. P7: a crypto module `declare`s `who-of`, defined in a later module. It compiles and runs, exit 7. A duplicate `def` is refused (`duplicate label ... a`), and a duplicate `data` is refused (`lib/module/loader.chiral:566`, `:587`; measured `load: data redeclared: St`) | constrains: the owner is the extent of the defining form, mapped over the whole blob. `declare` is not a definition. Two gate rows and two mutants are added (§4) |
| data fields | fields are names a module carries | P9: a field name does not resolve as a global (`load: unknown name nn`) | constrains: fields are not owner-map entries. They are word-list targets only |
| the root's extent | every form sits in a keyed extent | the root gets no `(end-module ...)` (`bin/chirality-resolve.sh:299-303`). Its forms run to EOF | constrains: the reader keys the tail extent `<root>`. A root is outside the allowed set, so a crypto module naming a root's type is refused (P6) |
| word segments | `-`-separated (`:178-179`) | 172 of the 365 `data` names in `lib/` are compound CamelCase. Under the `-` split, `KeyHolder` and `UserAcl` pass (P8). Under the `-`, `_` and case-boundary split, 0 of the 4,875 names defined in `lib/` and `prog/` match a listed word | constrains: the split above. The exemption list lands empty |
| `lib/prelude/string.chiral:15-17`, `:47` | none | `str-starts-with` takes the prefix first and `str-split` takes the separator first. P3 first read 0 refusals with both reversed | constrains: a row that pins a refusal on a real `crypto/` key (G1) catches a reversed prefix test |
| the allowed set | `prelude/*`, `crypto/*`, `capability/secret`, E215's port (design Q4) | `lib/capability/secret.chiral:15-16` imports `prelude/prelude` and `ports/ports`. P10: a crypto fixture naming `Secret` and `secret-seal` resolves 14 extents and reads 0 refusals. E215 has no SPEC (`docs/elements/specs/` holds none), so its port has no key | agrees. The entropy port's entry waits on E215's SPEC |
| the arc's ports | each `.port` an element of this arc declares (design Q5) | no such `.port` exists. P11: a fixture `.port` in its own extent (`e219fx/port`) splits and is read like a `.chiral` | constrains: the port list lands holding the fixture key alone, with its reason |
| the run set | every root holding a crypto extent, plus fixtures (design Q6) | 134 roots under `prog/*.prog`, `prog/samples/*.prog`, `tools/test/samples/*.prog` and `tools/test/samples/*.chiral`, plus the three crypto modules as roots, 137 blobs and 34,751,855 B. **Only the three crypto-module roots carry a crypto extent.** `crypto.sh` and `keccak-p.sh` write their fixtures inline (`tools/test/crypto.sh:89-97`, `tools/test/keccak-p.sh:65`). `shape-census-unreadable.chiral` is malformed on purpose and reads `unclosed ( at 1:5` | constrains: the front end resolves every root. The judge skips a blob with no crypto extent, and a blob that does not read fails unless its root is on the judge's skip list with a reason. The list has one entry today |
| cost | reader 40 to 60 lines, census 60 to 100 (design `:243-246`) | P5, the reader, census and word list in one file, is 240 lines, 231 of them non-blank, including stdin and debug output. It builds to 78,200 B in 0.16 s, reads the compiler blob in 46 ms, and reads all 137 blobs in 1.93 s. Resolving the 137 roots in shell takes 10.4 s | agrees roughly. §3 sizes from P5 |
| the judge floor | E208's floor | `lib/evidence/` holds `ddc`, `harness`, `interp` and `test-floor`, with no `gate-judge` and no `judge.sh`. E208's ledger row reads `design` (`docs/elements/ledger.md:479`) | constrains: step 3 **waits on E208** steps 1 to 3: `gj-read-path`, `gj-stdin-lines`, `gj-row`, `gj-tally` and `judge_build` |
| the judge's file kind | native (`:546`) | `records/author-calls.md:698`: raw `.chiral` plus the `.port` files it imports, with its entry a def. No judge is a `.prog` | constrains: the judge is `.chiral`, placed and named as E208's landed form places judges |
| the judge's imports | the judge never imports what it judges (`docs/arcs/parts/enforcement-N10.md:222`) | the judge judges `crypto/*` and the arc's ports. It imports none of them. It reads them as text inside blobs the front end resolved | agrees |
| judge mutants | the mutants of the design's §6 (`:256-262`) are defects in the reader and the rule | they are mutants of the judge's own logic, as E208's M-F and M-D are of the floor (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:274-276`, `:318-321`): a scratch `lib/` with one `sed`, built by `judge_build`. A child run inherits stdin already read to EOF (E208 SPEC §2), so a mutant judge cannot be run as a child on the same input. How a mutant judge's verdict is read is E208's to land | constrains: the mutant rows take E208's landed M-F and M-D form, and they wait on `:703` if that form spawns a child |
| the compiler's closure | no file in it imports `evidence/` | the compiler blob holds 61 `(end-module ...)` markers plus the root's tail, 62 extents as the reader splits it, none under `crypto/` and none under `evidence/` | agrees: no generations are owed. Every step re-runs this check |
| names | the prefixes `bo-` and `ur-` | 0 top-level `bo-` or `ur-` names in `lib/`. `br-` is taken (`lib/lowering/mach/emit-core.chiral:315`) | agrees |
| the phase number | a new phase | the last registered phase is 38 (`tools/test/run-tests.sh:395`). 39 and 40 are claimed by E206's, E207's and E208's SPECs | constrains: the first free number at step 3's commit |

**The probes.**

| # | probe | result |
|---|---|---|
| P3 | the reader and the census over a hostile blob: `ident/who` defines `User`, `user` and `who-of`, and `crypto/bad` names them in a signature, a field and a body, declares `Principal`, `ro-oracle`, `placeholder` and `key-holder`, and names `Secret` | refused: `User` in the signature and the field, `user`, `who-of`. Word list: `Principal`, its constructor `principal`, `key-holder`. Accepted: `Secret`, `ro-oracle`, `placeholder`. Over P2's blob, the three crypto-module blobs and the compiler blob, 0 refusals |
| P5 | P3 with binders skipped | a root that compiles (`bin/chirality check` OK), importing `lowering/x64/mach` with `crypto/poly1305` and `crypto/keccak-p`: P3 refuses 24 symbols, `b1`, `b2` and `b4` bound by `let` and `case` in ChaCha and Poly1305 and named by `mach`'s global `b1` (`lib/lowering/x64/mach.chiral:27`). P5 refuses 0. The hostile blob still reads every refusal P3 read |
| P6 | a `data` type defined in the root after the crypto module that names it | compiles and runs, exit 4. P5 refuses `User` and `user`, owned by `<root>` |
| P7 | a crypto module `declare`s `who-of`, and a later module defines it | compiles and runs, exit 7. A reader that counts `declare` as ownership reads 0. P5, with `declare` dropped, refuses `who-of` twice |
| — | PRB-112: `ident/who` before `crypto/bad`, no import | compiles and runs, exit 3. P5 refuses `User` and `user` |
| P8 | a crypto module declaring `KeyHolder` and `UserAcl` | the `-` split passes both |
| P9 | a field used as an accessor | refused by the loader: `unknown name nn` |
| P10 | `crypto/e219-sec` imports `capability/secret` and seals with `secret-seal` | compiles. 14 extents, 0 refusals |
| P11 | `e219fx/port` imports `e219fx/who` and declares `(extern fx-draw (=> User Bytes))` | compiles. P5 reads 0 because no port list was set. The `.port` extent splits like any other, so the port row needs the key on the list |

Probe mutants, run on P3/P5's source:
- the allowed set widened to everything reads foreign 0;
- substring matching flags `ro-oracle` and `placeholder`;
- the word list removed reads words 0.

**The reader shares the compiler's parser.** `surface/sexp` is in the
compiler's closure. Under `:545` that is allowed, because the judge does not
judge the compiler. E208's step 6 C2 bounds the intersection of the
*registration* judge's closure with the compiler closure to `prelude/*` and
`ports/*` (E208 SPEC `:400-403`). If C2 is ever widened to every judge, this
reader is the first case it would refuse. §5 records that.

- **Constraints carried into §3:**
  - the reader's own walk, with no `module/` import;
  - ownership by the defining form over the whole blob;
  - the binder set, do-bind included;
  - fields as word-list targets only;
  - the `<root>` extent;
  - segments split at `-`, `_` and the case boundary;
  - every definition of a print-free census, with `=>` on any def that prints
    (measured: `load: effectful application at a pure seat`);
  - the skip list;
  - the port list holding the fixture key;
  - step 3 waits on E208, and its mutant rows wait on E208's landed M-F and
    M-D form.
- **Refusals:** none. The live code admits Shape B. Each constraint above
  narrows how the census reads the blob. None changes what it refuses or
  where it runs.

## 3. Change plan (ordered, commit-sized)

**No step touches the compiler's closure.** Before and after each step, the
step resolves `chirality_blob_file "lib:prog" prog/compiler.prog` to a file. It
checks the file is non-empty, `cmp`s it against the saved copy, and expects
`(end-module "evidence/` and `(module crypto/` to count 0 (the
`tools/test/keccak-p.sh:140` idiom). A differing blob stops the step, and the
step then owes the full recipe of [[working-discipline]] up to `C4`.

**Open author calls this plan meets, none raised here:**
- `records/author-calls.md:703`, which row seats the bounded child run. The
  base rows read files and run no child, so they do not wait on it. The mutant
  rows wait on it only if E208's landed M-F form spawns the mutant judge.
- `:694-695`, `K33`'s position classes. Not waited on (design `:203-204`).

**NEEDS-AUTHOR: none.** Every call this SPEC takes rests on a measurement in §2
or on a question the design handed to it.

### Step 1: the shared reader, `evidence/blob-owner`. Waits on nothing. Buildable now
- **Target:** new `lib/evidence/blob-owner.chiral`,
  `(module evidence/blob-owner (cat A) (alt upper))`. It imports
  `prelude/prelude`, `prelude/list`, `prelude/string` and `surface/sexp`, and
  nothing else.
- **Change:**
  - `(data BoExt () (bo-ext (key Str) (forms (List Sexp))))`.
  - `bo-split`: group the forms by the `(end-module "<k>")` that follows them,
    and key the tail `<root>`.
  - `bo-defined`: the names a form **defines**. That is a `def`, `extern` or
    `porttype` name, or a `data` name and its constructors. A `declare`
    defines nothing (P7).
  - `bo-fields`: a `data` form's field names.
  - `bo-owners`: `(name, key)` pairs over the whole blob, and `bo-owner`, the
    lookup.
  - `bo-refs`: the symbols a form references.
    - The walk follows P5's `p3-w`. It skips `lam` parameters, `let` names
      (one binding or a list, each in scope for the ones after it), `case` arm
      variables, the name in an arrow's `(q name T)` triple, and a `do`
      statement's bound name (`lib/surface/parse.chiral:345-349`).
    - It keeps a pattern's constructor.
    - It skips nothing else.
  - A header comment states:
    - the closure rule (no `module/`, `lowering/`, `typing/` or `crypto/`
      import);
    - that `K33` may import the module;
    - the measurements behind each rule.
- **Check:** the closure check, then a scratch root importing the module that
  re-runs P5's readings over the hostile blob, P6, P7, the PRB-112 blob and
  the P5 binder root, plus a do-bind blob (new). The readings must equal §2's.
  This is a smoke test, not the gate.
- **Size:** M, about 130 lines, sized from P5's reader and walk.
- ⚑ **Built 2026-10-08** (`f139445`). The scratch root read every fixture
  row's owners as §4 expects: `User` and `user` owned by `<root>` on the hoist
  route, `who-of` owned by `e219fx/who` on the declare route, and A3's `b1`
  skipped under `let`, a `case` arm and a do-bind. The compiler blob was
  897,657 B and byte-identical, with 0 `evidence/` and 0 `crypto/` extents.
- ⚑ **2026-10-08, against the tree.**
  - **The module is 368 lines, not about 130.** An inline `lam` passed to
    `map-list` does not lower in a judge build. The build said `lambda stays
    upper`. So every walk is a named recursion.
  - **A root tail holding no form is not an extent.** A `lib/` module resolved
    as a root ends on its own marker, so `<root>` exists only when the root
    adds forms.
  - **`bo-before` is added.** It gives the extents before a key, and owners are
    never read from it. MU8's one-needle edit swaps it in.
  - **The SPEC-run probes were gone from scratch**, so §2's readings were not
    re-run against P3 to P11. The step-3 fixtures cover the same routes
    instead: G4 is PRB-112, G5 the hoist route, G6 the declare route, A2
    the `capability/secret` route and A3 the binder route of §2's probes.

### Step 2: the rule, `evidence/user-refusal`. Waits on step 1. Buildable now
- **Target:** new `lib/evidence/user-refusal.chiral`,
  `(module evidence/user-refusal (cat A) (alt upper))`. It imports
  `prelude/prelude`, `prelude/list`, `prelude/string` and
  `evidence/blob-owner`.
- **Change:**
  - `UrRefusal`, with two arms:
    - `ur-foreign (mod Str) (sym Str) (owner Str)`;
    - `ur-word (mod Str) (name Str) (seg Str)`.
  - `ur-allowed`: a key starting `prelude/` or `crypto/`, or equal to
    `capability/secret`. Each entry carries a comment with its reason, citing
    design Q3 and Q4. An entry for E215's port is added only when E215's SPEC
    names the key.
  - `ur-ports`: one entry, `e219fx/port`, with the reason *"fixture: the
    `.port` row"*. Keys under `e219fx/` exist only in the fixture root.
  - `ur-words`: `user`, `principal`, `identity`, `permission`, `holder` and
    `acl`. `ur-segs` splits at `-`, `_` and a lower-to-upper boundary and folds
    case. `ur-exempt` is empty, and each later entry is `(name, reason)`.
  - `ur-crypto?`: the key starts `crypto/` or is on `ur-ports`.
  - `ur-census`: over the extents of one blob, for each crypto extent:
    - every `bo-refs` symbol whose owner is outside `ur-allowed` is an
      `ur-foreign`;
    - every defined or field name with a segment on `ur-words` and no entry in
      `ur-exempt` is an `ur-word`.
  - It prints nothing.
- **Check:** the closure check, and the scratch root of step 1 rebuilt over
  `ur-census`, with the same readings. It adds one blob, new: a crypto module
  declaring `KeyHolder` and `UserAcl`, which must read `ur-word` for both,
  since no probe has yet run the case-boundary split natively.
- **Size:** S to M, about 70 lines.
- ⚑ **Built 2026-10-08** (`5d343d0`). The owed blob was read natively.
  `KeyHolder` reads `ur-word … holder`, `UserAcl` reads `ur-word … user`, and
  `user-id` reads `ur-word … user`. `ur-segs "user-id_XMLParser"` reads
  `user id xmlparser`. The run set gave 0 refusals.
- ⚑ **2026-10-08, against the tree.** The module is 184 lines. The segment
  test is its own def, `ur-seg-match?`, so MU6 is a one-needle edit. A
  foreign symbol is refused once per extent. `ur-crypto-keys` is added so the
  judge can tell a blob with no crypto extent.

### Step 3: the fixtures, the judge and the front end. **Waits on E208** steps 1 to 3. Its mutant rows also wait on E208's landed judge-mutant form (M-F, M-D), and on `records/author-calls.md:703` if that form spawns a child
- **Target:**
  - `tools/test/samples/e219/` (new), the fixture root. It holds
    `e219fx/who.chiral`, which defines `User`, `user`, `who-of` and a global
    `b1`, plus `e219fx/port.port`, one `crypto/e219-*.chiral` per row, and one
    root `.chiral` per row;
  - the judge (new), raw under `:698`, named and placed as E208's landed form
    places judges;
  - `tools/test/user-refusal.sh` (new), the front end;
  - one `run_phase` line at the first free number.
- **Change:**
  - **The front end** builds and does not judge:
    - it sources `bin/chirality-resolve.sh` and `judge.sh`;
    - it resolves each run-set root (§2) with `lib:prog`, and each fixture
      root with `tools/test/samples/e219:lib:prog`, into a scratch directory;
    - it builds the judge with `judge_build`;
    - it hands the judge, on stdin, lines `live <root> <blob>` and
      `fixture <row> <blob>`;
    - it runs the judge last and returns its exit code.
  - **The judge** imports `evidence/gate-judge`, `evidence/user-refusal`,
    `evidence/blob-owner` and the preludes. It reads each blob with
    `gj-read-path`. Its rows are in §4. Each expected refusal is a constant
    under a `pv-meaning` label that cites the fixture file and line. Its skip
    list holds one entry, `tools/test/samples/shape-census-unreadable.chiral`,
    with the reason *"malformed on purpose, phase 34's fixture"*. A stale entry
    fails, per [[decisions/decision-census-gates]].
  - **The mutants,** each one `sed` in a scratch `lib/` built through
    `judge_build`, read as E208's landed form reads M-F and M-D. They are
    listed in §4.
  - The fixtures, the judge, the front end and the phase line land in one
    commit.
- **Fallback while E208 is unbuilt:** none that lands (`:546`). The fixtures
  and the judge's row functions may be drafted under
  `tools/test/samples/_wip/`, which nothing dispatches.
- **Size:** M. About 150 judge lines, 12 fixture files of about 8 lines each,
  and 40 shell lines.
- ⚑ **Built 2026-10-08, against the tree.**
  - **The phase is 44.** 39 and 40 are still claimed, and 41 to 43 are E208's,
    E220's and E221's.
  - **The judge is `prog/gate-user-refusal.chiral`.** It is placed as E220's
    and E221's judges are. The front end is `tools/test/user-refusal.sh`.
  - **The fixture roots sit in `tools/test/samples/e219-roots/`.** They are
    outside the `e219` search root. A file inside a root resolves as a module
    under its key and gets a marker, so its forms would not be `<root>`'s, and
    G5 needs the root's tail.
  - **The run set is 147 roots**, not 137, and 10 of the blobs carry a crypto
    extent, not 3. Since the SPEC run, `lib/crypto/` has grown to six modules
    (`prim`, `shamir` and `shamir-refresh` were added), and E220's and E221's
    four fixtures import them. The judge reads every one.
  - **L2 and F0 are added.** L2 checks that each `lib/crypto/` root reads its
    own key as a crypto extent, so a prefix test turned backwards cannot pass
    L1 by reading nothing. F0 checks that every fixture root loads under `$CC`
    with a `compile-main` appended, so the hoist and declare routes are compiled and
    not only assumed.
  - **No child compile, and no shell.** `gj-run` takes no stdin file:
    `proc-spawn` takes an argv and nothing else (`lib/runtime/proc.chiral:196`).
    So each mutant judge gets its inputs the way E208's form does: the front
    end bakes in the path of its line file (`gur-baked`). E221's
    `/bin/sh -c 'exec "$0" <"$1"'` form is not needed.
  - **Five mutants red more rows than the §4 column names.** These are MU1
    (G4, G5), MU2 (G6, G7), MU3 (G5, G6), MU4 (W2) and MU8 (G6). The judge
    pins each whole set, and its header gives the reasons.

### Owed alongside, by the implement run
- The E219 row in `docs/elements/ledger.md` and its rung in
  `docs/definitions/status-ledger.md`, set at each step. The rung is `built`
  after step 2 and `enforced` after step 3.
- The roster row moves from `specced` to `building` to `built`.
- LIM-28 exists (`records/lenses/limits.md:383`). Its `about` gains this SPEC
  when step 3 lands.

## 4. Conformance gate

| row | fixture or input | expected | label | judge mutants it convicts |
|---|---|---|---|---|
| T0 | every `live` blob | read whole, or skip-listed with a reason. A stale skip entry fails | pv-meaning | none. An infrastructure row |
| L1 | `live` blobs | 0 refusals. The three `crypto/` roots are read (2, 3 and 2 extents) | pv-meaning | none. A guard against false refusals |
| G1 | `crypto/e219-sig`: a def's signature takes `User` | `ur-foreign crypto/e219-sig User e219fx/who` | pv-meaning | MU1, MU2 |
| G2 | `crypto/e219-field`: a `data` field of type `User` | `ur-foreign … User e219fx/who` | pv-meaning | MU1, MU2 |
| G3 | `crypto/e219-body`: a body applies `user` and `who-of` | `ur-foreign` for both | pv-meaning | MU2 |
| G4 | PRB-112: `e219fx/who` before the crypto module, no import | `ur-foreign … User` and `user` | pv-meaning | MU2, MU3 |
| G5 | hoist: `User` defined in the root after the crypto module (P6) | `ur-foreign … User <root>` | pv-meaning | MU2, MU8 |
| G6 | declare: the crypto module `declare`s `who-of`, defined in a later module (P7) | `ur-foreign … who-of e219fx/who` | pv-meaning | MU7 |
| G7 | `e219fx/port` declares `(extern fx-draw (=> User Bytes))` | `ur-foreign e219fx/port User e219fx/who` | pv-meaning | MU5 |
| W1 | a crypto module declaring `(data Principal () (principal …))` | `ur-word` for `Principal` and `principal` | pv-meaning | MU4 |
| W2 | a crypto module declaring `KeyHolder` and a field `user-id` | `ur-word` for each | pv-meaning | MU10 |
| A1 | a crypto module declaring `ro-oracle` and `placeholder` | no refusal | pv-meaning | MU6 |
| A2 | `crypto/e219-sec` naming `Secret` and `secret-seal` (P10) | no refusal | pv-meaning | none. Guards Q3 |
| A3 | a crypto module binding `b1` in a `let`, a `case` arm and a `do`, while `e219fx/who` defines a global `b1` | no refusal | pv-meaning | MU9 |

**The judge mutants.** Each is one `sed` in the scratch `lib/`, and the judge
asserts the scratch source differs from the base.

| mutant | the defect | killed on |
|---|---|---|
| MU1 | `bo-refs` reads a def's last item only (`scan-calls`' shape, `lib/module/sig-derive.chiral:95`) and skips `data` | G1, G2 (design P1) |
| MU2 | `ur-allowed` returns true | G1 to G5 |
| MU3 | a symbol is foreign only when its owner is a module the crypto extent imports | G4 |
| MU4 | the word check removed | W1 |
| MU5 | `ur-crypto?` reads `crypto/` alone, ignoring `ur-ports` | G7 |
| MU6 | the segment test replaced by a substring test | A1 |
| MU7 | `bo-defined` counts `declare` (P7) | G6 |
| MU8 | `bo-owners` maps only the forms before the current extent | G5 |
| MU9 | `bo-refs` skips no binders (P5) | A3 |
| MU10 | segments split at `-` alone (P8) | W2 |

MU1 to MU6 are the design's six (`:256-262`). MU7 to MU10 cover the rules §2
added.

- **Baseline:** neither module exists. There is no fixture, no judge and no
  phase, and the census has no live target (design P2; §2 L1 reading).
- **Expected:** every row `ok`. Each of MU1 to MU10 is killed on the row named
  above, and the judge prints `user-refusal: <p> passed, 0 failed`.
- **Named phase:** "the user-naming refusal (E219)", `user-refusal.sh`, at the
  first free number when step 3 lands.
- **Mutant:** MU1 to MU10, run as above. A gate that looked at nothing would
  pass A1 to A3 and L1, and fail G1 to G7 and W1 to W2 under MU2 or MU4. The
  row set is chosen so that every rule has a row whose expected reading
  differs between the rule and its mutant.
- **Done when:** `tools/test/run-tests.sh` shows the E219 phase green, with
  every row `ok` and MU1 to MU10 each killed on its row. The compiler blob
  must be byte-identical with 0 `evidence/` and `crypto/` extents, and the
  front end must hold no verdict code.

**What the gate does not prove.**
- A holder type a crypto module declares under a neutral name (LIM-28).
- A program outside the run set, since the census reads roots and not every
  compile (Shape C's reach, not taken).
- The meaning of an exemption. That is read at the judge's audit.

## 5. Residue and links

**Deliberately unbuilt, with the home that owns it.**
- E215's entropy port in `ur-allowed` and `ur-ports`: an edit once E215's SPEC
  names the key.
- `key-custody/KC17`'s opened key: an edit once its module exists (design Q4).
- A neutral local holder type: LIM-28, with no owner.
- Whether `K33` imports `evidence/blob-owner`: `crypto-primitives/K33`, at its
  revisit or its SPEC.
- A load-time refusal of blob-order scope: PRB-112, with no row.
- How a judge mutant's verdict is read, and the bounded child run behind it:
  E208 and `records/author-calls.md:703`.

**Prior art.** Carried from the design: FD-71 §2.9 (`records/findings.md:2703`).
No surveyed capability model names whose a capability is. Layer checkers over
module graphs (import-linter, ArchUnit) are unpinned and unrelied on (design
`:226-229`). The binder rule is ordinary lexical scope, read off this tree's
parser (`lib/surface/parse.chiral:181-191`). Nothing published is relied on, so
no research is owed by this run.

**Revisits this run turned up, none blocking.**
- **Design `:137-138`, the owner rule.** *"Nearest earlier declaration"* misses
  the hoisted `data` route and the `declare` route (P6, P7). Both compile. This
  SPEC maps owners over the whole blob. The design's §4 Shape B and §6 gate
  rows are owed the two routes.
- **Design `:178-179`, the segment rule.** A `-` split never splits a CamelCase
  type (P8). This SPEC adds `_` and the case boundary.
- **Design `:88` and Q8, the shared reader.** The reader was to build on
  `scan-syms`, but `module/sig-derive`'s closure carries `lowering/`. The
  reader carries its own walk.
- **E208's step 6 C2,** if it is widened to every judge, would refuse this
  reader's `surface/sexp` import. That is E208's or `enforcement/N10`'s to
  decide.

**Follow-on:** `crypto-primitives/K33` may import step 1's reader. E215's SPEC
names the port key that widens step 2's lists.

**Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K17]],
[[arcs/parts/crypto-primitives-K33]], [[arcs/parts/crypto-primitives-K18]],
[[elements/specs/E208-gate-judge-floor-adopted-native-SPEC]],
[[elements/specs/E220-shamir-over-gf-256-held-SPEC]], [[working-discipline]],
[[decisions/decision-census-gates]], [[records/author-calls]] `:545`, `:546`,
`:698`, `:703`, [[records/findings]] FD-71, `records/lenses/limits.md` LIM-28,
`records/lenses/problems.md` PRB-112.
