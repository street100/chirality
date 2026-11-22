---
element: E383
slug: every-porttype-carried-own-name
title: **Every porttype is carried as its own name**
design: arcs/parts/lowering-and-emit-LE80.md
status: audited
updated: 2026-11-22
---

# E383 SPEC: **Every porttype is carried as its own name**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE80.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `1a9b59c9`, 2026-11-22. `git log ea71eb65..HEAD -- lib prog/compiler.prog bin`
is empty and `git status --short` shows no edit under `lib/`, `bin/`, the three
probes or `prog/samples/e123_porttype_carrier.prog`, so every `lib/` line below is
the line the DESIGN audit measured. The audit's scratch export
(`records/probes/session-5ac3cc62-le80-audit.tar.xz`, read for its logs and its
`tree/lib/lowering/compile-front.chiral` only) applied the arm, the map and the
deletion with `datas->n` left alone: `run.log` reads `C1==C2` at 2,183,551 B, and
`corpus.log` reads 30 of 31 compiling roots `SAME`, `prog/scriba/samples/t7_pty_cap.prog`
`DIFF` at equal size, and 9 refusing under both.

## 1. Deliverable

- **After this runs:** a nullary `(porttype X)` lowers to `nt-data "X" nil`,
  read from `sig-latoms` through the front half's kind map, so `Pty`, `Secret`
  and every fixture atom lower as parameter, result, field and extern type;
  `porttype-word?` and `porttype-str?` are gone, and `Fd`, `Sock`, `LSock`,
  `Clock`, `Timer`, `Env` and `Backend` reach the floor as their own names.
  `datas->n` takes the `Sig` and reads the same map. `prog/compiler.prog`'s
  three `Pty` externs and two `Pty` data types stop dropping, and no root whose
  defs lowered before emits a different byte. A type name installs once: the
  loader refuses a name declared both as a porttype and as a data type, in
  either order and across modules (design §5 row 10), so no data's constructor
  inhabits a porttype's floor type.
- **Chosen shape:** Shape C, design §5 rows 1, 2, 4 and 10. Not re-argued.
- **Non-goals:**
  - no native routine for any newly lowered extern: `adopt-pty`, `pty-read`,
    `secret-seal` and the rest meet erase's *"prim not in native subset"*
    (`lib/lowering/tal/erase.chiral:282`), `LE84`'s (`E392`, `E393`); design §5 row 7;
  - `Region` and `Row` stay `(none)`: `LE85` (`E389`) writes them into this
    element's arm; design §5 row 3;
  - no change to the floor checker, to erase or to the kernel: the `tt-word`
    wildcard (`lib/lowering/tal/check.chiral:70`, `:76`) stays design §4 Shape C's
    stated limit, `E345`'s to narrow. Named here because it bounds what this
    element claims for `Cap` and `Secret`: `tal-ty=?` matches `tt-word` against
    any one-word type on either side (`check.chiral:65-76`), so a register typed
    `tt-word` enters a `tt-data "Secret" nil` or a porttype slot and passes the
    byte faces, below the check. The carrier closes the constant, the
    constructor and the byte access from typed registers (§4 F1 to F4, N1 to
    N8); the word path stays open, reachable only by laundering what the
    surface check bars (design, *"How the carrier keeps Secret secret"*), and
    §4 F5 pins it open so `E345`'s build turns that row;
  - the install discipline across the term kinds `resolve` reads (a def, an
    extern, a constructor, a data or a porttype sharing a name with a term):
    design Residue, a `checker-core` row owed beside `CK28`. This element closes
    the type namespace only;
  - no secrecy label on a `Secret` handle (`E336`), no reset class for a
    porttype (`E82` carries its own table, `records/memory-discipline.md` MD-21);
  - the catalog, ledger, arc and status-ledger cells are the orchestrating
    session's.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/compile-front.chiral:34-60` | both lists and their comments deleted | 27 lines, `porttype-word?` read only at `:97` and `porttype-str?` only at `:96`; a tree-wide grep finds no other reader in `lib/`, `prog/` or `tools/` (the one other hit is the comment `lib/ports/fd.port:26`) | agrees |
| `:92-97`, the `t-primty` arm | answers `nt-data n nil` for a name in `sig-latoms` | the audit's export spells it `(false (case (kmap-has? km n) (true (some (nt-data n nil))) (false (none))))`, one line in place of two, `I64`, `Str` and `Bytes` tested first | agrees |
| `:81-86`, the kind map | each latom a zero-parameter entry | `kmap-of` reads `(List DataDecl)`; the export adds `kmap-latoms`, `kmap-of-sig` and `kmap-has?` after `kmap-get` (7 lines); `sig-latoms` exists (`lib/typing/kernel.chiral:255`) | agrees |
| `:487`, `bridge-sig` | builds the map from the `Sig` | `(let (km (kmap-of (sig-datas sig)))` over the `Sig` `closconv-sig` returned (`:485`); the export's `(kmap-of-sig sig)` there moved `t7_pty_cap`, so the latoms survive `specialize-singletons` and `closconv-sig` | agrees |
| `:398-399`, `datas->n` | takes the `Sig` so its readers see the shipping map | `(-> (List DataDecl) (List NData))`; its three readers each pass `(sig-datas sig2)`: `prog/e256-closure-dispatch.prog:79`, `prog/e186-capture-fields.prog:289`, `prog/e258-seal-probe.prog:61`, compiled by Phases 57, 26 and 60 (`tools/test/run-tests.sh:413`, `:371`, `:416`) | **constrains:** the type change and the three call sites land in one commit, or three phases stop compiling their probe |
| design §5 row 2's basis, *"a latom and a data cannot share a name (`loader.chiral:667-675`, redeclaration)"* | membership in the map is unambiguous | `atom-taken?` tests the core atoms and `sig-latoms` only (`lib/module/loader.chiral:666-670`), and `load-data` tests `sig-data` only (`:750-751`). Probe P1 (this run): `(porttype X)` then `(data X () (mk))` checks OK, and so does the reverse order. Probe P2: a type spelled `X` resolves to the atom in both orders (`load: mk checked against a non-data type`), so the kernel keeps the two apart. At the floor both are `tt-data "X" nil`, and `ck-con` (`check.chiral:195-205`) accepts `i-con X mk` in the porttype's slot | **constrains:** ⚑ 2026-11-22, this row read *"constrains, not refuses ... Not re-decided here; a `revisit` of the design's §5 rows 2 and 4"*. The revisit (LE-37) wrote design §5 row 10: the loader's type-name check, in step 1's commit, rows N1 to N8 and mutants MG, ML, MA |
| `lib/module/loader.chiral:666-675`, `:747-760`, `:766-774`: `atom-taken?`, `load-atom`, `load-data`, `grp-add` | design §5 row 10: each install refuses a type name another kind holds | every load path installs porttypes first, nullary through `load-atom` and indexed through `load-data`, in source order, then the whole data group through `grp-add` (`lib/surface/parse.chiral:1550-1561`, `lib/module/load-batch.chiral:103-112`); the blob is one source, so a cross-module pair meets the same order. A data over a porttype, in any source order, therefore meets `grp-add`; `load-atom` meets a data only as an indexed porttype declared before a nullary one, and `load-data` a latom only as the reverse. The three refusals reuse `r-redeclared` with `subj-atom` or `subj-data`, rendering `atom type redeclared: X` and `data redeclared: X` (`Decl` and `r-redeclared` at `lib/typing/diag.chiral:130`, `:135`; the text at `dg-redeclared-msg`, `:370`, `:372`). Census, `^(porttype` and `^(data` over `lib`, `prog`, `tools/test/samples`: 12 porttype names, 710 data names, one shared, `Cap` (`lib/module/load-batch.chiral:30` and the `e242` fixtures, which import `prelude/prelude` alone), so no closure is known to hold a pair. Widened by this audit to every `(porttype` and `(data` in `git ls-files lib prog tools`, unanchored, so the inline fixtures in `tools/test/*.sh` count: 15 porttype names (adding `ICap`, `tools/test/linear-mint.sh:138`, and `Name` and `X`, which occur as porttypes only in comments); the declared pair is still `Cap` alone (`tools/test/diag.sh:144-165`, `linear-mint.sh:135`, `profile-target.sh:64` declare no data `Cap` and import nothing holding one); no data takes a core atom's name (the one `Str` hit is a field, `prog/prapanca/chatter/divide.chiral:50`). The suite and corpus runs are the witness. Probe Q (LE-37): HEAD `0789cc72`'s `lib/` with only this change, built by the committed binary: `C1 == C2` at 2,183,551 B, peak 602 MB; each of N1 to N7's texts refused with the message §4 pins, the ten term-kind pairs still loading; `e123_porttype_carrier` and `t7_pty_cap` exit 42 under `C1` | agrees |
| `E245` step 3b (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:977-990`), `E328` | either order | `E245` puts its `Bits`-operation test first in `load-atom`, `load-data` and `grp-add`; `E328` edits `load-def`, `load-declare`, `load-finish` | agrees: disjoint tests; the second to build re-reads the first's lines |
| `:286-290`, `why-ty` | the peel's text stays for what still has no carrier | the default arm's *"has no runtime carrier"* is reached by `Region`, `Row` and any other non-ground `t-primty`; the `sk-peel` site at `:368` stays | agrees: no skip-arm site is deleted, so `E367`'s ledger 2 does not move |
| `erase.chiral:316`, `:223-226` | an absent data name reads as a carrier | `class-or env dn (dc-carrier)` and `nt-walk`'s `none` arm | agrees: no `NData` per latom (design §5 row 4) |
| `check.chiral:191`, `:195-205`, `:225-242` | a constant, a constructor and a byte or slot access each refused at `tt-data "X" nil` | `const-fits?` answers false on `tt-data`; `ck-con` needs a declared data; `ck-bytes-handle?` needs `tt-bytes` or a constructor-less `Bbuf` | agrees; §4's floor rows are built on these lines |
| `lib/lowering/compile-back.chiral:65-71`, `:144-146` | the prim table carries the extern's own types | `prim-table` names no porttype; `nprim->ts` reads each `NPrim`'s types, so an extern over `Fd` gets a `tt-data "Fd" nil` slot | agrees |
| `tools/test/capture-fields.sh:226`, `:241` | other phases' needles in this file survive | M2's needle `(str-eq n "I64") (true (some (nt-i64)))` stays once; M4's `t-tcon` line is untouched | agrees |
| `prog/gate-peel-index.chiral:123-124`, `tools/test/peel-index.sh` | none | both untracked, another lane's; Phase 46 is dispatched at HEAD (`run-tests.sh:410`), and its `w2` cause ends `type argument 1 of Box: Secret`, which this element makes lower (`docs/arcs/parts/lowering-and-emit-LE85.md:401`) | **constrains:** step 0 reads whether the two files are committed; if so, step 1 re-pins the rows whose leaf is a porttype |
| `E332`'s mutants (`docs/elements/specs/E332-peel-census-SPEC.md:413-414`) | the one that builds second carries the re-aim | `CM1`'s and `CM2`'s needles sit inside `porttype-word?`; `E332` is unbuilt (no `prog/peel-census.prog`) | **constrains:** step 0 reads which built first; step 1's re-aim is spelled there |
| `E82` (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:141`, `:242`) | either order | `E82` moves `kval-index?`, `kind-univ?` and `kind-flags` (`:71-80`) into `lib/lowering/carrier.chiral` and leaves both lists here; it reads its own reset table, not the lists | agrees: disjoint symbols; the second to build re-reads the first's lines. Design §5 row 9's revisit is settled on `E82`'s side: its classifier reads `scope-gen`'s own reset table and every porttype with no row is refused (`E82` SPEC `:113`, `:141`, ⚑ 2026-11-22), so neither waits |
| `E384` (`LE79`, SPEC audited) | not named | `E384` edits `lib/lowering/upper/closconv.chiral`, `closconv-driver.chiral`, `prog/gate-closure-dispatch.chiral` and `tools/test/closure-dispatch.sh` (its SPEC `:250`, `:294`); its text names no porttype and pins no *"has no runtime carrier"* cause. `LE85.md:398` reads the same pair of closure files against `E389` | agrees: either order, no shared line or fixture; one lib-touching build in flight at a time, the second rebased on HEAD and its corpus and inventory base re-read there |
| `E388` (`LE87`), `E389` (`LE85`) | `E388` independent; `E389` after | `E388` edits `datas->n-k`, `prims->n` and the map (`docs/arcs/parts/lowering-and-emit-LE87.md:494-497`); `E389` writes `Region` and `Row` into this arm (`LE85.md:397`) | agrees: `E388` serial, the second rebased; `E389` after this |
| §4's fixture | it loads | probe P3 (this run): §4's fixture text, `chirality check` under `contain.sh -m 1536`: OK, peak 20 MB | agrees |

- **Constraints carried into §3:** the `datas->n` type and its three readers in
  one commit; the gate's `L4` row reads `datas->n` so that call site is
  witnessed; Phase 46's rows and `E332`'s needles re-aimed where those landed.
- **Refusals:** none. The shared-name finding was a revisit trigger on the
  design; the revisit settled it as design §5 row 10 (LE-37).

## 3. Change plan (ordered, commit-sized)

### Step 0: base, and the gate's red reading

- **Target:** none written. A worktree of HEAD (`git worktree add`), never the
  shared tree's other lanes' hunks.
- **Change:**
  - Confirm §2's layout by symbol: `porttype-word?`, `porttype-str?`,
    `kmap-of`, `kmap-get`, `term->ntalty`, `datas->n`, `bridge-sig`. Where a
    landed element moved a line, re-aim by symbol.
  - Read which of `E82`, `E332`, `E388`, `E389` have landed: `lib/lowering/carrier.chiral`
    present, `prog/peel-census.prog` present, `tools/skip-ledger/` present, an
    `erased-kind-name` in `compile-front.chiral`. `E389` landed first is out of
    order (`LE85.md:397`): stop and report.
  - Read whether `tools/test/peel-index.sh` and `prog/gate-peel-index.chiral`
    are committed.
  - Read the highest phase claimed across `git show HEAD:tools/test/run-tests.sh`,
    every SPEC under `docs/elements/specs/` and `git log --since=2026-11-19`;
    take 177 if free, else the next.
  - Slice-measure one generator compile (step 1's `prog/e383-porttype-carrier.prog`
    over the base `lib/`, with its `datas->n` call spelled `(datas->n (sig-datas sig2))`)
    under `tools/contain/contain.sh` at the cap the build rule below names;
    record peak and wall.
  - Read which of `prog/demo/headless.chiral`, `duo.chiral`, `node-sensor.chiral`
    and their `profile-` twins (each calls `time-mono`, `sleep-ms` or `env-view`)
    compile under the base binary with a lowered def calling a `Clock`, `Timer`
    or `Env` extern; those join step 1's corpus.
  - Write step 1's gate files in the worktree and run the generator rows and
    S1, S2 over the base `lib/` with that one spelling: `L1` to `L5` and `F0` to
    `F5` read red (`Tok`, `Pty` and `Secret` drop, so `F5` reads `absent`; `Fd`
    and the in-closure moved porttypes read `i64`, so `F4`'s constant is accepted), `N1` to `N8` red (each fixture reads `load ok`, as
    LE-37's probes measured), S1 and S2 green. Record the reading beside step 1's.
- **Size:** S.

### Step 1: the carrier, its gate, and the readers re-pointed

- **Target:** `lib/lowering/compile-front.chiral` (`:34-60`, `:81-97`, `:398-399`,
  `:487`); `lib/module/loader.chiral` (`load-atom`, `load-data`, `grp-add`);
  `lib/ports/fd.port:26-27`; the three probes' `datas->n` call;
  `prog/samples/e123_porttype_carrier.prog:1-19`; new
  `tools/test/samples/e383/carrier.chiral`, `tools/test/samples/e383/n1.chiral`
  to `n7.chiral`, `prog/e383-porttype-carrier.prog`,
  `prog/gate-porttype-carrier.chiral`, `tools/test/porttype-carrier.sh`; one
  line in `tools/test/run-tests.sh`.
- **Change:**
  - Delete `:34-60`, the two lists and their comments.
  - After `kmap-get` (`:86`), the audit export's three defs, a comment line
    naming the latom as a zero-parameter nominal type (design §5 row 2):
    `kmap-latoms (-> (List Str) (List (Pair Str (List Bool))) (List (Pair Str (List Bool))))`
    consing `(pair l nil)` per latom onto the data map; `kmap-of-sig (-> Sig …)`
    as `(kmap-latoms (sig-latoms s) (kmap-of (sig-datas s)))`; `kmap-has?`.
  - `:96-97` become one line,
    `(false (case (kmap-has? km n) (true (some (nt-data n nil))) (false (none))))`
    with the closing parentheses of the two it replaces.
  - `datas->n` becomes `(-> Sig (List NData))`,
    `(lam (s) (datas->n-k (kmap-of-sig s) (sig-datas s)))`.
  - `:487`: `(kmap-of (sig-datas sig))` becomes `(kmap-of-sig sig)`.
  - `lib/module/loader.chiral`, design §5 row 10, the diff LE-37's probe Q
    applied (`records/probes/session-5ac3cc62-le80-rev.tar.xz`, `loader.diff`):
    a two-line comment above `load-atom` naming the rule (a type name installs
    once; a porttype and a data type are both nominal floor types);
    `load-atom` tests `(sig-data s name)` first and refuses
    `((some d) (ld-err (r-redeclared (subj-atom name) (dc-data d) (dc-none))))`,
    then its `atom-taken?` test as today; `load-data`, after its `sig-data` arm,
    `(none (case (atom-taken? s dn) (true (ld-err (r-redeclared (subj-data dn) (dc-none) (dc-data decl)))) (false …)))`
    around its body; `grp-add` the same with `(dc-data d)` and
    `(false (grp-add (sig-add-data s d) rest))`. About 10 lines in, 2 out,
    spelled as that diff spells them, so §4's MG, ML and MA needles each
    occur once.
  - `fd.port:26-27`: the comment says `Fd` is carried as its own name,
    `nt-data "Fd" nil`, and `adopt-fd` lowers to `nb-id`; two lines.
  - `e256-closure-dispatch.prog:79`, `e186-capture-fields.prog:289`,
    `e258-seal-probe.prog:61`: `(datas->n (sig-datas sig2))` becomes
    `(datas->n sig2)`.
  - `e123_porttype_carrier.prog`'s header: the OLD/NEW narration reads `Fd` as
    `t-primty "Fd"` lowering to `nt-data "Fd" nil` through the latom map (E383),
    one word at erase, the crossings and exit 42 unchanged; its line count kept.
  - The gate per §4, and
    `run_phase 177 "every porttype is carried as its own name (E383)" porttype-carrier.sh`
    appended after HEAD's last `run_phase` line, on HEAD's copy.
  - **If `E332` landed first:** its `CM1` takes the needle
    `(cons (pair l nil) (kmap-latoms r m))` with the replacement
    `(case (str-eq l "Fd") (true (kmap-latoms r m)) (false (cons (pair l nil) (kmap-latoms r m))))`,
    a latom lost, the same red condition (sites with leaf `Fd has no runtime carrier`
    added). `CM2` takes the same needle with `"Pty"`, and its condition reads the
    added set, which must be exactly the subset's `Pty`-leaf sites: no carrier list
    remains to gain a name, so the removal direction has no subject. Its
    region rows for `Pty` and `Secret` read empty. If `E332` builds second, its
    build takes these spellings.
  - **If Phase 46's files are committed:** its rows whose cause ends in a
    porttype name (`w2`'s `Secret`, and `A6`, `K4`, `N9` where their records were
    `Secret`'s, `LE85.md:352`) are re-pinned to what the candidate prints, each
    re-pin naming this element, and their mutant red sets re-measured.
- **Paying `E367`'s ledgers.** This commit makes skipped defs lower and deletes
  no skip site. If ledger 1 exists (`tools/skip-ledger/`, `E388`), the commit
  removes every entry whose skip no longer occurs, and the ledger's stale check
  is the witness that none is left behind (`docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:464-468`).
  If it does not, nothing waits (`:516`): step 2's record carries the before
  and after counts, so the ledger baselines the smaller set when it lands.
  Ledger 2 is unchanged either way.
- **Build rule:** lib source, [[working-discipline]]'s recipe
  (`docs/definitions/working-discipline.md:19-47`). Blob from
  `prog/compiler.prog` over the edited `lib/`; `C1` from `bin/chirality-bin`,
  `C2` from `C1`, a non-empty check before each `cmp`; the audit measured
  `C1 == C2` with emission untouched, so expect it there, else `C3`, stop at
  `C4`. `C1` differs from the committed binary, as any change to the
  compiler's own source does. Test the candidate through
  `CHIRALITY_COMPILE`, then promote. Every run through
  `tools/contain/contain.sh` with `ulimit -s unlimited`, one heavy job at a
  time: `-m 3072` where `MemAvailable` admits it beside the 1024 MB reserve;
  on a VM that cannot (LE-37: 3,936 MB, so `-m 3072` is never admitted),
  `-m 1280`, under which probe Q built `C1` and `C2` at 602 MB peak.
- **Measured before promotion, on the candidate:**
  - the full suite against the saved baseline (`gate-check`): every phase's
    verdict unchanged, Phase 177 green, and any pinned refusal text that moves
    named; a move is accepted only where the porttype refusal left;
  - the corpus: the audit's `roots.txt` (40 roots), plus step 0's `prog/demo`
    roots, compiled by the base binary and by the candidate. Of the moved seven,
    `roots.txt`'s compiling roots witness `Fd` (`e123`, `e124`), `Sock` and
    `LSock` (`e106`, `e126`, `e127`, `e129`) and `Backend` (the `prapanca`
    roots); no root in it lowers a def over `Clock`, `Timer` or `Env` (their
    callers there, `e42_supervisor_accept`, refuse under both), so the demo
    roots carry those three, and where none compiles step 2's record says the
    three rest on `L2` alone. Byte-identical except `t7_pty_cap`, which exits 42 under both;
    a root that differs and is not `t7_pty_cap` stops the build, unless the
    inventory re-run below names a def of its closure that newly lowers;
  - the compiler's own count: the generator over `prog/compiler.prog`'s blob
    prints `count`; expect sig externs equal to lowered externs and sig data equal
    to lowered data, five more of each lowered than the base reads;
  - the inventory probe (`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`,
    `probe/skip-census.prog`) re-run over both populations: cause C1 at zero, and
    the C1 cascade defs counted as lowered or as `LE84`'s C8.
- **Size:** M. `lib/`: about 50 lines touched, net about −10 (29 out, 19 in, 2
  changed, 2 in `fd.port`), the loader's 10 of them. Probes: three one-line edits, about 12 comment lines
  in the e123 sample. Gate: fixture about 15, the seven shared-name fixtures about 28, generator about 150, judge about
  260, front end about 110.

### Step 2: the record

- **Target:** `records/lowering-and-emit.md`, a row appended at the end (rows
  are cited by line); `records/probes/`, one archive of the build's logs and
  scripts.
- **Change:** step 0's red reading; `C1`, `C2` sizes and the `cmp` lines; the
  corpus table; the compiler count; the inventory's before and after per cause;
  the ledger counts `E367` reads; each mutant's measured red set.
- **Size:** S, records only.

### Decisions

| # | question | disposition |
|---|---|---|
| 1 | the phase number | RESOLVED: 177, the first number nothing claims (`run_phase` lines reach 165 at HEAD; SPECs claim through 176, `E394` at `docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md:491`, committed in `c5984e89`; `git log --since=2026-11-19` names none above 176; grep of `docs/`, `records/`, `tools/`, `prog/`, `.planning/` for phases 177 to 179 empty, 2026-11-22). Step 0 re-reads it |
| 2 | one commit or two | RESOLVED: one. `datas->n`'s type and its readers cannot land apart (§2), and the gate's `L4` reads the new type |
| 3 | where the floor rows live | RESOLVED: in the generator, which imports `lowering/tal/check` beside the front half as `prog/e259-region-buffer.prog:31-34` does; the checker stays outside the compiler closure (PRB-70) |
| 4 | which porttypes the fixture names | RESOLVED: its own atom `Tok`, `Pty` and `Secret` (off both lists today), `Fd` (the moved seven's representative) and `Pool` (the indexed form, a control that must not move). `L2` pins one extern each for `Sock`, `LSock`, `Clock`, `Timer` and `Env`, which the closure already holds; `Backend` (`prog/prapanca/backend.chiral:32`) is outside it, and its move is witnessed by the corpus, whose prapanca roots stay byte-identical |
| 5 | the compiler count and the corpus as phase rows | RESOLVED: build-time measurements. Each compares against the base binary, which promotion replaces; the fixture's `L2` and `L3` carry the compiler's five drops by name. So the retype of the seven moving no emitted byte is not a phase row: Phase 177 pins the floor type each of the seven now carries (`L2`, `F4`), and byte identity is measured once, at build, by step 1's corpus against the base binary (the design audit: 30 of 31 compiling roots `SAME`), recorded in step 2 |
| 6 | the shared-name case | RESOLVED: the loader refuses it, design §5 row 10, in step 1's commit. ⚑ 2026-11-22: this read *"DEFERRED(a revisit of `lowering-and-emit/LE80` §5 rows 2 and 4 ...)"*; the revisit chose the loader over a front refusal because every reader of a `Sig` shares the one nominal namespace (LE-37) |

## 4. Conformance gate

**Phase 177**, `tools/test/porttype-carrier.sh`, the native-gate form of
`tools/test/prune-closed.sh` and `prog/gate-prune-closed.chiral`: the script
resolves and edits, the judge builds and judges, every deadline the judge's
through `gj-run`, each edit refused unless its needle occurs once and the file
changed.

- **The fixture**, `tools/test/samples/e383/carrier.chiral`:
  `(import "prelude/prelude")`, `(import "capability/secret")` (which brings
  `ports/ports`, so `Fd`, `Pool`, `Pty` and their externs), `(porttype Tok)`,
  `(extern tok-mint (=> I64 Tok))`, `(extern tok-burn (=> (1 t Tok) Unit))`,
  `(data TokBox () (tok-box (1 t Tok)))`, and defs `tok-pass`, `tok-boxed`,
  `secret-pass`, `pty-pass`, `fd-pass`, each the identity or the constructor at
  its porttype, `pool-pass` at `(Pool 4)`, and `compile-main` as
  `(=> I64 I64) (lam (n) n)`, which reaches none of them, so a mutant that drops
  them leaves the front's entry standing and the rows read what dropped.
  Probe P3 type-checks this text (§2); step 0 re-checks it.
- **The shared-name fixtures**, `tools/test/samples/e383/n1.chiral` to `n7.chiral`,
  each `(import "prelude/prelude")`, the pair below and
  `(def f (=> I64 I64) (lam (n) n))`, the texts LE-37's probes ran:
  `n1` `(porttype X)` then `(data X () (mk))`; `n2` the reverse; `n3`
  `(import "capability/secret")` then `(data Pty () (mk))`, a data over an
  imported porttype; `n4` `(porttype Unit)`, a porttype over the prelude's data;
  `n5` `(porttype X)` then `(porttype X (n I64))`; `n6` the reverse; `n7`
  `(data I64 () (mk))`, a data over a core atom.
- **The generator**, `prog/e383-porttype-carrier.prog`, compiled by the compiler
  under test, the fixture's blob on stdin. One `front-load`, printing
  `load ok`, or `load err <msg>` and exiting 0 where it refuses; then
  `front-round` at `compile-main` for the bridge's `FR`, and `closconv-sig` for
  the `Sig` that `datas->n` reads. Each line prefixed `==E383== `:
  `latoms <names>`; `def <n>` per peeled `NDef`; `skip <text>` per record
  `FR` carries; `low <n> ok` or `low <n> skip <msg>` per `compile-fn`;
  `prim <n> <params> -> <ret>` per `NPrim`, parameters space-separated, a type shown `i64`, `str`, `bytes`,
  `word`, `(data <dn>)` or `(data <dn> <args>)`; `data <n>` per bridge `NData`;
  `dn <n>` per `datas->n` entry; `count prims <sig> <lowered> datas <sig> <lowered>`;
  `floor <row> ok`, `floor <row> err <msg>` or `floor <row> absent <prim>`. The
  floor rows are hand `TFn`s under a `CEnv` of `nprims->table` over the
  fixture's prims with `prim-table`, and `ndatas->ddatas` over its data, each
  slot type read from the extern's `TalSig`, so the slot is what `term->ntalty`
  made of the extern. It asserts nothing and exits 0.
- **The rows**, the judge's, over those lines and two compiles:

| row | reads | expected |
|---|---|---|
| L1 | `def` and `low` lines | each of `tok-pass`, `tok-boxed`, `secret-pass`, `pty-pass`, `fd-pass`, `pool-pass`, `compile-main` peeled and `low … ok` |
| L2 | `prim` lines, each pinned whole | `tok-mint i64 -> (data Tok)`, `tok-burn (data Tok) -> (data Unit)`, `adopt-pty i64 -> (data Pty)`, `pty-read (data Pty) i64 -> (data PtyReadR)`, `pty-close (data Pty) -> (data Unit)`, `secret-seal bytes -> (data Secret)`, `secret-reveal (data Secret) -> (data RevealR)`, `secret-wipe (data Secret) -> (data Unit)`, `adopt-fd i64 -> (data Fd)`, `fd-close (data Fd) -> (data Unit)`; one extern per moved porttype the fixture's closure holds (`ports/ports` imports `ports/sock` and `ports/clock`, `lib/ports/ports.chiral:33`, `:39`): `sock-send (data Sock) bytes -> (data SendR)`, `sock-accept (data LSock) -> (data AccR)`, `time-mono (data Clock) -> (data TimeR)`, `sleep-ms (data Timer) i64 -> (data SleepR)`, `env-view (data Env) str -> (data EnvR)` (`lib/ports/sock.port:74`, `:76`, `lib/ports/clock.port:32-34`); and the control `pool-close (data Pool word) -> (data Unit)` |
| L3 | `data` lines | `TokBox`, `PtyAcqR`, `PtyReadR` present, and the control `RevealR` |
| L4 | `dn` lines | `TokBox`, `PtyAcqR`, `PtyReadR` present: `datas->n` reads the latoms |
| L5 | `latoms` and `skip` lines | no record whose cause ends `<X> has no runtime carrier` for an `X` the `latoms` line names |
| F0 | `floor F0` | `ok`: `tok-mint`'s result returned at its own type, the well-formed twin |
| F1 | `floor F1` | `err argument arity or type mismatch`: an `I64` constant passed to `tok-burn` |
| F2 | `floor F2` | `err con: unknown data type`: an `i-con` annotated at `secret-reveal`'s slot type |
| F3 | `floor F3` | `err argument arity or type mismatch`: an `i-bget` through a parameter typed at `secret-reveal`'s slot |
| F4 | `floor F4` | `err argument arity or type mismatch`: an `I64` constant passed to `fd-close` |
| F5 | `floor F5` | `ok`: a parameter typed `tt-word` passed to `secret-reveal`, the `tt-word` limit (§1 non-goals) pinned open; `E345`'s build re-pins it |
| S1 | `prog/samples/e123_porttype_carrier.prog` compiled and run | exit 42 |
| S2 | `prog/scriba/samples/t7_pty_cap.prog` compiled and run | exit 42 |
| N1 | the generator over `n1` | `load err load: data redeclared: X` (`grp-add`) |
| N2 | the generator over `n2` | `load err load: data redeclared: X`: the source order is the reverse, the install order the same |
| N3 | the generator over `n3` | `load err load: data redeclared: Pty`, across modules |
| N4 | the generator over `n4` | `load err load: data redeclared: Unit`, the importing module's porttype against the imported data |
| N5 | the generator over `n5` | `load err load: data redeclared: X` (`load-data`) |
| N6 | the generator over `n6` | `load err load: atom type redeclared: X` (`load-atom`) |
| N7 | the generator over `n7` | `load err load: data redeclared: I64` |
| N8 | `n2` and `n4` checked by the compiler under test | each exits non-zero and its stderr carries N2's and N4's message: the shipping compiler refuses, not only the generator's copy of the loader |
| M0 | the `mut` lines | the eight labels, each once, in order |

- **The mutants**, each the generator over a scratch `lib/` with one edit to
  `lib/lowering/compile-front.chiral` or, for MG, ML and MA, to
  `lib/module/loader.chiral`, which the generator's front half imports; its source asserted to differ from the
  base and its whole red set pinned. The sets below are predicted from the
  rows' definitions; step 1 pins the measured sets, and a measured set that
  misses its predicted row is a finding, never a re-pin:

| mutant | needle → replacement | breaks | predicted red set |
|---|---|---|---|
| MN | `(true (some (nt-data n nil)))` → `(true (none))` | the latom arm | L1 L2 L3 L4 L5 F0 F1 F2 F3 F4 F5 |
| MK | `(let (km (kmap-of-sig sig))` → `(let (km (kmap-of (sig-datas sig)))` | the bridge's map widened | L1 L2 L3 L5 F0 F1 F2 F3 F4 F5 |
| MD | `(datas->n-k (kmap-of-sig s) (sig-datas s))` → `(datas->n-k (kmap-of (sig-datas s)) (sig-datas s))` | `datas->n` on the shipping map | L4 |
| MI | `(true (some (nt-data n nil)))` → `(true (some (nt-i64)))` | a latom carried as a word, the lists' class | L2 F1 F2 F4 |
| MB | `(true (some (nt-data n nil)))` → `(true (some (nt-bytes)))` | a latom carried as bytes, design §4 Shape B's `Secret` | L2 F2 F3 |
| MG | in `lib/module/loader.chiral`, `(true  (ld-err (r-redeclared (subj-data dn) (dc-none) (dc-data d))))` → `(true  (grp-add (sig-add-data s d) rest))` | `grp-add`'s type-name check | N1 N2 N3 N4 N7 |
| ML | in `lib/module/loader.chiral`, `(true (ld-err (r-redeclared (subj-data dn) (dc-none) (dc-data decl))))` → `(true (ld-ok s))` | `load-data`'s type-name check | N5 |
| MA | in `lib/module/loader.chiral`, `((some d) (ld-err (r-redeclared (subj-atom name) (dc-data d) (dc-none))))` → `((some d) (ld-ok (sig-add-atom s name)))` | `load-atom`'s type-name check | N6 |

- **Baseline:** Phase 177 does not exist. Step 0's base reading has `L1` to
  `L5`, `F0` to `F5` and `N1` to `N8` red, S1 and S2 green.
- **Expected:** every row green, `M0` green, each mutant run with its red set
  pinned; every other phase's verdict unchanged against the saved baseline.
- **Done when:** Phase 177 reports every row and all eight mutants green on the
  promoted binary, the build reached `C1 == C2` (or a later agreement by `C4`),
  and step 1's corpus, count and inventory readings stand in step 2's record.

## 5. Residue and links

- **The shared-name case, settled.** ⚑ 2026-11-22: this item read *"A revisit owed
  on the design ... the revisit chooses. The catalog row's "no constructor" reads
  with that exception until it settles."* The revisit (LE-37) wrote design §5
  row 10, the loader's type-name check, built in step 1 and gated by N1 to N8,
  MG, ML and MA. The catalog and ledger cells owe its clause (design §6 ⚑),
  the orchestrating session's.
- **The general redeclaration gap** (design Residue): the loader installs each
  kind against its own kind, and `resolve` reads one namespace
  (`lib/surface/surface.chiral:207-221`). LE-37 measured ten pairs loading,
  among them a def and an extern of one name, two data types sharing a
  constructor name, and a porttype and a def of one name. A `checker-core` row
  beside `CK28`, owed; this element closes the type namespace only.
- **Deliberately unbuilt:** the newly lowered externs' routines,
  `lowering-and-emit/LE84` (`E392`, `E393`); `Region` and `Row`, `LE85` (`E389`);
  the `tt-word` wildcard, `E345`; `Secret`'s label, `E336`; the reset class,
  `E82`'s table.
- **Revisits the build makes owed** (design residue, unchanged): `E123` and
  `E144`'s catalog and ledger cells state the closed lists (`docs/elements/ledger.md:147-148`);
  `custody-executes/CU1` and `CU2` against this element; `E332`'s SPEC if it
  has not built (`CM1`, `CM2`, its `Pty` and `Secret` region rows; §3 step 1
  spells the re-aim).
- **Stale line citations into this file**, left as they stand: comments citing
  `compile-front.chiral` by line in `lib/prelude/doc.chiral:47`,
  `lib/lowering/upper/closconv-driver.chiral:127`, `prog/e186-capture-fields.prog:21`,
  `:39`, `tools/test/samples/e186_capture_fields.prog:10`,
  `tools/test/profile-target.sh:102`; several already miss their target. A
  `doc-audit` worklist item, not this build's.
- **Prior art.** FD-15 (TAL's type translations, `records/findings.md:152-158`)
  and FD-16 (seven compilers each trade source types for a representation class
  at a named IR, `:161-169`) are the design's. Shape C keeps the nominal type one
  stage past FD-16's cut, to the floor checker. Queries over `records/findings.md`
  for `opaque`, `abstract type`, `existential` and `newtype` match 46 lines, none
  on how a typed IR carries an abstract host-handle type. Owed research,
  unpinned and non-blocking: TAL's abstract types, Sing#'s channel endpoints in
  Bartok's typed IR, GHC's `Addr#`. For the type-name check, FD-205 (`:6026`)
  pins the same-kind case (Idris 2 refuses a second signature, Ada a second
  specification); queries `redeclar`, `already declared` and
  `Multiple declarations` over `records/findings.md` match nothing on two
  declaration forms sharing one type namespace. Owed, unpinned: Haskell's one
  type-constructor namespace across `data`, `newtype` and `type`, OCaml's
  refusal of a repeated type name in one structure, Lean's `opaque` beside
  `inductive`.
- **Follow-on:** `lowering-and-emit/LE84` (`E392`, `E393`), `LE85` (`E389`),
  `LE87` (`E388`), `LE88`; `custody-executes/CU1`, `CU3` to `CU5`.
- **Related:** [[arcs/parts/lowering-and-emit-LE80]], [[arcs/parts/lowering-and-emit-LE85]],
  [[arcs/parts/lowering-and-emit-LE87]], [[banks/capability]], [[banks/erasure]],
  `E123`, `E144`, `E265`, `E332`, `E367`, `E82`, `E388`, `E389`, `E393`.
