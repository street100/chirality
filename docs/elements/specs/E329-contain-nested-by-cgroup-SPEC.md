---
element: E329
slug: contain-nested-by-cgroup
title: **A contained run knows it is nested from its cgroup**
design: arcs/parts/baseline-alignment-AL13.md
status: audited
updated: 2026-11-18
---

# E329 SPEC: **A contained run knows it is nested from its cgroup**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/baseline-alignment-AL13.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `tools/contain/contain.sh` execs its command in place
  whenever the caller's cgroup, the `0::` line of `/proc/self/cgroup`, lies under
  a `/chirality-contain-*` group, as it already does when `CHIRALITY_CONTAINED`
  is set. A judge's front-door child, spawned with an empty envp, therefore stays
  in the bounded group the judge's deadline kills. It never waits for admission
  and writes no `contain.sh:` line. `tools/test/test-floor.sh` and
  `tools/test/i64-str.sh` contain themselves. Phase 12 gains rows C1 and C2 and
  mutants M-NEST and M-ALL, which hold all of it.
- **Chosen shape:** Shape A, nesting read from the cgroup, plus the two harness
  lines and the header rewrite (design §5 "Chosen"). The ⚑ defaults of design §5
  are built as written: Phase 12 hosts the rows (Q3), both front ends contain
  themselves (Q4), no suite lock (Q5), and a nested call ignores `-t` (Q6).
- **Non-goals:**
  - a cap, admission or deadline of a nested run's own (design §5 Q2, and
    LXCGROUPV2:512-513);
  - carrying `CHIRALITY_CONTAINED` across the spawn (Shape B, Q1), and any
    `lib/` edit or promotion;
  - the seven shell phases whose bare runs capture a contain exit line (design
    §3, a named limit);
  - correcting AL11's and AL1's Q2 rationale (design §5 Q7). The `revisit` ran
    at `65e81420` (`records/baseline-alignment.md` BA-49) and amended both
    designs, so nothing of it is left to this element.

## 2. What the code forces

Read at HEAD `d3d0ff1c`. Re-read by the SPEC audit at HEAD `65e81420`, which
adds only BA-49's doc edits, so every cited target line holds. None of the four
target files carries a working-tree edit. The only lib, prog or tools edits from another session are
`tools/test/run-tests.sh` and the untracked `tools/test/peel-index.sh` and
`prog/gate-peel-index.chiral`. This element touches none of them, and §4 says
where they matter.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `tools/contain/contain.sh:71` | the cgroup test sits beside the variable test | `:71` is `[ -n "${CHIRALITY_CONTAINED:-}" ] && exec "$@"`. It runs after option parsing (`:62-69`) and before `refuse` (`:73-80`), the controller checks (`:82-88`) and admission (`:91-114`) | agrees. The new line goes directly after `:71`, so a nested run touches no controller file, makes no group and writes no line |
| `contain.sh:111-112`, `:78` | `-w 0` refuses at once with a refusal line | the refusal test at `:111` comes before the waiting line at `:112`. With `WAIT=0`, the first failed fit refuses through `:78` with `refusing to run uncontained` and exit 125, and writes no waiting line | agrees. C1 under M-NEST and C2 under the correct test both end there |
| `contain.sh:134-136` | no cgroup namespace, so the inner run reads its true path | `unshare --pid --fork --mount-proc --kill-child`: no `--cgroup`. The guide: without a cgroup namespace, `/proc/$PID/cgroup` "shows the complete path of the cgroup of a process" (LXCGROUPV2:3145-3146). Inside one, it is "restricted to cgroupns root" (LXCGROUPV2:3141), and the root is "the cgroup of the process at the time of creation" (LXCGROUPV2:3142-3143). The v2 entry is "always in the format \"0::$PATH\"" (LXCGROUPV2:297-298) | agrees (audit Q0, F1, F2) |
| `contain.sh:29-30`, `:40-45` | the header is rewritten to the measured cause | `:29-30` names the variable alone. `:40-45` blames compute time ("time does not") | constrains: the rewrite must not contain either mutant needle (§3 step 3), or the front end's `edit` refuses with "matched 2 time(s)" and the mutant row reads red. That is the safe direction, but it would be a broken gate |
| `bin/chirality:43` | unchanged | `[ -n "${CHIRALITY_CONTAINED:-}" ] \|\| exec contain.sh -m … -- bash bin/chirality "$@"`. An env-less call reaches contain, which now execs `bash bin/chirality` in place with the variable exported | agrees. One extra `bash` exec per child compile. C1 measured 79 ms end to end (audit §7) |
| every other caller of `contain.sh` | only the empty-envp spawners change | the new line fires only when `CHIRALITY_CONTAINED` is unset or empty and the caller's own cgroup lies under `/chirality-contain-*`. Only `:116` makes such a group, and its payload gets the variable (`:134`), which every descendant keeps unless its environment is cleared. `git grep` over `tools/`, `bin/`, `lib/`, `prog/` and `records/probes/` finds no `env -i`, no `unset` or `env -u` of the variable and no empty assignment. The tracked callers are `bin/chirality:43` and `run-tests.sh:45`, both started from outside or holding the variable. The session and every agent probe start at `0::/` (read by the SPEC audit), which no pattern anchored at `/chirality-contain-` matches. An unreadable `/proc/self/cgroup` gives `""` and the un-nested path, today's | agrees. The behaviour moves only for E241's children, whose envp is `[NULL]`, and of those only Phase 12's and Phase 71's reach the front door (design §7) |
| `tools/test/run-tests.sh:45` (HEAD, `git show`) | the self-containment idiom | `[ -n "${CHIRALITY_CONTAINED:-}" ] \|\| exec "$HERE/../contain/contain.sh" -- bash "$HERE/run-tests.sh" "$@"` after `HERE` (`:42`) | agrees. `test-floor.sh` takes it after `:37` and `i64-str.sh` after `:30`. Each re-exec runs the whole script again, so `i64-str.sh`'s `export CHIRALITY_NO_CACHE=1` (`:40`) still runs. Neither script reads stdin, so contain's `</dev/null` (`:136`) costs nothing |
| `tools/test/test-floor.sh:53-62`, `edit` | the label is parameterised | the refusal lines at `:57` and `:60` print `build M-ENV refused`, and the two M-ENV calls are at `:67-68` | constrains: `edit LABEL FILE NEEDLE REPLACEMENT`. The two M-ENV calls pass `M-ENV` |
| `test-floor.sh:80-91`, the inputs | the front end hands `contain-mutant <path>` | the keys are `chirality`, `compiler`, `stub`, `mutant-env`, `scratch`, `run`, `reject`, `punch` and `mode`. `gtf-get` (`prog/gate-test-floor.chiral:101-108`) takes the first line whose key matches | constrains a name only: `contain <path>`, `mutant-nest <path>` and `mutant-all <path>`, beside the existing `mutant-env`. An empty value reads red, as `mutant-env`'s does (`:645-646`) |
| `prog/gate-test-floor.chiral:610-618`, `gtf-s-rows`; `:694-708`, the entry | the rows go in Phase 12 | group 0 runs in every mode. `mode stub` (`:703-705`) runs group 0 alone, and that is how M-ENV's judge runs. M-ENV's inputs (`test-floor.sh:71-72`) hold no `contain` line, and its pin is the red set `S1 S2 ` exactly (`:656`). `gtf-groups` (`:670-692`) runs groups 1 to 3 in every mode but `stub`, and the mutants only under its `mode full` test (`:685-689`) | constrains: C1 and C2 cannot sit in group 0, or M-ENV's red set becomes `S1 S2 C1 C2` and M-ENV reads red. They form group 4 in `gtf-groups` after group 3, which `mode stub` never reaches (`:706-707`). The front ends only ever hand `full` or `stub`, so group 4 runs in every `mode full` run. M-NEST and M-ALL join the mutant list under the `mode full` test |
| `gate-test-floor.chiral:486-549`, `GtfMut` and `gtf-mut-row` | M-NEST and M-ALL join the mutants | `GtfMut` edits a fixture through `gj-edit` and re-runs a run, reject or punch row over the copy (`:539-541`). The contain copies are made by the front end, as M-ENV's judge is | constrains: the two get a row function of their own, `gtf-c-mut`. It copies `gtf-mut-row`'s base-green rule (`:529-530`) and joins the mutant list beside `gtf-menv` (`:688`) |
| `tools/test/guard-audit.sh:119`, `:128-129`; `tools/test/samples/e314/e314_gtf.prog:7` | not named | Phase 116 (E314) imports this judge as a module: `e314_gtf.prog` builds over `(import "gate-test-floor")` and calls `gtf-exit-at` and `gtf-rej-line` (rows R5, R6). Its mutants M5 and M6 edit a copy of the judge, and each needle is a whole body, `tools/test/samples/e314/mut/M5.new` and `M6.new`, refused unless it occurs once. The str-sub sites of this file are classed in `tools/bounds-census/census.tsv:243-250` against the pinned trees, so line shifts here move no census row | constrains: the new section must build as an import of `e314_gtf.prog`, and copies neither body. `gtf-cg`'s one `str-sub` is in range by construction, in E314's form: the length test nested before the slice, never inside an `and`. Step 3's gate reads Phase 116 |
| `lib/evidence/expect.chiral:171-172` | not named | "The `Obs` rendering below is diagnostics and nothing else", after E166 pinned an inverted comparison on a rendering | constrains: C1, C2 and both mutant verdicts are predicates over the `gj-ran` observations (exit code, stdout text, stderr text). They are never a substring of a rendered reason |
| `lib/evidence/gate-judge.chiral:76-79`, `:88-95`, `gj-read-path` | the judge reads its own cgroup | the read loops over chunks to EOF (`gj-read-chunks`), so a procfs file that stats at size 0 reads whole | agrees. `gtf-read "/proc/self/cgroup"` (`:119-123`) answers `""` on failure, and C1 reads that as red (§3 step 3) |
| `lib/lowering/tal/sys.chiral:2754-2758`, `lib/runtime/proc.chiral:41-42` | the bounded group is made under the caller's own | the bounded core takes "the run's own cgroup path" from `/proc/self/cgroup` "before any fork" | agrees. The child's path is the judge's path plus `/<bounded>`, and C1 tests exactly that prefix |
| the child's environment, `sys.chiral:2540-2544` | envp `[NULL]` | `nb-sys-execve` gets a one-cell zero envp | constrains: the child has no `PATH`, so C2 names `/usr/bin/unshare` (`command -v unshare` reads that path on this VM). `/bin/sh` and the shebang's `/usr/bin/env` already resolve today for every Phase 12 child |
| `prog/gate-registration.chiral:35-39`, G8; `:43-49`, G9 | the registration phase does not move | G8 reads non-comment lines of a run-set script that name a judge's basename. The new lines name `test-floor.sh`, `i64-str.sh` and `contain.sh`, and no judge (`gate-test-floor`, `gate-i64-str`). G9 counts `tools/test/*.sh`, and this element adds none. `tools/contain/` is outside `tools/test/` (`tools/README.md:12`) | agrees. The audit measured `registration: 25 passed, 0 failed` in a worktree of `65e81420` with steps 1 and 2 applied (peak 1613 MB) |
| `gate-test-floor.chiral:249-258`, KNOWN_RED pins | not named | the pins are `ran exit 3` (`:252`) and `did not build: load: effectful application at a pure seat` (`:255`), the payload's first line. Today contain's exit line comes last (design P3), so it was never the pinned line | agrees. No pin moves |

- **Constraints carried into §3:** C1 and C2 form group 4, out of `mode stub`'s
  reach, and M-NEST and M-ALL join the `mode full` mutant list. The new section
  builds as Phase 116's import, copies neither M5's nor M6's body, and guards
  `gtf-cg`'s slice. The mutant verdicts are predicates. The input keys are
  `contain`, `mutant-nest` and `mutant-all`. `edit` takes a label. The child
  names `/usr/bin/unshare`. `contain.sh`'s header must not hold a mutant needle.
- **Sizing:** about 105 lines against the design's 75. The judge's share is
  about 75 lines, not 45, because each verdict reads the observation and C1
  first reads the judge's own cgroup. Every other file is as the design sized it.
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

No step touches `lib/` or `prog/compiler.prog`'s blob. `prog/gate-test-floor.chiral`
is a judge, built from source on every run by `judge_build` with the promoted
binary, so it owes no generations. Pathspec every commit. Another session's
uncommitted `run-tests.sh` hunks are not this element's.

### Step 0: re-read and baseline
- Re-read every line cited in §2 on the base being built.
- Baseline on that base, each alone under
  `tools/contain/contain.sh -m 3072 -t 900`. Record the counts and the peak from
  contain's exit line. This run measured the same at `d3d0ff1c` under `-m 1024`:
  - Phase 12: `bash tools/test/test-floor.sh` read `test-floor: 45 passed,
    0 failed` in 77 s, peak 73 MB. The compiles left the group, so the peak is
    the judge alone.
  - Phase 71: `bash tools/test/i64-str.sh` read `i64-str: 12 passed, 0 failed`
    in 5 s, peak 425 MB.
  - Registration: `25 passed, 0 failed` at `7ca76a97` (that commit's message).
    Re-take it in a worktree of the base, because this tree's untracked
    `tools/test/peel-index.sh` reddens G2 and G7 until its `run_phase` line lands.
    The SPEC audit read 25/0 in a worktree of `65e81420`, 9 s, peak 1610 MB.
  - Phase 116: `bash tools/test/guard-audit.sh` read `guard-audit: 56 passed,
    0 failed` in 16 s, peak 667 MB (SPEC audit, `65e81420`). Its mutant needles
    `tools/test/samples/e314/mut/*.new` are on disk here and untracked,
    `.gitignore:25` (`*.new`), so in a fresh worktree all 24 mutants are refused
    and it reads 32 passed, 24 failed. Take it in this tree, or copy those files into
    the worktree first.
- After each run, `ls -d /sys/fs/cgroup/chirality-contain-*` lists nothing.

### Step 1: the cgroup test and the header
- **Target:** `tools/contain/contain.sh`, after `:71`, and the header at `:29-30`
  and `:40-45`.
- **Change:** one line after `:71`. It is the audit's measured line
  (`contain-A.sh` in the audit's scratch, design §7):

  ```
  case "$(sed -n 's/^0:://p' /proc/self/cgroup 2>/dev/null)" in /chirality-contain-*) export CHIRALITY_CONTAINED=1; exec "$@" ;; esac
  ```

  The `case` pattern is anchored at the path's start (audit fix 4). Header
  `:29-30` becomes the two signals. A nested call execs in place when
  `CHIRALITY_CONTAINED` is set, or when the caller's own cgroup lies under a
  contained group. The second covers a child spawned with an empty environment
  (E241's bounded run). The nested path exports the variable for its
  descendants. It is charged to the parent's cap and has no cap, admission,
  deadline or exit line of its own: no domain controller can be enabled below a
  group that holds a process (LXCGROUPV2:512-513). Header `:40-45` keeps the
  one-suite budget sentence. Its cause becomes the measured one: the 300 s reds
  of 2026-11-08 and PRB-223 were child compiles waiting for admission inside
  the judge's deadline, since the empty envp dropped the variable. One such
  compile takes about 2.8 s (design P5). The header names neither needle of
  step 3 verbatim. Check with `grep -cF` that each reads 1.
- **Gate at this commit:** Phases 12 and 71 alone at 3072 MB, each at its step
  0 count. Phase 12's peak rises because its compiles now stay in the group:
  the prediction was the judge plus one compile, 73 + 691 MB (design P5), and
  the SPEC audit read 743 MB with this line applied in a worktree of
  `65e81420`, 45 passed, 0 failed, in 70 s. The rise witnesses that the
  compiles stayed inside. Phase 71's peak does not move (423 MB against 425,
  12 passed, 0 failed), since its in-group subject build already sets it, so
  its peak witnesses nothing. No group remains after either run.
- **Size:** +1 code line, about 12 header lines changed. S.

### Step 2: the two front ends contain themselves
- **Target:** `tools/test/test-floor.sh` after `:37`, and
  `tools/test/i64-str.sh` after `:30`.
- **Change:** in each, a comment line and the idiom of `run-tests.sh:45`,
  re-exec'ing its own file:
  `[ -n "${CHIRALITY_CONTAINED:-}" ] || exec "$HERE/../contain/contain.sh" -- bash "$HERE/test-floor.sh" "$@"`
  (`i64-str.sh` for the second). Inside the suite the variable is set and the
  line does nothing.
- **Gate at this commit:** each script run bare, with no outer `contain.sh`,
  prints its step 0 count, then contain's exit line, a 3072 MB cap and
  `oom_kill=0`. The default cap is 3072, as the suite's is. Each also passes
  inside an outer `contain.sh -m 3072 -t 900` with no second exit line. No group
  remains. The SPEC audit ran both bare in a worktree of `65e81420` with steps 1
  and 2 applied: 45 passed, 0 failed, peak 743 MB, cap 3072; 12 passed,
  0 failed, peak 422 MB, cap 3072; `oom_kill=0` both.
- **Size:** +2 lines in each file. S.

### Step 3: Phase 12 rows C1 and C2, mutants M-NEST and M-ALL
One commit, `tools/test/test-floor.sh` and `prog/gate-test-floor.chiral`
together. The judge reads red without the front end's lines. The front end's
lines are inert without the judge.

**The front end, `tools/test/test-floor.sh`:**
- `edit` takes `LABEL` first. Its two refusal lines print `build $LABEL refused`.
  M-ENV's calls (`:67-68`) pass `M-ENV`.
- `CONTAIN="$REPO/tools/contain/contain.sh"`.
- M-NEST: `cp "$CONTAIN" "$S/contain-nest.sh"`, `chmod +x`, then
  `edit M-NEST "$S/contain-nest.sh" 'export CHIRALITY_CONTAINED=1; exec "$@" ;;' ';;'`.
  The arm matches and does nothing, so the cgroup test is gone and the
  un-nested path runs, which is HEAD's behaviour (audit C1: exit 125, 72 ms). On
  success `MNEST="$S/contain-nest.sh"`, else empty.
- M-ALL: the same copy to `contain-all.sh`, then
  `edit M-ALL "$S/contain-all.sh" 'in /chirality-contain-*)' 'in *)'`, so the
  test matches every path (audit's `contain-ALL.sh`). On success
  `MALL="$S/contain-all.sh"`, else empty.
- The input block (`:80-91`) gains `contain $CONTAIN`, `mutant-nest $MNEST` and
  `mutant-all $MALL`. The header comment (`:20-29`) gains the three keys.
- Each needle occurs once in `contain.sh` once step 1 has landed. In HEAD's
  numbering, `:71` has no `export`, `:134` has no `export … exec`, and `:96`
  reads `"$CG"/chirality-contain-*`, with no `in /` before it. The SPEC audit
  ran both edits, as written and through `edit`'s own text, on HEAD's
  `contain.sh` plus step 1's line: each matched once, and each copy passes
  `bash -n`.

**The judge, `prog/gate-test-floor.chiral`:** a new section between group 0
and M-ENV.
- `gtf-c-deadline`, `(dl-ms 60000)`.
- `gtf-c-sh`, the child script
  `exec "$0" -m 64 -r 99999999 -w 0 -- /bin/cat /proc/self/cgroup`. The reserve
  fits on no machine, so only the nested path can exit 0, and with `-w 0` the
  un-nested path refuses at once.
- `gtf-c-run (=> Str Bool GjRunR)`, given the contain path and a flag. The argv
  is `/bin/sh -c <gtf-c-sh> <contain>`. When the flag is true, it is prefixed by
  `/usr/bin/unshare --cgroup`. The run goes through `gj-run-argv` with
  `gtf-c-deadline` and `gr-none`.
- `gtf-cg (-> Str Str)`: the text after `0::` on the first line that starts with
  it, `""` when no line does. Its slice tests `(<=i 3 (str-len l))` in a `case`
  nested before the `str-sub`, E314's form (§2), so the site is in range by
  construction when E176's trap lands.
- The predicates. Each is over a `GjRunR`, and each answers false on any arm but
  `gj-ran`.
  - `gtf-c-nested self r`: exit 0, empty stderr, and `(gtf-cg stdout)` starts
    with `(str-cat self "/")`.
  - `gtf-c-refused r`: exit 125, empty stdout, and stderr contains
    `refusing to run uncontained` (`contain.sh:78`).
  - `gtf-c-at-root r`: exit 0 and `(gtf-cg stdout)` equals `/`.
  - `str-starts-with` and `str-contains` take their arguments in the orders
    used at `:228` and `:653`.
- **C1** `gtf-c1 contain self`. Red with "no contain line was handed in" on an
  empty `contain`. Red with "the judge could not read its own cgroup" on an
  empty `self`, since an empty `self` makes the prefix `/`, which matches every
  path. Otherwise green iff `gtf-c-nested`. Its red reason shows `gj-run-show`
  and the first line of stdout and of stderr.
- **C2** `gtf-c2 contain`. The same empty-input arm. Otherwise green iff
  `gtf-c-refused` over the run with the unshare flag. The guide says the child
  then reads `0::/` (LXCGROUPV2:3164-3169), which lies under no contained group.
- **`gtf-c-mut label what base mut-path unsh killed`.** Red with "no mutant was
  handed in: its edit was refused or the copy failed" on an empty path. Red
  with "its base row is not green, so a red mutant shows nothing" when the base
  row is red. Otherwise it runs `gtf-c-run mut-path unsh`, and it is killed,
  green, iff the predicate holds. A survivor reads red and shows the
  observation.
  - **M-NEST** = base C1, `unsh` false, killed iff `gtf-c-refused`.
  - **M-ALL** = base C2, `unsh` true, killed iff `gtf-c-at-root`.
- `self` is `(gtf-cg (gtf-read "/proc/self/cgroup"))`, read once in
  `gtf-groups`.
- `gtf-groups` gains group 4 after group 3, headed
  `group 4: the front door nested in the judge's group`. It holds C1 and C2 and
  is printed by `gtf-print`. It sits outside the `mode full` test, like groups
  1 to 3, and `mode stub` never reaches `gtf-groups`. The mutant list, under
  that test, becomes
  `fixture mutants ++ M-NEST, M-ALL ++ M-ENV`, and the tally line gains
  `nesting` between `punch` and `mutants`. `mode stub` is unchanged.
- The header (`:1-90`) gains the three input keys, a group 4 paragraph (C1 and
  C2 with their predicates), and M-NEST and M-ALL under the judge's own
  mutants, beside M-ENV. It names neither front-end needle and neither of
  M-ENV's needles, which are the `CHIRALITY_COMPILE=\"$3\" exec \"$0\" compile`
  family and must still occur once each in the source (`test-floor.sh:67-68`).
  The new code copies neither Phase 116 needle, the whole bodies of
  `gtf-exit-at` and `gtf-rej-line` (§2).
- **Gate at this commit:** see §4.
- **Size:** front end about 14 lines. Judge about 75 lines: about 55 of code
  and 20 of header. M.

### Step 4: on the way out
Docs only, after step 3's gate:
- The roster row `baseline-alignment/AL13` (`docs/arcs/baseline-alignment-arc.md:182`)
  is set to `built` with the date and the counts.
- E329's rung goes in `docs/definitions/status-ledger.md`, and its row in
  `docs/elements/ledger.md`.
- PRB-223 (`records/lenses/problems.md:2935`) is FIXED. Its `gtf-diag` citation
  `:182-189` is repointed to where `gtf-diag` sits after step 3. That is
  `:222-233` at HEAD, moved down by the lines step 3 adds to the header
  (`:1-90`), about 20. The new section goes in below it. Re-read it with
  `grep -n 'gtf-diag' prog/gate-test-floor.chiral`.
- One six-field row in `records/baseline-alignment.md` carries the measurements
  of §4.

## 4. Conformance gate

- **Baseline:** step 0's numbers. Phase 12 `45 passed, 0 failed`, groups
  `compiler 3 · run 15 (2 known) · reject 15 · punch 7 (7 known) · mutants 5`,
  peak 73 MB. That is shorthand for the judge's line, which prints each group
  as `<group> N ok (K known), 0 FAIL, 0 unasserted` (`gtf-tally-show`).
  Phase 71 `12 passed, 0 failed`, peak 425 MB. Registration
  `25 passed, 0 failed`. Phase 116 `56 passed, 0 failed`. Today, a front-door child of either judge leaves the
  judge's group for a root-level `chirality-contain-<pid>` group (design P1,
  audit P1).
- **Expected:**
  - Phase 12 `49 passed, 0 failed`: groups `compiler 3 · run 15 (2 known) ·
    reject 15 · punch 7 (7 known) · nesting 2 · mutants 7`, with C1, C2, M-NEST and M-ALL green and
    the 45 earlier rows on the same labels and verdicts.
  - Phase 71 `12 passed, 0 failed`, its rows unchanged.
  - Registration `25 passed, 0 failed`, unchanged: no new script, no
    `run_phase` line, and no new line naming a judge (§2).
  - Phase 116 `56 passed, 0 failed`, unchanged: `e314_gtf.prog` still builds
    over the judge, R5 and R6 read as before, and M5's and M6's needles each
    match once (§2). Taken where the `*.new` needles are on disk (step 0).
  - Each phase is run alone at 3072 MB, and its peak is recorded beside the
    suite's 2.3 GB.
- **Under load:** one pass of Phase 12 and one of Phase 71 run beside a second
  contained run whose cap leaves no room for an un-nested 1024 MB child.
  - The second run is `tools/contain/contain.sh -m 2048 -t 1200 -- sleep 1150`.
    On about 7,000 MB available, with Phase X at 3072, `avail − claimable`
    falls under 1024 + 1024. Re-check this against `/proc/meminfo` at run time.
  - While the phase runs, a bare `tools/contain/contain.sh -m 1024 -w 0 -- /bin/true`
    exits 125, which shows the pressure is real.
  - Each phase reads the counts it reads alone.
  - Afterwards, end the second run by writing `1` to its group's `cgroup.kill`.
    Its `contain.sh` then prints its exit line and removes the group. A TERM to
    that `contain.sh` waits on its foreground child, so it ends nothing until
    `sleep` does. Then nothing remains under
    `/sys/fs/cgroup/chirality-contain-*` and no probe process is left.
- **Named phase:** Phase 12, `tools/test/test-floor.sh`
  (`run-tests.sh:156`). Phase 71 (`:419`), Phase 116 (`tools/test/guard-audit.sh`,
  which imports the judge) and the registration witness are the regression
  reads.
- **Mutants, run inside the phase:**

| mutant | the copy | row run | killed when | measured by the audit |
|---|---|---|---|---|
| M-NEST | `contain.sh` with the cgroup arm's action removed | C1's command | exit 125, empty stdout, `refusing to run uncontained` on stderr | design audit: exit 125, one refusal line, 72 ms. SPEC audit, the copy made by §3's edit: exit 125, empty stdout, one refusal line, 73 ms |
| M-ALL | `contain.sh` with the pattern widened to `*` | C2's command, under `unshare --cgroup` | exit 0 and `0::/` on stdout | design audit: exit 0 printing `0::/`, and it also passes C1. SPEC audit, the copy made by §3's edit: exit 0, `0::/`, empty stderr, 89 ms; under C1 exit 0 |

  M-ALL is why C2 exists: an over-wide test passes C1 and would run every
  top-level compile uncontained (audit §7 C2). The SPEC audit ran both rows
  over step 1's `contain.sh` from a sub-group of a contained run with an empty
  environment (`env -i`), standing in for E241's bounded group, inside
  `contain.sh -m 1024 -t 900`. C1 read exit 0, empty stderr,
  `0::/chirality-contain-9490/aud-C1-A` under the run's
  `/chirality-contain-9490`, 51 ms. C2 read exit 125 and one refusal line,
  100 ms. So both base rows are green and both mutants are killed on their
  pins. No group and no process remained. M-ENV keeps its pin
  `[S1 S2 ]`, because group 4 is not run in `mode stub`.
- **Done when:** in each phase run alone, Phase 12 prints
  `test-floor: 49 passed, 0 failed` with M-NEST and M-ALL killed on their pins
  and M-ENV on `[S1 S2 ]`, Phase 71 prints `12 passed, 0 failed`, Phase 116
  prints `guard-audit: 56 passed, 0 failed`, and registration prints
  `25 passed, 0 failed`; the loaded pass reads the same;
  and no `chirality-contain-*` group remains.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The rationale of AL11 §5 Q2 (`docs/arcs/parts/baseline-alignment-AL11.md:147`)
    and AL1 (`docs/arcs/parts/baseline-alignment-AL1.md:209-210`, `:260`).
    Done: the `revisit` of `baseline-alignment/AL11` (design §5 Q7) amended
    both at `65e81420`, `records/baseline-alignment.md` BA-49.
  - The seven shell phases whose bare runs capture a contain exit line (design
    §3: `check-cli.sh`, `extern-honesty.sh`, `membrane.sh`, `linear-mint.sh`,
    `profile-target.sh`, `row.sh`, `syscall-manifest.sh`). No judge deadline is
    involved, and inside the suite no line is written. Home:
    `baseline-alignment/AL14` (`docs/arcs/baseline-alignment-arc.md:183`),
    which owns PRB-224 (`records/lenses/problems.md:2943`). Step 2's two lines
    are the pattern.
  - A cap of a nested run's own. The design ruled it out (Q2). It would need a
    leaf for contain's payload and for E241's caller, which is a `lib/` change
    and a promotion.
  - A suite lock (Q5). Re-opened only if a load-only red recurs after this
    lands.
- **Follow-on:** none minted. The AL11 revisit ran (BA-49). `AL14` is open and
  unminted.
- **Prior art.**
  - cgroup v2's hierarchical charge and the no-internal-process rule are pinned
    by FD-125 (`records/findings.md:4201`) and its guide: "only domain cgroups
    which don't contain any processes can have domain controllers enabled"
    (LXCGROUPV2:512-513). P4 and audit N1 and N2 measured that.
  - The reading Shape A makes, a process's placement from its `/proc/self/cgroup`
    path and that path's dependence on the cgroup namespace, is quoted in §2 from
    the same pinned source (LXCGROUPV2:297-298, :3141-3146, :3164-3169). No FD
    row quotes those lines yet, and none is needed: the pin is `LXCGROUPV2`,
    listed by `tools/xlat/xlat.sh sources`.
  - systemd's `sd_pid_get_unit`, which reads a unit from the same path, and GNU
    make's `MAKEFLAGS` jobserver, the environment-variable form that an emptied
    environment loses, stay unpinned and are not leaned on (design §2, audit
    §7). This run made no new web query. The design's and the audit's
    statements stand. The SPEC audit made none either: its checks are local
    measurements, and no fork it judged leans on an outside source beyond the
    pinned guide.
- **Related:** [[arcs/parts/baseline-alignment-AL13]], [[arcs/baseline-alignment-arc]]
  rows `AL10`, `AL11` (`E313`); [[records/lenses/problems]] PRB-223, PRB-175;
  `E241` (the bounded run); `E313` (Phase 12's group 0 and M-ENV);
  `records/author-calls.md:546` (no new gate in shell), `:548` (mutant
  witnesses native).
