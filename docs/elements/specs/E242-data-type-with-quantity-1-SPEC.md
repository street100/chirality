---
element: E242
slug: data-type-with-quantity-1
title: **A data type with a quantity-1 field is registered linear at load, before its fields are judged**
design: arcs/parts/checker-core-CK31.md
status: implemented
updated: 2026-10-10
---

# E242 SPEC: **A data type with a quantity-1 field is registered linear at load, before its fields are judged**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK31.md` made the design decisions and an audit gated
> them before this element minted (`df6af04`, PASS, 14 fixes). An implementation
> run follows THIS file.

## 1. Deliverable

- **After this runs:** every `data` declaration with a field at quantity 1 is
  in `sig-ldatas` before any field of its group is judged. A value of such a
  type bound at ω or at 0 is then refused by the binder rule that already
  refuses a bare porttype. `(data Box () (box (1 c Cap)))` cased twice at ω is
  refused beside the bare `Cap`, and an assertion in phase 45 reads both.
- **Chosen shape:** Shape B (design §5): register on a quantity-1 field alone,
  before the field check, in `lib/module/loader.chiral`. The rule's second
  disjunct, a field of linear type, stays enforced by the existing field rule
  (`loader.chiral:541-542`), which decides it once. The unreached walk
  `linear-ty` and its four carrier sums (`lib/surface/data.chiral:325-384`)
  are retired. `be-peek` (E145) takes `=>` under E159's result rule.
- **Non-goals:**
  - Constructors kept in their module (K55's half): `enforcement/N54`.
  - A `Secret` in a q1 field lowering natively (GAP-31): `key-custody/KC17`.
  - Assertions of the field rule's two existing refusals (`jg-linear-field`,
    `jg-linear-field-decl`) as rules in their own right: `checker-core/CK15`.
    The gate here reads `jg-linear-field-decl` only where registration is what
    makes it fire (P6, P8, P12).
  - Per-instantiation linearity. Registration is by name (design §4, Q2).
  - Any emission change. Registration changes which binders are refused and
    no emitted code (bank [[banks/erasure]] shard A).

## 2. What the code forces

Measured 2026-10-10 at `1097b9f`. Scratch under
`/root/.claude/hermes/cache/scratch/e242-probe/` (this run) and
`/root/.claude/hermes/cache/scratch/ck31/` (the design run). Nothing under
`lib/` or `prog/` was edited in the tree.

**Prior art.** The design's §2 is the survey, and this run adds nothing to
the fork it settled. Linear Haskell (`LINHASKTEX:1714-1725`) and Idris 2
(`IDRISQTT:146-199`) keep linearity per field and let a box bound at ω release
its field at ω. The tree departs from them on purpose (`kernel.chiral:321`,
"linearity is a property of the type"). No `FD` row states the data-linearity
reading. FD-51 pins both sources, but its subject is inlining. Query run here:
a case-insensitive grep of the `ATSBASICS` pin for `viewtype` and `linear`
returns `:555` and `:760`, and neither states ATS's `datavtype` sort rule. **Owed research,
returned:** pin the Rust Reference's `Copy` section and the `derive(Copy)`
bound rule, and an ATS source quoting the `datavtype` sort rule. No step below
depends on either.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/module/loader.chiral:601-608` `load-data-group` | register every member after `grp-add`, before `grp-check` | `grp-add` returns `s2`, and `grp-check s2 decls` follows (`:604-608`). A `let` between them admits the pass | agrees |
| `lib/module/loader.chiral:562-574` `load-data` | the same call after `sig-add-data` (`:571`), "for consistency" (design §6, M1) | reached from two sites only. (a) The indexed porttype, `parse.chiral:704`, always passes `nil` constructors, so it has no field to scan, and `:707` already registers it. (b) `load-items` (`:612-620`), whose callers `load-items` and `load-unit` (`:623`) have **no caller** in `lib/`, `prog/` or `tools/` (grep, 2026-10-10). A call here can never fire, and no mutant can kill it | **constrains**: no call here (settled below, D1) |
| `lib/module/loader.chiral:101-102` `sig-add-linear-data` | the writer exists | it does, and it conses the name onto `ld` | agrees |
| `lib/typing/kernel.chiral:325-330` `is-linear` | reads `sig-ldatas` by name | `(v-tcon dn a)` reads `dn` and ignores `a` (`:329`) | agrees |
| `lib/typing/kernel.chiral:321-324` | comment made true | names "E8's recursive linear-ty" as the loader's hook | constrains: the comment is rewritten in step 2, and that is compiler source |
| `lib/surface/data.chiral:325-384` | deletable, no reader | its 14 names occur nowhere else in `lib/`, `prog/` or `tools/` (design §2), except the `kernel.chiral:323` comment step 2 rewrites. The header names E8 at `:6-7`. `lib/typing/ty-cmp.chiral:1-12` names "linear-kind" but imports `Ty`, not `TyV`, and is outside the compiler closure (0 of the 63 `end-module` keys in `prog/compiler.prog`'s blob) | agrees. The header line is edited with the deletion |
| `prog/prapanca/backend.chiral:57` `be-peek` | `->` to `=>` | one extern line. Its comment at `:52-54` reads "Pure (`->`): it crosses no membrane" | agrees. The comment is restated |
| `tools/test/samples/e145_be_peek_roundtrip.prog:28`, `:30` | both to `=>` | `:28` is the local `be-peek`. `:30` is `launder`, which applies the crossing and has to become `=>` itself | agrees |
| `lib/lowering/tal/erase.chiral:125-129` | comment only | "pure `->` extern" (`:125`). It sits inside the compiler closure (`lowering/tal/erase` is a key of the compiler blob) | constrains: a comment edit here owes a rebuild (working discipline ⚑) |
| `lib/lowering/tal/bytes.chiral:25-34` | not named | says "pure (no ti-sys)", which is still true of the TAL routine | agrees, no edit |
| `lib/capability/lincoll.chiral:8-10`, `:24-25` | comments checked true | they become true with step 2, with no edit | agrees, no edit (no gratuitous rebuild) |
| `tools/test/run-tests.sh:396-399` | one `run_phase` line | the last line is phase 44 (`:399`). 39 and 40 are claimed by the E206 and E207 SPECs, and 45 is free in `docs/`, `.planning/`, `records/` and `tools/` (grep) | agrees: phase **45** |

**What this run measured beyond the design.**

- **Order (step 1 alone).** With `backend.chiral:57` at `=>` and the
  `erase.chiral` comment edited, the compiler blob built by the shipped binary
  is **byte-identical to `bin/chirality-bin`** (1,536,376 B). `prapanca` is
  outside the closure, and a comment does not reach emission. Under the shipped
  binary, all 75 files the design's differential reddened still check OK. The
  two already-failing files keep their messages (`e42_reject_let_cap`, `linear
  binder usage mismatch`; `scriba/help`, `type mismatch`). The e145 sample with
  `:28` and `:30` at `=>` compiles and runs to exit 42. `e137_backend_linear`
  and `manas_parse_findings` compile. So step 1 lands green on today's
  compiler, before registration exists, and the suite never sees the 75-file
  red.
- **Group-only registration (step 2).** The scratch loader with the three
  helpers below and the `let` in `load-data-group`, and nothing in
  `load-data`, gives: `C1` from the shipped binary, 1,536,376 B, differing from
  it at char 3040; `C1 == C2`, a fixpoint at the first pair. Over all 326
  `lib/`+`prog/` sources, checked with `C1` in the step-1 tree: 294 OK. The
  shipped binary on today's tree also gives 294 OK (design `diff.tsv`), and
  **no file changes verdict**. One message moves: `e42_reject_let_cap` now
  reads `let binds a linear value at quantity omega`, the refusal its header
  describes. `scriba/help` stays `type mismatch`. The design predicted the
  `be-peek` refusal there, but that only applies with registration ahead of
  step 1.
- **Probe verdicts under group-only `C1`** equal the design's `C1`/`Cq1` table
  on every probe. P0, P1, P4, P7 and P17 are refused `function parameter of a
  linear type at quantity omega`. P9 is refused `extern mint returns the
  linear Box through a pure `->` arrow`. P8, P12 and P12-reversed are refused
  `linear field declared non-1: b`, and P6 `…: tl`. P11 is refused as before.
  A1, A2, A3 and P13 are OK. e145 (fixed) runs to 42.
- **The retirement (step 4).** With `data.chiral:325-384` deleted on top: `D1`
  built by `C2` is 1,532,280 B, `D1 == D2`, and it differs from `C2` at char
  98 (the size field). P1, P12 and A3 read as before, and e137 runs to 42.
- **The four mutants, built and run** (compilers from a scratch tree, probes
  checked under each). The red sets are wider than the design predicted, and
  the gate pins them:

| mutant | edit (in `lib/module/loader.chiral`, against step 2's text) | measured red | design predicted |
|---|---|---|---|
| M1 | `(let (s3 (grp-register s2 decls))` → `(let (s3 s2)` | P1, P4, P6, P7, P8, P9, P12, P12r, P17 (every refuse row but P0) | every refuse row |
| M2 | `(grp-check s3 decls)` → `(grp-check s2 decls)` (fields judged against the unregistered sig) | P6, P8, P12, P12r | P8, P12 |
| M3 | in `dctors-q1?`, `(case (dfields-q1? fs) (true true) (false (dctors-q1? rest)))` → `(dfields-q1? fs)` (first constructor only) | P6, P17 | P17 |
| M4 | in `dfields-q1?`, `(case (=i q 1) (true true) (false (dfields-q1? rest)))` → `true` (any quantity) | every row: prelude's `List` registers and its `(tl (List A))` at ω is refused, so every fixture fails `linear field declared non-1: tl`, e145 included | A2 |

  **M4 hides P6 by coincidence.** P6's own expected message is `… non-1: tl`,
  which is what every fixture prints under M4. Step 3 renames P6's tail to
  `vtail`, so the row pins its own field and M4 reddens it. Measured at the
  audit: under `D2` the renamed P6 is refused `… non-1: vtail`, it checks OK
  under M1, M2 and M3, and under M4 it prints `… non-1: tl`, which the
  `vtail` needle does not match.

- **The census (audit note).** `census.py` over `lib/`+`prog/` finds **74
  `data` declarations with a q1 field, 41 under `lib/` and 33 under `prog/`,
  over 71 distinct names**. Three names each have a q1-field declaration under
  both `lib/` and `prog/`: `RunR` (`lib/evidence/test-floor.chiral:876`,
  `prog/prapanca/pipeline/runner.chiral:68`), `Child` and `SpawnRes`
  (`lib/runtime/proc.chiral:41`, `:45`; `prog/shilpa/turn.chiral:36`, `:39`).
  One of the 71 is `BadVec`, a reject sample that never loads
  (`prog/samples/e106_reject_nonlinear_field.chiral:11`). That leaves **70
  names that register in some compile**. Three names are declared with a q1
  field in one file and without one in another (`St`, `RunR`, `RLR`).
  Registration is per compile and keyed by name, and one compile declares a
  name once (`r-redeclared`, `loader.chiral:586-588`), so the cross-file counts
  never meet. The census `new` list of 77 is these 71 plus the six
  `lower.chiral` result sums the static pass merged by name with chacha's `St`
  (design §2). The differential measured those six as unchanged.
- **Refusals:** none. The code admits Shape B.

## 3. Change plan (ordered, commit-sized)

**Decisions settled here** (the two audit notes, and two the code raised):

| # | Question | Disposition | Rationale |
|---|---|---|---|
| D1 | Keep the registration call in `load-data` (design §3 item 1, §6 M1 "for consistency") | RESOLVED: **no call in `load-data`** | Neither caller can use it. The porttype path passes `nil` constructors and registers by itself (`parse.chiral:704-707`), and `load-items`/`load-unit` have no caller in `lib/`, `prog/` or `tools/`. A line no input reaches is the "built and unreached" cell (`docs/definitions/bug-classes.md:550-551`), the same defect E8's walk is being retired for. No mutant can kill it, against the run-the-mutant rule (`docs/definitions/testing-floors.md:287`). The audit left this to the SPEC. The design's §3 and §6 still name the site (§5) |
| D2 | The census: 74 declarations against 70 names | RESOLVED: both stand, as different counts | 74 declarations, 71 distinct names, 70 without the reject sample `BadVec` (§2). Records quote "74 declarations (70 names that load)" |
| D3 | Step order under the build rule | RESOLVED: `be-peek` first, then registration, then the gate, then the retirement | Step 1 is measured green on the shipped compiler, and registration without it reddens 75 files and three roots (design §2). The gate's refuse rows are red before step 2, so the gate lands with step 2 or after it. The retirement goes last, so the gate's mutants run against the final loader |
| D4 | P6's field name | RESOLVED: `vtail`, not `tl` | Under M4 every fixture prints `non-1: tl` from prelude `List` (§2). A P6 needle of `tl` would pass under M4 by coincidence |

### Step 1: `be-peek` crosses (E145 under E159)
- **Target:**
  - `prog/prapanca/backend.chiral:57`, `be-peek`: `(-> (1 b Backend) BePeekR)`
    → `(=> (1 b Backend) BePeekR)`. Restate `:52-54`: the peel crosses (`=>`)
    because its result `BePeekR` is linear under E242, and E159 refuses a pure
    extern with a linear result. It still issues no syscall and lowers to
    `nb-be-peek-t`.
  - `tools/test/samples/e145_be_peek_roundtrip.prog:28`, the same change, and
    `:30` `launder` `(-> (1 b Backend) Str)` → `(=> (1 b Backend) Str)`. One
    header line names E242.
  - `lib/lowering/tal/erase.chiral:125-129`: "pure `->` extern" becomes "a `=>`
    extern (E242: its result is linear); it issues no syscall and carries no
    crossing-wraps row".
- **Change:** three declarations and three comments. No emission change.
- **Build rule:** `erase.chiral` is compiler source. Measured: `C1` is
  byte-identical to the promoted `bin/chirality-bin`, a fixpoint at the first
  generation, with nothing to promote. Record the `cmp` with the non-empty
  guard.
- **Green on landing:** the 75 files check OK under the shipped binary, and
  e145 runs to 42 (measured, §2).
- **Size:** S. 3 files, about 8 lines.
- ⚑ **Built 2026-10-10 (`ccb0230`).** As measured: `C1` was byte-identical to
  the promoted binary at 1,536,376 B, so there was nothing to promote. Suite: 636
  passed, 96 roots.

### Step 2: registration before the field check
- **Target:** in `lib/module/loader.chiral`, the lines above `load-data`
  (`:562`) and `load-data-group` (`:601-608`). In `lib/typing/kernel.chiral`,
  the comment at `:321-324`.
- **Change:**
  - Three helpers, as measured:
    `dfields-q1? : (-> (List Field) Bool)`, true at the first field with
    `(=i q 1)`;
    `dctors-q1? : (-> (List Ctor) Bool)`, over every constructor;
    `grp-register : (-> Sig (List DataDecl) Sig)`, which calls
    `sig-add-linear-data s dn` for each member where `dctors-q1?` holds. All
    three names are free in the compiler blob (grep). A three-line comment
    above them states the rule and why the second disjunct is the field rule's
    (`:541-542`).
  - `load-data-group`: `((ld-ok s2) (let (s3 (grp-register s2 decls)) (case
    (grp-check s3 decls) ((bad! m) (ld-err m)) ((ok!) (ld-ok s3)))))`. Every
    member is registered before any member is checked, which P12r needs.
  - No call in `load-data` (D1).
  - `kernel.chiral:321-324`: the loader registers a data type with a q1 field
    (`grp-register`, E242), and `is-linear` reads that registry.
- **Build rule:** compiler source. Measured: `C1` (shipped → new) is
  1,536,376 B and differs at char 3040, and `C1 == C2`. Promote `C2` after the
  suite is green. Stop at `C4` if it does not converge.
- **Green on landing:** 294 of 326 `lib`/`prog` sources check OK, the same
  count as today, and no file changes verdict (§2). Phase 7's roots are among
  them. Run the full suite before promoting.
- **Size:** M. +23 and −3 lines in `loader.chiral` (measured diff), and 4
  comment lines in `kernel.chiral`.
- ⚑ **Built 2026-10-10 (`1783a72`).** `C1` was 1,536,376 B and differed from the
  shipped binary at char 3040. `C1 == C2`, and `C2` was promoted. The candidate
  suite gave 636 passed, 96 roots. The helper comment is four lines, and the
  `kernel.chiral` comment is five.

### Step 3: the gate, phase 45 (E208 native form)
- **Target:**
  - `tools/test/samples/e242/*.chiral`: thirteen fixtures, each importing
    `prelude/prelude` only. They are the design's probes P0, P1, P4, P6 (tail
    `vtail`, D4), P7, P8, P9, P12, P12r and P17, and A1, A2 and A3, from
    `/root/.claude/hermes/cache/scratch/ck31/*.chiral`.
  - `tools/test/linear-record.sh`, the front end.
  - `prog/gate-linear-record.chiral`, the judge, entry
    `gate-linear-record-main`.
  - One line after `tools/test/run-tests.sh:399`:
    `run_phase 45 "a data type with a q1 field is linear (E242)"   linear-record.sh`.
- **Front end** (modelled on `tools/test/user-refusal.sh` and
  `shamir-refresh.sh`). It builds and never judges. No `timeout`, no
  `2>file`, no `sha256sum`.
  - Resolve each fixture, and the e145 sample (row A4c), once with
    `chirality_blob_file "$REPO/lib:$REPO/prog"`, and append
    `(def compile-main (=> I64 I64) (lam (n) 0))` to each fixture, as
    `user-refusal.sh:73` does. A raw compile without it fails `no such def:
    compile-main` (measured on A2). The e145 sample gets no append: it defines
    its own `compile-main` (`e145_be_peek_roundtrip.prog:38`), and appending a
    second one fails `duplicate label … compile-main` (measured at the audit). The fixtures import only `prelude`, and
    the mutants edit only the loader, which belongs to the compiler and not to
    the fixture text. So one set of blobs serves the base and all four
    mutants.
  - Build the e145 and e137 ELFs with `$CC` (`fixture()`,
    `shamir-refresh.sh:62-67`).
  - Build the four mutant compilers: `cp -a lib` to scratch, then one `edit`
    each, refused unless the needle matches once and the file changes. Then
    `chirality_blob_file "$L:$REPO/prog" prog/compiler.prog | $CC > M<n>`
    under `ulimit -s unlimited`, about 1.4 s each (measured). The needles are
    the four in §2's table.
  - Build the judge last, via `judge_build`. Its stdin carries `cc <path>`,
    `fx <row> <blob>` lines, `elf A4r <path>`, `elf A5r <path>`, `mode full`,
    and `mut <label> <compiler> <base-src> <mut-src>` lines.
- **Judge:** a raw entry module. It imports `evidence/gate-judge` and
  `evidence/expect`, and declares no `extern` and no `porttype`. Each compile
  runs as a child, `/bin/sh -c 'exec "$0" <"$1" >/dev/null' <cc> <blob>`,
  through `gj-run-argv` under `(dl-ms 120000)`, as
  `prog/gate-shamir-refresh.chiral:369-380` does. A refuse row is `ex-has` on
  `ob-stderr` with its needle. An admit row reads `ran exit 0`. A4r and A5r run
  the ELF and read exit 42. Each row's constant carries a `pv-meaning` citing
  its probe in the design's §2. The module ends in `gj-tally`.
- **Mutant rows:** for each `mut` line, check that base-src and mut-src differ.
  Then rerun every `fx` row under the mutant compiler and pin the whole red set
  to §4's column. A mutant whose red set differs, larger or smaller, fails its
  row.
- **Size:** L. Front end about 110 lines, judge about 330 (cf.
  `gate-user-refusal.chiral`, 368), fixtures about 90 lines over thirteen
  files, and 1 dispatch line. No compiler source changes, so no rebuild.
  `registration.sh` reads the new script as dispatched (its G1 and G2), and
  G7 and G8 read the judge as reached by a `judge_build` call.
- ⚑ **Built 2026-10-10 (`c514f8a`).** The judge prints 21 rows, not 20. Beside
  §4's 16 base rows and four mutant rows, it carries `M0`, which checks that the
  four mutants are each handed in once (E221's form). A refuse row whose
  fixture compiles observes `compiled`. The front end hands in `cc` for the
  base compiles, and the judge reads a missing mutant compiler as a failed row.
  Under the pre-step-2 binary, measured in scratch, the nine refuse rows other
  than P0 fail and the rest pass. Suite: 657 passed, 96 roots, registration 25
  of 25.

### Step 4: retire E8's walk
- **Target:** `lib/surface/data.chiral:325-384`, deleted: the E8 comment,
  `TyV`, `LFld`, `LDecl`, `LinR`, `seen-has`, `ldecl-fields`, `lin-join`,
  `linear-ty` and `fields-lin`. In the header at `:6-7`, "linear-kind->E8"
  becomes "linear-kind: registered at load by `grp-register` (loader, E242);
  E8's walk retired".
- **Build rule:** compiler source. Measured, built from step 2's compiler:
  `D1` is 1,532,280 B, and `D1 == D2`. Promote after the suite, phase 45
  included, is green.
- **Size:** S. −60 lines, 1 comment line.
- ⚑ **Built 2026-10-10 (`44f972b`).** `C1` was 1,532,280 B and differed from the
  step-2 binary at char 98. `C1 == C2`, and `C2` was promoted. The candidate
  suite gave 657 passed, 96 roots, and phase 45 gave 21 of 21, with its mutants
  built over the final loader. The header edit is two lines.

### Step 5: the records (docs only, no rebuild)
- `docs/elements/catalog.md:102` E8: the walk was retired by E242, and the
  linear-kind decision is now registration on a q1 field plus the field rule.
  `:465` E145: `be-peek : (=> (1 b Backend) BePeekR)`.
- `docs/elements/ledger.md:149` E145: the same signature. E242's row: its
  state.
- `docs/definitions/status-ledger.md:189`: "the registries the loader
  populates" is now true for data. Name phase 45.
- `records/lenses/problems.md` PRB-113: closed, citing phase 45.
- `docs/arcs/checker-core-arc.md`: `CK15`'s cell (`:215`) drops "the
  depth-bounded walk in `lib/surface/data.chiral`". `CK18`'s cell (`:218`)
  notes the boxed mint is refused since E242 (P9), and keeps its own assertion
  row.
- **Size:** S.

## 4. Conformance gate

| row | fixture (design §2 probe) | expect | M1 | M2 | M3 | M4 |
|---|---|---|---|---|---|---|
| P0 | bare `Cap` at ω (control) | refused, `function parameter of a linear type at quantity omega` | · | · | · | red |
| P1 | `Box` with `(1 c Cap)`, at ω, cased twice | the same needle | red | · | · | red |
| P4 | `(Ln Cap)`, `(1 x A)`, at ω | the same needle | red | · | · | red |
| P6 | `(vc (1 hd Cap) (vtail V))`, tail at ω | refused, `linear field declared non-1: vtail` | red | red | red | red |
| P7 | sponge `(sp (1 st I64))` at ω, squeezed twice | `function parameter … omega` | red | · | · | red |
| P8 | `(outer (b Box))`, field at ω | refused, `linear field declared non-1: b` | red | red | · | red |
| P9 | `(extern mint (-> I64 Box))` | refused, `extern mint returns the linear Box through a pure` | red | · | · | red |
| P12 | `A` over `B`, `B` declared later | refused, `linear field declared non-1: b` | red | red | · | red |
| P12r | the same group, `B` first | the same needle | red | red | · | red |
| P17 | q1 field in the second constructor only, at ω | `function parameter … omega` | red | · | red | red |
| A1 | `Box` at 1, cased once | compiles, exit 0 | · | · | · | red |
| A2 | `(p (x I64) (y I64))` at ω, cased twice | compiles, exit 0 | · | · | · | red |
| A3 | `(vc (1 hd Cap) (1 tl V))` drained at 1 | compiles, exit 0 | · | · | · | red |
| A4c | `tools/test/samples/e145_be_peek_roundtrip.prog` | compiles, exit 0 | · | · | · | red |
| A4r | its ELF, built by `$CC` | exit 42 | base only | | | |
| A5r | `tools/test/samples/e137_backend_linear.prog`'s ELF | exit 42 | base only | | | |

A `·` means the row stays green under that mutant. The pinned red set is the
whole column.

- **Baseline:** phase 45, its fixtures and its judge are absent. P1, P4, P6, P7, P8, P9,
  P12, P12r and P17 check OK on the shipped compiler today (measured). That is
  PRB-113, and it is why every refuse row but P0 can fail. The suite baseline
  is `gate-check`'s saved baseline at the commit before step 1. This run did
  not execute `run-tests.sh`.
- **Expected:** phase 45 prints all 16 base rows `ok` and the four mutant rows
  `ok`, each pinned on its column above, and ends `linear-record: <p> passed,
  0 failed`. Every other phase reads as in the baseline, and Phase 7's root
  count is unchanged. Steps 2 and 4 each record a guarded `cmp` at the
  fixpoint.
- **Named phase:** 45, "a data type with a q1 field is linear (E242)",
  `tools/test/linear-record.sh`.
- **Mutants:** M1 to M4. Each is a compiler built from `prog/compiler.prog`
  over a scratch `lib/` with one loader edit, and each is run against every
  fixture.
  - M1 breaks the deliverable: nothing registers.
  - M2 breaks "before its fields are judged".
  - M3 breaks "any constructor".
  - M4 breaks "quantity 1" (any field registers).

  Every column was measured on the probe forms, P6 under its new name
  `vtail` included (§2), with the mutants built over step 2's loader and the
  base rows under `D2`.
- **Done when:** `tools/test/run-tests.sh` shows phase 45 green with all four
  mutants pinned, every other phase matches the baseline, and steps 2 and 4
  each converged at `C1 == C2` under the non-empty guard.

**What the gate does not prove.**
- **The field rule's own refusals as rules.** P6, P8 and P12 read
  `jg-linear-field-decl` only as a consequence of registration. Asserting the
  rule itself is `CK15`'s job.
- **Constructor privacy.** Any module that names a linear record's
  constructor can still forge one (GAP-28, `enforcement/N54`).
- **Machine authority.** The guarantee is type-level only, as Phase 6 says of
  E159 (`tools/test/linear-mint.sh:26-28`).

## 5. Residue and links

- **Deliberately unbuilt:**
  - The registration call in `load-data` (D1). The design's §3 item 1 and §6
    still name it. The audit left it to this SPEC, which settles it out. The
    design carries a `⚑` at both sites pointing here.
  - `load-items` and `load-unit` (`loader.chiral:611-623`): no caller anywhere,
    and outside E242. No roster row owns them yet. They are offered to the
    checker-core arc as a candidate row (built and unreached).
  - The header of `lib/typing/ty-cmp.chiral` names a linear-kind seen-set that
    will no longer exist. The file is outside the compiler closure, so it is
    left alone, for `doc-audit`.
  - Owed research (§2): pin the Rust Reference's `Copy` rule and ATS's
    `datavtype` sort rule. Not blocking.
- **Follow-on:**
  - `crypto-primitives/K4` (E206's SPEC, blocked on PRB-113), `K55`, and
    `K19`'s session state.
  - `key-custody/KC17` (GAP-31).
  - `enforcement/N54` (constructor privacy).
  - `checker-core/CK15` (the field rule asserted).
  - `checker-core/CK18` (the boxed mint, closed here as a consequence).
- **Related:** [[arcs/parts/checker-core-CK31]], [[arcs/checker-core-arc]],
  [[banks/capability]] shard B.3, [[definitions/working-discipline]],
  [[records/lenses/problems]] PRB-113, `E8`, `E145`, `E159`, `E208`.
