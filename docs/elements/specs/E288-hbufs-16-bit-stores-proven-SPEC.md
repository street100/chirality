---
element: E288
slug: hbufs-16-bit-stores-proven
title: **Hbuf's 16-bit stores proven in range**
design: arcs/parts/memory-discipline-M14.md
status: audited
updated: 2026-11-08
---

# E288 SPEC: **Hbuf's 16-bit stores proven in range**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/memory-discipline-M14.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `3d7f011d`. `git diff --stat dfe84d03 HEAD -- lib prog bin tools/test` is
empty, so every `lib/`, `prog/` and `tools/test/` line the design's audit re-read at `dfe84d03`
still holds. Every such line below was read by `git show HEAD:`, since the shared working tree
carries other lanes' uncommitted edits. The probes in §2 ran on `HEAD`'s `bin/chirality-bin`,
sha256 `2de4de90b5a1…` (the binary the design's audit probed), over a `git archive` of `bin`,
`lib`, `prog` and `tools/test/samples/e259` at `HEAD` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e288s/`
(sources in its `p/`, the edited `buf.chiral` and `loader.chiral` of §3 in its `ed/`), each a
single `bin/chirality check`. No program was run and nothing was built.
`pack.py E288 --spec --start` wrote this file's scaffold and moved the roster cell
(`docs/arcs/memory-discipline-arc.md:208`) from `minted` to `specced`.

## 1. Deliverable

- **After this runs:** a value stored into an `Hbuf` slot, by `hbuf-put` or as the fill of
  `hbuf-new` or `hbuf-grow`, is proven at compile time to lie in `[0, 65536)`, so `(hbuf-put s 2
  b 0 65536)`, a put of `-1`, a fill of 70000 and a grow fill of `-5`, each of which checks at
  `HEAD` (design probes t1 to t5; §2 P1), are refused `load: cannot prove refinement`;
  `hbuf-get` and `harr-get` return that range, so a slot copied to a slot and a frozen slot
  written back check; the loader pins all five at the narrowed type, so each of today's
  declarations, written inline, is refused as a lie on its name; `hbuf-grow` runs under a row
  that reddens on a wrong result. Emission is unchanged: the refinement erases.
- **Chosen shape:** Shape A of the design (§4, called at §5): the five seats at
  `(refine I64 (>= 0) (< 65536))` in `lib/memory/buf.chiral`; a closed loader term
  `lxb-half` and four `lxb-hb-*` rows in the form of `E84`'s `lxb-byte` and `lxb-bb-*`
  (`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md:290-296`), `harr-get`'s
  row edited in place; `lxb-nb-*` kept defined (design §5 question 2); W3H masked
  `(band x 65535)` under `E275` (question 5, 6). The gate's home, which question 8 left to
  this SPEC, is a phase of its own, Phase 84 (§2).
- **Non-goals:**
  - A signed slot, a signed put, or `movsx` (design Shape B, question 1, question 7). A signed
    writer masks under `E275` and reads through `sx16` (`buf.chiral:74`).
  - Moving the slot to `Bits 16` (Shape D, question 3): no element admits width 16.
  - Run rows for `hbuf-snapshot` and `hbuf-from-arr`: PRB-168's other half, owned by `E259`
    (`records/lenses/problems.md:2341`, its `owner:` line).
  - An effectful length at `hbuf-new` and `hbuf-grow`: PRB-147, `E277` (question 9).
  - Any change to `Bbuf`: `E84` step 1.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the five seats, `lib/memory/buf.chiral:50-53`, `:56`; the header `:6` | five seats and the header, 6 lines | each seat is the last `I64` before `(Hbuf s n)`, `Unit` or the closing parens, on one line per extern. Each edit is in place, so no line of `buf.chiral` moves; `E84` step 1 edits `:7` and `:59-62` in place (`E84` SPEC `:288-289`), so neither element moves the other's `buf.chiral` numbers. The six replacements, each matching once, were applied to a scratch copy (`ed/buf.chiral`) | agrees |
| the loader rows, `lib/module/loader.chiral:552-560`, `:578-581`, `:587` | `lxb-half` and four `lxb-hb-*` (about 9 lines), five `cond` rows in place | `lxb-nb-*` take the carrier as a `Str` and hold the slot value as `lxb-i64` at four positions: `lxb-nb-new`'s fill is the domain of `lxb-ps 2` (`:554`), `lxb-nb-put`'s value the domain of `lxb-ps 4` (`:556`), `lxb-nb-get`'s result the codomain of `lxb-ps 3` (`:558`), `lxb-nb-grow`'s fill the domain of `lxb-ps 4` (`:560`); every other `lxb-i64` there is the erased `(0 n I64)` binder and stays. `harr-get`'s row is its own literal, its last `lxb-i64` the result (`:587`). `lxb-half` is closed (no `t-var`), so it reads the same under every binder depth, as `lxb-byte` does. `E84`'s `lxb-bb-*` are bare `Term`s used as `(some lxb-bb-put)` (`E84` SPEC `:294-296`); `lxb-hb-*` take the same form. Placed before `(def buf-fixed-ty` (`:561`): 3 comment lines and 5 defs, 8 lines added, every loader line from `:561` down moving by 8 | constrains: the block's anchor is the `(def buf-fixed-ty` line, re-taken by text (§3) |
| the trust root, `load-extern-buf`, `loader.chiral:614-625` | the loader refuses `memory/buf` at any type but its literal | `conv 0` of the declared type against the literal (`:619`). P6: `HEAD`'s binary over a scratch `lib/` holding §3's `buf.chiral` alone refuses `memory/buf` as `a buffer operation must be declared at its fixed type: hbuf-new`, the first narrowed name declared. So `buf.chiral` and `loader.chiral` change in one commit, every `memory/buf` root loads only under a compiler holding the new literals, and each mutant edits both files (design question 8) | agrees; constrains the mutants |
| the compiler's closure | the loader is in it; nothing in it imports `memory/buf` | `git grep '"memory/buf"'` over `lib`, `prog` and `tools` at `HEAD` lists 39 roots, every one under `tools/test/samples/e259/`; no compiler module and no `prog/` root imports it. So C1, built by the base binary from the new source, loads (its old loader never meets the narrowed `buf.chiral`) | agrees |
| the gate's home, design §5 question 8 | Phase 61 with per-mutant root resolution, or a phase of its own as `E84`'s Phase 80 | Phase 61's front end resolves each root once because no mutant of its fourteen edits `memory/buf` (`tools/test/region-buffer.sh:11-15`, `:79-83`), and its judge reads one `fx` blob per root for every compiler. Per-mutant resolution there means a second blob path through `region-buffer.sh` and `prog/gate-region-buffer.chiral` for five mutants out of nineteen, reshaping `E259`'s gate to carry another element's rows. A phase of its own carries the paired edit in its own front end, keeps Phase 61's one-blob form untouched, and is the form `E84` took for the same change on `Bbuf` (`E84` SPEC `:301-307`) and `E276` for its kernel rows (`E276` SPEC `:268-274`). `records/author-calls.md:545-546` rule every gate native | constrains: Phase 84, `tools/test/hbuf-range.sh` with `prog/gate-hbuf-range.chiral`, samples under `tools/test/samples/e288/`; the W3H mask stays in Phase 61's fixture |
| the phase number, `tools/test/run-tests.sh:356-359` | none | registered at `HEAD`: 61 the highest (`:415`); the working file adds `run_phase 46`, uncommitted. Claimed in `docs/elements/specs/`: 62 to 83 (`E84` SPEC `:85`, `:1036`). `grep -rhoE '(run_phase\|Phase\|phase) (8[4-9]\|9[0-9])\b'` over `docs`, `records`, `tools`, `prog` and `.planning` finds nothing | constrains: Phase 84 |
| mutant labels | avoid MB1 to MB14 | Phase 61 uses `MB1` to `MB14` (`prog/gate-region-buffer.chiral:532`); `E84`'s Phase 80 uses `MB`, `MB2`, `MG`, `MN`, `MR1` to `MR3`, `MS0` to `MS2`, `MU`, `MC`, `MM`, `MA`, `MA2`, `MT`, `MJ1` to `MJ3`, `ML1`, `MC1`, `ME1` to `ME3` (`E84` SPEC `:841-864`); `E276` uses `MT1` to `MT5`. No `MH` label exists | constrains: `MH1` to `MH7`; rows `H`, `HL`, `HR`, `HN` |
| the run row for `hbuf-grow` (PRB-168's half) | a row reading the fill at slots 2 and 3 | `nb-hbuf-grow` copies `n` slots with `nb-hcopy` and fills `[n, m)` with `nb-hfill` (`lib/lowering/tal/bytes.chiral:944-954`); its copy call is one line (`:952`), matching once. A row that reads all four slots, two written before the grow and two filled by it, reddens on a wrong copy or a wrong fill; a mutant on `:952`'s count, the form of Phase 61's `MB7` on `nb-wcopy` (`region-buffer.sh:124-125`), is the run that shows it | constrains: HR3 reads slots 0 to 3; `MH6` |
| W3H, `tools/test/samples/e259/w3_hbuf_rmw.prog:18` | one mask | `(hbuf-put s n b i x)` matches once; the loop's listing probe A2 counts slot accesses only, `sget16=1 sput16=1` (`prog/gate-region-buffer.chiral:314`, `:333`), so an `and` in the loop moves no Phase 61 verdict. W3H's run row pins 0 B (`:307`), which a mask does not move | agrees |
| `E275`, the mask's rule | W3H waits on it (question 6) | the masked write is refused at `HEAD` (design s5, s13) | constrains: step 0 stops until `E275` reads `built` |
| records whose input moves | none named | Phase 58's `tools/test/samples/e39/corpus.tsv` holds each corpus root's blob hash (`E84` SPEC `:162-168`); none of its 38 roots imports `memory/buf` (each read at `HEAD`), so no record moves. Every `e259` root's blob holds `buf.chiral`'s text, but no suite record pins an `e259` blob hash | agrees |
| names | nothing said | `git grep` finds no `lxb-half`, `lxb-hb-`, `hbuf-range` or `samples/e288` under `lib`, `prog`, `tools` or `docs` outside the design and the ledger row | agrees |
| the build's sources | nothing said | as `E276` §2 measured (`E276` SPEC `:72`): the judge imports `runtime/proc` and `evidence/gate-judge`, which may carry foreign uncommitted edits | constrains: every build and suite run in a detached worktree of `HEAD` (§3) |

**Either landing order with `E84`.** Measured on the scratch copies in `ed/`, every needle and
re-taken line counted with `grep -cF`.

- **`E288` first.** `E84`'s step 0 re-takes, in `loader.chiral`, `((str-eq n "bbuf-put") (some
  (lxb-nb-put "Bbuf")))` (`:589`), `((str-eq n "bbuf-get") (some (lxb-nb-get "Bbuf")))`
  (`:590`), `(def buf-fixed-ty` (`:561`) and `(def load-extern-buf` (`:614`): each still matches
  once, each now 8 lower (`:597`, `:598`, `:569`, `:622`); `E84`'s in-place rows `:588` and
  `:591` move to `:596` and `:599`; `lxb-nb-*` at `:553-560` do not move. Its `buf.chiral`
  lines (`:59-62`, `:7`) and every other file it re-takes do not move. `E84` inserts "after
  `lxb-nb-grow`", which then places its block above this element's; either placement checks.
  `E84`'s mutant needles name `256`, `Bbuf` and `lxb-bb-*`, which this element writes nowhere.
- **`E84` first.** It inserts `lxb-byte` and `lxb-bb-*` after `:560` and edits `:588-591` in
  place, so this element's loader targets `:561`, `:578-581` and `:587` each move down by the
  line count of `E84`'s block, recorded at step 0; its `buf.chiral` lines do not move. Its
  `w3_bbuf_rmw.prog:18` rewrite is another file. Both elements append one line after the last
  `run_phase` line of `tools/test/run-tests.sh`, which step 0 re-takes by text.
- **Either order:** neither removes `lxb-nb-*`. `E84`'s MB, MB2 and MG restore
  `(lxb-nb-put "Bbuf")`, `(lxb-nb-new "Bbuf")` and `(lxb-nb-get "Bbuf")` (`E84` SPEC
  `:843-845`), and this element's MH1 to MH4 restore the four at `"Hbuf"`. Once both have
  built, no compiler code calls any `lxb-nb-*`; they stay as mutant restore text alone (§5).

**Probes, this run.** Each one `bin/chirality check` on the binary above; sources in `p/`.

| # | probe | result |
|---|---|---|
| P1 | §4's H1 to H4, the real `memory/buf` | each `OK`: the defect, as design t1 to t5 |
| P2 | §4's HL1 to HL5, each today's declaration written inline (the form of Phase 61's `l14_harr_get.prog`) | each `OK`: today's text is the literal today |
| P3 | §4's HR1 to HR3, the real `memory/buf` | each `OK`, so each source parses and checks at today's types; their literals are in range |
| P4 | H1 to H4 and HR1 to HR3 over stand-in externs `hs-*`, `hr-get` and a stand-in seal arm `hs-seal` at §3's types, each body in a def off `compile-main`'s reach | H1 to H4 `load: cannot prove refinement`; HR1, HR2, HR3 `OK` |
| P5 | P4's HR1 with `hs-get` returning `I64` (MH4's form); HR2 with `hr-get` returning `I64` (MH5's) | each `load: cannot prove refinement` |
| P6 | `memory/buf` imported over a scratch `lib/` holding §3's `buf.chiral` and `loader.chiral`, by `HEAD`'s binary | `load: a buffer operation must be declared at its fixed type: hbuf-new` |
| P7 | a root importing `prelude/prelude` and `module/loader` over P6's `lib/`, to check §3's loader literals (run at the audit, §6) | `OK`; the same root over `HEAD`'s `lib/` `OK`; over P6's `lib/` with `lxb-half`'s bound a bare `65536` in place of `(t-lit-i 65536)`, `load: type mismatch`, so the probe reads the new defs. It shows the literals well-typed, not that they agree with `buf.chiral`'s narrowed declarations: every Phase 61 and Phase 84 row importing `memory/buf` reads `jg-buf-type` under C1 if one disagrees |

**Constraints carried into §3:** both files in one commit; the loader block before
`(def buf-fixed-ty`, re-taken by text; in-place `buf.chiral` edits; Phase 84 with its own
front end resolving the `memory/buf` rows per mutant; labels `MH1` to `MH7`; HR3 over four
slots with `MH6` on `:952`; step 0 waits on `E275`; the build in a worktree of `HEAD`.

**Refusals:** none. The code admits Shape A as the design states it.

### Prior art

`records/findings.md` at `3d7f011d`: FD-159 (`:5247`) pins CWE-197 and the byte builder's
answer. The design's query (`store16|i32\.store|\bu16\b|\bi16\b|short\[\]|try_from`) finds no
store rule; nothing has been added since. Owed to one `research` run, an `FD` row, unpinned:
Wasm's `i32.store16`, Rust's `as u16` against `u16::try_from`, Zig's `@intCast` against
`@truncate`, and an Ada range subtype, each read for whether a narrowing store is checked,
explicit or silent. No line of this SPEC leans on them; the form is `E84`'s and the range is
the tree's own load (`lib/lowering/x64/mach.chiral:729`).

## 3. Change plan (ordered, commit-sized)

> Step 1 touches `lib/`, so it owes the build rule in [[working-discipline]]
> (`docs/definitions/working-discipline.md:15-72`): build-new, test, promote, generations from
> the same blob until two consecutive agree, a non-empty check before every `cmp`,
> `(ulimit -s unlimited; …)` on every build, a stop at `C4`. Step 1 touches no emission (a
> refinement erases to its base, `lib/lowering/compile-front.chiral:98`, cited at `E84` SPEC
> `:310`), so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is correct and is
> reported with sizes and the first differing char. Promote only on a green gate.

**Where the build happens.** Never in the shared working tree. Step 0 makes a detached
worktree of `HEAD` in the session scratchpad, `W`:

```
git -C /workspace/chirality worktree add --detach "$W" HEAD
```

Every edit, generation, gate run and suite run of step 1 happens under `W`. The landed commit
is built through a scratch index (step 1, *Land*). `git worktree remove "$W"` follows step 2.

**The check census**, used at step 1. Every root holding `^(def compile-main` under `W`'s
`lib/`, `prog/` and `tools/test/samples/`, less symlinks, compiled by the base binary at step 0
and by the candidate (`CHIRALITY_COMPILE`) at step 1; a root's record is its exit, its first
diagnostic line and its ELF's `sha256`. Predicted movers: H1 to H4 and HL1 to HL5 under
`tools/test/samples/e288/`, `OK` to refused (§4); `w3_hbuf_rmw.prog`'s ELF, which gains the
mask's `and`. No other verdict and no other ELF moves: the 39 `e259` roots that import
`memory/buf` load a new `buf.chiral` whose refinements erase, and the census of every
`hbuf-put`, `hbuf-new`, `hbuf-grow`, `hbuf-get` and `harr-get` call (design §2, re-taken at
its audit) needs one mask and no guard. Any other mover stops the build and is reported with
its first diagnostic or first differing byte.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Stop with nothing written on any miss:**
  - `docs/elements/ledger.md` reads `built` for `E259` and `E275`. On the promoted binary, a
    def taking a bare `I64` `v` and returning `(band v 65535)` at
    `(refine I64 (>= 0) (< 65536))` checks (design s13, refused at `HEAD`).
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `prog/gate-hbuf-range.chiral`, `tools/test/hbuf-range.sh` and `tools/test/samples/e288`
    prints nothing. Another lane's uncommitted edit in a text file of step 1's `L` does not
    stop the build; the land commits around it. At `3d7f011d` that is
    `tools/test/run-tests.sh` (a `run_phase 46` line for the untracked `peel-index.sh`).
    Record each such path.
  - Phase 84 is still free: no `run_phase 84` at `HEAD`, and none claimed by another element
    under `docs/elements/specs/` or proposed for another element in the session's dispatch
    queue (this SPEC claims it, and the queue names it for `E288`). If taken, use the next
    number that collides with nothing and say so.
  - No def of `lxb-half`, `lxb-hb-new`, `lxb-hb-put`, `lxb-hb-get` or `lxb-hb-grow` under
    `lib/`, `prog/` or `tools/`.
  - **Re-take the targets by text.** Each line below matches exactly once in `W`'s file
    (`grep -nF`); its number is recorded beside the `HEAD` number here, and a line that matches
    other than once stops the build. `buf.chiral`:
    `;   (Hbuf s n)   n 16-bit slots of I64, masked to the slot` (`:6`);
    `(< 576460752303423488))) I64 (Hbuf s n)))` (`:50`);
    `(Hbuf s n) (refine I64 (>= 0) (< n)) I64 Unit))` (`:51`);
    `(Hbuf s n) (refine I64 (>= 0) (< n)) I64))` (`:52`);
    `(Hbuf s n) I64 (Hbuf s m)))` (`:53`);
    `(Harr n) (refine I64 (>= 0) (< n)) I64))` (`:56`). `loader.chiral`:
    `(def buf-fixed-ty (-> Str (Maybe Term))` (`:561`);
    `((str-eq n "hbuf-new") (some (lxb-nb-new "Hbuf")))` (`:578`), and the `hbuf-put`,
    `hbuf-get` and `hbuf-grow` rows of the same form (`:579-581`);
    `(lxb-pw (lxb-t1 "Harr" 0) (lxb-pw (lxb-ix 1) lxb-i64)))))` (`:587`). `bytes.chiral`:
    `(t-seq (ti-call 9 "nb-hcopy" (cons 5 (cons 1 (cons 8 (cons 7 nil)))))` (`:952`).
    `w3_hbuf_rmw.prog`: `(hbuf-put s n b i x)` (`:18`). `run-tests.sh`: the last line beginning
    `run_phase ` (`:415` at `HEAD`). If `E84` step 1 landed first, the four loader targets read
    lower by its block's line count (§2) and the rest do not move; the build reports the
    numbers it found.
  - Make `W`. In `W`, write §4's twelve sources under `tools/test/samples/e288/` and check
    each on the base binary: every one `OK` (P1 to P3). A different verdict stops the build.
  - Run the check census under the base binary and keep its records.
  - Save the `gate-check` baseline in `W` at the base commit, and record `$BASE`, the commit
    `W` was made at.
- **Size:** 0 lines.

### Step 1: the range, the loader's literals, W3H's mask, Phase 84
- **Targets and change** (numbers at `HEAD`; use step 0's):
  - `lib/memory/buf.chiral`, each line edited in place, no line added; `H` below is
    `(refine I64 (>= 0) (< 65536))`:
    - `:6` reads `;   (Hbuf s n)   n 16-bit slots, each written and read 0 to 65535, proven`.
    - `:50`, `hbuf-new`: the fill seat, the `I64` before `(Hbuf s n)))`, reads `H`.
    - `:51`, `hbuf-put`: the value seat, the `I64` before `Unit))`, reads `H`.
    - `:52`, `hbuf-get`: the result, the last `I64`, reads `H`.
    - `:53`, `hbuf-grow`: the fill seat, the `I64` before `(Hbuf s m)))`, reads `H`.
    - `:56`, `harr-get`: the result, the last `I64`, reads `H`.
  - `lib/module/loader.chiral`, eight lines before `(def buf-fixed-ty` (`:561`):
    ```
    ; E288 (memory-discipline/M14): the Hbuf rows, lxb-nb-*'s text at "Hbuf" with the
    ; slot value at lxb-half, the range the zero-extending 16-bit load returns. lxb-nb-new,
    ; -put, -get and -grow stay: E84's MB, MB2 and MG and this element's MH1 to MH4 restore them.
    (def lxb-half Term (lxb-ref (s-ge) (t-lit-i 0) (s-lt) (t-lit-i 65536)))
    (def lxb-hb-new Term (lxb-rg (lxb-pw lxb-len (lxb-ps 2 lxb-half (lxb-t2 "Hbuf" 2 1)))))
    (def lxb-hb-put Term (lxb-rg (lxb-p0 lxb-i64 (lxb-pw (lxb-t2 "Hbuf" 1 0) (lxb-pw (lxb-ix 1) (lxb-ps 4 lxb-half lxb-unit))))))
    (def lxb-hb-get Term (lxb-rg (lxb-p0 lxb-i64 (lxb-pw (lxb-t2 "Hbuf" 1 0) (lxb-ps 3 (lxb-ix 1) lxb-half)))))
    (def lxb-hb-grow Term (lxb-rg (lxb-p0 lxb-i64 (lxb-pw (lxb-grow 0) (lxb-pw (lxb-t2 "Hbuf" 2 1) (lxb-ps 4 lxb-half (lxb-t2 "Hbuf" 4 2)))))))
    ```
    The comment reads the same in either landing order: `E84`'s SPEC names `MG` at `HEAD`, and
    this element's MH3 and MH4 restore `lxb-nb-grow` and `lxb-nb-get` (audit).
  - `lib/module/loader.chiral`, `:578-581` and `:587` edited in place:
    `((str-eq n "hbuf-new") (some lxb-hb-new))`, `((str-eq n "hbuf-put") (some lxb-hb-put))`,
    `((str-eq n "hbuf-get") (some lxb-hb-get))`, `((str-eq n "hbuf-grow") (some lxb-hb-grow))`;
    `harr-get`'s row with its last `lxb-i64` read as `lxb-half`:
    `((str-eq n "harr-get") (some (lxb-p0 lxb-i64 (lxb-pw (lxb-t1 "Harr" 0) (lxb-pw (lxb-ix 1) lxb-half)))))`.
  - `tools/test/samples/e259/w3_hbuf_rmw.prog:18`: `(hbuf-put s n b i x)` reads
    `(hbuf-put s n b i (band x 65535))`. `x` is 0 to 4095 by `step` (`:11-12`), so the value
    stored, W3H's 0 B and A2's counts do not move.
  - Phase 84: `prog/gate-hbuf-range.chiral`, new, a raw entry module on
    `lib/evidence/gate-judge.chiral`, its entry `gate-hbuf-range-main`, its header listing §4's
    rows and mutants; `tools/test/hbuf-range.sh`, new, its front end, the form of
    `tools/test/region-buffer.sh` (its `edit`, `blob`, `scratch` and `mutant`) with two changes:
    each mutant of MH1 to MH5 makes two edits in its scratch `lib/`, and the seven rows that
    import `memory/buf` are resolved again over that `lib/` (§4, *Form*); it hands the judge
    the paths HN reads and MH7's edited loader copy (§4); §4's twelve sources
    under `tools/test/samples/e288/`. `tools/test/run-tests.sh` gains, after the last
    `run_phase` line,
    `run_phase 84 "Hbuf's 16-bit stores proven in range (E288)" hbuf-range.sh`.
- **This is the one build step, and every piece rides in it.** `buf.chiral` without the
  loader refuses every `memory/buf` root (P6), the loader without `buf.chiral` the same in
  reverse, and W3H unmasked is refused once both are in (design s4), which reddens Phase 61.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
  Expected **`C1 == C2`**.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 84 green, every
  row `ok`, M0's red set empty and MH1 to MH7 pinned (§4). Phase 61 green with every row and
  every mutant's red set as step 0's baseline, W3H, A2, R-harr, B2, L8 to L14 and L23
  included. The check census moves only the predicted movers. The full suite matches step 0's
  baseline plus Phase 84. `tools/test/registration.sh` green with `hbuf-range.sh` dispatched;
  if its reach census moved, record it with `--record`, which appends to
  `records/census-readings.md`.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 84, Phase 61
  and the suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree.** `HEAD` moves under commits here (PRB-150), other lanes hold
  uncommitted edits, and the shared index may hold another lane's staged entries, so the commit
  is built through a scratch index from `HEAD`'s tree and this element's blobs. `G` is
  `git -C /workspace/chirality`; `T` a fresh scratch directory; `L` is
  `lib/memory/buf.chiral`, `lib/module/loader.chiral`, `bin/chirality-bin`,
  `tools/test/samples/e259/w3_hbuf_rmw.prog`, `prog/gate-hbuf-range.chiral`,
  `tools/test/hbuf-range.sh`, every file under `tools/test/samples/e288/`,
  `tools/test/run-tests.sh`, and `records/census-readings.md` if `--record` wrote it.
  1. `H=$($G rev-parse HEAD)`. `$G symbolic-ref -q HEAD` prints `refs/heads/master`, and
     `$G merge-base --is-ancestor "$BASE" "$H"` holds; otherwise report both shas, keep `W`,
     commit nothing.
  2. `$G diff --quiet "$BASE" "$H" -- lib prog bin tools/test records/census-readings.md`
     holds, else the build is stale: remake `W` at `$H` and redo steps 0 and 1. Holding, `W`'s
     copy of every path in `L` is `$H`'s plus this element's change.
  3. For each `F` in `L`: `$G diff --cached --quiet "$H" -- F` holds, and the shared tree's copy
     equals `$H`'s, is absent for a new path, or is a text file holding another lane's unstaged
     edit. A staged entry, a new path that exists, or a foreign edit to `bin/chirality-bin`
     stops the land: report the path, commit nothing.
  4. `b=$($G hash-object -w "$W/F")` per path, its mode the one `$G ls-tree "$H" -- F` prints,
     `100755` for `tools/test/hbuf-range.sh` and `100644` for the other new paths; then
     ```
     export GIT_INDEX_FILE="$T/index"
     $G read-tree "$H"
     $G update-index --add --cacheinfo "<mode>,<b>,<F>"     # once per F in L
     tree=$($G write-tree)
     unset GIT_INDEX_FILE
     c=$($G commit-tree "$tree" -p "$H" -F "$T/msg")
     ```
     For each path check 3 found carrying a foreign edit, `$G diff "$H" "$c" -- F >"$T/F.patch"`
     and `$G apply --check "$T/F.patch"`; a patch that does not apply stops the land with
     nothing moved: report the path and its hunks.
  5. `$G update-ref -m "E288" refs/heads/master "$c" "$H"`. The old value refuses the move if
     master is no longer `$H`; report both shas and write nothing else.
  6. For each `F` in `L`, the shared index takes `--cacheinfo "<mode>,<b>,<F>"`; a clean or
     absent path takes `W`'s copy; a path with a foreign edit takes `$G apply "$T/F.patch"`,
     so the other lane's edit stays, now on this element's change.
  7. `$G rev-parse HEAD^` is `$H`, `$G rev-parse refs/heads/master` is `$G rev-parse HEAD`,
     `$G diff --quiet HEAD --` over the clean and absent paths holds, and each foreign-edited
     path's `$G diff HEAD -- F` shows only that lane's hunks. A failure is reported with the
     commit's sha and master's; keep `W`, write nothing more.
- **Size:** S. Compiler source 19 lines over 2 files: `buf.chiral` 6 in place; `loader.chiral`
  8 added and 5 in place (measured on `ed/`). One fixture line. The gate about 210 lines of
  judge, 125 of front end, and twelve sources of 9 to 12 lines (about 120). One line of
  `run-tests.sh`. One commit. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md:541`, `E288` to `built`, its check rewritten from
  "Phase 61 rows" to Phase 84's rows and mutants with each red set as measured, and W3H's
  mask under Phase 61; the roster cell `memory-discipline/M14`
  (`docs/arcs/memory-discipline-arc.md:208`) to `built`; `records/lenses/problems.md`, each
  edited in place, no line added: PRB-142's `owner:` line (`:1998`) naming `E288` and Phase 84
  as closing the `Hbuf` half, its `state:` to `FIXED` only if `E84` reads `built`, and
  PRB-168's `owner:` line naming HR3 and `MH6` as closing the `hbuf-grow` half, and PRB-171's
  `state:` to `FIXED` with its `owner:` line naming HN and `MH7`; a row appended
  at the end of `records/memory-discipline.md` with the generations' sizes, the census's counts
  and the eight red sets.
- **Land:** step 1's land over these four files as `L`, commit 1 in place of `$BASE`, with
  check 2 dropped and check 4's blobs built from `$H`'s versions: each file is `$G show "$H:F"`
  with this step's edit made to it in `T`, hashed from `T`. At `3d7f011d` another lane holds
  an uncommitted edit in `records/lenses/problems.md`; check 3 admits it, check 4's patch
  carries the three PRBs' lines onto it, and check 6 takes `T`'s copy where it reads `W`'s, and check 7 confirms the other lane's hunks are what
  remains.
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion. Compiler source 19 lines over 2 files,
against design §6's about 20 over 2. The gate about 430 lines against §6's about 12 judge rows
and 5 mutants with about 7 sources; the difference is a phase of its own (front end and judge
scaffolding), five lie rows the design's one became, `MH6` with HR3, and HN with `MH7` (PRB-171, audit).

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 84 absent;
  `tools/test/hbuf-range.sh`, `prog/gate-hbuf-range.chiral` and `tools/test/samples/e288/`
  absent. On the base binary all twelve sources check `OK` (P1 to P3): H1 to H4 are the defect,
  HL1 to HL5 are today's literals. Phase 61 green. HN has no base: it is new with the gate.
- **Expected:** Phase 84 green on one line, every row `ok`, M0 empty, each mutant's red set as
  pinned. Phase 61 green, every red set as the baseline. Every other phase as the baseline.
- **Named phase:** 84,
  `run_phase 84 "Hbuf's 16-bit stores proven in range (E288)" hbuf-range.sh`.
- **Form:** every verdict is a row of `prog/gate-hbuf-range.chiral`, built by `judge_build`
  with the promoted binary and run as the front end's last command (`records/author-calls.md:545`,
  `:546`). Its import closure holds no `memory/` or `module/` module. The front end resolves
  each source into a blob over `lib:prog` with no `compile-main` appended, since each holds its
  own. HL1 to HL5 import `prelude/prelude` and `memory/seal`, which no mutant edits, so one blob
  serves every compiler. H1 to H4 and HR1 to HR3 import `memory/buf`, which MH1 to MH5 edit, so
  the front end resolves each of those seven over `lib/` for M0 and `MH6` and again over each of
  MH1 to MH5's scratch `lib/`, and hands the judge `cc`, `tmp`, `fx <row> <blob>` lines for the
  base blobs, `mfx <label> <row> <blob>` lines for each mutant's own, and
  `mut <label> <compiler> <base-src> <mut-src>` lines. The judge compiles each row with each
  compiler, a mutant's rows from its `mfx` blob where one is given and from the `fx` blob
  otherwise, as a child through `gj-run`, and reads exit, stderr and, for a run row, the ELF's
  exit and stdout. A mutant row compiled from a blob of another `lib/` would load
  `buf.chiral` against the other loader and read `jg-buf-type`: red for the wrong reason, which
  the per-mutant blobs exist to prevent. HN compiles nothing: the front end hands
  `src loader <path>` for `lib/module/loader.chiral` of the tree under test and one
  `src front <path>` for each of `tools/test/hbuf-range.sh` and, when it exists,
  `tools/test/byte-builder.sh` (`E84`'s Phase 80), and the judge reads each by `gj-read-path`
  and counts by `gj-count-from` (`lib/evidence/gate-judge.chiral:88`, `:372`).
- **The row sources.** H1 to H4 and HR1 to HR3 open with
  ```
  (import "prelude/prelude")
  (import "memory/buf")
  (import "ports/stdio")
  (def pr (=> I64 Unit) (lam (v) (put (str-cat (i64->str v) "\n"))))
  ```
  then their `compile-main` below. HL1 to HL5 are the form of Phase 61's
  `tools/test/samples/e259/l14_harr_get.prog`: `(import "prelude/prelude")`,
  `(import "memory/seal")`, the five carriers declared with no constructor as `l14:6-10`
  declares them, the row's one extern, then
  `(def compile-main (=> I64 I64) (lam (n) (seal I64 (row) (lam (s u) 0))))`. Each HL extern is
  `HEAD`'s `buf.chiral` line for its name, verbatim. `REF` is `load: cannot prove refinement`;
  `LIE n` is `a buffer operation must be declared at its fixed type: n`.

| row | file, `compile-main` or extern | route | verdict under M0 |
|---|---|---|---|
| H1 | `h1_put_65536.prog`: `(let (a (seal-harr 2 (row) (lam (s u) (let (b (hbuf-new s 2 0)) (case (hbuf-put s 2 b 0 65536) ((unit) b)))))) (case (pr (harr-get 2 a 0)) ((unit) 0)))` | the put seat, one past the top (class 5) | refused, exit 1, no output, stderr holds `REF` |
| H2 | `h2_put_neg.prog`: H1 with `-1` for `65536` | the put seat, below 0 | the same |
| H3 | `h3_new_fill.prog`: `(let (a (seal-harr 2 (row) (lam (s u) (hbuf-new s 2 70000)))) (case (pr (harr-get 2 a 0)) ((unit) 0)))` | `hbuf-new`'s fill | the same |
| H4 | `h4_grow_fill.prog`: `(let (a (seal-harr 4 (row) (lam (s u) (hbuf-grow s 2 4 (hbuf-new s 2 0) -5)))) (case (pr (harr-get 4 a 3)) ((unit) 0)))` | `hbuf-grow`'s fill | the same |
| HL1 | `hl1_put.prog`: `(extern hbuf-put      (=> (row (st s)) (0 s Region) (0 n I64) (Hbuf s n) (refine I64 (>= 0) (< n)) I64 Unit))` | the loader's `hbuf-put` literal | refused, exit 1, stderr holds `LIE hbuf-put` |
| HL2 | `hl2_new.prog`: `buf.chiral:50` at `HEAD` | `hbuf-new`'s literal | stderr holds `LIE hbuf-new` |
| HL3 | `hl3_grow.prog`: `buf.chiral:53` at `HEAD` | `hbuf-grow`'s literal | stderr holds `LIE hbuf-grow` |
| HL4 | `hl4_get.prog`: `buf.chiral:52` at `HEAD` | `hbuf-get`'s literal | stderr holds `LIE hbuf-get` |
| HL5 | `hl5_harr.prog`: `buf.chiral:56` at `HEAD` | `harr-get`'s literal | stderr holds `LIE harr-get` |
| HR1 | `hr1_copy.prog`: `(let (a (seal-harr 2 (row) (lam (s u) (let (b (hbuf-new s 2 0)) (case (hbuf-put s 2 b 0 65535) ((unit) (let (x (hbuf-get s 2 b 0)) (case (hbuf-put s 2 b 1 x) ((unit) b))))))))) (case (pr (harr-get 2 a 1)) ((unit) 0)))` | a slot copied to a slot, the read's range carried (design s12) | compiled; exit 0, stdout `65535\n` |
| HR2 | `hr2_writeback.prog`: `(let (a (seal-harr 2 (row) (lam (s u) (let (b (hbuf-new s 2 0)) (case (hbuf-put s 2 b 0 40000) ((unit) b)))))) (let (c (seal-harr 2 (row) (lam (s u) (let (b (hbuf-new s 2 7)) (case (hbuf-put s 2 b 1 (harr-get 2 a 0)) ((unit) b)))))) (case (pr (harr-get 2 c 0)) ((unit) (case (pr (harr-get 2 c 1)) ((unit) 0))))))` | a frozen slot written back (design s18) | compiled; exit 0, stdout `7\n40000\n` |
| HN | no source: `loader.chiral` and the front ends' text | the restore text a mutant needs is defined (PRB-171): for each `X` of `new`, `put`, `get`, `grow`, if any front end holds `(lxb-nb-X "`, the loader holds `(def lxb-nb-X (-> Str Term)` exactly once; and `hbuf-range.sh` holds all four restores, so the row cannot pass by reading no front end | `ok`; a miss reads red naming `X` and the front end that restores it |
| HR3 | `hr3_grow.prog`: `(let (a (seal-harr 4 (row) (lam (s u) (let (b (hbuf-new s 2 7)) (case (hbuf-put s 2 b 0 1) ((unit) (hbuf-grow s 2 4 b 65535))))))) (case (pr (harr-get 4 a 0)) ((unit) (case (pr (harr-get 4 a 1)) ((unit) (case (pr (harr-get 4 a 2)) ((unit) (case (pr (harr-get 4 a 3)) ((unit) 0)))))))))` | `hbuf-grow` run: slot 0 written, slot 1 the old fill, slots 2 and 3 the new fill at the top of the range (PRB-168) | compiled; exit 0, stdout `1\n7\n65535\n65535\n` |

Each `compile-main` above is `(def compile-main (=> I64 I64) (lam (n) …))` around the text
shown, which is the text P1, P3 and P4 checked, compared character for character with `p/`. HR1 binds the read with `let`
before the put, the form design s12 admits. The HL rows declare only their subject, so the
loader refuses on it first (design audit, probes o1 and o3).

**The mutants.** Each is a literal patch in a scratch `lib/` through the front end's `edit`,
refused unless its needle occurs once and the file changed (`tools/test/region-buffer.sh:59-67`);
a refused edit hands in the base source as the mutant's own, which the judge reads red. A
compiler is built from `prog/compiler.prog` over that `lib/` by `$CC`, and the judge runs it
over every row. MH1 to MH5 each make two edits, `buf.chiral` and `loader.chiral`; a mutant
whose second edit is refused is refused whole. MH7 edits a scratch copy of `loader.chiral` and
builds no compiler: the judge reads HN over that copy alone. MH1 to MH5 each only admit more, and nothing in the
compiler's closure imports `memory/buf` (§2), so each compiler builds. The judge asserts each
mutant compiler differs from `cc` and its source from the base, runs M0 green on every row, and
pins each mutant's FULL red set. A row reads red when its verdict differs from its M0 line: a
refusal row that compiles or refuses with another line, a run row that is refused or prints
other output. A mutant whose red set is empty fails the phase. The front end builds six mutant
compilers, serially. The predictions are reasoned from §3's code and P4, P5; the first green
run records each set, and a set that differs is reported with each row's cause before it is
pinned.

| mutant | edits (needle → replacement) | breaks | predicted red set |
|---|---|---|---|
| M0 | none | nothing | empty |
| MH1 | `buf.chiral`: `(Hbuf s n) (refine I64 (>= 0) (< n)) (refine I64 (>= 0) (< 65536)) Unit))` → `(Hbuf s n) (refine I64 (>= 0) (< n)) I64 Unit))`; `loader.chiral`: `((str-eq n "hbuf-put") (some lxb-hb-put))` → `((str-eq n "hbuf-put") (some (lxb-nb-put "Hbuf")))` | the put seat (class 5) | H1, H2 compile; HL1 compiles |
| MH2 | `buf.chiral`: `(refine I64 (>= 0) (< 65536)) (Hbuf s n)))` → `I64 (Hbuf s n)))`; `loader.chiral`: `((str-eq n "hbuf-new") (some lxb-hb-new))` → `((str-eq n "hbuf-new") (some (lxb-nb-new "Hbuf")))` | `hbuf-new`'s fill | H3, HL2 compile |
| MH3 | `buf.chiral`: `(refine I64 (>= 0) (< 65536)) (Hbuf s m)))` → `I64 (Hbuf s m)))`; `loader.chiral`: `((str-eq n "hbuf-grow") (some lxb-hb-grow))` → `((str-eq n "hbuf-grow") (some (lxb-nb-grow "Hbuf")))` | `hbuf-grow`'s fill | H4, HL3 compile |
| MH4 | `buf.chiral`: `(Hbuf s n) (refine I64 (>= 0) (< n)) (refine I64 (>= 0) (< 65536))))` → `(Hbuf s n) (refine I64 (>= 0) (< n)) I64))`; `loader.chiral`: `((str-eq n "hbuf-get") (some lxb-hb-get))` → `((str-eq n "hbuf-get") (some (lxb-nb-get "Hbuf")))` | `hbuf-get`'s result (design question 4) | HR1 refused `REF` (P5); HL4 compiles |
| MH5 | `buf.chiral`: `(Harr n) (refine I64 (>= 0) (< n)) (refine I64 (>= 0) (< 65536))))` → `(Harr n) (refine I64 (>= 0) (< n)) I64))`; `loader.chiral`: `(lxb-pw (lxb-t1 "Harr" 0) (lxb-pw (lxb-ix 1) lxb-half)))))` → `(lxb-pw (lxb-t1 "Harr" 0) (lxb-pw (lxb-ix 1) lxb-i64)))))` | `harr-get`'s result | HR2 refused `REF` (P5); HL5 compiles |
| MH7 | `loader.chiral` (a scratch copy, read by HN alone): `(def lxb-nb-get (-> Str Term)` → `(def lxb-nb-got (-> Str Term)` | a restore text deleted under its mutants (PRB-171) | HN, naming `get` and `hbuf-range.sh` |
| MH6 | `bytes.chiral`: `(t-seq (ti-call 9 "nb-hcopy" (cons 5 (cons 1 (cons 8 (cons 7 nil)))))` → `(t-seq (ti-call 9 "nb-hcopy" (cons 5 (cons 1 (cons 8 (cons 8 nil)))))` | `hbuf-grow` copies no slot (PRB-168) | HR3 prints `0\n0\n65535\n65535\n`: slots 0 and 1 are the fresh cell's zeros (`E255`) |

Every needle was counted once in `ed/` (§2), the `buf.chiral` and `loader.chiral` needles on
§3's text and `MH6`'s at `HEAD` (`bytes.chiral:952`); `MH7`'s once in §3's text and in either
landing order (audit). No mutant reddens another seat's rows:
each restores one literal and one seat, and the other four stay narrowed. A mutant that edited
`buf.chiral` alone would redden every `memory/buf` row as `jg-buf-type` and prove nothing about
the seat; the HL rows are what show the loader's half, since no row importing `memory/buf` can
tell a loader that pins the narrowed literal from one that pins whatever `buf.chiral` says.

- **Done when:** Phase 84 is green with M0 empty and MH1 to MH7 pinned, each red set as
  predicted or reported; Phase 61 is green with its baseline red sets; the check census moves
  only the predicted movers; the registration witness is green; and the suite otherwise matches
  the step 0 baseline, under the candidate and again under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A signed slot, a proven signed put, and `movsx`: design Shape B, questions 1 and 7. A
    signed writer masks under `E275`; a caller wanting the signed range proven guards first.
  - `Bits 16` at the slot: design question 3. No element admits width 16 (`E245` SPEC
    `:155`; `E247` adds 32), and moving the slot to it has no row: a hole, for the session.
  - Run rows for `hbuf-snapshot` and `hbuf-from-arr`: PRB-168's other half, `E259`
    (`memory-discipline/M8`).
  - An effectful length at `hbuf-new` and `hbuf-grow`: PRB-147, `E277`.
  - The prior-art sources unpinned in §2: one `research` run, an `FD` row.
  - P7 checked the loader literals well-typed at the audit; their agreement with `buf.chiral`
    is measured only by the build's `memory/buf` rows.
- **Follow-on:** `E84`, in either order (§2): whichever lands second re-takes its loader lines
  by text at its step 0, and the second to land extends the comment over `lxb-nb-*` to name all
  the mutants that restore them. Once both have built, `lxb-nb-new`, `-put`, `-get` and `-grow`
  have no caller in the compiler and are kept only as the restore text of `E84`'s MB, MB2, MG
  and this element's MH1 to MH4; a cleanup that deletes them rewrites all seven mutants in the
  same commit. HN names that coupling (PRB-171): a cleanup that deletes one while a front end
  restores it reads red with the name.
- **Related:** [[arcs/memory-discipline-arc]], [[arcs/parts/memory-discipline-M14]],
  [[arcs/parts/memory-discipline-M8]], `E84`, `E245`, `E247`, `E255`, `E259`, `E275`, `E276`,
  `E277`, `records/lenses/problems.md` PRB-142, PRB-147, PRB-150, PRB-168,
  [[banks/attack-position]], [[banks/memory]], FD-159.

## 6. SPEC audit, 2026-11-08

`pipeline-audit`, SPEC level, read at `HEAD` `0ca40012`; `git diff --stat 3d7f011d HEAD -- lib
prog bin tools/test` is empty, so every line this SPEC read at `3d7f011d` holds. Every file was
read by `git show HEAD:`. Probes on `HEAD`'s `bin/chirality-bin` (sha256 `2de4de90b5a1…`) over
a `git archive` of `HEAD` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e288a/`,
each one `bin/chirality check`; no program run, nothing built.

**Verdict: PASS.**

**Checked and holding.**

- Citation truth: every `lib/`, `prog/`, `tools/test/` line in §2 to §4 at `HEAD`
  (`buf.chiral:6`, `:50-53`, `:56`, `:74`; `loader.chiral:526-537`, `:552-561`, `:578-581`,
  `:587-591`, `:614-625`; `bytes.chiral:944-954`; `region-buffer.sh:11-15`, `:59-67`,
  `:79-83`, `:124-125`; `gate-region-buffer.chiral:307`, `:314`, `:333`, `:532`;
  `run-tests.sh:356-359`, `:415`; `compile-front.chiral:98`; `mach.chiral:729`;
  `w3_hbuf_rmw.prog:11-12`, `:18`), and the docs cited (`E84` SPEC `:85`, `:162-168`,
  `:288-296`, `:301-310`, `:843-845`, `:1036`; `E276` SPEC `:72`, `:268-274`; `E245` SPEC
  `:155`; `author-calls.md:545-546`; `findings.md:5247`; `ledger.md:541`; the arc's `:208`;
  `problems.md:1998`). `lxb-half` is `lxb-len`'s form with the bound `(t-lit-i 65536)` for
  `lxb-cap` (`loader.chiral:527-530`), as `E84`'s `lxb-byte` is.
- Step 1 applied by script to `HEAD`'s files: each of the six `buf.chiral` and six
  `loader.chiral` replacements matched once; 6 lines in place, 8 added, 5 in place, 19 lines;
  the result byte-identical to the SPEC run's `ed/`.
- Both landing orders, simulated with `E84` step 1's loader text (its five defs after
  `lxb-nb-grow`, `:588-591` in place). `E288` first: `E84`'s re-takes `:589`, `:590`, `:561`,
  `:614` each match once at `:597`, `:598`, `:569`, `:622`, its rows `:588`, `:591` at `:596`,
  `:599`, and its edits apply. `E84` first: every `E288` replacement applies, the loader
  targets 5 lower (`:561` to `:566` before the insert). Neither element's mutant needles meet
  the other's text.
- Every mutant needle counted once: MH1 to MH5 on §3's text, MH6 at `HEAD`, MH7 in §3's text
  and in both orders.
- The predicted red sets, reasoned from the seats: each of MH1 to MH5 restores one seat and
  one literal; HR1 is the only row reading `hbuf-get`'s range, HR2 the only one putting
  `harr-get`'s; MH6 zeroes `nb-hcopy`'s count register (`ti-const 8 0`, `bytes.chiral:951`),
  so slots 0 and 1 stay `E255`'s fresh zeros and the fill from `n` is untouched.
- The twelve sources, rebuilt from §4's table and `HEAD`'s `buf.chiral` lines, equal the SPEC
  run's `p/` modulo whitespace; HL1's quoted text is `buf.chiral:51`. On `HEAD` each checks
  `OK` (P1 to P3). P6 reproduced: `a buffer operation must be declared at its fixed type:
  hbuf-new`.
- Phase 84 against every SPEC under `docs/elements/specs/` at `HEAD`: `run_phase` claims run
  62 to 83 (`E262` 62, `E82` 63, … `E286` 83), 84 only by this SPEC; nothing under `docs`,
  `records`, `tools`, `prog` or `lib` names 84 to 99 but this element. The last `^run_phase `
  line is `run-tests.sh:415`.
- The land step against `E276` SPEC `:289-333`: the same seven checks, the same scratch index,
  `commit-tree`, `update-ref` with the old value, and patch carry for foreign edits.
- The census claims: `git grep '"memory/buf"'` at `HEAD` lists 39 roots, all under
  `tools/test/samples/e259/`; none of `corpus.tsv`'s 38 roots imports it. Phase 61's
  L9 to L13 and L23 declare `hbuf-new` at today's text after their subject; they keep their
  verdict because the loader refuses in declaration order (design probes o1, o3).

**FIXes made in place.**

1. PRB-171, asked by the session: row HN and text mutant MH7 added (§4 table, *Form*,
   mutants, *Done when*; §3 step 1 and size; step 2 sets PRB-171 `FIXED`; §5 follow-on). HN
   reads `loader.chiral` and every front end that restores an `lxb-nb-*` (this phase's, and
   Phase 80's when present) and requires each restored def present once; MH7 renames
   `lxb-nb-get`'s def in a scratch copy and must redden HN alone.
2. P7, asked by the session: run. The new loader literals type-check (`OK` over a scratch
   `lib/` holding §3's `buf.chiral` and `loader.chiral`); a negative control with a bare
   `65536` reads `load: type mismatch`. No memory cap was raised: the light run's
   `can't allocate arena` is the arena's address reservation, refused under `ulimit -v` at
   3, 6, 12 and 40 GB alike. Every probe here ran with no address cap, its resident size
   watched and capped at 2.5 to 3 GB; none came near it. §2's P7 row and §5 rewritten.
3. The loader comment's third line named only `-put` and `-grow` and `E84`'s MB, MB2: MG is in
   `E84`'s SPEC at `HEAD`, and MH3 and MH4 restore `-grow` and `-get`. It now names all four
   and all seven mutants, one text for either order.
4. Step 0's Phase 84 check would have stopped on this SPEC's own claim and the queue's entry
   for `E288`; it now asks for a claim by another element, and names the queue without the
   agent-tier path.
5. §1's PRB-168 owner citation `:2331` (the heading) to `:2341`, the `owner:` line.
6. "Each mutant only admits more" held for MH1 to MH5, not MH6; scoped.
7. Step 2's land took `W`'s copy at check 6 though it builds from `T`; it now says `T`. Its
   red-set count is eight with MH7.

**FLAGs:** none.

**Holes, for the session to row.**

- `bin/chirality check` cannot run under any `ulimit -v` up to 40 GB: the arena reserves its
  address space first. A light run that caps memory by address space refuses every check, not
  only P7's; resident size is the bound that works.
- No probe short of a build shows a hand-built loader literal agreeing with the elaborated
  declaration it pins: P7 shows the literal well-typed only. `E84` and this element both meet
  it at C1.
