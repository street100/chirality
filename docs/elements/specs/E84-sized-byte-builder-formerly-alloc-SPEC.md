---
element: E84
slug: sized-byte-builder-formerly-alloc
title: **Sized byte builder (formerly alloc-dps)**
design: arcs/parts/memory-discipline-M4.md
status: audited
updated: 2026-11-08
---

# E84 SPEC: **Sized byte builder (formerly alloc-dps)**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/memory-discipline-M4.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `5637b167`, `bin/chirality-bin` sha256 `17a6769dc042…`, the binary the design's
§10 and §11 probed. `HEAD` reached `4389277a` while this ran (`E283` moved to Phase 78, `E284`
specced at Phase 79), with no change under `lib`, `prog`, `bin` or `tools`. Every `lib/`,
`prog/` and `tools/` line below was read by `git show HEAD:`, since the shared working tree's `lib/` and `prog/` carry other lanes' uncommitted edits
(`lib/lowering/tal/sys.chiral`, `lib/runtime/proc.chiral`, `lib/evidence/*`,
`prog/scriba/*`, `tools/test/run-tests.sh`). The probes in §2 ran on that binary over a
`git archive` of `bin`, `lib` and `prog` at `HEAD` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e84s/`,
each a single `bin/chirality check`; no program was run. `pack.py E84 --spec --start` wrote
this file's scaffold and moved the roster cell `memory-discipline/M4`
(`docs/arcs/memory-discipline-arc.md:103`) from `designed` to `specced`; it wrote nothing else.

## 1. Deliverable

- **After this runs:** `lib/memory/build.chiral` holds a total byte builder. A linear
  `Bld s n c` carries its cursor in its type; `bld-put` writes one byte, typed
  `(refine I64 (>= 0) (< 256))`, at the cursor and advances it by one; `bld-done` finishes
  only at `c >= n` and `bld-cut` seals at the cursor; `seal-bld` allocates before its block
  runs, answers `no-room` as a value when the arena cannot commit the cell, binds the block's
  own length `m` to the value it allocated, and freezes the block's result as `Bytes` with no
  copy; `bytes-concat` sums a chunk list under a declared ceiling and fills it once. `bget`
  and `bbuf-get` return a byte and `bbuf-put` takes one. Emit's image, a JSON string, a source literal,
  `chacha-xor`, `read-fd-go` with its four copies, and `recv-all` are filled through it, every
  output byte-identical to today's except that the JSON decoder refuses a `\u` escape holding
  a non-hex digit (PRB-145). Each of the twenty classes of Shard 1 of
  `docs/banks/attack-position.md` (`:69-88`) has a gate row, a run mutant, or a named limit
  with its owner (§4, *The sweep*).
- **Chosen shape:** design §10.3 as fixed by its audit (§11.3): Shape A of §9.4 (one sized
  fill, sealed with no copy), surfaced as the typed builder of §10.3, the block binding `m`.
  The ruling at `records/author-calls.md:751` (*"a total chirality primitive"*, *"secure as
  shit"*) settled the surface; the design's §10.6 questions 13 to 16 and 20 to 22 are its
  resolutions. Three mechanisms the design left open are this SPEC's, forced by the code (§2):
  the failed allocation is a TAL instruction reaching the arena as `ti-bnew` does; every fill
  checked against a second walk allocates one guard byte above its bound; and each multi-byte
  unit is written one byte per recursion from loop state, with no continuation.
- **Non-goals:**
  - A bulk write on `Bbuf` or `Bld`: design §9.5 question 10, `E259`'s operation set.
  - A typed multi-byte put at `(<= (+ c k) n)`: `E41` (`substrate-floor/SU16`), §10.5 K-b.
  - A read straight into a builder (a read-into crossing): §9.2, no row holds it.
  - `emit-program`'s two function-local quadratics: design §5 question 6, owed rows.
  - The secrecy label and an eager wipe: `crypto-primitives/K68`, `custody-executes/CU4`.
  - A fourth `E82` scope around `emit-program`: §9.5 question 9.
  - `bget`'s index: `diagnostics/L7`, `enforcement/N22`. The read half of class 2 stays
    theirs (design §10.4 row 2).
  - `E84`'s names in `E262`'s table: whichever of the two builds second writes them (design
    §11.5 R3); this SPEC writes them into `load-extern-buf` (§3 step 2).
  - The row name `alloc-dps` and group `discipline`: design §9.5 question 12, the arc owner's.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the seal arm, `lib/lowering/upper/seal-erase.chiral:36-44` (`sle-here`, `sle-var`), `:45-77` (`sle-sub`), `:97-103` (`sle-arm4`) | a fourth arm binding `m` and `b` by `let` (design §10.3, §11.5 R2) | `seal-bld` takes `n`, `e` and the block, the three arguments `sle-arm4` already matches at `f2` (`:113`). Its block has three binders, `s`, `m`, `b`, so in its body index 0 is `b`, 1 is `m`, 2 is `s`. `sle-var` hard-codes two binders and substitutes closed terms (`:38-44`); every walker passes `d` alone (`:50-77`). The arm must evaluate the caller's `n` once, so `n` is bound first and `no-room` reads that binder | constrains: `sle-sub` and its five walkers take a binder count `k` (2 for `seal` and the `E259` arms, 3 for `seal-bld`), and `sle-var` dispatches on it: at `k = 3`, `d` becomes `t-var d` (the cell's `let`), `d + 1` becomes `t-var (d + 1)` (the length's `let`), `d + 2` the closed `Unit` type, and every index above moves down by one. The arm's term is in §3 step 3 |
| the lowering of the three operations, `lib/lowering/upper/lower.chiral:232-267` (`mk-slot-get`, `mk-slot-put`, `mk-calls`), `:332-339` (`emit-call`) | `bld-put` lowers to `i-bput` by name in `mk-slot-put`; `bld-cut` is `bbuf-used`'s store; `bld-done` lowers to its argument | a `w` seat is a run-time operand and a `0` seat is erased (`nb-bbuf-new` takes `n` and the fill, `lib/lowering/tal/bytes.chiral:925-926`), so `bld-put`'s sources are `(c b v)`, not `mk-slot-put`'s `(p i v)`, and `bld-cut`'s are `(c b)`. `bld-put` answers the handle, where every slot store answers `Unit` through `mk-unit-after` (`:230-231`). `emit-call` always answers the fresh `d` it hands `mk-calls` (`:337`, `:339`). `Instr` has no move (`lib/lowering/tal/ssa.chiral:27-37`) | constrains: `emit-call` routes the three names before `mk-calls`. `bld-put` emits `(i-bput b c v)` and answers `b`'s own register, typed `Bld`, so a put is one store and nothing else. `bld-cut` emits `bbuf-used`'s store with `c` as the value, then `(i-prim d "bld retype" (b) ret)`; `bld-done` emits that retype alone. `"bld retype"` erases to `nb-id`, one call per fill and never per byte |
| the failed allocation, `lib/lowering/tal/sys.chiral:133-163` (`nb-arena-commit`), `:176-202` (`nb-arena-grow`); the stub, `lib/lowering/x64/mach.chiral:543-560`; `x-gbnw`, `:691-705`; E204, `lib/lowering/compile-emit.chiral:290-342`; the link, `:369-380`; `link-lib`, `lib/lowering/tal/sys-linkage.chiral:98` | *"the fallible byte-cell allocation and a commit returning its code in `lib/lowering/tal/bytes.chiral` and `sys.chiral`, about 60"* (design §10.7) | the reserve, the committed end and the bump pointer are labels in `x-fin` that only Mach code reads (`mach.chiral:545-560`, `:597`); no TAL instruction names them, and `nb-arena-grow` gets them from the machine stub as arguments (`sys.chiral:166-175`). E204 refuses a `buf-lib` routine that calls outside `native-lib`, and a prim routed outside it (`compile-emit.chiral:310-312`, `:331-336`); the commit's `mprotect` is `nb-sys-mprotect`, in `link-lib`. `native-lib` and `link-lib` are linked whole into every image (`:379`), so a routine added to either, or a change to `nb-arena-commit`, moves every program's bytes. `ti-bnew` reaches the arena as substrate, which E204 does not walk (`:296-297`) | constrains: the room check is a TAL instruction, `ti-broom (dst) (len)`, selected through the `Alloc` seam as `ti-bnew` is (`lib/memory/alloc.chiral`, `alloc-growing.chiral`, `alloc-fixed.chiral`), lowered by two new `Mach` fields (`emit-core.chiral:167`'s form). The growing form calls `nb-arena-try`, a new routine in `sys.chiral`, kept out of `sys-lib` (`sys.chiral:2182-2184`) and so out of `link-lib`, linked only into an image whose code holds a `ti-broom` (the `with-buf-lib` walk's form, `:344-372`). `nb-arena-commit` and `nb-arena-grow` are not touched, so no image that never calls `seal-bld` moves. Size about 190 lines over 13 files, against the design's 60 (§3 step 2) |
| the pinned names, `lib/module/loader.chiral:509-631` | `Bld` and `Bdone` join `load-extern-buf`'s pinned names with the constructor check, about 15 lines (design §10.7) | `buf-carriers-empty?` (`:611-613`) needs all five `E259` carriers in the `Sig`, and `lxb-empty?` answers `false` for an absent data (`:607-610`), so a module declaring a pinned name without importing `memory/buf` is refused `jg-buf-ctor`. Each pinned type is a hand-built `Term` literal (`:523-602`). `Bld` is a porttype, which the `Sig` holds as a linear atom (`lib/typing/kernel.chiral:233-242`, `latoms`). The arm builds `built` and `no-room` by name, so a `BuildR` declared with other fields would type the arm's result as something it is not, as a lying `Unit` would (`seal-unit-ok?`, `:506-507`). `lxb-nb-put` serves `hbuf-put` and `bbuf-put` alike (`:555-556`, `:579`, `:589`), and `lxb-nb-new` and `lxb-nb-grow` take their fill at `lxb-i64` for `bbuf-new` and `bbuf-grow` (`:553-554`, `:559-560`, `:588`, `:591`) | constrains: `build.chiral` imports `memory/buf`. A second group, `bld-fixed-ty`, holds the four literals; it requires `Bld` among `sig-latoms` with no data of that name holding a constructor, `Bdone` constructorless, and `BuildR` exactly `built (b Bytes)` then `no-room (n I64)`; any miss refuses as `jg-buf-type` on the name being loaded, so `Judg` gains no arm and Phase 24's counts do not move. `bbuf-put` gets its own literal, its value at the byte range, and `hbuf-put` keeps `lxb-nb-put`; `bbuf-get` gets its own literal, its result at the byte range, and `hbuf-get` keeps `lxb-nb-get` (revisit, PRB-169); `bbuf-new` and `bbuf-grow` get their own literals, the fill at the byte range, and `hbuf-new` and `hbuf-grow` keep theirs (audit, class 5). About 80 lines |
| `bget`, `lib/prelude/prelude.chiral:97` | narrowed in two lines, after a count of what the narrowing refuses (design §10.3, §11.4 item 4) | `bget` lowers to a zero-extending load (`x-movzx-byte`, `mach.chiral:631`; `n-bget` in `erase.chiral:176-179`). 207 lines in 38 files under `lib/` and `prog/` apply it at `HEAD`. The prelude is source inside every blob, so a scratch `lib/` with only `:97` narrowed is checked by the base binary with no compiler build | constrains: the census runs at step 0 on the base binary over every root, and step 1 rewrites each refused root before the narrowing commits |
| `bbuf-put`, `lib/memory/buf.chiral:60` | narrowed with its pinned type | `tools/test/samples/e259/w3_bbuf_rmw.prog:16-18` writes `(step (bbuf-get …))`, an unrefined `I64` that is at most 247 by arithmetic, so it is refused once `bbuf-put` narrows. `r_bytes.prog:12-13` writes literals and loads; `bbuf-fill-from` (`buf.chiral:87`) writes `(bget b i)` and loads once `bget` narrows; `l16_bbuf_put.prog` stays refused. `bbuf-new` and `bbuf-grow` (`buf.chiral:59`, `:62`) take a fill `I64` written into every fresh slot and masked by the same `dl` store; every caller under `lib/`, `prog/` and `tools/test/samples/` passes the literal 0 (audit census: 13 calls in 12 files; each `l1x` loader row declares its subject before its inline `bbuf-new`, so the loader refuses the subject first and no Phase 61 verdict moves). `bbuf-get` (`buf.chiral:61`) returns a bare `I64` though it lowers to `i-bget` (`lower.chiral:239`), the zero-extending load `bget` lowers to, so with the put narrowed `(bbuf-put … (bbuf-get …))` is refused (revisit probes g1c, g3c, `cannot prove refinement`; PRB-169) | constrains: W3 writes `(band x 255)` under `E275`, the same value, in step 1; the two fills narrow with `bbuf-put`, so class 5 has no masked route left on `Bbuf`; `bbuf-get`'s result narrows with them, so a byte slot copies to a byte slot with no mask (probes g1, g3 load) |
| a long walk, design §10.3 *"a long walk meets `(<i c n)` false with plan left, and that arm answers the same error"* | the arm answers emit's error | inside the block the only ways out are `bld-done` and `bld-cut`, both a `Bdone`. At `c = n` with plan left, `bld-cut` seals `n` bytes, which no `blen` comparison tells from an exact fill. The block's row `{st s, e}` admits `halt` where `e` does, which is a process exit and not a value | constrains: **the guard byte.** A fill checked against a second walk (emit's image, a JSON string, a source literal, `bytes-concat`) allocates its bound plus one and always ends in `bld-cut`; a long walk writes the guard byte and seals `bound + 1`. After the seal emit and `bytes-concat` refuse `blen ≠ bound`, the decoders `blen > bound`. One byte per fill. `chacha-xor`'s cursor is its message index, one walk, so it fills exactly and ends in `bld-done` |
| one byte per step, design §10.3 and §11.5 R1 | a multi-byte unit carried in loop state, or a continuation weighed against the `n + 8` allocation | a continuation is a closure cell per unit; loop state is two words in registers. `E275` reads a variable through its binder as narrowing left it and loses a `let`-bound intermediate's range (`E275` SPEC §1, non-goals), and `shr` takes a literal count alone | constrains: loop state, no continuation. Each continuation byte is its own `bld-put` with a literal shift, selected by a `case` on the pending count; each lead byte is written inline under the guards that bound its operand |
| `utf8`, `lib/protocol/json.chiral:161-173`; `hex4`, `:178-182`; `combine-surr`, `:185-186` | written with `bor`, `shr` and `band` under `CK36`, no outer mask (design §10.3) | `(bor 192 (shr cp 6))` is a byte only when `cp` has a floor and a ceiling where it is written, and `E275`'s rules need a non-negative operand with a ceiling (`E275` SPEC §1). `hex4` answers an untyped sum and `combine-surr` a value whose ceiling no type carries, so the 4-byte lead `(bor 240 (shr cp 18))` has no ceiling. After PRB-145's per-digit refusal no negative code point reaches `utf8`, but no type says so | constrains: the decode loop guards `(<i cp 0)` and `(<i cp 1114112)` before a lead byte, each failing arm answering `"bad unicode escape"`, unreachable once the four digits are hex. A continuation byte, `(bor 128 (band (shr cp k) 63))`, needs no guard |
| `esc-char`, `json.chiral:140-147` and `lib/surface/sexp.chiral:180-186`; `CH-NL`, `CH-TAB`, `sexp.chiral:61-62`; `cc-at`, `lib/crypto/chacha.chiral:35-39` | declared to return a byte under `checker-core/CK39` | each returns its parameter on its last arm (`(else c)`, `(false c)`), so the parameter must be a byte too; `cc-at`'s middle arm is `(bget bs i)`, a byte once `bget` narrows. `CH-NL` and `CH-TAB` are `I64` globals. Probe PA: `(def CH-NL (refine I64 (>= 0) (< 256)) 10)` and its use load; PA2: the same at 300, `load: cannot prove refinement` | constrains: `esc-char` at `(-> Byte Byte)` with `Byte` written out as `(refine I64 (>= 0) (< 256))`; `CH-NL` and `CH-TAB` declared at the byte range in step 6 |
| `chacha-xor`, `chacha.chiral:157-197`; the module, `:19` | fill at `(blen msg)`, a refusal decided before the fill by `cc-args-ok` on the last block's counter (design §9.2) | the module is `(cat A)`. Probe PA3: a `(cat A)` module importing `memory/buf` and calling `seal-bytes` inside a `->` def loads. Probe PB: a `(cat A)` module over §10.3's declarations on a stand-in porttype loads to lowering (`extern does not lower`); its controls, `(band (bget src c) 255)` and a bare `(bget src c)` at the put, are `cannot prove refinement`, K-a and P5a again. For `n = 0` today's walk answers empty whatever the key (`:184`, `:190`); for `n > 0` a block refuses exactly when `cc-args-ok` fails on its counter, and `cc-args-ok` is monotone in the counter (`:56-59`), so checking the first and the last counter decides the stream. With `n` guarded below 2^59 and `ctr <= M32` checked before the last counter is formed, `ctr + (n + 63) / 64 - 1` is below 2^58 and cannot wrap (step 7 orders the guards so) | agrees. `chacha-xor` stays `->` and `(cat A)` |
| the stream readers: `read-fd-go`, `lib/lowering/compile-all.chiral:72-79`; `read-all`, `prog/scriba/file-io.chiral:42-47`; `fs-read-all`, `prog/shilpa/tools-fs.chiral:37-42`; `oc-read-go`, `prog/optimizer-census.prog:58-63`; `slurp-fd`, `lib/module/resolve.chiral:69-74`; `recv-all`, `lib/protocol/http.chiral:400-410` | each routed to `bytes-concat` (design §10.3) | `slurp-fd` is a right fold, `(bcat chunk (slurp-fd fd))`, not a tail call, so its rewrite also takes its stack depth to constant. Its comment forbids the name `read-fd-all` (`resolve.chiral:63-68`), since two definitions of one name in one blob are `duplicate label`; each copy keeps its own name. `recv-all` refuses when the running total reaches `MAX-BODY` (`:406`) and closes the socket (`:408`). A reader conses each chunk, so its list is reversed, and `reverse` is `lib/prelude/list.chiral:33` | constrains: each reader keeps `(List Bytes)` reversed and a running sum, reverses once at end of stream, and calls `bytes-concat`. `recv-all` keeps its predicate on the running sum per chunk and passes `MAX-BODY` as its ceiling; the file readers pass the seal's floor, 2^59 - 1, as their ceiling |
| emit's image: `place`, `lib/lowering/mach/asm-reloc.chiral:50-61`; `apply-enc`, `:98-114`; `mat-chunks`, `:119-132`; `assemble`, `:161-166`; `emit-with-peep`, `lib/lowering/mach/emit-core.chiral:569-574`; `emit`, `lib/lowering/x64/emit.chiral:11-12`; `assemble-elf`, `compile-emit.chiral:143-151`; `emit-elf-m`, `:377-410`; `elf-file`, `lib/lowering/x64/elf.chiral:79-82`; `zs-elf`, `prog/zero-subject.chiral:97-102` | the faces hand an unfilled plan, `offs` and the length to `emit-elf-m`; `assemble` keeps its face (design §9.6) | `place` answers `offs` alone (`:53`), so the length needs its final offset returned or a second walk. `mat-chunks`, `resolve-label` and `check-len` halt on an unknown label or a wrong encoder size (`:77-89`). `emit` is called from `emit-elf-m` (`:394`) and `zs-elf` (`:99`) only. The header reads only the code length (`elf.chiral:67-82`), and the code `elf-file` measures is the stub and the plan together, `(bcat (entry-stub-v2 …) code)` (`compile-emit.chiral:145-151`), so the header's length is `(blen stub)` plus `len`; the stub reads only `offs` (`compile-emit.chiral:143-151`), and `entry-stub-len` is 224 (`:138`). A displacement's byte is `(band (shr d k) 255)`, a byte by `E275` whatever `d`'s sign | constrains: `place-len` answers `(Pair offs len)`; `plan-with-peep` and `emit-plan` hand the peeped chunk list; `emit-elf-m` builds the stub, then the header at `(+ (blen stub) len)`, as today's pure `Bytes`, allocates their lengths and `len` plus the guard byte, and fills header, stub and plan one byte per step. An unknown label or a wrong encoder size cuts short, and the image is refused as a value, `elf-err`, where today it halts. `emit` and `assemble` stay for `zs-elf` |
| the tables the gates patch: `prim2lib-table`'s closing line, `erase.chiral:156`; E204's needle, `compile-emit.chiral:380` | nothing said | Phase 33's M3 rewrites the line `    nil` followed by 39 parentheses by its exact count (`tools/test/span-over.sh:587-589`); Phase 37's M2 patches `(pure-lib-offender (app-tfn native-lib buf-lib) prim2lib-table)` (`tools/test/extern-honesty.sh:224-226`) | constrains: step 3 adds three `prim2lib-table` rows and edits `span-over.sh:589`'s two counts by three in the same commit; `buf-lib` keeps its name and E204's needle its text |
| the internal prims, `lib/lowering/compile-back.chiral:62-71`, `erase.chiral:149-156`, `lib/lowering/tal/eval.chiral:91-96` | nothing said | each exit is a typed `prim-table` row, a `prim2lib-table` route to `nb-id`, and an `eval-exit?` name, and a space keeps each out of the surface's reach (`erase.chiral:147`) | constrains: `"seal-bld room"`, `"seal-bld new"`, `"seal-bld exit"` and `"bld retype"`, each with a space |
| names | nothing said | `git grep` finds no definition of `Bld`, `Bdone`, `BuildR`, `CatR`, `bld-put`, `bld-done`, `bld-cut`, `seal-bld`, `bytes-concat`, `no-room`, `cat-ok`, `cat-over`, `cat-no-room`, `ti-broom`, `nb-arena-try`, `nb-bld-new` under `lib/`, `prog/` or `tools/test/samples/` at `HEAD`. `built` occurs once, as a `let` binder in `prog/gate-test-floor.chiral:271`, which imports nothing of this element | agrees |
| `buf-lib`'s absence from the compiler, `docs/elements/specs/E259-region-indexed-buffer-SPEC.md:108-109` | the compiler gains `buf-lib` the day emit writes a `Bbuf` (design §9.6) | `with-buf-lib` appends on use (`compile-emit.chiral:369-372`) | agrees: from step 4 the compiler's image carries `buf-lib` and `nb-arena-try`; `E259`'s expectation lapses and §5 names the write |
| the gate's home and number | a native judge and a shell front end (`records/author-calls.md:545`, `:546`) | `run_phase 61` is the highest registered at `HEAD` (`tools/test/run-tests.sh:415`); the working file adds `run_phase 46`, uncommitted. `docs/elements/specs/` claims 62 to 79: 77 by `E279` (`E279-refined-seats-fact-never-dropped-SPEC.md:75`), 78 by `E283` (`E283-closed-frame-SPEC.md:26`, moved there at `be5b7235`), 79 by `E284` (`66dfeab1`); since then 81 by `E07`, 82 by `E285` and 83 by `E286`, none 80 (audit). A grep for `Phase 80`, `phase 80` and `run_phase 80` over `docs`, `records`, `tools`, `prog` and `.planning` finds nothing. Two lanes took a number while this ran | constrains: Phase 80, `tools/test/byte-builder.sh` and `prog/gate-byte-builder.chiral`, samples under `tools/test/samples/e84/`; step 0 re-reads the claims |
| the build's sources | nothing said | as `E275` §2 and `E276` §2 measured: the judge imports `runtime/proc` and `evidence/gate-judge`, which carry foreign uncommitted edits, and several suite scripts read `git show "$BASE_REV:…"` | constrains: every build and suite run in a detached worktree (§3) |
| `E275`, `E276`, `E277`, `E286` (`checker-core/CK39`), on `lib/typing/kernel.chiral` | taken at step 0 (design §10.8) | `E275`, `E276` and `E277` read `design` at `docs/elements/ledger.md:528-530`, their SPECs `audited`. `CK39` is minted as `E286` (`ledger.md:539`, roster `docs/arcs/checker-core-arc.md:657` at `specced`, `5e2c7d35`), its SPEC `docs/elements/specs/E286-refined-want-pushed-through-case-SPEC.md` at Phase 83, whose step 0 stops unless `E276` and `E278` are built (`:154`), so `E278` precedes this element through it. None touches a file this element edits except through the kernel's verdicts | constrains: step 0 stops until `E275`, `E276`, `E277` and `E286` read built |

**Probes, this run.** Each one `bin/chirality check` on the binary above.

| # | probe | result |
|---|---|---|
| PA | `(def CH-NL (refine I64 (>= 0) (< 256)) 10)`, `CH-TAB` at 9, a def comparing a byte with `CH-NL` | `OK` |
| PA2 | `CH-NL` at the byte range holding 300 | `load: cannot prove refinement` |
| PA3 | a module `(module probe/cata (cat A) (alt upper))` importing `memory/buf` and `memory/seal`, a `->` def filling two bytes by `bbuf-put` inside `seal-bytes` | `OK` |
| PB | a `(cat A)` module over §10.3's four declarations on a stand-in `(porttype Bw (s Region) (n I64) (c I64))`, a fill loop with the length at `w` and the cursor at `w`, `seal-bw` at 4 | loads; stops at lowering, `extern does not lower` on the stand-in |
| PB-c1, PB-c2 | PB writing `(band (bget src c) 255)`; writing `(bget src c)` | `load: cannot prove refinement`, both (K-a; P5a) |
| PB-c3 | PB with the fill's length at `0` | `load: linear binder usage mismatch`: a length the loop compares is a run-time value, so every fill takes it at `w` |

**Constraints carried into §3:** `sle-sub` takes its binder count; the three operations
routed in `emit-call`, the put answering the handle's register; `ti-broom` through the
`Alloc` seam with `nb-arena-try` linked on use; the loader's second group with `BuildR`'s
shape, refused as `jg-buf-type`; `bbuf-put`'s own literal; the `bget` census at step 0; W3
masked; the guard byte; loop state for multi-byte units; the code point's floor and
ceiling before a lead byte; `esc-char` byte to byte, `CH-NL` and `CH-TAB` at the byte;
`chacha-xor`'s refusal decided on its first and last counter; the readers' reversed list;
`place-len` and the plan faces; `span-over.sh:589`'s counts; four internal prims; Phase 80;
the build in a worktree; step 0 waits on four kernel elements.

**Refusals:** none. The code admits §10.3's shape; the three mechanisms above are the
design's open choices or the realization of a claim it made (the long walk's arm), and none
changes a type, an operation or a site.

### Prior art

FD-160 (`records/findings.md`) pins what the design leans on: assemblers size by a fixed
point and check the fill by assertion (LLVM's MC layer, GNU `as`); run-time builders double or
chunk; ATS's `array_v`, Low*'s ghost length and null-answering allocator, LowParse's room
precondition and weak writer, linear-base's `alloc` filled and frozen with no copy. FD-159
pins Shard 1's incidents, FD-67 verified serializers (`LSCEVERPARSE:17-18`), FD-26 the
length on the value. Two of this SPEC's own choices rest on no pinned source. The guard byte,
one slot of slack whose write proves an overrun after the fact, is the canary of stack
protectors, used here as a value and not a trap; `records/findings.md` returns 0 for
`canary`, `guard byte`, `sentinel byte` and `slack byte`. A fallible commit beside a trapping
one is Low*'s allocator answering null (FD-160); the `RLIMIT_DATA` refusal of `mprotect` the
gate uses to reach the second failure arm returns 0 for `RLIMIT_DATA` and `may_expand_vm`.
Both are owed to one `research` run, an `FD` row: the stack canary's published form, and
Linux's accounting of a private writable `mprotect` against `RLIMIT_DATA`. Step 0 measures
the second directly and does not wait on the row.

## 3. Change plan (ordered, commit-sized)

> Every step from 1 to 8 touches `lib/` or `prog/`, so each owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-50`): build-new, test,
> promote, generations from the same blob until two consecutive agree, `[ -s ]` before every
> `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. A comment-only edit counts.
> Each step names its expected first agreement; a later agreement within `C4` is reported with
> sizes and the first differing char and is not a failure. Promote only on a green gate.

**Where the build happens.** Never in the shared working tree. Step 0 makes a detached
worktree of `HEAD` in the session scratchpad, `W`:

```
git -C /workspace/chirality worktree add --detach "$W" HEAD
```

Every edit, generation, gate run and suite run of steps 1 to 8 happens under `W`, each step
on the commit the previous step landed (step 1 on `$BASE`). After each land `W` is moved to
the new master with `git -C "$W" checkout --detach --force <commit>`, its tree then equal to the
commit. The force is owed: `W` holds the step's edits uncommitted and its new paths untracked, and
a plain checkout refuses both even when they equal the commit's (audit, measured on a scratch
repository); every path the force overwrites is in `L` and already equals the commit. `git worktree remove "$W"` follows step 9.

**The byte census**, used at every build step. Every root holding `^(def compile-main` under
`W`'s `lib/`, `prog/` and `tools/test/samples/`, less symlinks, compiled by the base binary at
step 0 and by each step's candidate (`CHIRALITY_COMPILE`): a root's record is its exit, its
first diagnostic line, and its ELF's `sha256`. Each step names its predicted movers; any other
mover stops the build and is reported with its first differing byte. Step 8 predicts none.

**Records whose input moves.** Phase 58's N61 record, `tools/test/samples/e39/corpus.tsv`,
holds each corpus root's blob and ELF `sha256` (`tools/test/effect-row.sh:23-25`). Every blob
holds the prelude's text, so step 1 moves every row's blob hash; a step that changes a module
a corpus root imports moves that row. Such a step re-records with `effect-row.sh --record`
from its candidate and puts `corpus.tsv` in its `L`, and the build reports the rows that
moved. Any other suite record whose input a step moves is re-recorded the same way, named in
the step's report.

**The land, used by every step.** HEAD moves under commits in this tree (PRB-150,
`records/lenses/problems.md`), and other lanes hold uncommitted edits in files this element
commits, so a step's commit is built through a scratch index from HEAD's tree and the step's
blobs, never from the shared working tree and never through the shared index. `G` is
`git -C /workspace/chirality`; `T` a fresh scratch directory; `L` the step's path list; `P`
the commit the step built on (`$BASE` for step 1).
1. `H=$($G rev-parse HEAD)`. `$G symbolic-ref -q HEAD` prints `refs/heads/master`, and
   `$G merge-base --is-ancestor "$P" "$H"` holds; otherwise report both shas, keep `W`, commit
   nothing.
2. `$G diff --quiet "$P" "$H" -- lib prog bin tools/test` and every other path in `L` (`records/census-readings.md`
   at step 1) holds, else the build is stale:
   rebase `W` onto `$H` by redoing the step from its edits and rebuilding. Holding, `W`'s copy
   of every path in `L` is `$H`'s plus this step's change.
3. For each `F` in `L`: `$G diff --cached --quiet "$H" -- F` holds, and the shared tree's copy
   equals `$H`'s, is absent for a new path, or is a text file holding another lane's unstaged
   edit. A staged entry, a new path that exists, or a foreign edit to `bin/chirality-bin`
   stops the land: report the path, commit nothing.
4. `b=$($G hash-object -w "$W/F")` per path, its mode `$G ls-tree "$H" -- F` prints, `100755`
   for a new `tools/test/*.sh` and `100644` otherwise; then
   ```
   export GIT_INDEX_FILE="$T/index"
   $G read-tree "$H"
   $G update-index --add --cacheinfo "<mode>,<b>,<F>"     # once per F in L
   tree=$($G write-tree)
   unset GIT_INDEX_FILE
   c=$($G commit-tree "$tree" -p "$H" -F "$T/msg")
   ```
   For each path carrying a foreign edit, `$G diff "$H" "$c" -- F >"$T/F.patch"` and
   `$G apply --check "$T/F.patch"`; a patch that does not apply stops the land with nothing
   moved.
5. `$G update-ref -m "E84 step <k>" refs/heads/master "$c" "$H"`. The old value refuses the
   move if master is no longer `$H`; report both shas and write nothing else.
6. For each `F` in `L`, the shared index takes `--cacheinfo "<mode>,<b>,<F>"`; a clean or
   absent path takes `W`'s copy; a path with a foreign edit takes `$G apply "$T/F.patch"`.
7. `$G rev-parse HEAD^` is `$H`, `$G rev-parse refs/heads/master` is `$G rev-parse HEAD`; `$G diff --quiet HEAD --` over the clean and absent paths
   holds; each foreign-edited path's `$G diff HEAD -- F` shows only that lane's hunks. A
   failure is reported with the commit's sha and master's; keep `W`, write nothing more.

At `4389277a` the foreign edits in files some step's `L` names are `tools/test/run-tests.sh`
(step 1; a `run_phase 46` line for the untracked `peel-index.sh`), `lib/lowering/tal/sys.chiral`
(step 2), `prog/scriba/file-io.chiral` (step 4) and `records/lenses/problems.md` (step 9);
step 0 re-reads them. The roster cell this SPEC's scaffold moved,
`docs/arcs/memory-discipline-arc.md:103`, reads `specced` at `HEAD` (`e617587e`); step 9 edits it.

### Step 0: the preconditions, the worktree, the census, the baseline
- **Target:** none in the tree.
- **Stop with nothing written on any miss:**
  - `docs/elements/ledger.md` reads `built` for `E259`, `E275`, `E276`, `E277` and `E286`
    (`checker-core/CK39`, `docs/arcs/checker-core-arc.md:657`; `E286` itself waits on `E278`). On the promoted binary: `(band (bget b i) 255)` checks against
    `(refine I64 (>= 0) (< 256))` (`E275`); `esc-char` and `cc-at` declared to return that
    range, with `esc-char`'s parameter at it, check (`E286`, the form of §2); `E275`'s A1 to A6
    admitted per its SPEC; Phase 61 green with rows R-bytes and K.
  - §10.2's P3d, P3b, P3e2, P3g and P5b, and §11.1's t8 (loads) and t9, s1, s2, s2b, s2e,
    s9b, d1, d6 (refused), rerun with §3 step 3's real names declared as stand-in externs
    over a stand-in porttype, each reading as the design reads it. Their sources are in
    `records/probes/session-5ac3cc62.tar.xz` under `e84/p/` and `e84a/p/`, with the header
    `e84a/H.chiral`, which step 0 brings to §3 step 3's block-bound `seal-bld`.
  - A compiled root fills a `Bbuf` at a run-time length, seals it, and passes `E204` with
    `buf-lib` linked (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:74`).
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `lib/memory/build.chiral`, `prog/gate-byte-builder.chiral`, `prog/e84-probe.chiral`,
    `prog/e84-room.chiral`, `tools/test/byte-builder.sh` and `tools/test/samples/e84` prints
    nothing. Record every other path a step's `L` names that carries a foreign edit.
  - Phase 80 is still free: no `run_phase 80` at `HEAD` and none claimed under
    `docs/elements/specs/` or proposed in `.planning/DISPATCH-QUEUE.md`. If taken, use the next
    number that collides with nothing and say so.
  - None of §2's new names is defined under `lib/`, `prog/` or `tools/test/samples/`.
  - **Re-take the targets by text.** Each line below matches exactly once in `W`'s file
    (`grep -nF`); its number is recorded beside the `HEAD` number here, and a line that matches
    other than once stops the build. `prelude.chiral`: `(extern bget (-> Bytes I64 I64))`
    (`:97`). `buf.chiral`: the `bbuf-put` and `bbuf-get` externs (`:60`, `:61`). `loader.chiral`:
    `((str-eq n "bbuf-put") (some (lxb-nb-put "Bbuf")))` (`:589`), `((str-eq n "bbuf-get") (some (lxb-nb-get "Bbuf")))` (`:590`), `(def buf-fixed-ty`
    (`:561`), `(def load-extern-buf` (`:614`). `seal-erase.chiral`: `(def sle-var` (`:38`),
    `(def sle-arm4` (`:97`). `lower.chiral`: `(def emit-call` (`:332`). `compile-back.chiral`:
    `(cons (pair "seal-bytes exit"` (`:70`). `erase.chiral`: `(cons (pair "seal-harr exit" "nb-id")`
    (`:155`), `(case (str-eq op "bget")` (`:176`), `((i-bnew dst len)` (`:216`).
    `eval.chiral`: `(def eval-exit?` (`:91`). `erased-nf.chiral`: `(n-bnew  (dst I64)` (`:35`).
    `ir.chiral`: `(ti-bnew (dst I64)` (`:27`). `reify.chiral`: `((n-bnew  dst len)` (`:32`).
    `emit-core.chiral`: `((ti-bnew dst len) (cenv-del c dst))` (`:54`),
    `((ti-bnew dst l) (res-kill-vreg res dst))` (`:122`), `((ti-bnew dst len) (emit-i`
    (`:167`), `(def emit-with-peep` (`:569`). `mach/mach.chiral`: `(bln (-> I64 I64 (List Asm)))`
    (`:50`). `alloc.chiral`: `(adrop  (-> Mach I64 (List Asm)))))`. `x64/mach.chiral`:
    `(def x-gbnw` (`:691`), `(def x-bpt` (`:713`), `(def clb-rdx-rcx` (`:1435`), `(def x64 Mach`
    (`:1700`). `sys.chiral`: `(def nb-arena-grow-t TIFn` (`:176`). `bytes.chiral`:
    `(def buf-lib (List TIFn)` (`:1008`). `compile-emit.chiral`: `(def with-buf-lib` (`:369`),
    `(case (emit image (strs->bytes lits))` (`:394`). `asm-reloc.chiral`: `(def place` (`:50`),
    `(def assemble` (`:161`). `span-over.sh`: the `M3` sed line (`:589`). If `E82`, `E262`,
    `E266`, `E268`, `E270`, `E283` or `E284` landed first, the `Mach`, `Alloc`, loader, stub and
    `prim2lib-table` lines differ by their own deltas; each new field, row and arm is placed
    after theirs, and the build reports the text it found.
  - **Record `E82`'s and `E262`'s states.** Neither blocks. Class 10 stays a limit until `E82`
    builds; the forge through a retyped compiler-known extern (design §10.4 row 2) stays a
    limit until `E262` builds. If `E262` built first, step 3 writes `E84`'s four rows and two
    carriers into its table instead of `bld-fixed-ty`, and reports the change. **Record `E268`'s state** (PRB-179, `records/lenses/problems.md`). `run_phase 91 "the allocation grid (E268)"` in `W`'s `tools/test/run-tests.sh` means `E268` landed first, so step 2 makes the join with its grid; absent, step 2 makes none, since `E268`'s own step 0 takes `ti-broom` into its subject when it builds after this element (`docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md` §3 step 0, the `E84` addendum). Registered, these hold or the build stops with nothing written: `grep -o "((alo-" lib/lowering/mach/emit-core.chiral | wc -l` reads 4, at `alo-cell`, `alo-bytes`, `alo-renter` and `alo-rexit` (`E82` built, as `E268` requires); in each of `prog/e268-grid-growing.prog` and `prog/e268-grid-fixed.prog`, `(ti-fn "e268-grid" 1 6`, `(t-seq (ti-bnew 3 2)` and `(ti-ret 1))))))))` each match exactly once (`grep -cF`), their lines recorded; in the judge `prog/gate-alloc-grid.chiral`, the text `E268`'s build wrote for each golden's line 1 `enter nregs=6`, the growing golden's line 6 `r3 = bytes-new-grow len=r2` and the fixed one's `r3 = bytes-new len=r2`, A0's and B0's want of 9 lines, the row count 25, K's want 4 and M-MACH's pin `[A0 A1 A2 A3 A4 A5 A6 A7 A8 A9]`, each found and its line recorded; `tools/test/alloc-grid.sh`'s M-SEAM needle `((alo-bytes disc) m dst len)` matches once in `emit-core.chiral`. Any other census count or a needle found other than once stops the build and is a `revisit` of this SPEC with that reading as trigger; `E83` landed after `E268` (census 7) is that case. The baseline below records Phase 91 green at 25 rows.
  - **The `RLIMIT_DATA` probe.** A root calling `bbuf-new` at 128 MiB, run under
    `(ulimit -d 65536; …)`: it exits through `nb-arena-fail` with code 2, the `mprotect`
    refusal. If it exits otherwise, rows RM4 and R4 and mutants MR2 and MR3 are dropped, the
    second failure arm is a named limit, and the build reports what the probe printed.
  - Make `W`. **The narrowing census.** In a scratch copy of `W`'s `lib/` with only
    `prelude.chiral:97` changed to `(extern bget (-> Bytes I64 (refine I64 (>= 0) (< 256))))`,
    check every census root with the base binary. Every root whose verdict moves is a
    narrowing refusal: record its file, def and first diagnostic. Design probes n1 and n4 name
    the two shapes expected; step 1's size is set from this count. Each rewrite step 1 makes
    is a `the`, which erases at lowering, so a rewrite inside the compiler's closure leaves
    emission alone; a refusal no `the` fixes stops the build for a report.
  - Run the byte census under the base binary and keep its records.
  - **The before.** The design's §8 tables re-measured on the base binary by `heap-allocated`
    marks (the probe of design §8, a root importing `lowering/compile-all`): emit per ELF byte
    on the self-compile and on `prog/resolve.prog`; `json-parse` on a string of 4,000, 8,000
    and 16,000 B; `read-string` on a literal of the same lengths; `chacha-xor` at 4,096, 8,192
    and 16,384 B; `read-fd-all` on a pipe of 4,000, 8,000 and 16,000 KiB. Recorded for step 9.
  - Save the `gate-check` baseline in `W` at the base commit, and record `$BASE`.
- **Size:** 0 lines.

### Step 1: the byte range, and Phase 80
- **Targets and change** (numbers at `HEAD`; use step 0's):
  - `lib/prelude/prelude.chiral:97`:
    `(extern bget (-> Bytes I64 (refine I64 (>= 0) (< 256))))`, with one comment line above
    it: `; E84: a zero-extending byte load (x-movzx-byte), so its result is a byte.`
  - `lib/memory/buf.chiral:60`: `bbuf-put`'s value seat `(refine I64 (>= 0) (< 256))`; `:61`: `bbuf-get`'s result the same;
    `:59` and `:62`: the fill seat of `bbuf-new` and of `bbuf-grow` the same; the
    header's `:7` reads *"(Bbuf s n) n byte slots, each written and read a byte proven in range"*.
  - `lib/module/loader.chiral`: after `lxb-nb-grow` (`:559-560`),
    `(def lxb-byte Term (lxb-ref (s-ge) (t-lit-i 0) (s-lt) (t-lit-i 256)))`, a closed term, and
    `lxb-bb-put`, `lxb-nb-put`'s text (`:555-556`) with its value `lxb-i64` replaced by `lxb-byte`; `lxb-bb-get`, `lxb-nb-get`'s text (`:557-558`) at `"Bbuf"` with its result, the last `lxb-i64`, replaced by `lxb-byte`;
    `lxb-bb-new` and `lxb-bb-grow`, `lxb-nb-new`'s and `lxb-nb-grow`'s texts at `"Bbuf"` with the
    fill's `lxb-i64` replaced by `lxb-byte`. `:588`, `:589` and `:591` read
    `((str-eq n "bbuf-new") (some lxb-bb-new))`, `((str-eq n "bbuf-put") (some lxb-bb-put))` and
    `((str-eq n "bbuf-grow") (some lxb-bb-grow))`, and `:590` `((str-eq n "bbuf-get") (some lxb-bb-get))`. `hbuf-new`, `hbuf-put`, `hbuf-grow` and `hbuf-get` keep theirs.
  - every root the census recorded, rewritten to check under the narrowed `bget`: a let-bound
    `case` mixing a byte with `-1` (n1) checked against `I64` by a `the`, a list of a byte and
    `-1` (n4) by an element `the`. Each rewrite changes no value.
  - `tools/test/samples/e259/w3_bbuf_rmw.prog:18`: `(bbuf-put s n b i (band x 255))`.
  - Phase 80 opened: `prog/gate-byte-builder.chiral`, a raw entry module on
    `lib/evidence/gate-judge.chiral`, its entry `gate-byte-builder-main`, its header listing §4's
    rows by step; `tools/test/byte-builder.sh`, its front end, the form of
    `tools/test/let-escape.sh` (`E276`) with its `mutant` editing a scratch `lib/`;
    `tools/test/samples/e84/` holding §4's step-1 rows V1 to V6, V11 to V14 and N1. `tools/test/run-tests.sh`
    gains, after the last phase line,
    `run_phase 80 "the sized byte builder, total over Shard 1 (E84)" byte-builder.sh`.
- **Build, in `W`:** C1 from `W`'s binary over `chirality_blob_file "lib:prog" prog/compiler.prog`,
  C2 from C1. `prelude.chiral` and `loader.chiral` are in the compiler's closure; a refinement
  erases to its base (`compile-front.chiral:98`), so emission is unchanged: **`C1 == C2`**.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 80's step-1 rows
  green, M0 empty, MN, MB, MB2 and MG pinned (§4). Phase 61 green, W3 included. The byte census moves
  only W3's ELF and the census roots' ELFs whose source a rewrite changed. The suite matches
  step 0's baseline plus Phase 80. `tools/test/registration.sh` green with `byte-builder.sh`
  dispatched.
- **Promote, in `W`;** Phase 80 and the suite again with no `CHIRALITY_COMPILE`.
- **Land:** `L` is `lib/prelude/prelude.chiral`, `lib/memory/buf.chiral`,
  `lib/module/loader.chiral`, `bin/chirality-bin`, each census rewrite, `w3_bbuf_rmw.prog`,
  `prog/gate-byte-builder.chiral`, `tools/test/byte-builder.sh`, every file under
  `tools/test/samples/e84/`, `tools/test/run-tests.sh`, `tools/test/samples/e39/corpus.tsv`
  (re-recorded: every blob holds the prelude), and `records/census-readings.md` if
  `registration.sh --record` wrote it.
- **Size:** M. Compiler source about 23 lines over 3 files, plus the census rewrites at about 2 lines
  each. The gate about 210 lines of judge, 110 of front end, 9 sources at about 8 lines each.
  Commit 1.

### Step 2: the fallible room, `ti-broom`
- **Targets and change:**
  - `lib/lowering/tal/ir.chiral`, after `:27`:
    `(ti-broom (dst I64) (len I64))                 ; dst := 1 if a byte cell of len fits now, committing as it must; else 0, heapptr and heapend unmoved`.
  - `lib/typing/erased-nf.chiral`, after `:35`: `(n-broom (dst I64) (len I64))   ; -> ti-broom`.
  - `lib/lowering/tal/reify.chiral`, after `:32`: `((n-broom dst len) (ti-broom dst len))`.
  - `lib/lowering/tal/erase.chiral`, in `erase-prim` beside `bget`'s arm (`:176-179`): the op
    `"seal-bld room"` with one source answers `(xi-ok (n-broom dst s))`. Nothing reaches it
    until step 3.
  - `lib/lowering/mach/emit-core.chiral`: `((ti-broom dst len) (cenv-del c dst))` beside
    `:54`; `((ti-broom dst l) (res-kill-vreg res dst))` beside `:122`;
    `((ti-broom dst len) (emit-i ((alo-room disc) m dst len) "brm"))` beside `:167`.
  - `lib/memory/alloc.chiral`: a sixth field `(room (-> Mach I64 I64 (List Asm)))`, the five
    accessors' patterns given its name, and `alo-room`. `alloc-growing.chiral`: `mach-grm`;
    `alloc-fixed.chiral`: `mach-frm`.
  - `lib/lowering/mach/mach.chiral`: two fields after `bln` (`:50`) and after any field a
    landed element added there, `(frm (-> I64 I64 (List Asm)))` (room under a fixed arena:
    fits under `heapend`, else 0) and `(grm (-> I64 I64 (List Asm)))` (room under a growing
    arena); `mach-frm`, `mach-grm`, and every accessor pattern given the two names.
  - `lib/lowering/x64/mach.chiral`: `x-frm dst len`, `x-gbnw`'s first two chunks (`:692-693`:
    `rax := *heapptr`, `rcx := rax + ((len + 15) & -8)`), `cmp rcx, *heapend`, then `1` or
    `0` into `dst` by `setbe` and a zero-extend. `x-grm dst len`: the same compare; on a fit,
    `1`; on a miss, the caller-saved registers pushed as the `arena-grow` stub pushes them
    (`:545-560`), `rdi := *heapbase`, `rsi := *heapreserve`, `rdx := rcx - *heapend`,
    `rcx := &heapend` by the stub's relocations (same lines), `call nb-arena-try`, the
    registers restored, `rax` into `dst`. Neither writes `heapptr`. `"brm"` joins `clb-all`;
    the `x64` instance (`:1700`) gains `x-frm` and `x-grm` in the two new positions. The zero
    statement at `:649-655` gains *"a room check moves neither cursor"*.
  - `lib/lowering/listing/mach.chiral`: two entries, `r<d> = room-fixed len=r<l>` and
    `r<d> = room len=r<l>`.
  - `lib/lowering/tal/sys.chiral`, after `nb-arena-grow-t` (`:176-202`): `nb-arena-try-t`,
    `(ti-fn "nb-arena-try" 4 …)` over `nb-arena-grow`'s arguments, `(base reserve_end need
    heapend_cell)`, of hand TAL with no `ti-sys`. It reads the committed end as `nb-arena-grow`
    does (`:178-182`), takes `nb-arena-grow`'s target, falls back to the page-rounded need when
    that target passes the reserve, answers 0 when even the page-rounded need passes it (the
    commit's code 1), answers 0 when `nb-sys-mprotect` answers negative (code 2), and otherwise
    publishes the new end through `nb-put-u64` at offset -8 as `nb-arena-commit` does
    (`:155-159`) and answers 1. `nb-arena-commit` and `nb-arena-grow` are untouched, and
    `nb-arena-try-t` is not consed into `sys-lib` (`:2182-2184`), so `link-lib` does not move.
  - `lib/lowering/compile-emit.chiral`, beside `with-buf-lib` (`:344-372`): `broom-code` and
    its branch and fn walks, `blib-code`'s form keyed on `ti-broom`, and `with-arena-try`,
    appending `nb-arena-try-t` after the object when the object holds one; `emit-elf-m`'s image
    (`:379`) wraps the object in it after `with-buf-lib`. E204's needle (`:380`) is unchanged:
    `nb-arena-try` is arena substrate, as `nb-arena-grow` is (`:296-297`), and E204 does not
    walk it. `ck-tiprog` (`:383`) reads it like any routine.
  - `prog/e84-room.chiral`, new: a root of hand-written TIFns in `prog/zero-subject.chiral`'s
    form (`:13-102`), emitting an ELF through `emit` and `assemble-elf` with `nb-arena-try-t`
    appended, whose entry runs §4's room rows by its argument and reports by exit code.
  - Phase 80 gains rows RM1 to RM4 and mutants MR1 to MR3 (§4).
  - **The join with `E268`'s grid**, only when step 0 found Phase 91 registered, in this commit: the `alo-room` site above makes row K's census read 5 against the judge's 4, so Phase 91 goes red in the commit that adds it unless the same commit carries `E268`'s addendum (`docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md` §3 step 0, the `E84` addendum; §6, the join table). In each of `prog/e268-grid-growing.prog` and `prog/e268-grid-fixed.prog`, `(ti-fn "e268-grid" 1 6` reads `(ti-fn "e268-grid" 1 7`, a line `(t-seq (ti-broom 6 2)` follows `(t-seq (ti-bnew 3 2)`, and `(ti-ret 1))))))))` gains one `)`. In `prog/gate-alloc-grid.chiral`, line 1 of both goldens reads `enter nregs=7`; the growing golden gains `r6 = room len=r2` and the fixed golden `r6 = room-fixed len=r2` as line 7, each a hook line carrying `pv-meaning` (`room` is `mach-grm` in `alloc-growing.chiral` or `mach-frm` in `alloc-fixed.chiral`, reaching `listing`'s two entries above); `r5 = mark`, `zero r4 r5` and `ret r1` move to lines 8 to 10; A0 and B0 want exactly 10 lines; A10 and B10 join the rows, 27 in all; K's want is 5; M-MACH's pin reads `[A0 A1 A2 A3 A4 A5 A6 A7 A8 A9 A10]`. M-ENC's `[A4]` and M-SEAM's `[B6 K]` stand: M-SEAM's needle is not `alo-room`'s line, and its mutant `emit-core` reads 4 against K's 5. `tools/test/alloc-grid.sh` is unchanged.
- **Build:** emission gains an instruction, and no site in the compiler's own blob holds a
  `ti-broom`, so **`C1 == C2`**.
- **Check:** Phase 80's rows to step 2 green, M0 empty, MR1 to MR3 pinned. The byte census moves nothing: no root holds a `ti-broom`, and `nb-arena-try` links only on use. With the join, the two `E268` roots move too, their sources edited above, and nothing else.
  The suite as step 1's; with the join, Phase 91 green on one line at 27 rows, its three mutant pins as the join writes them.
- **Land:** `L` is `ir.chiral`, `erased-nf.chiral`, `reify.chiral`, `erase.chiral`,
  `emit-core.chiral`, `alloc.chiral`, `alloc-growing.chiral`, `alloc-fixed.chiral`,
  `mach/mach.chiral`, `x64/mach.chiral`, `listing/mach.chiral`, `sys.chiral`,
  `compile-emit.chiral`, `bin/chirality-bin`, `prog/e84-room.chiral`, the judge, the front end,
  the new samples; with the join, `prog/e268-grid-growing.prog`, `prog/e268-grid-fixed.prog` and `prog/gate-alloc-grid.chiral`.
- **Size:** L. Compiler source about 190 lines over 13 files: the `Mach` accessors about 45
  (`E82`'s count for two fields, its SPEC `:316-317`), x64 about 45, `nb-arena-try` about 45,
  the on-use walk about 20, the rest about 35. The probe root about 70, the judge about 60 more.
  Commit 2. The join, when made, about 14 lines over three files: 3 in each root, 8 in the judge.

### Step 3: the builder
- **Targets and change:**
  - `lib/memory/build.chiral`, new:
    ```
    ; E84 (memory-discipline/M4 §10, §11): the sized byte builder, a total primitive.
    ; A linear builder with its cursor in its type writes each byte once, proven in
    ; 0..255, at the cursor; bld-done finishes only when the cursor reaches the length
    ; and bld-cut seals at the cursor. seal-bld allocates before its block runs, answers
    ; no-room as a value when the arena cannot commit the cell, binds the block's own
    ; length m to the value it allocated, and freezes the block's result as Bytes with
    ; no copy (lib/lowering/upper/seal-erase.chiral). Every inhabitant of (Bld s n c)
    ; has 0 <= c <= n: only seal-bld makes one, at 0, and only bld-put advances it, from
    ; c < n. Each declaration is a trust root: lib/module/loader.chiral's
    ; load-extern-buf refuses any of the four at another type, a Bld that is not a
    ; porttype, a Bdone with a constructor, and a BuildR of any other shape. Suite
    ; Phase 80, tools/test/byte-builder.sh.
    (import "prelude/prelude")
    (import "memory/buf")
    (porttype Bld (s Region) (n I64) (c I64))
    (data Bdone ((s Region) (n I64)))
    (data BuildR () (built (b Bytes)) (no-room (n I64)))
    (extern bld-put  (=> (row (st s)) (0 s Region) (0 n I64) (w c (refine I64 (< n))) (1 b (Bld s n c)) (refine I64 (>= 0) (< 256)) (Bld s n (+ c 1))))
    (extern bld-done (=> (row (st s)) (0 s Region) (0 n I64) (w c (refine I64 (>= n))) (1 b (Bld s n c)) (Bdone s n)))
    (extern bld-cut  (=> (row (st s)) (0 s Region) (0 n I64) (w c I64) (1 b (Bld s n c)) (Bdone s n)))
    (extern seal-bld (=> (row e) (w n (refine I64 (>= 0) (< 576460752303423488))) (0 e Row)
                       (1 k (=> (row (st s) e) (0 s Region) (w m (refine I64 (>= 0) (< 576460752303423488)))
                                (1 b (Bld s m 0)) (Bdone s m))) BuildR))

    ; bytes-concat: the chunks summed under ceil, each add guarded after it, then one
    ; fill one byte above the sum (the guard byte, so a fill longer than its sum shows).
    (data CatR () (cat-ok (b Bytes)) (cat-over (n I64)) (cat-no-room (n I64)) (cat-bad (n I64)))
    ; one add, guarded after it: -1 when the sum wraps or reaches ceil
    (def cat-add (-> I64 I64 I64 I64)
      (lam (acc len ceil)
        (let (t (+ acc len))
          (case (<i t 0) (true -1) (false (case (<i t ceil) (true t) (false -1)))))))
    (declare cat-sum (-> (List Bytes) I64 I64 I64))
    (def cat-sum
      (lam (bs acc ceil)
        (case bs
          (nil acc)
          ((cons x r)
            (let (t (cat-add acc (blen x) ceil))
              (case (<i t 0) (true -1) (false (cat-sum r t ceil))))))))
    (declare cat-fill (=> (row (st s)) (0 s Region) (w n I64) (w c I64) (1 b (Bld s n c)) (List Bytes) I64 (Bdone s n)))
    (def cat-fill
      (lam (s n c b bs i)
        (case bs
          (nil (bld-cut s n c b))
          ((cons x r)
            (case (<i i (blen x))
              (false (cat-fill s n c b r 0))
              (true (case (<i c n)
                (false (bld-cut s n c b))
                (true (cat-fill s n (+ c 1) (bld-put s n c b (bget x i)) bs (+ i 1))))))))))
    (def bytes-concat (-> (List Bytes) I64 CatR)
      (lam (bs ceil)
        (let (t (cat-sum bs 0 ceil))
          (case (<i t 0) (true (cat-over ceil))
            (false (let (m (+ t 1))
              (case (<i m 0) (true (cat-over ceil))
                (false (case (<i m 576460752303423488)
                  (false (cat-over ceil))
                  (true (case (seal-bld m (row) (lam (s k b) (cat-fill s k 0 b bs 0)))
                    ((no-room q) (cat-no-room q))
                    ((built x) (case (=i (blen x) t) (true (cat-ok x)) (false (cat-bad (blen x))))))))))))))))
    ```
  - `lib/module/loader.chiral`, after `buf-fixed-ty`: `bld-fixed-ty`, the four literals built
    from `lxb-*` (the `Bld` index at `(t-var …)` per binder, `bld-put`'s codomain index
    `(t-app (t-app (t-prim "+") (t-var c)) (t-lit-i 1))` as the elaborator gives it, read at
    step 3 by printing the elaborated term of `build.chiral`'s own declaration); `bld-shape-ok?`:
    `Bld` in `sig-latoms` with no data of that name holding a constructor, `Bdone` an empty
    data, `BuildR` exactly `built (b Bytes)` then `no-room (n I64)`; `load-extern-buf` (`:614`)
    tries `bld-fixed-ty` when `buf-fixed-ty` answers `none`, refusing `jg-buf-type` on a
    literal that does not `conv` and on a failed shape, and continuing to
    `load-extern-honest`. The header (`:509-522`) names the four and the shape.
  - `lib/lowering/upper/seal-erase.chiral`: `sle-sub` and its five walkers take `k` before `d`;
    `sle-var (k d i)`: at `k = 2` today's (`:38-44`); at `k = 3`, `i < d` stays, `d` and
    `d + 1` stay, `d + 2` is `(t-tcon "Unit" nil)`, and `i > d + 2` is `t-var (i - 1)`.
    `sle-block` and `sle-exit` pass 2. `sle-arm4` (`:97-103`) takes the length `ty` that
    `sle-redex`'s `t-app` spine already binds (`:111-113`) and gains `"seal-bld"`, answering
    `sle-bld t ty a`. For a
    block `(t-lam (t-lam (t-lam body)))` and length `len`:
    ```
    (t-let (qw) len
      (t-case (t-app (t-app (t-prim "=i") (t-app (t-prim "seal-bld room") (t-var 0))) (t-lit-i 0))
        (cons (karm "true" 0 (t-con "BuildR" "no-room" (cons (t-var 0) nil)))
        (cons (karm "false" 0
                (t-let (qw) (t-app (t-prim "seal-bld new") (t-var 0))
                  (t-con "BuildR" "built" (cons (t-app (t-prim "seal-bld exit") (sle-sub 3 0 body)) nil))))
          nil))
        none))
    ```
    Any other block shape is no redex and stays a `t-prim "seal-bld"`, which lowering refuses,
    as today's `seal-bytes` does. The header (`:12-24`) names the arm and the two `let`s.
  - `lib/lowering/upper/lower.chiral`, `emit-call` (`:332-339`): before `mk-calls`, `op` `"prim"`
    and `n` one of the three names route on `srcs`: `bld-put` `(c b v)` answers
    `(er-ok b ret (l-snoc Instr instrs2 (i-bput b c v)) st2)`; `bld-cut` `(c b)` takes a second
    fresh register `t` as `bbuf-used` does (`:336-339`) and emits
    `(i-const t (tt-i64) -1)`, `(i-sput (sw64) b t c)` and `(i-prim d "bld retype" (b) ret)`;
    `bld-done` `(c b)` emits the retype alone. The comment at `:220-227` names the three.
  - `lib/lowering/compile-back.chiral`, `prim-table` (`:65-71`), each domain a list as `:68-70`
    write it: `"seal-bld room"` `(talsig (cons (tt-i64) nil) (tt-i64))`, `"seal-bld new"`
    `(talsig (cons (tt-i64) nil) (tt-data "Bld" nil))`, `"seal-bld exit"`
    `(talsig (cons (tt-data "Bdone" nil) nil) (tt-bytes))`, `"bld retype"`
    `(talsig (cons (tt-data "Bld" nil) nil) (tt-data "Bdone" nil))`.
  - `lib/lowering/tal/erase.chiral`, `prim2lib-table`: `("seal-bld new" "nb-bld-new")`,
    `("seal-bld exit" "nb-id")`, `("bld retype" "nb-id")`, its closing line three parentheses
    longer; `tools/test/span-over.sh:589`'s two counts each three higher.
  - `lib/lowering/tal/eval.chiral`: `eval-exit?` (`:91-92`) holds `"seal-bld exit"` and
    `"bld retype"`; `"seal-bld room"` evaluates to 1 and `"seal-bld new"` to a fresh cell of
    its length, stated in the header beside the sys face.
  - `lib/lowering/tal/bytes.chiral`: `nb-bld-new-t`,
    `(ti-fn "nb-bld-new" 1 2 (t-seq (ti-bnew 1 0) (ti-ret 1)))`, consed onto `buf-lib`
    (`:1008-1012`). A fresh cell reads zero (`x64/mach.chiral:649-655`) and its length word is
    `n` until `bld-cut` stores the cursor.
  - Phase 80 gains §4's step-3 rows and mutants; their sources under `tools/test/samples/e84/`,
    and `prog/e84-probe.chiral`, a run root importing `memory/build` whose argument selects a
    row and whose exit reports it.
- **Build:** the compiler's blob holds no `seal-bld` site yet, so **`C1 == C2`**.
- **Check:** Phase 80 to step 3 green, M0 empty, step 3's mutants pinned. Phase 33 green with
  M3 at its new counts; Phase 37 green; Phase 61 green. The byte census moves nothing outside
  `tools/test/samples/e84/`. The suite as step 2's.
- **Land:** `L` is `lib/memory/build.chiral`, `loader.chiral`, `seal-erase.chiral`,
  `lower.chiral`, `compile-back.chiral`, `erase.chiral`, `eval.chiral`, `bytes.chiral`,
  `bin/chirality-bin`, `prog/e84-probe.chiral`, `span-over.sh`, the judge, the front end, the new
  samples.
- **Size:** L. Compiler source about 290 lines over 8 files: `build.chiral` about 80, the
  loader about 75, `seal-erase` about 40 (the five walkers' `k` and the arm), `lower` about
  20, the three tables about 15, `bytes.chiral` 3. The gate about 300 lines of judge, the probe
  root about 120, about 30 sources. Commit 3.

### Step 4: the stream readers through `bytes-concat`
- **Targets and change.** Each reader keeps its name and type, so no caller changes
  (`compile-all.chiral:79`, `http.chiral:421`, `optimizer-census.prog:206`,
  `file-io.chiral:60`, `:120`, `tools-fs.chiral:56`). Each gains `(import "memory/build")`
  and `(import "prelude/list")` where `reverse` is not already in reach.
  - `lib/lowering/compile-all.chiral:71-79`: `read-fd-go (fd acc)` reads chunks onto
    `(cons acc nil)` with a running sum through a helper `read-fd-chunks (fd cs)` until an
    empty read, then `(bytes-concat (reverse Bytes cs) 576460752303423487)`: `cat-ok` answers
    its bytes; `cat-over`, `cat-no-room` and `cat-bad` each `halt` with
    `"read-fd-all: <reason> at <n> bytes"`, since the face `(=> I64 Bytes)` has no error
    route. Today the same input ends the process through `nb-arena-fail`.
  - `prog/scriba/file-io.chiral:42-47`, `prog/shilpa/tools-fs.chiral:37-42`,
    `prog/optimizer-census.prog:58-63`: the same body under each name.
  - `lib/module/resolve.chiral:69-74`: `slurp-fd (fd)` the same with no initial chunk; the
    comment at `:63-68` keeps its reason for the name and adds that the fold is now a tail
    loop.
  - `lib/protocol/http.chiral:400-410`: `recv-all (s acc)` keeps `MAX-BODY`'s predicate on
    the running sum per chunk, `(<i sum MAX-BODY)` false closing the socket and answering
    `"response too large"` as today (`:406-408`); at `recv-closed` it calls
    `(bytes-concat (reverse Bytes cs) MAX-BODY)` and answers `(read-all-done s2 b)` on `cat-ok b`, and on any other answer closes `s2` and answers
    `(read-all-err "response too large")` for `cat-over` and `"response buffer: no room"` for
    `cat-no-room` and `cat-bad`. `recv-err` is unchanged.
  - Phase 80 gains rows S1 to S5 and mutants MS1 and MS2 (§4). S5 needs `prog/e84-probe.chiral`
    to import `ports/sock` and `protocol/http`, and the front end to start the serving arm in
    the background before the reading arm's `run` line and to kill it after.
- **Build:** `compile-all.chiral` is in the compiler's closure and now holds a `seal-bld`
  site, so the compiler's own code changes; step 3's promoted emitter emits it, so
  **`C1 == C2`**. The compiler's image now carries `buf-lib` and `nb-arena-try`.
- **Check:** Phase 80 to step 4 green, MS1 and MS2 pinned. Phase 20 (`transport.sh`, the path through
  `recv-all`) green. The byte census moves exactly the roots whose closure holds one of the
  six files; each still compiles, and the suite as step 3's. The self-compile through the new
  `read-fd-all` is the build itself.
- **Land:** `L` is the six files, `bin/chirality-bin`, the judge, the front end, the new samples.
- **Size:** M. Compiler source about 80 lines over 6 files. The gate about 110 lines, S5's two
  arms and the front end's background server included. Commit 4.

### Step 5: the JSON string, and PRB-145
- **Targets and change**, `lib/protocol/json.chiral:138-242`:
  - `esc-char` (`:140-147`) at `(-> (refine I64 (>= 0) (< 256)) (refine I64 (>= 0) (< 256)))`.
  - `hex4` (`:178-182`) answers -1 when any of its four digits is not hex, each digit's
    `hex-val` tested for -1 before the sum, so `"\uZZZZ"` and `"\u1Z00"` both refuse.
  - **The extent walk.** `str-extent (b i)`, today's `scan-str-go`, `scan-escape` and
    `scan-uescape` with every write removed, answers the closing quote's index or today's
    error message at the same index: `"unterminated string"`, `"unterminated escape"`,
    `"bad unicode escape"`, the last now also on a non-hex digit in the first escape. A high
    surrogate whose following `\u` has a non-hex digit is not paired, as today, and the walk
    continues at `i + 4`, where the next escape refuses.
  - **The fill.** `scan-string (b i)` runs the extent walk; on its index `j` the length
    `len = j - (i + 1)` is let-bound and guarded `(<i len 0)`, then `m = (+ len 1)` is
    let-bound and guarded on `m` itself, `(<i m 0)` then `(<i m 576460752303423488)`, each
    failing arm answering `(s-err "string too large")`, then
    `(seal-bld m (row) (lam (s mm bb) (str-fill s mm 0 bb b (+ i 1) j 0 0)))`. A let-bound
    sum keeps no range, so a guard on `len` alone, or on `(+ len 1)` in place of `m`, leaves
    `seal-bld`'s `(>= 0)` unproven (audit probes g1 and g3, `cannot prove refinement`; g2,
    the form above, loads). `str-fill`'s
    state is the cursor, the source index, the end `j`, a pending code point `cp` and a
    pending count `p`, 0 to 3. Each recursion writes one byte: a pending continuation byte
    `(bor 128 (band (shr cp 12) 63))`, `(shr cp 6)` or `cp` by a `case` on `p`, each with its
    literal count; else a raw byte as `(bget b k)`; else an escape's `(esc-char (bget b (+ k 1)))`;
    else a `\u` unit, whose code point (paired as today) is guarded `(<i cp 0)` and
    `(<i cp 1114112)` and whose lead byte is written under the length guards `(<i cp 128)`,
    `(<i cp 2048)`, `(<i cp 65536)`: `cp`, `(bor 192 (shr cp 6))`, `(bor 224 (shr cp 12))` or
    `(bor 240 (shr cp 18))`, setting `p` to 0 to 3. Every source read is guarded below `j`: a raw
    byte at `k < j`, an escape at `k + 1 < j`, a `\u` unit at `k + 5 < j` (`k + 11 < j` for its
    pair). At `k = j` with `p = 0` it cuts; `(<i c n)` false with work left cuts at `n`; a read
    the guards refuse, or `k` past `j`, means the fill and the extent walk disagree, and the fill
    then writes zeros to `n` and cuts there, which the length check below refuses. So no
    disagreement reads the source past `j`. After the seal: `no-room` answers
    `(s-err "string too large")`; `blen > len` answers `(s-err "string decode overran")`;
    otherwise `(s-ok (bytes->str x) (+ j 1))`. `utf8` and `scan-str-go`'s accumulator go;
    `hex-val`, `is-hi-surr`, `is-lo-surr` and `combine-surr` stay.
  - Phase 80 gains rows J1 to J8 and mutants MJ1 to MJ3.
- **Build:** `json.chiral` is not in the compiler's closure (the audit walked `prog/compiler.prog`'s
  imports at `HEAD`, 63 files: `sexp`, `compile-all`, `asm-reloc` in, `json`, `chacha`, `resolve`,
  `http` out), so C1 equals the promoted
  binary byte for byte and nothing is promoted; the build reports `cmp` against it.
- **Check:** Phase 80 to step 5 green. Phase 20 green. The byte census moves exactly the
  roots importing `protocol/json`, among them `prog/prapanca/backend.chiral` and
  `prog/shilpa/turn.chiral` (design §2). The suite as step 4's.
- **Land:** `L` is `json.chiral`, the judge, the front end, the new samples, and
  `records/lenses/problems.md` is not in it: PRB-145's state moves at step 9.
- **Size:** M. About 95 lines in one file, against today's 105 from `:138` to `:242`. The
  gate about 70. Commit 5.

### Step 6: the source literal
- **Targets and change**, `lib/surface/sexp.chiral`:
  - `:61-62`: `(def CH-NL (refine I64 (>= 0) (< 256)) 10)` and `CH-TAB` at 9 (probe PA).
  - `esc-char` (`:180-186`) byte to byte.
  - `read-string` (`:208-209`): an extent walk over `scan-str`'s and `scan-str-escape`'s
    branches with no write, answering `(r-err "unterminated string" i)` or
    `(r-err "unterminated escape" i)` at today's index or the closing quote's `j`; then the
    guarded length, `m` guarded on itself, and the guard byte as step 5's, a fill of one byte per
    step from `(bget b k)` at `k < j` or `(esc-char (bget b (+ k 1)))` at `k + 1 < j`, cut at `j`,
    padding to `n` on a disagreement as step 5's, and
    `(r-ok (s-str (bytes->str x)) (+ j 1))`, with `no-room` answering
    `(r-err "string literal too large" i)` and an overrun `(r-err "string literal decode overran" i)`.
    `scan-str` and `scan-str-escape` go.
  - Phase 80 gains rows L1 to L4 and mutant ML1.
- **Build:** `sexp.chiral` is in the compiler's closure; the change reaches the compiler's own
  code and not emission, so **`C1 == C2`**. Every ELF the compiler emits is unchanged.
- **Check:** Phase 80 to step 6 green. The byte census moves no root except those importing
  `surface/sexp` as a library: the compiler's own output for every root is byte-identical to
  step 5's, which is the reader's whole contract. The suite as step 5's.
- **Land:** `L` is `sexp.chiral`, `bin/chirality-bin`, the judge, the front end, the samples.
- **Size:** S. About 45 lines in one file. Commit 6.

### Step 7: the ChaCha stream
- **Targets and change**, `lib/crypto/chacha.chiral:157-197`:
  - `cc-at` (`:35-39`) declared to return `(refine I64 (>= 0) (< 256))` (`E286`, `checker-core/CK39`).
  - `chacha-xor (key nonce ctr msg)`: `n = (blen msg)`, let-bound; `n = 0` answers `cc-empty`, as
    today; `n` guarded `(<i n 0)` then below 2^59, each failing arm `cc-empty`;
    `(cc-args-ok key nonce ctr)` false answers `cc-empty`; the last counter
    `(+ ctr (- (/ (+ n 63) 64) 1))`, let-bound, failing `cc-args-ok` answers `cc-empty`;
    otherwise
    `(seal-bld n (row) (lam (s k b) (cx-fill s k 0 b key nonce ctr msg (chacha-block key nonce ctr))))`.
    `cx-fill`'s state is the cursor, the counter and the current block; at `(% c 64) = 0` with
    `c > 0` it takes the next block. Each step writes
    `(bxor (cc-at msg c) (cc-at ks (% c 64)))`, a byte by `E275`'s `bxor` rule over two bytes,
    and on `(<i c n)` false finishes with `bld-done`. `built x` answers `x`; `no-room` answers
    `cc-empty`, the documented refusal (`:192-194`). `cx-run`, `cx-blocks` and `cc-b1` go.
  - Phase 80 gains rows C1 to C4 and mutant MC1.
- **Build:** not in the compiler's closure: C1 equals the promoted binary; nothing promoted.
- **Check:** Phase 80 to step 7 green. Phase 31 (`crypto.sh`, the RFC 8439 vectors and the
  refusal rows) green. The byte census moves exactly the roots importing `crypto/chacha`.
- **Land:** `L` is `chacha.chiral`, the judge, the front end, the samples.
- **Size:** S. About 35 lines in place of 41. Commit 7.

### Step 8: emit's image
- **Targets and change:**
  - `lib/lowering/mach/asm-reloc.chiral`: `place-len (xs off acc)`, `place`'s walk answering
    `(Pair offs len)`; `place` kept as its first projection for `assemble`. `rel-byte (enc d k)`
    answers byte `k` of `apply-enc`'s encoding for tag `enc` at displacement `d`, each
    opcode byte a literal and each displacement byte `(band (shr d 8) 255)`, `(shr d 16)`,
    `(shr d 24)` or `d`, the `band` in each, as a `case` on `k` per tag, and `enc-len (enc)` the
    encoding's length; `apply-enc` and `mat-chunks` stay for `assemble`. `plan-fill (s n c b xs
    off offs i)`, one byte per step: an `a-bytes` chunk's byte `i` by `bget`, an `a-align`'s
    zero, an `a-rel`'s `rel-byte` with the label resolved once per chunk by
    `m-lookup` (`:79`); an unknown label, or `enc-len` differing from the chunk's `sz`, cuts at
    the cursor, short; `(<i c n)` false with plan left cuts at `n`, which the guard byte makes
    `len + 1`.
  - `lib/lowering/mach/emit-core.chiral:561-579`: `plan-with-peep`, `emit-with-peep`'s body
    without `assemble`; `emit-with-peep` reads `(assemble (plan-with-peep …))`.
  - `lib/lowering/x64/emit.chiral`: `emit-plan`, `(plan-with-peep x64 alloc-growing x64-peep
    fns lits)`; `emit`, `emit-truthful` and `emit-param` unchanged.
  - `lib/lowering/compile-emit.chiral:377-410`: `emit-elf-m` calls `emit-plan`, then
    `place-len`, looks up the entry and the four cells in `offs` as today, builds
    today's stub `Bytes`, then `hdr = (bcat (elf-ehdr k) (elf-phdr k))` at `k = (+ (blen stub) len)`,
    the length `elf-file` measures today (`elf.chiral:79-82` over `(bcat stub code)`,
    `compile-emit.chiral:145-151`), and fills `(+ (blen hdr) k)` plus the guard byte, that
    image length let-bound and guarded on itself as step 5's `m`: the header's bytes, the stub's,
    then `plan-fill`. `built x` with `blen x` equal to the image length answers `(elf-ok x)`;
    a different length answers `(elf-err "emit: image disagrees with its plan")`; `no-room`
    answers `(elf-err "emit: no room for the image")`. `assemble-elf` stays for `zs-elf`.
    The header's and stub's length is read off the `Bytes` built, not written as 344.
  - Phase 80 gains rows E1 to E5 and mutants ME1 to ME3.
- **Build:** emission's output for every program is the same bytes built another way, so
  C1, emitted by step 7's binary from the new sources, already writes the image the new way
  and its bytes for every root equal the old: **`C1 == C2`**.
- **Check:** the byte census over every root reads every ELF `sha256` equal to step 7's. Phase
  80 to step 8 green, ME1 to ME3 pinned. Phase 58's N61 corpus record unchanged. The suite as
  step 7's.
- **Land:** `L` is `asm-reloc.chiral`, `emit-core.chiral`, `x64/emit.chiral`,
  `compile-emit.chiral`, `bin/chirality-bin`, the judge, the front end, the samples.
- **Size:** M. Compiler source about 120 lines over 4 files: `rel-byte` about 45 (fourteen
  tags), `plan-fill` about 30, `place-len` about 10, `emit-elf-m` about 25, the faces about 10.
  The gate about 80. Commit 8.

### Step 9: the tree reads the change
- **Target:** `docs/elements/ledger.md:175`, `E84` to `built`, its check rewritten to §4's rows
  and mutants with each red set as measured; the roster cell
  `docs/arcs/memory-discipline-arc.md:103` to `built`; `docs/definitions/status-ledger.md`,
  the memory rows naming the builder, the no-room seal and the byte-ranged `bget`;
  `records/lenses/problems.md`, PRB-145's `state:` to `FIXED` and its `owner:` naming step 5's
  commit and rows J5 and J6, edited in place, no line added; a row appended at the end of
  `records/memory-discipline.md` with each step's generations and sizes, the census counts,
  every red set, and step 0's before beside the after (emit per ELF byte, `json-parse`,
  `read-string`, `chacha-xor` and `read-fd-all` at each length).
- **Land:** the land over these five files, each built from `$H`'s version with this step's
  edit made in `T`, no build.
- **Size:** S, docs only. Commit 9.

**Totals:** ten steps, nine commits, six promotions (steps 1 to 4, 6 and 8; steps 5 and 7
promote nothing). Compiler source about 870 lines over 33 files, plus the census rewrites, against the design's 22
files and 760 lines (§10.7); the difference is the room's TAL instruction through the `Alloc`
and `Mach` seams (about 130 lines the design placed in two files), the loader's literals, and
`rel-byte`'s fourteen tags. The gate about 900 lines of judge, front end and probe roots, and
about 60 sources.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 80 absent;
  `tools/test/byte-builder.sh`, `prog/gate-byte-builder.chiral`, `prog/e84-probe.chiral`,
  `prog/e84-room.chiral`, `lib/memory/build.chiral` and `tools/test/samples/e84/` absent. On
  the base binary: `bget`'s result is `I64` (P5a), `bbuf-put` takes any `I64` and masks it,
  `bbuf-new` past the reserve exits 1 (big40, big59), `"\u1Z00"` decodes to `E0 BC 80` (j1),
  and the five accumulators grow 4.0x per doubling (design §8).
- **Expected:** Phase 80 green on one line after each step, every row of that step and the
  steps before it `ok`, M0 empty, each mutant's red set as pinned. Phases 61, 20, 31, 33, 37
  and 58 green; when step 0 found Phase 91 registered (`E268` landed first), Phase 91 green on one line after every step, 25 rows after step 1 and 27 from step 2, the commit that adds `alo-room` and the join (PRB-179); every other phase as the baseline.
- **Named phase:** 80,
  `run_phase 80 "the sized byte builder, total over Shard 1 (E84)" byte-builder.sh`.
- **Form:** every verdict is a row of `prog/gate-byte-builder.chiral`, built by `judge_build`
  with the promoted binary and run as the front end's last command (`records/author-calls.md:545`,
  `:546`), `E276`'s form (`docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md` §4).
  Its import closure holds no `typing/` module and no `memory/build`. The front end blobs each
  row source over `lib:prog`, builds each mutant compiler from `prog/compiler.prog` over a
  scratch `lib/` with its patch, builds `prog/e84-probe.chiral` and `prog/e84-room.chiral` per
  compiler (a mutant may edit a file those roots link), and hands the judge `cc`,
  `fx <row> <blob>`, `run <row> <elf> <arg> [<stdin-file>] [<ulimit-d>]` and
  `mut <label> <compiler> <base-src> <mut-src>` lines. The judge compiles each blob with each
  compiler as a child through `gj-run` and reads exit, stderr and output size; it runs each
  probe ELF by its argument and reads exit and stdout. A type row reads `compiled` or its
  pinned `load:` line; a run row reads the exit and the line the probe prints,
  `e84 <row> <value>…`. Allocation rows read `heap-allocated` deltas the probe prints, which
  are deterministic for a fixed input.
- **The row sources.** Type rows are the design's probes with §3 step 3's real names imported
  from `memory/build` (sources in `records/probes/session-5ac3cc62.tar.xz`, `e84/p/` and
  `e84a/p/`), each a root whose `compile-main` reaches the def under test, so a refusal is the
  loader's. `REF` is `load: cannot prove refinement`, `TM` `load: type mismatch`, `LIN`
  `load: linear binder usage mismatch`, `BUF` the message `jg-buf-type` renders.

| row | step | route (design probe) | Shard 1 class | verdict |
|---|---|---|---|---|
| V1 | 1 | `(bbuf-put s 4 b 0 256)` inside `seal-bytes` | 5 | refused, `REF` |
| V2 | 1 | `bbuf-put` of `(- 0 1)` | 5 | refused, `REF` |
| V3 | 1 | `bbuf-put` of a bare `I64` parameter | 5 | refused, `REF` |
| V4, V13 | 1 | `bbuf-put` of `(bget src 0)`, sealed and read back (P5b); V13, `bbuf-put` of `(bbuf-get …)`: slot 0 copied to slot 1, and a loop copying one `Bbuf` into another (revisit probes g1, g3) | 5 | compiled; V4's run exits with the byte |
| V5 | 1 | `(the (refine I64 (>= 0) (< 256)) (bget src 0))` | 5 | compiled |
| V6, V14 | 1 | `bbuf-put` declared at its pre-step-1 type, no import; V14, `bbuf-get` at its pre-step-1 type, its result a bare `I64`, no import | 7 | refused, `BUF` |
| V11, V12 | 1 | `(bbuf-new s 4 256)`; `bbuf-grow` with the fill 256 (audit, class 5) | 5 | refused, `REF` |
| N1 | 1 | n1's shape written with the census rewrite's `the` | 5 | compiled |
| RM1 | 2 | `ti-broom` at 16, then `heap-allocated` (`e84-room`) | 9 | 1; the cursor unmoved |
| RM2 | 2 | `ti-broom` at 2^40, then `ti-bnew` of 16 read byte by byte | 9 | 0; the cursor unmoved by the room and moved by exactly 24 by the cell; every byte 0 |
| RM3 | 2 | `ti-broom` at 2^59 - 1 | 9 | 0, exit 0 |
| RM4 | 2 | under `ulimit -d 65536`, `ti-broom` at 128 MiB (the `mprotect` arm), then `ti-bnew` of 32 MiB, its last byte written and read | 9 | 0; the byte reads back; exit 0. Dropped if step 0's probe failed |
| RM5 | 2 | `ti-broom` at 32 MiB, then `ti-bnew` of 32 MiB, its last byte written and read | 9 | 1; the byte reads back; exit 0 |
| B0 | 3 | §11.1's base: a fill to `m` by `bld-done` at a run-time length under nested guards | 4 | compiled |
| T8 | 3 | `seal-bld` at an effectful `(rd t)`, the block filling to its bound `m` (t8) | 20, 1 | compiled |
| T9 | 3 | the block filling to `(rd t)` in place of `m` (t9) | 20, 1 | refused, `TM` |
| S1, S2 | 3 | the length shadowed inside the block; the cursor shadowed before `bld-cut` (s1, s2) | 2, 3 | refused, `TM` |
| S2B, S2C | 3 | the recursion at `(+ c 2)`; at `(- (+ c 2) 1)` (s2b, s2c) | 2 | refused, `TM` |
| S2E | 3 | a put at the cursor `n` (s2e) | 2 | refused, `REF` |
| S2F | 3 | the loop guarded by `(<=i c n)` (s2f) | 2 | refused, `REF` |
| S6 | 3 | `bld-cut` over a cursor forged by `the` (s3, s6) | 2, 3 | refused, `TM` |
| S2D | 3 | `bld-done` on the `(<i c n)` true branch (s2d, P3e2) | 4, 19 | refused, `REF` |
| P3B | 3 | one handle written twice (P3b) | 4, 6 | refused, `LIN` |
| S8 | 3 | the block returning `(bbuf-new s m 0)` (s8) | 4 | refused, `TM` |
| S9B | 3 | an inner `seal-bld` returning the outer `Bdone` (s9b) | 4, 6 | refused, `TM` |
| D1 | 3 | a `Bld` duplicated through a type variable at ω (d1) | 4 | refused, `load: linear field fst` |
| D6 | 3 | `checker-core/CK20`'s call result at an ω seat (d6) | 4 | refused, `TM` |
| K1 | 3 | a put's result dropped through `(_ unit)`, the block then cutting the original handle (k1b extended) | 17 | refused, `LIN`: a dropped `Bld` leaves no route to a `Bdone` |
| V7, V8 | 3 | `bld-put` of 256; of `(+ 255 1)` (P3g, v2) | 5 | refused, `REF` |
| V9 | 3 | `bld-put` of `(+ (bget src 0) 1)`, a computed byte unmasked | 5 | refused, `REF` |
| V10 | 3 | `bld-put` of `(band (+ (bget src 0) 1) 255)` (`E275`) | 5 | compiled |
| X1 | 3 | a program's own `(extern bld-peek … (Bld s n c) I64)` called in a block | 15 | refused at lowering, `extern does not lower` |
| LP1 to LP4 | 3 | each of `bld-put`, `bld-done`, `bld-cut`, `seal-bld` declared at another type, no import; `seal-bld`'s at the pre-audit block `(Bld s n 0)` | 7, 20 | refused, `BUF` |
| LC1 | 3 | `Bld` declared as a data with a constructor, beside the four externs | 7, 4 | refused, `BUF` |
| LC2 | 3 | `Bdone` with a constructor | 7, 4 | refused, `BUF` |
| LC3 | 3 | `BuildR` with its constructors swapped | 7 | refused, `BUF` |
| R1 | 3 | `e84-probe 1`: a fill of 16 bytes, byte `i` = `100 + i`, ended by `bld-done` | 4, 19 | `e84 R1 16` and the 16 bytes; exit 0 |
| R2 | 3 | `e84-probe 2`: `bld-cut` at 5 of 16 | 3 | `e84 R2 5` and bytes 100 to 104 |
| R3 | 3 | `e84-probe 3`: `seal-bld` at 2^40, then a `Bytes` of 16 | 9 | `no-room 1099511627776`; the next cell 24 B above the cursor read before the seal; its bytes 0; exit 0 |
| R4 | 3 | `e84-probe 4` under `ulimit -d 65536`: `seal-bld` at 128 MiB | 9 | `no-room 134217728`, exit 0. Dropped with RM4 |
| R5 | 3 | `e84-probe 5`: `bytes-concat` of `"ab"`, `""`, `"cde"` at ceiling 100 | 13, 8 | `cat-ok abcde` |
| R6 | 3 | `e84-probe 6`: `cat-add` at `(2^58, 2^63 - 1, 2^59 - 1)`, `(2^58, 2^58, 2^59 - 1)`, `(5, 7, 100)` (q1) | 1 | `-1 -1 12` |
| R7 | 3 | `e84-probe 7`: `bytes-concat` of `"abcde"` at ceiling 4 | 8 | `cat-over 4` |
| R9 | 3 | `e84-probe 9`: a block bound at 5 plus the guard byte, filled from 7 source bytes with no length check, cut at the cursor | 16 | `e84 R9 6`, the sixth byte the source's: the guard byte holds the overrun |
| TM1 | 3 | `put1`, a def holding one `bld-put`, through `prog/e259-region-buffer.prog`'s listing | 11 | its listing holds one `bput` line and no `unless`, `jumptable` or call line |
| TM2 | 3 | `x-bpt 1 2 3`'s bytes, printed by a root importing `lowering/x64/mach` | 11 | 25 bytes ending `88 54 08 08`: three loads of 7 and the store |
| S1 | 4 | `e84-probe 11`: `read-fd-all` on stdin of 0, 1, 65,536, 65,537 and 196,613 B | 13, 19 | each output's length and `sha256` equal the input's |
| S2 | 4 | `e84-probe 12`: `read-fd-all`'s `heap-allocated` on 4,000, 8,000 and 16,000 KiB | 8 | each doubling at most 2.1x |
| S3 | 4 | `e84-probe 13`: `slurp-fd` on S1's inputs | 13, 19 | as S1 |
| S4 | 4 | `e84-probe 11` on 196,613 B written 512 B at a time through a pipe | 13 | as S1 |
| S5 | 4 | `e84-probe 14` serving and `e84-probe 15` reading over a `sock-listen` socket at a scratch path both read from stdin: the server, started in the background by the front end, accepts once and sends its body in 64 KiB writes; the reader `sock-connect`s and calls `recv-all`. Bodies: `MAX-BODY` - 1 bytes then close; `MAX-BODY` bytes then close; `MAX-BODY` bytes with the socket held open (a peer that never FINs), the server then waiting in `sock-recv` for the reader's close (audit) | 8, 13 | `read-all-done` with 67,108,863 bytes and the body's `sha256`; `read-all-err response too large`; `read-all-err response too large` with the reader exiting 0 inside the row's timeout and the server seeing `recv-closed` |
| J1 | 5 | `e84-probe 21`: `json-parse` of a string of 4,000, 8,000, 16,000 B | 8 | each doubling at most 2.1x |
| J2 | 5 | `e84-probe 22`: ASCII, every simple escape, `é`, `ༀ`, `😀`, `\ud83d` then text, `\ud83dA`, raw UTF-8, `""` | 14, 19 | each decoded string's bytes equal the base's, pinned in the source |
| J3 | 5 | an unterminated string; an unterminated escape; `"\u12"` | refusal parity | today's three messages |
| J4, J5 | 5 | `"\uZZZZ"`; `"\u1Z00"` (j1) | PRB-145 | `bad unicode escape`, both |
| J6 | 5 | `"\ud83d\uZZZZ"` | PRB-145 | `bad unicode escape` |
| L1 | 6 | `e84-probe 31`: `read-string` on a literal of 4,000, 8,000, 16,000 B | 8 | each doubling at most 2.1x |
| L2 | 6 | `\n \t \" \\ \q` and a raw `é` in a literal | 19 | the base's bytes |
| L3 | 6 | an unterminated literal; an unterminated escape | refusal parity | today's messages at today's indices |
| C1 | 7 | `e84-probe 41`: `chacha-xor` at 4,096, 8,192, 16,384 B | 8 | each doubling at most 2.1x |
| C2 | 7 | `chacha-xor` at 0, 1, 63, 64, 65 and 200 B, a fixed key and nonce | 19 | each output's `sha256` equal to the base's, pinned |
| C3 | 7 | a 31-byte key; an 11-byte nonce; `ctr = M32` over 65 B; `ctr = M32` over 64 B | 19 | empty, empty, empty, 64 bytes |
| C4 | 7 | `ctr = -1` over 1 B | 19 | empty |
| E1 | 8 | `prog/resolve.prog`, `prog/paren-audit.prog` and `tools/test/samples/e84/e1.prog` compiled | 16, 19 | each ELF's `sha256` equal to the value step 8's first run records from step 7's binary (`tools/test/samples/e84/elf.tsv`), re-recorded by `--record` when emission moves for another reason |
| E2 | 8 | `e84-probe 51`: emit's `heap-allocated` on `prog/resolve.prog`'s blob over its ELF length | 8 | at most 70 B per ELF byte |
| E3 | 8 | `e84-probe 52`: `plan-fill` over a hand-made plan holding every `Asm` arm and every `EncTag`, at `place-len`'s length | 19 | its bytes equal `assemble`'s |
| E4 | 8 | `e84-probe 53`: E3's plan filled at one less than `place-len`'s length, plus the guard byte | 16 | the sealed length exceeds the bound: refused as a value |
| E5 | 8 | `e84-probe 54`: a plan naming an unknown label | 16 | cut short: refused as a value, exit 0 |

**The mutants.** Each is one or two literal patches in a scratch `lib/`, refused unless each
needle occurs once and the file changed (`tools/test/linear-record.sh:48-57`); a compiler built
from `prog/compiler.prog` over that `lib/` by `$CC` and run over every row source; the two
probe roots built over that `lib/`. A refused edit hands in the base source, which the judge
reads red. The judge asserts each mutant compiler differs from `cc`, runs M0 green, and pins
each FULL red set; a mutant whose red set is empty fails the phase. Each mutant is added with
its step. The predictions are reasoned from §3's code and not run (no build in this stage);
the first green run records each set end to end, and a set that differs is reported with each
row's cause before it is pinned. A mutant whose own compiler fails to build is reported as
such and never pinned.

Each needle is one line the file holds once: `edit` counts matching lines with `grep -cF`
(`tools/test/linear-record.sh:51`), so a needle that spans lines never matches and one that
two lines share is refused. Where this SPEC writes the code the needle is quoted here; where
the code is written at its step (`nb-arena-try`, the loader literals, `rel-byte`, the readers,
the decoders) the step fixes the line and the build reports it.

A red set is pinned per step and moves when a later step puts the patched code inside the
compiler's own closure (audit): from step 4 `compile-all.chiral`'s `read-fd-all` fills through
`bytes-concat`, and the mutant compiler reads its own input through it, so MU and MA2 (each
`cat-bad`, the reader halting) and MC (every input byte replaced by its index) read every row
red; MN's compiler fails to build from step 4 and MM's from step 6. Each such step re-pins the
set with each row's cause.

| mutant | step | file: needle → replacement | breaks | predicted red set |
|---|---|---|---|---|
| M0 | all | none | nothing | empty |
| MN | 1 | `prelude.chiral`: `(extern bget (-> Bytes I64 (refine I64 (>= 0) (< 256))))` → `(extern bget (-> Bytes I64 I64))` | the byte range on reads (class 5) | V4, V5. From step 3 `build.chiral`'s `cat-fill` puts `(bget x i)` and is refused `REF`, so every row importing `memory/build` reads `REF`: each pinned otherwise reads red, and the probe roots do not build, so every run row from step 3. V10 does not move: `E275`'s `band` with 255 is a byte whatever its operand. From step 4 `compile-all.chiral` imports `memory/build`, so the mutant compiler fails to build; MN then patches a probe-only `lib/` handed to the row sources and the probe roots, not to `prog/compiler.prog` |
| MB | 1 | `buf.chiral`: `(refine I64 (>= 0) (< n)) (refine I64 (>= 0) (< 256)) Unit))` → `(refine I64 (>= 0) (< n)) I64 Unit))` (the `bbuf-put` line, once), and `loader.chiral`: `(some lxb-bb-put)` → `(some (lxb-nb-put "Bbuf"))` | the byte range on `Bbuf` writes (class 5) | V1, V2, V3 and V6 compile |
| MB2 | 1 | `loader.chiral`: `(some lxb-bb-new)` → `(some (lxb-nb-new "Bbuf"))`, and `buf.chiral`'s `bbuf-new` line's fill seat back to `I64`, its needle fixed at step 1 (audit) | the byte range on `Bbuf` fills (class 5) | V11 compiles |
| MG | 1 | `buf.chiral`: `(refine I64 (>= 0) (< n)) (refine I64 (>= 0) (< 256))))` → `(refine I64 (>= 0) (< n)) I64))` (the `bbuf-get` line, once; the put's line ends `Unit))`), and `loader.chiral`: `(some lxb-bb-get)` → `(some (lxb-nb-get "Bbuf"))` (revisit, PRB-169) | the byte range on `Bbuf` reads (class 5) | V13 `REF` (the narrowed put refuses the bare read, revisit probes g1c, g3c) and V14 compiles. No later step moves it: no code `E84` writes calls `bbuf-get` |
| MR1 | 2 | `sys.chiral`: `nb-arena-try`'s code-1 arm answers 1 | the ceiling refusal (class 9) | RM2 and RM3 read 1; from step 3 R3, whose `seal-bld new` then reaches `x-gbnw`'s grow and exits 1 through `nb-arena-fail` |
| MR2 | 2 | `sys.chiral`: `nb-arena-try`'s code-2 arm calls `nb-arena-fail` with 2, as `nb-arena-commit`'s does (`sys.chiral:150-153`) | the failure answered as a value (class 9, 18) | RM4, R4: exit 2 |
| MR3 | 2 | `sys.chiral`: `nb-arena-try` publishing the new end before `nb-sys-mprotect` | the cursor moves only after the commit (class 9) | RM4 alone: the refused room leaves `heapend` published past uncommitted pages, the 32 MiB cell fits under it with no grow, and its last byte lands on `PROT_NONE`, exit 139. R4 still reads `no-room` |
| MS0 | 3 | `seal-erase.chiral`: the arm's `(t-app (t-prim "seal-bld room") (t-var 0))` → `(t-lit-i 1)` | the room checked before the block (class 9) | R3 exits 1 (the reserve) and R4 exits 2 (the `mprotect` refusal), each through `nb-arena-fail` |
| MU | 3 | `lower.chiral`: the `bld-cut` route's `(i-sput (sw64) b t c)` removed | the sealed length is the cursor (class 3) | R2 reads 16; R5 reads `cat-bad 6`. R9 does not move: it cuts at its allocated length, which is what the store would write |
| MC | 3 | `lower.chiral`: the `bld-put` route's `(i-bput b c v)` → `(i-bput b c c)` | the put writes its value at its cursor (class 2, 4) | R1, R2, R5, R9 |
| MM | 3 | `build.chiral`: `(1 b (Bld s m 0)) (Bdone s m))) BuildR))` → `(1 b (Bld s n 0)) (Bdone s n))) BuildR))` (the length binder stays, unused) and `(cat-fill s k 0 b bs 0)` → `(cat-fill s m 0 b bs 0)`; `loader.chiral`: the block's two indices moved from the length binder to the outer `n`, the needle fixed at step 3 | the block binding its own length (class 20, 1) | T8 and B0, each `TM` at HEAD's checker (audit probe on the patched text); T9 compiles at HEAD's checker, and with `E277` built (step 0) T8 and T9 read `load: effectful argument at a dependent seat (bind it with let first)`, since the outer `n` is a dependent seat again; every run row from step 3. Without the `cat-fill` patch `bytes-concat` itself is refused `TM` and T9 reads its own pinned `TM`, which is why the patch is owed. From step 6 `sexp.chiral`'s block binds the length, the mutant compiler fails to build, and MM runs as MN does over a probe-only `lib/` |
| MA | 3 | `build.chiral`: `(case (<i t 0) (true -1) (false (case (<i t ceil)` → `(case (<i t t) (true -1) (false (case (<i t ceil)` (`cat-add`'s one line; `(case (<i t 0) (true -1)` alone matches two lines, `cat-sum`'s too) | the guard after an add (class 1) | R6 reads a negative sum in place of its first `-1` |
| MA2 | 3 | `build.chiral`: `cat-sum`'s `(nil acc)` → `(nil (- acc 1))` | a sum and a fill that disagree (class 16) | R5 reads `cat-bad 5`: the sum is 4, the block 5, and the fill writes all five bytes before the list ends |
| MT | 3 | `x64/mach.chiral`: `x-bpt`'s line `(x-load-rdx val) x-store-byte))))` (`:719`, the needle's one match) → `(x-load-rdx val) (bcat (bcat (bcat (b1 132) (b1 210)) (bcat (b1 116) (b1 0))) x-store-byte)))))`, a `test dl, dl; jz +0` before the store | the put never branches on its value (class 11) | TM2: 29 bytes |
| MS1 | 4 | `compile-all.chiral`: `read-fd-go` restored to today's `(bcat acc chunk)` body | one sized fill (class 8) | S2 |
| MS2 | 4 | `http.chiral`: `recv-all`'s running-sum test `(<i sum MAX-BODY)` → `(<i sum (+ MAX-BODY MAX-BODY))`, the line fixed at step 4 | the refusal at `MAX-BODY` (class 8) | S5's third case alone: the reader keeps reading the held-open socket and the row reads its timeout. The second still reads `response too large`, from `bytes-concat`'s ceiling at `MAX-BODY` |
| MJ1 | 5 | `json.chiral`: `hex4`'s per-digit test removed | PRB-145 refused per digit | J5 only. J4 and J6 still refuse at the code point's floor guard: a floor misses a non-negative sum, the design's j1 |
| MJ2 | 5 | `json.chiral`: the string's `len` one less | a fill longer than its bound (class 16) | each J2 string whose decoded length equals its source length (ASCII, raw UTF-8), `string decode overran`; a string holding an escape decodes shorter than its source and does not move |
| ML1 | 6 | `sexp.chiral`: the literal's `len` one less | the same (class 16) | L2, `string literal decode overran`. The mutant compiler reads every literal of every source that way, so rows whose sources hold a literal also read red, and the judge pins what it reads |
| MC1 | 7 | `chacha.chiral`: the last counter's `cc-args-ok` test removed | a refusal decided for the whole stream (class 19) | C3's third case: 65 bytes, block 2 xored with an empty keystream, plaintext out |
| ME1 | 8 | `asm-reloc.chiral`: `place-len`'s `a-align` arm advancing `off` by 0 | a size pass and a fill that disagree (class 16) | every compile under the mutant refused `emit: image disagrees with its plan`, so every row that compiles, and the probe roots do not build, so every run row, E3 to E5 included |
| ME2 | 8 | `asm-reloc.chiral`: `rel-byte`'s second displacement byte without its shift | the image's bytes | E1, E3, and every run row, whose programs jump wrong |
| ME3 | 8 | `compile-emit.chiral`: the stub's copy stopping one byte early | an exact site sealed short (class 19) | every compile refused `emit: image disagrees with its plan` |

**The sweep.** Every class of Shard 1 (`docs/banks/attack-position.md:69-88`), with what
answers it in Phase 80, or the limit and its owner.

| # | class | answered by |
|---|---|---|
| 1 | size computed by wrapping arithmetic | R6, MA; T8, T9, MM (the length evaluated once); a product's wrap is `enforcement/N31`'s |
| 2 | write or read past either end | S1 to S2F, S6, MC. The read half is a **limit**, `bget`'s index (`diagnostics/L7`, `enforcement/N22`); a forged index through a retyped compiler-known extern a **limit** until `E262` |
| 3 | a length from input trusted | R2, MU, S2, S6 |
| 4 | a byte nobody wrote | B0, S2D, P3B, S8, S9B, D1, D6, LC1, LC2, R1, MC |
| 5 | a value truncated into a byte | V1 to V14, N1, MN, MB, MB2 (both `Bbuf` fills narrowed with the put, audit), MG (the read narrowed with them, revisit) |
| 6 | the handle used after the seal, or sealed twice | P3B, S9B; Phase 61's region rows |
| 7 | the sealed bytes read at another type | LP1 to LP4, LC1 to LC3, V6, V14; `RE1` for a mark of the type a value was made at |
| 8 | unbounded growth, quadratic building | S2, J1, L1, C1, E2, R5, R7, MS1, S5, MS2 |
| 9 | a failed allocation | RM1 to RM5, R3, R4, MR1 to MR3, MS0 |
| 10 | secret bytes left in released memory | **limit** until `E82` builds (its reset zeroes, mutant MF0); an eager wipe is `crypto-primitives/K68` |
| 11 | the output's length or a write's timing | TM1, TM2, MT; the length channel is the caller's, `crypto-primitives/K49` |
| 12 | a speculated write past the check | **limit**, `records/author-calls.md:656` |
| 13 | a stream's length read twice | R5, S1, S3, S4; T8; S5 |
| 14 | a NUL or multi-byte unit split | J2, surrogates and raw UTF-8 decoding as today; bytes leaving as a C string are the crossing's row |
| 15 | a builder appended into itself | X1: no operation reads a `Bld` |
| 16 | a size pass and a fill that disagree | R9, E4, E5, MA2, MJ2, ML1, ME1 |
| 17 | a linear handle dropped through `(_ …)` | K1; the drop itself is `checker-core/CK32` (`E269`) |
| 18 | a failed allocation anywhere else | **limit**, `errors-as-values/EV19`; MR2 keeps the seal's own arm a value. `read-fd-all`'s face halts (§3 step 4) and sits in this class |
| 19 | an exact site sealed short | S2D, R1, C2, C3, E1, E3, MC1, ME3; the decoders' outputs, J2 and L2 |
| 20 | a length read twice through an effectful term | T8, T9, MM, LP4 |

- **Done when:** after step 8, Phase 80 is green with M0 empty and every mutant pinned, each
  red set as predicted or reported; the byte census at step 8 reads every ELF identical to
  step 7's; Phases 61, 20, 31, 33, 37 and 58 are green, and Phase 91 at 27 rows when step 0 found it registered; the registration witness is green; and
  the suite otherwise matches the step 0 baseline, under the candidate and again under the
  promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A bulk write on `Bbuf` or `Bld`: design §9.5 question 10, `E259`'s operation set.
  - A typed multi-byte put and a proof per loop of `c <= n`: `E41`, `substrate-floor/SU16`
    (design §10.5 K-b). Until then each multi-byte unit is loop state written one byte per
    recursion (§2).
  - A read straight into a builder, which would take the stream form from 2n to n: a
    read-into crossing no row holds (design §9.2).
  - `emit-program`'s two function-local quadratics, `cat2` at
    `lib/lowering/mach/emit-core.chiral:221`, `:515` and `cenv-del` at `:26-33`: owed rows,
    design §5 question 6.
  - A fourth `E82` scope around `emit-program`: design §9.5 question 9, `memory-discipline/M2`.
  - Class 10, secret remanence: a limit until `E82` builds; an eager wipe
    `crypto-primitives/K68`, `custody-executes/CU4` (`E40`).
  - Class 12, speculation past the loop guard: `records/author-calls.md:656`.
  - Class 2's read half, `bget`'s unrefined index: `diagnostics/L7`, `enforcement/N22`. The
    decoders' fills read their source at indices the extent walk bounded, which no type
    states.
  - The forge through a retyped compiler-known extern: `E262` (`enforcement/N70`); whichever
    of `E262` and `E84` builds second writes `E84`'s names into the other's check (design §11.5
    R3, §3 step 0).
  - Class 18, every allocation outside `seal-bld`: `errors-as-values/EV19`. `read-fd-all` and
    its copies keep their `Bytes` faces and halt on a failed fill (§3 step 4); a result face
    reaches every caller (`prog/compiler.prog:17`, `prog/prose-lint.prog:236`,
    `prog/paren-audit.prog:217`, `prog/shape-census.prog:600`, `prog/wield.prog:41`), and the
    readers' home is `binary-split/B1` (`docs/arcs/binary-split-arc.md:111`).
  - `Bits 8` in place of `(refine I64 (>= 0) (< 256))`, and the masks with it:
    `crypto-primitives/K66` (`E245`).
  - The prior art §2 leaves unpinned: one `research` run, an `FD` row, on the stack canary's
    published form and on Linux's accounting of a private writable `mprotect` against
    `RLIMIT_DATA`.
- **Holes, each for the session to row:**
  - Design §10.3 (`docs/arcs/parts/memory-discipline-M4.md`, the paragraph after the
    `bget` bullets) states that a long walk's `(<i c n)` false arm *"answers the same error"*.
    The operation set cannot: that arm can only cut at `n`, which no length comparison tells
    from an exact fill. §2 realizes the claim with the guard byte; the design text is
    untouched by this run.
  - Design §10.7 places the fallible allocation in `lib/lowering/tal/bytes.chiral` and
    `sys.chiral` at about 60 lines. E204 and the whole-image link refuse that home (§2); the
    room is a TAL instruction through the `Alloc` and `Mach` seams at about 190 lines.
  - `recv-all`'s `MAX-BODY` refusal had no row that reaches it: Phase 20 drives the transport
    path, and no gate sends a body of 64 MiB. The audit added S5 and MS2 at step 4, over a
    `sock-listen` socket with a background server, since a socket pair in one process blocks
    once the kernel's buffer fills. At `HEAD` the refusal is unreachable: `recv-all`'s
    `(bcat acc chunk)` allocates about 4,096 × k²/2 bytes over k chunks and the 64 GiB reserve
    (`compile-emit.chiral:50`) runs out near 5,800 chunks, about 24 MB, so a peer that sends
    more ends the process through `nb-arena-fail` before `MAX-BODY` is read. S5 can only be
    green from step 4.
  - `tools/test/samples/e259/w3_bbuf_rmw.prog` writes an unproven `I64` through `bbuf-put`
    and depends on the mask the narrowing removes (§2); step 1 masks it, and `E259`'s Phase 61
    row text names the change.
  - `docs/elements/specs/E259-region-indexed-buffer-SPEC.md:108-109` expects the compiler to
    name no buffer operation; from step 4 its image carries `buf-lib` and `nb-arena-try`.
  - The design's mutant *"the cursor shifted by one"* (§10.7's ledger row) is MC here, the
    value replaced by the cursor: a shift needs a fresh register and an add the route does not
    hold, and MC reddens the same rows. Step 9's ledger text names MC as built.
  - `lib/surface/sexp.chiral:269` defines `read-all`, and so does `prog/scriba/file-io.chiral:42`;
    a blob holding both is `duplicate label`. Not this element's; found reading the copies.
- **Writes owed outside this SPEC, each for the arc owner** (design §10.7): `E85`'s
  *"dps emit"* at `docs/elements/catalog.md:335`; the summary at `records/author-calls.md:751`,
  stale on emit since design §8; a `checker-core` register row for K-g beside
  `docs/definitions/bug-classes.md:54`, now `E277`'s; Shard 1 and [[bug-classes]] holding
  §10.4's row 19 and the effectful length, which the bank holds at `:87-88`; design §9.6's list
  of readings that route to this element.
- **Follow-on:** `E275`, `E276`, `E277` and `E286` (`checker-core/CK39`, minted and specced at
  `5e2c7d35`, Phase 83, after `E276` and `E278`) are consumed at step 0. `E82`, `E262`, `E245`, `E269` and `E41`
  each retire a named limit above when they build. `E283` and `E284` touch `x64/mach.chiral`,
  `erase.chiral` and `prelude.chiral`; whichever lands after this element's step 0 re-takes
  its lines by text, as step 0 does here.
- **Related:** [[arcs/memory-discipline-arc]], [[arcs/parts/memory-discipline-M4]],
  [[arcs/parts/memory-discipline-M8]], [[arcs/parts/memory-discipline-M2]],
  [[arcs/parts/checker-core-CK36]], [[arcs/parts/checker-core-CK39]],
  [[arcs/parts/checker-core-CK41]], [[banks/attack-position]], [[banks/memory]],
  [[working-discipline]], `E259`, `E258`, `E275`, `E276`, `E277`, `E82`, `E262`, `E245`,
  `E269`, `E41`, `records/lenses/problems.md` PRB-145, PRB-147, PRB-150,
  `records/findings.md` FD-159, FD-160, FD-145.

## 6. Audit (SPEC level, 2026-11-08)

Run by `pipeline-audit` at `HEAD` `5e2c7d35` (`a30f04b2` when it began; no commit between moved
`lib`, `prog`, `bin` or `tools`), `bin/chirality-bin` sha256 `17a6769dc042…`, unchanged. Code read
by `git show HEAD:`. Probes are `bin/chirality check` on that binary over a `git archive` of `bin`,
`lib` and `prog` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e84a2/`, one
tree as `HEAD` and one with only `prelude.chiral:97` narrowed (step 1's `bget`); §3 step 3's
`build.chiral` text was extracted from this file and prepended to each probe. No program was run.

**Verdict: PASS.** Every defect was mechanical and is fixed in place; no question needs the author.

**Probes.** The step 3 text as written fails to parse (one `)` too many closing `bytes-concat`);
fixed, it loads under the narrowed `bget` to lowering (`extern does not lower`, the stand-in) and
is `cannot prove refinement` under `HEAD`'s `bget` (P5a). Rows re-derived in the block-bound form
and read as §4 pins them: B0 and T8 load; T9, S1, S6, S8, S9B, D6, S2, S2B, S2C `type mismatch`;
S2D, S2E, S2F, V7, V8, V9, `(- 0 1)` `cannot prove refinement`; V4's put of a narrowed `bget`
loads; P3B and K1 `linear binder usage mismatch`; D1 `linear field fst`. Further attacks, each
refused: a cursor forged by `(the (Bld s n (+ c 3)) b)` (`type mismatch`), the handle returned
beside a `Bdone` (`pair checked against a different data type`), `seal-bld` at an unguarded
length (`cannot prove refinement`), `bld-cut` at `m` over the fresh handle (`type mismatch`).
MM's patched text: T9 loads and T8 and B0 are `type mismatch` at `HEAD`'s checker; without its
`cat-fill` patch `bytes-concat` is itself refused and T9 reads its own pinned verdict. V10, the
decoders' bitwise lead bytes, and every loader row (V6, LP, LC) need `E275` or a compiler build
and were not probed.

**The guard byte holds.** Inside the block the only exits are `bld-done` and `bld-cut`, both a
payload-free `Bdone s m`, and `bld-put` needs `c < m`, so a walk at `c = m` with plan left can only
seal `m` bytes, the same value an exact fill seals. Allocating `bound + 1` and always ending in
`bld-cut`: a walk of at most `bound` bytes seals its own count, and any longer walk writes the guard
byte and seals `bound + 1`, which `blen ≠ bound` (emit, `bytes-concat`) or `blen > bound` (the
decoders, whose output never exceeds their source: two escape bytes give one, six give at most
three, twelve give four) refuses. Bytes past a cut are unwritten and read zero. The audit added
the decoders' read bound: a fill that disagrees with its extent walk now pads to `n` without
reading past `j`.

**`nb-arena-try` linked on use leaves other images byte-identical:** it stays out of `sys-lib`
and so `link-lib`; the image is `native-lib`, `link-lib`, the object, `buf-lib` on use and
`nb-arena-try` on use, in that order (`compile-emit.chiral:379`); `x-fin` gains no label; the
`Mach` and `Alloc` fields change the compiler's code and no program's. Step 2's census is the check.

**FIXes.** §2: `sys.chiral` `:176-206` → `:176-202`; loader `:606-609` → `:611-613`, `:603-605` →
`:607-610`, `:557-558` → `:555-556`, `:578` → `:579`; `E279`'s Phase 77 at `:75`; `sexp.chiral`'s
`read-all` at `:269`; the ELF header measured over stub and plan (`elf-file` over
`(bcat stub code)`, `compile-emit.chiral:145-151`): step 8's `(elf-ehdr len)` would have shorted
`p_filesz` by 224 and moved every image; chacha's wrap argument with its guards ordered so.
Step 1: `bbuf-new`'s and `bbuf-grow`'s fill seats narrowed with `bbuf-put` (class 5 had a masked
route left), rows V11, V12, mutant MB2. Step 3: the paren; `cat-add`'s guard on one line so MA's
needle matches once; `prim-table` domains as lists; `bld-cut`'s second fresh register; `sle-arm4`
given `ty`. Step 4: `recv-all` passes `MAX-BODY` as its ceiling; row S5 and mutant MS2 reach the
`MAX-BODY` refusal (the session's FIX). Steps 5, 6, 8: the seal's length guarded on its let-bound
self (probes g1, g3 refused, g2 loads); reads bounded by `j`. Step 7: `n` guarded before the last
counter. §4: RM4 allocates 32 MiB so MR3 has something to fault; predicted red sets corrected for
MN (V10 out, compiler unbuildable from step 4), MB (needle written), MR1, MR2 (exit 2), MR3 (RM4
alone), MS0 (R4 exits 2), MU (R9 out), MM (three patches, `E277`'s message), MA2 (`cat-bad 5`),
MJ2, ME1 (E3 to E5 in); the one-line needle rule and per-step re-pinning stated. The land: the
stale check covers every path in `L`; `master` checked equal to `HEAD`; `W` moved with `--force`,
since a plain checkout refuses `W`'s own uncommitted and untracked copies (measured). `CK39` named
as `E286` (Phase 83, after `E276` and `E278`).

**Checked and holding.** Phase 80 is claimed by no other SPEC (77 to 79, 81 to 83 taken).
`run_phase 61` the highest registered at `HEAD`. Every step 1 to 8 carries the build rule and is
one commit; steps 5 and 7 promote nothing, their files outside `prog/compiler.prog`'s 63-file
import closure (`json`, `chacha`, `resolve`, `http` out; `sexp`, `compile-all`, `asm-reloc` in).
Step 8's `C1 == C2` follows once the header length is right. The land is `E276`'s scratch-index
form step for step. Step 0's preconditions do not hold at `HEAD`: `E275` to `E277` and `E286`
read `design`; step 0 stops until they build. Every `E#` in §5 is minted.

**Holes, for the session to row.** `Hbuf`'s writes (`hbuf-put`, the `hbuf-new` and `hbuf-grow`
fills) mask an `I64` to 16 bits the same silent way; outside Shard 1's bytes. `bytes-concat` on
an empty list answers `cat-ok` at any ceiling while a list of one empty chunk at ceiling 0 answers
`cat-over`; harmless, inconsistent. `docs/elements/specs/E285-timing-model-SPEC.md:271` writes
"phase 80 judges them" where its phase is 82. At `HEAD` `recv-all` cannot reach `MAX-BODY` (§5).

**Prior art.** As §2's: FD-160 and FD-159; the guard byte and the `RLIMIT_DATA` refusal remain
owed to one `research` run.

⚑ **2026-11-08, session:** `bytes-concat` on an empty list answers ok at any ceiling while a list of one empty chunk at ceiling 0 answers over (the audit's hole 2); step 3 makes both read the same sum against the same ceiling and pins the boundary in a row.

⚑ **2026-11-08, session (from `memory-discipline/M14`'s audit):** mutants MB and MB2 restore `(lxb-nb-put "Bbuf")` and `(lxb-nb-new "Bbuf")`, so `lxb-nb-new`, `lxb-nb-put` and `lxb-nb-grow` stay defined in `lib/module/loader.chiral` while those mutants exist; a cleanup that deletes them must rewrite MB and MB2 in the same commit.

⚑ **2026-11-08, revisit against PRB-169 (`records/lenses/problems.md`), verdict AMEND, record `MD-16` (`records/memory-discipline.md`):** this SPEC narrowed `bget`, `bbuf-put` and both `Bbuf` fills to `(refine I64 (>= 0) (< 256))` and left `bbuf-get` (`lib/memory/buf.chiral:61`) returning a bare `I64`, though it lowers to `i-bget` (`lib/lowering/upper/lower.chiral:239`), the zero-extending load `bget` lowers to. After step 1 `(bbuf-put … (bbuf-get …))` would have been refused. Measured on `bin/chirality-bin` at `HEAD` `fdf09c5a` (sha256 `2de4de90b5a1…`), each a single `bin/chirality check` over a `git archive` of `bin`, `lib` and `prog` under `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e84r/`, on a stand-in carrier `(data Xb ((s Region) (n I64)))` with `xb-new`, `xb-put` at step 1's types and `xb-get` at either result, since `HEAD`'s loader pins the real names: g1, slot 0 copied to slot 1 under a narrowed read, and g3, a loop copying one buffer into another, load to lowering (`extern does not lower`, the stand-in); g1c and g3c, the same with the read's result a bare `I64`, are `load: cannot prove refinement`; g2, a narrowed read passed to an `I64` parameter and returned at `seal I64`, loads. Step 1 now narrows `bbuf-get`'s result beside `bbuf-put` (§2's `bbuf-put` and loader rows, step 0's re-taken lines, step 1's `buf.chiral` and loader bullets), §4 gains V13 and V14 and mutant MG, and the sweep's classes 5 and 7 name them. No step, land, phase or census rewrite moves: the refinement erases (`compile-front.chiral:98`), so no ELF moves and `C1 == C2` stands. `lxb-nb-get` stays defined: `hbuf-get` reads it until `memory-discipline/M14` (`E288`) builds, and MG restores `(lxb-nb-get "Bbuf")` after, so a cleanup that deletes it rewrites MG in the same commit, as MB and MB2 bind `lxb-nb-new`, `lxb-nb-put` and `lxb-nb-grow` above.

The census of `bbuf-get` at `HEAD` under `lib/`, `prog/` and `tools/test/` (the working tree's untracked and modified files hold no other): `lib/memory/buf.chiral:61`, the declaration step 1 narrows; `lib/module/loader.chiral:590`, the pinned row step 1 points at `lxb-bb-get`; `lib/lowering/upper/lower.chiral:239`, the lowering, unchanged. `prog/gate-region-buffer.chiral:285` names it as L17's label, a string. `tools/test/samples/e259/b3_bbuf_index.prog:7` reads index 4 of a 4-slot buffer at `seal I64`: refused for the index as today, the narrowed result widening to `I64` as g2 shows. `tools/test/samples/e259/l17_bbuf_get.prog:11`, `:13` declares `bbuf-get` with its index unrefined, no import: refused `jg-buf-type` as today, since it matches neither literal. `tools/test/samples/e259/w3_bbuf_rmw.prog:17` passes the read to `step`, an `I64` parameter: loads as g2; its write is step 1's `(band x 255)` already. No root needs a rewrite, and no Phase 61 verdict moves. `bbuf-fill-from` (`buf.chiral:87`) reads through `bget`, not `bbuf-get`.

Prior art: no `FD` row pins a typed read whose range is its load's width; `records/findings.md` returns 0 for `movzx`, and its `uint8` and `zero-exten` hits are other subjects, FD-129 pinning only that an 8-bit register write leaves the upper bits (X86SDMV1:4340-4341), which is why the byte load is an explicit zero-extend. The narrowing rests on the tree's own lowering (`x-movzx-byte`, §2's `bget` row). Owed to one `research` run: Low*'s `LowStar.Buffer.index` over a `buffer uint8` and Rust's `[u8]` index each answering the element's own width type.

⚑ **2026-11-08, revisit against PRB-179 (`records/lenses/problems.md`), verdict AMEND, record `MD-18` (`records/memory-discipline.md`):** step 0 named `E82`, `E262`, `E266`, `E270`, `E283` and `E284` as possibly landing first and never `E268`, and step 2's check expected *"The suite as step 1's"*. `E268`'s row K counts the `((alo-` sites in `lib/lowering/mach/emit-core.chiral` against its two roots' hook instructions, 4 after `E82` (`docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md` §3 step 0, §4), so with `E268` built first step 2's `((alo-room disc) m dst len)` reads 5 and turns Phase 91 red. Read at `HEAD` `9cff46ee`, no run. Step 0 now records whether `run_phase 91` is registered and, when it is, re-takes the census at 4 and the roots', judge's and front end's texts; step 2 makes `E268`'s addendum edits in the commit that adds `alo-room` (both roots at `nregs` 7 with `(t-seq (ti-broom 6 2)` after the `ti-bnew`, both goldens at `enter nregs=7` with line 7 `r6 = room len=r2` or `r6 = room-fixed len=r2`, 10 lines each, 27 rows, K at 5, M-MACH to `A10`, M-ENC and M-SEAM unmoved) and lands the three files; §4 expects Phase 91 green after every step, at 27 rows from step 2. Absent, every step reads as before and `E268`'s step 0 carries the other order. No Phase 80 row, mutant, red set or sweep class moved: Shard 1's twenty classes (`docs/banks/attack-position.md:69-88`) read as before, class 9's RM1 to RM5, R3, R4, MR1 to MR3 and MS0 among them, and in the `E268`-first order row K adds a witness that the room leaves `emit-core` only through its `Alloc` hook. Every edit is in place on its own line, so no line this file is cited at moved.
