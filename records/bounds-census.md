# The bounds census: every str-sub and bslice call shown in range before E176's trap

`E314` (`docs/elements/specs/E314-guard-audit-SPEC.md`, design
`docs/arcs/parts/diagnostics-L6.md`). Every `str-sub` and `bslice` call in `lib/`
and `prog/` carries a committed verdict on its three bounds (start `0 <= i`,
order `i <= j`, end `j <= len s`). The tool is `tools/bounds-census/census.py`,
its hand verdicts `tools/bounds-census/verdicts.tsv`, its table
`tools/bounds-census/census.tsv`, whose first line names the `lib` and `prog`
tree ids it read. Phase 116 (`tools/test/guard-audit.sh`,
`prog/gate-guard-audit.chiral`) reads this file's `census counts:` line and the
two `census mutant` lines.

Re-run, one contained job:
`tools/contain/contain.sh -m 1024 -t 900 -- python3 -I tools/bounds-census/census.py <git archive of lib and prog> --tsv out.tsv`.
Exit 0 every site classed and every verdict used, 1 a site with no verdict or a
verdict no site used, 2 a fixpoint that did not settle.

## The re-take, 2026-11-18

census counts: C1 80 C2 327 C3 26

Over the tree `E314` leaves on `cff2cee5`: `lib`
`09ec89e4b422c39518514637631d5b0049a3ba3f`, `prog`
`ccdd41525965e5895238f4e08dd78f5f94d5e2c2`, 433 sites (302 `str-sub`, 131
`bslice`), 784 invariant targets, the fixpoint settled at round 5, exit 0. Two
runs, `PYTHONHASHSEED` 1 and 2, each contained and one at a time (peaks 782 MB
and 781 MB under the 1024 MB cap), printed byte-identical tables.

The first re-take, over `7297844e` plus the step edits (`lib` `bc2b2f7a…`,
`prog` `57940837…`), read 424 sites, C1 80 C2 318 C3 26. Rebased onto
`cff2cee5`, nine sites are new and every one is C2 by the tool's path guards:
`cw-entry-of` in `lib/lowering/tal/crossing-wraps.chiral` (`E261`), `grs-get`,
`grs-all` and `grs-first-word` in `prog/gate-refine-seat.chiral` (`E279`),
`gsc-get`, `gsc-all` and `gsc-first-word` in `prog/gate-stuck-case.chiral`
(`E278`), and two in `gtf-fail-labels` in `prog/gate-test-floor.chiral`
(`E313`). No earlier row changed class or verdict; other rows moved only by line
number. The C3 set is the same 26.

census mutant A: exit 1, one unread site, `lib/protocol/wire.chiral:103` `e314-mut-a` `(str-sub s 0 3)`, listed C3 by no verdict (peak 781 MB)
census mutant B: exit 1, one unread site, `prog/gate-registration.chiral:411` `rg-ends?` `(str-sub s (- n k) n)` with the strict `and` restored (peak 782 MB)

| reach | C1 | C2 | C3 |
|---|---|---|---|
| compiler | 8 | 26 | 1 |
| program | 36 | 135 | 25 |
| gate | 6 | 146 | 0 |
| sample | 22 | 11 | 0 |
| unreached | 8 | 9 | 0 |

By mechanism: C1 74 by the tool, 6 by hand; C2 257 by the tool (path guards and
inferred caller invariants), 70 by hand; C3 26, all by hand. The 26 C3 rows are
`L5`'s two, owner `E176` step 3, and 24 owned by open scriba rows
(`docs/arcs/scriba-arc.md`, rows opened 2026-11-18): `scriba/S13` 2, `scriba/S14`
21, `scriba/S15` 1. RC1's allowed list therefore holds a non-empty second part,
and `E176` step 3 does not start on this table (SPEC §4 RC1).

**These tree ids are the working tree's.** They were computed from the files
(`census.py`'s `git_tree`, which reproduces `git rev-parse HEAD:lib` and
`HEAD:prog` on an unmodified tree: `37769889…`, `d21f8e02…` at step 1). RC3 reads
them as repository trees only once a commit holds exactly these `lib/` and
`prog/` files; before that commit RC3 is red by design. A commit that touches
`lib/` or `prog/` after it moves the ids and step 6 runs again.

## Step 1, 2026-11-18

Over `HEAD` `7297844e`, `lib` `37769889…`, `prog` `d21f8e02…`: 425 sites, 784
invariant targets, the fixpoint settled at round 5. Two runs, `PYTHONHASHSEED`
1 and 2, each contained and one at a time (peaks 782 MB and 783 MB), printed
byte-identical tables, exit 0. The class column equals the scratch census's
`final.tsv` row for row: C1 80, C2 295, C3 50. No row moved, so the scratch
census proved nothing through the unsound steps the tool's five fixes close
(the fixed depth, the fixpoint run to no change, the memo keyed on round
content, sorted walks, verdicts keyed on file, def, text and ordinal).

census mutant A at step 1: exit 1, one unread site, `lib/protocol/wire.chiral:98` `e314-mut-a` (peak 779 MB)
census mutant B at step 1: `rg-ends?`'s verdict removed from `verdicts.tsv`: exit 1, one unread site, `prog/gate-registration.chiral:411` `rg-ends?`; the tool does not prove a slice its strict-`and` sibling guards (peak 782 MB)

At step 1, by reach: compiler C1 8 C2 25 C3 1; program 36, 129, 33; gate 6,
127, 10; sample 22, 6, 5; unreached 8, 8, 1. The C3 families: cursor 23, data
14, strict-and 10, other-length 2, order-reliance 1.

## The worklist: the 50 C3 rows of step 1

Owner `closed` is a site repaired by `E314` and C1 or C2 at the re-take. The
step column is the SPEC's §3 step.

| site | def | family | step | outcome at the re-take | owner |
|---|---|---|---|---|---|
| `lib/evidence/pin-text.chiral:307` | `pt-dump-go` | data | 3 | C2 tool, path-guard | closed |
| `lib/lowering/tal/eval.chiral:72` | `bput-bytes` | data | 3 | C2 hand, caller-contract | closed |
| `lib/lowering/tal/eval.chiral:72` | `bput-bytes` | data | 3 | C2 hand, caller-contract | closed |
| `lib/prelude/string.chiral:17` | `str-starts-with` | other-length | E176 step 3 | C3 hand | E176 step 3 |
| `lib/protocol/apc.chiral:153` | `read-num` | data | 3 | C2 hand, caller-contract | closed |
| `lib/protocol/apc.chiral:162` | `dec-str` | data | 3 | C2 hand, guard | closed |
| `lib/protocol/apc.chiral:164` | `dec-bool` | data | 3 | C2 hand, guard | closed |
| `lib/protocol/apc.chiral:208` | `dec` | data | 3 | C2 hand, guard | closed |
| `lib/protocol/apc.chiral:286` | `dec-frame` | data | 3 | C2 tool, path-guard | closed |
| `lib/protocol/render.chiral:712` | `cursor-row-col` | cursor | 5 | C3 hand | scriba/S14 |
| `lib/protocol/wire.chiral:46` | `wsplit1` | data | 3 | C2 tool, path-guard | closed |
| `lib/protocol/wire.chiral:54` | `glob-iface` | data | 3 | C2 tool, path-guard | closed |
| `lib/protocol/wire.chiral:84` | `err-msg` | data | 3 | C2 tool, path-guard (the slice now reads its length as `m`) | closed |
| `prog/demo/wl-client.chiral:149` | `wl-path` | data | 4 | gone: the slice left the def, the caller moved to `str-starts-with` | E176 step 3 (β) |
| `prog/gate-i64-str.chiral:113` | `gi-exit-at` | strict-and | 2 | C2 tool, path-guard | closed |
| `prog/gate-pin.chiral:212` | `gp-cut` | data | 2 | C2 hand, guard | closed |
| `prog/gate-registration.chiral:411` | `rg-ends?` | strict-and | 2 | C2 tool, path-guard | closed |
| `prog/gate-registration.chiral:885` | `rg-top-prog?` | strict-and | 2 | C2 tool, path-guard | E176 step 3 (β) |
| `prog/gate-run-cgroup.chiral:145` | `grc-ends` | strict-and | 2 | C2 tool, path-guard | closed |
| `prog/gate-shamir-refresh.chiral:236` | `gsr-layout-ok` | strict-and | 2 | C2 tool, path-guard | closed |
| `prog/gate-shamir.chiral:187` | `gsh-layout-ok` | strict-and | 2 | C2 tool, path-guard | closed |
| `prog/gate-test-floor.chiral:121` | `gtf-exit-at` | strict-and | 2 | C2 tool, path-guard | closed |
| `prog/gate-test-floor.chiral:146` | `gtf-rej-line` | strict-and | 2 | C2 tool, path-guard | closed |
| `prog/gate-user-refusal.chiral:112` | `gur-own-key` | strict-and | 2 | C2 tool, path-guard | closed |
| `prog/resolve.prog:53` | `classify-line` | data | 4 | gone: the slice left the def, the caller moved to `str-starts-with` | E176 step 3 (β) |
| `prog/scriba/command-loop.chiral:477` | `str-trunc` | order-reliance | 4 | C3 hand | scriba/S15 |
| `prog/scriba/command-loop.chiral:612` | `apply-textobj` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/command-loop.chiral:614` | `apply-textobj` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/command-loop.chiral:615` | `apply-textobj` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/command-loop.chiral:615` | `apply-textobj` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/completion.chiral:10` | `complete-prefix` | other-length | E176 step 3 | C3 hand | E176 step 3 |
| `prog/scriba/mark-region.chiral:115` | `region-between` | cursor | 5 | C3 hand | scriba/S13 |
| `prog/scriba/mark-region.chiral:121` | `region-between` | cursor | 5 | C3 hand | scriba/S13 |
| `prog/scriba/sexp.chiral:385` | `sexp-newline-indent` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/sexp.chiral:392` | `sexp-newline-indent` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/sexp.chiral:477` | `sexp-electric-close` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/sexp.chiral:477` | `sexp-electric-close` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:802` | `flat-line-start` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:853` | `flat-insert` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:854` | `flat-insert` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:861` | `flat-delete-forward` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:861` | `flat-delete-forward` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:868` | `flat-delete-backward` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:868` | `flat-delete-backward` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:978` | `flat-toggle-case` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:979` | `flat-toggle-case` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:994` | `flat-join-line` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:1107` | `flat-replace-char` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/scriba/str-edit.chiral:1108` | `flat-replace-char` | cursor | 5 | C3 hand | scriba/S14 |
| `prog/shape-census.prog:111` | `ends` | strict-and | 4 | C2 tool, path-guard | closed |

**Resting on β.** `rg-top-prog?`'s slice and the two moved callers
(`classify-line`, `wl-path`) are in range only once `str-starts-with` is total,
which `E176` step 3's β makes it (E176 SPEC `:88`, `:210-212`). The tool's own
`str-starts-with` fact (`census.py`, `cond_facts`: a true `str-starts-with`
gives `len s >= len prefix`) rests on β the same way, so every C2 it proves
through that fact is owed to `E176` step 3 with them. Until then the two moved
callers over-read inside `str-starts-with`'s slice, `L5`'s allowed C3, silently,
as their open-coded slices did. If `E176` step 3 is split so the trap lands
without β, these sites are out of range under it and the re-take does not clear
step 3.

## Phase 116's function rows, silent binary

R0 reads the promoted binary as silent. R1 to R25 and R27 are green. Of the 24
mutants, 11 are killed as predicted (M10, M11, M13 to M17, M19, M20, M22,
M23) and 13 survive: M1 to M9, M18, M24, M25, M27. Each survivor's old body
answers as the new one on its witness, or differs only in bytes past the
buffer. They are gated and unproven (`records/author-calls.md:549`), owner
`E176` step 3, whose suite runs Phase 116 under a trapping R0 and requires every
mutant red. M18 was predicted red by the SPEC: its old `dec-frame` hands the
repaired `dec` an empty slice on every frame under four bytes, so its answer is
the new one; it moved to the survivors on the first run.

Two rows the SPEC lists are absent. R26, `wl-path`: no native build reaches it,
since `prog/demo/wl-client.chiral`'s `env-open` extern does not lower
(`no emitted label for entry compile-main … extern does not lower: env-open`);
its repair is the one-line move to `str-starts-with`, and the census row says so.
R28, `str-trunc`: its repair is under `prog/scriba`, held for the scriba lane as
`scriba/S15`.

## Step 5, the cursor reading

Every slice the census lists as `cursor` reads the point's offset in the
zipper's text and holds given `0 <= off <= len text` on entry; the reading is of
the producers of that offset.

Constructions (25 `(zipper (some …) …)`):

- `chat.chiral:52`: offset `(str-len full)` of `full`. Holds.
- `dispatch.chiral:84`: `sxd-move`, a motion's result, below. Holds given the motions.
- `dispatch.chiral:98`, `:102`: `sxd-edit`, the offset `o2` an `sx-edit` returns into its own text `t2`. Holds.
- `dispatch.chiral:141`, `:142`: `op-select-enclosing-form`, `e` and `o` of a span `sexp-select-span` found in `t`. Holds.
- `flook.chiral:80`, `:98`, `:127`, `:164`, `:202`: offset 0 or the listing's own path. Holds.
- `file-io.chiral:203`, `:260`: path `nil`, offset 0. Holds.
- `command-loop.chiral:335`: `zb-move`, below. Holds given the motions.
- `command-loop.chiral:542`: an empty focus seeded with `s`, offset `(str-len s)`. Holds.
- `command-loop.chiral:547`: `flat-insert` at `off`, offset `off + len s` in the longer text. Holds given `off`.
- `command-loop.chiral:575`: the named-mark jump `` `{c} ``, offset `moff` stored by `m{c}` at `:567` into an earlier text and moved by no edit. **Fails**: `ma` at 5 of `hello world`, `dd`, `` `a `` leaves 5 in an empty text. `scriba/S14`.
- `command-loop.chiral:580`: `flat-replace-char`, same length, same offset. Holds.
- `command-loop.chiral:589`: `f`/`F`/`t`/`T`, a scan within the line or `off` unchanged. Holds.
- `command-loop.chiral:617`: `apply-textobj`, `start` of `flat-textobj-range`, which returns `0 <= start <= end <= len` given `off` in range (word, quote and bracket arms read). Holds.
- `init-loader.chiral:273`, `:289`: `flat-delete-forward` and `-backward`, offsets `off` and `off - 1` in the shorter text, each behind its guard. Holds.
- `init-loader.chiral:532`: `flat-toggle-case`, same length, `flat-forward-char` clamps. Holds.
- `init-loader.chiral:551`: `flat-join-line`, the join offset `eol` below the new length. Holds.
- `zipper-bridge.chiral:60`: the text-zipper's own cursor encoded into its own text. Holds.

Motions (19, through `zb-move` `command-loop.chiral:328` and `sxd-move`
`dispatch.chiral:78`): `flat-forward-char` (min with `len`), `flat-backward-char`
(max with 0), `flat-beginning-of-line`, `flat-end-of-line`, `flat-next-line`,
`flat-previous-line` (line starts and ends, columns clamped by `min`),
`flat-forward-word`, `flat-backward-word`, `flat-end-of-word` (`skip-*` stop at
0 and at `len`; `flat-ws?` is false at `len`), `flat-first-non-blank`,
`flat-doc-top`, `flat-doc-bottom` (`skip-blank-fwd` stops at `len`),
`flat-match-bracket` (a scan result in `[0, len)` or `off`), `flat-para-fwd`,
`flat-para-back` (line starts or `len`), `sexp-next-sibling`,
`sexp-prev-sibling`, `sexp-next-toplevel`, `sexp-prev-toplevel` (`sx-walk-next`
returns `j < limit <= len`, `sx-walk-prev` a `j < off` or `off`). Each holds.

Other producers: `region-between` (`mark-region.chiral:106-123`) slices the
mark's snapshot text at point's offset in the current text. **Fails**: a mark at
0 of an empty buffer, `abc` inserted, the region taken slices `""` from 0 to 3.
`scriba/S13`. `flat-textobj-range` and `flat-line-end` hold as read above.
`lib/protocol/render.chiral:712`, `cursor-row-col`, is called from
`command-loop.chiral:347` and `:365` with the point's offset and rests on
`scriba/S14` with the scriba sites.

So no cursor site becomes C2 by hand: the 2 `region-between` sites rest on
`scriba/S13`, the other 21 cursor rows (20 in `prog/scriba`, `render.chiral:712`)
on `scriba/S14`. The SPEC counted 23 scriba cursor sites; the table holds 22 in
`prog/scriba` and one in `lib/protocol/render.chiral`.

## Open steps

| step | state | owner |
|---|---|---|
| `scriba/S13`, `region-between` | open | scriba lane |
| `scriba/S14`, the named-mark jump | open | scriba lane |
| `scriba/S15`, `str-trunc` below width one | open | scriba lane |
| the commit holding this table's `lib` and `prog` trees, so RC3 reads them | open | the orchestrator |
| step 6 again on the tree `E176` step 3 builds on, once the three scriba rows close and their sites are re-read | open | `E176` step 3's start |
| the 13 surviving function mutants killed under the trapping binary | owed | `E176` step 3 |
| `L5`'s two sites and β | owed | `E176` step 3 |
