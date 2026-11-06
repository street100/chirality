---
element: E243
slug: lowering-at-concrete-type-index
title: **Lowering at a concrete type index, and the peel's refusal named**
design: arcs/parts/lowering-and-emit-LE34.md
status: audited
updated: 2026-10-10
---

# E243 SPEC: **Lowering at a concrete type index, and the peel's refusal named**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE34.md` made the design decisions, and its
> third audit passed them at `8ce0c41` before this element minted (`c27f7c1`).
> An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** some defs load today and are dropped at the peel. The
  cause is a type constructor applied at a concrete index: a global (`t128`), a
  literal (`16`), a constructor (`(x-tag t)`), an application or a string. Each
  such def now lowers and runs as its generic twin does. A def the peel still
  drops records `sk-peel` with the def, the position and the type. The record
  goes on E187's `dsk`, after the unchanged symptom. Phase 46 runs a def at
  every index form beside the generic one, along with nine defs that must still
  be refused.
- **Chosen shape:** Shape F (design §5, "Chosen"; §4 Shape F). A kind map is
  built once per program from `sig-datas`. Each parameter kind `pk` is read
  through `(eval-term nil pk)`, the kernel's own evaluator
  (`lib/typing/kernel.chiral:681`), which is what `check-tparams` checks against
  (`:1066`). A parameter is an **index** only where that value is `v-primty`,
  `v-tcon`, or a `v-refine` over one of them. Every other parameter is a **type
  argument** and keeps `term->ntalty`'s refusal: a universe, an arrow, a stuck
  neutral, or anything else. The refusal half is the design's "one shape the
  tree settles" (§4): `sk-peel` on E187's channel, and a leaf in `blame-chain`
  that renders `dn` alone, never through `leaf-label`.
- **Non-goals:**
  - A record field naming a data-term index (T6, `data-group: unknown name
    t128`). It fails at load, so this row never sees it. Its home is a
    [[arcs/checker-core-arc]] G2 row beside `CK16` (design §5 row 6).
  - A type alias at a type argument lowering to its target's carrier (B1). It is
    refused (design §5 row 8).
  - An index kind that depends on an earlier parameter (N17, X5b). It is refused
    under F's default (design §4 Shape F, Forbids).
  - LE35's lowering: a type argument applied to a local callback. Only its
    refusal is built here, through `peel-why`'s body arm (design §5 row 5).
  - A typed arm for the `extern does not lower:` prefix. That is
    `lowering-and-emit/LE7` (design §5 row 4).
  - A `Secret` carrier. That is `key-custody/KC17`, GAP-31.
  - A data type dropped by `datas->n` with no record. This is X10's `con:
    unknown data` (§2, §5).

## 2. What the code forces

Measured 2026-10-10 at `c27f7c1`. HEAD's `lib/lowering/compile-front.chiral`
is byte-identical to the one the third audit rebased onto (`738e698`). Scratch:
`/root/.claude/hermes/cache/scratch/e243spec/` (this run), and
`le34f/` and `le34c/` (the design and its audits). Nothing under `lib/`, `prog/`
or `tools/` was edited in the tree.

**Prior art.** The design's §2 is the survey for the lowering half, and this run
adds nothing to it. Every surveyed indexed-type system erases the index before
code: DML (FD-26 §6, DMLPOPL99:1903), ATS (ATSBASICS:523-525), Idris 2's
quantity 0 (IDRISQTT:13), and Java's `|G<T…>| = |G|` (JLS4:2233-2234, FD-16).
FD-64 finds that no surveyed erasure discipline lets erased data reach run-time
code. For the refusal half, a compiler naming the type position at which it
could not lower a def, this run found no `FD` row. Query: the `records/findings.md`
headings, grepped for `diagnos`, `error message`, `blame`, `refusal` and
`position`. The only hits were FD-03, FD-09, FD-14, FD-43 and others with other
subjects. **Owed research, returned and not blocking:** how a published
compiler names the position of a type with no runtime representation in its
refusal, for example GHC's representation-polymorphism check and rustc's
`Sized` error. The design takes the wording from the tree's own channel
(E187), so no step depends on it.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/compile-front.chiral:58-78` `term->ntalty`, `term->ntalty-list` | a kind-map argument threaded through, with `term->ntalty-targs` at the `t-tcon` arm | `le34c/shapeF.diff` applies to HEAD unchanged. Measured at the third audit and again here: `le34f/C1 == le34f/C2` at 1,536,376 B, and `C2` compiling HEAD's blob equals `bin/chirality-bin` (1,532,280 B). The census is 133 of 134 identical, and `e170_port_twin` differs at equal size (53,624 B) and exits 0 | agrees |
| `:211-223` `peel-def`, `:226-233` `peel-globals` | `peel-def` unchanged except for `km`. `peel-globals` keeps each dropped def's reason | `peel-globals` returns `(List NDef)`, and its only caller is `bridge-sig` (`:349`). Grep across `lib/`, `prog/` and `tools/` finds no other reader of `peel-globals` or `bridge-sig`. Its result type can widen to `(Pair (List NDef) (List SkRec))` with one call site to follow | agrees, with the type widened (step 2) |
| `:344-353` `bridge-sig` | append the peel records to `dsk`; the entry arm appends the same reason | `FR`'s `fr-ok` already carries `dsk : (List SkRec)` (`:319-321`). The entry arm is `(fr-err (str-cat "the entry def does not lower: " name))` (`:351`). In Q9 the entry is dropped for its **body** (`(keep I64)`), and the position-naming record is `keep`'s, so "the same reason" has to mean the peel's whole cause clause and not the entry's own record (D2) | constrains (D2) |
| `:254-261` `datas->n` | keeps its one-argument type for `prog/e186-capture-fields.prog:288` | shape F adds `datas->n-k` and keeps `datas->n` as `(datas->n-k (kmap-of ds) ds)`. Phase 26 runs R1 to R4 green under `le34f/C2` (measured, below) | agrees |
| `lib/lowering/skip-diag.chiral:15` `SkReason`; `:25-38` the three accessors; `:92-105` `blame-chain`; `:41-52` `defunc-lines` | one constructor, an arm in each accessor, a leaf, and a widened printer | there is no `_` arm in any accessor, so all three must gain the arm or the module stops compiling. `blame-chain` walks every tag except `"extern"` through `skwhy-name`. An `sk-peel` whose `skwhy-name` is its own def would walk to itself until the fuel of 100 runs out, so the leaf arm is required, not defensive. `diag.chiral:753-755` reads `skwhy-tag` and `skwhy-name` only, and nothing else outside `skip-diag` cases on `SkReason` (grep) | agrees, and the leaf is a requirement |
| `tools/test/defunc-blame.sh:348-349` (phase 27, M4) | not named | M4's needle is `(str-eq (skwhy-tag w) "defunc")` in `skip-diag.chiral`. It matches once today. Widening `defunc-lines` must keep that text exactly once and keep its meaning, or phase 27's M4 goes stale. `e188_slot_break` has no peel-dropped def (`le34/counts.txt`), so M4's pinned `cause=` value is unaffected if the new branch only adds `"peel"` lines | constrains (step 2) |
| `blame-chain`'s `sk-peel` leaf, the leaf-label mutant | the gate carries a mutant that renders the leaf through `leaf-label` (design §6) | no chain can reach an `sk-peel` record. The caller of a peel-dropped def fails at `lib/lowering/upper/lower.chiral:280-281` as an `sk-extern` leaf. `sk-callee` names only a callee missing from the lowered TFns, and a peel-dropped def's callers never lower. So no compiled fixture can redden that mutant, and running it against fixtures alone "passes by looking at nothing" | constrains: the gate kills it with a unit probe (row U1) that calls `format-blame` on a hand-built chain, the form `tools/test/samples/e158_doc.prog:154` uses |
| peel-dropped defs that nothing reaches | the design's predicted W2 line names `useB` only | `lib/capability/secret.chiral:53` `send-revealed (=> (1 pw Secret) …)` drops at the peel in every program that imports `capability/secret` (`le34/counts.txt`: `e170_port_twin` drops it). With every dropped def recorded, W2's cause clause also lists `send-revealed does not lower: parameter 1: Secret …`. Over the 134-root census, `e170_port_twin` is the only root that drops anything, and it compiles. So no root's error text moves, but a fixture that imports `capability/secret` prints the extra cause. The SPEC audit measured a second source: a type-alias def such as `SecT` has codomain `(type 0)`, so it also drops at the peel, and A6, K4 and N9 also list `SecT does not lower: codomain: (type 0) has no runtime carrier` | constrains: the gate's needles are substrings (`ex-has`), and §5 records the noise |
| X10 (third-audit observation) | not named by the design's gate | under F, X10's def peels, but `datas->n` drops `Box`, whose field `(case a ((tb t) t))` has no carrier, and the failure becomes `con: unknown data`. That line names no position. `datas->n` drops a data type with no record, and its generic twin X10g fails the same way at HEAD | constrains: not a gate row. §4 "does not prove" and §5 record it |
| `tools/test/capture-fields.sh:240-241` (phase 26, M4) | "M2 to M5 patch `term->ntalty` text that the threaded `km` argument rewrites, so their needles move" (design §6) | **only M4's needle moves.** With HEAD's `capture-fields.sh` run against shape F's tree under `le34f/C2`, R1 to R4 are ok, and M1, M2, M3 and M5 run and hold their pins. M4 fails `needle matched 0 time(s)`. The `t-tcon` line becomes `((t-tcon dn args) (case (term->ntalty-targs km (kmap-get km dn) args) ((some ts) (some (nt-data dn ts))) (none (none))))`. With M4's needle repointed to that line, M4 runs `bad absent absent absent` as pinned, and the script reads 9 ok, 0 FAIL (measured) | constrains: one needle line in step 1 |
| `tools/test/apply-word.sh` (phase 25), whose M1, M4 and M5 mutate `compile-front.chiral` | not named | all three needles match once under F. With `E185_BASE_CC=bin/chirality-bin` and `CHIRALITY_COMPILE=le34f/C2`, it reads 11 ok, 0 FAIL, and R6's fixture ELF is byte-identical (measured). Without a base it scores `nobase` as it does at HEAD, which is the script's own rule (`:46`) | agrees |
| `tools/test/diag.sh:251` | not named | `keep … '(fr-err (msg Str))'` still holds under F and step 2 | agrees |
| step 2 as a whole (SPEC audit) | not prototyped by this run | the SPEC audit built step 2 over step 1 in scratch (`le34c/audit/`: `lib/`, `r/`, `m/`, `NOTES.md`). `C1 == C2 == C3` at 1,544,568 B, and `C1` first differs from `bin/chirality-bin` at char 98. The 134-root census is 133 identical, and `e170_port_twin` is at equal size (53,624 B) and exits 0. Phase 25 reads 11 ok (base `bin/chirality-bin`), phase 26 reads 9 ok with step 1's M4 needle, and phase 27 reads 11 ok with `E187_BASE_CC` at `21e1b28`'s binary. Phase 27's M4 needle matches once. Every §4 needle matches once in the step-2 text, and so do MP's and ML's needles below | agrees (measured) |
| `tools/test/run-tests.sh:400` | the next free phase | the last line is phase 45. Grep across `docs/`, `records/`, `tools/` and `.planning/` finds no claim on phase 46 | agrees: phase **46** |
| term printing in `compile-front` | `pp-term-doc` | `pp-term-doc : (-> Term Doc)` (`lib/surface/pretty.chiral:398`) and `doc->str : (-> I64 Doc Str)` (`lib/prelude/doc.chiral:189`) are both in the closure already, through `typing/diag` (`diag.chiral:58-59`), which `compile-front` imports (`:23`). An explicit import of each adds no module to the closure | agrees |

**Mutants measured beyond the design.** This run built four mutant compilers
from `prog/compiler.prog` over shape F's `lib/`, each with one edit to
`lowering/compile-front.chiral` (each needle matched once; all four are
1,536,376 B). It ran the gate's 19 fixtures under F and under each mutant.
`x4` is "lowered and exited 4", and `ref` is HEAD's refusal line
(`scratch/e243spec/mut.sh`):

| fixture | F | MA | MD | ME | M1 |
|---|---|---|---|---|---|
| P1 P3 P4 P5 P6 R1 S1 K1 K2 | x4 | **ref** | x4 | x4 | x4 |
| P2 | x4 | x4 | x4 | x4 | x4 |
| Q9 W2 | ref | ref | ref | ref | ref |
| A6 K4 | ref | ref | **x4** | ref | ref |
| N9 | ref | ref | **x4** | **x4** | ref |
| N2 N13 N14 | ref | ref | ref | **x4** | ref |
| X5 | ref | ref | ref | **x4** | **x4** |

Each mutant reddens a set no other mutant covers. MA reddens the nine lowering
rows. MD reddens A6, K4 and N9. ME reddens N2, N9, N13, N14 and X5. M1 reddens
X5 alone, which is the third audit's point: X5 is the one row that separates F
from approach (a) alone.

- **Refusals:** none. The code admits Shape F and the refusal shape. Every
  constraint above is carried into §3.

## 3. Change plan (ordered, commit-sized)

**Decisions settled here:**

| # | Question | Disposition | Rationale |
|---|---|---|---|
| D1 | Which of capture-fields' M2 to M5 move | RESOLVED: **M4 only** | measured (§2). M2, M3 and M5 patch the `t-primty` and `t-pi` arms, which F leaves textually unchanged |
| D2 | What the entry arm appends | RESOLVED: **the peel's whole cause clause**, which is every `sk-peel` record formatted as `defunc-lines` formats them, joined by `join-semi` | in Q9 the entry's own record says only `body: …`. The position the person needs is on `keep`'s record, and the design's predicted Q9 line names `keep`'s (design §4, "The refusal") |
| D3 | Record order in `dsk` | RESOLVED: closconv's records first, as today, then the peel's in `sig-globals` order | `dsk` already reaches `back-program` as the seed (`compile-back.chiral:327-331`), and appending keeps every existing record's place. Gate needles are substrings, so the order is not asserted |
| D4 | How the leaf-label mutant is run | RESOLVED: **unit row U1** | no compiled program can reach the leaf (§2). A mutant aimed only at fixtures would be the unrun mutant that `docs/decisions/decision-scope.md` forbids |
| D5 | Whether every dropped def is recorded, or only those a chain reaches | RESOLVED: **every one, as the design states** | the design says `bridge-sig` appends "those records" (§4, "The refusal"). Filtering to reached defs needs the call graph, which is `lowering-and-emit/LE30`'s. The noise this makes (`send-revealed`) is recorded in §5 |

### Step 1: the classifier (shape F)
- **Target:** `lib/lowering/compile-front.chiral`, exactly as in
  `/root/.claude/hermes/cache/scratch/le34c/shapeF.diff`. New: `kval-index?`,
  `kind-univ?`, `kind-flags`, `kmap-of`, `kmap-get` and `term->ntalty-targs`.
  `km` is threaded as the first argument of `term->ntalty`,
  `term->ntalty-list`, `peel-def`, `peel-globals`, `field-tys->n` and
  `ctors->n`. `datas->n-k` is added, with `datas->n` kept as its one-argument
  wrapper. `prim->n` and `prims->n` take `km`. In `bridge-sig`, `km` is
  `(kmap-of (sig-datas sig))`. The seven new names, and step 2's `peel-why` and
  `sk-peel`, are free in `lib/` and `prog/` (grep).
- **Also, in the same commit:**
  - `tools/test/capture-fields.sh:241`, M4's needle, becomes
    `'((t-tcon dn args) (case (term->ntalty-targs km (kmap-get km dn) args) ((some ts) (some (nt-data dn ts))) (none (none))))'`.
    The replacement `'((t-tcon dn args) (none))'` and the pin `bad absent
    absent absent` are unchanged (measured, §2).
  - The citations that move with the diff are repointed: `compile-front.chiral:58-72`
    at `prog/e186-capture-fields.prog:39` and
    `tools/test/samples/e186_capture_fields.prog:10`, and `:254-261` at
    `prog/e186-capture-fields.prog:21`. These are comments in a probe and a
    sample outside the compiler closure, so they need no rebuild.
- **Build rule** ([[working-discipline]]): compiler source. Measured:
  `C1 == C2` at 1,536,376 B, `C1` first differs from `bin/chirality-bin` at char
  98, and `C2` on HEAD's blob equals `bin/chirality-bin`. Record the guarded
  `cmp`. Stop at `C4` if the tree has moved and it does not converge.
- **Green on landing:** the suite on `C2` before promotion. Phases 25 and 26 are
  measured green under F (apply-word with its base set). Re-run the 134-root
  census (`le34f/census.sh`). Expect 133 identical and `e170_port_twin` at equal
  size, exiting 0.
- **Size:** M. +79 −42 in `compile-front.chiral` (measured diff), 1 line in
  `capture-fields.sh`, 3 comment lines.

### Step 2: the refusal, `sk-peel` on E187's channel
- **Target:** `lib/lowering/skip-diag.chiral` and
  `lib/lowering/compile-front.chiral`.
- **Change, `skip-diag.chiral`:**
  - `SkReason` gains `(sk-peel (name Str) (why Str))`. `skwhy-name` answers
    `name`, `skwhy-tag` answers `"peel"`, and `skwhy-detail` answers `why`.
  - `blame-chain`: a record tagged `"peel"` is a leaf rendered
    `(cons dn nil)`, ahead of the walk arm, and never through `leaf-label`.
    Spell its arm `(true (cons dn nil))`. That text is ML's needle and must
    occur once in `skip-diag.chiral`.
  - `defunc-lines`: an `sk-peel` record renders as `<name> does not lower:
    <why>`. Keep `(str-eq (skwhy-tag w) "defunc")` verbatim and once, as phase
    27's M4 needle (§2): add the `"peel"` test as the `false` branch of that
    one, spelled `(false (case (str-eq (skwhy-tag w) "peel")`. That text is
    MP's needle and must occur once. `format-causes` and `join-semi` are unchanged. Restate the E187 comment
    above `skwhy-detail` to say that two tags print in the cause clause.
- **Change, `compile-front.chiral`:**
  - `peel-why : (-> km em sp Str Term Term Str)`. It runs only where `peel-def`
    answered `none`, and tries positions in `peel-def`'s own order:
    1. the codomain: `codomain: <why-ty>`;
    2. under the stated branch (`sp-get` hit), the body; otherwise kept domain
       *k*, counted from 1: `parameter <k>: <why-ty>`;
    3. the body: `body: <pp of the first subterm term->ncore refuses>`. This arm
       is the one LE35's application meets (U1 in the design's probes reads
       `go`).

    `why-ty` names the failing leaf. At a `t-tcon` it walks the arguments with
    the kind flags and names `type argument <j> of <dn>: <pp>`. Otherwise it
    gives `<pp> has no runtime carrier`. `<pp>` is `(doc->str <w> (pp-term-doc
    t))` with a width wide enough that the probes print on one line. **Do not
    reuse step 1's text `(term->ntalty-targs km (kmap-get km dn) args)` inside
    `peel-why`.** It is gate needle MA and capture-fields' M4, each asserted to
    match once. Read the flags with `kmap-get` in a helper of its own. The same
    applies to `(def kind-univ? …)`, needle ME and M1.
  - `peel-globals` returns `(Pair (List NDef) (List SkRec))`. On `none` it
    conses `(mk-skrec nm (sk-peel nm (peel-why km em sp nm ty body)))`.
    `peel-def`'s type and its success path are unchanged.
  - `bridge-sig`: `fr-ok`'s `dsk` becomes `(lapp-skip dsk peel-recs)` (D3). The
    entry arm becomes `(str-cat "the entry def does not lower: " (str-cat name
    (format-causes peel-recs)))` (D2). `format-causes` already supplies the
    leading ` | `. Add `(import "lowering/skip-diag")` explicitly. It is already
    in the closure.
- **Build rule:** compiler source. The compiler's own blob peels 1,553 of 1,553
  globals (design §2), so none of the new code runs on itself, and emission is
  untouched. Expect `C1 == C2` (`working-discipline.md:35-41`). The SPEC audit
  measured it on a step-2 prototype: `C1 == C2 == C3` at 1,544,568 B, and `C1`
  first differs from `bin/chirality-bin` at char 98 (§2). Guard every `cmp`,
  stop at `C4`, and report sizes and the first differing char.
- **Green on landing:** the suite on `C2` before promotion, with phases 25, 26
  and 27 named. Re-run the census, which should match step 1's: no root that
  drops a def at the peel fails to compile, so no error text moves. Check each
  gate needle of §4 for a count of 1 in the step-2 text before building the
  gate.
- **Size:** M. The audit's prototype adds 12 lines to `skip-diag.chiral` and
  91 to `compile-front.chiral`, removing 7. Most of the 91 are the body arm's
  walk, which descends as `term->ncore` does to find the first refused subterm.
  It is still one commit.

### Step 3: the gate, phase 46 (E208 native form)
- **Target:**
  - `tools/test/samples/e243/*.prog`: nineteen fixtures, each a complete
    program with its own `compile-main`, copied from the design's probes. From
    `le34c/probes/`: `p1_global`, `p2_generic`, `p3_lit`, `p4_ctor`,
    `p5_ctor_closed`, `p6_ret`, `r1_appidx`, `s1_twoidx`, `k1_idxalias`,
    `k2_mixed_ok`, `q9_kepttype`, `w2_porttype_targ`, `audit_a6`,
    `k4_mixed_alias`, `n2_kindann`, `n9_kindann2`, `n13_betakind` and
    `n14_letkind` (byte-identical to `le34e-audit/`'s, checked). From
    `le34f/probes/`: `x5_depcase`. One header line each cites its probe id in
    the design's §2 or §4.
  - `tools/test/samples/e243/u1_peel_leaf.prog`: a probe importing
    `prelude/prelude`, `ports/stdio` and `lowering/skip-diag`, with
    `compile-main` at `(=> I64 I64)` because `put` is effectful. It prints
    `(format-blame "compile-main" (cons (mk-skrec "compile-main" (sk-callee
    "need")) (cons (mk-skrec "need" (sk-peel "need" "parameter 1: x")) nil)))`
    and exits 0. The audit measured exactly that stdout over step 2's `lib/`.
    Over HEAD's `lib/`, the probe fails to load (`unknown name sk-peel`).
  - `tools/test/peel-index.sh`: the front end. `prog/gate-peel-index.chiral`:
    the judge, entry `gate-peel-index-main`.
  - After `tools/test/run-tests.sh:400`, add `run_phase 46 "a def at a concrete
    type index lowers, or the peel names why (E243)"   peel-index.sh`.
- **Front end** (modelled on `tools/test/linear-record.sh`): it builds and never
  judges, with no `timeout`, no `2>file` and no `sha256sum`. It resolves each
  fixture once with `chirality_blob_file "$REPO/lib:$REPO/prog"` and appends
  nothing. Every fixture defines its own `compile-main`, and the fixtures and
  the mutants share one set of blobs, since the mutants edit only compiler
  source. It builds U1's ELF under `$CC` and hands the path in. It builds the
  six mutant compilers below, each over `cp -a lib` with one `edit`. An edit is
  refused unless its needle matches once and the file changes. Each compiler is
  `chirality_blob_file "$L:$REPO/prog" prog/compiler.prog | $CC > M<n>` under
  `ulimit -s unlimited`. For ML only, it also builds U1's ELF over the mutant
  `lib/`, since U1 links `skip-diag` itself. Last, it builds the judge through
  `judge_build`. Stdin carries `cc`, `tmp <dir>`, `fx <row> <blob>`, `u1 <elf>`,
  `mode full`, and `mut <label> <compiler> <base-src> <mut-src> [<u1-elf>]`.
- **Judge:** a raw entry module importing `evidence/gate-judge` and
  `evidence/expect`, with no `extern` and no `porttype`. A row compiles and runs
  as one child under `gj-run-argv` and `(dl-ms 120000)`: `/bin/sh -c '"$0"
  <"$1" >"$2" && chmod +x "$2" && exec "$2"' <cc> <blob> <tmp>/<row>`. A lower
  row reads `ran exit 4`. A refusal row holds two `ex-has` on `ob-stderr`, one
  for the symptom needle and one for the cause needle in §4's table. U1 reads
  stdout equal to `skip chain for compile-main: compile-main <- need`. Each
  row's constant carries a `pv-meaning` citing its probe. The module ends in
  `gj-tally`, with `M0` checking that each mutant is handed in exactly once
  (E221's and E242's form).
- **Mutant rows:** for each `mut` line, check that the base source and the
  mutant source differ, rerun every row under the mutant, and pin the whole red
  set to §4's column. A red set larger or smaller than the pin fails the row.
- **Size:** L. Front end about 130 lines and judge about 350 (cf.
  `gate-linear-record.chiral`, 253, with twice the rows). Nineteen fixtures of 4
  to 6 lines, U1 about 6 lines, and 1 dispatch line. This step changes no
  compiler source, so it needs no rebuild. `registration.sh` G1, G2, G7 and G8
  read the new script and judge.

### Step 4: the records (docs only, no rebuild)
- `docs/elements/catalog.md:674` and `docs/elements/ledger.md:496`: the E243
  state, with phase 46 named.
- `docs/arcs/lowering-and-emit-arc.md:310`: LE34's state.
- `records/lenses/gaps.md` GAP-29: closed, citing phase 46. Its `measured` line
  keeps T6 as owed to the checker-core G2 row.
- `docs/definitions/status-ledger.md`: E243's rung.
- The LE35 roster row (`lowering-and-emit-arc.md:311`): its "refused with the
  application named" is met by `peel-why`'s body arm (design §5 row 5).
- **Size:** S.

## 4. Conformance gate

The cause needles come from the design's §4 ("The refusal"). The SPEC audit
measured them on its step-2 prototype (§2), and each cell below is a substring
of what that prototype prints. For example, Q9 prints `the entry def does not
lower: compile-main | compile-main does not lower: body: I64; keep does not
lower: parameter 1: (type 0) has no runtime carrier`. Step 3 pins what step 2
prints, as long as the position and the type match the cells below.

| row | fixture | expect (symptom; cause) | MA | MD | ME | M1 | MP | ML |
|---|---|---|---|---|---|---|---|---|
| P1 | `(=> (Tag t128) I64)` | exit 4 | red | · | · | · | · | · |
| P3 | `(=> (Vec 16) I64)` | exit 4 | red | · | · | · | · | · |
| P4 | `(Tag (x-tag t))` under `(0 t TagLen)` | exit 4 | red | · | · | · | · | · |
| P5 | `(Tag (x-tag t128))` | exit 4 | red | · | · | · | · | · |
| P6 | `(=> I64 (Tag t128))` | exit 4 | red | · | · | · | · | · |
| R1 | `(Vec (+ n 1))` | exit 4 | red | · | · | · | · | · |
| S1 | `(Tag k (x-tag t128))`, two indices | exit 4 | red | · | · | · | · | · |
| K1 | `(Tag T128)`, an index alias | exit 4 | red | · | · | · | · | · |
| K2 | `(Buf I64 16)`, mixed | exit 4 | red | · | · | · | · | · |
| P2 | generic control | exit 4 | · | · | · | · | · | · |
| Q9 | `(=> (type 0) I64)` | `the entry def does not lower: compile-main`; `keep does not lower: parameter 1: (type 0)` | · | · | · | · | red | · |
| W2 | `(Box Secret)` | `call target not lowered: useB`; `useB does not lower: parameter 1: type argument 1 of Box: Secret` | · | · | · | · | red | · |
| A6 | `(Box SecT)` | the same symptom; `… type argument 1 of Box: SecT` | · | red | · | · | red | · |
| K4 | `(Buf SecT 16)` | the same symptom; `… type argument 1 of Buf: SecT` | · | red | · | · | red | · |
| N2 | kind `(the (type 1) (type 0))` | W2's symptom and cause | · | · | red | · | red | · |
| N9 | N2's kind, `SecT` | A6's symptom and cause | · | red | red | · | red | · |
| N13 | β-redex kind | W2's | · | · | red | · | red | · |
| N14 | `let` kind | W2's | · | · | red | · | red | · |
| X5 | kind `case`s on an earlier index | `call target not lowered: useD`; `useD does not lower: parameter 1: type argument 2 of D: Secret` | · | · | red | red | red | · |
| U1 | `format-blame` over an `sk-peel` leaf | stdout `skip chain for compile-main: compile-main <- need` | · | · | · | · | · | red |

A `·` means the row stays green under that mutant, and each column pins the
whole red set. The MA, MD, ME and M1 columns of the nineteen fixtures are
**measured** on lowering against refusal (§2). Under step 2, a row that lowers
under a mutant also loses its cause needle, so its cell reads red either way.
The SPEC audit measured all six columns over its step-2 prototype, judging each
row as phase 46 will (exit 4, or both needles in stderr). The red sets match
every column whole, and the base reddens nothing. MP reddens the nine refusal
rows. ML reddens no fixture and reddens U1, whose stdout becomes `… compile-main
<- need: extern does not lower: need`.

- **Mutants**, each built over the post-step-2 `lib/` with one edit:
  - **MA**, the classifier reverted: `(term->ntalty-targs km (kmap-get km dn)
    args)` → `(term->ntalty-list km args)`. This breaks "an index peels to the
    word".
  - **MD**, shape D's reading: in `term->ntalty-targs`, `((cons a r) (let (h
    (case f (true (term->ntalty km a))` → the same with `f` replaced by a
    spelling test, `false` for `t-global`, `t-ann`, `t-lit-i`, `t-lit-s`,
    `t-con`, `t-app` and `t-var`, and `true` otherwise (the exact text is in
    `scratch/e243spec/mut.sh`). This breaks "under every spelling of the
    argument".
  - **ME**, shape E's reading: `(def kind-univ? (lam (k) (not (kval-index?
    (eval-term nil k)))))` → `(def kind-univ? (lam (k) (case k ((t-type n)
    true) ((t-pi q s d c) true) (_ false))))`. This breaks "the kind as
    `check-tparams` evaluates it".
  - **M1**, the kind normalized but the default flipped: the same needle →
    `(case (eval-term nil k) ((v-type n) true) ((v-pi q s d c) true) (_
    false))`. This breaks "anything the evaluator leaves stuck is a type
    argument". X5 alone separates it (third audit).
  - **MP**, the printer drops `sk-peel`: in `skip-diag.chiral`, `(false (case
    (str-eq (skwhy-tag w) "peel")` → `(false (case false`, so the `"peel"`
    branch of `defunc-lines` answers `(defunc-lines r)`. This breaks "the refusal names why".
  - **ML**, the leaf through `leaf-label`: in `skip-diag.chiral`, `(true (cons
    dn nil))` → `(true (cons (leaf-label dn (skwhy-name w)) nil))`. This breaks E187's rule that the
    symptom stays byte-identical (`compile-all.chiral:36-41`).
- **Baseline:** phase 46, its fixtures and its judge are absent. At HEAD, P1,
  P3 to P6, R1, S1, K1 and K2 are refused (design §2), so all nine lowering
  rows can fail. Every refusal row's symptom holds at HEAD and its cause needle
  is absent, so the refusal rows can fail too. The suite baseline is
  `gate-check`'s saved baseline at the commit before step 1. This run did not
  execute `run-tests.sh`.
- **Expected:** phase 46 prints its 20 rows `ok`, `M0` `ok`, and the six mutant
  rows `ok`, each pinned on its column, ending `peel-index: <p> passed, 0
  failed`. Phases 25, 26 and 27 read as in the baseline, phase 26 with M4's
  needle moved by step 1. Every other phase reads as in the baseline, and Phase
  7's root count is unchanged.
- **Named phase:** 46, `tools/test/peel-index.sh`.
- **Done when:** `tools/test/run-tests.sh` shows phase 46 green with all six
  mutants pinned and every other phase matching the baseline, and steps 1 and 2
  each converged under the non-empty guard.

**What the gate does not prove.**
- **X10:** a data type whose field is typed by a `case` on its index. Under F
  the def peels, `datas->n` drops the type with no record, and the failure moves
  from `call target not lowered: useB` to `con: unknown data`, which names no
  position. Nothing lowers that should not, and X10g fails the same way at HEAD
  (design §4, third-audit note). No row asserts it.
- **Noise in the cause clause:** every def the peel dropped is listed, reached
  or not (D5). Needles are substrings, so `send-revealed`'s record in W2's line,
  and `SecT`'s in A6's, K4's and N9's, are neither asserted nor refused.
- **N17 and X5b:** a dependent index kind is refused. No row asserts it, because
  the design gives it up on purpose (§1, non-goals).
- **Runtime layout:** an index has none (Shard A). The gate reads exit codes,
  not `TalSig`s. The equal-shape claim against the generic twin rests on the
  census (`e170_port_twin`'s two defs) and on `tt-word` being the generic
  spelling (design §4, "What a concrete index lowers to").

## 5. Residue and links

- **Deliberately unbuilt:**
  - T6, a record field at a data-term index: a [[arcs/checker-core-arc]] G2 row
    beside `CK16`. That row is **owed**, and the parent session opens it
    (design §5 row 6).
  - A data type dropped by `datas->n` with no record, X10's `con: unknown data`.
    The arc's requirement 8 covers a def that loads, and this is a data type
    whose constructors no longer lower. It is **owed** a roster row under
    [[arcs/lowering-and-emit-arc]] requirement 8, opened by the parent session.
    `sk-peel` is the channel it would use.
  - Cause-clause noise from dropped defs that nothing reaches: `send-revealed`
    under `capability/secret`, and every type-alias def such as `SecT`, whose
    codomain is `(type 0)`. That is `lowering-and-emit/LE30`'s reachability
    prune. Once LE30 lands, the clause can be filtered to reached defs.
  - Dependent index kinds (N17, X5b): evaluating the kind under the earlier
    arguments, as `check-tparams` does. No consumer writes one, and no row
    exists. F's default stays safe if it is added later.
  - The `extern does not lower:` prefix as a typed arm: `lowering-and-emit/LE7`.
  - Owed research (§2): how a published compiler names the type position in a
    "no runtime representation" refusal. Not blocking.
- **Follow-on:** `E212`'s strict sites (`crypto-primitives/K27`, P1);
  `crypto-primitives/K36`'s two indices on `E214` (S1); `crypto-primitives/K19`
  row 9's `x-seal` (P4, P5); a concrete round count under
  `records/author-calls.md:671` (a); `lowering-and-emit/LE35`, whose refusal
  this element builds; `key-custody/KC17` (GAP-31).
- **Related:** [[arcs/parts/lowering-and-emit-LE34]],
  [[arcs/lowering-and-emit-arc]], [[banks/erasure]] shards A, F and G,
  [[decisions/decision-erased-word-level]], [[definitions/working-discipline]],
  [[records/lenses/gaps]] GAP-29 and GAP-31, `E185`, `E186`, `E187`, `E208`,
  `E242`.
