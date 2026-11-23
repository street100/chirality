---
element: E412
slug: one-byte-cell-pack-u8
title: **The one-byte cell, pack-u8**
design: arcs/parts/lowering-and-emit-LE94.md
status: audited
updated: 2026-11-23
---

# E412 SPEC: **The one-byte cell, pack-u8**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE94.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Measured 2026-11-23 at `HEAD` `9db8253f`. `E411` landed at `6d43264d` to `7aacbdc2` and promoted
`bin/chirality-bin` sha256 `c772b85b8f621ccc` (2,310,548 B), so the design's build wait is
discharged. `git diff --stat 345cf8a6 9db8253f -- lib prog` touches only
`lib/typing/kernel.chiral`, `lib/typing/refine.chiral` and two gate roots, so the site re-count
taken at `345cf8a6` holds at `HEAD`. The scaffold was written by hand: `pack.py --start` moves the
roster cell and the orchestrating session holds the arc file (residue R1). Probes ran on
shredtower through `tools/contain/remote.sh -m 2048 -c <scratch commit>` (HEAD plus the probe
sources at `prog/e412s/`, no branch), peaks 17 to 21 MB; sources, scripts and logs, no ELF, in
`records/probes/session-5ac3cc62-e412-spec.tar.xz` (its `README` names every probe). Design lines
are cited as `LE94.md:<line>`.

## 1. Deliverable

- **After this runs:** `(extern pack-u8 (-> (refine I64 (>= 0) (< 256)) Bytes))` sits in the
  prelude after `unpack-u16`, and the loader fixes that type, so every module that declares
  `pack-u8` declares it at the byte seat; `nb-pack8` (one `ti-const 1`, one `ti-bnew`, one
  `ti-bput` at 0, `ti-ret`) is appended after the object only in an image that calls it; the
  `prim2lib-table` row maps the name. Every one-byte slice of a packed integer and every
  sixteen-character hex-table read in the tree's code is rewritten onto it: LE94 §2's 76 sites in
  `lib/` and `prog/`, and 19 more §2 below finds in `tools/test/` (95). 29 helper defs under 22
  names are folded; every site's argument is proved a byte by the kernel at load, or the site
  writes the low-byte operation it performs, or a guard refuses through the def's own result. The
  census is re-taken, and the compiler that results reproduces itself.
- **Chosen shape:** Shape R, Shape U, and per helper F or K by its name (`LE94.md:334-352`),
  decision 11 by §5c's per-site forms (`LE94.md:411-475`), the three upstream values by `E411`'s
  rules. Not re-argued here.
- **Non-goals:** narrowing `bget` (`E84` step 1, which retires the W masks); refined seats on
  `pack-u16` and `pack-u32` (LE94 R8); the per-byte `bcat` accumulators' cost (`E84`); a refined
  parameter on `nb-pack8` below the check (R13 below); the stale doc lines of LE94 R6; LE94 R5's
  research.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the compiler that builds the closure's sites | one promotion, `C1 != C2` then `C2 == C3` (`LE94.md:243`, `:511`) | the base compiler has no `pack-u8` row: a def calling it is skipped, `extern does not lower: pack-u8` (probe `bp3`, at `c772b85b`). A `C1` built by the base binary from a blob whose `mach.chiral`, `asm-reloc.chiral`, `compile-emit.chiral`, `tal/bytes.chiral` and `surface/sexp.chiral` call `pack-u8` loses `b1`, `eb1`, `byte1`, `bput-u8` and `sexp`'s byte builders | constrains: two promotions. Step 1 lands the primitive with no closure site calling it; step 2 rewrites the eight closure sites, built by step 1's binary. Neither moves an emitted byte of any existing program (`b1`, `b2`, `eb1`, `byte1` produce the same bytes; link on use), so each is predicted at `C1 == C2`. One arm can move a byte: step 2's R9 `rel32` arm, where a `rel8` length of 128 or more is encoded today (`LE94.md:588-592`); `x-div-imm`'s other arm is today's code for every `d`, `pow2-k` answering at most 62 (`LE94.md:451`). If the `rel32` arm fires inside the compiler's own image, step 2 reads `C1 != C2`, then `C2 == C3`, and the build names the jump |
| `lib/module/loader.chiral:641-652` `load-extern`; `:566-630` `buf-fixed-ty`, `load-extern-buf` | "a module cannot retype the prim": a second extern is `extern redeclared` (`LE94.md:374-378`, probe s7) | s7 ran in a blob holding the prelude. The prelude is imported, never implied (`bin/chirality-resolve.sh`, `lib/module/resolve.chiral:43`), and `erase` maps a prim by name alone (`erase.chiral:183-184`). Probe `bp1`: a root whose blob holds no prelude declares `(extern pack-u16 (-> I64 Bytes))`, compiles, links `nb-pack16` and exits 17, byte 1 of `pack-u16 70000`; `bp2`, the same root at a byte seat, is refused. The seat is whatever the declaring module writes. A prelude-less root declaring `(extern pack-u8 (-> I64 Bytes))` would store the low byte of any `I64`, below the checker | constrains: the loader fixes `pack-u8`'s type as `buf-fixed-ty` fixes the buffer externs' (the E259 precedent, `:517-521`): a `prim-fixed-ty` table holding `pack-u8` at the byte arrow, read in `load-extern` before `load-extern-seal`, a declaration at any other type refused with a new judgement `jg-prim-type`, "a primitive must be declared at its fixed type: pack-u8". `lib/typing/diag.chiral:121` gains the arm, `:517` its message; Phase 24 pins `Judg`'s arm count (`tools/test/arity.sh:552-553`, 52) and moves to 53 in the same commit. The new comparison is spelled with its own binder (`pfty`), so Phase 61's MB1 needle `(case (conv 0 (eval-term nil tyt) (eval-term nil fty))` (`region-buffer.sh:118`) and Phase 60's MS3 (`seal.sh:107`) each still match once |
| `lib/lowering/compile-emit.chiral:456-459` `with-buf-lib`; `:466`; `:468` | Shape U: `with-buf-lib` generalised to any list linked on use (`LE94.md:321-323`) | Phase 61's MB12 needle is `with-buf-lib`'s body line, `(lam (obj) (case (blib-fns (plib-names buf-lib) obj)` (`tools/test/region-buffer.sh:143`); the image composition `:466` is restated in `prog/e266-tail-stack.prog:217` and `prog/tail-area-census.prog:59`; the read set `:468` is Phase 37's M2 needle (`tools/test/extern-honesty.sh:225`), and it must hold `nb-pack8` or every emit is refused ("a prim2lib-table target outside native-lib") | constrains: `with-pack8-lib` beside `with-buf-lib`, its own `blib-fns (plib-names pack8-lib)` test, `with-buf-lib` unchanged; `:466` reads `(with-pack8-lib (with-buf-lib (app-tfn obj ...)))`, and the two restated compositions follow in the same commit; `:468` reads `(app-tfn native-lib (app-tfn buf-lib pack8-lib))`, and extern-honesty's M2 needle is re-cut to that text |
| `lib/lowering/tal/bytes.chiral:211-221`, `:804-816`, `:999` | `nb-pack8` on `nb-pack16`'s pattern, in a list of its own | agrees: `pack8-lib` after `buf-lib`; `nb-pack8-t` after `nb-pack16-t`, registers 0 to 3, so its register count is 4: `ti-fn`'s count includes the parameter's register 0, as `nb-pack16`'s 9 holds registers 0 to 8 (`:211-221`) |
| the 76 sites (`LE94.md:142-219`) | at their lines at `f3030610`, re-audited at `78497dd3` | `git grep '(bslice (pack-u'` over `lib` and `prog` at `345cf8a6` and `9db8253f`: 72 lines, 70 code and the two comments, every code line at the table's `file:line`; the six strays and twins at `e200-coverage-composite.prog:32`, `:99`, `:106`, `e189-widening-multiply.prog:48`, `e266-tail-stack.prog:184`, `gate-shamir.chiral:141` read as quoted (`sites-head-345cf8a6.txt` in the archive) | agrees |
| `tools/test/` | the census reads `lib` and `prog` (`LE94.md:33`, `:501-502`) | `records/author-calls.md:813` rules "every one-byte slice site rewritten onto it so no slice remains", and the session settled R2 on those words (`LE94.md:594`: the count found is no bound). `git grep` over `tools/` (census data aside) finds 9 more pack slices and one comment, and 8 more copies of `gsh-nib`'s table read; `E411` adds Phase 201's two slices (`tools/test/samples/e411/mods/e411/u8.chiral:4`, `prim.chiral:41`), which its SPEC hands to this one (`E411 SPEC:326-332`) | constrains: 19 sites added (rows T1 to T19 below), and the gate's no-slice row reads `lib`, `prog` and `tools` |
| rows 74 to 76 and `apc`'s `hex-digit`, form H (`LE94.md:217-219`, `:348`) | decision 7's form, `(band v 15)` inside the twin | `e200-nib`, `e189-nib`, `ts-hexd` take `d`, a value meant to be a nibble: every caller of the first two passes `(band ... 15)`, `ts-hexd`'s pass `(/ v 16)` and `(% v 16)` of a `bget` read (`e266-tail-stack.prog:191`). A `(band d 15)` written inside narrows an out-of-range `d` silently where `str-sub` trapped, the class the arc's direction rules out (`docs/arcs/lowering-and-emit-arc.md`, "below the type checker means type it") | constrains: a twin's parameter is the nibble `(refine I64 (>= 0) (< 16))`, its body `(case (<i d 10) (true (pack-u8 (+ 48 d))) (false (pack-u8 (+ 87 d))))` wrapped in `bytes->str`, `hex-digit`'s HEAD arithmetic, which proves under `E411` (probes `tw`, `hx1` OK; over `I64`, `twn` and `hx1n` refused). Decision 7's false arm `(bor 96 (band (+ d 7) 15))` (`hx2`, also OK) is not taken: its band wraps `d + 7`, in `[17, 23)`, into the nibble, a mask standing in for the subtraction the `+` form writes, kept by the design only because the four rules before `E411` proved no sum (f2). Callers pass the band they already write, and `ts-hexd`'s two respell `(% v 16)` as `(band v 15)`, the same operation on a non-negative read, and `(/ v 16)` as `(band (shr v 4) 15)`, a W mask over a `bget` read (`hx3` OK; as written, `hx3n` refused: no rule for `/` or `%`). `hex-digit` takes the nibble seat and keeps its HEAD body, whose sums prove under `E411` (`ap` OK). `gsh-nib` and its fixture copies take an `I64` whose low nibble is their own operation (`gsh-hx` passes `(shr v 4)` and `v` of a product that may leave the byte, `prog/gate-shamir.chiral:144-148`): `(case (<i (band v 15) 10) (true (pack-u8 (+ 48 (band v 15)))) (false (pack-u8 (+ 87 (band v 15)))))` in `bytes->str` (probe `gn` OK), each band the low nibble and no wrap |
| `prog/scriba/str-edit.chiral:979` `flat-toggle-case` (row 51) | each letter arm builds the result, the third answers `s` | the census keys a hand verdict on file, def, text and ordinal (`records/bounds-census.md:73`); two arms each holding `(str-sub s 0 off)` make an ordinal 2 no verdict holds, and the tool exits 1 | constrains: the letter's cell is a `Maybe Bytes` from nested direct tests, `(some (pack-u8 (bxor c 32)))` on each letter range and `none` elsewhere, and the splice is written once (probe `ftc2` OK; `ftcn`, a floor test dropped, refused) |
| `lib/crypto/prim.chiral:41-58` and Phase 42 | GF(2^8) in FIPS-197's xtime form, the reduction 27 written (`LE94.md:455`) | `E220` settled the 0x11B form on purpose, "no band 255 on the shift, so it is bit 8 of R283 that clears the bit" (`prim.chiral:3-13`, `E220 SPEC` Q2), and Phase 42's M-11D, M-101 and M3 edit `(def R283 I64 283)` (`tools/test/shamir.sh:82-84`) with red sets pinned in `prog/gate-shamir.chiral:621-627`. With 27 written, `R283` is dead and all three survive. M3 (`R283` to 27, bit 8 dropped) has no meaning in the xtime form, whose shift is masked | constrains: xtime reduces by the polynomial's low byte, `(band (- 0 hi) (band R283 255))`, FIPS-197's `{1b}`; the form loads at the byte type (audit probe `gfr` OK, the 0x11B form `gfr0` refused). For every `R283` with bit 8 set the xtime form and the 0x11B form give the same product at all 65,536 pairs (measured, `gfcheck.log`), so M-11D (285) and M-101 (257) move exactly the products they move today and their pinned sets hold. M3 (`R283` to 27) is equivalent under xtime. Its re-aim at the shift's mask (`(band (shl a 1) 255)` to `(shl a 1)`) yields old M3's products exactly (measured) and is refused at load (`gfm3`), and no loadable edit leaves a product outside the byte once the field's values are typed bytes: the type makes M3's class unconstructible. Phase 42's judge cannot read a refusal as a kill: `mutant` hands the judge the absent fixture's path (`tools/test/shamir.sh:67-77`) and `gsh-mut-row` scores a red set that is not the pinned one as a failure (`prog/gate-shamir.chiral:648-661`), the tree's rule that an unbuilt mutant measures nothing (`tools/test/check-cli.sh:92`). So M3 leaves Phase 42's mutant list (`gsh-mut-names` `:671`, `gsh-pinned`, `gsh-what` `:621-635`, M0 reading five) and its edit becomes a refusal row: the fixture over the scratch `prim.chiral` refused, `cannot prove refinement`, the build's exit and message handed to the judge beside the `mut` lines and read there. `prim.chiral`'s header follows. The revisit of `E220`'s SPEC this owes before step 4 is homed in `E220`'s owning arc (R11) |
| `lib/evidence/pin-text.chiral:124-139` and Phase 50 | `pt-hexv` answers `(band c 15)` and `(band (+ c 9) 15)` (`LE94.md:458`) | Phase 50's M-HEX needle is `(- d 87)` (`tools/test/pin.sh:98`); M-KIV, M-DUMP, M-COLON read `pt-strided` calls, M-TICK `pt-run-go`'s step and M-ESC `pt-esc-ok`'s step (`:99-104`); Phase 116's M24 needle is `pt-dump-go`'s body (`tools/test/samples/e314/mut/M24.new`), which calls `pt-strided` | constrains: under `E411` HEAD's arithmetic proves, so `pt-hexv` keeps `(- d 48)` and `(- d 87)`, its `and` tests nested, answering a `PtDigit` whose field is the nibble; `pt-pair` answers a `PtPair` whose field is the byte, `(+ (* h 16) l)` (L1) (probe `ph` OK, `phn` refused). Where the passes fold into the decoders, a needle the fold removes is re-aimed in the same commit with its red set measured equal before and after |
| mutant needles in files a step edits | none named | `edit` in every gate refuses a needle that matches other than once (`region-buffer.sh:58-66` is the form). Found: Phase 61 MB1, MB12; Phase 37 M2; Phase 42 M-11D, M-101, M3, M-X0 `(sh-split-go secret t n coefs 1 (the`; Phase 43 M-WX `(share x (sr-at x ss))`, M-KEEP; Phase 50 as above; Phase 116 M24; Phase 32 M1, M2 read `(b1 72) (b1 247) ...` literals, which stay | constrains: each step re-reads the needles of every phase whose script names a file it edits; a needle the step must change is re-cut in the same commit and its pinned red set re-measured |
| `prog/scriba/samples/t5_utf8.prog` (row 70) | `mkbytes` at `(List B)`, its callers literal (f6) | the sample is a known failure (`tools/test/run-tests.sh:182`), and Phase 15 pins it red on `unknown name Unit` (`tools/test/row.sh:357-359`), its first line | agrees: the rewrite keeps that first error; nothing else loads it |
| `R13`: `nb-pack8`'s parameter below the check | `E346` types it later (`LE94.md:386-389`) | `E346`'s Q15, as LE-50 narrowed it, bars a refined parameter on any block J binds to an upper name (`E346 SPEC:298-299`), and `E363` carries a loader-fixed prim's result, never its parameters (`E363 SPEC:75`) | constrains nothing here: the kernel proves the byte at every surface call and the loader fixes the seat, so no unproved value reaches `nb-pack8` through any upper route; the drop at the J seam is residue R13, homed at `lowering-and-emit/LE104` |

### Prior art

As the design pinned it: F\*'s `create 1 x` builds a one-element sequence directly (FD-26,
`FSTARSEQ:34`, `:58`); a narrowing at a byte seat is CWE-197 (FD-159). The loader-fixed type
follows the tree's own precedent for the buffer externs (`E259`), whose fixed literal guards an
extern the lowering trusts by name. Queried `records/findings.md` for `fixed type`, `extern type`,
`prelude-less`: no row names how a published toolchain stops a module redeclaring a runtime
primitive at another type (GHC's `GHC.Prim` is wired in and unredeclarable; OCaml's `external`
binds any declared type to a C symbol unchecked): unpinned, owed with LE94 R5. FIPS-197's xtime
stays owed (LE94 R10).

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-72`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check before
> every `cmp`, `(ulimit -s unlimited; ...)` on every build, a stop at `C4`. Steps 1 and 2 change
> the closure and promote. Steps 3 to 12 change no file the closure resolves: each proves it by
> `chirality_blob_file "lib:prog" prog/compiler.prog | sha256sum` equal to step 2's, which
> discharges the rule with no promotion. A step that finds the blob moved stops.

**Where the build happens.** Never on this VM and never in the shared tree. Step 0 makes a
detached worktree `W` of `HEAD` in the session scratchpad; every edit lands in `W`, every build,
gate and suite run goes to shredtower from `W` through `tools/contain/remote.sh -w`, with `-o`
bringing back `bin/chirality-bin` and the logs. A land copies exactly the step's paths into the
shared tree and commits them by pathspec. The forms of LE94 §5c start from the revisit's probe
copies (`records/probes/session-5ac3cc62-le94-rv.tar.xz`, `build.py` asserting each line it
replaces) and the re-audit's (`-le94-reaudit.tar.xz`, `build-ra.py`), rebuilt against `W` and
diffed, `pack-u8` for their local extern.

**The sites.** LE94 §2's table (`LE94.md:142-219`) gives rows 1 to 76 and their forms, amended by
§2 above for rows 51, 74 to 76 and 19's `hex-digit`, and §5c for the D11 rows. The added rows:

| # | site | form |
|---|---|---|
| T1 | `tools/test/crypto.sh:186` `na-b1` (Phase 31's heredoc) | fold: `:206` 1, `:207` 0 L; `:216` `(pack-u8 (bxor (band (bget sealed 0) 255) 1))`, W (probe `na`; unmasked, `nan`, refused) |
| T2 | `tools/test/samples/e141_conformance.prog:35` | L, 0 |
| T3 | `tools/test/samples/e151_string_stdlib.prog:36` `su-t-byte` | kept, R; callers `:37-39` 9, 10, 13 |
| T4-T7 | `e158_doc.prog:73`, `e158_render.prog:60`, `e173_matcher.prog:39`, `e182_arity.prog:37` | L, 1 |
| T8 | `tools/test/samples/e240/open-ro-probe.prog:22` | L, 0 |
| T9 | `tools/test/samples/e338/refuse.prog:42` `rf-nul` | L, 0; the comment `:9` reads `pack-u8 0` |
| T10, T11 | `tools/test/samples/e220_shamir_fixture.chiral:38` `fx-nib`, `e221_refresh_fixture.chiral:43` `fz-nib` | H in `gsh-nib`'s form (§2, probe `gn`), one line each |
| T12 | `tools/test/samples/e240/open-ro-probe.prog:24-25` `hex-digit` | the twin form over the nibble (§2, probe `tw`); callers `:28` band 15 |
| T13 | `tools/test/samples/e248_text_probe.chiral:46` `pr-nib` | the twin form over the nibble; caller `:53` respelled as `ts-hexd`'s |
| T14-T17 | `tools/test/span-over.sh:280`, `:304` `g6-nib`; `:345`, `:403` `g5-nib` (Phase 33's heredocs) | the twin form, each `(declare ...)` line above at the nibble; callers band 15 |
| T18 | `tools/test/samples/e411/mods/e411/u8.chiral:4` `seat-u8` | fold: the module deleted; `h2`, `h3`, `h3n`, `lc1` and `mods/e411/prim.chiral` drop `(import "e411/u8")` and call `pack-u8`. The copy's xtime reduction `27` (`prim.chiral:57`, `R283` dead) reads `(band R283 255)` and its header `:3-13` follows lib's, so no copy keeps the 0x11B header over xtime code (`E411 SPEC:326-332` hands these copies here) |
| T19 | `tools/test/samples/e411/mods/e411/prim.chiral:41` `pm-empty` | `(str->bytes "")` |

Folded: LE94's 27 defs and `na-b1`, `seat-u8`: 29 defs under 22 names.

**Every band the 95 sites' forms leave**, counted at the audit:

| class | n | the bands |
|---|---|---|
| W, the identity on a zero-extended `bget` read, dropped by `E84` step 1 | 11 | LE94's 8 (`sexp` `:200`, `:206`, `:312`; `json` `:226`, `:239`; `gsr-b1`'s `bget` arm; `cc-b1`; `pm-at`), T1's flip, `ts-hexd`'s and `pr-nib`'s high nibble `(band (shr v 4) 15)` |
| E, the low bits of a wider integer, the operation itself | 10 | LE94's 7 (`eval`'s `bput-bytes`; `gsh-tab-go`; `pq-go`'s three octets; the port's low byte; xtime's shift), xtime's reduction `(band R283 255)`, `ts-hexd`'s and `pr-nib`'s low nibble `(band v 15)` for `(% v 16)`. LE94 §5c's `pt-hexv` digit bands are not written: `pt-hexv` keeps `(- d 48)` and `(- d 87)` (§2) |
| H, the low nibble of an `I64`, the def's own operation | 3 defs | `gsh-nib`, `fx-nib`, `fz-nib`, `(band v 15)` in the test and both arms |
| P, UTF-8's continuation bits, the encoding's definition | 6 | `utf8`'s `(band cp 63)`, `(band (shr cp 6) 63)`, `(band (shr cp 12) 63)` across its three longer arms |

Kept as HEAD writes them, outside the count: `grid`'s `bget-u8` (`grid.chiral:67`), the low byte
of a 16-bit read (E), now feeding byte-typed fields; the twins' callers' nibble extractions,
13, each the low nibble of a wider word or the high nibble of a read
(`e200-coverage-composite.prog:36` two, `:42`; `e189-widening-multiply.prog:54`;
`apc.chiral:136`; `open-ro-probe.prog:28` two; `span-over.sh:282`, `:306` two each, `:349`,
`:407`); Phase 201's `prim.chiral` copy, its `pm-at` W and its two xtime E as lib's. Decision 7's
wrap `(band (+ d 7) 15)` is written nowhere (§2). No band stands over a value meant to be a
byte or a nibble whose range is unproven.

### Step 0: preconditions, the worktree, the baseline (no commit)
- `E411` built and promoted (`git log` holds `93f01bbe`; `bin/chirality-bin` sha256
  `c772b85b8f621ccc`, or a later promotion with Phase 201 green).
- No `bin/chirality-bin` LOCK open in `.planning/DISPATCH-QUEUE.md`; steps 1 and 2 each take it
  (one lib-touching build in flight). If `E84`, `E410`, `E346` or `E363` landed since
  `9db8253f`, re-take every line this file cites in the files they touched (`E84`: `json`,
  `sexp`, `chacha`, `asm-reloc`; `E410`: `tal/bytes.chiral`, where `nb-pack8` then takes
  `E410`'s block form) and re-count the W masks (LE94 decision 10).
- Phase 203 free: no `run_phase 203` and none claimed under `docs/elements/specs/` or in the
  queue (190, 191, 193, 194, 196, 197, 199, 201 held at this run). Else the next free number.
- The re-count, in `W`: `git grep -n '(bslice (pack-u' -- lib prog tools ':!tools/bounds-census'`
  gives 84 lines (72 in `lib` and `prog`, 10 in `tools/test`, 2 in `tools/test/samples/e411`),
  and `git grep -n '"0123456789abcdef"' -- lib prog tools ':!tools/bounds-census'` 14 lines: the 12
  code reads of §2 and two that read no digit (`tools/test/samples/e314/e314_gsh.prog:12`, a
  repeated literal; `tools/test/samples/e338/listen-ok.prog:41`, a payload); any other line is a
  new site, classed by §2's rules before step 1.
- The census at the base, one contained run on shredtower from `W`
  (`tools/contain/remote.sh -m 1024 -t 900 -w -- python3 -I tools/bounds-census/census.py ...`,
  peak about 780 MB): its counts and exit are the base step 12 moves from. Sites it cannot class
  that this element does not touch are other elements' (named in the step's report for the
  session to home).
- Save the `gate-check` baseline at the base commit. **Size:** 0 lines.

### Step 1: the primitive, its fixed seat, Phase 203's first rows (closure; promotion 1)
- **Target:** `lib/prelude/prelude.chiral` after `:104`: the extern and a two-line comment
  (the byte seat, the loader's fixed type). `lib/module/loader.chiral`: `lxb-byte`
  (`(lxb-ref (s-ge) (t-lit-i 0) (s-lt) (t-lit-i 256))`), `prim-fixed-ty`
  (`pack-u8` to `(lxb-pw lxb-byte (t-primty "Bytes"))`), `load-extern-fixed` between
  `load-extern`'s `(v-type l)` arm (`:651`) and `load-extern-seal`, comparing by `conv 0` with
  its own binder names. `lib/typing/diag.chiral:121`, `:517`: `jg-prim-type` and its message.
  `lib/lowering/tal/erase.chiral:184`: `(cons (pair "pack-u8" "nb-pack8")` with its line of
  comment. `lib/lowering/tal/bytes.chiral`: `nb-pack8-t` after `:221`
  (`(ti-fn "nb-pack8" 1 4 (t-seq (ti-const 1 1) (t-seq (ti-bnew 2 1) (t-seq (ti-const 3 0)
  (t-seq (ti-bput 2 3 0) (ti-ret 2))))))`, its header naming the seat), `pack8-lib` after
  `:999`. `lib/lowering/compile-emit.chiral`: `with-pack8-lib` after `:459`, `:466`, `:468` as
  §2. `prog/e266-tail-stack.prog:217`, `prog/tail-area-census.prog:59`: the composition.
  `tools/test/arity.sh:552-553`: 53 and the list naming `E412`'s `jg-prim-type`.
  `tools/test/extern-honesty.sh:225`: M2's needle. Phase 203: `tools/test/pack-u8.sh`,
  `prog/gate-pack-u8.chiral` (the judge, built by `judge_build`), `tools/test/samples/e412/`, the
  `run_phase 203` line after 201's; rows A, R, L and mutants MS, MF, MB, MV, ML, MU, MO (§4).
- **Build:** `C1` from the base binary; predicted `C1 == C2`, no closure source calling
  `pack-u8` and no existing image moving. Then Phase 203 rows A, R, L green and each mutant red
  on its set; Phases 24, 37, 61, 66 green; the suite equal to the base plus Phase 203. Promote.
- **Size:** about 45 lines of compiler source; the gate about 220 (script, judge, about 17 roots: A1 to A5, R1 to R10, L1's, `l-rows`).

### Step 2: the eight closure sites and their forced callers (closure; promotion 2)
- **Target:** rows 1, 2, 3, 4, 7, 8, 9, 10 with §5c rows 1, 2 and 4: `compile-emit.chiral`
  (`byte1` folded into its 11 literal calls; the comments `:31-34` and `:68-69` restated);
  `mach/asm-reloc.chiral` (`zeros` body; `eb1` folded on `:109-121`; `e-jcc`'s field at the byte
  type, `:23`); `tal/bytes.chiral` (`bput-u8` at the byte, `:609-612`, its header `:602-608`
  restated); `x64/mach.chiral` (`b1` at the byte; `b2` to `pack-u16`; `one-zero` folded
  `:807`, `:815`; §5c row 1's tables, counts, `x-div-imm`'s test, the `rel8` lengths behind
  `x-jne-over` and `x-jmp-over` with the `rel32` arm, `arg-modrm-rr`, `arg-lo3`, `fjc-cc`);
  `surface/sexp.chiral` (`u8` folded into 7 calls; `CH-LPAREN`, `CH-RPAREN`, `CH-SEMI` at the
  byte as 40, 41, 59); and `lib/protocol/grid.chiral`, §5c row 2, outside the closure but in
  this commit because `bput-u8`'s seat refuses its six computed callers otherwise.
- **G sites here, the false arm each repeats:** `bini-body`'s three tests (the generic encoding,
  as the probe copy reads), `parse-sgr`'s two (the default attribute arm).
- **Build:** `C1` from step 1's binary. `C1 == C2` predicted; a `C1 != C2` is reported with the
  first differing byte and the `rel32` jump that moved it, and `C2 == C3` must then hold. Phase 203 green, Phase 32's M1 and M2
  needles unchanged, the suite equal to step 1's line. Promote.
- **Size:** about 65 lines in the closure, about 85 for §5c rows 1, 2, 4 (`mach.chiral` 65,
  `grid` 21, `asm-reloc` 3, `tal/bytes` 3, less the probe imports).

### Step 3: evaluator, resolver, runtime
- **Target:** rows 5, 6 (`lib/lowering/tal/eval.chiral`, `bput-bytes` E), 11
  (`lib/module/resolve.chiral`, the comment `:54-58` goes), 27 (`lib/runtime/proc.chiral`'s
  `nul-byte` folded: `proc.chiral:183`, `lib/evidence/gate-judge.chiral:90`, `:419`,
  `lib/evidence/test-floor.chiral:313`, `:566`, `prog/samples/t1_child_ctty.prog:18`,
  `t1_child_wiring.prog:22`).
- **Check:** blob unchanged; Phase 116's M23 needle (`eval-instr`) unchanged; the suite.
- **Size:** about 18 lines.

### Step 4: crypto (after R11's revisit)
- **Target:** rows 12 to 17 and §5c rows 5 to 7: `chacha.chiral` (`cc-empty` body, `cc-b1`
  folded, its `bxor` W), `poly1305.chiral` (`pl-b1` folded, `pl-empty` body), `prim.chiral`
  (`pm-b1` folded into `shamir.chiral:70`, `:176`, `shamir-refresh.chiral:119`; `pm-empty`;
  `pm-at` at the byte, W; the GF(2^8) defs at the byte, xtime reducing by
  `(band R283 255)`, the header restated), `shamir.chiral` (`Share`'s `px`, `sh-x` to `sh-ys`,
  `sh-split-go` with L2, `sh-split`'s `or` test nested), `shamir-refresh.chiral` (`sr-w-at` to
  `sr-at`, `sr-at-all`'s `lo` with L3, `sr-reissue`'s test nested). `tools/test/crypto.sh:186`
  (T1). `tools/test/shamir.sh:84` (M3's line becomes §2's refusal row: the fixture over a
  scratch `prim.chiral` with `(band (shl a 1) 255)` to `(shl a 1)` exits non-zero naming
  `cannot prove refinement`, the judge reading both), `prog/gate-shamir.chiral:621-635`, `:671` (M3's arms and name
  go, M0 reads five). `pm-at`'s arms are written `(the B 0)` and `(the B (band (bget bs i) 255))`
  as the revisit's copy writes them: without them the module is refused (audit probe `gfx`).
- **Check:** blob unchanged; Phase 31; Phase 42 with M-11D and M-101 red on their pinned sets,
  the M3 refusal row green, M-X0's needle once; Phase 43 with M-WX and M-KEEP's needles once and
  `M-KEEP`'s red set unchanged; Phase 201; the suite.
- **Size:** about 70 lines.

### Step 5: evidence
- **Target:** row 18 and §5c rows 8, 9: `lib/evidence/pin-text.chiral`, `pt-byte` folded into
  its decoders, `PtDigit` and `PtPair`, `pt-hexv` and `pt-pair` as probe `ph`, the decoders
  taking the byte from `pt-pv`, `pt-run-go`'s `(<i v 0)` arm the bad-digit arm; pin.sh's needles
  per §2.
- **Check:** blob unchanged; Phase 50 with every mutant red on its pinned set; Phase 116's M24
  needle once; the suite.
- **Size:** about 45 lines.

### Step 6: protocol
- **Target:** rows 19 to 26 less `grid`, and §5c row 3: `apc.chiral` (`byte->str` at the byte,
  `hex-digit`'s declare `:45` at the nibble), `inet.chiral` (`byte` at the byte and its header
  `:33`, `Quad`'s fields, `pq-go`'s octets E and `acc`'s V refusal `quad-err "octet out of
  range"`, `pack-sa-in`'s port), `http.chiral` (`url-ok`'s port field, `sock-connect-in`'s
  declare, `:120`'s test nested), `json.chiral` (`byte->str` folded, `:61` the literal
  `"\\r"`; `u8` folded into 12 calls; `utf8` at the code-point seat, P, its two callers guarded
  with `s-err "bad unicode escape"`), `render.chiral` (L), `term.chiral` (`nul-byte` folded:
  `:199`, `:209`, `:292`, `lib/capability/session.chiral:33`, `:43`), `vt-parser.chiral`
  (`apc-cp->str` folded with its V guard, `apc-payload->str` answering a `Maybe`, `:116`'s
  malformed route), `wire.chiral` (`zb` folded). Phase 203 rows I1, I2 and mutant MI.
- **G site:** `http.chiral:120`, the false arm the URL parser's existing refusal.
- **Check:** blob unchanged; Phase 203; Phase 116's M11 to M22 needles once; the suite.
- **Size:** about 80 lines.

### Step 7: tools, element roots, shilpa
- **Target:** rows 28 to 33, 54, 55, 75, 76: `prog/paren-audit.prog`, `prose-lint.prog`,
  `shape-census.prog`, `wield.prog` (`nul-byte` folded); `prog/e263-n-ary-return.prog:36`,
  `prog/e266-tail-stack.prog:36` (L), `:184` and `:191` (`ts-hexd` per §2);
  `prog/e189-widening-multiply.prog:47-48` (`e189-nib` per §2); `prog/shilpa/tools-fs.chiral`
  (L, the comments `:15-17`, `:24-25` go), `prog/shilpa/turn.chiral` (`ag-nul` folded, the comment
  `:25` goes).
- **Check:** blob unchanged; Phases 32, 58, 65, 66, 116 (its `shape-census` subject); the suite.
- **Size:** about 30 lines.

### Step 8: gates
- **Target:** rows 34 to 36: `prog/gate-shamir-refresh.chiral` (`gsr-b1` folded; `:163` V;
  `:176` the pack in each arm), `prog/gate-shamir.chiral` (`gsh-b1` folded; `:214` E; `:252` V;
  `gsh-nib` H).
- **Check:** blob unchanged; Phases 42, 43; Phase 116's M7, M8 needles once; the suite.
- **Size:** about 20 lines.

### Step 9: scriba
- **Target:** rows 37 to 53, `command-loop.chiral:2712` and `prog/scriba/help.chiral:20`'s
  comment. The G sites and the false arm each repeats, measured: `command-loop.chiral:1803`
  `(vim-line-read label dims acc)`; `:2712` `(beep-recurse s vm-insert pending-none)`; `:3030`
  `(kh-loop s all filt top true)`; `:3162` `(qr-read acc)`; `:3220`
  `(let (_ (put bel-byte)) (isearch-loop dir query anchor current s))`, two lines;
  `keymap.chiral:217`, `:224` `(i64->str code)`; `minipuffer.chiral:96` `st`;
  `vim-mode.chiral:100` `none`. No repeated arm holds a `str-sub` or `bslice`, so no census
  ordinal moves. `str-edit.chiral:979` as `ftc2`; `:1108` V. Phase 203 row I3.
- **Check:** blob unchanged; Phase 203; the suite.
- **Size:** about 55 lines.

### Step 10: samples
- **Target:** rows 56 to 74: `prog/samples/*` (L; `slices4_open_create.prog:8` deleted),
  `prog/scriba/samples/t5_utf8.prog`, `t5_vt_parser.prog` (`mkbytes` at `(List B)`), the
  `e200` strays `(cover (pack-u8 0))`, `(cover (pack-u8 255))` and `e200-nib` per §2 with its
  declare `:31`.
- **Check:** blob unchanged; Phases 15 (t5_utf8 still red on `unknown name Unit`), 33; the suite.
- **Size:** about 30 lines.

### Step 11: fixtures outside `lib` and `prog`
- **Target:** T1 is step 4's; T2 to T19.
- **Check:** Phases 14, 17, 19, 24, 33, 42, 43, 50, 95, 135, 201, and every phase dispatching
  `e141_conformance` or `e151_string_stdlib`; the suite.
- **Size:** about 30 lines.

### Step 12: the census re-taken, Phase 203's last rows
- **Target:** `tools/bounds-census/census.tsv` regenerated, `verdicts.tsv:34`, `:51`, `:52-53`
  deleted; `records/bounds-census.md`, a new re-take section with the counts line, the two
  `census mutant` lines re-pinned (mutant A's `wire.chiral` line moves by the one line `zb`
  takes); Phase 203 rows N1, N2 and mutant MN.
- **Check:** two runs, `PYTHONHASHSEED` 1 and 2, each through `tools/contain/remote.sh -w` on
  shredtower, one at a time, byte-identical tables,
  exit 0; against step 0's base, C1 falls by 73 (the 70 pack rows, two `e200`, `gsh-nib`), C2 by
  the two hand-verdict twins, and `ts-hexd`'s row leaves whatever class step 0 read; no other row
  changes class; Phase 116 green on the new line; the suite equal to step 11's plus N1, N2.
- **Size:** about 10 lines of record and verdicts, and the regenerated table.

**Totals:** 12 commits, two promotions, about 630 changed lines and the gate, about 93 files: LE94's 68, the loader, `diag.chiral`, `arity.sh`, `extern-honesty.sh`, `tail-area-census.prog`, `shamir.sh`, 13 fixture files under `tools/test` and six under Phase 201's samples.

## 4. Conformance gate

- **Baseline:** step 0's `gate-check` baseline; Phase 203 absent; the base compiler skips a def
  calling `pack-u8` (`bp3`).
- **Named phase:** 203, `run_phase 203 "the one-byte cell, pack-u8 (E412)" pack-u8.sh`.
- **Form:** a native gate on Phase 116's model: the front end builds and judges nothing, every
  verdict is a row of `prog/gate-pack-u8.chiral` built by `judge_build` once, over the base, and
  run last, reading the lines the rows' roots print. Expected bytes are the script's own literals;
  no golden is cut by running the code (the rule `tools/test/span-over.sh:10-13` states). A
  mutant of a compiler-closure file (MS, MF, MB, MV, ML, MU, MO) is a scratch `lib/` copy from
  which the base binary builds a mutant compiler, and every A, R and L root is rebuilt by it, since
  the block, the table and the loader live in the compiler and a judge built once never sees
  them; MI and MN build over a scratch copy with the compiler under test, as Phase 42's fixtures
  do. Each needle matches once in its file; MS edits two files, the prelude's seat and the
  loader's literal, since either alone is refused at load or inert. A refused edit reads red; a
  mutant compiler or fixture that does not build measures nothing (`tools/test/check-cli.sh:92`)
  and fails the row. Every build, row and mutant runs on shredtower through
  `tools/contain/remote.sh -w` from `W`; each red set below is the prediction, measured and
  pinned whole.
- **Rows:**

  | row | want | holds |
  |---|---|---|
  | A1, A2 | runs, prints `0 1`, `255 1` | `(pack-u8 0)`, `(pack-u8 255)`: the byte and `blen` |
  | A3 | prints `44 1` | `(pack-u8 (band v 255))`, `v` 300 read at run time |
  | A4 | prints `200 1` | a variable under nested direct guards |
  | A5 | prints `7 1` | a root with no prelude declaring `pack-u8` at its fixed type |
  | R1, R2 | refused, `cannot prove refinement` | `(pack-u8 256)`, `(pack-u8 -1)`: a call outside `[0, 256)` refused at check |
  | R3 to R6 | refused, `cannot prove refinement` | an `I64` parameter; a guard written with `and`; `(the (refine I64 (>= 0) (< 256)) 300)`; a let alias applied to 300 |
  | R7 | refused, `type mismatch` | `pack-u8` handed where `(-> I64 Bytes)` is wanted |
  | R8 | refused, `extern redeclared: pack-u8` | a second extern in a prelude blob |
  | R9 | refused, `a primitive must be declared at its fixed type: pack-u8` | a root with no prelude declaring `(extern pack-u8 (-> I64 Bytes))` and calling it at 300 |
  | R10 | refused, the same | that root at `(refine I64 (>= 0) (< 128))` |
  | L1 | ELF equal | a root naming no `pack-u8` emits the ELF the parent commit's compiler emits |
  | L2 | a line of `l-rows` | `with-pack8-lib` appends `nb-pack8` once to an object calling it and nothing to one that does not |
  | L3 | a line of `l-rows` | no `ti-call` in `native-lib`, `link-lib`, `buf-lib` or `pack8-lib` names `nb-pack8` |
  | L4 | a line of `l-rows` | `pure-lib-offender` over the step-1 read set answers none; `l-rows` is a root importing `lowering/compile-emit`, built by the compiler under test over the lib under test, so a mutant reaches it |
  | I1 (step 6) | `bad unicode escape` | a JSON string holding `\uZZZZ` |
  | I2 (step 6) | `act-ignore` | an APC string holding a code point above 255 |
  | I3 (step 9) | line unchanged | `flat-replace-char` at code 300 |
  | N1 (step 12) | count 0 | `(bslice (pack-u` over `lib`, `prog`, `tools` of the tree under test (census data aside); `"0123456789abcdef"` read by no `str-sub` |
  | N2 (step 12) | count 0 | none of the 95 sites' old text at its file in the tree under test |

- **Mutants, each run, each red on its set:**

  | mutant | edit | red |
  |---|---|---|
  | MS | the seat widened to `I64` in the prelude and the loader's fixed type: a `pack-u8` that truncates silently | R1 to R4, R6, R7, R9 (each loads; R1's root then prints `0 1` for 256). R5 stays green: its `the` is refused at any seat |
  | MF | `pack-u8` dropped from `prim-fixed-ty` | R9, R10 (R9 runs and prints `44 1`) |
  | MB | `nb-pack8`'s `ti-const 1 1` to 2 | A1 to A5 |
  | MV | `nb-pack8`'s `ti-bput 2 3 0` stores register 3 (the zero) | A2 to A5 |
  | ML | `nb-pack8` appended to `native-lib` (Shape N) | L1 |
  | MU | `with-pack8-lib`'s test answers false | A1 to A5, L2 |
  | MO | `pack8-lib` dropped from `:468`'s read set | A1 to A5, L1 to L4 (every emit refused, `E204 pure library REFUSED emit`, `l-rows`'s own included) |
  | MI (step 6) | in a scratch `json.chiral`, the guard's out-of-range arm at `scan-uescape` answers the replacement character, `(scan-str-go b (+ i 4) (bcat acc (utf8 65533)))`, as a lone surrogate does (`json.chiral:206`), in place of `(s-err "bad unicode escape")` | I1 (the root loads and prints the string with U+FFFD). The guard removed outright is refused at load, R3's class, and measures nothing as a mutant |
  | MN (step 12) | `zb` restored in a scratch `wire.chiral` | N1, N2 |

- **Image:** step 1 and step 2 each promote at two consecutive generations agreeing,
  `C1 == C2` predicted, `C1 != C2` then `C2 == C3` at step 2 only where §2's `rel32` arm fires
  in the compiler's image, a stop at `C4`.
- **Expected:** Phase 203 at 19 rows (A 5, R 10, L 4), 7 mutants and M0 after step 1, 24 rows and
  9 mutants after step 12; every other phase as the baseline, with the re-cut needles red on their unchanged sets
  and Phase 116 on the re-taken line.
- **Done when:** Phase 203 is green with every mutant red on its set, N1 reads zero over `lib`,
  `prog` and `tools`, the census re-take exits 0 on two seeds, and step 2's compiler reproduces
  itself.

## 5. Residue and links

- **R1.** The roster cell at `docs/arcs/lowering-and-emit-arc.md` (LE94's row) moves `minted` to
  `specced`, and its site count reads 95; the catalog and ledger rows read 95 sites, 29 helper
  defs under 22 names, and the loader's fixed seat. The session's edits.
- **R11.** A `revisit` of `E220`'s SPEC with this element's step 4 as trigger, before step 4
  lands, homed as `crypto-primitives/K81` (`E220`'s roster row is `crypto-primitives/K59`, the
  crypto lane's): Q2's masked 0x11B form becomes xtime at the byte type, the shift masked and the
  reduction `(band R283 255)`, `R283` still the polynomial; M-11D's and M-101's sets hold (the
  two forms agree on every `R283` with bit 8 set); M3's class is unconstructible and its edit a
  refusal row, so F2 keeps no mutant; steps 6 and 7 name `pm-b1` (M-ALLOC, M-CAT), which step 4
  folds into `pack-u8`, and Z2's allocation pins move with a one-byte cell if step 6 lands first.
- **R12.** `E410`'s SPEC re-counts the library blocks if this element lands first (`nb-pack8`
  joins them and `pack8-lib` joins the read sets); if `E410` lands first, `nb-pack8` is written
  in its block form. Whichever lands second re-counts.
- **R13.** Homed at `lowering-and-emit/LE104`: a refined parameter carried across J. `nb-pack8`'s
  parameter is `tt-i64` below the check, since Q15 bars a refined parameter on a J-bound block
  (`E346 SPEC:298-299`) and `E363` carries a fixed prim's result only (`E363 SPEC:75`). The byte
  range is proved at every surface call and the seat fixed at load, and the lower level drops
  it; the arc's direction ("below the type checker means type it") owns the drop. The row carries
  a fixed prim's refined parameter to its block as `tt-rng` and admits it where every caller's
  register holds `E363`'s carried fact.
- **R15.** What the fixed seat closes, and what it leaves to `lowering-and-emit/LE103`. This
  element refuses `pack-u8` declared at any type but its fixed one, in any module, prelude or not
  (R9, R10; MF reddens both). Every other name `prim2lib-table` maps (`erase.chiral:158-202`: the
  string and byte operations, `pack-u16`, `pack-u32` and their unpacks, `bget`, `brepeat`,
  `bover`, the backend names), less the buffer operations `buf-fixed-ty` already fixes (`E259`),
  is still declared at whatever type a prelude-less root writes and linked by name (probe `bp1`:
  `pack-u16` at `I64` ran). `LE103` fixes them all; `prim-fixed-ty` and `jg-prim-type`, whose
  message names the primitive and not the byte, are the table and the judgement it extends, and
  this element's one row is its first. `LE104` closes the lower half: `nb-pack8`'s parameter
  typed at the J seam, where R13's drop sits.
- **R14.** LE94 R4 holds: `E84`'s SPEC quotes lines steps 2, 4 and 6 rewrite, and takes a
  revisit if this element lands first.
- **Carried from the design:** R5, R6, R8, R10 (`LE94.md:570-592`, `:678-682`).
- **Follow-on:** `E84` (the W masks drop at its step 1), `E286` (the `(the B ...)` arms become
  literals), `E346`, `E363`, `E410`.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE94`, `LE77`,
  `records/author-calls.md:813`, `E411`, `E220`, `E259`, `E314`, PRB-142, FD-26, FD-159.

## 6. SPEC audit, 2026-11-23

`pipeline-audit` at SPEC level, at `3372137f`; `lib`, `prog` and `tools` unchanged since
`9db8253f`, where the SPEC measured, and `bin/chirality-bin` still `c772b85b8f621ccc`
(`93f01bbe`). **Verdict: PASS**, sixteen FIXes, no FLAG.

**What holds.** The re-count reproduces: 72 lines in `lib` and `prog` (70 code, the two comments
at `file-io.chiral:31` and `tools-fs.chiral:25`), 12 more in `tools` (10 under `tools/test`, one
of them `refuse.prog:9`'s comment, and Phase 201's two), and the 19 T rows cover the 11 pack
slices and 8 table reads outside `lib` and `prog`: 95. Every `file:line` this audit opened says
what §2 says: the loader's `load-extern` (`:641-652`), `buf-fixed-ty` and the E259 comment, `Judg`
at `diag.chiral:121` and its messages at `:517`, Phase 24's 52 (`arity.sh:552-553`), MB1, MB12,
MS3 and M2 each once, `with-buf-lib` and the two restated compositions, the prelude after
`:104`, the table row after `:184`, `flat-toggle-case` at `:979`, Phase 42's three `R283` needles
and pinned sets, Phase 50's M-HEX. The two promotions reach their agreements as §3 states them:
step 1 puts no `pack-u8` call in the closure, so the base binary builds it and `C1 == C2`; step 2
is built by step 1's binary, the first that lowers `pack-u8` (`bp3` shows the base cannot), and
moves a byte only through R9's `rel32` arm (FIX 2). The fixed seat refuses `pack-u8` at any other
type in any module (R9, R10, MF); R15 now states what it leaves to `LE103` (every other
`prim2lib-table` name, `bp1`) and `LE104` (the parameter at the J seam). `flat-toggle-case`
through a `Maybe Bytes` writes the splice once, proves the letter cell by `bxor` under nested
tests (`ftc2` OK, `ftcn` refused) and leaves no ordinal for a hand verdict. M-HEX is kept and
still loads under the nibble field: `(- d 97)` over `[97, 102]` is `[0, 5]`, so it reddens on its
pinned set rather than being refused. The census re-take moves C1 by 73 and C2 by 2, each row
named. Phase 203 is free (`E414` claims 202, `E413` 205).

**Measured on shredtower** through `tools/contain/remote.sh -m 2048 -c <scratch commit>`, peaks
9 and 20 MB; sources and logs, no ELF, in `records/probes/session-5ac3cc62-e412-audit.tar.xz`:
`gfr`, step 4's GF(2^8) at the byte type reducing by `(band R283 255)`, loads; `gfr0`, the 0x11B
form at the byte type, and `gfm3`, the SPEC's re-aimed M3, are refused at load; `gfx`, the same
defs with `pm-at`'s arms unannotated, is refused. `gfcheck.py`: the two forms agree at all 65,536
pairs for 283, 285 and 257, M3 at 27 is equivalent under xtime, and the shift-unmasked form equals
old M3. Phase 203's mutants and Phase 42's re-cut run at the build, from `W`, on shredtower; no
gate exists to run them at this stage.

**FIXes.**
1. `nb-pack8`'s register count is 4, not 3: `ti-fn`'s count includes register 0 (§2, step 1).
2. Step 2's agreement: only R9's `rel32` arm can move a byte (`x-div-imm`'s other arm is today's
   code, `pow2-k` at most 62), so `C1 == C2` is predicted and `C1 != C2` then `C2 == C3` is the
   one alternative (§2, step 2, §4 Image).
3. The twins take `(+ 48 d)` and `(+ 87 d)` (`tw`, `hx1`); decision 7's `(band (+ d 7) 15)`, a
   wrap standing in for the subtraction, is written nowhere; `gsh-nib`, `fx-nib`, `fz-nib` take
   `gn`'s form, the band their own low nibble (§2, T10 to T17).
4. M3: Phase 42's judge scores a mutant refused at load as a failure (`shamir.sh:67-77`,
   `gate-shamir.chiral:648-661`), so "red as does not load" was aimed at nothing; M3's class is
   unconstructible at the byte type and its edit becomes a refusal row, the mutant list five (§2,
   step 4).
5. Step 4 writes `pm-at`'s arms with `(the B ...)`, as the revisit's copy does (`gfx`).
6. The band inventory: E is 10, not 11 (LE94's 7, `pt-hexv` writing none, `(band R283 255)`
   added); H, P and the bands kept as HEAD writes them are counted and classed (§3).
7. Step 0's table grep reads 14 lines, the two that read no digit named.
8. The census runs go through `remote.sh -w` on shredtower (steps 0, 12).
9. T18: Phase 201's `prim.chiral` copy reduces by `(band R283 255)` and its header follows lib's.
10. §4's form: closure mutants build a mutant compiler; L2 to L4 are lines of a root built by the
    compiler under test, so MU and MO reach them; MS edits two files; red sets are measured and
    pinned whole; N1 and N2 read the tree under test.
11. MS's red set drops R5, whose `the` is refused at any seat.
12. MO's red set is A1 to A5 and L1 to L4: every emit is refused.
13. MI is re-aimed at a loadable edit (the guard's arm answering U+FFFD); the guard removed is
    refused at load and measured nothing.
14. Phase 203 holds 19 rows after step 1 and 24 after step 12, not 21 and 28; step 1's root count.
15. R13 is homed at `lowering-and-emit/LE104`; R15 states what this element closes and what
    `LE103` and `LE104` close.
16. R11 is homed at `crypto-primitives/K81`, registered by this audit (`E220`'s roster row is
    `K59`, the crypto lane's), and widened to `E220`'s steps 6 and 7, which name `pm-b1`, and Z2.

**Prior art.** As §2 states; no new `FD` row. FIPS-197's xtime (LE94 R10) and how a published
toolchain stops a runtime primitive's redeclaration (LE94 R5) stay owed.

**Next:** `crypto-primitives/K81`'s revisit before step 4; implement from step 0.
