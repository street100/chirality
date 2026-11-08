---
row: emitted-speed/X9
arc: emitted-speed
title: the three-set agreement gate: one check reading the `Op` sum, the extern block and `op-bytes` and failing when they disagree, and whether it reads source text the way `tools/ledger-lint` does or the compiler's own structures the way `prog/optimizer-census.prog` does, given that `tools/test/opt-census.sh` is built and unregistered because it takes no phase number
kind: tool
origin: new
req: 5
status: audited
updated: 2026-11-07
---

# emitted-speed/X9: the operation-set agreement gate

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a registered suite phase goes red whenever the `Op` sum, the
  surface externs that reach it and its encoder disagree, constructor for
  constructor, and stays green on today's tree, where they agree.
- **Serves:** requirement 5 of [[arcs/emitted-speed-arc]],
  `docs/arcs/emitted-speed-arc.md:281-287`: "one check over the `Op` sum
  (`lib/prelude/prelude.chiral:36-39`), the extern block (`:59-72`) and
  `op-bytes` (`lib/lowering/x64/mach.chiral:355-391`) that fails when they
  disagree constructor for constructor, registered in
  `tools/test/run-tests.sh` under a phase number so it runs without anyone
  remembering to run it."
- **Goal:** [[goals/emitted-speed]], condition 6,
  `docs/goals/emitted-speed.md:115-143`, whose first half is "the three
  in-tree sets agreeing constructor for constructor" (`:138-139`) and which
  names this row at `:143`.

## 2. What the tree holds

Measured 2026-11-07 on `bin/chirality-bin` sha256 prefix
`17a6769dc042e467f5fc6345`, against the working tree. The probes below are one
run each and their scratch sources sit outside the tree.

- **Bank:** none for the operation set. The arc measured that no bank names
  `op-mulhi`, the `Op` sum or the primitive set
  (`docs/arcs/emitted-speed-arc.md:111-114`), and a grep of `docs/banks/*.md`
  for `op-parse`, `op-bytes`, `` `Op` sum `` and `op-mulhu` returns nothing
  today. The gate half of the row has a home: [[banks/verification]] Shard 3,
  the native suite (`docs/banks/verification.md:137-140`), and Shard 7, the
  run-the-mutant rule (`:260-264`). The operation set refracts into the three
  files below and has no shards elsewhere, so a bank for it is owed to the
  orchestrating session and this run, scoped to one file, builds none.
- **Position sweep:** not applicable. The row designs a gate and a probe that
  print and compare; it designs no primitive that builds, formats, parses,
  frees, indexes or crosses (`docs/banks/attack-position.md:25-26`).

### The four places an operation lives

`docs/benchmarks/OPT-CANDIDATES-2026-09.md:300-303` states the cost of one new
constructor: it edits `op-name`, `op-parse`, `op-bytes` and the clobber table.
The extern that names it at the surface is a fifth edit.

| what exists | where | rung | reached by |
|---|---|---|---|
| the `Op` sum, sixteen nullary constructors | `lib/prelude/prelude.chiral:36-39` | IMPLEMENTED | every consumer below |
| `op-name`, `Op` to its surface string, commented as "the inverse of op-parse"; exhaustive, no wildcard | `lib/prelude/prelude.chiral:41-51` | IMPLEMENTED | the clobber keys at `lib/lowering/mach/emit-core.chiral:160-165`, the listing at `lib/lowering/listing/mach.chiral:66` |
| `op-cmp?`, true for three constructors, wildcard `(_ false)` | `lib/prelude/prelude.chiral:54-55` | IMPLEMENTED | the fused compare-branch path |
| the externs: 35 in the prelude, sixteen of them the `I64` operations, `mulhi` and `mulhu` last | `lib/prelude/prelude.chiral:59-74` | IMPLEMENTED | surface source |
| `op-parse`, a string to `(Maybe Op)` as sixteen nested `str-eq` tests, each pairing a string literal with a constructor by hand | `lib/lowering/tal/erase.chiral:90-108` | IMPLEMENTED | `erase-prim` at `:172`, the one place a prim name becomes an `Op` |
| `op-bytes`, exhaustive over `Op`, no wildcard | `lib/lowering/x64/mach.chiral:355-391` | IMPLEMENTED | the register form at `:1558`, `:1722`; `bini-body`'s fallback arms |
| `bini-body`, exhaustive over `Op` | `lib/lowering/x64/mach.chiral:987-1053` | IMPLEMENTED | the immediate form |
| `fjc-cc`, three compare arms with `<=i` behind a wildcard | `lib/lowering/x64/mach.chiral:1221-1231` | IMPLEMENTED | reached only under `op-cmp?` |
| the clobber table: keys `"bin:"` and `"bini:"` plus `op-name`, `/`, `%`, `mulhi` and `mulhu` listed, and every other key answered by the default `clb-rcx` | `lib/lowering/x64/mach.chiral:1463-1484` | IMPLEMENTED | `mach-clb` (`lib/lowering/mach/mach.chiral:129`), keyed by the strings `emit-core.chiral:160-165` builds |

Constructor names of `Op` appear in three files only: `grep -rln` over `lib`,
`prog` and `tools` for `op-mulhu` or `op-bxor` returns
`lib/prelude/prelude.chiral`, `lib/lowering/tal/erase.chiral` and
`lib/lowering/x64/mach.chiral`.

### What the kernel already enforces

`finish-case` refuses a `case` with no default whose arms miss a constructor
(`lib/typing/kernel.chiral:1520-1523`, `jg-nonexhaustive`).

| probe | what ran | read |
|---|---|---|
| a | `bin/chirality check` on a three-constructor sum cased over two arms; then all three; then a fourth arm naming a non-constructor | exit 1 `load: non-exhaustive case`; `OK`; exit 1 `load: branch names a non-constructor` |
| e | a scratch copy of `lib/` with `(op-rotl)` added to the sum at `prelude.chiral:39` and no arm anywhere, then a program importing `lowering/compile-front`, `lowering/tal/erase` and `lowering/x64/mach` | compile refused, `load: non-exhaustive case` |

So `op-name`, `op-bytes` and `bini-body` agree with the sum by construction.
A constructor missing from any of them does not compile, and an arm for a
constructor the sum lacks does not either.

### What nothing enforces

The surface reaches an `Op` through a string. An extern's name is a prim name,
`erase-prim` hands it to `op-parse` (`erase.chiral:172`), and `op-parse`'s
sixteen literals are a second spelling of `op-name`'s sixteen. No row under
`tools/` names `op-parse` or `op-name` (`grep -rn` over `tools/` and `prog/`
returns neither, outside the word `op-name` in a comment at
`prog/scriba/flook.chiral:241`, a keybinding pair). Three scratch mutants of `lib/`, each compiled into the
probe of probe b:

| probe | the mutant | it compiles | what the probe printed |
|---|---|---|---|
| c | `(extern mulhu …)` deleted from `prelude.chiral:74` | yes | 16 constructors, 15 externs that parse |
| d | `op-parse`'s `"bor"` arm returns `(op-bxor)` (`erase.chiral:105`) | yes | 16 and 16, and `extern bor parse bxor`: `bor` now emits `xor` |
| f | `(op-rotl)` added to the sum with an arm in `op-name`, `op-bytes` and `bini-body`, and none in `op-parse` and no extern | yes | 17 constructors, 16 externs that parse |

Probe f is the defect `E189` closed: a constructor the backend encodes and no
surface name reaches (`records/emitted-speed-arc.md:45-46`). Under it,
`(op-rotl)` also takes the clobber default `clb-rcx` (`mach.chiral:1484`), by
reading, since no key names it.

### The two idioms the row names, read against today's rules

| idiom | where | what holds today |
|---|---|---|
| source text, read by an outside tool | `tools/ledger-lint/ledger-lint.py` | a gate in Python or shell is refused: every gate is chirality, and "No new gate is written in shell" (`records/author-calls.md:546`) |
| source text, read natively through the compiler's reader | `E201`'s census reads each file with `read-all-forms` (`lib/surface/sexp.chiral:286`; `docs/elements/catalog.md:513`), its probe `prog/shape-census.prog` in the tree and its ledger rung `design` (`docs/elements/ledger.md:336`); `lib/evidence/blob-owner.chiral` imports the same reader (`:39`) and reads blobs with `read-all-str` (`:144`) for `E219`'s judge | the reader built; one consumer built (`E219`), one at `design` (`E201`) |
| the compiler's own structures, read by a probe that asserts nothing | `prog/optimizer-census.prog:204-210` calls `compile-front` on a blob from stdin and destructures `fr-ok defs datas prims ports dsk`; its header gives the rule that the instrument never judges its own output (`:24-28`) | built; its verdict half `tools/test/opt-census.sh` is shell and unregistered (`:12-17`) |
| what `compile-front` hands back | `FR` (`lib/lowering/compile-front.chiral:456`): `NData` with each constructor's name and field types (`lib/lowering/lowspec.chiral:69-70`), and `NPrim` with each pure extern's name, parameter types and return type (`:67`), where `NTalTy` tells `nt-i64` from `nt-data "Bool"` (`:30-33`). An extern whose type does not lower is dropped from the list (`compile-front.chiral:464-474`) | IMPLEMENTED |
| the phase number | "RULED 2026-09-06 by the author: native tests and harnesses, and this file is the only authority for a phase number", a gate taking the first number colliding with nothing (`tools/test/run-tests.sh:356-358`; `records/author-calls.md:73`). `opt-census.sh` calls its own "not-a-phase" header stale (`:5-7`) | ruled |
| the native gate form | a native judge built by the promoted binary reads what a shell front end built and compares against constants it holds (`docs/elements/catalog.md:657`; built, `docs/elements/ledger.md:479`; worked example `tools/test/gate-judge.sh:4-7`, a front end that "builds and judges nothing itself"); judges are `.chiral` with crossings from `.port` files (`records/author-calls.md:698`) | built, phase 41 |
| the closure condition | a native judge is built by the promoted binary and "its import closure holds no module that defines what it judges" (`records/author-calls.md:545`); the judge floor imports `prelude/prelude` (`lib/evidence/gate-judge.chiral:28`), which defines `Op`, `op-name` and the externs | ruled |

### Probe b: the structures read works today

A 57-line probe, importing `lowering/lowspec`, `lowering/compile-front`,
`lowering/tal/erase` and `lowering/x64/mach`, read a two-line subject (the
prelude and a `compile-main` returning 0, an 8,077 B blob) through
`compile-front`, printed each `Op` constructor with its field count from
`NData`, and printed each `NPrim` with `op-parse`'s answer, `op-name` of that
answer, the signature, and the length of `op-bytes`. The probe blob was
691,248 B; it compiled in 2,027 ms to an 827,768 B ELF, which ran in 15 ms.

| read | count |
|---|---|
| constructors of `Op`, all with zero fields | 16 |
| externs in the prelude's signature | 35 |
| externs `op-parse` accepts, each with `op-name` returning its own name | 16 |
| of those, signature `i64,i64 -> i64` | 13 |
| of those, signature `i64,i64 -> Bool`: `=i`, `<i`, `<=i`, the three `op-cmp?` names | 3 |

The arc records the sets agreeing since `E189` (`docs/arcs/emitted-speed-arc.md:429-432`),
and probe b agrees.

### What lands on these places next

- `E247` step 2, audited and unbuilt, appends `(op-bits (o BitsOp) (w BitsW))`
  to `Op`, gives `op-name` an arm through `bits-name`, and makes `bits-parse`
  `op-parse`'s final arm, a search over `bits-op-all`, "so both read the one
  function and a spelling lives in one place below the kernel"
  (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:153-177`).
  Its names carry a space and no extern can spell them.
- `docs/decisions/decision-bits-op-names.md:101-107` renames six `I64` externs
  with the `i` suffix, moving the strings in `prelude.chiral` and in
  `erase.chiral` together.
- `emitted-speed/X8` was to add the `I64` rotates under the names `rotli` and
  `rotri` (`docs/decisions/decision-bits-op-names.md` §4). Its design audit is
  BLOCKED on F1, whether `I64` keeps a rotate beside the `Bits` family at all
  (`docs/arcs/parts/emitted-speed-X8.md:443-449`); under either answer it adds
  no nullary constructor, and under yes its externs lower onto `E247`'s
  `op-bits`.

Each edits the string side by hand in two files.

## 3. The delta

Subtracting §2:

1. **Covered, and owed no row.** `Op` against `op-bytes`, `op-name` and
   `bini-body` is held by the kernel's exhaustiveness check (probes a, e). A
   row asserting it would fail only where the compiler already refuses to
   build. One mutant pins it, so a wildcard arm added later to `op-bytes`
   changes that mutant's red set.
2. **The delta.** The extern block against `Op`, through the two hand
   spellings in `op-parse` and `op-name`, is checked by nothing. A missing
   extern, a crossed `op-parse` arm and an unreachable constructor each
   compile (probes c, d, f). The extern's signature against `op-cmp?` is also
   unchecked. This is what the gate reads.
3. **Spent premises.** The row's reason for `opt-census.sh` staying out, the
   phase number, was ruled on 2026-09-06 (`run-tests.sh:356-358`), and its
   bash verdict form is closed to a new gate (`records/author-calls.md:546`).
   Requirement 5's "It fails today on `op-mulhi`" (`emitted-speed-arc.md:286-287`)
   was spent by `E189` (`:429-432`), so the gate's power to fail comes from
   its mutants, three of them measured (probes c, d, f).
4. **Outside this row.** The clobber table is a fourth place keyed by
   `op-name`'s strings with a silent default (`mach.chiral:1463-1484`).
   Requirement 5 names three sets, and §5 question 7 disposes of it.

**Verdict:** a real delta. One gate over the string side of the operation set,
registered.

## 4. The shapes

Every shape is a native judge on `E208`'s floor (`records/author-calls.md:546`,
`:698`). They differ in what the judge reads.

### Shape A: source text through the compiler's reader
- **Form:** the judge opens `lib/prelude/prelude.chiral`,
  `lib/lowering/tal/erase.chiral` and `lib/lowering/x64/mach.chiral` through
  `lib/ports/file.port`, reads each with `read-all-forms`, and extracts the
  `(data Op …)` constructors, the `(extern …)` forms, `op-name`'s arm pairs,
  `op-parse`'s `str-eq` and `some` pairs, and `op-bytes`'s arm heads. `E201`
  is the precedent (`docs/elements/catalog.md:513`).
- **Costs:** no probe build. The judge carries a reader for the shape of
  `op-parse`'s nested chain and `op-name`'s arm list.
- **Forbids:** reading meaning. The judge sees how the source is written, and
  `E247` step 2 rewrites both functions into a search and a call through
  `bits-name` (`E247-…-SPEC.md:157-177`), which a form reader cannot evaluate.
  It also reads an extern's type as text where the loader elaborates it. The
  gate goes red on a correct refactor and needs re-teaching at each one.
  Unwanted.

### Shape B: the compiler's structures, a probe beside a judge
- **Form:** a probe root, built by `$CC` from the `lib/` under test, reads a
  prelude-only subject through `compile-front` and prints one line per `Op`
  constructor with its field count and one line per `NPrim` with `op-parse`'s
  answer, `op-name` of it, `op-cmp?` of it and the signature. It asserts
  nothing (`prog/optimizer-census.prog:24-28`). The judge reads those lines
  and imports nothing from `lowering/`. Probe b is this probe.
- **Costs:** one probe build per leg, 2,027 ms on probe b's run, and the
  probe's closure is most of the compiler's front half.
- **Forbids:** nothing wanted. The judge reads what the compiler computes, so
  `E247`'s rewrite keeps the probe's lines meaningful. It cannot judge an
  `Op` value no name reaches by its own constructor name, since nothing maps a
  value back to that name, so the reach row is a count, and it is exact (§5).

### Shape C: Shape B, and `op-parse` derived from `op-name`
- **Form:** Shape B's gate, plus an `op-all : (List Op)` in the prelude and
  `op-parse` rewritten as a search of `op-all` for the value whose `op-name`
  equals the string, the form `E247` gives `bits-parse` (`E247-…-SPEC.md:172-177`).
  The round trip then holds by construction and the gate's row for it is
  replaced by one checking that `op-all`'s length equals the sum's
  constructor count.
- **Costs:** `erase.chiral` and `prelude.chiral` change inside the compiler's
  blob, so the full build rule and a fixpoint apply
  (`docs/definitions/working-discipline.md:15-24`).
- **Forbids:** a crossed `op-parse` arm. It trades sixteen hand pairs for
  sixteen hand list entries whose completeness only the gate checks, and the
  extern side still needs the gate whole.

A generated table, the shape of a single source many compilers expand into an
enum, an encoder and a name table, is unavailable: the tree has no build-time
generation step, and `E247`'s runtime list (`E247-…-SPEC.md:160-161`) is
Shape C's form. **Prior art is unpinned.** A grep of `records/findings.md` for
`TableGen`, `X-macro` and `.def file` finds only `:262`, an MLIR documentation
pin on another subject. How LLVM's TableGen and GCC's `.def` files keep an
opcode enumeration, its encoder and its intrinsic names agreeing is owed
research (§5 question 10).

The tree does not settle the choice between B and C, so the row is not
`direct`.

## 5. The call

- **Chosen: Shape B.** It reads what the compiler computes, which keeps the
  gate valid across `E247` step 2, the `i`-suffix rename and `X8`, the three
  edits scheduled onto these places (§2). It catches every defect §3 names on
  every suite run (probes c, d, f) and changes no `lib/` line. Shape A judges
  the spelling of two functions `E247` rewrites. Shape C's one gain over B is
  the round trip by construction, which B's row R2 already convicts (probe d),
  and it buys that with a fixpoint and a second hand list.

### The gate

Every expected value is read off the probe's own lines or off the sum's own
declaration, so no golden list of operations appears in the judge.

| row | holds when | today |
|---|---|---|
| R0 | the probe builds from the `lib/` under test, runs over the subject, exits 0, and prints at least one `ctor` line and one `extern` line | probe b |
| R1 | the constructors of `Op` equal in number the externs `op-parse` accepts | 16 and 16 |
| R2 | every extern `op-parse` accepts has `op-name` of the answer equal to its own name | 16 of 16 |
| R3 | every such extern takes two `I64` and returns `Bool` exactly when `op-cmp?` holds of its answer, `I64` otherwise | 13 and 3 |
| R4 | every constructor of `Op` has zero fields; a fielded one fails with a message naming `E247` (a fielded constructor with no extern reddens R1 and R4, measured at the audit, §7) | 16 of 16 |

R1 with R2 is exact. R2 makes the accepted externs map one to one into `Op`,
since two names parsing to one value would give that value two `op-name`s, and
R1 makes the map onto by count. R4 keeps the count honest: it holds only while
every value of `Op` is a constructor, and fails closed on the first fielded
one.

| mutant | edit | pinned red set | measured |
|---|---|---|---|
| MU1 | `(extern mulhu …)` deleted | R1 | probe c |
| MU2 | `op-parse`'s `"bor"` arm returns `(op-bxor)` | R2 | probe d |
| MU3 | `(op-rotl)` with every exhaustive arm, no `op-parse` arm, no extern | R1 | probe f |
| MU4 | `(op-rotl)` in the sum alone | R0, the build refused with `non-exhaustive case` | probe e |
| MU5 | `(extern mulhu (-> I64 I64 Bool))` | R3 | owed to the SPEC |
| MU6 | `op-name`'s `"bxor"` respelled | R2 | owed to the SPEC |
| MU7 | `op-cmp?` loses `op-lei` | R3 | owed to the SPEC |

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Source text or the compiler's structures | RESOLVED: structures, Shape B | §4; every gate is native (`records/author-calls.md:546`), which closes `ledger-lint`'s form; `E247`'s rewrite (`E247-…-SPEC.md:157-177`) breaks a form reader |
| 2 | Which phase number | RESOLVED: the first free at SPEC time | `tools/test/run-tests.sh:356-358`; `records/author-calls.md:73`. The SPEC re-reads the file, since other SPECs claim numbers |
| 3 | Whether `op-bytes` gets a row | RESOLVED: no row; MU4 pins the kernel's refusal | probes a, e; a row that fails only where the build already fails measures nothing (`docs/banks/verification.md:260-264`, the mutant rule) |
| 4 | The judge's closure holds `prelude/prelude`, which defines `Op`, `op-name` and the externs | RESOLVED: accepted, and the judge applies none of them | every judge imports it through the floor (`lib/evidence/gate-judge.chiral:28`) and every gate is native (`:546`), so `:545`'s condition is met by keeping `lowering/tal/erase` and `lowering/x64/mach` out of the judge and reading only the probe's lines |
| 5 | The probe judging itself | RESOLVED: it asserts nothing | `prog/optimizer-census.prog:24-28`; the same split `E201` took (`docs/elements/catalog.md:513`) |
| 6 | `E247` lands a fielded constructor | DEFERRED(`E247`) | R4 fails closed on it, and R1 with it, since `op-bits`'s spelled names reach no extern (§7). If this element lands first, `E247` step 2 extends the probe and judge to `op-bits`: the names `bits-name` gives over `bits-op-all` and `bits-w-all`, each round-tripping through `op-parse`. If `E247` lands first, this element's SPEC carries that half. Either way the second to land owes it; `E247`'s audited SPEC does not know this row, which is a `revisit` trigger for it |
| 7 | The clobber table, a fourth place on `op-name`'s strings with the default `clb-rcx` (`mach.chiral:1463-1484`) | out of this row; a roster row is owed | requirement 5 names three sets (`emitted-speed-arc.md:281-287`). The fitting form is construction, an exhaustive `Op` function in place of the string keys, which moves emitted code and the `Str`-keyed clobber interface (`emit-core.chiral:160-165`). This run edits no arc file, so the orchestrating session opens the row |
| 8 | `prelude.chiral`'s `:41` comment calls `op-name` the inverse of `op-parse` | RESOLVED: R2 is that claim checked | §2 |
| 9 | Dependence on `X4`, `X6`, `X8` | RESOLVED: none on `X4` or `X6`; none on `X8` | `X4` serves requirement 2, a pass graded alone (`emitted-speed-arc.md:261`), and `X6` requirement 4, the residual (`:274`). `X8` is BLOCKED on F1 (`docs/arcs/parts/emitted-speed-X8.md:443-449`) and adds no nullary constructor under either answer; an `I64` rotate lowered onto `op-bits` falls under question 6. The arc lets this row run at any point (`:474`) |
| 10 | Prior art | RESOLVED: pinned at FD-171 (`records/findings.md:5484`, 2026-11-08) | LLVM's `.td` records are the one source, the enum and the name table expand from the same list, a missing encoding fails at the encoder at run time and a rejected decode is skipped with a counter; GCC's `tree.def` and `rtl.def` rows expand into every table, one name table for reader and printer, no byte encoder, an unknown standard name silently ignored. Neither checks a defined-but-never-encoded constructor at build; E284's round trip is the check both lack |
| 11 | A bank for the operation set | owed to the session | §2; the arc's own measurement (`emitted-speed-arc.md:111-114`) |
| 12 | The arc text this design finds spent | owed to the session | the row's title premise (§3 item 3); requirement 5's "fails today on `op-mulhi`" (`emitted-speed-arc.md:286-287`) and its extern-block cite `:59-72`, now `:59-74`; `:474`'s "fails against the tree as it is"; and the goal's "finds exactly one difference today" (`docs/goals/emitted-speed.md:139-140`) |

No question needs the author. `status: draft`.

## 6. The mint packet

- **Elements:** one. The probe's lines are the judge's only input and the
  judge's rows fix what the probe prints, so the two constrain each other.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/emitted-speed-arc.md:16`) and mints the next free number
  tree-wide.
- **Catalog row:**
  `| E<NN> | **The operation sets agree, and a phase checks it.** A probe built from the lib/ under test reads a prelude-only subject through compile-front and prints each Op constructor with its field count and each pure extern with op-parse's answer, op-name of it, op-cmp? of it and its lowered signature, asserting nothing; a native judge on E208's floor, importing nothing from lowering/, holds R0 the probe builds and prints, R1 the constructors equal in number the externs op-parse accepts, R2 each accepted extern round-trips through op-name, R3 each takes two I64 and returns Bool exactly when op-cmp? holds, R4 every constructor is nullary, failing closed at a fielded one; seven mutants each killed on a pinned red set; registered at the first free phase. Op against op-bytes, op-name and bini-body is the kernel's exhaustiveness check, pinned by one mutant | tool | OURS; the probe and verdict split of prog/optimizer-census.prog:24-28; E208's native gate form | internal | requirement 5 of the emitted-speed arc; a missing extern, a crossed op-parse arm and an unreachable constructor each compile today (probes c, d, f of docs/arcs/parts/emitted-speed-X9.md), the last being the defect E189 closed; E247, the i-suffix rename and X8 each edit the string side by hand | SH |`
- **Ledger row:**
  `| E<NN> | op-agree | design | The operation-set agreement gate: a probe under tools/test/samples/e<NN>/, prog/gate-op-agree.chiral, tools/test/op-agree.sh, one run_phase line. Check: on today's tree R0 to R4 hold at 16 constructors, 16 accepted externs, 16 round trips, 13 I64 and 3 Bool returns; MU1 and MU3 redden R1 alone, MU2 and MU6 R2 alone, MU5 and MU7 R3 alone, MU4 R0 with non-exhaustive case on stderr | emitted-speed/X9 | SH |`
  The category `op-agree` is new to the ledger.
- **Size:** five files, about 400 lines, no `lib/` line, so no fixpoint is owed
  (`docs/definitions/working-discipline.md:72`). The probe, about 70 lines
  against probe b's 57 with the `op-cmp?` column added, and a two-line
  subject. `tools/test/op-agree.sh`, about 115 lines, against
  `tools/test/linear-record.sh` at 116 and `tools/test/zero-contract.sh` at
  124. `prog/gate-op-agree.chiral`, about 210 lines, against
  `prog/gate-zero-contract.chiral` at 206 and `prog/gate-linear-record.chiral`
  at 253 (`wc -l`). `tools/test/run-tests.sh`, about 4 lines. The phase costs
  about seven probe builds, base and six compiled mutants, about 14 s at probe
  b's 2,027 ms, plus one judge build.
- **Related:** [[arcs/emitted-speed-arc]] requirement 5;
  [[goals/emitted-speed]] condition 6; `E189`, the defect class; `E247` and
  [[decisions/decision-bits-op-names]], the next edits to these places;
  `emitted-speed/X8`, the next constructors; [[banks/verification]] Shards 3
  and 7.

Every `E#` named here is already minted. `X4`, `X6` and `X8` are roster rows.
The clobber table's row is owed (§5 question 7).

## 7. DESIGN audit, 2026-11-07

Read against the working tree, `master` at `62abf16b` with other lanes'
uncommitted hunks in `lib/`, `prog/` and `tools/test/run-tests.sh`. Probes ran
from scratch copies of `lib/` under
`/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/x9-audit/`,
one build at a time, with `bin/chirality-bin` sha256 prefix
`17a6769dc042e467f5fc6345`, 1,757,560 B.

**Verdict: PASS.** No author-tier FLAG. Nothing cites this file by line, so
the FIXes below edit in place.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | every `file:line` in §1, §2, §4 and §5 opened in the live tree. FIXes: the position sentence is `docs/banks/attack-position.md:25-26`, not `:14-15`; the phase-number ruling is `tools/test/run-tests.sh:356-358` in the working tree, three places; `docs/elements/catalog.md:513` does not say a line scanner misses sub-form predicates, `E201`'s ledger rung is `design` (`docs/elements/ledger.md:336`), and `blob-owner.chiral` reads with `read-all-str` (`:144`), so that row now says so; `docs/elements/ledger.md:479` carries no gate form, which is `docs/elements/catalog.md:657` and `tools/test/gate-judge.sh:4-7`, and "each mutant's whole red set pinned" had no source and is dropped; the grep of `tools/` and `prog/` for `op-name` finds one unrelated comment word (`prog/scriba/flook.chiral:241`); probe b's blob was 691,248 B, not 690,942 B, which is the swapped-`bor` mutant's blob from the designer's run |
| 2 | Phantom feature | no bank holds the operation set; phase 32 (`tools/test/mul-widen.sh`) judges `mulhi` and `mulhu`'s values and no set agreement; `Op` constructor names occur in three `lib/` files only. The delta is real |
| 3 | Shape honesty | three distinct shapes, differing in what the judge reads and whether `lib/` moves. Shape A's forbid holds against `E247` step 2 as specced (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:157-177`) |
| 4 | Decision discipline | question 9 rested on `X8` adding two `I64` constructors; `X8`'s audit is BLOCKED on F1 (`docs/arcs/parts/emitted-speed-X8.md:443-449`) and adds none under either answer. FIX in §2 and question 9. Question 6 FIX: a fielded constructor reddens R1 as well as R4, measured below. Question 4 follows the precedent reading of `:545`'s closure condition that `crypto-primitives/K16` question 5 took (`docs/arcs/parts/crypto-primitives-K16.md:217`): no expected value is computed by calling the module judged. Question 12 FIX: three more spent arc and goal lines named. Questions 10 and 11 stay owed to the session |
| 5 | Mint packet | band `UNASSIGNED` matches `docs/arcs/emitted-speed-arc.md:16`. The catalog row has the 7 fields `E280`'s has and the ledger row 5; `op-agree` is a new category, which the axis allows (`docs/elements/ledger.md:24-26`). `E189`, `E201`, `E208`, `E219` and `E247` are minted. The one-element reason holds |
| 6 | Position sweep | not applicable: the probe reads a fixed subject through the compiler's own front end and the judge reads the probe's lines |

**Probes re-run.** The designer's probe source with an `op-cmp?` column
added built in 1,983 ms to an 827,768 B ELF and printed, the column aside,
byte for byte what probe b printed: 16 constructors, all nullary; 35 externs;
16 accepted, each round-tripping; 13 `I64` returns and 3 `Bool`, the three
being the `op-cmp?` ones. Seven scratch `lib/` copies, one edit each, were
built and their lines read by an awk transcription of R0 to R4 (the SPEC's
judge is unwritten, so this tests the rows' arithmetic, not a judge):

| mutant | red set |
|---|---|
| MU1, `(extern mulhu …)` deleted | R1 (16 against 15) |
| MU2, `"bor"` parses to `(op-bxor)` | R2 |
| MU3, `(op-rotl)` armed everywhere but `op-parse` | R1 (17 against 16) |
| MU4, `(op-rotl)` in the sum alone | R0, `load: non-exhaustive case` |
| MU5, `mulhu` returns `Bool` | R3 |
| MU6, `op-name` spells `bxor` as `bxr` | R2 |
| MU7, `op-cmp?` loses `op-lei` | R3 |
| `(op-bits (w I64))` armed in `op-name`, `op-bytes`, `bini-body` | R1 and R4 |

Every pinned red set in §5 and the ledger row holds.

**The spent premises.** Both hold as spent, and both are session-owed text,
not FLAGs. The title's "unregistered because it takes no phase number" was
ruled away on 2026-09-06 (`tools/test/run-tests.sh:356-358`), and
`opt-census.sh`'s own header calls itself stale (`:5-7`). "It fails today on
`op-mulhi`" was spent by `E189`: `lib/prelude/prelude.chiral:73-74` binds
`mulhi` and `mulhu`, and the probe reads 16 against 16. The requirement's
power to fail moves to the mutants, which [[banks/verification]] Shard 7
requires anyway.

**`E247`'s SPEC.** Its step 2 appends a fielded `op-bits` to `Op` and its
spelled names carry a space, so no extern parses to it; on landing it turns
this phase red at R1 and R4. That is fail-closed, as question 6 intends, and
the extension falls to whichever lands second. `E247`'s audited SPEC does not
know this row, so a `revisit` of it against this element is session-owed once
this mints. It is not author-tier.

**Against the queue and the arc's other designs.** No memopts addendum moves
this row past its claim (`MO13`). `X4` (`E280`) and `X5` name no `Op` edit;
`X5`'s audit counts `op-agree` as a category this row opens. `X8`'s block is
handled above. `X10` and `X11` are blocked on matters outside the operation
set.

**Not verified here.** The 15 ms run time; the phase's total cost at seven
probe builds; `op-cmp?`'s column in the SPEC's probe beyond this scratch copy;
prior art in TableGen and GCC's `.def` files, pinned at FD-171 (2026-11-08).

**Next step.** The session runs `python3 tools/pack/pack.py emitted-speed/X9 --mint`,
then opens the clobber-table row (question 7) and the `E247` revisit.
