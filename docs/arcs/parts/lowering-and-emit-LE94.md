---
row: lowering-and-emit/LE94
arc: lowering-and-emit
title: the one-byte-cell primitive, pack-u8, with every one-byte slice site rewritten onto it so no slice remains
kind: form
origin: new
req: 4
status: audited
updated: 2026-11-22
---

# lowering-and-emit/LE94: the one-byte-cell primitive

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `f3030610`, 2026-11-22, by `git grep` over `lib` and `prog`, by reading,
and by nineteen kernel probes (`records/probes/session-5ac3cc62-le94.tar.xz`, sources and
`results.log`, each a `bin/chirality check` contained by the CLI at 1024 MB, peaks 7 to 20
MB, `bin/chirality-bin` sha256 `91c41919609a6e01`). This run did not use `pack.py --start`:
that write moves the arc's state cell and the orchestrating session holds the arc file. The
six sections were written by hand; the roster change is residue R1.

## 1. The obligation

- **The row** (`docs/arcs/lowering-and-emit-arc.md:746`): a one-byte-cell extern in the
  prelude beside `pack-u16`, its library block on `nb-pack16`'s pattern and its table row;
  every one-byte slice site rewritten onto it so no slice remains; the empty sites to
  `(str->bytes "")`, `b2` to `pack-u16`; the helper names folded; Phase 116's census
  re-taken.
- **Authority:** `records/author-calls.md:813`, ruled (a) 2026-11-22: Shape D of
  `docs/arcs/parts/lowering-and-emit-LE77.md` §4, 73 sites with the three census strays.
- **What must become true.** `git grep '(bslice (pack-u'` over `lib` and `prog` returns no
  code line; the two `e200-quad` slices, `gsh-nib`'s slice and its three twins' are gone; each
  one-byte cell the tree builds is built by one primitive whose argument the kernel proves a
  byte, so no value is narrowed into the cell unless the site writes the narrowing, and a
  site writes one only where the operation is the low byte or the value a `bget` read (§5
  decisions 3 and 11; three values upstream of the sites prove under `E411`'s arithmetic rules,
  which this row's build waits on, §5c); the compiler that results reproduces itself.
- **Serves:** requirement 4 (`docs/arcs/lowering-and-emit-arc.md:204`), as the roster cell
  reads. Each removed slice is a bounds claim, `0 <= 0 <= 1 <= len`, that no checker proves:
  `LE72`'s census demotes all 70 with `no tie` (`LE77.md:28-30`, `:195`). After this row no such
  claim stands, and the byte range at each site is a claim the kernel checks.

## 2. What the tree holds

### The banks

- [[banks/bounds]] names the idiom as a misconception: "Slicing a packed integer is how you
  get one byte", 66 of 70 sites (`docs/banks/bounds.md:187-189`).
- [[banks/attack-position]] Shard 1, the byte builder, swept for `E84`
  (`docs/banks/attack-position.md:60-89`). Its row "a value truncated or sign-extended into
  a byte", CWE-197, 194, 195, 191, is held in `E84` by "the value proven in 0 to 255"
  (`:73`). §5b copies the rows this primitive reaches.
- [[banks/memory]] Shard 6, byte cells `[len][payload]` (`docs/banks/memory.md:173-180`).
- No bank names the primitive. The bank line LE77 R6 owed is `bounds.md:187-189`, which
  goes stale at the build (residue R6).

### The externs, the block, the table, the link

| piece | where | what it is |
|---|---|---|
| the byte externs | `lib/prelude/prelude.chiral:96-104` | `blen`, `bget`, `bslice`, `bcat`, `brepeat`, `pack-u32`, `unpack-u32`, `pack-u16`, `unpack-u16`; every seat a bare `I64` |
| the block to copy | `lib/lowering/tal/bytes.chiral:211-221` | `nb-pack16`: `ti-const 1 2`, `ti-bnew 2 1`, two `ti-bput` of `x mod 256` and `(x div 256) mod 256`, `ti-ret 2`. The value is reduced inside, so `pack-u16` and `pack-u32` narrow silently above their width |
| the table rows | `lib/lowering/tal/erase.chiral:183-184` | `"pack-u32"` to `"nb-pack32"`, `"pack-u16"` to `"nb-pack16"`; the same list is `prim2lib-table` |
| the link | `lib/lowering/tal/bytes.chiral:804-816`; `lib/lowering/compile-emit.chiral:430-435`, `:456-459`, `:466-468` | `native-lib` is linked whole into every image, ahead of `link-lib` and the object. `E259`'s `buf-lib` is appended after the object only when the object calls one of its routines, because "a routine appended to it would move every program's code" (`:431-432`). `pure-lib-offender` reads `native-lib` and `buf-lib` against `prim2lib-table` (`:468`) |
| the refinement below | `lib/lowering/compile-front.chiral:79` | a `t-refine` lowers to its base: a refined extern seat is a `tt-i64` below |
| no other table | `git grep '"pack-u16"\|nb-pack16'` | the prelude, the erase row, the block, `native-lib` and `tools/bounds-census/census.py:145` are every mention; the kernel, the loader and the evaluators hold no list of the byte externs |

### The name

The tree already calls the missing thing `pack-u8` four times: `lib/lowering/compile-emit.chiral:31`
("No pack-u8 exists in the pure bytes fragment"), `:69`, `docs/examples/E150-argv.md:279`,
`docs/arcs/parts/display-calculus-R3.md:56` ("no `pack-u8` ... holds"). No code defines it
(`git grep pack-u8` over `lib` and `prog`: comments only). A bare `byte` is taken:
`lib/protocol/inet.chiral:33` defines `(def byte (-> I64 Bytes) ...)`, and E84's SPEC uses
`Byte` for the type `(refine I64 (>= 0) (< 256))`
(`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md:77`).

### The byte type the tree has settled

- `E84`'s SPEC, `audited`, narrows the two other byte seats to `(refine I64 (>= 0) (< 256))`:
  `bbuf-put`'s value and `bld-put`'s (`E84 SPEC:32`, `:287`, `:412`), and `bget`'s result
  (`:285`). Where a site's value is unproven it writes the mask: `w3_bbuf_rmw.prog:18`
  becomes `(bbuf-put s n b i (band x 255))` (`:300`); emit's displacement bytes are
  `(band (shr d 8) 255)` (`:655`).
- A mask inside the routine is a registered defect: PRB-142, `bbuf-put` "stores an `I64`
  into a byte slot by masking it, so a value outside 0 to 255 is truncated with no refusal",
  claim "A value is stored at its type or refused" (`records/lenses/problems.md:1989-1996`),
  CWE-197 under FD-159 (`records/findings.md:5247`). [[bug-classes]] names refinement types
  as how out-of-range values get said (`docs/definitions/bug-classes.md:84`).
- What the kernel proves at a refined seat today, probed: a literal in range (p1), refused
  at 256 (p10); `band` with a literal, `bor`, `bxor` and `shr` over such operands under
  `E275` (p3, p8, p11; `lib/typing/refine.chiral:169-203`); a variable narrowed by nested
  direct comparisons, a lambda parameter or a constructor field (p5, q4;
  `lib/typing/kernel.chiral:1987-1999`); a parameter or constant declared at the byte type
  (p9, q3); a let bound to an extern whose result is the byte type (r1). Refused: a bare
  `I64` parameter (p2), a guard written with `and` (p4, since `narrow-branch` reads only a
  direct comparison), any `+` (p6; `E275` adds no rule, `refine.chiral:170-173`), a case
  term as the argument (q2), a let-bound `band` (q7), `bget` at HEAD (p7), and a value
  through a def declared to return `I64` (r3).
- Probed at the audit (`records/probes/session-5ac3cc62-le94-audit.tar.xz`): a list element
  at the byte type proves where every caller passes a literal list (f6; 300 refused, f6b); a
  parameter at a narrower refined seat proves at the byte seat (f9, g1); a let-bound value
  narrows under nested direct guards (g4); `(=i v CH-SEMI)` against a global narrows nothing
  (`oper-of` reads a literal or a variable only, `lib/typing/kernel.chiral:1931-1935`), so an
  arm that knows `c` is a constant writes the constant (f10). `halt` is an effectful port,
  `(-> (0 A (type 0)) (=> Str A))` (`lib/ports/process.port:14`): at a pure seat it is refused,
  `effectful application at a pure seat` (g2), and loads only in an `=>` def (g3), as
  `resolve-label` and `check-len` use it (`lib/lowering/mach/asm-reloc.chiral:84`, `:92`). A
  pure def refuses only through a value its own result type carries.

### The sites, counted

`git grep -n -o -E '\(bslice \(pack-u(32|16) ...\) [0-9]+ [0-9]+\)'` over `lib` and `prog`:
72 matches, two of them comment lines (`prog/scriba/file-io.chiral:31`,
`prog/shilpa/tools-fs.chiral:25`): **70 code sites**, as `LE77` counted at `d08a3e1b`. By
shape: 60 `(pack-u32 x) 0 1`, 6 `(pack-u16 x) 0 1`, 3 `(pack-u32 0) 0 0`, 1
`(pack-u32 v) 0 2`. With the three strays, 73; with `gsh-nib`'s three twins (the ⚑ at the
end, settling R2), **76**. By argument: 35 one-byte sites pass a
literal, 31 pass a parameter or a computed value. Untracked files at HEAD
(`prog/demo/passman-min`, `prog/gate-peel-index.chiral`) hold none.

The strays, read at HEAD:

- `prog/samples/e200-coverage-composite.prog:99`, `:106`: `(cover (bslice (e200-quad 0 0 0 0) 0 1))`
  and `(e200-quad 255 0 0 0)`, one coverage byte cut from a four-byte quad; census class C1,
  hand verdicts at `tools/bounds-census/verdicts.tsv:52-53`.
- `prog/gate-shamir.chiral:141`: `gsh-nib`, `(str-sub "0123456789abcdef" (band v 15) (+ (band v 15) 1))`,
  census C1 by the tool. It is not the pack idiom: no wider cell is packed and cut. It reads
  one character of a sixteen-character table at an index `E275` proves in `[0, 16)`. Its
  result is a one-character `Str`, and the slice is the read. Three twins hold the identical
  text, counted since R2 settled (rows 74 to 76): `prog/samples/e200-coverage-composite.prog:32`
  (`e200-nib`, census C2, `tools/bounds-census/census.tsv:305`, verdict "every caller passes a
  band at 15", `verdicts.tsv:51`), `prog/e189-widening-multiply.prog:48` (`e189-nib`, census C2,
  `census.tsv:118`, verdict `verdicts.tsv:34`), `prog/e266-tail-stack.prog:184` (`ts-hexd`,
  newer than the census). `lib/protocol/apc.chiral:132`
  (`hex-digit`) computes the same digit through `(byte->str (+ 48 v))`.

The 76, by lane, each with its def and the form §5 gives it (key below the table):

| # | lane | site | def | argument | form |
|---|---|---|---|---|---|
| 1 | lowering | `lib/lowering/compile-emit.chiral:35` | `byte1` | `b` (pack-u16) | fold: 11 callers, all literal, L |
| 2 | lowering | `lib/lowering/mach/asm-reloc.chiral:47` | `zeros` | 0 | kept, L |
| 3 | lowering | `lib/lowering/mach/asm-reloc.chiral:100` | `eb1` | `v` | fold: 30 calls on 12 lines (`:109-121`), 29 literal L, `(eb1 cc)` at `:121` D11 (§5c), was Q: `cc` is `fjc-cc`'s literal arms (`lib/lowering/x64/mach.chiral:1265-1271`) through `e-jcc`'s `I64` field, in the pure `apply-enc` (`:105`) |
| 4 | lowering | `lib/lowering/tal/bytes.chiral:612` | `bput-u8` | `val` | kept, D11 (§5c), was Q: its header says "val & 0xFF" (`:602`), but every caller passes a value meant to be a byte: literals (`term.chiral:108`, `poll.chiral:53`, `command-loop.chiral:170`) and `grid.chiral:76-108`'s colour fields, flags and width, read by `bget-u8` or built under `and` guards (`grid.chiral:67`, `:210-211`) |
| 5 | lowering | `lib/lowering/tal/eval.chiral:68` | `onezero` | 0 (pack-u16) | fold: `ev-zeros` `:69`, L |
| 6 | lowering | `lib/lowering/tal/eval.chiral:70` | `byte-of` | `v` (pack-u16) | fold: `bput-bytes` `:72`, E: the evaluator models `ti-bput`, which stores the register's low eight bits (header `:67`; `x-store-byte`, `lib/lowering/x64/mach.chiral:668`); its callers pass `le-write`'s `(band v 255)` (`:119`) and a TAL register's value (`:206`) |
| 7 | lowering | `lib/lowering/x64/mach.chiral:27` | `b1` | `v` | kept, D11 (§5c), was Q: 350 callers unchanged (333 literal, 17 computed; ⚑ 2026-11-22, the revisit: 429 at `a170c33b`, 412 literal, counting `lib/lowering/compile-emit.chiral`'s 54 and `E392`'s new literal calls), every one a value meant to be a byte: register and mod/rm fields, condition codes, shift counts, two `rel8` lengths (`:142`, `:146`, `:162`, `:278`, `:280`, `:346`, `:350`, `:851`, `:923`, `:1281`, `:1576-1596`). No caller passes a negative displacement, which goes through `b4` and `pack-u32` (`asm-reloc.chiral:109-121`), and the line carries no header |
| 8 | lowering | `lib/lowering/x64/mach.chiral:29` | `b2` | `v`, `0 2` | kept, `(pack-u16 v)`: same two bytes, `nb-pack16` computes them as `nb-pack32` does |
| 9 | lowering | `lib/lowering/x64/mach.chiral:807` | `one-zero` | 0 | fold: `:815`, L |
| 10 | surface | `lib/surface/sexp.chiral:48` | `u8` | `c` | fold: 7 callers; `:294`, `:304`, `:306`, `:311` R: `CH-RPAREN`, `CH-SEMI` and `CH-LPAREN` (`:50-53`, today `(code "(")` and its kin, a `bget` through a def returning `I64`) declared at the byte type as the literals 41, 59 and 40, and in `:304`, `:306`, `:311` the arm's `(=i c CH-...)` test makes `c` that constant, so the constant is written (f10); `:200`, `:312` W, `c` a `bget` read; `:206` W, `esc-char` of a read (`:180-186`) |
| 11 | module | `lib/module/resolve.chiral:59` | `res-nul-byte` | 0 | fold: `:206`, L; the comment `:54-58` goes |
| 12 | crypto | `lib/crypto/chacha.chiral:53` | `cc-empty` | `0 0` | kept, `(str->bytes "")` |
| 13 | crypto | `lib/crypto/chacha.chiral:160` | `cc-b1` | `b` | fold: `:174`, W: the `bxor` of two `cc-at` reads (`:35-39`) (`E84` step 7 deletes both) |
| 14 | crypto | `lib/crypto/poly1305.chiral:34` | `pl-b1` | `b` | fold: `:42`, `:147`, L |
| 15 | crypto | `lib/crypto/poly1305.chiral:36` | `pl-empty` | `0 0` | kept, `(str->bytes "")` |
| 16 | crypto | `lib/crypto/prim.chiral:36` | `pm-b1` | `b` | fold: `lib/crypto/shamir.chiral:70`, `:176`, `lib/crypto/shamir-refresh.chiral:119`, D11 (§5c), was Q: GF(2^8) values, a byte while `gf-mul`'s reduction keeps a product of bytes a byte (`prim.chiral:49-59`), in pure defs returning `Bytes` |
| 17 | crypto | `lib/crypto/prim.chiral:39` | `pm-empty` | `0 0` | kept, `(str->bytes "")` |
| 18 | evidence | `lib/evidence/pin-text.chiral:97` | `pt-byte` | `v` | fold: `:154`, `:240`, `:382` D11 (§5c rows 8 and 9: the byte from `pt-pair`'s typed answer, which proves under `E411`, L1), was Q: `pt-pair`'s `(+ (* h 16) l)`, or its `-1` sentinel, which the validation pass run first excludes (`pt-nonhex` at `:164`, `pt-strided-ok` at `:246`, `pt-esc-ok` at `:484`), in pure defs returning `Bytes`; `:382` was V, its `or` guard respelled nested with `(<i v 256)` added, and drops with the typed answer, `pt-run-go`'s `(<i v 0)` arm becoming the answer's bad-digit arm (`:378-384`) |
| 19 | protocol | `lib/protocol/apc.chiral:66` | `byte->str` | `n` (pack-u16) | kept, R; callers `:67-68` literal; `hex-digit` `:132` rewritten H, its arms `(byte->str (bor 48 (band v 15)))` and `(byte->str (bor 96 (band (+ v 7) 15)))` (f3) |
| 20 | protocol | `lib/protocol/inet.chiral:34` | `byte` | `n` (pack-u16) | kept, D11 (§5c), was Q: its header says "low 8 bits of n" (`:33`), but every argument is meant to be a byte: the port's two bytes after `lib/protocol/http.chiral:120`'s range test, the four octets `parse-quad` bounds at `:64` and `:82`, the literal 0 |
| 21 | protocol | `lib/protocol/json.chiral:25` | `byte->str` | `c` | fold: its one caller `:61`, `(str-cat (byte->str c-bslash) "r")`, becomes the literal `"\\r"` |
| 22 | protocol | `lib/protocol/json.chiral:26` | `u8` | `c` | fold: 12 calls; the 10 in `utf8` (`:163-173`) P; `:226` W, `esc-char` of a read; `:239` W, a read |
| 23 | protocol | `lib/protocol/render.chiral:272` | `ansi-esc` | 27 | kept, L |
| 24 | protocol | `lib/protocol/term.chiral:141` | `nul-byte` | 0 | fold: term `:199`, `:209`, `:292`; `lib/capability/session.chiral:33`, `:43`, L |
| 25 | protocol | `lib/protocol/vt-parser.chiral:87` | `apc-cp->str` | `c` (pack-u16) | fold: `:89`, V: the APC buffer collects every code point but 27 from `decode-utf8` (`:199-202`), so a code point above 255 inside an APC string is cut to its low byte today, against the header's "all graphic ASCII" (`:86`). The guard's out-of-range arm makes `apc-payload->str` answer `none`, and its caller `:116` takes the malformed-frame route, `act-ignore` (`:119`) |
| 26 | protocol | `lib/protocol/wire.chiral:10` | `zb` | 0 | fold: `:26`, L |
| 27 | runtime | `lib/runtime/proc.chiral:175` | `nul-byte` | 0 | fold: proc `:183`; `lib/evidence/gate-judge.chiral:90`, `:419`; `lib/evidence/test-floor.chiral:313`, `:566`; `prog/samples/t1_child_ctty.prog:18`; `prog/samples/t1_child_wiring.prog:22`, L |
| 28 | tools | `prog/paren-audit.prog:38` | `nul-byte` | 0 | fold: `:213`, L |
| 29 | tools | `prog/prose-lint.prog:47` | `nul-byte` | 0 | fold: `:233`, L |
| 30 | tools | `prog/shape-census.prog:60` | `nul-byte` | 0 | fold: `:596`, L |
| 31 | tools | `prog/wield.prog:17` | `nul-byte` | 0 | fold: `:37`, L |
| 32 | element roots | `prog/e263-n-ary-return.prog:36` | `na-write` | 0 | L |
| 33 | element roots | `prog/e266-tail-stack.prog:36` | (inline) | 0 | L |
| 34 | gates | `prog/gate-shamir-refresh.chiral:135` | `gsr-b1` | `v` | fold: `:163` V: `gsr-ibytes`' existing `(band v 255)` is over an entry parsed from the pinned table (`gsr-entry`, `:145-150`), meant to be a byte and tested by `gsr-all-byte` (`:165-166`) before its one call (`:189-192`); nested guards on `v`, the out-of-range arm answering `(str->bytes "")`, a cell shorter than the list; `:176` the pack pushed into the case's two arms, 0 L and the `bget` W |
| 35 | gates | `prog/gate-shamir.chiral:207` | `gsh-b1` | `v` | fold: `:214` E: the table's entry is defined as "the low byte of p(i/256, i%256)" (`:209`), `p` the fixture's unclipped product (`:156`), whose range F2 counts on its own (`:381`, `:570`); under mutant M3 the products leave a byte and the low bytes keep L1, L2, L4, L5 and S1 measured, as its pinned red set reads (`:625`); `:252` V as row 34's `:163`, `gsh-all-byte` (`:254-255`) read by T2 (`:344-345`) |
| 36 | gates | `prog/gate-shamir.chiral:141` | `gsh-nib` | stray | H |
| 37 | scriba | `prog/scriba/chiral-mode.chiral:439` | `cm-spaces` | 32 | L |
| 38 | scriba | `prog/scriba/command-loop.chiral:220` | `bel-byte` | 7 | kept, L |
| 39 | scriba | `prog/scriba/command-loop.chiral:1712` | `self-insert-recurse` | `code` | R: the parameter at the byte type; caller `:2712` G, `:2714` literal 10 |
| 40 | scriba | `prog/scriba/command-loop.chiral:1803` | `vim-line-read` | `code` | G |
| 41 | scriba | `prog/scriba/command-loop.chiral:3030` | `kh-type-key` | `code` | G |
| 42 | scriba | `prog/scriba/command-loop.chiral:3162` | `qr-read` | `code` | G |
| 43 | scriba | `prog/scriba/command-loop.chiral:3220` | `isearch-loop` | `code` | G |
| 44 | scriba | `prog/scriba/file-io.chiral:34` | `path-bytes` | 0 | kept, L; the comment `:31-33` goes |
| 45 | scriba | `prog/scriba/keymap.chiral:217` | `km-code->char` | `code` | G |
| 46 | scriba | `prog/scriba/keymap.chiral:224` | `km-ctrl->char` | `(+ code 96)` | G and B: `(bor 96 code)` under code in `[1, 26]` |
| 47 | scriba | `prog/scriba/keymap.chiral:280` | `km-cr` | 13 | kept, L |
| 48 | scriba | `prog/scriba/manas-mode.chiral:882` | `one-byte` | `n` | kept, R; six literal callers `:883-884` |
| 49 | scriba | `prog/scriba/minipuffer.chiral:96` | `minipuffer-insert` | `code` | G |
| 50 | scriba | `prog/scriba/minipuffer.chiral:169` | `mp-esc` | 27 | kept, L |
| 51 | scriba | `prog/scriba/str-edit.chiral:979` | `flat-toggle-case` | `c2` | G and B: each letter arm `(pack-u8 (bxor c 32))`, the third arm answers `s`, the string the code rebuilt unchanged |
| 52 | scriba | `prog/scriba/str-edit.chiral:1108` | `flat-replace-char` | `code` | V: a key code above 255 (a character past Latin-1 typed after `r`) is cut to its low byte today; the guard's out-of-range arm answers `s` unchanged, as the end-of-buffer arm does (f7) |
| 53 | scriba | `prog/scriba/vim-mode.chiral:100` | `key-motion-char` | `code` | G |
| 54 | shilpa | `prog/shilpa/tools-fs.chiral:27` | `fs-path-bytes` | 0 | kept, L; comments `:15-17`, `:24-25` go |
| 55 | shilpa | `prog/shilpa/turn.chiral:67` | `ag-nul` | 0 | fold: `:74`, L; comment `:25` goes |
| 56 | samples | `prog/samples/e103_pty_roundtrip.prog:16` | `test-byte` | 65 | kept, L |
| 57 | samples | `prog/samples/e106_drain_control.prog:21` | `devnull` | 0 | kept, L |
| 58 | samples | `prog/samples/e123_porttype_carrier.prog:32` | `devnull` | 0 | kept, L |
| 59 | samples | `prog/samples/e124_adopt_roundtrip.prog:27` | `devnull` | 0 | kept, L |
| 60 | samples | `prog/samples/e124_reject_double_close.prog:13` | `devnull` | 0 | kept, L |
| 61 | samples | `prog/samples/e124_reject_drop.prog:14` | `devnull` | 0 | kept, L |
| 62 | samples | `prog/samples/e124_reject_use_after_move.prog:14` | `devnull` | 0 | kept, L |
| 63 | samples | `prog/samples/prapanca-flow-conform.prog:44` | `mr-path-bytes` | 0 | kept, L |
| 64 | samples | `prog/samples/prapanca-run-conform.prog:41` | `mr-path-bytes` | 0 | kept, L |
| 65 | samples | `prog/samples/slices4_open_create.prog:8` | `oc-nul-byte` | 0 | deleted: no caller |
| 66 | samples | `prog/samples/slices4_open_create.prog:10` | `oc-create-new` | 0 | L |
| 67 | samples | `prog/samples/slices4_open_create.prog:12` | `oc-truncate-existing` | 0 | L |
| 68 | samples | `prog/samples/t1_child_ctty.prog:16` | `marker-ok` | 90 | kept, L |
| 69 | samples | `prog/samples/t1_child_ctty.prog:17` | `marker-no` | 88 | kept, L |
| 70 | samples | `prog/scriba/samples/t5_utf8.prog:10` | `mkbyte` | `n` | fold: `:11`, R: `mkbytes` takes `(List (refine I64 (>= 0) (< 256)))`, its 11 callers pass literal lists (f6; 300 refused, f6b) |
| 71 | samples | `prog/scriba/samples/t5_vt_parser.prog:18` | `mkbyte` | `n` | fold: `:19`, R as row 70, 2 callers |
| 72 | samples | `prog/samples/e200-coverage-composite.prog:99` | `compile-main` | stray | `(cover (pack-u8 0))`, L |
| 73 | samples | `prog/samples/e200-coverage-composite.prog:106` | `compile-main` | stray | `(cover (pack-u8 255))`, L |
| 74 | samples | `prog/samples/e200-coverage-composite.prog:32` | `e200-nib` | twin | H |
| 75 | element roots | `prog/e189-widening-multiply.prog:48` | `e189-nib` | twin | H |
| 76 | element roots | `prog/e266-tail-stack.prog:184` | `ts-hexd` | twin | H |

Key. **L** a literal argument. **R** a parameter, constant or list element declared at the
byte type, its callers proving. **G** a guard written with `and` respelled as nested direct
comparisons, the false arm repeated (q4). **B** a bitwise form `E275` reads. **H** the
hex-digit form of §5 decision 7. **P** `utf8`'s bitwise form over a code-point seat (§5
decision 3). **V** a guard added, nested direct comparisons whose out-of-range arm refuses
through a value the def's result already carries. **E** a written `(band x 255)` where the
operation is the low byte of a wider integer. **W** a written `(band x 255)` over a `bget`
read, the identity on every value the zero-extending load returns. **Q** a value meant to be
a byte that the kernel cannot prove today, in a pure def with no refusal value: the form is
§5 decision 11's open question. **D11** a Q site as decision 11 resolved it, site by site in
§5c. **fold** the helper's def deleted, its callers calling
`pack-u8`.

By lane: lowering 9, surface 1, module 1, crypto 6, evidence 1, protocol 8, runtime 1,
tools 4, element roots 4, gates 3, scriba 17, shilpa 2, samples 19.

### The compiler closure

`chirality_blob_file lib:prog prog/compiler.prog` (`bin/chirality-resolve.sh`) resolves 76
modules at HEAD. Of the 76 sites, 8 sit inside: rows 1, 2, 3, 4, 7, 8, 9 and 10
(`compile-emit`, `asm-reloc` twice, `tal/bytes`, `x64/mach` three times, `surface/sexp`),
the census's `compiler` reach agreeing. The prelude, `erase.chiral` and `compile-emit.chiral`
carry the primitive itself. So the promotion is `C1 != C2`, then `C2 == C3`.

### The census

`records/bounds-census.md:20`: `census counts: C1 80 C2 327 C3 26`, 433 sites, over `lib`
`09ec89e4`, `prog` `ccdd4152`. 69 of those rows are direct pack slices, all C1 (reach:
compiler 8, gate 2, program 32, sample 20, unreached 7); the two `e200-quad` rows and
`gsh-nib` are C1; `e200-nib` and `e189-nib` are C2 on hand verdicts (`census.tsv:305`, `:118`).
`prog/e266-tail-stack.prog:36` and `:184` are newer than that tree. The `brepeat` row
at `lib/lowering/tal/bytes.chiral:581` is C2 and stays: it fills `4(q + 1)` zero bytes.

### Prior art

- **A one-element sequence made directly**: F\*, `FSTARSEQ:34 "val create: #a:Type -> nat -> a -> Tot (seq a)"`,
  with `cons` building the one-element case as `create 1 x` (`FSTARSEQ:58`), under FD-26
  (`records/findings.md:367`), as `LE77` §2 pinned. No surveyed source cuts a wider packing
  to get one element.
- **A narrowing at a byte seat is CWE-197**, FD-159 §4-5 (`records/findings.md:5247-5259`).
- **Not found**: `records/findings.md` for `pack-u8`, `one-byte`, `Bytes.make`, `Char.chr`,
  `uint8` matches nothing on this subject. How published languages type a single byte
  handed to a byte-cell constructor (OCaml's `Bytes.make` over `char`, Rust's `u8`, Go's
  `byte`) is unpinned: owed research, residue R5.

## 3. The delta

Nothing of the primitive exists: no extern, no block, no table row. Every one of the 76
sites is live. The delta is:

| step | what is missing |
|---|---|
| D1 | `(extern pack-u8 (-> (refine I64 (>= 0) (< 256)) Bytes))` in the prelude |
| D2 | `nb-pack8`, its block, linked only into an image that calls it |
| D3 | the `prim2lib-table` row `"pack-u8"` to `"nb-pack8"` |
| D4 | the 76 rewrites, the 27 helper defs deleted and their 99 calls rewritten (`eb1`'s 30 on 12 lines, `json`'s `u8` 12), 3 callers of kept helpers rewritten, and the comments that explain the workaround (§6) |
| D5 | the census re-taken and Phase 116's line moved; the four hand verdicts the rewritten rows used deleted (`verdicts.tsv:34`, `:51`, `:52-53`) |
| D6 | a gate for the primitive itself: admit rows, refusal rows, a mutant on the seat and one on the block |

It is not empty, and it is not the row's text alone: the row did not say what the argument
must be, and that decision (§5 decision 2) sets the form of the 34 of the 76 sites whose
argument is not a literal.

## 4. The shapes

Three decisions the tree does not settle by itself: what the argument's range is, where the
routine is linked, and what each helper becomes.

### The argument's range

**Shape R: a refined seat.** `(refine I64 (>= 0) (< 256))`, the type `E84` gives its byte
seats. The kernel proves every call at load; the block reduces nothing and checks nothing.
- *Costs:* a site the kernel cannot prove is rewritten into a form it can: a respelled
  guard, a bitwise form, a parameter declared at the byte type, a guard refusing through the
  def's own result, or a written `band`. 37 of the 72 one-byte sites (the 66, the two `e200`
  strays, `gsh-nib` and its three twins) pass a literal and prove as written; the rest are
  the forms in §2's table: 9 masks at the seat (2 E, 7 W), and 9 sites (Q) whose forms §5c
  gives (decision 11), three values upstream of them proved under `E411`'s arithmetic rules.
- *Forbids:* `(pack-u8 256)` and `(pack-u8 x)` over an unproven `x` load nowhere; a value
  cannot be narrowed into the cell unless the site writes the narrowing.

**Shape M: a bare seat, the block masks.** The block does `ti-bput 2 3 0` over whatever
the register holds, as `nb-pack16` does.
- *Costs:* nothing at any site; every rewrite is textual.
- *Forbids:* nothing. It is PRB-142's defect, CWE-197, in a new primitive: a value outside
  0 to 255 stored as its low byte with no refusal.

**Shape T: a bare seat, the block traps.** The block compares the value against `[0, 256)`
and leaves through `E176`'s fail routine, as `records/author-calls.md:762` patterns a check
the compiler cannot prove.
- *Costs:* a compare and branch per call, a fail path in the block, and a shed route owed
  for proven sites (an `nb-pack8-in` entry and a settle rewrite on `E369`'s model,
  `LE77.md:210-224`), which is the checker machinery `:813` declined for the slices.
  `(pack-u8 256)` loads and traps when run.
- *Forbids:* a silent narrowing, at run time.

### The link

**Shape N: append `nb-pack8` to `native-lib`.** One line. Every image in the tree moves:
`native-lib` precedes `link-lib` and the object (`compile-emit.chiral:466`).
**Shape U: link it on use, `E259`'s mechanism.** `with-buf-lib` (`:456-459`) generalised to
any list linked on use; `nb-pack8` in a list of its own; `pure-lib-offender` reads it
(`:468`). About ten lines; an image that never calls `pack-u8` keeps its bytes.
**Shape I: lower it inline** in `lib/lowering/upper/lower.chiral`, as `E259` lowers a
buffer read to one slot instruction. No call, three instructions per site; a new arm in the
upper lowering for a pure prim that the `prim2lib-table` route already serves.

### The helpers

**Shape F: fold.** A helper whose body is the idiom and nothing else is deleted and its
callers call `pack-u8`. **Shape K: keep, body rewritten.** The name survives with
`(pack-u8 ...)` inside. Decided per helper by what the name says (§5 decision 5).

## 5. The call

**Shape R, Shape U, and per helper F or K by its name.** `pack-u8` is
`(extern pack-u8 (-> (refine I64 (>= 0) (< 256)) Bytes))`, after `unpack-u16` at
`prelude.chiral:104`.

| # | Decision | Disposition | Basis |
|---|---|---|---|
| 1 | The name | RESOLVED: `pack-u8` | design-principles' regularity test, "can a reader generalize it from one example" (`docs/definitions/design-principles.md:115-116`): `pack-u32` 4 bytes, `pack-u16` 2, `pack-u8` 1. The tree's own word for the missing thing four times (§2). A bare `byte` is a program-level def at `inet.chiral:33` and the type's name in `E84`; short bare words are kept for important primitives (`records/author-calls.md:786`) |
| 2 | The argument's range | RESOLVED: Shape R | `E84`'s audited SPEC types every byte seat the same way and writes the mask at an unproven site (`E84 SPEC:32`, `:287`, `:300`); a mask inside is PRB-142's defect (`problems.md:1989-1996`); [[bug-classes]] says out-of-range values through refinement types (`bug-classes.md:84`). Shape T answers "cannot be proved" where `:762` applies, a check the compiler cannot decide; here every in-tree site is made to prove, or to refuse through its own result, at the rewrite, decision 11's nine by §5c's forms, three upstream values under `E411`. The adjacent open call, `:796`, is about `str-sub`, `bslice` and `bget` calls the checker cannot prove in range; it governs no value seat |
| 3 | A site the kernel cannot prove | RESOLVED: a written `(band x 255)` only where the operation is the low byte of a wider integer (E) or the value is a `bget` read (W); every other site proves (R, G, B, H, P) or carries a guard whose out-of-range arm refuses through a value the def's result already carries (V); the nine left (Q) are decision 11, §5c | PRB-142's claim, "A value is stored at its type or refused" (`problems.md:1989-1996`): a mask over a value meant to be a byte is the truncation that claim registers, and it hides whatever bug the slice hid. **E**, 2 sites: `eval`'s `bput-bytes` models `ti-bput`, whose store keeps the register's low eight bits (`x-store-byte`, `mach.chiral:668`); `gsh-tab-go`'s table entry is by its definition the low byte of the fixture's unclipped product, whose range F2 counts (§2 row 35). **W**, 7 sites (`sexp` `:200`, `:206`, `:312`; `json` `:226`, `:239`; `gsr-b1`'s `bget` arm; `cc-b1`): `bget` lowers to a zero-extending load (`x-movzx-byte`, `mach.chiral:660`; `E84 SPEC:72`), so the mask changes no value the read returns and hides nothing; it is `E84`'s own form for a read at a byte seat before its step 1 (`E84 SPEC:216`) and drops when step 1 narrows `bget` (`:285`). **R, G, B, H** are the probes of §2: G respells a guard that exists (rows 40-46, 49, 51, 53, and `command-loop:2712`); B is exact where the literal's set bits clear the operand's range (`(bor 96 code)` for code in `[1, 26]`, `(bxor c 32)` for an ASCII letter, f11); R where every caller proves (rows 19, 39, 48, 70, 71; `sexp`'s three constants as literals, f10). **P**, 10 sites: `utf8` takes `(refine I64 (>= 0) (< 1114112))` and builds each byte as UTF-8 defines it, `(bor 192 (shr cp 6))`, `(bor 128 (band cp 63))` and their kin, which `E275` proves under the existing case guards (g1) and which equal today's `/` and `%` arithmetic at every one of the 1,114,112 code points, checked; its two computed callers (`json.chiral:202`, `:216`) guard `cp` with `(s-err "bad unicode escape")`, which their def already returns (`:197`). Today `hex4` of a non-hex digit is negative (`:178-182`), so `\uZZZZ` reaches `utf8` below 0 and the slice writes a garbage byte. **V**, 4 sites: `apc-cp->str` and `flat-replace-char`, where input above 255 reaches the site today (§2 rows 25, 52), and `gsr-ibytes` and `gsh-ibytes`, entries of a pinned table that their existing `(band v 255)` cut where a separate test reads the list (§2 rows 34, 35). `pt-byte`'s `:382` was V and takes §5c's typed answer. No V arm can be `halt`, an effectful port refused at a pure seat (§2, g2) |
| 4 | The link | RESOLVED: Shape U | `compile-emit.chiral:430-435` settles it for a routine added after `native-lib` froze: "a routine appended to it would move every program's code". Shape I adds an upper lowering arm for a prim the table route serves (`erase.chiral:183-184`, `E200`'s `bover` at `:188`) |
| 5 | Each helper | RESOLVED: fold a name that restates the byte's value or is an alias of the primitive (27 defs, 20 names: `byte1`, `eb1`, `onezero`, `byte-of`, `one-zero`, `u8` twice, `res-nul-byte`, `cc-b1`, `pl-b1`, `pm-b1`, `pt-byte`, `json`'s `byte->str`, `apc-cp->str`, `nul-byte` six times, `zb`, `gsr-b1`, `gsh-b1`, `mkbyte` twice, `ag-nul`, `oc-nul-byte`); keep a name that states a role or a different operation (`b1` and `b2`, the encoder's width family beside `b4` and `b8`; `zeros`; the three empties, `cc-empty` the documented refusal; `apc`'s `byte->str` and `one-byte`, a byte to a `Str`; `inet`'s `byte` and `bput-u8`, the low byte; `ansi-esc`, `bel-byte`, `km-cr`, `mp-esc`, `marker-ok`, `marker-no`, `test-byte`, `devnull` six times, the four path helpers, `gsh-nib`) | `:813`'s own reason, "about 30 names for one operation is a missing primitive". `nul-byte`'s six copies are the flat label space's collision, worked around in four comments (`prog/scriba/file-io.chiral:31-33`, `prog/shilpa/tools-fs.chiral:15-17`, `prog/shilpa/turn.chiral:25`, `lib/module/resolve.chiral:54-58`); folding removes the collision for this name. `b1` keeps 350 callers unchanged, where folding would put its 17 computed values at `pack-u8`'s seat one by one; its body's form is decision 11 |
| 6 | The empties and `b2` | RESOLVED as the row reads | `(str->bytes "")` is a zero-length cell; `pack-u16 v`'s two bytes are `nb-pack32`'s first two, the same `mod` and `div` chain (`bytes.chiral:189-221`) |
| 7 | `gsh-nib` | RESOLVED: the digit code computed and packed, the table read removed | it is a table read, not the pack idiom (§2), and `:813` names it. A `bget` of the table would keep an access the lower checker cannot prove (the literal's length reaches no lower fact, `LE77.md:195`). The form, q1: `(bytes->str (case (<i (band v 15) 10) (true (pack-u8 (bor 48 (band v 15)))) (false (pack-u8 (bor 96 (band (+ v 7) 15))))))`, both arms B and proved (f2). For `d = v & 15` in `[10, 15]`, `(v + 7) & 15` is `d - 9` in `[1, 6]` and `96 | (d - 9)` is `a` to `f`; the form equals the table read at every `v` in `[-70000, 70000)`, checked. `apc`'s `hex-digit` takes the same arms through its kept `byte->str` (f3) |
| 8 | `gsh-nib`'s three twins | RESOLVED: rewritten with decision 7's form, rows 74 to 76 | the ⚑ at the end settles R2 from `:813`'s own words, "every one-byte slice site rewritten onto it so no slice remains"; `e200-nib` and `e189-nib` are census C2 (`census.tsv:305`, `:118`), `ts-hexd` is newer than the census |
| 9 | `census.py`'s const rule | RESOLVED: no `pack-u8` rule | no `(bslice (pack-u8 ...))` site exists to class; `:144-145` stay for the `brepeat` row |
| 10 | The order against `E84` | RESOLVED: no blocking edge; serialized at promotion | `E84` waits on `E286` (`E84 SPEC:1041`; `docs/elements/ledger.md:539`, `design`). It rewrites four files this row edits (`json`, `sexp`, `chacha`, `asm-reloc`; steps 5 to 8) and narrows `bget` (step 1). Whichever builds second re-counts at its HEAD: built after `E84`, this row writes fewer W masks; built first, `E84`'s SPEC takes a revisit for the lines it quotes (residue R4) |
| 11 | A value meant to be a byte that the kernel cannot prove, in a pure def with no refusal value: the 9 Q sites, `b1`, `bput-u8`, `inet`'s `byte`, `(eb1 cc)`, `pm-b1`'s three callers, `pt-byte`'s `:154` and `:240` | RESOLVED 2026-11-22, by principle (the settlement at the end of this file): each site made provable where its invariant reaches the checker; seven prove at the `pack-u8` seat with today's kernel, the two `pin-text` sites through `pt-pair`'s typed answer; three values upstream (L1 the hex pair byte, L2 and L3 two Shamir counters) prove under `checker-core/CK71`'s arithmetic transfer rules, minted `E411` (`docs/arcs/parts/checker-core-CK71.md` §7: `l1` and its L2 and L3 copies refused at HEAD, OK under the patched kernel). **Order:** `E411` builds before this row; until it does, L1 to L3 are refused at load and this row cannot land. `lowering-and-emit/LE96` closed with no consumer. Per site in §5c | each Q site was a byte by an invariant the kernel could not follow. Carried to it, in the settlement's order: helper parameters, fields and returns at the byte type with every caller counted (`b1` 429, `bput-u8` 17, `byte` 11, `eb1` 30); validation results in types (`Quad`'s octets, the port, `Share`'s `px`, the hex digits); GF(2^8) closure in FIPS-197's xtime form, which `E275`'s `band` and `bxor` rules prove; `and` tests respelled nested. What stays is what today's kernel cannot state: a shift into the high nibble (no `shl` rule) and a counter stepped by one (no `+` or `-`, GAP-23), the rules `E411` adds (`docs/elements/catalog.md`, the `E411` row; FD-255). Probes `records/probes/session-5ac3cc62-le94-rv.tar.xz`, `records/probes/session-5ac3cc62-ck71-audit.tar.xz` |

### 5a. What the lower checker proves of the result

`nb-pack8` under `E346` (`E346` SPEC audited, unbuilt): F1 gives `r1 : [1, 1]` and F3 the
tie `r1 ~ len(r2)` (`docs/arcs/parts/lowering-and-emit-LE64.md:423`, `:425`); the one
`ti-bput 2 3 0` at `r3 : [0, 0]` meets A2, a constant ceiling below a constant floor of a
register tied to the length (`LE64.md:458`), so the block's only access is proved inside
it. The result is a plain `tt-bytes`: `E346` refuses a `tt-len` result and keeps every
result fact closed (`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md:210-213`),
and Q15 puts no refined type on a block `LE56`'s J binds to an upper name (`LE64.md:388`).
The parameter is `tt-i64` for the same reason: the byte range is the upper kernel's proof
and the lower checker states nothing of it. Nothing below needs it: `x-bpt` stores the
register's low eight bits (`x-bpt` at `lib/lowering/x64/mach.chiral:742-746` through `x-store-byte` at `:668-670`), which are the value when it is in `[0, 256)`, and `E346`'s F12
gives any later `bget` of the cell `[0, 255]` whatever was stored. A caller's cell gets no
length fact, which no site needs, since no slice of it remains.

**What a caller outside the range meets**, probed at the audit
(`records/probes/session-5ac3cc62-le94-audit.tar.xz`, round 1): `load: cannot prove
refinement` at check, for `(pack-u8 256)` (p10), `(pack-u8 -1)` (s1), a bare `I64` (p2), a
let alias applied to 300 (s4), `(the (refine I64 (>= 0) (< 256)) 300)` and the same over a
bare parameter (s5, s6: `the` is checked, not trusted), and a def declared at the byte type
over a sum (s9). Handing `pack-u8` where an `(-> I64 Bytes)` is wanted is `type mismatch`
(s2, s3), so no higher-order route reaches the seat unproven; a second
`(extern pack-u8 (-> I64 Bytes))` is `extern redeclared` (s7, as for `bget`, s8), so a module
cannot retype the prim. Nothing is narrowed inside the primitive on any path the kernel
checks.

**Below the check the block trusts nothing it needs.** The refinement erases to `tt-i64`
(`compile-front.chiral:79`) and no lower checker re-proves it while `E346` is unbuilt
(ledger `design`). The block's memory safety does not rest on the value: its one access is a
constant index into a cell of constant length 1, checked by the instruction under
`records/author-calls.md:98`. Its fidelity does: `x-store-byte` keeps the register's low eight
bits, so a value outside `[0, 256)` that reached `nb-pack8` without the kernel would be stored
as its low byte. The only such route is a hand-written `TIFn` naming `nb-pack8` in a `ti-call`;
none exists, every surface call reaches the block through `prim2lib-table`, and the gate's
link row pins the block's callers (§6). A hand-written caller is a named limit until `E346`
types the block's parameter.

### 5b. Position sweep

`pack-u8` builds a cell: [[banks/attack-position]] Shard 1, the byte builder
(`docs/banks/attack-position.md:60-89`, swept for `E84`). The rows it reaches:

| class | CWE (`CVCWECSV`) | today at the 76 sites | how this row holds it |
|---|---|---|---|
| a value truncated or sign-extended into a byte | 197 (`:172`), 194, 195, 191 | every one-byte site keeps the low byte of any `I64` silently, the slice dropping the rest | type: the seat is the byte, refused at check on every route probed (§5a); a `band` at the seat stands only where the operation is the low byte (2, E) or over a `bget` read, where it changes no value (7, W); the 9 decision 11 sites prove by §5c's forms, three upstream values (a hex pair, two Shamir counters) under `E411`'s rules, each bound tested against the word; each listed in the SPEC's census |
| write or read past either end, off by one | 787 (`:639`), 125 (`:108`) | a one-byte slice of a 4-byte cell, trapped by `E176` and never proved (`LE77.md:195`) | construction: no slice remains; the block's one write is at index 0 of a 1-byte cell, proved by `E346`'s A2 (§5a) and checked by the instruction under `records/author-calls.md:98` |
| size computed by wrapping arithmetic, a length trusted from input | 680, 190, 131, 130 | none: the lengths are literals | construction: the length is the constant 1 in the block |
| a byte nobody wrote | 908 (`:681`) | none | construction: the cell's one byte is the block's one write |
| unbounded growth, quadratic building | 407, 789 | the per-byte `bcat` accumulators (`json.chiral:239`, `sexp.chiral:200`) stay quadratic | a limit of this row, which changes how a byte is built and not how bytes accumulate; owned by `E84` |
| a failed allocation | 789 (`:641`) | `ti-bnew` past the arena traps | unchanged; `errors-as-values/EV19`, as Shard 1 reads |
| the output's length or a write's timing reveals a secret | 203, 208 | the crypto sites build one-byte cells of share and keystream bytes (`shamir.chiral:70`, `chacha.chiral:174`) | construction: the block has no branch on the value, and `cc-b1`'s W is a branch-free `band`; `pm-b1`'s three prove with no check (§5c) and the GF(2^8) rewrite stays branch-free; the three upstream values prove under `E411` with no check; the G and V guards branch on key codes and code points, which are not secret |
| secret bytes left in released memory | 226, 244 | unchanged | a limit until `E82`, as Shard 1 reads |
| a NUL or a multi-byte unit split at a crossing | 170, 158 | the path helpers append a NUL for `openat`; an interior NUL in the path cuts it there | unchanged by this row; the crossing's row, Shard 7 (`attack-position.md:136`) |
| a speculated write past the check | 1342 | no barrier | a limit until `records/author-calls.md:656` is ruled |

No class here is missing from [[bug-classes]].

### 5c. Decision 11, site by site

⚑ *2026-11-22, `revisit` against the settlement at the end of this file: decision 11 read
NEEDS-AUTHOR over nine Q sites with no form. Measured: seven prove at the `pack-u8` seat with
today's kernel, the two `pin-text` sites prove there through one checked conversion, and three
values upstream take `lowering-and-emit/LE96`'s conversion until the checker gets the rule each
row below names. Probes at `a170c33b` on shredtower through `tools/contain/remote.sh`,
`bin/chirality-bin` sha256 `1fedfb24efe18b8b`, sources and logs in
`records/probes/session-5ac3cc62-le94-rv.tar.xz`.*

⚑ *2026-11-22, DESIGN re-audit: `checker-core/CK71`, minted `E411`, proves L1 to L3 (its audit, §7); the
three values below take no conversion, `lowering-and-emit/LE96` closed with no consumer, and this row's
build waits on `E411` (§5 decision 11, §6).*

Each site was tried in the settlement's order: (1) the helper's parameter at the byte type, here
`B`, `(refine I64 (>= 0) (< 256))`, with every caller counted and proved; (2) a validation result
carried in a type; (3) the closure stated as refinement facts the checker has; (4) a range test
written with `and` or `or` respelled as nested direct comparisons (G). Each rewritten module was
checked whole by `bin/chirality check`, which checks every def in the blob at load: the copies of
`mach.chiral` and `grid.chiral` with one unreached def handing `pack-u8` a bare `I64` are refused
(`mach-neg`, `grid-neg`). Each rewritten form equals the original on its domain, checked by
exhaustion (`equality.log`).

**The facts the checker has.** `E275`'s four rules (`lib/typing/refine.chiral:169-203`, read by
`bt-rng` and `bt-op` at `lib/typing/kernel.chiral:1896-1923` on `check-against`'s refused branch,
`:1878`): `band` answers the lesser ceiling of its operands, so a `band` with a literal or with a
byte is in `[0, k]`; `bor` and `bxor` of two bounded operands answer the larger ceiling smeared to
all ones, so the `bxor` of two bytes is a byte; `shr` by a literal 1 to 63 shifts the ceiling. A
variable, a let binder included, narrows under a direct comparison with a literal or a variable
(`narrow-branch`, `:1987`). A call to a def, or a constructor field, declared at `B` infers `B`.
**What it lacks**, each probed: a refined want is not pushed into a `case`'s arms, and the first
arm's inferred type is the case's (a1 refused, a2 proves; PRB-48, `checker-core/CK39` as `E286`,
`CK48` as `E307`, both specced); a let binder over a bitwise term infers `I64`, since the rules run
only at a check (a3 refused; a4, the binder written `(the B ...)`, proves); no rule for `shl` (c2,
h3) and none for `+`, `-` or `*` (c1, h2; GAP-23, `records/lenses/gaps.md:313`, left to `E41` by
`docs/arcs/checker-core-arc.md:358`). `gf-mul`'s reduction by 0x11B rests on a relational fact as
well, bit 8 of `a << 1` equals bit 7 of `a`, which no interval rule states.

| # | site | the invariant | what proves it | result |
|---|---|---|---|---|
| 1 | `b1`, `lib/lowering/x64/mach.chiral:27` | every encoder byte is a literal, a field from a literal table, a shift count tested in 0 to 63, or a forward rel8 length | (1) `b1` at `B`: 429 calls at `a170c33b`, 375 in `mach.chiral` and 54 in `lib/lowering/compile-emit.chiral`, 412 of them literals in 0 to 255. The 17 computed: `arg-rex`, `arg-modrm`, `sys-rex`, `sys-modrm` (`:142`, `:146`, `:851`, two each) return `B`, each table's arms literal with the first written `(the B k)` (a2); `x-setcc`'s `cc` (`:162`) at `B`, its 6 callers literal; `enc-jcc`'s `cc` (`:1281`) at `B`, no caller; `x-shr-imm`, `x-shl-imm`, `x-sar-imm` (`:346`, `:350`, `:923`) at `(refine I64 (>= 0) (< 64))`, `bini-body`'s three `and` tests G, and `x-div-imm`'s `k` (`:975`) tested `(<i k 64)` under `(<=i 0 k)` with the generic division as the other arm (`pow2-k` answers at most 62, so that arm is today's code for its `d`); `x-jne8` and `x-jmp8` (`:278`, `:280`) at `(refine I64 (>= 0) (< 128))` behind `x-jne-over` and `x-jmp-over`, a range test whose other arm is the rel32 encoding, which closes residue R9; `:1576` is `arg-rex`'s own table; `:1580` reads a table `arg-modrm-rr`, 192 + 8 lo3, beside `arg-modrm`, which already tabulates whole modrm bytes; `:1590` is `(bor 72 (bor rexR rexB))` and `:1596` `(bor (arg-modrm-rr i) (arg-lo3 j))`, `arg-lo3` at `(refine I64 (>= 0) (< 8))`, each equal to its sum since the bits are disjoint. Probe `mach`: the whole module checks | proves |
| 2 | `bput-u8`, `lib/lowering/tal/bytes.chiral:612` | each value stored is a literal, a colour component, the attribute bits or a display width | (1) `val` at `B`: 17 calls, 11 literal (`term.chiral:108` two, `poll.chiral:53`, `command-loop.chiral:170`, `prog/samples/e103_termios_raw.prog:21-24` four, `grid.chiral`'s three tags). (2) the 6 computed in `lib/protocol/grid.chiral` read typed fields: `color-indexed`'s `idx` and `color-rgb`'s `r`, `g`, `b` at `B` (`:8-9`), built by `dec-color` (`:82`) from `bget-u8` declared at `B`, whose `(band (bget-u16-le b off) 255)` is the low byte of a 16-bit read (E), and by `parse-sgr`'s `(- code 30)` and `(- code 40)` (`:210-211`), the `and` tests respelled as nested tests on the difference (G, h4); `Cell`'s `width` at `B` (literals and `bget-u8`); the flags byte `(bor (flag-bit bold 1) ... (flag-bit st 32))`, `flag-bit : (-> Bool R64 R64)` answering `k` or 0, its binder `(the B ...)` (a4). The samples pass literal colours in 0 to 255 (`prog/scriba/samples/t4_codec.prog`). Probes `bytes`, `grid` check | proves |
| 3 | `inet`'s `byte`, `lib/protocol/inet.chiral:34` | four octets each 0 to 255 by `pq-go`'s tests, the port 1 to 65535 by the URL parser's | (1) `n` at `B`: 11 calls, 5 literal (`http.chiral:131-132` three, `:571`, `inet.chiral:46`). (2) `Quad`'s four fields at `B` (`:17-18`): `pq-go`'s commit (`:68-71`) builds `(band (shr packed 16) 255)`, `(band (shr packed 8) 255)` and `(band packed 255)`, the bytes of a packed word (E), and `acc` under its `(<=i acc 255)` with a `(<i acc 0)` test refusing `quad-err "octet out of range"` (V: the kernel cannot see that a decimal accumulator is nonnegative without `+` and `*`); the port at `(refine I64 (>= 0) (< 65536))` on `url-ok`'s field (`http.chiral:61`), `sock-connect-in` and `pack-sa-in`, `http.chiral:120`'s `and` test G, the two port bytes `(shr port 8)` and `(band port 255)`. Probes `inet`, `http` check | proves |
| 4 | `(eb1 cc)`, `lib/lowering/mach/asm-reloc.chiral:121` | `cc` is one of `fjc-cc`'s six literals | (1) `eb1` at `B`: 30 calls, 29 literal. (2) `e-jcc`'s `cc` field at `B` (`:23`); its one constructor, `(e-jcc (fjc-cc op tag))` (`mach.chiral:1289`), takes `fjc-cc` at `B`, each inner table's first arm `(the B k)`. Probes `asm-reloc`, `ejcc` check; `ejcc-neg`, a bare `I64` into the field, is refused | proves |
| 5 | `pm-b1` in `sh-bytes`, `lib/crypto/shamir.chiral:176` (join) | GF(2^8) is closed: a sum, product or inverse of bytes is a byte; a share's x is a byte | (3) `gf-add` is `bxor`, proved by `E275`. `gf-mul-go`'s step is written in FIPS-197's xtime form, `(bxor (band (shl a 1) 255) (band (- 0 hi) 27))`: the low byte of the shift, then 0x1B where bit 7 was set. It gives the same product at all 65,536 byte pairs, it proves with the four rules (c3; the 0x11B form is refused, c2), and its `band` is the operation, the low byte (E). `gf-mul-go`'s `a` and `acc` at `B`, its two binders `(the B ...)`; `gf-mul : (-> B B B)`, `gf-pow-go`, `gf-pow` and `gf-inv` follow; `pm-at` at `B`, its read `(band (bget bs i) 255)` (W, dropped at `E84` step 1). (2) `Share`'s `px` at `B` (`:33`): the E220 fixture's `(share 0 ...)` still loads and is still refused as `j-badx 0` (`tools/test/samples/e220_shamir_fixture.chiral:210`), and an x above 255 can no longer be built. `sh-x`, `sh-w`, `sh-ws` at `(List B)`, `sh-at0` and `sh-bytes` follow. Probes `prim`, `shamir` check | proves |
| 6 | `pm-b1` in `sr-at-go`, `lib/crypto/shamir-refresh.chiral:119` (refresh) | as row 5, and the point `u` is a byte | as row 5, with `sr-w-at`, `sr-ws-at`, `sr-at-go` and `sr-at` at `B`. Of `sr-at`'s two callers, `sr-reissue` (`:195`) proves its `x` by its `or` test respelled nested (G, `:200`); `sr-at-all` (`:133-138`) passes a counter `lo` stepped by `(+ lo 1)`, L3: under `E411`, `lo` at `(refine I64 (>= 0) (< 257))` and `n` at `B` prove (CK71's `ck71s/shamir-refresh`). Probe `shamir-refresh` checks | proves; L3 upstream under `E411` |
| 7 | `pm-b1` in `sh-ys`, `lib/crypto/shamir.chiral:70` (split) | as row 5, and `x` is a byte | as row 5, with `sh-horner`, `sh-eval1` and `sh-ys` taking `x` at `B`. `sh-split-go` (`:74-80`) steps `x` from `n` down by `(- x 1)`; c1, a counter decremented under both guards, is refused, since no rule subtracts, L2: under `E411`, `x` at `B`, `x0` at `(refine I64 (>= 1) (< 256))` and `sh-split`'s `or` test written nested prove (CK71's `ck71s/shamir`, c1 OK) | proves; L2 upstream under `E411` |
| 8, 9 | `pt-byte` in `pt-hex-go` and `pt-strided-go`, `lib/evidence/pin-text.chiral:154`, `:240` | two validated hex digits make h × 16 + l, in 0 to 255 | (2) the validation result carried in types: `pt-hexv` (`:124-129`) answers a digit at `(refine I64 (>= 0) (< 16))` or none, the digit `(band c 15)` on 0 to 9 and `(band (+ c 9) 15)` on a to f and A to F (h1; equal to `pt-hexv` on every digit); `pt-pair` (`:135-139`) answers a pair byte or the index of its bad digit; each decoder takes the byte from that answer, so the passes run first (`pt-nonhex` `:143`, `pt-strided-ok` `:222`, `pt-esc-ok` `:460`) fold into the decoders, no `-1` reaches a cell, and the V guard at `:382` drops. (3) the byte needs `h` moved into the high nibble: `(+ (* h 16) l)` is refused (h2), `(bor (shl h 4) l)` is refused (h3), and `band`, `bor`, `bxor` and `shr` never raise a bit, so no form over the four rules builds it. L1: `pt-pair`'s `(+ (* h 16) l)` over the two typed digits proves under `E411` (CK71's `l1` and `h2`), one form serving both sites and `:382` | through L1 under `E411` |

**The counts.** Nine sites: seven prove at the `pack-u8` seat with today's kernel (rows 1 to 7);
two (rows 8, 9) reach the seat through `pt-pair`'s byte, which `E411` proves. Calls proved at a byte seat: `b1`
429, `bput-u8` 17, `byte` 11, `eb1` 30, `pm-b1` 3. Added for the checker: about 35 `(the B ...)`
table arms and binders, which become plain literals and binders when `E286` builds; seven `and` or
`or` tests respelled (G), which `E312` makes unnecessary; one V test (`pq-go`'s `acc`); two rel32
arms (R9). New written `band`s: five E, the bytes of a packed word (`pq-go`'s three octets, the low
port byte) and xtime's low byte, and one W, `pm-at`'s read.

**The residue for `E411`**: three values, each the build's wait on `E411` (`checker-core/CK71`, audited PASS, minted; `lowering-and-emit/LE96` closed with no consumer). No run reaches one out of range; each value is in
range by an invariant today's kernel cannot state, and `E411`'s rule states it, measured on CK71's patched kernel at `dc03ad5f` and refused by the promoted binary at `78497dd3` (h2, c1; this audit).

| # | where | the value | the `E411` rule that proves it |
|---|---|---|---|
| L1 | `pt-pair`, `lib/evidence/pin-text.chiral:135-139` | `(+ (* h 16) l)` over two digits proved in `[0, 16)` | `*` by a literal and `+` over two intervals, each bound tested against the word |
| L2 | `sh-split-go`'s `x`, `lib/crypto/shamir.chiral:74-80` | the split counter, `n` down to 1, after `sh-split` refuses `n` above 255 | `-` by a literal, with `x >= x0` read once through `x0`'s floor of 1 |
| L3 | `sr-at-all`'s `lo`, `lib/crypto/shamir-refresh.chiral:133-138` | the counter `lo` up to `n`, reached only by the `M-KEEP` mutant (`tools/test/shamir-refresh.sh:104`) | `+` by a literal, with `lo <= n` read once through `n`'s ceiling of 255 |

## 6. The mint packet

- **Elements:** one. The primitive, its seat and the rewrite constrain each other: the seat
  decides each site's form, and the ruling's "no slice remains" needs every site rewritten
  in the commit series that lands the primitive.
- **Band:** `UNASSIGNED`. The arc holds no reserved block; the mint takes the next number
  free tree-wide (`docs/decisions/decision-lane-split.md`).
- **Catalog row:**
  `| E<NN> | **The one-byte cell, pack-u8**: (extern pack-u8 (-> (refine I64 (>= 0) (< 256)) Bytes)) in the prelude, the nb-pack8 block (ti-const 1, ti-bnew, one ti-bput at 0, ti-ret) linked on use by E259's mechanism, and the prim2lib-table row; every one-byte slice of a pack-u32 or pack-u16 cell (66), the two e200-quad slices, gsh-nib's digit-table slice and its three twins rewritten onto it, the three empty slices to (str->bytes ""), b2 to pack-u16; 27 helper defs under 20 names folded; a site the kernel cannot prove a byte takes a respelled guard, a bitwise form, a byte-typed parameter, a guard refusing through the def's own result, or a band only where the operation is the low byte or the value a bget read; decision 11's nine sites proved by byte-typed helper parameters, fields and returns, nested guards and GF(2^8) in FIPS-197's xtime form, three upstream values (pin-text's hex pair byte, two Shamir counters) by E411's arithmetic rules, so this element builds after E411; Phase 116's census re-taken | primitive | F*'s create 1 x for a one-element sequence (FSTARSEQ:34, :58), FD-26; CWE-197 at a byte seat, FD-159 | IMPL | records/author-calls.md:813, Shape D of lowering-and-emit/LE77: about 30 names for one operation is a missing primitive, and removing the slice removes its unproved bounds claim. Designed by lowering-and-emit/LE94 | SH |`
- **Ledger row:**
  `| E<NN> | bytes | design | The one-byte cell: pack-u8 at the byte type in prelude.chiral, nb-pack8 in tal/bytes.chiral linked on use, its erase.chiral row; the 76 sites of lowering-and-emit/LE94 §2 rewritten and no (bslice (pack-u ...)) code line left; the census re-taken. Check: a phase admitting pack-u8 at 0, 255, a band and a guarded variable with the bytes printed, refusing 256, -1, an unproven I64, a the-cast, a higher-order hand-off and a redeclared extern at load; mutants on the seat and the block; C1 != C2, C2 == C3. Blocking condition: E411 built | lowering-and-emit/LE94, LE77, records/author-calls.md:813, E84, E411 | SH |`
- **The gate**, a phase of its own numbered at SPEC, every row a run:
  - *Admit:* `(pack-u8 0)`, `(pack-u8 255)`, `(pack-u8 (band v 255))`, a variable under
    nested direct guards; each prints its byte and `blen` 1. Mutant: the block's
    `ti-const 1 1` changed to 2, `blen` reads 2.
  - *Refuse at load*, `cannot prove refinement`: `(pack-u8 256)`, `(pack-u8 -1)`, an `I64`
    parameter, a guard written with `and`, `(the (refine I64 (>= 0) (< 256)) 300)`, a let
    alias applied to 300; `type mismatch`: `pack-u8` handed where `(-> I64 Bytes)` is wanted;
    `extern redeclared`: a second `(extern pack-u8 (-> I64 Bytes))` (§5a, s1 to s9). Mutant:
    the seat widened to `I64`, every `cannot prove refinement` and `type mismatch` row loads.
  - *Link:* a root that never calls `pack-u8` emits the bytes it emitted before; one that
    calls it carries `nb-pack8` once, and no hand-written `TIFn` in `native-lib`, `buf-lib`
    or the on-use list names `nb-pack8` in a `ti-call` (§5a). Mutant: `nb-pack8` appended to `native-lib`, the
    first root's bytes move.
  - *No slice:* `git grep -c '(bslice (pack-u'` over `lib` and `prog` counts comments
    only, and none of the 76 sites' slice text survives.
  - *Live input refused, not cut:* a JSON string holding `\uZZZZ` answers `bad unicode
    escape`; an APC string holding a code point above 255 answers `act-ignore`; vim `r`
    followed by a code point above 255 leaves the line unchanged. Each wrote a low byte
    before this row (decision 3). Mutant: `utf8`'s callers' guard removed, the first row
    does not load.
  - *The suite:* every phase that dispatches a root among the 68 files below green, Phase 31
    (crypto), Phase 33 (`e200`), the scriba and shamir gates, Phase 116 with the new
    counts.
  - *Image:* `C1 != C2` (8 sites and the prim inside the closure), `C2 == C3`.
- **Census (D5):** over the census tree, C1 falls by 72 (69 pack rows, 2 `e200`, `gsh-nib`),
  80 to 8; C2 falls by 2 (`e200-nib`, `e189-nib`), 327 to 325; C3 unchanged; sites 433 to
  359, before whatever else the re-take's tree holds. `tools/bounds-census/verdicts.tsv:34`,
  `:51` and `:52-53` deleted in the same commit, else the tool exits 1 on a verdict no site
  used. `census mutant A` names `lib/protocol/wire.chiral:103`,
  which moves to `:102` when `zb` goes; the re-take re-pins both mutant lines.
- **What retires the masks and guards:** the 7 W masks drop when `E84` step 1 narrows `bget`
  (`E84 SPEC:285`), `esc-char`'s two (`sexp.chiral:206`, `json.chiral:226`) once `E84` step 6
  declares it at the byte (`E84 SPEC:77`), `cc-b1`'s with `E84` step 7, which deletes it. The E
  masks stay (§2's two, §5c's six): each is the operation. `pt-byte`'s V guard at `:382` drops with a byte-typed
  `pt-pair`; the V guards at `apc-cp->str` and `flat-replace-char` and `utf8`'s callers'
  guards are refusals of live input and stay, as `gsr-ibytes`' and `gsh-ibytes`' over a pinned table's entries do. Decision 11's three upstream values need no conversion once `E411` builds; its `(the ...)` table arms and binders drop to plain literals and binders when `E286` builds.
- **Size:** about 290 changed lines in 68 files: the prelude 2, `erase.chiral` 1,
  `bytes.chiral` 12 (the block, the on-use list, `bput-u8`), `compile-emit.chiral` 25 (the
  on-use generalisation, `byte1` and its 11 callers, two comments); 76 site lines, 99 calls
  of folded helpers on 78 lines, 3 callers of kept helpers, 27 def lines deleted, about 30
  lines of respelled guards, about 30 of `utf8`'s form and the V guards with their refusal
  routes (`apc-payload->str` answering a `Maybe`; `gsr-ibytes` and `gsh-ibytes` 2), about 15 comment lines; the gate's root and refuse fixtures about 60.
  Inside the closure about 65. Basis: the counts of §2, line for line. Decision 11's forms add about
  180: 140 measured on the probe copies (`mach.chiral` 65, `grid` 21, `inet` 14, `prim` 14, `shamir`
  13, `shamir-refresh` 12, `http` 4, `asm-reloc` 3, `tal/bytes` 3, less one probe import each) and
  about 40 for `pin-text`'s folded validation; under `E411` the three upstream values add a refined
  binder or two each and no conversion call. The 68 files are the list below, counted.
- **Files:** the 52 files holding a site (§2's table, `prog/e189-widening-multiply.prog` the
  one R2 adds), and `lib/capability/session.chiral`,
  `lib/evidence/gate-judge.chiral`, `lib/evidence/test-floor.chiral`,
  `prog/samples/t1_child_wiring.prog`, `lib/crypto/shamir.chiral`,
  `lib/crypto/shamir-refresh.chiral`, `lib/protocol/grid.chiral` and `lib/protocol/http.chiral` (§5c),
  `prog/scriba/help.chiral` (comment `:20`),
  `lib/prelude/prelude.chiral`, `lib/lowering/tal/erase.chiral`,
  `tools/bounds-census/verdicts.tsv`, `tools/bounds-census/census.tsv`,
  `records/bounds-census.md`, and the gate's phase script and root.
- **Blocking condition:** none for the mint. For the build: `E411` (`checker-core/CK71`) built, since §5c's
  L1 to L3 are refused at load without its rules (h2 and c1 re-measured refused at `78497dd3`); and the promotion rule:
  one lib-touching build at a time, a build on an older base re-run on HEAD.
- **Kind of run:** a SPEC is owed (`design-to-spec`): the forms are settled here, and the
  SPEC re-counts at its HEAD, measures each G site's repeated false arm, and cuts the commit
  series by lane.

## Residue for the orchestrating session

- **R1.** The roster cell at `docs/arcs/lowering-and-emit-arc.md:746` moves `open` to
  `designed`; its "the 30 or so helper names folded" reads "27 helper defs under 20 names
  folded; every other named helper kept with its body rewritten (§5 decision 5)"; its argument range
  is the byte type (§5 decision 2).
- **R2.** *Settled 2026-11-22 by the ⚑ at the end; rows 74 to 76 and decision 8 carry it.* Was: a question for the author, an extension of `:813`: `gsh-nib`'s three identical
  twins, `prog/samples/e200-coverage-composite.prog:32` (`e200-nib`),
  `prog/e189-widening-multiply.prog:48` (`e189-nib`), `prog/e266-tail-stack.prog:183`
  (`ts-hexd`), each `(str-sub "0123456789abcdef" d (+ d 1))`. Rewrite them with decision 7's
  form too, 76 sites, or leave them? This row's count stays 73 until asked. Four copies of
  one hex digit, and `apc`'s fifth, also read as a hex-format primitive the tree lacks.
- **R3.** No row owns an interval addition rule in the kernel's refinement domain. `E275`
  declined it on purpose, "no rule adds, subtracts or calls c-atom, so none wraps"
  (`lib/typing/refine.chiral:170-173`); `E346`'s F11 has one with an overflow test at the
  lower level. It would let `(+ 48 v)`, `(+ 87 v)` and the `utf8` sums prove with no mask.
  A `checker-core` row, the home the session's to pick. ⚑ *Audit 2026-11-22: no site of this
  row needs it now; the hex arms (H) and `utf8` (P) are bitwise forms `E275` proves.* ⚑ *Re-audit
  2026-11-22: owned, `checker-core/CK71`, minted `E411`.*
- **R4.** If this row builds before `E84`: `E84`'s SPEC quotes lines this row rewrites
  (`chacha.chiral:160`, `:174`; `json.chiral:26`, `:163-173`, `:226`, `:239`;
  `sexp.chiral:48`, `:200`, `:206`; `asm-reloc.chiral:100-121`), so it takes a `revisit`
  with this element's build as trigger. Built after, this row's SPEC re-counts.
- **R5.** Research: how OCaml (`Bytes.make` over `char`, `Char.chr`'s refusal), Rust (`u8`,
  `as u8`), Go (`byte`) and F\* type the single byte handed to a byte-cell constructor, and
  whether each narrows, refuses or traps; one `FD` row.
- **R6.** Stale at the build, each a doc line, not this row's file: `docs/banks/bounds.md:187-189`
  (the misconception, then answered by `pack-u8`), `docs/arcs/parts/display-calculus-R3.md:56`
  ("no `pack-u8` ... holds"), `docs/examples/E150-argv.md:279`, and the bank line LE77 R6
  owed, which is the first of these.
- **R7.** `crypto-primitives/K78` (`chacha-block`'s refusal as an empty `Bytes`) and row 12
  touch `cc-empty`; this row changes only its body to `(str->bytes "")`, the same value.
- **R8.** `pack-u16` and `pack-u32` keep bare seats and narrow silently above their width,
  the class PRB-142 names for `Bbuf`. The x86 encoder relies on `pack-u32`'s two's-complement
  low word for negative displacements (`asm-reloc.chiral:109-121`), so the honest form is a
  low-word operation beside a refined pack, not a refusal. No PRB names it; one for the
  register.
- **R9.** Found at the audit, not this row's to fix: `x-jne8` and `x-jmp8`
  (`lib/lowering/x64/mach.chiral:278`, `:280`) take a `rel8` length, `(blen normal)` and
  `(blen special)` (`:292`, `:298`). A length in `[128, 256)` encodes a backward jump and
  passes any byte check, and one above 255 is cut today. The honest form is a range test with
  the `rel32` encoding as its other arm. A lowering-lane PRB for the register.

⚑ *2026-11-22, orchestrating session, residue R2 settled by the ruling's own words, not a new author ruling: `records/author-calls.md:813` rules "every one-byte slice site rewritten onto it so no slice remains", and the 73 was the count the session had found, not a bound. The three further `gsh-nib` copies (`prog/samples/e200-coverage-composite.prog:32`, `prog/e189-widening-multiply.prog:48`, `prog/e266-tail-stack.prog:183`) are rewritten as `prog/gate-shamir.chiral:141` is, for 76 sites. A written `(band x 255)` keeps the low-byte truncation the old `(bslice (pack-u32 x) 0 1)` already performed, now visible at the site; the DESIGN audit checks each such site for a value that was meant to be a byte and is not proved one.*

## Audit (DESIGN level, 2026-11-22)

⚑ *`pipeline-audit`, DESIGN level, at HEAD `1f57e9ba`: **BLOCKED** on one author question,
§5 decision 11. Probes on shredtower through `tools/contain/remote.sh`, sources and logs in
`records/probes/session-5ac3cc62-le94-audit.tar.xz` (rounds 1 and 2, `bin/chirality-bin`
sha256 `91c41919609a6e01`).*

**Every written `(band x 255)` classified.** The design wrote 40: the 35 it counted, two
`json` `u8` calls it missed (12, not 10), and the letter arms of `gsh-nib`'s three twins. One
is genuine low-byte extraction (E, `bput-bytes`, the model of `ti-bput`'s store). The other 39
take values meant to be a byte, and the audit tested each against the kernel's facts: 7 are
`bget` reads, where the mask is the identity on the zero-extending load and drops at `E84`
step 1 (W); 20 prove today with no mask and no check (R 5, H 5, P 10); 3 take a guard whose
out-of-range arm refuses through the def's own result (V), two of them live inputs the slice
was cutting to a low byte (`apc-cp->str`, `flat-replace-char`); 9 cannot prove today and sit
in pure defs with no refusal value (Q), which is decision 11. A third live input surfaced at
`utf8`'s callers: `\uZZZZ` reaches `utf8` below 0 and the slice writes a garbage byte; the
guard now refuses it with the `s-err` the def already returns.

**The argument's refinement.** A caller outside `[0, 256)` is refused at check on every route
probed (`cannot prove refinement`, `type mismatch` for a higher-order hand-off, `extern
redeclared` for a retyped prim); `the` is checked, not trusted. Below the check the block's
safety does not rest on the value; its fidelity does, and the one unchecked route, a
hand-written `TIFn` calling `nb-pack8`, has no instance, is pinned by the gate's link row, and
is a named limit until `E346` (§5a).

**FIX, 16:** (1) `b1` read "Ma, its header says it takes the low byte": the line has no
header, and its 350 callers pass values meant to be bytes, none a negative displacement;
(2) `inet`'s `byte` and `bput-u8` reclassified from Ma, their callers' values meant to be
bytes; (3) `bput-bytes`' basis restated as the model of `ti-bput`; (4) `:294`'s R needed
`CH-RPAREN` as the literal 41, since `(code ")")` is a `bget` through a def returning `I64`;
(5) `sexp` `:304`, `:306`, `:311` from M to R by writing the constant the arm's test fixes;
(6) `json`'s `u8` calls 10 to 12; (7) `eb1`'s calls 11 to 30, D4's folded calls 79 to 99;
(8) `utf8`'s ten masks to P over a code-point seat, with the live negative code point refused;
(9) the five hex letter arms to `(bor 96 (band (+ v 7) 15))`, no mask; (10) `mkbyte`'s two to
R over a byte-typed list; (11) `apc-cp->str` and `flat-replace-char` to V, live bugs named;
(12) `pt-byte`'s `:382` to V; (13) R2's settlement carried into the body: 76 sites, rows 74
to 76, decision 8, and `e189-nib` corrected from "newer than the census" to C2
(`census.tsv:118`), so C2 falls by 2 and `verdicts.tsv:34`, `:51` go; (14) §5a states what a
caller outside the range meets and what the block trusts; (15) the gate's refuse rows cover
the bypass routes, its link row pins the block's callers, and a live-input row is added;
(16) §5b, the catalog and ledger rows, size and files follow. Residue R9 (`rel8` lengths)
added; R3 no longer needed by this row.

**Prior art.** As the design pinned it: F\*'s `create 1 x` (FD-26) and CWE-197 at a byte seat
(FD-159). R5, how OCaml, Rust and Go type the byte handed to a cell constructor, stays owed.

**FLAG, the question for the author, verbatim.** *Nine sites hand `pack-u8` a value that is
meant to be a byte and stays one only by an invariant the kernel cannot follow today, inside a
pure def that has no refusal value to return: `b1` (the x86 encoder's byte, 350 callers),
`bput-u8`, `inet`'s `byte`, `(eb1 cc)`, the three Shamir share bytes, and two `pin-text` hex
pairs. Should each (a) write `(band x 255)`, keeping exactly the truncation the slice performs
today, now visible and counted, or (b) call a pure trap, the primitive `records/author-calls.md:762`'s
direction asks for, so a broken invariant stops the program instead of storing a wrong byte,
with `LE94`'s build waiting on that primitive's row? Recommended: (b), since a mask over a
value meant to be a byte is PRB-142's registered defect and `:762`'s direction already asks
for traps as primitives; (a) lands `LE94` without the wait.*

**Next step:** the author's answer to decision 11, then a re-audit of this design. Nothing was
minted, and the roster row is unchanged.

⚑ *2026-11-22, orchestrating session: decision 11 is settled by principle, not an author call (the author, same day: "It is shit we have to do not a fucking question. Do it."). Proper or not at all (`.planning/protocol/reconcile.md` §Proper or not at all) rules out the mask over a value meant to be a byte (PRB-142's defect), and `records/author-calls.md:762` already sets the pattern for what cannot be proved: a run-time check that traps through the bounds class's one fail routine (`E176`), the site in a census residue with its owning row. So each of the 9 sites is first made provable where the invariant can be carried to the checker (the helper's parameter refined to a byte so callers prove it, a validation result carried in a type, the GF(2^8) closure stated as refinement facts on the operations, a range test written so the checker follows it); a site that still cannot be proved takes a checked byte conversion trapping through `E176`'s fail routine, row `lowering-and-emit/LE96`. A revisit of this design does the per-site work and then the DESIGN re-audit.*

## Revisit (decision 11, 2026-11-22)

⚑ *`revisit` at HEAD `a170c33b`, trigger the settlement of decision 11 above, by principle:
**AMEND**. Shape R, Shape U and decisions 1 to 10 hold. Decision 11 is RESOLVED
with §5c's per-site table; §2's six Q rows read D11, §4, §5 decisions 2 and 3, §5b, and §6's
catalog row, retirement, size, files and blocking condition follow it. Row 7's count moved from
350 calls to 429: `lib/lowering/compile-emit.chiral`'s literal calls were not counted (51 at
`1f57e9ba`, 54 now), and `E392` added 25 literal calls to `mach.chiral` at `f6331cef`. Probes and equality checks in
`records/probes/session-5ac3cc62-le94-rv.tar.xz`; record `records/lowering-and-emit.md` LE-46.*

**Prior art.** The xtime step is FIPS-197's own statement of multiplication by x in GF(2^8),
the low byte of the shift with 0x1B xored in where the high bit was set: the field the tree uses
(`SHAMIR79` over Z/p carried to GF(256), FD-106) with the reduction written as the standard
writes it. FIPS-197 is not pinned in `records/findings.md` (queried `xtime`, `FIPS-197`, `0x1b`,
`{1b}`): owed research, residue R10. A case's type as the join of its arms or its arms checked
against a pushed type is FD-195 (Liquid Types, interval hull, the bidirectional survey), which
`E286` and `E307` take up. No `FD` row pins how an interval domain adds or shifts by a literal
with overflow refused (queried `interval add`, `shl`, `Liquid Haskell`): owed with R10.

**Residue added.** **R10.** Research: pin FIPS-197's xtime definition (§4.2.1) and one published
interval or refinement checker's transfer rules for `+`, `-` and `<<` by a constant, for the
`checker-core` row the next item names. **R11.** No row holds a `shl` rule; L1 retires on one, and
`mach.chiral`'s `arg-modrm-rr` table and GF(2^8)'s xtime would read more directly with it. A
`checker-core` row, the session's to home. **R12.** `LE96` is now on `LE94`'s build path for L1 to
L3, unless GAP-23's rules and R11's land first. R9 closes in this row's build (§5c row 1).

**Next step:** the DESIGN re-audit of this file (`pipeline-audit`).

## Audit (DESIGN level, re-audit, 2026-11-22)

⚑ *`pipeline-audit`, DESIGN level, at HEAD `78497dd3` (the run began at `7b79e24e`; the commits
between touch no source): **PASS**, twelve FIXes, no FLAG. Probes on shredtower through
`tools/contain/remote.sh`, `bin/chirality-bin` sha256 `5682ca7b0891c5de`, sources and logs in
`records/probes/session-5ac3cc62-le94-reaudit.tar.xz`. The mint is the session's: this run writes
neither the arc, the catalog nor the ledger.*

**What holds.** The 76 sites are where §2's table puts them at HEAD, apart from the three moved
lines below: `git grep '(bslice (pack-u'` over `lib` and `prog` reads 72 lines, two of them
comments, every other one a table row, and the four strays and twins read as quoted. No element,
row or extern builds a one-byte cell (`git grep pack-u8`: comments and this design), so the delta
is real. Shapes R, M and T, N, U and I, F and K are distinct. Every RESOLVED cites a settled doc or
a measurement; decision 11 now cites `CK71`'s audited design. Band `UNASSIGNED`; every `E#` named
in §6 is minted, `E411` included. §5b's sweep stands: the class rows reach the same answers, the
secret row now with no check on the upstream counters.

**The proofs, spot-checked across lanes.** The revisit's probe tree, rebuilt from HEAD by its own
`build.py`, is byte-identical to its archive, so no site region moved since `a170c33b`, and under
the promoted binary the module copies for lowering (`mach`, `asm-reloc`, `ejcc`, `tal/bytes`),
protocol (`grid`, `inet`, `http`) and crypto (`prim`, `shamir`, `shamir-refresh`) check, with
`mach-neg`, `grid-neg` and `ejcc-neg` refused. New whole-module copies for gates (`gate-shamir`,
`gate-shamir-refresh`), scriba (`keymap`) and surface (`sexp`), in §2's forms, check; their
negatives, `gsh-ibytes` without its lower guard and `sexp`'s `:304` handing the bare read, are
refused. `h2` and `c1` are still refused at HEAD: the wait on `E411` is real, and `CK71`'s audit
measured all three upstream values OK under its patched kernel.

**Every mask at the seat, counted.** Nine are genuine low-byte extraction (E): `bput-bytes`, the
model of `ti-bput`'s store; `gsh-tab-go`'s entry, by its definition the low byte of the fixture's
unclipped product, whose range F2 counts; `le-write`'s existing `(band v 255)`, the low byte of a
little-endian word, feeding `bput-bytes`; and §5c's six: `bget-u8`'s low byte of a 16-bit read,
`pq-go`'s three octets of a packed word, the port's low byte, and xtime's low byte of a shift.
Eight are over a `bget` read (W: `sexp` three, `json` two, `gsr-tab-go`'s `bget` arm, `cc-b1`'s
`bxor` of two reads, `pm-at`): the zero-extending load (`x-movzx-byte`) makes each the identity,
so none cuts a value, and each drops when `E84` step 1 narrows `bget`. No mask remains over a value
meant to be a byte whose range is unproven: the two the design had kept as B, `gsr-ibytes` and
`gsh-ibytes` over entries parsed from a pinned table, are V.

**FIX, 12:** (1) row 7's caller lines were pre-`E392`: `:821`, `:893`, `:1251`, `:1546-1566` read
`:851`, `:923`, `:1281`, `:1576-1596`; (2) row 9's `one-zero` moved, `:777` and its caller `:785`
to `:807`, `:815`; (3) row 3's `fjc-cc` arms `:1235-1243` to `:1265-1271`; (4) `e266-tail-stack`'s
two sites moved, `:35` to `:36` and `:183` to `:184` (rows 33, 76, §2's strays and census
lines); (5) `compile-emit.chiral`'s link lines moved with `E392`: `:418-422` to `:430-435`, the
quote to `:431-432`, `with-buf-lib` to `:456-459`, the image line to `:466-468`, and the `pack-u8`
mention `:63` to `:69`; (6) the `t-refine` arm moved with `E383`, `compile-front.chiral:99` to
`:79`; (7) `x-store-byte` `:653` to `:668`, `x-movzx-byte` `:645` to `:660`, and §5a cited `:727-733`
for the store, which is now `x-bpt` at `:742-746` through `x-store-byte` at `:668-670`; (8) rows 34
and 35 kept `gsr-ibytes`' and `gsh-ibytes`' existing `(band v 255)` as B, a mask over a parsed
entry meant to be a byte: both take V, nested guards whose out-of-range arm answers a short cell,
`:214` is classed E, and decision 3 reads E 2 and V 4; (9) row 18 kept `:382` as V where §5c drops
that guard for `pt-pair`'s typed answer: the row reads §5c's form; (10) `E411` carried through §1,
§4, decision 2, decision 11 with the order, §5b, §5c rows 6 to 9, its counts and its residue table;
(11) §6's catalog row names `E411`, the ledger row gains the blocking condition and the relation,
the retirement line and the blocking condition read `E411` for `LE96`; (12) Size and the suite row
read 68 files, the Files list counted (52 site files and 16 others), where they read 64.

**Not a FIX, residue for the session.** The settlement note above cites
`.planning/protocol/reconcile.md` §Proper or not at all, an agent-tier file in a human-tier
artifact; `docs/decisions/decision-bounds-trap-form.md:148` and
`docs/definitions/verification-coverage.md:239` cite it the same way, and the principle has no
human-tier statement. Decision 11 no longer rests on it. R10's interval half is pinned by FD-255
(`records/findings.md:7032`); FIPS-197's xtime stays owed. R11 closes in `E411` (its `shl` rule).
R12 now reads: `E411` is on `LE94`'s build path for L1 to L3.

**Prior art.** As before: F\*'s `create 1 x` (FD-26), CWE-197 at a byte seat (FD-159), and for
the upstream values the Go and eBPF transfer rules `E411` follows (FD-255). R5 stays owed.

**Next step:** the session runs `python3 tools/pack/pack.py lowering-and-emit/LE94 --mint`, then
`design-to-spec` on the minted element, its build after `E411`'s.

⚑ *2026-11-22: minted `E412`; builds after `E411`.*
