---
element: E295
slug: refusals-text-carries-no-control
title: **A refusal's text carries no control byte from the source**
design: arcs/parts/checker-core-CK53.md
status: audited
updated: 2026-11-08
---

# E295 SPEC: **A refusal's text carries no control byte from the source**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK53.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `fefd808d`. Between the design's audit at `7bf299e6` and `fefd808d`, `E272` landed
and moved `lib/lowering/compile-emit.chiral` (9 lines), `lib/lowering/mach/asm-reloc.chiral`,
`lib/lowering/mach/emit-core.chiral`, `lib/lowering/x64/emit.chiral` and `bin/chirality-bin`
(`git diff --stat 6f63dab2 HEAD -- lib bin prog`); every other file this SPEC edits is unchanged
since the audit. Probes ran `HEAD`'s `bin/chirality-bin` (sha256 `ff0f419d6e1920a4…`), one
`bin/chirality check` or `run` at a time under its automatic 1024 MB containment, sources under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e295s/p/`.
Every edit in §3 step 1 was applied to a `git archive` of `HEAD`'s `bin`, `lib`, `prog` and
`tools/contain` under `e295s/w/` by `e295s/scripts/apply.py` and `apply-sh.py`, and the closures
holding each edited module were checked there with the base binary (S1 below). No compiler was
built, so each compile row's verdict under the new compiler in §4 is reasoned; the library-level
rows were run (S2, S3).

## 1. Deliverable

- **After this runs:** every byte of source text that reaches a refusal reaches it through
  `str-shown`, once, where it joins the message, so the compiler's stderr holds bytes 0x20 to
  0x7E and 0x0A alone and each newline in it is the compiler's: `load: unknown name
  zz\x1b[2Jzz` where today byte 27 clears the terminal, and probe e's row item prints on one line
  as `load: row item: "a\nchirality check: g.chiral OK\x1b[31m"`. Both import resolvers print
  the same form. `sexp-brief` spends `refusal-budget`, 4096, and cuts at whole nodes as
  `#(elided)`. Every mark for a thing no source wrote is `#(...)`: an out-of-scope index prints
  `#(3)`, the elaborator's discarded `do` binder is `#(u)`, so source `(do unit #u)` refuses
  `load: unknown name #u`.
- **Chosen shape:** Shape C (`docs/arcs/parts/checker-core-CK53.md:178-186`, called at
  `:196-200`), the per-byte table of `:208-215`, once at the join with relays passing through
  (`:229-233`), the brief's bound (`:235-242`), and the `#(...)` marks (`:244-253`). The word
  inside `#(unresolved)` stays open to the author's veto (design §5 question 8, `:296`).
- **Non-goals:**
  - The reader's text policy, which bytes a name or literal may hold: `surface-syntax/SY8`
    (design question 3, `:291`). A name still holds ESC; it prints escaped.
  - The round trip of a printed term through the reader for a name or literal holding an escaped
    byte: `E146`'s law and `SY8` (design question 5, `:293`).
  - The `Doc` path's cost and size: `checker-core/CK55` and `E292`. This element escapes the
    leaves and leaves `pp-quote`'s accumulation (`lib/surface/pretty.chiral:269-278`) to `CK55`.
  - A path the person types on the command line, and programs that print source by purpose
    (`prog/scriba`, `prog/prose-lint.prog`, the `tools/` scripts): design `:341-347`. The
    tree's own census programs print tracked source by purpose as well: `prog/paren-audit.prog`
    a form's name in its row (`:194-200`), `prog/shape-census.prog` a def name (`:521`), and
    `prog/optimizer-census.prog` a def name beside a checker message (`:198`). A third writer
    of compile refusals, `prog/wield.prog` (`(trace m)` at `:44`), prints `compile-all`'s
    message as `prog/compiler.prog:20` does, so the joins reach it.
  - The lowering's invented labels a source name can spell: measured in §2 (S5), returned, unfixed.

**If this lands before `E292` and `CK55`.** Both are blocked: `E292`'s SPEC on `CK55`, and `CK55`
on `records/author-calls.md:774`. This element needs neither and builds whole without them.

- The brief's bound is this element's own code. `refusal-budget` and `refusal-elided` are defined
  here in `lib/prelude/string.chiral`, and `sexp-brief` spends them; nothing waits on `E292`.
- `E292` builds second and reads the one definition: its block's `(def rb-budget I64 4096)` and
  `(def rb-mark-name Str "#(elided)")` (`docs/elements/specs/E292-refusals-read-back-spends-weight-SPEC.md:211`,
  `:213`) become `(def rb-budget I64 refusal-budget)` and `(def rb-mark-name Str refusal-elided)`.
  `lib/typing/kernel.chiral` already reaches `prelude/string` through `typing/diag` and
  `prelude/doc` (`kernel.chiral:21`, `lib/typing/diag.chiral:58`, `lib/prelude/doc.chiral:52`),
  so no import is added; no Phase 94 needle names either line (`E292` SPEC `:447-791`).
- Until `E292` lands, a refused comparison's two types are read back unbounded, and `check`
  prints none of them (`dg-mismatch-msg`, `diag.chiral:365`). The one live `Doc` route,
  `peel-pp` (`lib/lowering/compile-front.chiral:280`), prints a dropped def's type whole; this
  element escapes its leaves, so an escaped name prints at most four bytes per source byte. No
  budget bounds the type `peel-pp` prints, before or after `E292` (`docs/arcs/parts/checker-core-CK55.md:78-81`);
  that is `CK55`'s residue (§5).
- `CK55` builds second and finds `pp-esc1` delegating to `str-byte-shown` and the name leaves
  wrapped. Its edits are `doc->str` and `pp-quote`'s accumulation, disjoint lines. Phase 18's M22
  needle, the `t-lit-s` line (`tools/test/pretty.sh:286`), is untouched by this element.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the escaper's home, `lib/prelude/string.chiral` | imports only `prelude/prelude` and `prelude/ord` (`:6-7`) | so; the module binds no extern (`:9-12`) and its byte face is `str->bytes`, `bget`, `bslice`, `bcat` (`lib/prelude/prelude.chiral:91-99`). `pretty.chiral` may call no `str-sub` (`lib/surface/pretty.chiral:30-33`, E176, Phase 18 G11b) | constrains: `str-shown` and its helpers use the byte face alone; hex digits come from a `bslice` of `"0123456789abcdef"` |
| the per-byte decision | `pp-esc1` delegates to it (design `:180-181`) | a byte as an `I64` has no one-byte `Str` constructor in the prelude; `render.chiral:272` builds byte 27 through `pack-u32`. `pp-esc1` already holds the `Bytes` and the index (`pretty.chiral:259-266`) | constrains: `str-byte-shown : (-> Bytes I64 Str)` over the byte at an index; `pp-esc1` becomes one call to it |
| `bget`'s range | 0 to 255 | measured (S2): `str-shown` over bytes 0xE2 0x80 0xAE 0xFF prints `\xe2\x80\xae\xff` | agrees |
| `O(n log n)` by halves | design `:223-227` | `su-shown-go` over `[lo, hi)` joins two halves with one `bcat`; the plain scan returns the argument when no byte needs a row (S2) | agrees |
| the halving recursion under `(total)` | not in the design | `tot-gate` scans the whole composite (`lib/typing/totality-check.chiral:12-19`) and cannot prove a halving measure; every `(total)` root importing `prelude/string` is refused today at `su-pad-go` (S4) | constrains nothing: no root moves from OK to refused. Which holdout such a root names may change; no gate pins one (`tools/test/profile-target.sh:108` names `pt-loop` in a root importing nothing) |
| the blob order | each other module gains one `(import "prelude/string")` (design `:205-206`) | the compiler's blob places `prelude/string` after `typing/effect-row`, `surface/surface` and `lowering/skip-diag` (`chirality_blob_file "lib:prog" prog/compiler.prog`, the `(end-module …)` order), and a root importing `lowering/skip-diag` alone, with `str-shown` called and the import absent, reads `load: unknown name str-shown` (S1) | constrains: the import line is load-bearing in `surface/surface` and `lowering/skip-diag`; it is added to every module that calls the escaper and does not import `prelude/string` directly |
| R1, `dg-redeclared-msg`'s `subj-def` arm | the R1 fixture, two defs named `a` ESC `b` (design `:323`) | no site raises `r-redeclared (subj-def …)` (`git grep 'r-redeclared (subj-'` finds `subj-extern`, `subj-atom`, `subj-data` in `lib/module/loader.chiral:639`, `:669`, `:746`, `:768`). Two defs of one name reach the emit gate: `duplicate label (an object def collides with the linked runtime): a` ESC `b` (S3, r5d) | constrains: R1's fixture is two `data` named `a` ESC `b` (`data redeclared`), its mutant the `subj-data` arm; the two-def source is R5's fixture |
| R1, `dg-unbound-msg` | escaped | each arm is raised by the kernel after the elaborator resolved the name (`lib/typing/kernel.chiral:992`, `:1030`, `:1035`, `:1250`, `:1281`); a source name unknown to the elaborator refuses first at `surface.chiral:196` | constrains: the seven arms take `str-shown` and no fixture reaches them; named in §4 as reached by no row |
| R1, `k` at `diag.chiral:479` | escaped | `k` is `erased-kind-name`, which answers only `"Region"`, `"Row"` or `""` (`kernel.chiral:375-376`) | agrees: `str-shown` is the identity on it; kept for one rule at every join |
| R2, `sexp-brief`'s charge | "a symbol or literal its raw byte count and a list 2" (design `:235-237`) | an empty literal `""` would charge 0 and print 2 bytes, so 5,000 of them print 15,000 bytes for nothing; `E292`'s rule charges a node 1 and a name or literal 1 more per byte (`E292` SPEC `:203-204`), which the design cites as the rule (`:237-238`) | constrains: a symbol, literal or integer spends 1 plus its byte count, a list 2. Each node then prints at most four times what it spends (the worst, a one-byte literal of ESC, prints `"\x1b"` and a space, 7 bytes for 2), so a brief prints at most 16,384 bytes and one mark. Measured on the library block (S2): 5,000 one-byte symbols print 4,105 bytes, 5,000 empty literals 12,289 |
| R2, the brief's mark | `#(elided)`, `E292`'s marker | `E292`'s SPEC spells it as a literal in its own block (`:213`) | constrains: `refusal-elided` is defined once beside `refusal-budget`, and `E292`'s re-take reads it (§1) |
| R2, `sexp-brief`'s callers | `ritem-bad` | the one caller (`lib/surface/parse.chiral:469`); `git grep sexp-brief` finds no other | agrees: `sexp-brief` keeps its name and type as the entry over the budgeted walk, and `ritem-bad` is unedited |
| R4, the skip channel | escape in `why-ty`, `why-targs`, `defunc-lines`, `leaf-label`, `blame-chain`, `format-blame`, and `compile-back.chiral:393`, `:425` (design `:71`) | a record's strings are of two kinds. The name fields (`skrec-name`, `sk-callee`'s name, the `sk-defunc` and `sk-peel` names, `sk-extern`'s op) are raw and read as lookup keys (`find-skip`, `lib/lowering/skip-diag.chiral:81-90`; `blame-chain`'s callee arm, `:113-114`). `sk-extern`'s op is a prim name from `compile-back.chiral:195` or a whole `le-skip` sentence from `:274`, built raw by `lib/lowering/upper/lower.chiral:293`, `:296`, `:325`, `:328` (S3, h2: `extern does not lower: reference stays upper: inc`). The detail fields of `sk-defunc` and `sk-peel` hold built text: `sk-peel`'s from `peel-why` through `peel-pp`, whose leaves R6 escapes, and `sk-defunc`'s from `closconv-driver.chiral:192` (a literal) or from the `fails` strings of `compile-back.chiral:393` and `:425` | constrains, the design's list kept: every renderer escapes each name field it joins (`leaf-label` both its operands, `blame-chain` each element it conses, `format-blame` the entry, `defunc-lines` the record's name); the two detail fields are built escaped at their joins (`why-ty`, `why-targs`, `:393`'s `er`, and `:425` through `blame-chain`) and `defunc-lines` relays them. `lower.chiral` is unedited: its sentences are raw payload, escaped by `leaf-label` or by `:393`. `compile-back.chiral:425` is unedited: `blame-chain` escapes inside it |
| R5, the profile crossing | a profile omitting an extern `p` ESC `x` the entry crosses (design `:328`) | the crossing's name comes from `cw-extern-of crossing-wraps` (`lib/lowering/compile-emit.chiral:387-389`), the compiler's own table; a source extern `p` ESC `x` at `=>` stops at the peel first, `extern does not lower: p` ESC `x` (S3, r5p). `E204`'s and `E76`'s chokepoint texts (`:381`, `:384`) come from `native-lib` and `sys-check.chiral:35-39` | constrains: `:387-389`, `:381`, `:384` join no source text and stay. The crossing's text is unreachable by construction and leaves no route unguarded: `xw-instr` returns a callee only when `names-mem cw f` holds over `cw-wrappers crossing-wraps` (`compile-emit.chiral:232-237`, `:264`), so `w` equals a table entry byte for byte, and a source extern with no wraps row stops at the peel, where its name reaches R4's `leaf-label` (B12, M10). R5's fixture is the duplicate def at `:392`; `:395` joins a label equal to one the emitter defines for itself (`$lit0`, `$b0`, Phase 70's R7, R8), printable, and takes `str-shown` for the rule; `:398` joins the entry, and `compile-front.chiral:485`, `:488` join it as well, always the constant `compile-main` (`prog/compiler.prog:18`) or `main` (`lib/evidence/test-floor.chiral:144`) |
| R5, `erase.chiral` | each of four sites takes `str-shown`, fixture or named unreached (design `:335-337`) | `erase-fn`'s reason reaches one consumer, `filter-erasable`, which drops it (`lib/lowering/compile-back.chiral:192`), and `erase-fns` has no caller under `lib/` or `prog/` | constrains: the four sites take `str-shown` and print nowhere today; named unreached |
| R6, the name leaves | `:328-330`, `:337-338`, `:341-342`, `:376`, `:416` | so; a `t-var` leaf prints a `pp-fresh` name or the mark (`pretty.chiral:84-101`); source text reaches no `t-var` leaf | agrees |
| R6, Phase 18 | `w6-12` byte-identical; the `t-lit-s` mutant re-pinned by whoever builds second (design `:217-218`, `:285`) | `w6-12` byte-identical (S2: `a\nb\"c\\d\te`). Five Phase 18 mutants needle a line this element edits: M18, M19, M20 (`tools/test/pretty.sh:264`, `:268`, `:272`), M23, M24 (`:292`, `:296`). The golden `w6-17` (`:185-190`) prints `#0`; run over the edited `lib/`, `e181_pretty.prog` differs from today's output at `w6-17` and `w12-17` alone (S2), and `w12-17` is read by token sequence against `w6-17` (`:313`), which splits `#(0)` alike on both | constrains: §3 step 1 re-pins those five needles and `w6-17`'s golden; M22 is untouched |
| R7, the shell resolver | `:192` and `:227` (design `:74`) | the collision's second line joins two paths holding the key (`bin/chirality-resolve.sh:193`), and `imported from $parent` joins the importing file's path (`:230`) | constrains: four joins take `_chir_shown`; the `searched:` line joins `ROOTSPEC`, the tree's own roots |
| R7, the native resolver | `res-err-msg` | it is outside the compiler's closure (`git grep -c 'def res-err-msg'` over the compiler's blob: 0); its readers are `prog/resolve.prog:103` (stdout) and `lib/evidence/test-floor.chiral:573` | constrains: its row builds `prog/resolve.prog` over the candidate `lib/` with the base compiler, and its mutant needs no mutant compiler |
| relays | `dg-relay-msg`, `mf-elab`, `compile-all.chiral:64`, `test-floor.chiral:145` (design `:229-232`) | a definition's refusal reaches `dg-relay-msg` as `rl-batch` (`lib/module/load-batch.chiral:58`, `:81`) | agrees: none edited; the `once` rows' mutant escapes at `rl-batch` |
| the marks | `#(3)`, `#(u)`, `#(unresolved)` | `"#u"` is spelled twice (`lib/surface/surface.chiral:393`, `:395`) and nowhere else under `lib/` or `prog/`; the printer's fallback twice (`pretty.chiral:98`, `:101`) | agrees |
| test needles on edited lines | not in the design | beyond Phase 18: `tools/test/check-cli.sh:175` M4, `(str-cat "unknown name " name)`; `tools/test/peel-index.sh:118` ML, `(true (cons dn nil))`, untracked at `fefd808d` (`E243`'s gate, another lane). Intact: `closure-dispatch.sh:152` M14 (`compile-back.chiral:425`, unedited), `defunc-blame.sh:332`, `:349`, `duplicate-label.sh:103`, `diag.sh:105-123`, `peel-index.sh:117` | constrains: §3 step 1 re-pins M4, and ML if `peel-index.sh` is tracked when this builds |
| goldens holding an escaped byte | none expected | `tools/test/samples/` holds no control byte in a `.chiral` or `.prog` (`grep -rlP '[\x00-\x08\x0b-\x1f\x7f]'`), and no name under `lib/`, `prog/` or `tools/` holds a backslash (`grep -rlP '\(def [^ ()]*\\'` finds only `prog/scriba/samples/sexp_test.prog`, whose match is inside a string). Phase 14's `e158_doc.prog` prints identically over the edited `lib/` (S2) | agrees; the check census confirms |
| Phase 58's corpus | not in the design | `tools/test/samples/e39/corpus.tsv` records each root's ELF sha256; a root whose closure holds `prelude/string` links the new definitions | constrains: its moved rows are re-recorded with `tools/test/effect-row.sh --record`, as `E293`'s step 1 does |
| the phase number | none | `run_phase` at `fefd808d` ends at 95 (`tools/test/run-tests.sh:422` there, `:423` at `a6f2a224`); `Phase 98` is claimed by `emitted-speed/X19` (`docs/arcs/parts/emitted-speed-X19.md:576`); `grep -rhoE 'Phase (99\|1[0-9][0-9])'` over `docs`, `records`, `tools`, `.planning`, `prog` finds nothing | constrains: Phase 99 |
| names | none | `git grep -w` under `lib`, `prog`, `tools`, `bin` for `str-shown`, `str-byte-shown`, `su-hex-at`, `su-shown-plain`, `su-shown-go`, `refusal-budget`, `refusal-elided`, `sexp-brief-go`, `sexp-briefs-go`, `sexp-brief-cost`, `_chir_shown`: none. `prog/gate-refusal-bytes.chiral`, `tools/test/refusal-bytes.sh`, `tools/test/samples/e295/` are absent | agrees |
| the lock | none | the queue's last binary line is `LOCK bin/chirality-bin: 294b32ac for E265 from 58fc1e25` | constrains: step 0 waits for the release |

**Probes, this run.**

| # | probe | result |
|---|---|---|
| S1 | the edited `lib/` (`e295s/w/`): roots importing `module/load-batch`, `lowering/compile-front`, `lowering/compile-back`, `lowering/compile-emit`, `module/resolve`, `lowering/mach/asm-reloc`, each `bin/chirality check` with the base binary; then `skip-diag`'s new import removed and a root importing `lowering/skip-diag` alone checked | six `OK`, peaks 22 to 393 MB, 1.8 to 6.4 s; without the import, `load: unknown name str-shown`; restored, `OK` |
| S2 | over the edited `lib/`, programs compiled by the base binary and run: `str-shown` over seven inputs; the budgeted brief over five `Sexp`s; `e295s/p/pp.chiral` (four `pp-term-doc` lines); `e295s/p/k2.chiral` (twelve renderers over names holding byte 27); `e181_pretty.prog` and `e158_doc.prog` beside today's `lib/` | `a\x1b[2Jb\x0d\x01\x7f\xe2\x80\xae\xffz`, `a\nb\"c\\d\te`, `zz\\x1bzz`, `x`, `""`; `(1 ab "q\nr")`, 4,105 bytes, `#(elided)`, `(1 #(elided))`, 12,289 bytes; `a\x1bb`, `"a\x1bb"`, `c\x1b`, `#(5)`; each renderer's name printed `\x1b` once, the relayed and `format-causes` details passed through; `e181` differs at `w6-17` and `w12-17` only (`#0` to `#(0)`), `e158` identical |
| S3 | today's binary over the route fixtures of §4 | each prints byte 27 raw; e prints two lines; r1 (two defs `a` ESC `b`) reads `duplicate label (an object def collides with the linked runtime): a` ESC `b`; r5p reads `extern does not lower: p` ESC `x`; the resolver row reads `resolve: module not found: zz` ESC `[2Jzz` |
| S4 | a `(total)` root importing `prelude/string`; the same importing `prelude/prelude` | `profile (total): def su-pad-go not proven total: …`; `OK` |
| S5 | a source name spelling a lowering label, compiled and run | see below |
| S6 | each §4 mutant needle counted in the edited tree (`e295s/scripts/mutants.py`); M11, M16, M18, M19 applied and the `compile-front` closure checked; M16, M17, MP2 applied and `pp.chiral` run | each needle once; each mutant closure `OK`; MP2 prints `"a` ESC `b"` raw, M16 and M17 leave `pp.chiral`'s lines unchanged |

**S5, the lowering's invented names.** A source name can spell one, and two collide.

| source, beside `(import "prelude/prelude")` | result |
|---|---|
| `(def use1 (-> (-> I64 I64) I64) (lam (g) (g 20)))` `(def inc (-> I64 I64) (lam (x) (+ x 1)))` `(def compile-main (-> I64 I64) (lam (n) (use1 inc)))` | exit 21 (the control) |
| the same with `(def $applyn1 (-> I64 I64) (lam (x) (+ x 100)))` and `compile-main` adding `($applyn1 0)` | refused: `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: partial application`; alone, without `use1 inc`, the def compiles and runs (exit 7) |
| the control with `(data $clo () (zz))` | refused: `… reference stays upper: inc \| defunctionalization refused: inc: its arm does not lower: branch not a ctor` |
| `(def $lit0 …)` beside a string literal, `(def $b0 …)` beside a case | refused, `duplicate label (the emitter defines this label for itself)`: Phase 70's R7, R8 |
| `(def g#spec …)`; `(def f$0 …)` beside an `f` whose body cases | exit 7; exit 41 (`f$0` runs as written). `specialize` (`lib/lowering/upper/optimize.chiral:255-271`), which names `#spec`, has no caller under `lib/` or `prog/` |

`$applyn<n>` (`lib/lowering/upper/closconv.chiral:1351`) and `$clo` (`:1440`,
`closconv-driver.chiral:243-258`) are names the closure pass synthesizes into the program's own
namespace, and a source def or data type of the same name captures them: the program is refused
under a cause that names neither. This is outside the refusal's text and outside this element;
it is returned with the two repros and left unfixed.

- **Constraints carried into §3:** the byte face in `str-shown`; `str-byte-shown` over
  `(Bytes, index)`; the import line in every calling module; the charge 1 plus bytes; one
  `refusal-elided`; the skip channel's name fields escaped by the renderers and detail fields built
  escaped; R1's and R5's fixtures replaced; the five Phase 18 needles, `w6-17`, `check-cli.sh`'s M4
  and `peel-index.sh`'s ML re-pinned; Phase 58 re-recorded; Phase 99; the lock.
- **Refusals:** none.

### Prior art

`records/findings.md` at `fefd808d`: FD-182 (`:5709`) states CWE-150's and CWE-117's advice, its
sources found by search and unpinned (MO130). `OUTPUT_REPLACEMENTS`, `Control Pictures`,
`inaccessible`, `hygien`, `quotePath` and `ls -b` each return 0. How rustc replaces control bytes
in a snippet, how Python's `repr` writes `\x1b`, how git's `core.quotePath` and `ls -b` quote, and
Lean 4's dagger on inaccessible names stay unpinned: the research the design owes (design `:130-136`,
`:263-268`). The plan leans on none of them; the table is the design's, and its injectivity is
checked by rows O1a, O1b and O2.

## 3. Change plan (ordered, commit-sized)

**The order on the shared files.** Every element below builds in series and re-takes its lines by
text at its step 0.

| element | state at `fefd808d` | shares a text with this element | what each does after the other |
|---|---|---|---|
| `E278` (with `E279`) | audited, Phase 75 | `pp-name-at` (`E278` SPEC `:409-420`) | **This first:** `E278`'s step 0 needles (`:273-274`) still match; its replacement block, decision 6 (`:162`), U9's needle (`:601`) and MP1 (`:636`) take the `#(...)` form: `(true "#(unresolved)")`, both fallbacks `(str-cat "#(" (str-cat (i64->str i) ")"))`, U9 `"#(unresolved)"`, MP1's original `(true "#(unresolved)")` and replacement `(true (str-cat "#(" (str-cat (i64->str i) ")")))`, read as `#(-1)`. **`E278` first:** this element's step 1 edits `E278`'s three mark lines to those texts and re-pins MP1 and U9 in `tools/test/stuck-case.sh` and `tools/test/samples/e278/`. Either way MO134's revisit carries the SPEC text |
| `E289` | audited, Phase 88 | the mark `E278` adds | **This first:** its needle 6 (`E289` SPEC `:159`), row U (`:397`) and the witness's string (`:531`) read `#(unresolved)` in the `#(...)` form. **`E289` first:** step 1 re-pins row U's string in `tools/test/refusal-readback.sh` and `tools/test/samples/e289/w.chiral` |
| `E292` | audited, blocked on `CK55` | `refusal-budget`, `refusal-elided` | §1: `rb-budget` and `rb-mark-name` read the two definitions, whichever lands second making the edit |
| `CK55` | design blocked on `records/author-calls.md:774` | `pretty.chiral` at disjoint definitions | §1 |
| `E243` | Phase 46 in the working tree, uncommitted | `skip-diag.chiral:112` (ML) | re-pin ML if its gate is tracked; its expected texts are printable and unchanged |
| `E272` | built (`da685004`) | `compile-emit.chiral:392`, `:395` | Phase 70's R7, R8, C2 texts are printable and unchanged |

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-73`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check before
> every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. Step 1 touches no
> emission, so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is correct and is
> reported with sizes and the first differing byte.

**Where the build happens.** In a detached worktree of `HEAD` in the session scratchpad, `W`
(`git -C /workspace/chirality worktree add --detach "$W" HEAD`), as `E276` and `E293` build.
Every heavy step runs under `tools/contain/contain.sh -m 2048`, one at a time.

**The check census**, used at step 1: every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/` of `W`, less symlinks, through `bin/chirality check` under the
base binary, a root's record its exit and first diagnostic line; each re-checked under the
candidate. Predicted movers: none. No root under those directories holds a control byte or a
backslash in a name (§2), and every refusal text a root reads today is printable ASCII without
`\` or `"` in an echoed name. Any mover stops the build and is reported with its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - The binary lock is free: the last `LOCK bin/chirality-bin` line in the queue is followed by
    its `RELEASE`. Held, wait.
  - `git -C /workspace/chirality status --short --` over every file §3 step 1 writes prints
    nothing. Another lane's uncommitted edit in a text file this element commits does not stop the
    build; the land carries it. Record each such path (at `fefd808d`, `tools/test/run-tests.sh`).
  - Phase 99 is still free: no `run_phase 99` at `HEAD` and none claimed across `docs/`,
    `records/`, `tools/`, `.planning/` and `prog/`. Taken, use the next number that collides with
    nothing and say so.
  - Whether `E278`, `E289`, `E292`, `CK55` or `E243`'s gate landed (`git grep -n 'run_phase 75\|run_phase 88\|run_phase 94\|run_phase 46' HEAD -- tools/test/run-tests.sh`,
    `git ls-files tools/test/peel-index.sh`); each landed one selects its row of the order table.
  - **Re-take the targets by text.** Each needle in the edit table below and in §4's mutant table
    matches exactly once in `W`'s file (`grep -cF`), its line recorded beside the `fefd808d`
    number; a needle matching other than once stops the build and is reported with the text found.
  - In `W`, write §4's sources under `tools/test/samples/e295/` (the gate script writes the raw
    bytes; §4 gives them with ESC for byte 27) and run each on the base binary: each reads its
    *today* column. A different reading stops the build.
  - **Re-measure S5**: the three label probes of §2. If a label probe's verdict moved, report it.
  - Measure one mutant compiler's build (prog/compiler.prog over a scratch `lib/` with M1) for
    time and peak under `tools/contain/contain.sh -m 2048`, before the gate runs twenty-one of them.
    A build past 300 s or past 2048 MB stops the build and is reported.
  - Run the check census under the base binary and keep its records. Save the `gate-check`
    baseline in `W` and record `$BASE`, the commit `W` was made at.
- **Size:** 0 lines.

### Step 1: the escaper, its joins, the bound, the marks, Phase 99
- **One build step.** Every row of §4 but two controls, K1 and K3, is red on the base binary, so the
  library change, the gate and the re-pins land together.
- **`lib/prelude/string.chiral`**, appended after its last definition (`:228` at `fefd808d`):
  ```
  ; ── str-shown : source text as text a terminal shows and does not run ───────
  ; E295 (checker-core/CK53). A byte outside 0x20-0x7E prints as \x and two
  ; lowercase hex digits; LF, tab, " and \ print as \n, \t, \" and \\; every
  ; other byte prints as itself. Each \ in the output opens one of five escapes,
  ; so the map is injective and its output is printable ASCII. A refusal sends
  ; source text through it once, where the text joins the message, and a relay
  ; passes a built message through. The byte face throughout: str-sub is
  ; unclamped (E176).
  (def su-hex-at (-> I64 Str)
    (lam (k) (bytes->str (bslice (str->bytes "0123456789abcdef") k (+ k 1)))))

  ; the per-byte decision; pretty.chiral's pp-esc1 delegates to it
  (def str-byte-shown (-> Bytes I64 Str)
    (lam (b i)
      (let ((c (bget b i)))
        (cond ((=i c 10) "\\n")
              ((=i c 9)  "\\t")
              ((=i c 34) "\\\"")
              ((=i c 92) "\\\\")
              ((and (<=i 32 c) (<=i c 126)) (bytes->str (bslice b i (+ i 1))))
              (else (str-cat "\\x" (str-cat (su-hex-at (shr c 4)) (su-hex-at (band c 15)))))))))

  ; does every byte in [i, n) print as itself?
  (declare su-shown-plain (-> Bytes I64 I64 Bool))
  (def su-shown-plain
    (lam (b i n)
      (case (<i i n)
        (false true)
        (true (let ((c (bget b i)))
                (case (and (and (<=i 32 c) (<=i c 126)) (and (not (=i c 34)) (not (=i c 92))))
                  (true (su-shown-plain b (+ i 1) n))
                  (false false)))))))

  ; [lo, hi) escaped, lo < hi: each half escaped and joined by one bcat, so n
  ; bytes cost O(n log n) copies where a per-byte accumulation costs O(n^2)
  (declare su-shown-go (-> Bytes I64 I64 Bytes))
  (def su-shown-go
    (lam (b lo hi)
      (case (<i (+ lo 1) hi)
        (false (str->bytes (str-byte-shown b lo)))
        (true (let ((mid (+ lo (/ (- hi lo) 2))))
                (bcat (su-shown-go b lo mid) (su-shown-go b mid hi)))))))

  (def str-shown (-> Str Str)
    (lam (s)
      (let ((b (str->bytes s)))
        (let ((n (blen b)))
          (case (su-shown-plain b 0 n)
            (true s)
            (false (bytes->str (su-shown-go b 0 n))))))))

  ; E292, E295: one refusal's echo spends at most refusal-budget, and a cut
  ; prints refusal-elided, which no source name can spell ( ends an atom)
  (def refusal-budget I64 4096)
  (def refusal-elided Str "#(elided)")
  ```
- **`lib/surface/parse.chiral`**, `:455-468` (the comment `; E39: the row form's items.` through
  `sexp-briefs`, up to `ritem-bad` at `:469`, which is kept) replaced by:
  ```
  ; E39: the row form's items. `top`, a symbol, or `(label arg ...)`; anything
  ; else is refused at parse with the item as written.
  ; E295: the brief spends refusal-budget. A symbol, literal or integer spends 1
  ; and 1 more per byte it holds, a list 2 for its parentheses, so each node
  ; prints at most four times what it spends; the first node heavier than what
  ; remains prints refusal-elided and the walk returns at once. A leaf's text
  ; goes through str-shown inside its arm and the brief's own quotes,
  ; parentheses and spaces stay as written.
  (declare sexp-brief-go (-> Sexp I64 (Pair Str I64)))
  (declare sexp-briefs-go (-> (List Sexp) I64 (Pair Str I64)))
  (def sexp-brief-cost (-> Sexp I64)
    (lam (x) (case x
      ((s-i64 v) (+ 1 (str-len (i64->str v))))
      ((s-sym n) (+ 1 (str-len n)))
      ((s-str t) (+ 1 (str-len t)))
      ((s-list xs) 2))))
  (def sexp-brief-go
    (lam (x w)
      (let (c (sexp-brief-cost x))
        (case (<i w c)
          (true (pair refusal-elided -1))
          (false (case x
            ((s-i64 v) (pair (i64->str v) (- w c)))
            ((s-sym n) (pair (str-shown n) (- w c)))
            ((s-str t) (pair (str-cat "\"" (str-cat (str-shown t) "\"")) (- w c)))
            ((s-list xs) (case (sexp-briefs-go xs (- w c))
              ((pair s w2) (pair (str-cat "(" (str-cat s ")")) w2))))))))))
  (def sexp-briefs-go
    (lam (xs w) (case xs
      (nil (pair "" w))
      ((cons x r) (case (sexp-brief-go x w)
        ((pair s w1) (case (<i w1 0)
          (true (pair s w1))
          (false (case r
            (nil (pair s w1))
            (_ (case (sexp-briefs-go r w1)
                 ((pair rs w2) (pair (str-cat s (str-cat " " rs)) w2)))))))))))))
  (declare sexp-brief (-> Sexp Str))
  (def sexp-brief
    (lam (x) (case (sexp-brief-go x refusal-budget) ((pair s w) s))))
  ```
  and one import after `:45`: `(import "prelude/string")               ; E295: str-shown, refusal-budget, refusal-elided`.
- **`lib/surface/pretty.chiral`**:
  - `:89`'s `The "#i"` reads `The "#(i)"`, and after `:93` (the comment's last line) one line:
    `; E295: every mark for a thing no source wrote is #(...); ( ends an atom, so no source name prints as one.`
  - `:98` and `:101`: `(str-cat "#" (i64->str i))` reads `(str-cat "#(" (str-cat (i64->str i) ")"))`
    (two lines, one needle).
  - `:256-266`, `pp-esc1` and its comment, replaced by:
    ```
    ; One byte per call, its own top-level def. E295: the decision is str-byte-shown
    ; (prelude/string): \n \t \" \\ as the reader reads them, \xHH for every other
    ; byte outside 0x20-0x7E, each other byte itself.
    (def pp-esc1 (-> Bytes I64 Str)
      (lam (b i) (str-byte-shown b i)))
    ```
  - The name leaves: `(d-text n)` at `:328`, `:329`, `:330`, `(d-text cn)` at `:337`, `:338`,
    `:416`, `(d-text dn)` at `:341`, `:342`, `(d-text l)` at `:376` each read
    `(d-text (str-shown …))` over the same variable. `pretty.chiral` reaches `prelude/string`
    through `prelude/doc` (`doc.chiral:52`) and gains no import.
- **The joins.** Each operand named below becomes `(str-shown OPERAND)` in place; a line number is
  `fefd808d`'s and step 0's re-take replaces it.

  | file | lines | operand(s) | route |
  |---|---|---|---|
  | `lib/typing/diag.chiral` | `:349-355`, `:418-424` | `n` in each of the fourteen arms | R1 |
  | `lib/typing/diag.chiral` | `:412`, `:413` | `(dg-subject-name w)`, `x` | R1 |
  | `lib/typing/diag.chiral` | `:437`, `:514` | `(dg-subject-name w)` in the `let` binding `n` | R1 |
  | `lib/typing/diag.chiral` | `:479` | `k` | R1 |
  | `lib/surface/surface.chiral` | `:196`, `:476`, `:489`, `:492` | `name`, `x`, `l`, `l` | R2 |
  | `lib/surface/parse.chiral` | `:846`, `:848`, `:850`, `:852`, `:857`, `:858`, `:859`, `:861` | `n`; `r`, `t`; `n`; `h`; `p`; `p`; `pn`, `tn`; `pn`, `d` | R2, `mf-msg` |
  | `lib/surface/parse.chiral` | `:1194`, `:1196`, `:1199`, `:1202`, `:1203`, `:1206` | `n`; `n`, `c`; `n`, `a`; `declared`; `extent`; `n` | R2, `k-msg` |
  | `lib/surface/parse.chiral` | `:1391` | `head` | R2 |
  | `lib/module/loader.chiral` | `:290`, `:291` | `m`, `x` | R2, `sh-msg` |
  | `lib/typing/totality-check.chiral` | `:161` | `nm` | R3 |
  | `lib/lowering/compile-front.chiral` | `:296`, `:299` | `dn`, `dn` | R4 |
  | `lib/lowering/skip-diag.chiral` | `:52`, `:55` | `(skwhy-name w)` | R4 |
  | `lib/lowering/skip-diag.chiral` | `:94` | `name`, `op` | R4 |
  | `lib/lowering/skip-diag.chiral` | `:101`, `:103`, `:112`, `:114` | `name`, `name`, `dn`, `dn` (each consed element) | R4 |
  | `lib/lowering/skip-diag.chiral` | `:130` | `entry` | R4 |
  | `lib/lowering/compile-back.chiral` | `:393` | `er` | R4 |
  | `lib/lowering/compile-emit.chiral` | `:392`, `:395` | `d`, `l` | R5 |
  | `lib/lowering/tal/erase.chiral` | `:175`, `:186`, `:212`, `:270` | `op`, `op`, `cn`, `cn` | R5, unreached |
  | `lib/lowering/mach/asm-reloc.chiral` | `:88` | `l` | the assembler's halt, unreached |
  | `lib/module/resolve.chiral` | `:429`, `:431`, `:434`, `:436`, `:438` | `name`, `path`, `key`, `path-a`, `path-b` | R7 |

  `surface.chiral:393` and `:395`: `"#u"` reads `"#(u)"`. Imports, one line each:
  `surface.chiral` after `:22` `(import "prelude/prelude")`; `loader.chiral` after `:13`;
  `totality-check.chiral` after `:62`; `skip-diag.chiral` after `:8`; `compile-emit.chiral` after
  `:19`; `erase.chiral` after `:20`; `resolve.chiral` after `:43`; each
  `(import "prelude/string")` with the comment `; E295: str-shown`. `diag.chiral`,
  `compile-front.chiral`, `compile-back.chiral` (`:20`) and `asm-reloc.chiral` (`:11`) already
  reach it.
- **`bin/chirality-resolve.sh`**: before `:167` (`# _chirality_probe_into ROOT KEY …`):
  ```
  # _chir_shown TEXT -- TEXT as E295's str-shown prints it (lib/prelude/string.chiral):
  # \n \t \" \\ for LF, tab, " and \, \xHH for every other byte outside 0x20-0x7E,
  # each other byte itself. Byte-wise under LC_ALL=C, so a refusal that echoes an
  # import key or a path holding one prints the same text from both resolvers.
  _chir_shown() {
    local LC_ALL=C s="$1" out="" i c o
    for (( i = 0; i < ${#s}; i++ )); do
      c="${s:i:1}"
      case "$c" in
        $'\n') out+='\n' ;;
        $'\t') out+='\t' ;;
        '"')   out+='\"' ;;
        '\')   out+='\\' ;;
        [\ -~]) out+="$c" ;;
        *)     printf -v o '\\x%02x' "'$c"; out+="$o" ;;
      esac
    done
    printf '%s' "$out"
  }
  ```
  `:192` `'$key'` reads `'$(_chir_shown "$key")'`; `:193` `${hits[0]}` and `${hits[1]}` read
  `$(_chir_shown "${hits[0]}")` and `$(_chir_shown "${hits[1]}")`; `:227` as `:192`; `:230`
  `$parent` reads `$(_chir_shown "$parent")`. `bash -n` passes on the edited file (S1).
- **Re-pins**, each in place, the file's line count kept:
  - `tools/test/pretty.sh`: M18, M19, M20 (`:264`, `:268`, `:272`) needle and replacement take
    `(d-text (str-shown n))` where they read `(d-text n)` in the needle (the replacement's
    constant stays); M23 (`:292`) `(d-text (str-shown cn))`, M24 (`:296`) `(d-text (str-shown dn))`
    in the needle. `w6-17`'s golden (`:187`) reads `  #(0)`, and the comment at `:184` `#0` reads `#(0)`.
  - `tools/test/check-cli.sh:175-176`: M4's needle `(str-cat "unknown name " (str-shown name))`,
    its replacement `(str-cat "no such thing " (str-shown name))`.
  - `tools/test/peel-index.sh:118`, if tracked: ML's needle `(true (cons (str-shown dn) nil))`,
    its replacement unchanged.
  - The `E278` and `E289` re-pins of the order table, if those landed first.
- **Phase 99**: `tools/test/samples/e295/`, §4's sources and `pp.chiral`. B14 to B17 and B19
  are respelled copies written there whole: B14's and B15's originals under
  `tools/test/samples/e243/` are untracked at `a6f2a224` (`E243`'s gate, another lane), so a
  worktree of `HEAD` holds neither, and the gate reads no other gate's samples;
  `prog/gate-refusal-bytes.chiral`, new, a raw entry module on `lib/evidence/gate-judge.chiral`, its
  entry `gate-refusal-bytes-main`, every name `grb-` prefixed, its header listing §4's rows and
  mutants, on the frame of `prog/gate-duplicate-label.chiral` (each compile a `/bin/sh -c` child of
  `gj-run-argv`, `:19-22`, `:105`), each compile row checking exit 1, every stderr byte in 10 or
  32 to 126, the count of byte 10, and `ex-has` of its text, each mutant's full red set pinned, M0
  empty; `tools/test/refusal-bytes.sh`, new, mode `100755`, on the frame of
  `tools/test/duplicate-label.sh` (its `edit` refusing a needle that matches other than once or
  changes nothing, `:46-54`, and its `mutant` building a compiler over a scratch `lib/`, `:83-99`),
  extended with `libmut LABEL MOD NEEDLE REPLACEMENT`, which builds `pp.chiral` and
  `prog/resolve.prog` over a scratch `lib/` with the base compiler, and `shmut`, which edits a
  scratch copy of `bin/chirality-resolve.sh`. `tools/test/run-tests.sh` gains, after the last
  phase line:
  `run_phase 99 "a refusal's text carries no control byte from the source (E295)" refusal-bytes.sh`.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 99 green, every row
  `ok`, M0 empty, every mutant at its red set (§4). Phase 18 green with the re-pinned needles and
  golden, `w6-12` unchanged. Phase 14, `diag.sh`, `check-cli.sh`, `duplicate-label.sh`,
  `closure-dispatch.sh`, `defunc-blame.sh` and `profile-target.sh` green, unchanged. Phase 58
  green; rows whose ELF moved re-recorded with `tools/test/effect-row.sh --record`, and each
  moved row's root shown to hold `prelude/string` in its closure; any other mover stops. The full
  suite matches step 0's baseline plus Phase 99. The check census moves nothing.
  `tools/test/registration.sh` green with `refusal-bytes.sh` dispatched; a moved reach census
  recorded with `--record` (`registration.sh:31-33`). PRB-175 applies: the rows run under the `cc`
  line the front end hands in, so name the candidate there.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 99, Phase 18 and
  the suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree:** `E276`'s land, steps 1 to 7
  (`docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md:289-338`), with `L` every file
  this step wrote: the fourteen `lib/` files, `bin/chirality-resolve.sh`, `bin/chirality-bin`,
  `prog/gate-refusal-bytes.chiral`, `tools/test/refusal-bytes.sh`, every file under
  `tools/test/samples/e295/`, `tools/test/pretty.sh`, `tools/test/check-cli.sh`,
  `tools/test/run-tests.sh`, and where written `tools/test/peel-index.sh`,
  `tools/test/samples/e39/corpus.tsv`, `records/census-readings.md` and the `E278` or `E289` gate
  files; `-m "E295"` on the `update-ref`; `100755` for `tools/test/refusal-bytes.sh`. Then
  `git worktree remove "$W"`.
- **Size:** M. `string.chiral` +57 lines; `parse.chiral` the brief 14 lines to 41, one import, 15
  lines' operands; `pretty.chiral` `pp-esc1` 11 lines to 5, two comment lines, 12 lines' operands;
  `diag.chiral` 19 lines' operands; `surface.chiral` 6 lines and one import; `skip-diag.chiral` 9
  lines and one import; `loader.chiral`, `totality-check.chiral`, `compile-front.chiral`,
  `compile-back.chiral`, `compile-emit.chiral`, `erase.chiral`, `asm-reloc.chiral`,
  `resolve.chiral` 1 to 5 lines each and five imports; the shell resolver +20 lines and 4 edited.
  The gate: about 300 lines of judge (`gate-duplicate-label.chiral` is 274 over ten rows and four
  mutants), about 200 of front end, 32 sources of 1 to 25 lines, one line of `run-tests.sh`; five
  needles and one golden in `pretty.sh`, two lines in `check-cli.sh`. Commit 1.

### Step 2: the tree reads the change
- **Target:**
  - `docs/elements/ledger.md`, `E295`'s row (`:548`) to `built`, its check text replaced by Phase
    99's rows and measured red sets, its citations re-pointed to the landed lines.
  - The roster row `checker-core/CK53` (`docs/arcs/checker-core-arc.md:671`) to `built`.
  - `records/lenses/problems.md`: PRB-182 (`:2522`), PRB-192 (`:2647`) and PRB-193 (`:2656`)
    `state:` to `FIXED`, each `owner:` line naming `E295` and Phase 99, in place with no line
    added. PRB-194 stays with `file-types/K7`.
  - `docs/definitions/bug-classes.md:505`: the cell ending "Terminal output" (its last sentence) reads
    terminal output measured and held by `str-shown` at every join, Phase 99, owner
    `checker-core/CK53` (E295); a row beside it for CWE-150, a control sequence in source text
    reaching a terminal, J none (a law over text), R the joins, P Phase 99's controls, N its B and
    L rows, G Phase 99, M M1 to MS1, rung ENFORCED.
  - `docs/banks/attack-position.md:179-188`, Shard 3: each class's state re-pointed to Phase 99,
    the bidi row keeping PRB-102's reader half open.
  - A row appended at the end of `records/checker-core.md` with the generations' sizes, the
    census's counts, Phase 58's re-recorded rows, the mutant build's measured time and peak, and
    every red set.
  - `tools/ledger-lint/ledger-lint.py` once over the tree; a check R or G finding on a citation
    into a file step 1 moved is re-pointed. Step 1 moves `pretty.chiral` lines past `:93` by +1
    and past `:266` by −5; `parse.chiral` past `:45` by +1 and past `:468` by +27; `surface.chiral`,
    `skip-diag.chiral`, `loader.chiral`, `totality-check.chiral`, `compile-emit.chiral`,
    `erase.chiral` and `resolve.chiral` past their import by +1.
  - `E278`'s and `E289`'s SPEC texts stay as they stand; MO134's revisit edits them, the order
    table above its input.
- **Land:** step 1's land over these files as `L`, commit 1 in place of `$BASE`, with check 2
  dropped and each blob built from `$H`'s version with this step's edit made to it in a scratch
  directory, as `E276`'s step 2 lands (its `:357-363`).
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion.

## 4. Conformance gate

- **Baseline:** no Phase 99. Each source below reads its *today* column on the base binary
  (measured 2026-11-08, `bin/chirality check` or `run` at `fefd808d`; L1, L3, O2 and the K rows
  reasoned from the measured probes `bl`, `bs`, f, g and r4c).
- **Expected:** Phase 99 green on one line: every row `ok`, M0 empty, every mutant at its red set.
- **Named phase:** Phase 99, `tools/test/refusal-bytes.sh`, judged by
  `prog/gate-refusal-bytes.chiral`.

**Compile rows.** Each runs the compiler on the fixture's blob and asserts exit 1, every stderr
byte in 10 or 32 to 126, exactly one byte 10 (one line, the compiler's), and the text named.
ESC stands for byte 27; `\x1b` in a text column is the four printed bytes.

| row | source | text after | today |
|---|---|---|---|
| B1 | `(data a`ESC`b () (c1))` `(data a`ESC`b () (c2))` | `load: data redeclared: a\x1bb` | byte 27 raw |
| B2 | `(def h`ESC`x (lam (x) x))` | `load: def body with no prior declare: h\x1bx` | raw |
| B3 | `(def g I64 zz`ESC`[2Jzz)` (probe a) | `load: unknown name zz\x1b[2Jzz` | raw |
| B4 | `(def g (=> (row "a`LF`chirality check: g.chiral OK`ESC`[31m") (1 x I64) I64) (lam (x) x))` (probe e) | `load: row item: "a\nchirality check: g.chiral OK\x1b[31m"`, and no stderr line begins `chirality check:` | two lines, raw |
| B5 | `(module m`ESC`x (cat Q) (alt upper))` | `load: module m\x1bx: unknown typeability category Q` | raw |
| B6 | `(target Svc (require run (-> I64 I64)))` `(profile P (ports) (target Svc) (cl`ESC`z))` | `load: unknown profile clause cl\x1bz` | raw |
| B7 | `(module m`ESC`x (cat A) (alt upper))` `(extern pu`ESC`t (=> I64 I64))` `(end-module "m`ESC`x")` | `load: module m\x1bx declared (cat A) -- correctness by proof -- but reaches the crossing pu\x1bt` | raw |
| B8 | `(zz`ESC`x 1)` | `load: unsupported toplevel form zz\x1bx` | raw |
| B9 | `(def g (=> (row (la`ESC`b 1)) (1 x I64) I64) (lam (x) x))` | `load: unknown effect label la\x1bb` | raw |
| B10 | `(def g (=> (row ro`ESC`w) (1 x I64) I64) (lam (x) x))` | `load: unknown row item ro\x1bw` | raw |
| B11 | `(target Svc (require run (-> I64 I64)))` `(profile P (ports) (target Svc) (total))` `(declare d`ESC`x (-> I64 I64))` `(def d`ESC`x (lam (n) (d`ESC`x n)))` | `profile (total): def d\x1bx not proven total:` | raw |
| B12 | `(extern zo`ESC`rk (-> I64 I64))` `(def h`ESC`x (-> I64 I64) (lam (n) (zo`ESC`rk n)))` `(def compile-main (=> I64 I64) (lam (n) (h`ESC`x n)))` | `skip chain for compile-main: compile-main <- h\x1bx: extern does not lower: zo\x1brk` | raw |
| B13 | `(extern zork (-> I64 I64))` `(def k (-> I64 I64) (lam (n) (zork n)))` `(def h`ESC`x (-> I64 I64) (lam (n) (k n)))` and `compile-main` calling `h`ESC`x` | `compile-main <- h\x1bx <- k: extern does not lower: zork` | raw |
| B14 | `tools/test/samples/e243/k4_mixed_alias.prog` with `SecT` spelled `Se`ESC`cT` | `type argument 1 of Buf: Se\x1bcT; Se\x1bcT does not lower: codomain` | raw |
| B15 | `tools/test/samples/e243/n2_kindann.prog` with `Box` spelled `B`ESC`x` and `useB` spelled `us`ESC`eB` | `us\x1beB does not lower: parameter 1: type argument 1 of B\x1bx: Secret` | raw |
| B16 | `tools/test/samples/e256_short_chain.prog` with `pick` spelled `pi`ESC`ck` | `defunctionalization refused: pi\x1bck: lambda chain shorter than its type` | raw |
| B17 | `tools/test/samples/e256_chain_blame.prog` with `mid` spelled `mi`ESC`d` and `hh` spelled `h`ESC`h` | `reference stays upper: h\x1bh \| defunctionalization refused: h\x1bh: its arm calls mi\x1bd <- sh: extern does not lower: body is not a lambda chain` | raw |
| B18 | `(def a`ESC`b I64 1)` `(def a`ESC`b I64 2)` | `duplicate label (an object def collides with the linked runtime): a\x1bb` | raw |
| B19 | `tools/test/samples/e256_dispatch_args.prog` with `use41` spelled `us`ESC`e41` | `reference stays upper: us\x1be41 \| defunctionalization refused: us\x1be41: its arm does not lower: higher-order application` | raw |
| L1 | `(def g (=> (row (1 "`20,000 × `a")) (1 x I64) I64) (lam (x) x))` | `load: row item: (1 #(elided))`, stderr 30 bytes | 20,000 bytes echoed |
| L2 | the same with `(1 s0 s1 … s4999)` | ends `#(elided))`, 840 symbols, stderr 4,120 bytes | 28,9xx bytes (`bs`) |
| L3 | the same with `(1` and 5,000 literals each one ESC byte `)` | ends `#(elided))`, 2,046 literals, stderr 14,352 bytes and at most 17,000 | raw, about 25,000 bytes |
| O1a | `(def g I64 zz\x1bzz)`, a backslash in the name | `load: unknown name zz\\x1bzz` | `zz\x1bzz` |
| O1b | `(def g I64 zz`ESC`zz)` | `load: unknown name zz\x1bzz`, and O1a's text differs from it | raw |
| O2 | B17's source with `mid` spelled `mi\d` (a backslash) in place of the ESC | `its arm calls mi\\d <- sh` | `mi\d` |
| O3 | `(def g (=> (row "a`CR`b`U+202E`c`0x9B`[31m`0x9D`52;c;`BEL`d`DEL`") (1 x I64) I64) (lam (x) x))`: a carriage return, a bidi override, the one-byte CSI and OSC, BEL, DEL | `load: row item: "a\x0db\xe2\x80\xaec\x9b[31m\x9d52;c;\x07d\x7f"` | raw (measured at `a6f2a224`) |
| K1 | `(def g I64 #3)` | `load: unknown name #3` (control) | the same |
| K2 | `(data Unit () (unit))` `(def g I64 (do unit #u))` (probe g) | `load: unknown name #u` | `load: type mismatch` |
| K3 | `(def #3 I64 5)` `(def g I64 #3)` (probe f) | exit 0 (control: source still names `#3`) | exit 0 |

**Library rows.**

| row | run | asserts | today |
|---|---|---|---|
| P1 to P4 | `pp.chiral` (`e295s/p/pp.chiral`: `pp-term-doc` of `(t-global "a`ESC`b")`, `(t-lit-s "a`ESC`b")`, `(t-con "D" "c`ESC`" nil)`, `(t-var 5)`), built over the candidate `lib/` with the base compiler and run | stdout lines `a\x1bb`, `"a\x1bb"`, `c\x1b`, `#(5)`, every byte 10 or 32 to 126 | raw, raw, raw, `#5` |
| R7s | `chirality_blob_file` of the candidate `bin/chirality-resolve.sh` over `(import "zz`ESC`[2Jzz")` | stderr's first line `chirality-resolve: no module 'zz\x1b[2Jzz'`, three lines, every byte 10 or 32 to 126 | raw |
| R7n | `prog/resolve.prog` built over the candidate `lib/` with the base compiler, stdin `-L <dir>` and `m`, where `<dir>/m.chiral` imports `zz`ESC`[2Jzz` | stdout `resolve: module not found: zz\x1b[2Jzz` and one byte 10 | raw |

**Mutants.** M1 to M21 are compilers built from `prog/compiler.prog` over a scratch `lib/` with one
edit; MP1 to MR1 rebuild `pp.chiral` and `resolve.prog` over a scratch `lib/` with the base
compiler; MS1 edits a scratch `bin/chirality-resolve.sh`. Each needle matches once in the edited
tree (S6). The red sets are reasoned; the judge pins each measured set, and a measured set
missing a reasoned row stops the build.

| # | file | needle → replacement | breaks | red |
|---|---|---|---|---|
| M0 | none | none | the path | none |
| M1 | `diag.chiral` | `(str-cat "data redeclared: " (str-shown n))` → `(str-cat "data redeclared: " n)` | R1, the redeclared arm | B1 |
| M2 | `diag.chiral` | `    (let (n (str-shown (dg-subject-name w)))` → `    (let (n (dg-subject-name w))` | R1, `dg-judg-msg` | B2 |
| M3 | `surface.chiral` | `(str-cat "unknown name " (str-shown name))` → `(str-cat "unknown name " name)` | R2, the resolver's sentence | B3, O1a, O1b |
| M4 | `parse.chiral` | `(str-cat "\"" (str-cat (str-shown t) "\""))` → `(str-cat "\"" (str-cat t "\""))` | R2, the brief's literal | B4, L3, O3 |
| M5 | `parse.chiral` | `(str-cat "module " (str-cat (str-shown n) (str-cat ": unknown typeability category "` → the same with `n` | R2, `k-msg` | B5 |
| M6 | `parse.chiral` | `(str-cat "unknown profile clause " (str-shown h))` → `(str-cat "unknown profile clause " h)` | R2, `mf-msg` | B6 |
| M7 | `loader.chiral` | `(str-cat (str-shown x) " (a crossing is an admitted hole` → `(str-cat x " (a crossing is an admitted hole` | R2, `sh-msg` | B7 |
| M8 | `parse.chiral` | `(str-cat "unsupported toplevel form " (str-shown head))` → `(str-cat "unsupported toplevel form " head)` | R2, the toplevel form | B8 |
| M9 | `totality-check.chiral` | `(str-cat "profile (total): def " (str-cat (str-shown nm)` → `(str-cat "profile (total): def " (str-cat nm` | R3 | B11 |
| M10 | `skip-diag.chiral` | `(str-cat (str-shown name) (str-cat ": extern does not lower: " (str-shown op)))` → `(str-cat name (str-cat ": extern does not lower: " op))` | R4, `leaf-label` | B12, B15, B17, B19 |
| M11 | `skip-diag.chiral` | `(cons (str-shown dn) (blame-chain skips cn (- fuel 1)))` → `(cons dn (blame-chain skips cn (- fuel 1)))` | R4, the callee arm | B13, B17 |
| M12 | `skip-diag.chiral` | `(str-cat (str-shown (skwhy-name w)) (str-cat " does not lower: "` → `(str-cat (skwhy-name w) (str-cat " does not lower: "` | R4, the peel clause | B14, B15 |
| M13 | `compile-front.chiral` | `(str-cat " of " (str-cat (str-shown dn) (str-cat ": " (peel-pp a))))` → `(str-cat " of " (str-cat dn (str-cat ": " (peel-pp a))))` | R4, `why-targs` | B15 |
| M14 | `skip-diag.chiral` | `(str-cat (str-shown (skwhy-name w)) (str-cat ": " (skwhy-detail w)))` → `(str-cat (skwhy-name w) (str-cat ": " (skwhy-detail w)))` | R4, the defunc clause | B16, B17, B19 |
| M15 | `compile-emit.chiral` | `collides with the linked runtime): " (str-shown d))` → `collides with the linked runtime): " d)` | R5 | B18 |
| M16 | `parse.chiral` | `      (case (<i w c)` (a whole line) → `      (case false` | the bound | L1, L2, L3 |
| M17 | `string.chiral` | `            ((=i c 92) "\\\\")` → `            ((=i c 92) "\\")` | injectivity, the `\\` row | O1a, O2 |
| M18 | `diag.chiral` | `      ((rl-batch)  m)` → `      ((rl-batch)  (str-shown m))` | once, a relay escaping | O1a, O1b, L3, O3, and every B row relayed as `rl-batch` (B2 to B6, B8 to B10), pinned as measured |
| M19 | `skip-diag.chiral` | `(str-cat (str-shown (skwhy-name w)) (str-cat ": " (skwhy-detail w)))` → `(str-cat (str-shown (skwhy-name w)) (str-cat ": " (str-shown (skwhy-detail w))))` | once, the defunc detail escaped twice | B17, O2 |
| M20 | `surface.chiral` | `(sent "#(u)" (ks-other))` → `(sent "#u" (ks-other))` | the binder's mark | K2 |
| M21 | `string.chiral` | `((and (<=i 32 c) (<=i c 126)) (bytes->str (bslice b i (+ i 1))))` → `((<=i 32 c) (bytes->str (bslice b i (+ i 1))))` | the table's upper bound, bytes 127 to 255 | O3 |
| MP1 | `pretty.chiral` | `((t-global n)  (d-tag "term-name" (d-text (str-shown n))))` → `((t-global n)  (d-tag "term-name" (d-text n)))` | R6, a name leaf | P1 |
| MP2 | `pretty.chiral` | `  (lam (b i) (str-byte-shown b i)))` → `  (lam (b i) (bytes->str (bslice b i (+ i 1)))))` | R6, `pp-esc1` | P2 |
| MP3 | `pretty.chiral` | `      (false (str-cat "#(" (str-cat (i64->str i) ")")))` → `      (false (str-cat "#" (i64->str i)))` | the printer's mark | P4 |
| MR1 | `resolve.chiral` | `(str-cat "resolve: module not found: " (str-cat (str-shown name) "\n"))` → the same with `name` | R7, native | R7n |
| MS1 | `chirality-resolve.sh` | `echo "chirality-resolve: no module '$(_chir_shown "$key")'"` → `echo "chirality-resolve: no module '$key'"` | R7, shell | R7s |

The rows no fixture reaches: `dg-unbound-msg`'s seven arms, `dg-arrow-msg`, `jg-kind-not-erased`'s
`k` (identity on its two values), the other `mf-msg`, `k-msg` and `diag.chiral` arms beside the
ones above, `compile-back.chiral:393`'s `er` (B19 reaches the line with an `er` holding no name),
`compile-emit.chiral:395`, the four `erase.chiral` sites, `asm-reloc.chiral:88`, and the
resolvers' collision and `cannot read` lines. Each takes the same one call as a fixtured join on
the same route.

- **Done when:** Phase 99 prints thirty-five green rows and its twenty-six mutants each killed on
  its pinned red set, Phase 18 and every phase in step 1's check list are green, and the suite
  matches step 0's baseline plus Phase 99.

## 5. Residue and links

- **Deliberately unbuilt:**
  - Which bytes a name or literal may hold, the bidi and homoglyph source (PRB-102), and a
    printed term reading back as source: `surface-syntax/SY8`; the round-trip law `E146`.
  - The size of the type `peel-pp` prints, and the `Doc` path's quadratic cost (PRB-185):
    `checker-core/CK55`.
  - A refused comparison's two types bounded: `E292`.
  - Token length in the reader: `surface-syntax/SY7`. Measured here: a 20,000-byte literal costs
    204 MB to check and a 40,000-byte one 779 MB (`(def g Str "a…")`), so a literal near 45 KB
    reaches the 1024 MB cap before any refusal is built.
  - The command line, and programs that print source by purpose: design `:341-347`.
- **Found while speccing, returned unfixed:**
  - S5: a source def `$applyn1` or data type `$clo` captures the closure pass's synthesized name
    and the program is refused under a cause that names neither (the two repros in §2):
    PRB-196, owner `lowering-and-emit/LE44`.
  - A 40,000-byte literal costs 779 MB to check: PRB-197, owner `surface-syntax/SY7`.
  - A NUL byte anywhere in a source file blinds the shell resolver's import scan, recorded on
    PRB-194:
    `(import "prelude/prelude")` `(def g Str "a`NUL`b")` `(def h I64 (str-len g))` refuses
    `load: unknown name str-len`; the blob is 70 bytes and holds no prelude, since
    `_chirality_deps` (`bin/chirality-resolve.sh:130-145`) greps a binary file for nothing.
    Beside PRB-194's differential, `file-types/K7`.
- **Follow-on:** MO134 (the `E278` and `E289` SPEC revisit, the order table its input); MO130
  (pinning FD-182's and the prior art's sources); `checker-core/CK55`; `E292`; `E278`; `E289`.
- **Related:** [[arcs/parts/checker-core-CK53]], [[arcs/checker-core-arc]], [[banks/attack-position]],
  [[banks/render]], PRB-182, PRB-192, PRB-193, PRB-194, PRB-102, PRB-185, FD-182.

## Audit, SPEC level, 2026-11-08

**Verdict: PASS.** No blocking question. The word inside `#(unresolved)` stays open to the
author's veto (design §5 question 8, `docs/arcs/parts/checker-core-CK53.md:284`); the build does
not wait on it, since `E278` carries the mark and MO134 the text. Read at `a6f2a224`. `git diff
--stat fefd808d a6f2a224 -- lib bin prog` shows only `prog/gate-run-cgroup.chiral` (new, `E257`),
so every `lib/`, `bin/` and `prog/` citation above holds. `tools/test/run-tests.sh` gained Phase 59
(`36c3f70c`), which moved Phase 95 to `:423`. Probes ran `HEAD`'s `bin/chirality-bin` through
`bin/chirality check` under its automatic 1024 MB containment, one at a time, sources under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/aud/`. No
compiler was built and no suite or census ran.

**Probes, this audit.**

| # | probe | result |
|---|---|---|
| A1 | `diff -r` of `lib/` against the drafter's edited tree `e295s/w/lib` | fourteen files differ, the fourteen §3 names; each edited line is a join of §3's table, an import, the brief, `pp-esc1`, a leaf or a mark |
| A2 | each §4 needle, M21 added, counted in `e295s/w` (`e295s/scripts/mutants.py`, then `grep -cF`) | every needle once |
| A3 | `_chir_shown` of §3 over `a` ESC `[2Jb` CR 0x01 DEL U+202E 0xFF `z"q\r` LF TAB `A ~`, bash 5.2, the caller's locale `C.UTF-8` | `a\x1b[2Jb\x0d\x01\x7f\xe2\x80\xae\xffz\"q\\r\n\tA ~`, the form `str-shown` prints (S2) |
| A4 | O3's source on the base binary | `load: row item: "a`, CR, `b`, bytes E2 80 AE, `c`, 9B, `[31m`, 9D, `52;c;`, BEL, `d`, 7F, `"`, all raw |
| A5 | B1 and B12 on the base binary | `load: data redeclared: a` ESC `b`; `… compile-main <- h` ESC `x: extern does not lower: zo` ESC `rk`, as §4's today column reads |
| A6 | `(import "prelude/pr*")` checked from a directory holding `prelude/prXYZ` | `chirality-resolve: no module 'prelude/prXYZ'` (below) |

**The census, re-run.** Every error constructor in the compiler's closure (the 72 modules of
`chirality_blob_file "lib:prog" prog/compiler.prog`) whose argument is computed text was listed by
`grep` and read: `p-err`, `step-err`, `r-err`, `a-err`, `fl-err`, `fr-err`, `ca-err`, `elf-err`,
`er-skip`, `le-skip`, `xi-err`, `xbr-err`, `sbad`, `mf-bad`, `k-msg`'s callers, `close-err`,
`tot-holdout` and `halt`, beside every `str-cat` in those modules. Each site joining source text
is in §3's table or §2's skip-channel row. The texts left unedited join no source text:
`sexp.chiral:220-243` (positions), `sys-check.chiral:35-39` (literals), `totality.chiral:340`,
`:387` (literals; `tot-holdout-msg`'s `why` is one of them), `closconv.chiral:653` and
`closconv-driver.chiral:192` (literal causes), `compile-emit.chiral:315`, `:337` (over
`native-lib` and `buf-lib` alone, `:380`), the crossing at `:387-389`, and the entry at
`compile-front.chiral:485`, `:488` and `compile-emit.chiral:398`. The probe triples in
`compile-back.chiral:393` carry the constructor `cn` as a key into `ex` (`closconv-driver.chiral:188-189`),
which no message prints. Outside the compiler, `bin/chirality` prints only its own command line,
`bin/chirality-resolve.sh` prints at `:192-194` and `:227-230` and nowhere else, and the
programs under `prog/` that read source are the compiler, `resolve.prog`, `wield.prog` and the
census and lint programs named in §1's non-goals.

**The skip channel, verified.** No raw path remains with `lower.chiral` and
`compile-back.chiral:425` unedited. `blame-chain` escapes every element it conses
(`skip-diag.chiral:101`, `:103`, `:112`, `:114`) and its extern leaf through `leaf-label` (`:110`),
which escapes both operands; `format-blame` escapes the entry; `defunc-lines` escapes each record's
name and relays its detail. Each detail is built escaped: `sk-peel`'s through `why-ty`,
`why-targs` and `peel-pp`'s escaped leaves, `sk-defunc`'s from the literal causes above or from
`fails`, whose two texts are `:393`'s escaped `er` and `:425`'s `blame-chain`. `find-skip` and
`compile-back.chiral:367` keep reading the raw names as keys.

**The design's R5 crossing.** Unreachable by construction, and no route is left unguarded:
the crossing's text equals a `crossing-wraps` entry byte for byte (§2's R5 row,
`compile-emit.chiral:232-237`), and a source extern with no wraps row reaches the terminal through
R4's `leaf-label`, which B12 and M10 hold.

**The Shard 3 classes** (`docs/banks/attack-position.md:179-188`), each against a row or mutant.

| class | rows | mutants |
|---|---|---|
| a control sequence the terminal executes | B1 to B19, P1 to P3, R7s, R7n | M1 to M15, MP1, MP2, MR1, MS1 |
| a sequence that makes the terminal answer back | the same rows: each opens with ESC, which the table escapes in every context | the same |
| a sequence that writes the clipboard or opens a link (OSC 52, OSC 8) | the ESC rows, and O3's one-byte OSC 0x9D and BEL | M21 |
| forged lines, a newline or carriage return | B4 (LF and the forged `chirality check: g.chiral OK` line), O3 (CR); every compile row counts its byte 10 | M4, M21 |
| a fake prompt drawn by stripped or partial escapes | O1a, O1b, O2: the escape is injective and removes no byte | M17, M18, M19 |
| source written to read differently (bidi, homoglyphs) | O3's U+202E, printed as `\xe2\x80\xae` | M21 |
| an echoed literal of unbounded length | L1 to L3 | M16 |
| a source name that spells a printer mark | K1, K2 (PRB-193's `#u` capture), K3, P4 | M20, MP3 |

**The escape, checked.** Each output `\` opens one of `\n`, `\t`, `\"`, `\\`, `\xHH`; the five are
prefix-free, the hex is two lowercase digits, and each byte has one form, so the output reads back
to one byte string. The brief's own quotes delimit a literal whose `"` prints `\"`, and no name
holds `"` or `(` (`lib/surface/sexp.chiral:74-78`), so a printed name, literal and mark stay
apart.

**Fixes in place.**

- §1 non-goals: the census programs `prog/paren-audit.prog`, `prog/shape-census.prog` and
  `prog/optimizer-census.prog`, and `prog/wield.prog` as a third writer the joins reach.
- §2, R5: why the crossing is unreachable, cited at `compile-emit.chiral:232-237`, `:264`; the
  entry joins at `compile-front.chiral:485`, `:488` named beside `:398`.
- §2, the phase number: X19's claim on Phase 98 moved to `emitted-speed-X19.md:576`; Phase 95 is
  `:422` at `fefd808d` and `:423` at `a6f2a224`.
- §3: B14 and B15 read `tools/test/samples/e243/`, untracked at `a6f2a224`, so the gate writes
  its own respelled copies of B14 to B17 and B19; the sources are 32 of 1 to 25 lines;
  `duplicate-label.sh`'s `edit` is `:46-54`; the controls are two, K1 and K3; twenty-one mutant
  compilers.
- §4: L1's stderr is 30 bytes, 29 of text and the newline. O3 and M21 added: no row sent a byte
  above 0x7E or a carriage return through a refusal, and no mutant broke the table's upper bound,
  so the bidi class and the one-byte C1 controls had neither. M4's and M18's reasoned sets gain
  the rows the brief's literal reaches. Thirty-five rows, twenty-six mutants.
- §5: S5 is PRB-196 (`lowering-and-emit/LE44`), the 40 KB literal PRB-197 (`surface-syntax/SY7`),
  the NUL route recorded on PRB-194.

**Found while auditing, returned unfixed.** The shell resolver expands an import key as a
pathname glob against the caller's directory: `_CHIR_DEPS=( $out )` (`bin/chirality-resolve.sh:143`,
and `:135` from the cache) is unquoted, so `(import "prelude/pr*")` checked from a directory
holding `prelude/prXYZ` refuses `no module 'prelude/prXYZ'` (A6), and `(import "a b")` reads two
keys. The reader reads one key. A second route of PRB-194's differential, `file-types/K7`; it
prints no control byte once `_chir_shown` lands.

**Owed research.** FD-182's sources and the prior art of §2 stay unpinned (MO130).

**Next step:** implement, §3 step 0, when the binary lock is free.
