---
element: E344
slug: tfn-census
title: "**The TFn census as a gate: `ck-prog` over the program the compiler ships, every compile root, each refused TFn accounted**"
design: arcs/parts/enforcement-N12.md
status: audited
updated: 2026-11-18
---

# E344 SPEC: **The TFn census as a gate: `ck-prog` over the program the compiler ships, every compile root, each refused TFn accounted**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N12.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written against HEAD `a1cc5c80`, promoted binary `bin/chirality-bin` `6b355a06…`
(2,122,104 B, E270 built at `25b0c242`). The measurements in §2 were taken on
that tree with the design's scratch root (Reading 8's form) plus E270's entry
gate and a name control per round, built by the promoted binary and run under
`tools/contain/contain.sh -m 3072` with `ulimit -s unlimited`, one root per
call. The probe is not committed; step 1 is its committed form. The full
473-root population was not re-run here (another session held the machine);
the design's Reading 8 and its audit re-take stand for it, and step 2 re-takes it.

## 1. Deliverable

- **After this runs:** `ck-prog` has its first committed call site. A census
  root, `prog/tfn-census.prog`, follows `ca-round`'s rounds through the
  compiler's own functions (`front-load`, `entry-gate`, `front-round`,
  `back-program-x`, `lower-pool`, `prune-fix`), runs `ck-fn` on every TFn of the
  pairs `prune-fix` leaves under `ck-prog`'s own `CEnv`, runs `ck-prog` itself,
  prints each round's verdict before that round emits, then emits its own pairs
  and compares the bytes with `compile-all`'s output for the same source in the
  same process. Phase 141, a native judge on E208's floor
  (`prog/gate-tfn-census.chiral`), runs the census over every compile root in
  the tree and blocks on any refused TFn or differing subject the residue file
  `tools/test/census/tfn-residue.chiral` does not list with reason and owner, on
  a stale entry and on an unowned one ([[decisions/decision-census-gates]]).
  `prog/optimizer-census.prog` and `tools/test/opt-census.sh` are deleted; their
  `Checked` sum and `re-check` move whole into the census.
- **Chosen shape:** Shape B, the rounds followed and witnessed
  (`docs/arcs/parts/enforcement-N12.md` §5, "Chosen: Shape B"); the gate's form
  is E332's two-root layout (§4 of the design, Q7).
- **Non-goals:** no file under `lib/` changes, so no compiler generation is
  owed. The census does not run `ck-prog` on the shipping compile (`N8`,
  `records/author-calls.md:120`), does not re-check the un-folded TFn (Q10,
  `N7`), does not compare a TFn's signature with its source signature (`N41`),
  and does not judge values (`N23`, `N24`). It does not split fail-fast inside a
  TFn (Q4, PRB-73).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the gate's form, `records/author-calls.md:545-547` | a native judge, the census a second root run per root (Q7) | every judge imports no module defining what it judges; a script is a front end (`tools/test/judge.sh:1-26`, `judge_build` at `:51-58`) | agrees: the census imports `lowering/*` and is built by `$CC` as a program under test; the judge imports no `lowering/` module |
| the entry, `lib/lowering/compile-all.chiral:65-69` | `front-load`, then `ca-round` at `ex = nil` (design Reading 8) | since E270 (`25b0c242`) `compile-all` runs `entry-gate sig0 entry` (`compile-front.chiral:546-556`) between `front-load` (`:519-529`) and `ca-round` (`:69`) | **constrains**: the census calls `front-load`, then `entry-gate` on its `fl-ok`, then the round loop. A refusal at either is the root's `load` |
| the round, `ca-round` `compile-all.chiral:33-64` | `front-round`, `back-program-x` for the arms, `exn-new`, `exn-count` (Reading 8) | `fr-err` stops (`:37`); `br-err` stops (`:41`); `elf-ok` ships (`:52`); `elf-err` re-enters with `exn-new fails ex` while the count grows (`:58-61`), else the round's refusal stands (`:62-64`) | agrees. The census repeats that control, about 25 lines, and reads `fails` from the same `back-program-x` call it makes for the round |
| the shipped TFns, `BR` `lib/lowering/compile-back.chiral:133`; `back-program-x` `:432-450` | the TFns of the pairs `prune-fix` leaves (Q2) | `br-ok` carries `NFn`s only (`:133`); the `(TFn, NFn)` pairs live inside `back-program-x` (`:442-445`) and are not returned | **constrains**: the census calls `lower-pool` (`:259-275`) and `prune-fix` (`:217-223`) itself with the inputs `back-program-x` builds (`:434-437`: `program-lits`, `app-ts (nprims->table nprims) prim-table`, `def-sigs`, `ndatas->ddatas`). It calls `back-program-x` first in each round, for its `br-err` (E265's seam check, `:439-440`, and E283's after it) and its `fails` |
| the refusing roots, design Q13 | their last round is checked, and no witness binds it to `compile-all`'s | the round's own `back-program-x` call is in hand; its `br-ok` names every shipped `NFn` (`n-fn`'s first field, `lib/typing/erased-nf.chiral:53`) | **constrains**: each round line carries `names=same\|differ`, the census's shipped names (`fp-names`, `:171-172`) against `br-ok`'s, compared as sets. Row F2 reads it on every round of every root, emitting or refusing, so on the 36 refusing roots the byte witness does not reach, the census's copy of `back-program-x`'s input construction is bound by name: a copy that ships another set reddens F2, and one that ships the same names with other TFns (a `prims` or `fnsigs` built otherwise) does not, as design Q13 states. Measured `same` on every round below |
| `ck-prog`, `lib/lowering/tal/check.chiral:364-370`; `ck-fn` `:345-349`; `prog-fns` `:351-356` | `ck-prog`'s own `CEnv` (Q1) | `ck-prog` rebuilds the fns field from the program and folds `ck-fns`, which stops at the first refusal (`:357-363`) | agrees. With `ship` the TFn half of each pair `prune-fix` leaves, per TFn: `ck-fn (cenv prims (prog-fns ship) datas lits) t`; whole: `ck-prog (cenv prims nil datas lits) (prog ship)`, `Prog` and `CEnv` at `lib/lowering/tal/ssa.chiral:44`, `:54` |
| the emit, `emit-elf-m` `lib/lowering/compile-emit.chiral:438`; `ElfR` `:163` | the round's verdict printed before its emit (Q14) | an unknown label halts the process: `(halt I64 (str-cat "asm: unknown label " l))` (`lib/lowering/mach/asm-reloc.chiral:88`) | agrees, and orders each round: `back-program-x`, the census's own pool and prune, the tally, the round's lines, then `emit-elf-m (fp-nfns ship) lits "compile-main" ports` |
| the per-TFn verdict, design Q12 | `Checked` and `re-check` move whole (`prog/optimizer-census.prog:76-78`) | `tools/test/diag.sh:250` greps `'(chk-err (msg Str))'` in the file it names; no `lib/` def is named `Checked`, `chk-ok`, `chk-err` or `re-check` (grep 2026-11-18) | agrees: the two keep their names and text; every other top-level name is `tce-` prefixed |
| `diag.sh`'s co-import count, `:281-284`; `tools/test/tal-check.sh:397-400` (G17) | not named | each counts files under `lib/` and `prog/` that import both `typing/kernel` and `lowering/tal/check` directly, and wants zero | **constrains**: the census imports `lowering/tal/check` and never `typing/kernel`. It spells no name `typing/kernel` owns: the round function takes the `FL` that `entry-gate` answers and reads its `Sig` by pattern, so after E331 (step 0) no kernel import is needed |
| site keys, design Q11 | `tfn <owner> <name> <message>`, `subject <root>`; owner through `evidence/blob-owner` | `bo-read`, `bo-owners`, `bo-owner` (`lib/evidence/blob-owner.chiral:142`, `:225`, `:233`); `bo-root-key` is `<root>` (`:52`); `bo-owner` answers `""` for a name nothing defines | agrees. An outlined block `<name>$<k>` takes `<name>`'s owner (after E310 it is `#(case:<k>:<name>)`, step 0); any other invented name prints `<made>`; the judge replaces `<root>` and `<made>` with the root's path |
| a child fed a blob, `lib/evidence/gate-judge.chiral:138-140` | not named | a `gj-run-argv` child inherits the judge's stdin, already read to EOF | **constrains**: each run is `gj-run-argv` over `/bin/sh -c 'ulimit -s unlimited; exec "$0" <"$1"' <census-elf> <blob>`, E332's form |
| the population | E332's (design Reading 7) | E332 §2 (`docs/elements/specs/E332-peel-census-SPEC.md:63`): every `.prog` under `prog/` and `tools/test/samples/`, recursively, defining `compile-main`, resolved over `lib:prog:tools/test:tools/test/census:<dir>:<dir>/mods` | agrees, the same listing |
| the readings, `records/census-readings.md:13-20` | witness-written `CR-` rows | only a witness writes the file; a row id is `CR-<census>-<n>` | **constrains**: `CR-tfn-<n>`, appended by `tfn-census.sh --record` in a new `## TFn (E344)` section at the file's end, after E332's `## Peel (E332)` |
| the reach census, `prog/gate-registration.chiral:842-850`, residue `tools/test/census/gate-reach.chiral:56` | the `gate-reach` entry deleted as stale (Q12) | G9 blocks on a stale entry; G7 and G8 want each judge named by a `judge_build` call; every top-level `prog/*.prog` named on a non-comment line of a run-set script. `rg-seed` (`:853-862`) lists `opt-census.sh` and only refuses a shell entry outside it (`:964`) | **constrains**: the entry leaves in the commit that deletes `opt-census.sh`; the census root and the judge land in one commit with their front end, so G9 never sees an unnamed `prog/tfn-census.prog`. `rg-seed` stays as written |
| the pin cascade over `diag.sh` (design §6, size table) | `doc.sh:593`, `row.sh:661-664`, `face.sh:542-546`, `render-doc.sh:504-507`, `pretty.sh:478-482` | the pins read the five files' HEAD hashes (`diag.sh` `938897ec…`, `doc.sh` `4e20eb0a…`, `row.sh` `737def12…`, `face.sh` `284eb5a5…`, `render-doc.sh` `2c38ccdc…`, checked 2026-11-18); `doc.sh` pins `diag.sh`; `row.sh` and `face.sh` pin both; `render-doc.sh` pins the four; `pretty.sh` all five and is pinned by nothing (`pretty.sh:470-474`). `tal-check.sh:74` cites `diag.sh:267-270` | **constrains**: `diag.sh` is edited at its line count, and each pin is re-taken in the order diag, doc, row and face, render-doc, pretty, all in the commit that edits `diag.sh` |
| the phase number, `tools/test/run-tests.sh:357-363` (the first-free ruling) | the first free at build time (Q6) | `run_phase` lines run to 122 and SPEC claims to 139: E339 136, E340 137, E341 138, E342 139 (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:18`, `:250`). E343's SPEC, being written beside this one, claims 140 (its §1 and §4). No file under `docs/`, `records/`, `.planning/` or `tools/` names 141 (grep 2026-11-18, working tree) | **constrains**: Phase 141, beside E343's 140. Step 0 re-greps, and a SPEC that has since claimed 141 moves this to the next free number |

- **Constraints carried into §3:** `entry-gate` after `front-load`; the census's
  own `lower-pool` and `prune-fix` beside a `back-program-x` call per round, and
  F2 on the name sets; the per-round order ending in the emit; no
  `typing/kernel` name; `Checked` and `re-check` verbatim; the redirect child;
  `CR-tfn` readings; the root and judge in one commit, the retirement in a second;
  `diag.sh` at its line count with the cascade behind it; Phase 141.
- **Refusals:** none. Every target admits Shape B.

### Measured at `a1cc5c80`

| root | rounds | per round: tfns, ok, pool, defs, names, `ck-prog` | subject |
|---|---|---|---|
| `prog/compiler.prog` | 1 | 2,049, 2,049, 2,049, 1,979, same, ok | same, 2,122,104 B (the promoted binary's size) |
| `prog/resolve.prog` | 1 | 119, 119, 122, 127, same, ok | same, 106,872 B |
| `tools/test/samples/e256_lam_names_refused.prog` | 3 | 13/13/21 TFns, every one accepted, names same in each | same, 70,008 B |
| `tools/test/samples/e256_chain_blame.prog` | 2 | 13 then 17, every one accepted, names same in each | both-refuse |

Cost on the compiler root: the census ELF builds in 3 s at 669 MB; the run takes
6.8 s at 1,445 MB peak, about 200 MB over the design's 1,244 MB for the extra
`back-program-x` call per round. CM2 (§4) at this HEAD: `subject differs` at equal
length on `prog/resolve.prog` (106,872 B), `e256_exact_out` (78,200 B) and
`prog/e259-region-buffer.prog` (1,057,144 B), names `same` on every round: the
set comparison is blind to an order change by construction, and the witness
alone convicts it. The design's population reading (473 roots, 129 stopped at
the front, 344 lowered, 91,882 TFns all accepted, `ck-prog ok` on all 344, the
witness `same` on 308 and `both-refuse` on 36) is from `d103262b`; E270 moved
the compiler root from 2,045 TFns to 2,049, and step 2 re-takes every figure.

### Prior art

FD-20 places a target checker apart from its producer (TALTR:54, NECTHESIS:2159);
this census is that checker run over a corpus, outside the closure PRB-70 keeps
it out of. FD-14 records every specified judgment as fail-fast, which is why the
census runs `ck-fn` per TFn beside `ck-prog`'s fold: the tally sees every
refused TFn, `ck-prog` the first. FD-55 §4 has Alive2 run over LLVM's unit
tests, a corpus gate beside the shipping compile, the form taken here. FD-200
records GHC's Core Lint, FLINT's `check` and MLton's `typeCheck` re-typing each
pass behind a flag, and translation validation re-checking each run at two to
four times a pass's cost; the census re-types the whole shipped program at
about eight times a self-compile (6.8 s against 0.8 s), the price of a second
pipeline for the witness. FD-32 pins strict expected failure (lit's XPASS,
pytest's strict xfail) as the precedent for blocking on a stale entry.
Suppression baselines in published linters stay owed to a `research` run, as
E332 records (`docs/elements/specs/E332-peel-census-SPEC.md:140-147`); queries
over `records/findings.md` for `phpstan`, `suppression`, `baseline file` and
`bulk suppress` returned nothing on 2026-11-18. The decision is settled, so the
row would compare and decide nothing.

## 3. Change plan (ordered, commit-sized)

No step edits `lib/`. Both new roots sit outside `prog/compiler.prog`'s closure,
so no generation is owed ([[working-discipline]]); every step checks that
`git diff lib/` is empty and that `chirality_blob_file "lib:prog"
prog/compiler.prog | sha256sum` equals step 0's, after a non-empty check.

### Step 0: base, order, re-reads (no edit)

- Build on the tree as it stands when this step runs, in a worktree of HEAD if
  other lanes hold uncommitted hunks. Record HEAD, the binary's hash and the
  compiler blob's hash.
- Re-read every `file:line` in §2 on that base. Re-grep `run_phase` lines and
  every file under `docs/`, `records/`, `.planning/` and `tools/` for Phase 140
  and 141; take 141 unless a claim has landed on it, then the next free.
- Re-count each needle of §4 on the base, each once: CM1's
  `(i-const dst (tt-i64) v)` in `lowering/upper/optimize.chiral` (`:90` at HEAD),
  CM2's `(let (br (br-ok (fp-nfns pruned) lits sk))` in
  `lowering/compile-back.chiral` (`:445` at HEAD), CM5's `(strip-lams body total)`
  in `lowering/upper/lower.chiral` (`:472` at HEAD). A needle that no longer
  occurs once is re-taken from the base's line before step 2 writes the front end.
- Re-hash `diag.sh`, `doc.sh`, `row.sh`, `face.sh`, `render-doc.sh` and the
  three fixtures against the pins in §2's cascade row; a pin already moved by
  another lane is that lane's, and step 3 re-takes from the base's values.
- Order-conditional lines, each read on the base:
  - **E270, built** (`25b0c242`): `entry-gate` sits in `compile-all` (`:69`)
    and in `compile-front` (`:559-563`); the census calls it as `compile-all` does.
  - **After E338** (socket server half): new lowerings in
    `lib/lowering/tal/sys.chiral`, `crossing-wraps`, `erase`, `sys-linkage`;
    roots that skipped those externs may ship more TFns. Nothing the census
    calls changes its signature; counts are re-taken, never edited.
  - **After E310** (every invented label through `lowering/label`): an outlined
    block is `#(case:<k>:<name>)` and the dispatcher `#(applyn:<n>)`; the
    census reads an outlined name's base through the module's kind test (`lbl-`
    names, E310 SPEC §3 step 1) and keeps the `<name>$<k>` arm only if the base
    still spells it. E310 also edits `opt-census.sh` (E310 SPEC §2, the
    needles row), which step 3 deletes whole; `compile-back.chiral`'s lines
    move (`disp?`), so CM2's needle is re-counted.
  - **After E266:** emit only. Both sides of the witness move together. E266's
    `tail-area-census.prog` is written on `prog/optimizer-census.prog`'s pattern
    (E266 SPEC §3); where this element lands first, that pattern is this
    census's read loop and header.
  - **After E176:** an out-of-range `str-sub` traps. Every `str-sub` and
    `bslice` in the two new roots is guarded in range (E314's discipline).
  - **After E315 b to d:** `filter-erasable` records every erase failure (skip
    lists, which the census does not read). `ca-round`'s `elf-ok` arm runs the
    root-def refusal before `ca-ok` (E315 SPEC §3 step d, `rl-refusals` over
    `rl-root-names src`). The census's `elf-ok` arm makes the same call with the
    arguments the base spells, and a refusal makes the round `refused root`, so
    the root reads `both-refuse` when `compile-all` agrees. `CCOut` and `FR`
    keep their arity (E315 SPEC §3 step c).
  - **After E328:** a declare never defined refuses at load; roots move to
    `load`. Nothing the census calls changes shape.
  - **After E283:** `back-program-x` answers `br-err` for a body read past its
    frame, a second producer beside E265's; the census prints it as `refused
    <k> back`. E283 expects none over its corpus.
  - **After E331:** the census imports the owner of every name it uses:
    `lowering/compile-front`, `lowering/compile-back`, `lowering/compile-all`,
    `lowering/compile-emit`, `lowering/tal/check`, `lowering/tal/ssa`,
    `lowering/lowspec`, `typing/erased-nf`, `evidence/blob-owner`, the preludes
    and ports it names (each read with `bo-owner` over the census's own blob).
    It still imports no `typing/kernel` (§2). `blob-owner` gains `bo-carried`
    additively; re-read `bo-read`, `bo-owners` and `bo-owner`. The judge names
    the ports it uses in place of `ports/ports`. CM2's replacement names
    `reverse`; if `compile-back` no longer sees it, the mutant's edit list adds
    `(import "prelude/list")` after `(import "prelude/string")` as a second pair.
  - **After E332:** its front end's population listing, its judge's readings
    code and its `## Peel (E332)` section are the forms copied; this element's
    section follows it. If E332 has not landed, the readings protocol is G9's
    (`prog/gate-registration.chiral`, the `CR-reach` write) and the section is
    appended after `## Reach`.
  - **After E335 and E337:** roots may move to `load`; the prelude's primitives
    enter through `lib/ports/prim.port`, so `back-program-x`'s `prims` may be
    built differently. Re-read `back-program-x`'s `let`s on the base and copy
    them; F2 reddens a copy that drifts.
  - **After E333:** no `lib/` edit (E333 SPEC §3, "No step edits `lib/`"); its
    mutants edit `optimize.chiral` in scratch only. CM1's needle is re-counted.
  - **E343** (`enforcement/N23`, SPEC being written): the seam in §5.
  - **N15** (`enforcement/N15`, at DESIGN audit): its relation, whole, refuses
    1,333 of the compiler's 2,049 TFns under `def-sigs` at `bd942ba6` (714 and
    1,331 of 2,045 at `956f018a`), measured through `prog/optimizer-census.prog`;
    under `ck-prog`'s `CEnv` it is unmeasured, and all but the 26
    `unknown call` refusals belong to classes the `CEnv` does not decide. Its
    audit orders its build: `i-cast` first, the producer's casts second, the
    relation with or after the casts, and where this element landed first its
    acceptance is Phase 141 green with nothing added to the residue (the DESIGN
    audit's build-order note under `docs/arcs/parts/enforcement-N15.md` §6, Needed and unrostered). So: N15 not begun,
    or only its first two steps: no verdict moves, and step 2 reads as §2.
    N15 whole: step 2's re-take is over its relation, and any `tfn` line it
    prints is N15's defect, which blocks this build and goes to that row; it is
    never entered in the residue, since that would file N15's unbuilt half as
    an exception. N15 after this element: Phase 141 is one of the gates its
    third step holds, and the deletion in step 3 takes the
    `prog/optimizer-census.prog` acceptance it also names, so its acceptance
    reads Phase 141 alone.
  - **After E264, E280, E296, E318, E320 or E321** (each SPEC audited, none in
    the builds ahead): each SPEC extends `prog/optimizer-census.prog` with its
    pass's re-check, and E264 and E320 add or re-pin rows of
    `tools/test/opt-census.sh`. Where one has landed on the base, its edits to
    the old pair are not deleted in step 3: the build stops and this SPEC is
    revisited to carry them into the census and the judge. Where this element
    lands first, each of those SPECs owes a revisit against it (§5).
- **Size:** none.

### Step 1: the census root

- **Target:** `prog/tfn-census.prog`, new, outside the closure. Imports at HEAD:
  `prelude/prelude`, `prelude/string`, `lowering/compile-all` (which brings
  `compile-front`, `compile-back` and `compile-emit`), `lowering/tal/check`,
  `evidence/blob-owner`, `ports/stdio`, `ports/fd`; step 0's E331 line widens
  the list. Every top-level name `tce-` prefixed except `Checked`, `chk-ok`,
  `chk-err` and `re-check`, which are copied verbatim from
  `prog/optimizer-census.prog:76-78`.
- **Change:** a header in `prog/optimizer-census.prog`'s form (what it
  measures; that it asserts nothing and exits 0 unless the emit halts; the
  output grammar; that the judge compares; why it repeats `ca-round`; why it
  never spells a `typing/kernel` name), then:
  1. read the blob off fd 0 (`prog/optimizer-census.prog:58-63`'s loop);
  2. `bo-read` the same text and `bo-owners` once;
  3. `front-load src`, then `entry-gate sig0 "compile-main"` on `fl-ok`. A
     refusal at either prints `load | <msg>` and goes to item 6;
  4. the round loop, `tce-round fl k ex`, from `k = 1`, `ex = nil`, over the
     `FL` that `entry-gate` answered:
     - `front-round sig "compile-main" ex`; on `fr-err m`, `refused <k> front | <m>`, stop;
     - `back-program-x defs ndatas nprims dsk` gives `(pair br fails)`; on
       `br-err m`, `refused <k> back | <m>`, stop;
     - the census's own `lower-pool lits prims fnsigs datas defs nil dsk` and
       `prune-fix (prim-names prims) filtered`, inputs built as `back-program-x`
       builds them on the base; then **one binding** `(let (tce-ship pruned) …)`
       that everything after reads (CM3's needle);
     - per TFn of `tce-ship`, `re-check` under `ck-prog`'s `CEnv`; `ck-prog`
       on the whole; the name sets against `br-ok`'s `fns`;
     - print the round's lines (item 5), then `emit-elf-m (fp-nfns tce-ship)
       lits "compile-main" ports`;
     - `elf-ok b`: the round ships (after E315 d, the root-def refusal first:
       step 0); `elf-err m`: `ex2 = exn-new fails ex`; when `exn-count` grew,
       the next round at `k + 1`, else `refused <k> emit | <m>`, stop;
  5. the lines, in this order:

     ```
     load | <msg>                                         front-load or entry-gate refused
     round <k> tfns=<n> ok=<n> err=<n> pool=<n> defs=<n> names=same|differ ck-prog=ok|err
     tfn <k> <owner> <name> | <ck-fn message>             one per refused TFn of round k
     refused <k> front|back|emit|root | <msg>             the round that ended the root refusing
     subject same bytes=<n> | both-refuse | differs <detail>
     ```

     `pool` is `filtered`'s length and `defs` the round's `NDef` count.
     `<owner>` is the module key, `<root>`, or `<made>` (§2, site keys).
     `<detail>` is `bytes=<a>/<b>`, `census-refused` or `compile-all-refused`;
  6. the witness, on every root, `load` ones included: `compile-all src
     "compile-main"` against the census's own outcome; `same` needs `elf-ok`
     and `ca-ok` with equal bytes. The `subject` line is always the last.
- **Check, by hand, one contained run each:** over `prog/compiler.prog`, one
  `round 1` line with `err=0 names=same ck-prog=ok` and `subject same
  bytes=<the promoted binary's size>`; over `e256_lam_names_refused.prog`,
  rounds 1 to 3 and `subject same`; over `e256_chain_blame.prog`, `refused 2
  emit` and `subject both-refuse` (§2's table, or the base's figures).
- **Size:** M, 220 to 280 lines (the probe is 107 without header, owners, the
  name control's output form or the `load` witness; `prog/optimizer-census.prog`
  is 225).

### Step 2: the judge, the front end, the residue, Phase 141 (one commit with step 1)

- **Targets:** `prog/gate-tfn-census.chiral` (new, entry
  `gate-tfn-census-main`), `tools/test/tfn-census.sh` (new),
  `tools/test/census/tfn-residue.chiral` (new, key `tfn-residue`),
  `tools/test/run-tests.sh` (one `run_phase` line and its comment).
- **The front end** (header in `tools/test/registration.sh:1-30`'s form: suite
  phase 141, what it lists, no `timeout`, every deadline the judge's):
  1. build the census ELF from `prog/tfn-census.prog` with `$CC` over `lib/`
     (`CC="${CHIRALITY_COMPILE:-$REPO/bin/chirality-bin}"`,
     `tools/test/arm-own-type.sh:33-35`);
  2. list the population (§2) and resolve each root once into a scratch blob; a
     root that does not resolve is handed in with an empty blob path;
  3. the mutants of §4: for CM1, CM2 and CM5 a census ELF over a scratch `lib/`
     with the one edit; for CM3 one from a scratch copy of the census source with
     its edit; for CM4 the census-source edit over CM1's scratch `lib/`; for M0
     a census ELF over an unedited scratch `lib/`. Each edit is refused unless
     its needle occurs once and the file changed (E243's front end, `edit`); a
     refused edit hands the base source as the mutant's, which the judge reads red;
  4. `judge_build "$REPO/prog/gate-tfn-census.chiral" gate-tfn-census-main "$S/judge"`,
     then the judge, last, with lines on stdin, always `mode full`:

     ```
     census <elf>                         the census ELF over lib/
     root <path> <blob>                   one per root, <blob> empty if it did not resolve
     subset <path>                        the mutant subset, three lines
     repo <path>   readings <path>        records/census-readings.md
     mode full
     mut <label> <elf> <base-src> <mut-src>
     record yes / date <d> / commit <c>   only under --record
     ```

- **The judge** (header listing every row and mutant, needles assembled so its
  own text trips nothing, `prog/gate-registration.chiral:62-64`'s rule). Imports
  `prelude/*`, `ports/ports` (the ports it names after E331), `runtime/proc`,
  `evidence/expect`, `evidence/gate-judge`, `tfn-residue`; no `lowering/`
  module. It:
  1. runs the census once per root through `gj-run-argv` over the `/bin/sh`
     redirect (§2), deadline 120 s per root (the compiler root measured 6.8 s);
  2. reads each run's lines; the root's last round is the highest `round <k>`;
  3. forms the sites: `tfn <owner> <name> <message>` from the last round's
     `tfn` lines, `<root>` and `<made>` replaced by the root's path, deduplicated
     with the roots that found each; `subject <root>` for a `subject differs`;
  4. accounts the sites with `gj-residue` (`lib/evidence/gate-judge.chiral:349-351`)
     against `tfn-residue-entries`;
  5. prints the summary line `census roots=<n> load=<n> lowered=<n> refused=<n>
     rounds=<r1>/<r2>/<r3+> tfns=<n> ok=<n> err=<n> subject same=<n>
     both-refuse=<n> differs=<n> sites tfn=<n> subject=<n>`, the class table
     by message (class, sites, roots; Q3), and the view: on a failure the tree
     directory, owner module, site, holding only the blocking items, each with
     why it blocks and the fix (the entry line to add, ready to paste, or the
     entry to delete, and the declaring `file:line`, found by reading the
     owner's file for the line opening `(def <name>` with an outlined block's
     base name); on a pass the full tree and each figure's change since the
     last `CR-tfn` row;
  6. under `record yes`, appends `CR-tfn-<n+1>` and sets the previous row
     `RETIRED` with a pointer forward (E332's code, or G9's: step 0);
     `measured:` carries the summary figures, then every site as `<site>=<roots>`;
  7. runs the rows of §4 and ends with `gj-tally`.
- **The residue:** the header (what a site is, the two key forms, the owners
  below, read and cited at write time) and the entries from the first green run
  on the build base, `(the (List GjEntry) nil)` when it finds none, as at
  `d103262b` and on §2's four roots. Owners for an entry a later run needs:

  | site | owner |
  |---|---|
  | `subject`, any detail | `lowering-and-emit/LE33` (one compiler function returning the shipped program; design Residue) |
  | `tfn`, `call: unknown tal function` on a callee the round's prune should have dropped | `lowering-and-emit/LE33` |
  | `tfn`, any other message | the roster row of the pass that emitted the refused instruction (`opt-tfns`' `fold`: `enforcement/N24`; a pool pass after `prune-fix`: its own row, `E264`, `E296`, `E318`, `E321`; `compile-fn`: `enforcement/N6`), read in the arc at write time |

  A class no row covers is homed by the implementer in the owning arc's roster
  before the entry lands (opening a row is clerical, `records/author-calls.md`).
- **`run-tests.sh`:** `run_phase 141 "the TFn census, every shipped TFn checked (E344)" tfn-census.sh`, with a one-line comment naming the 2026-09-06 ruling.
- **Size:** L. Judge 450 to 550 lines (`prog/gate-dep-seat.chiral` 604; E332's
  500 to 600 with one more family); front end 130 to 160; residue 30 to 50.
- **Check:** first the front end's build and mutant-edit legs and the judge
  over the subset alone (step 1's three roots by hand already bound the census
  ELF); then `bash tools/test/tfn-census.sh` once, under `contain.sh` at the
  default 3072 MB cap, as the one heavy job on the machine, reads every row ok.
  Its size: one child at a time (`gj-run-argv` returns when the child ends,
  `lib/evidence/gate-judge.chiral:164-168`), about 1.45 GB peak on the
  compiler root and under 50 MB on a sample root (§2), so the judge plus one
  child stays under the cap; about 330 s for the 473 roots (Reading 8, 327 s,
  plus the extra `back-program-x` per round), six census ELF builds for M0
  and CM1 to CM5 at about 3 s and 670 MB each, and six runs over the three-root
  subset at about 10 s each on the compiler root. A run the cap kills, or one
  past 900 s, stops the step for a re-size and is not re-run with a larger cap. The registration
  witness (`tools/test/registration.sh`) reads green with the new judge and
  root named.

### Step 3: the old pair retired (one commit)

- **Targets and changes:**
  - delete `prog/optimizer-census.prog` and `tools/test/opt-census.sh`;
  - `tools/test/census/gate-reach.chiral:56`, the `opt-census.sh` entry, deleted;
  - `tools/test/diag.sh:250` reads `keep prog/tfn-census.prog '(chk-err (msg Str))'
    "Checked keeps its Str payload"`, and the comments at `:261-279` name
    `prog/tfn-census.prog` where they name the old root and say `ck-prog` has a
    call site in that root, each at its line count, so `diag.sh` keeps its
    length;
  - `tools/test/tal-check.sh`, comments only, each at its line count: `:74`
    reads `diag.sh:267-270` for the co-import count, which sits at `:281-284`
    at HEAD, and is repointed; `:395-396` say `ck-prog` has no call site and
    are repointed at `prog/tfn-census.prog`. No pin reads `tal-check.sh`
    (grep 2026-11-18), and G17's `ok` text is left;
  - the cascade, in order: `doc.sh:593` (`DIAG_SH_SHA`), `row.sh:661` and
    `:663`, `face.sh:542` and `:544`, the `render-doc.sh` `PINS` block
    (`:504-507`), the `pretty.sh` `PINS` block (`:478-482`); each comment above
    a block gains nothing (the dated history in `pretty.sh:464-474` and
    `render-doc.sh:489-503` is left as it reads);
  - comments citing the old root repointed at their line counts:
    `prog/shape-census.prog:8`, `:14`; `tools/test/shape-census.sh:11`;
    `prog/e259-region-buffer.prog:29`; `tools/test/samples/e284/op-probe.prog:20`.
    `tools/test/render-doc.sh:498` and `tools/test/pretty.sh:469` are dated
    history and stay.
- **Left by design:** `lib/lowering/compile-back.chiral:248-249` and
  `lib/lowering/upper/optimize.chiral:26-27` name the old pair inside the
  closure (design, Drift); `prog/gate-registration.chiral`'s `rg-seed` keeps
  its `opt-census.sh` (a seed is a dated list).
- **Check:** Phases 13 to 18, 61 and 79, the registration witness and Phase
  141, each run alone under `contain.sh`; then the suite once, by the one agent
  on the gate. `grep -rn 'optimizer-census\|opt-census' lib prog tools` returns
  only the two closure comments, `rg-seed` and the dated history lines.
- **Size:** M: -225, -307 and -1 lines; about 7 in `diag.sh`; about 15 in the
  cascade; about 5 comments; 3 comment lines in `tal-check.sh`.

### Step 4: the reading and the records

- **Targets:** `records/census-readings.md` (by `bash tools/test/tfn-census.sh
  --record`, never by hand: the `## TFn (E344)` section with its rule paragraph
  and `CR-tfn-1`); `records/enforcement-arc.md` (one EN row appended at the
  end: the design's Readings 7 to 9, this SPEC's base reading, the mutants as
  run); `docs/arcs/enforcement-arc.md` requirement 3 (`:126`), one sentence
  naming the census and its reading, the `:102-103` sentence on the `CEnv`
  plumbing gap corrected to the measurement (design, Drift), and the roster row
  `enforcement/N12` to `built` with the date and the reading;
  `records/lenses/problems.md` PRB-38, PRB-43 and PRB-226 set `FIXED` in place
  with their evidence pointing at Phase 141, PRB-73's `checked:` line taking the
  date and the reading with its state left `OPEN` (Q4); `docs/definitions/status-ledger.md`,
  the instrument on its rung. `docs/banks/verification.md:132-133` and
  `docs/elements/ledger.md:135` (E17) are named for a `doc-audit` and left.
- **Change:** prose, in-place state lines, and one witness-written row.
- **Check:** `ledger-lint` once, by the orchestrator; the compiler blob's hash
  equal to step 0's.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** `ck-prog` has no call site; `tools/test/opt-census.sh` is
  dispatched by no phase and exits 1 on stale pins (PRB-226); Phase 141 absent.
- **Expected:** `tfn-census: 14 passed, 0 failed`, the summary line at the
  base's figures (at `d103262b`: 473 roots, 344 lowered, every TFn accepted,
  `same` 308, `both-refuse` 36, `differs` 0), zero sites, and the full tree
  with no blocking item.
- **Named phase:** Phase 141, `tools/test/tfn-census.sh`.
- **Rows:**

  | row | checks | red when |
  |---|---|---|
  | F1 | every root resolved; every base run exited 0 and ended with its `subject` line; every root past `load` printed a `round` line; `prog/compiler.prog`, the root the census is built from, reads `subject same` with `tfns` above zero on its last round | a root did not resolve, a run timed out, halted or was signalled before `subject`, a lowered root printed no round, or the compiler root's census is empty or its subject not `same` |
  | F2 | every round of every root reads `names=same` | the census's shipped names differ from `back-program-x`'s `br-ok` on any round |
  | A1 | per round, `ck-prog=ok` iff `err=0`, and `err` equals that round's `tfn` line count | a verdict the tally contradicts |
  | G1 | `gj-residue` over every `tfn` and `subject` site | an unlisted site, a stale entry, an entry with no reason or no owner |
  | M0 | a census ELF over an unedited scratch `lib/`, over the subset | its sites or per-root round lines differ from the base run's |
  | CM1 | `fold` types its constant `(tt-str)`: needle `(i-const dst (tt-i64) v)`, replacement `(i-const dst (tt-str) v)`, `lowering/upper/optimize.chiral` | no `tfn` line in `prog/compiler.prog`'s last round, or `ck-prog=ok` there. Trial at `d103262b`: 14 refusals in two classes, then the emit halts |
  | CM2 | `back-program-x` ships its list reversed: needle `(let (br (br-ok (fp-nfns pruned) lits sk))`, replacement `(let (br (br-ok (reverse NFn (fp-nfns pruned)) lits sk))`, `lowering/compile-back.chiral` | a subset root reads other than `subject differs`, or any `tfn` line or `names=differ` appears. Trial at `a1cc5c80`: `differs` at equal length on `prog/resolve.prog`, `e256_exact_out` and `prog/e259-region-buffer.prog`, names same; on `prog/compiler.prog` at `8fcdc2ec`, `differs` at 2,122,104 B each side, names same |
  | CM3 | the census reads the pool: in its scratch source, `(let (tce-ship pruned)` to `(let (tce-ship filtered)` | no `tfn` line on `prog/resolve.prog`, or its round reads `names=same`. Trial at `d103262b`: two `call: unknown tal function` (`list-dedup-adj`, `ms-sort-n`), then the emit halts; pool 122 against 119 shipped at `a1cc5c80` |
  | CM4 | the tally accepts everything: in the scratch source, `((tck-err m) (chk-err m))` to `((tck-err m) (chk-ok t))`, over CM1's `lib/` | A1 reads green on `prog/compiler.prog`. Trial at `d103262b`: zero refusals beside `ck-prog=err` |
  | CM5 | every def skips: needle `(strip-lams body total)`, replacement `(strip-lams body (+ total 1))`, `lowering/upper/lower.chiral`, `opt-census.sh`'s M6 carried | F1's compiler-root clause, read over the mutant's run on `prog/compiler.prog`, holds. Trial at `8fcdc2ec`: rounds 1 and 2 `tfns=0 pool=0 defs=1979`, `ck-prog=ok`, `subject both-refuse`, so F2, A1 and G1 read green on it: the empty census this clause exists for |
  | RM1 | in memory, a synthetic `tfn` site added to the found sites, the residue unchanged | not exactly one `gj-unlisted` |
  | RM2 | the residue plus a phantom entry no run finds | not exactly one `gj-stale` |
  | RM3 | the synthetic site found and listed with its reason emptied | not exactly one `gj-unreasoned` |
  | RM4 | the synthetic site found and listed with its owner emptied | not exactly one `gj-unowned` |

  The subset is `prog/compiler.prog`, `prog/resolve.prog` and
  `tools/test/samples/e256_exact_out.prog` (round two). Mutant rows read the
  round lines whatever the run's exit, since CM1 and CM3 halt in the emit; F1
  reads the base runs alone, and CM5 applies its compiler-root clause to the
  mutant run. Each mutant's source is asserted to differ from the
  base's. RM1 to RM4 run over a synthetic site because the base residue is
  empty; each pins what it must change and prints the rest.
- **Mutants:** CM1 shows a compiler defect at the type grade adds sites and
  reddens G1; CM2 that a census reading another program than the one shipped
  is caught by the witness alone; CM3 that F2 binds, by name, the census's own
  copy of the prune, on a root where the witness cannot speak before the halt;
  CM4 that A1 catches a tally that stops judging; CM5 that a compiler lowering
  nothing, which leaves no site, no `differs` and every root `both-refuse`,
  still reddens F1; RM1 to RM4 the decision's four findings,
  wired through this judge.
- **Done when:** `bash tools/test/tfn-census.sh` prints `tfn-census: 14 passed,
  0 failed` with every mutant convicted on its named change, the suite is green
  with Phase 141 among its phases and Phases 13 to 18 on their re-taken pins,
  `git diff lib/` is empty and the compiler blob's hash equals step 0's.

## 5. Residue and links

- **Deliberately unbuilt:**
  - **The seam with E343** (`enforcement/N23`). Both gates read the shipped
    set; this one fixes its meaning as the TFns of the pairs `prune-fix` leaves
    in the last round `ca-round` runs (design Q2, Q13), which on the base
    differs from round one on nine roots (six ship from round two or three,
    three refuse at round two). N23's design reads "front end, `lower-pool`,
    `prune-fix`" (`docs/arcs/parts/enforcement-N23.md:384`, `:484`) and names
    no round. E343's SPEC, being written beside this one, follows the same
    rounds, the last round of a refusing root included, cites this element's
    design Q13 and Q14 for it, and takes its own witness (its §1, its `W` row), so
    the two gates read one subject; it takes Phase 140 and this one 141.
    Neither gate reads the other's rows (`enforcement-N23.md:534`). Each root
    repeats `ca-round`'s control; E343 reads this census's round control when
    this lands first and imports it only from a `lib/` module (its step 0). One
    round driver both roots call is the compiler function
    `lowering-and-emit/LE33` owes.
  - **The seam with N15** (`enforcement/N15`): step 0's order line. Its
    relation lands with or after its casts and never as residue here; this
    phase is one of the gates its third step holds.
  - **The audited SPECs that extend the old pair:** E264, E280, E296, E318,
    E320 and E321 each edit `prog/optimizer-census.prog` (E318's judge also
    builds it as `opt-census.sh` does), and E264 and E320 add or re-pin
    `opt-census.sh` rows. Where this element lands first, each owes a `revisit`
    against it: its re-check moves into `prog/tfn-census.prog`'s copy of the
    pool and its row into this judge. Where one lands first, step 0 stops this
    build for a revisit of this SPEC.
  - **The census's copy of `ca-round` and of `back-program-x`'s inputs:**
    `lowering-and-emit/LE33`. The witness guards the emitting roots, F2 the
    refusing ones. `E280` (a pass set threaded through `ca-round`,
    `back-program-x` and `lower-pool`) and the pool passes `E264`, `E296`,
    `E318` and `E321` each move the shipped program when they land, and each
    shows here as `subject` sites until the census follows them.
  - **Fail-fast inside one TFn:** PRB-73, open (Q4). The tally sees every
    refused TFn; inside one, `ck-instrs` reports the first refusal.
  - **`ck-prog` on every shipping compile:** `enforcement/N8`
    ([[decisions/decision-floor-check-per-compile]]).
  - **The un-folded comparison:** `enforcement/N7` (Q10).
  - **A TFn's own signature against its source signature:** `enforcement/N41`.
  - **The suite's time:** this phase lowers every root twice per run, about 330
    s plus the mutants, beside E332's 2 min 19 s; a budget row in `enforcement`
    if the suite's time is ever gated (design Residue).
  - **The two closure comments** at `compile-back.chiral:248-249` and
    `optimize.chiral:26-27`: the next build touching each file (design, Drift).
  - **The bounds census:** the new roots' `str-sub` and `bslice` calls are
    sites of the next `tools/bounds-census/census.py` re-take
    (`records/bounds-census.md`, E314), each behind a guard.
  - **Owed research:** suppression baselines in published tools (§2, Prior art).
- **Follow-on:** `lowering-and-emit/LE33`, `enforcement/N8`, `enforcement/N23`
  (`E343`), `enforcement/N41`, `enforcement/N39` (one port fewer); revisits of
  E264, E280, E296, E318, E320 and E321 where this lands first.
- **Related:** [[arcs/parts/enforcement-N12]] · [[decisions/decision-census-gates]] ·
  [[decisions/decision-floor-check-per-compile]] · [[records/census-readings]] ·
  [[records/findings]] FD-14, FD-20, FD-32, FD-55, FD-200 ·
  [[records/enforcement-arc]] EN-24, EN-25, EN-86 · `records/lenses/problems.md`
  PRB-38, PRB-43, PRB-69, PRB-70, PRB-73, PRB-226 · `enforcement/N15` · E17, E208,
  E256, E264, E265, E266, E270, E280, E283, E296, E310, E314, E315, E318, E320,
  E321, E331, E332, E333, E343.

## ⚑ SPEC audit 2026-11-18: PASS, fixes in place

⚑ 2026-11-18, re-taken at `8fcdc2ec` (`lib/` unchanged since `a1cc5c80`), promoted `bin/chirality-bin` `6b355a06…`, each call under `tools/contain/contain.sh -m 3072` with an unlimited stack, the SPEC run's own probe: `prog/compiler.prog` `round 1 tfns=2049 ok=2049 pool=2049 defs=1979 names=same ck-prog=ok`, `subject same bytes=2122104`; `prog/resolve.prog` `119/119`, pool 122, `same 106872`; `e256_exact_out` rounds 1 and 2, `same 78200`; `e256_dispatch_args` and `e258/v_variable_block` rounds 1 and 2, every TFn accepted, names same, `both-refuse`, 35 to 47 MB peak each. CM2's ELF over the compiler: `differs` at 2,122,104 B each side, names same, 1,444 MB peak.
⚑ 2026-11-18, gate soundness: `opt-census.sh`'s M6 (every def skips) was not carried. Measured over the compiler and `prog/resolve.prog` with a census ELF over the M6 `lib/`: `tfns=0` in every round, `ck-prog=ok`, `both-refuse`, so F1, F2, A1 and G1 all read green on a compiler that lowers nothing. F1 gains the compiler-root clause and CM5 carries M6; 13 rows become 14.
⚑ 2026-11-18, F2 binds by name: §2 read that it binds the census's copy of `back-program-x`'s inputs on the refusing roots. A copy shipping the same names with other TFns passes it, which design Q13 states; corrected in §2 and §4's mutant line.
⚑ 2026-11-18, the phase row: E343's SPEC now claims Phase 140 and follows the same rounds; E342's 139 sits at its `:18` and `:250`, not `:231`. 141 is free (grep over `run-tests.sh`, `docs/`, `records/`, `.planning/`, `tools/`). The §5 E343 seam is rewritten to what E343's SPEC now says.
⚑ 2026-11-18, seams added to step 0 and §5: N15's relation and how this phase orders against it; the six audited SPECs (E264, E280, E296, E318, E320, E321) whose plans edit the deleted pair; E266's census modelled on the deleted root.
⚑ 2026-11-18, step 3: `tools/test/tal-check.sh:74` already cites `diag.sh:267-270` for a count at `:281-284`, and `:395-396` say `ck-prog` has no call site; both are repointed at their line counts. §2's `ck-prog` row names `ship` as the TFn halves. Step 2's check carries the full run's size, one child at a time and its stop rule.
⚑ 2026-11-18, absorption: PRB-226's pins and dispatch close by deletion and Phase 141 (step 4); `opt-census.sh`'s M4 is CM1 and M6 is CM5; M3 (the checker's call lookup read from `prims`) would refuse every inter-function call and redden G1 as sites, not trialled; M5 and R3 judge the `def-sigs` class that `ck-prog`'s `CEnv` does not produce (design Readings 2, 6), and go with it.


⚑ *2026-11-22, from `E395`'s SPEC: `e256_exact_out`, this SPEC's round-two root, compiles in round one once `E395` builds; a `revisit` of this SPEC re-chooses the root before whichever of the two builds second.*
