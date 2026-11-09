---
element: E294
slug: constructor-resolved-through-own-data
title: **A constructor is resolved through its own data type**
design: arcs/parts/lowering-and-emit-LE40.md
status: audited
updated: 2026-11-08
---

# E294 SPEC: **A constructor is resolved through its own data type**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE40.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read at `HEAD` `96750ede` in the working tree, compiler sha256 `05e5a73390ca…`, the
compiler the design and its audit measured. Every cited `lib/`, `prog/` and `tools/test/`
line was opened in this run. Probes ran through `bin/chirality` under its automatic
1024 MB containment, each under 2 s: the design's nine (`b0`, `t1` to `t4`, `w0` to `w2`
and PRB-187's `spok`) re-read at the design's exits (42, 1, 139, 16, 42, 42, 1, 42, 42), and
three new ones kept at this session's scratchpad `spec/`: `w3`, `w0` beside a program type
`(data Dz () (sp-err (m I64)) (sp-ok (a I64) (b (type 0))))`, exits 42; `spokw`, `spok`
with its scrutinee passed through `idw`, exits 42; `spokw2`, `spokw` with `runtime/proc`
imported before `ports/ports`, refused at load with
`sp-err checked against a different data type`, which PRB-187 records for the swapped order. A scratch probe over `front-load`
(`spec/dl.prog`, built by the promoted binary in 1.3 s) listed loaded against lowered
types: `w3` loads 29 and lowers 26, `datas->n-k` dropping `Dz`, `PtyAcqR` and `PtyReadR`;
`spok` lowers both `SockPairR` and `SpawnRes`. No census, suite or compiler build ran.

**Order.** This element builds before `E83`, which its SPEC provides for
(`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:92`, the order row: "If
`LE40` lands first and carries the scrutinee's type on `tt-case`, step 0's re-take of that
line stops the build"). When this element lands, `E83`'s step 0 meets `tt-case` carrying
`(dn Str)` and stops for the revisit design question 4 hands it: its `(dn (Maybe Str))` and
the flag `expr-case` passes through `outline` (`E83` SPEC `:95`) give way to this field;
MV17 (`:414`) is restated, since `dname-of` no longer exists to restore; V16 (`:366`)
reads 42 where it read 3; whether a case at a uniquely recovered type frees is that
revisit's call, because `(dn Str)` does not say whether the type was the scrutinee's own
or recovered; and its `:95` row (the `tt-case` counts and its `lower.chiral` lines) and its
`erase.chiral` citations at `:92` (`erase.chiral:59-67`, `:79-83`) are re-taken against this
element's text.

The lowering elements that share files, every one of them unbuilt at `HEAD`
(`docs/elements/ledger.md:516-520`, `:533`), go serially with this one, one build at a
time, and whichever lands second re-takes the other's lines by text:

| sibling | shared text | the order and the re-take |
|---|---|---|
| `E263` (audited) | `TalTerm`'s line `ssa.chiral:41`, which holds both `t-ret` and `tt-case`; `build-outline`'s `tt-case` line `lower.chiral:381`, where `E263` writes `(cons exty nil)`; the adjacent arms `erase.chiral:258`/`:259`, `eval.chiral:227`/`:228`, `optimize.chiral:165`/`:166` and `:226`/`:227`; `check.chiral`'s `ck-term`; the five `tfn` literals of `tools/test/tal-check.sh` that hold a `tt-case` | either order. Second to land re-takes the shared lines; neither changes the other's meaning, since `E263` widens `t-ret` and `i-call` and this element adds a field to `tt-case` |
| `E265` (audited) | `erase.chiral:69-83`, the classifier `E265` replaces, and the case and `i-con` arms it rewrites (its SPEC steps at `:163-185`) | either order, `E265`'s design read before this one. Landed after this element, `E265` reads a case's class through `class-of env dn` on the case's own `dn` where its SPEC reads the first branch (`boxed-of` keeps its name at its `:168`; this element deletes `boxed-of`), its collector's transparent test reads the same `dn` (`:174`), and its `i-con` arm reads the tag inside `dn`. Landed first, this element's step 1 meets `class-of` and reads the class at `dn` in its place of `is-enum`. `E265`'s armless case keeps `boxed false` (its `:112`), which this SPEC keeps too (§2) |
| `E264` (audited) | its pass builds `tt-case` (a split on each `FLAT` parameter, its SPEC `:189`, `:196`, `:202`) and patterns it | after `E263`, `E265`, `E266` and `E280` by its own order (`:26`); landed after this element, each `tt-case` it builds carries the `FLAT` parameter's own `tt-data` name as `dn` |
| `E266` (audited) | `prog/e259-region-buffer.prog`, at `:62` (`emit-fn`), against this element's `:144-150` | either order; disjoint lines |
| `E267` (audited) | `lower.chiral`'s `emit-call` and `mk-calls` (`:259-267`, `:332-339`), `compile-back.chiral`'s `nprim->ts` (`:144-146`) | either order; disjoint lines |
| `E280` (audited; ledger `design` at `:533`, and `lib/lowering/passes.chiral` absent at `HEAD`) | `lower-pool`, `lower-defs`, `probe-arms`, `probe-disps` and `back-program-x` take a pass set first (`E280` SPEC `:142-144`), and `back-program` keeps its signature there (`:78`); three of them, `lower-pool`, `lower-defs` and `back-program-x`, are among the four step 2 here re-signs; `compile-all.chiral:39` (`E280` SPEC `:77`); `prog/optimizer-census.prog`, `E280` at `:133-141` and this element at `:210-214`; `prog/e259-region-buffer.prog:150` (`E280` SPEC `:78`) | either order, one build at a time. Second to land writes both parameters, the pass set first and `drops` after `datas` |
| `E284` (built, ledger `:537`) | its probe patterns `fr-ok` at `tools/test/samples/e284/op-probe.prog:102`; its three mutant needles lie in `op-parse` (`erase.chiral:90-108`) | step 2 adds the sixth binder at `:102`; no needle text of `op-parse` is rewritten, and its lines move up by the deletions above it |

## 1. Deliverable

- **After this runs:** `tt-case` carries the scrutinee's data name, erase reads every case
  tag, every case's boxedness and every constructor tag inside that named type and answers
  `xf-err` for a constructor absent from it, `ctor-tag`, `dname-of` and `boxed-of` no longer
  exist, and the lowering recovers a word-typed scrutinee's type only when exactly one
  loaded declaration fits every arm at its binder count, skipping the def with a reason
  naming the constructor and the fitting types otherwise. PRB-188's repros `t1`, `t2`, `t3`
  exit 42 (today 1, 139, 16) and `w1` is refused at compile (today exit 1).
- **Chosen shape:** Shape A, the type carried to erase and the recovery unique or refused
  (`docs/arcs/parts/lowering-and-emit-LE40.md` §5, questions 1 to 3, 6 and 7).
- **Non-goals:**
  - A load-time refusal of shared constructor names (Shape B), refused at question 1.
  - Type arguments carried through lowering (Shape D).
  - `closconv`'s arm typing and `specialize-singleton`'s projector match, both name reads
    over Core: `lowering-and-emit/LE42` (`docs/arcs/lowering-and-emit-arc.md:676`).
  - The hand-TAL builders' literal tags: `lowering-and-emit/LE41` (`:675`), PRB-190.
  - `tal/eval`'s dispatch by name (`lib/lowering/tal/eval.chiral:228-232`), an evaluator
    with no importer; it carries the field and keeps its name match.
  - `fold`'s known-constructor match (`optimize.chiral:100`, `:126-131`), sound by its
    register (design question 6).

## 2. What the code forces

### Prior art

`records/findings.md` FD-15 (`:152`) frames each translation carrying its type down. FD-16
(`:161`) pinned two compilers' case forms on 2026-09-08, and both resolve a constructor
inside its type before the lowering this element repairs: GHC Core's case carries a type,
`GHCCORE:269` "`| Case  (Expr b) b Type [Alt b]`", and its alternative holds the
constructor object, `GHCCORE:296` "`= DataAlt DataCon`"; OCaml's Lambda switch carries tags
already resolved, `OCAMLLAMBDA:359` "`sw_consts: (int * lambda) list;`" and `:361`
"`sw_blocks: (int * lambda) list;`". This element's `(dn Str)` is the name-keyed form of
GHC's `DataCon`, unique per program by the loader's refusal (design §2, probe d0). How
OCaml's surface picks a constructor two types share (type-directed disambiguation) and how
Haskell qualifies one by module stay unpinned and owed to `research`, as the design states
(§2 prior art); no step leans on either.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `TalTerm`, `lib/lowering/tal/ssa.chiral:41` | `tt-case` gains `(dn Str)` last | three fields today on one line with `t-ret` | agrees |
| `tt-case` sites | ten patterns and six constructions under `lib/`, one pattern in `prog/optimizer-census.prog`, five constructions in `tools/test/tal-check.sh` (design §3 item 4) | patterns `compile-back.chiral:165`, `:314`, `eff-lower.chiral:87`, `optimize.chiral:126`, `:166`, `:193`, `:227`, `eval.chiral:228`, `erase.chiral:259`, `check.chiral:304`; constructions `optimize.chiral:130`, `:131`, `:193`, `:227`, `lower.chiral:381`, `:407`; `optimizer-census.prog:109`; `tal-check.sh:211`, `:214`, `:260`, `:272`, `:278` (grep over `lib/`, `prog/`, `tools/`) | agrees |
| `build-outline`, `lower.chiral:372-382` | sets `dn` from the `tt-data` it holds | `(data-dn sty)` already read at `:374` | agrees |
| `tail-case`, `lower.chiral:397-408` | sets `dn` from the `tt-data dn` match | `dn` bound at `:401` | agrees |
| erase's case, `erase.chiral:256-263` | boxedness by `is-enum env dn` | `boxed-of` answers `false` for a case with no branch (`:80`), and an armless `tt-case` reaches erase: `tail-branches` answers `nil` for `nil` arms (`:412`) with the default kept. `emit-code` loads the tag of a boxed scrutinee by `lsb` and reads an immediate by `lsc` ahead of the branches (`lib/lowering/mach/emit-core.chiral:520`), so reading `is-enum` there would turn an armless case on a boxed type from `lsc` to `lsb` and move its bytes; `E265`'s R6 builds such a case (its SPEC `:327`) | constrains: a case with no branch keeps `boxed false`, its `dn` still resolved (an absent `dn` answers `xf-err`); with one branch or more, boxedness is `dn`'s constructor list not all nullary. No tag is read on the armless path, so no name is read either |
| erase's lookups, `erase.chiral:46-83` | `find-ddata` and `dctor-index` serve; three helpers deleted | `find-ddata` (`:46-48`), `dctor-index` (`:51-54`), `all-nullary` (`:69-71`) serve; `ctor-tag` (`:56-61`), `dname-of` (`:63-67`), `boxed-of` (`:77-83`) are called only inside this file (grep of `lib/`, `prog/`, `tools/`); `is-enum` (`:73-75`) loses both callers | constrains: `is-enum` is deleted with them, since `all-nullary` on the list `find-ddata` returned answers it with one walk; `E265` deletes `is-enum` too (its SPEC `:169`) |
| `case-sty`'s result, `lower.chiral:183-191` | a refusal naming the constructor and the types | `case-sty` returns a `TalTy`, and its two callers skip any non-`tt-data` answer with one fixed text, `case on non-data` (`:359`, `:408`) | constrains: `case-sty` answers a new two-arm sum `CaseTy`, `(cty-ok (ty TalTy))` or `(cty-skip (why Str))`; `expr-case` and `tail-case` turn `cty-skip` into `er-skip` and `tr-skip`. The names are free (grep of `lib/`, `prog/`, `tools/test/`) |
| the drop list reaching `case-sty` | "the drop list reaches `case-sty` beside `ce-datas`", about 10 lines in `compile-front` and `compile-back` (design §3 item 3, §6 size) | the front's result `FR` carries the lowered list alone (`compile-front.chiral:456-458`, built at `:489`); `CEnv` has four fields (`ssa.chiral:53`) and is built at `compile-back.chiral:266` inside `lower-pool` and at `:438` inside `back-program-x`; `lower-pool` and `lower-defs` take the data list as a parameter (`:259-260`, `:277-278`), reached from `back-program` (`:341-345`) and `back-program-x` (`:426-432`) | constrains, at about 25 sites the design's size did not count: `FR` gains `(drops (List (Pair Str (List (Pair Str I64)))))` after `datas`, each dropped type's name and its constructors' names and field counts; `CEnv` gains the same field last; `lower-pool`, `lower-defs`, `back-program` and `back-program-x` take `drops` after their data list. Readers of `FR`: `compile-all.chiral:38-39`, `prog/e185-apply-word.prog:120`, `prog/e188-apply-spine.prog:62`, `prog/optimizer-census.prog:210-211`, `prog/e259-region-buffer.prog:144-150`, `tools/test/samples/e284/op-probe.prog:102`. Builders and patterns of `CEnv`: `lower.chiral:192-195`, `check.chiral:51-53`, `:356-357`, `compile-back.chiral:266`, `:438`, `optimizer-census.prog:211`, `e259-region-buffer.prog:148-149`, `tal-check.sh:187`. `probe-disps` takes a built `CEnv` (`:399`) and keeps its signature. A plain pair list needs no new type in `lowspec.chiral` or `ssa.chiral` |
| the recovery's texts | a skip naming the first arm's constructor and the fitting types | today's two texts, `case on unknown data` (`:402`) and `case on non-data` (`:408`), are read by no gate (grep of `tools/test/`, `prog/`) | constrains: the sum of fitting types decides: one lowered and no dropped answers the type; none lowered and one dropped skips `case on unknown data`; none at all skips `case on non-data`, today's text for an unrecovered case; two or more skip `case: the arms fit more than one type: <cn> is declared by <T>, <T>…`, lowered types in `ce-datas` order and then dropped types in drop-list order, `<cn>` the first arm's constructor. `w1` reads `… sp-err is declared by Sh, SockPairR` and `w3` `… sp-err is declared by SockPairR, Dz` |
| `w2`, the design's control | exits 42 (design §2 probes) | `Sh` in `w2` declares `sp-ok` at 2 fields and `sp-err` at 1, as `SockPairR` does, and its scrutinee is word-typed through `idw` | constrains: under the rule `w2` is refused with `w1`'s text. The design's Shape A costs name this class (§4, "A word-typed case whose arm set two loaded types declare at the same arities stops lowering"); the gate holds it as a refusal row, and `w0` is the unique control |
| `tal/check`'s scrutinee, `check.chiral:130-145`, `:304-307` | `ck-scrut-dn` replaced by reading `dn` (design question 7) | `ck-scrut-dn` answers `dn` for a `tt-data` register and recovers by `ctor-dn` for `tt-word`, the shape of the author call `records/author-calls.md` "The `ck-prog` repair shape" (`check.chiral:116-128`) | constrains: a `tt-data dn2` register is accepted only when `dn2` equals the case's `dn`, else `case: the register's type is not the case's data type`; a `tt-word` register takes the case's `dn`; any other register keeps `case on non-data register`. The author call's acceptance of a word scrutinee holds, and its recovery is the lowering's field. `ctor-dn` and `ck-scrut-dn` are deleted |
| `tools/test/tal-check.sh` | five fixtures write `dn` | G14 (`r6`, `:277-280`, want `case on non-data register` at `:386`) asserts that the checker's recovery invents no type, and M1's needle `((branch cn dsts body) (ctor-dn ds cn))` (`:447`) names a deleted line; the script is off the suite while G18 is red (`run-tests.sh:366-368`, EN-25) | constrains: `r6` carries `dn` `"Lst"` and reads `reject: case branch is not a constructor of the scrutinee type`; a new row `r9`, a register typed `(tt-data "Box" …)` cased with `dn` `"Lst"`, reads `reject: case: the register's type is not the case's data type`; M1 becomes the agreement test answering true, `r9` red. Run by hand at step 1, since no phase witnesses the script. That run gates nothing, so the agreement test and its mutant `MK` are carried into Phase 97 as rows K1 to K3 over a checker probe built over the leg's scratch `lib/`, which is the mechanism for a module outside the compiler closure (`tal-check.sh:98-104`). G18's own measure read green at this audit: `chirality_blob_file "lib:prog" prog/compiler.prog` resolves to 1,047,696 bytes holding no `def ck-prog`, so the red row `run-tests.sh:366-368` gives as the reason the script stays off the suite no longer reads red; registering the script stays EN-25's |
| `i-con`'s `dn` present in erase's list | every `i-con` names a declared type (design unrostered table) | builders: `expr-con` after `find-data` succeeds (`lower.chiral:342-349`), `mk-unit-after` with `"Unit"` (`:231`), `fold` with `"Bool"` (`optimize.chiral:92`), `dead`'s `sv-con dn` (`:250`); `Unit` and `Bool` are declared at `lib/prelude/prelude.chiral:17-18` | agrees for source programs that import the prelude; step 0's census counts every erase refusal over every root, the absent-`dn` texts included |
| other gates' needles in these files | not named | `closure-dispatch.sh` M11, M12, M14 in `compile-back.chiral` (`:149-152`; needles at `:421`, `:439`, `:423-425`); `opt-census.sh`'s texts at `lower.chiral:363`, `:365`, `:369`, `:466`; `region-buffer.sh` MB8 at `lower.chiral:240`; `capture-fields.sh` M2 to M5 and `peel-index.sh` MA, MD, ME, M1 in `compile-front.chiral`; `tal-check.sh` M1 to M3, `opt-census.sh` M3 (`(case (tck-sig-assoc (tck-ce-fns ce) f)`, `opt-census.sh:281-283`) and `region-buffer.sh` MB14 (`(ck-carrier-in? ce got (cons "Bbuf" nil))`, `region-buffer.sh:145`) in `check.chiral`; `closure-dispatch.sh` M6 in `compile-all.chiral` (`:144`); `closure-dispatch.sh` M7, M8, M15 and `capture-fields.sh` M1 in `closconv-driver.chiral` (`closure-dispatch.sh:145-153`, `capture-fields.sh:218-220`); `diag.sh`'s three `keep` texts, `(fr-err (msg Str))` in `compile-front.chiral`, `(tck-err (msg Str))` in `check.chiral` and `(chk-err (msg Str))` in `optimizer-census.prog` (`diag.sh:250-251`, `:260`) | constrains: every needle except `tal-check.sh` M1 stays byte-identical and once in its file. `FR`'s `fr-err` line `compile-front.chiral:458` is left as it is; `tck-ce-fns`'s call text is unchanged where its pattern gains a binder. Step 2 edits `back-program-x` at `:427`, `:432` and `:438` and leaves `:439` |
| the image pins | "No emitted byte moves where no two loaded types order a shared name differently", S1 and `C1 == C2` expected (design §6 size) | erase's answers change only where a name read lands on a type other than `dn`, which the design's census finds for no co-loadable pair, and the armless path keeps its bytes (row above). Phase 58 compares each corpus root's blob sha256, ELF sha256 and observation with `tools/test/samples/e39/corpus.tsv` (`prog/gate-effect-row.chiral:43-45`, `tools/test/effect-row.sh:23-25`); of its 16 compiling roots only `prose-lint` imports a compiler module (`prog/prose-lint.prog:42`, `lowering/compile-all`, for `read-fd-all`), and its pruned image is expected to hold no edited def. Its blob is the source text of that closure: resolved at this audit it is 1,084,085 bytes at sha256 `0eadeb50…`, the corpus row's blob cell, and it holds `(def ctor-tag`, `(def case-sty`, `(def lower-pool`, `(data FR ` and `(data CEnv `, so steps 1 and 2 each move that cell by construction. Phase 61's `Q` subject imports `prelude/prelude` and `ports/stdio` (`E264` SPEC `:116`); Phase 25's R6 fixture imports the prelude alone (same row) | constrains: no image moves, and one blob cell does. The three pins are negative controls read green before and after each promotion, the way `E264` reads `Q` and R6 (its SPEC `:116`), with one exception: steps 1 and 2 each re-record `corpus.tsv` by `effect-row.sh --record`, as its header prescribes for a commit that moves a row (`:23-25`), and the diff is `prose-lint`'s blob-sha256 cell alone. Its ELF cell and observation hold. `Q` keeps its pin and `E185_BASE_REV` stays. Any other cell moving, or a reddened pin, stops the step |
| the phase number | the next free | `run_phase` lines reach 81 (`run-tests.sh:421` in the working tree, with the uncommitted `run_phase 46`); 72 to 96 are claimed by SPECs (`E83` SPEC `:92` lists 87 to 96); `grep -rniE '(phase\|run_phase) ?(9[7-9]\|1[0-9]{2})\b'` over `docs/`, `.planning/`, `records/` and `tools/test/*.sh` finds nothing | constrains: Phase 97, `tools/test/ctor-resolve.sh`, judged by `prog/gate-ctor-resolve.chiral`; both names are free. Step 0 re-checks |

- **Constraints carried into §3:** the armless case keeps `boxed false`; `is-enum` and
  `check.chiral`'s `ctor-dn` go with the three named helpers; `CaseTy` carries the skip
  text; the drop list rides `FR` and `CEnv`, re-signing four `compile-back` entries and
  touching six `FR` readers; `w2` becomes a refusal row; `tal-check.sh`'s G14 and M1 are
  restated and the agreement test is gated in Phase 97 (K1 to K3, `MK`); every other gate's
  needle stays byte-identical; `corpus.tsv`'s `prose-lint` blob cell is re-recorded at steps
  1 and 2 and no other pin moves.
- **Refusals:** none. The constraints widen the design's size estimate and change no shape.

## 3. Change plan (ordered, commit-sized)

Three commits and two promotions. Steps 1 and 2 are compiler source and owe the BUILD RULE
in `docs/definitions/working-discipline.md` (`:19-47`) in full. Step 3 is the gate and
touches no file in `prog/compiler.prog`'s closure. Every run is one at a time, `bin/chirality`
under its automatic containment and anything calling `bin/chirality-bin` directly through
`tools/contain/contain.sh -m 1024 -t 900 -- CMD`.

### Step 0: re-checks and the census, no commit

- Phase 97 free: no `run_phase 97` in `run-tests.sh` and no SPEC, arc or record naming it;
  otherwise the first number colliding with nothing.
- The state of `E263`, `E265`, `E280` and `E83` in `docs/elements/ledger.md`; a sibling
  built since `96750ede` has its forms read and its lines re-taken (the order table).
- Every line cited in §2 re-read; a moved line is re-pinned in the commit and its decision stands.
- The gate-check baseline saved: the suite, ledger-lint and the lens check.
- With the promoted binary: the eleven subjects of §4's X and C rows run, each reading
  today's exit (`t1` 1, `t2` 139, `t3` 16, `w1` 1, `w2` 42, `w3` 42, the rest 42); Phase 58,
  Phase 61's `Q` and Phase 25's R6 read green.
- **The census, the audit's owed count.** Steps 1 and 2 are written into a scratch copy of
  `lib/` (`cp -a`, refused if a symlink, as `tools/test/closure-dispatch.sh:128-132` does),
  and step 3's probe `tools/test/samples/e294/ctor-probe.prog` is resolved over it and
  built by the promoted binary; the same probe is resolved over the base `lib/` and built
  too. The probe runs, for one resolved root on stdin, `front-load`, `closconv-sig-x` at
  `nil`, the peel and `datas->n-k`/`datas-drops` without `bridge-sig`'s entry test
  (`compile-front.chiral:485-487`), then `lower-pool`'s per-def loop replicated, the way
  `prog/optimizer-census.prog:150-152` replicates `lower-defs`' loop: `compile-fn` under the
  program-wide `CEnv`, `opt-tfns`, and `erase-fn` over every TFn. It prints
  `refuse <def> <text>` for each `le-skip` and `erase-skip <tfn> <text>` for each `xf-err`.
  The loop is replicated because `lower-pool`'s answer drops an erase failure's text:
  `filter-erasable` keeps no record of an `xf-err` when `first-nonlowering-op` answers
  `none` and records the op name alone otherwise (`compile-back.chiral:191-195`). A line
  counts when it appears under the scratch `lib/` and not under the base `lib/` for the
  same subject, so a skip this element introduces with today's text, `case on non-data` or
  `case on unknown data` (`lower.chiral:402`, `:408`), counts too, and a skip both trees
  print does not. Its subjects are every root under `prog/` and `tools/test/samples/`, the
  judges that carry no `compile-main`, `prog/gate-*.chiral` and
  `tools/test/census/gate-reach.chiral`, resolved with `tools/test/census` on the root path
  as `judge_blob` resolves them (`tools/test/judge.sh:45-49`), and `prog/compiler.prog`
  itself, each resolved by `chirality_blob_file` (`bin/chirality-resolve.sh`). The judges
  import `evidence/gate-judge`, which loads `SockPairR` and `SpawnRes` together (design
  §2, the census). Slice-measure first: one prelude-only sample, one judge importing
  `evidence/gate-judge`, then `prog/compiler.prog`, each timed and its peak read. If the
  projected serial time passes an hour, run one root per maximal import closure: a root
  whose closure lies inside another run root's closure has its module among that root's,
  and a larger loaded type set can only add fitting types, so its recovery refusals are a
  subset of the larger root's. Erase's refusals read the `dn` a def's own code names, which
  its module's closure declares, apart from `Unit` and `Bool` (`lib/prelude/prelude.chiral:17-18`)
  and the generated `$clo`; a closure run without `prelude/prelude` is run whole.
  **Any counted `refuse` or `erase-skip` line stops the build** for a `revisit` of
  `lowering-and-emit/LE40` naming the def and the case. A root whose front fails at base is
  listed and does not count. The count, the subject list and the times go into step 1's
  commit message.
- Step 1 starts from the scratch files' step-1 half, so the census measured the text that
  lands.

### Step 1: the field and erase's reads

- **Target:** `lib/lowering/tal/ssa.chiral`; `lib/lowering/tal/erase.chiral`;
  `lib/lowering/upper/lower.chiral`; `lib/lowering/upper/optimize.chiral`;
  `lib/lowering/upper/eff-lower.chiral`; `lib/lowering/compile-back.chiral`;
  `lib/lowering/tal/eval.chiral`; `lib/lowering/tal/check.chiral`;
  `lib/lowering/upper/closconv-driver.chiral` (comment); `prog/optimizer-census.prog`;
  `tools/test/tal-check.sh`; `tools/test/samples/e39/corpus.tsv` (re-recorded).
- **Change:**
  - `ssa.chiral:41`: `(tt-case (src I64) (branches (List Branch)) (dflt (Maybe Block)) (dn Str))`.
  - `lower.chiral`: `build-outline`'s `tt-case` at `:381` passes `(data-dn sty)`;
    `tail-case`'s at `:407` passes `dn`. `case-sty` is unchanged in this step.
  - `erase.chiral`: delete `ctor-tag`, `dname-of`, `is-enum`, `boxed-of` and their comments
    (`:56-67`, `:73-83`); the header's `:4-7` states that a constructor's tag and
    representation are read inside the data type the instruction or case names.
    `erase-instr`'s `i-con` arm (`:211-215`): `find-ddata env dn`, `none` answering
    `xi-err "con: unknown data <dn>"`; inside the list, `dctor-index cs cn 0`, `none`
    answering `xi-err "con: <cn> is not a constructor of <dn>"`; the tag found, `n-con` when
    `all-nullary cs` and `n-cona` otherwise. `erase-term`'s `tt-case` arm binds `dn`:
    `find-ddata env dn`, `none` answering `xc-err "case: unknown data <dn>"`; inside the
    list, `erase-branches env dn cs branches`, then boxedness `false` for `nil` branches and
    `not (all-nullary cs)` otherwise. `erase-branches` (declared at `:192`) takes
    `(List DData) Str (List DCtor) (List Branch)`, reads each tag by `dctor-index cs cn 0`
    with `none` answering `xbr-err "branch: <cn> is not a constructor of <dn>"`, and erases
    bodies under `env` as today.
  - `optimize.chiral`: `:126`, `:166`, `:193`, `:227` bind `dn`; `:130`, `:131`, `:193`,
    `:227` construct with it. `fold`, `dead` and `rmap` change nothing else.
  - `eff-lower.chiral:87`, `compile-back.chiral:165`, `:314`, `eval.chiral:228`,
    `optimizer-census.prog:109`: one more binder each.
  - `check.chiral`: delete `ctor-dn` and `ck-scrut-dn` (`:130-145`); `ck-term`'s `tt-case`
    arm (`:304-316`) binds `dn` and reads the register: `tt-data dn2` with `str-eq dn2 dn`
    proceeds at `dn`, `tt-data` otherwise answers
    `case: the register's type is not the case's data type`, `tt-word` proceeds at `dn`, anything else `case on non-data register`.
    `:117-129` restated: the word scrutinee is accepted at the type the lowering wrote, the
    author call cited.
  - `closconv-driver.chiral:129`: the comment names `tt-case`'s `dn` in place of
    `ck-scrut-dn`.
  - `tal-check.sh`: the five constructions take `"Lst"`; `r6` and its want restated, `r9`
    and its expect line added, M1 restated, the header rows G14, M1 and the new G19 restated
    (§2), and the header's B1 paragraph (`:26-29`), which cites `case-sty`/`ctor-data`,
    restated to the field.
  - `corpus.tsv`: re-recorded by `effect-row.sh --record` against the step's promoted
    binary; the diff is `prose-lint`'s blob-sha256 cell alone (§2, the image pins).
- **Size:** about 70 lines of `lib/`, 30 of them deleted; 12 fixture lines. M.
- **Build:** the BUILD RULE in full. Erasure answers today's tags and boxedness wherever a
  name read agreed with `dn`, so `C1 == C2` is expected. At promotion, with the pre-step
  binary kept: every root under `prog/` and `tools/test/samples/` whose import closure holds
  no edited file emits an ELF byte-identical under both binaries or fails the same way under
  both, and the roots reaching an edited file are listed with their result (`E263`'s scoped
  fixpoint, its SPEC `:354-362`). The X rows then read `t1`, `t2`, `t3` at 42, and `w1`
  still at 1. `tal-check.sh` run by hand: every row `ok`, G18 included as its measure read
  at this audit, and the restated M1 `ok` because its mutant turns `r9` red; a `FAIL` stops
  the step.

### Step 2: the recovery and the drop list

- **Target:** `lib/lowering/tal/ssa.chiral`; `lib/lowering/upper/lower.chiral`;
  `lib/lowering/tal/check.chiral`; `lib/lowering/compile-front.chiral`;
  `lib/lowering/compile-back.chiral`; `lib/lowering/compile-all.chiral`;
  `prog/e185-apply-word.prog`; `prog/e188-apply-spine.prog`; `prog/optimizer-census.prog`;
  `prog/e259-region-buffer.prog`; `tools/test/samples/e284/op-probe.prog`;
  `tools/test/tal-check.sh`; `tools/test/samples/e39/corpus.tsv` (re-recorded).
- **Change:**
  - `ssa.chiral:53`: `CEnv` gains `(drops (List (Pair Str (List (Pair Str I64)))))` last.
  - `compile-front.chiral`: `datas-drops km ds` beside `datas->n-k` (`:389-396`), the same
    walk answering `(pair dn (ctor names and field counts))` for each type `ctors->n` refuses;
    `FR` (`:456-458`) gains `(drops …)` after `datas`; `bridge-sig`'s `fr-ok` (`:489`)
    passes `(datas-drops km (sig-datas sig))`.
  - `lower.chiral`: `(data CaseTy () (cty-ok (ty TalTy)) (cty-skip (why Str)))`;
    `ce-drops` beside `ce-datas`, the four accessors (`:192-195`) taking a fifth binder;
    `ctor-data` (`:177-182`) and its `declare` (`:166`) deleted; `case-sty`'s `declare`
    (`:167`) re-signed `(-> (List DData) (List (Pair Str (List (Pair Str I64)))) TalTy (List
    LCArm) CaseTy)`; `case-sty ds drops sty arms` keeps `cty-ok sty` for a
    `tt-data` scrutinee and for `nil` arms, and otherwise filters `ds` to the types whose
    constructor list holds every arm's `cn` with `nvars` fields (`l-find-ctor`, and the
    length of its `ftys`) and `drops` to those whose pairs hold every arm's `cn` at `nvars`,
    then answers by §2's counts; `expr-case` (`:357-359`) and `tail-case` (`:400-408`) call
    it with `(ce-drops ce)` and turn `cty-skip why` into `er-skip why` and `tr-skip why`;
    the comment `:171-176` restated: the recovery admits the one loaded type the kernel's
    check leaves possible, citing `lib/typing/kernel.chiral:1504-1522`.
  - `check.chiral:51-53`, `:356-357`: a fifth binder; `ck-prog` passes it through.
  - `compile-back.chiral`: `lower-pool` and `lower-defs` take `drops` after `datas`
    (`:259-260`, `:273`, `:275`, `:277-279`), `:266` builds
    `(cenv prims fnsigs datas lits drops)`; `back-program` (`:341-345`) and `back-program-x` (`:426-438`) take `drops` after
    `ndatas`, `:438` building the five-field `CEnv`. `:439` and every other needle line stays.
  - `compile-all.chiral:38-39`: `(fr-ok defs datas drops prims ports dsk)` and
    `(back-program-x defs datas drops prims dsk)`.
  - `e185-apply-word.prog:120`, `e188-apply-spine.prog:62`, `op-probe.prog:102`: a sixth
    binder. `optimizer-census.prog:210-214` and `e259-region-buffer.prog:144-150`: the
    binder, the fifth `CEnv` field, and `drops` to `back-program` at `:150`.
  - `tal-check.sh:187`: `tk-ce` takes `nil` drops.
  - `corpus.tsv`: re-recorded as at step 1, the diff `prose-lint`'s blob cell alone.
- **Size:** about 60 lines of `lib/`, 12 of `prog/` and tools. M.
- **Build:** the BUILD RULE in full. Step 0's census read no refusal, so no def changes and
  `C1 == C2` is expected; the scoped fixpoint is measured again against step 1's promoted
  binary. The X rows then read `w1`, `w2`, `w3` refused with §2's texts and the rest at 42;
  Phase 58, `Q` and R6 green, Phase 58 against the re-recorded `corpus.tsv`.

### Step 3: Phase 97

- **Target:** `tools/test/samples/e294/` (eleven subjects and three probes);
  `prog/gate-ctor-resolve.chiral`; `tools/test/ctor-resolve.sh`; one line of
  `tools/test/run-tests.sh`; `docs/elements/ledger.md:547`; the roster row
  `docs/arcs/lowering-and-emit-arc.md:674`.
- **Change:**
  - Subjects: `t1`, `t2`, `t3`, `t4`, `b0`, `w0`, `w1`, `w2` as the design's probes (§2), `w3`
    and `spokw` as this SPEC's, and `spok`, PRB-187's program.
  - `ctor-probe.prog`: step 0's census probe, which also prints, for the def named
    `compile-main`, `case <dn> <boxed> <tag>,<tag>…`: the `dn` of its TFn's first `tt-case`
    in a pre-order walk from the probe's own loop, and the boxedness and branch tags, in arm
    order, of the matching `n-case` in the NFn `erase-fn` answered; an `xf-err` there prints
    `erase-skip`, as in the census.
  - `erase-rows.prog`: imports `prelude/prelude`, `lowering/tal/erase` and `ports/stdio`,
    builds the E rows' hand `TFn`s over the list `A (x) (y)`, `B (y) (x)`, `D (p) (q)`,
    `C (q (f I64)) (p)` in that order, calls `erase-fn`, and prints one line per row.
  - `check-rows.prog`: imports `prelude/prelude`, `lowering/tal/ssa`, `lowering/tal/check` and
    `ports/stdio`, as `tal-check.sh`'s fixture does (`:162-165`), builds the K rows' hand
    `TFn`s over `tal-check.sh`'s `Lst` and `Box` with `nil` drops, runs `ck-fn`, and prints
    one verdict per row in `tk-verdict`'s form (`tal-check.sh:296`).
  - The driver, `E284`'s shape (`tools/test/op-agree.sh:64-88`): per leg a scratch `lib/`,
    the three probes resolved over it and built by the promoted binary, no compiler built for
    any mutant; the X and C rows compiled and run once, with the compiler under test. The
    judge, built through `judge_build` (`tools/test/judge.sh:51`), reads the lines file,
    holds each row's want and compares each mutant's red set with its prediction, as Phase
    61's judge does.
  - `run_phase 97 "a constructor is resolved through its own data type (E294)" ctor-resolve.sh`.
  - The ledger row and the roster row moved to built in the same commit.
- **Size:** about 100 lines of probes, 170 of judge, 150 of driver, 11 subjects of one to six
  lines. M.

## 4. Conformance gate

- **Baseline:** step 0's readings: `t1` 1, `t2` 139, `t3` 16, `w1` 1; `w2`, `w3`, `spok`,
  `spokw`, `b0`, `t4`, `w0` 42; the gate-check baseline.
- **Expected:**

| row | subject | want | today |
|---|---|---|---|
| X1 | `t1`, run | exit 42 | 1 |
| X2 | `t2`, run | exit 42 | 139 |
| X3 | `t3`, run | exit 42 | 16 |
| X4 | `w1`, compile | refused; the message holds `case: the arms fit more than one type: sp-err is declared by Sh, SockPairR` | exit 1 |
| X5 | `w2`, compile | refused, X4's text | exit 42 |
| X6 | `w3`, compile | refused; `case: the arms fit more than one type: sp-err is declared by SockPairR, Dz` | exit 42 |
| X7 | `spok` (PRB-187), run | exit 42 | 42 |
| X8 | `spokw`, run | exit 42 | 42 |
| C1, C2, C3 | `b0`, `t4`, `w0`, run | exit 42 | 42 |
| P1, P2, P3 | `t1`, `t2`, `t3` through `ctor-probe` | `case SockPairR 1 1,0` | |
| P4, P5, P6 | `w1`, `w2`, `w3` through `ctor-probe` | `refuse compile-main` with X4's, X5's, X6's text | |
| P7, P8, P9 | `spok`, `spokw`, `w0` through `ctor-probe` | `case SockPairR 1 1,0` | |
| E1 | `i-con` `B` `x` | `n-con` tag 1 | |
| E2 | case at `B`, branches `x`, `y` | boxed false, tags 1, 0 | |
| E3 | case at `A`, branches `x`, `y` (control) | boxed false, tags 0, 1 | |
| E4 | case at `C`, branches `p`, `q` | boxed true, tags 1, 0 | |
| E5 | case at `A`, branch `p` | `xf-err` `branch: p is not a constructor of A` | |
| E6 | `i-con` `A` `p` | `xf-err` `con: p is not a constructor of A` | |
| E7 | `i-con` `Z` `x` | `xf-err` `con: unknown data Z` | |
| E8 | case at `C`, no branch, a default | boxed false | |
| E9 | case at `Z`, branch `x` | `xf-err` `case: unknown data Z` | |
| K1 | `check-rows`: a register typed `(tt-data "Box" nil)` cased with `dn` `"Lst"` over `Lst`'s two arms (`tal-check.sh`'s `r9`) | `reject: case: the register's type is not the case's data type` | |
| K2 | `check-rows`: the same case on a register typed `(tt-data "Lst" nil)` (`a2c`'s shape) | `accept` | |
| K3 | `check-rows`: the same case on a register typed `(tt-word)` (`a2`'s shape) | `accept` | |
| M0 | each mutant's needle | matched once, the file changed; a refused edit hands in the base source and its leg reads red | |

- **Named phase:** Phase 97, `tools/test/ctor-resolve.sh`, judged by
  `prog/gate-ctor-resolve.chiral`.
- **Mutants, each run** as a leg: a scratch `lib/` with one edit, the three probes rebuilt
  over it, red sets predicted and compared.

| mutant | the edit, each a deleted lookup restored or a `dn` read dropped | predicted red |
|---|---|---|
| MT | `erase-branches` reads each tag by the first type in `env` declaring `cn` (`ctor-tag` restored) | P1, P2, P3 (`t1` and `t2` `0,1`, `t3` `0,0`), E2, E4, E5 |
| MB | the case's boxedness from its first branch's name (`dname-of` and `boxed-of` restored) | P3 (`Sh` is an enum), E4 |
| MC | the `i-con` tag by name, boxedness through `dn`, today's arm (`ctor-tag` restored there) | E1, E6, E7 |
| MR | `case-sty` answers the first type declaring the first arm (`ctor-data` restored) | P4, P5, P6, P8 (`spokw` at `SpawnRes`, the most recent declarer) |
| MA | the field-count filter dropped from the recovery | P8 (`SpawnRes` and `SockPairR` both fit by name) |
| MD | the recovery counts `ce-datas` alone | P6 |
| ML | `tail-case` and `build-outline` write `dn` from the first arm's name (`ctor-data` restored at the field) | P1, P2 (`Sh`'s tags), P3 (`erase-skip`, `sp-ok` not in `Sh`), P7, P8 (`SpawnRes`) |
| MZ | the armless case reads its boxedness from `dn` | E8 |
| MK | `check.chiral`: the agreement test `str-eq dn2 dn` answers true | K1 |

- **Done when:** Phase 97 is green on the promoted binary with every row at its want and
  every mutant's red set equal to its prediction, step 0's census read zero refusals, Phases
  58, 61 and 25 stayed green with no pin moved but `prose-lint`'s blob cell in `corpus.tsv`,
  and `C1 == C2` held at both promotions.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `closconv`'s arm typing and `specialize-singleton`'s projector match:
    `lowering-and-emit/LE42` (`docs/arcs/lowering-and-emit-arc.md:676`).
  - The hand-TAL builders' literal tags: `lowering-and-emit/LE41` (`:675`), PRB-190.
  - `LE26`'s two name-keyed maps (`:303`), ⚑ done 2026-11-08 as LE-08 (one map keyed by `dn`): a `revisit` of `lowering-and-emit/LE26` before
    its design (design question 5).
  - PRB-188's route added to the type-confusion row, `docs/definitions/bug-classes.md:468`:
    the register's (design unrostered table).
  - `E83`'s free at a uniquely recovered type, and its field: the revisit of
    `memory-discipline/M3` this element triggers (the order paragraph).
  - `tal-check.sh` stays off the suite, registering it being `records/enforcement-arc.md`
    EN-25's call; the row `run-tests.sh:366-368` names as the reason, G18, read green by its
    own measure at this audit. Its restated M1 runs by hand, and the same agreement test is
    gated by Phase 97's K1 under `MK`.
  - An erase refusal reaches no message in a real compile: `filter-erasable` drops a TFn
    whose `erase-fn` answers `xf-err` and records nothing when `first-nonlowering-op` answers
    `none` (`lib/lowering/compile-back.chiral:191-193`), so this element's four erase texts
    surface only through the census probe and Phase 97. No source route to one was found
    (design §2, the construction side), and the census counts every one over the tree.
  - `research` owed: how OCaml's type-directed disambiguation and Haskell's qualified
    constructors pick a constructor two types share.
- **Follow-on:** `E83` (revisit, then its step 0); `E265`, `E263`, `E264`, `E280` re-take
  the lines in the order table.
- **Related:** [[arcs/lowering-and-emit-arc]], [[arcs/parts/lowering-and-emit-LE40]],
  `records/lenses/problems.md` PRB-188, PRB-187, PRB-121; [[records/findings]] FD-15,
  FD-16; `E83`, `E154`, `E263`, `E264`, `E265`, `E266`, `E267`, `E280`, `E284`.

## 6. SPEC audit, 2026-11-08

`pipeline-audit` at SPEC level, the working tree at `2ff41167`, compiler sha256
`05e5a73390ca…`. **Verdict: PASS.** No blocking FLAG.

**What holds.** Every cited `lib/`, `prog/` and `tools/test/` line in §2 and §3 was opened
and carries what the SPEC says, apart from the spans the fixes below re-pin. A grep for
`fr-ok`, `(cenv `, `back-program`, `lower-pool` and `lower-defs` over every tracked and
untracked file outside `docs/`, `records/` and `.planning/` finds the six `FR` readers and
the eight `CEnv` builders and patterns §2 lists and no other: `compile-all.chiral:38`,
`e185-apply-word.prog:120`, `e188-apply-spine.prog:62`, `optimizer-census.prog:210`,
`e259-region-buffer.prog:144`, `op-probe.prog:102`; `lower.chiral:192-195`,
`check.chiral:51-53`, `:356-357`, `compile-back.chiral:266`, `:438`,
`optimizer-census.prog:211-214`, `e259-region-buffer.prog:148-149`, `tal-check.sh:187`; the
other hits are comments (`lib/prelude/doc.chiral:47`, `tools/test/opt-census.sh:82`). The
`tt-case` grep reads the ten patterns and six constructions under `lib/`, one in
`optimizer-census.prog` and five in `tal-check.sh`. Six probes re-ran at their recorded
exits through `bin/chirality run`: `t1` 1, `t3` 16, `w1` 1, `w2` 42, `w3` 42, `spokw` 42.
Every mutant's predicted red set was traced against the subjects' sources and the E rows'
list and holds, `MR` and `ML` on `SpawnRes` being the most recent declarer, which `E83`'s
MV17 reads the same way (`E83` SPEC `:414`). Every `E#` in §5 is minted; Phase 97 and the
three gate names are free.

**The hardest tests.**

| test | reading |
|---|---|
| every PRB-188 repro and `w1` a row with a mutant | `t1` X1/P1 under MT and ML; `t2` X2/P2 under MT and ML; `t3` X3/P3 under MT, MB and ML; `w1` X4/P4 under MR; the construction side E1, E6, E7 under MC |
| step 0's census over every compiled root and the compiler, refusing nothing | as drafted it could not see erase refusals (`lower-pool`'s answer keeps no `xf-err` text), missed a skip this element adds with today's text, and left out the judges, the population that loads `SockPairR` with `SpawnRes`. Fixed: the per-def loop replicated, base against scratch, judges named, the closure shortcut argued for erase too |
| `E83`'s re-takes | its order row (`:92`) provides for this element first; V16 at 42, MV17 restated, its `(Maybe Str)` and outline flag, its `:95` row and its `erase.chiral` citations, each named in the order paragraph |
| a mutant nothing gates | `MK` ran by hand in a script off the suite. Fixed: K1 to K3 in Phase 97 over a checker probe, `MK` a leg predicting K1 |
| the image pins | Phase 58 pins each corpus root's blob sha256 as well as its ELF's, and `prose-lint`'s blob carries the edited compiler modules' text, so steps 1 and 2 move that cell; as drafted, "nothing is re-recorded" and "a reddened pin stops the step" stopped step 1 by construction |

**FIX, applied in place.**

1. The census probe read erase skips off `lower-pool`, whose `filter-erasable` keeps no text
   for an `xf-err` (`compile-back.chiral:191-195`). It now replicates the per-def loop as
   `optimizer-census.prog:150-152` does, diffs base against scratch, and counts a skip with
   today's text that this element introduces.
2. The census subjects omitted the judges `prog/gate-*.chiral` and
   `tools/test/census/gate-reach.chiral`, which carry no `compile-main` and import
   `evidence/gate-judge`. Named, resolved as `judge_blob` resolves them.
3. The closure shortcut argued monotonicity for the recovery alone; erase's refusals now
   carry their own argument and a prelude-free closure runs whole.
4. Phase 58's `corpus.tsv` pins `prose-lint`'s blob sha256 (`0eadeb50…`, measured at this
   audit over a 1,084,085-byte blob holding `ctor-tag`, `case-sty`, `lower-pool`, `FR` and
   `CEnv`). Steps 1 and 2 re-record it by `effect-row.sh --record`, the diff confined to
   that cell; the image-pins row, both steps' targets and the done-when say so.
5. `MK` was gated by nothing. Phase 97 carries K1 to K3 and a third probe; `MK` edits
   `check.chiral` in its leg.
6. G18 read green by its own measure (no `def ck-prog` in the 1,047,696-byte compiler blob),
   so step 1's hand run expects every `tal-check.sh` row `ok`; the residue now says the
   script's registration stays EN-25's.
7. The needle row omitted `opt-census.sh` M3 and `region-buffer.sh` MB14 in `check.chiral`,
   `closure-dispatch.sh` M6, M7, M8, M15 and `capture-fields.sh` M1, and `diag.sh`'s three
   `keep` texts. Added; none sits on an edited line.
8. `E280`'s row said it re-signs the same signatures; it re-signs five, `probe-arms` and
   `probe-disps` among them, keeps `back-program`'s, and edits `optimizer-census.prog` at
   `:133-141`. Restated.
9. Re-pinned spans: FD-16 `:161`; `check.chiral:130-145`, `:304-316`, `:117-129`;
   `optimizer-census.prog:210-214`; the subjects counted eleven; `lower.chiral:166-167`'s
   two `declare`s added to step 2; `tal-check.sh`'s B1 header paragraph (`:26-29`) added to
   step 1; `E83`'s re-take wording names its `:95` row and its `erase.chiral` citations at
   `:92`.
10. The residue names the silent drop of an erase refusal in a real compile
    (`compile-back.chiral:191-193`), a limit this element's four texts inherit.

**Prior art.** FD-16's pins carry GHC Core's typed case and OCaml Lambda's resolved switch
at the lines §2 quotes (`GHCCORE:269`, `:296`, `OCAMLLAMBDA:359`, `:361`, read at this
audit). OCaml's type-directed disambiguation and Haskell's qualified constructors stay owed
to `research`; no step leans on them.

**Next step.** Implement step 0.
