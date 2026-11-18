---
row: baseline-alignment/AL13
arc: baseline-alignment
title: a phase's verdict does not depend on what else the machine runs. A contained run knows it is nested from its cgroup, so a judge's child compile never re-enters admission, never writes a contain line, and stays where the judge's deadline kill reaches it. Owns PRB-223
kind: tool
origin: new
req: 1
status: audited
updated: 2026-11-18
---

# baseline-alignment/AL13: a phase's verdict does not depend on what else the machine runs

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a phase's verdict is the same whether it runs alone or beside
  another suite or any other contained run. No line `tools/contain/contain.sh`
  writes reaches a diagnostic a judge reads. A child compile's deadline counts
  no time spent waiting for admission. The kill a judge's deadline sends reaches
  the compile it bounded.
- **Serves:** requirement 1 of [[arcs/baseline-alignment-arc]], "No gate in the
  tree can pass by looking at nothing." Phase 12's S1 accepts any nonzero exit
  that leaves no ELF bytes (`prog/gate-test-floor.chiral:582`) and S2 any
  nonzero exit (`:596`), and a contain refusal is a nonzero exit (125,
  `tools/contain/contain.sh:79`) that runs no compiler and writes no ELF. So a contain refusal passes S1 and S2 while the stub they exist to
  catch never ran. The load-caused reds PRB-223 measured are the same defect
  showing as a false red.
- **Goal:** [[goals/presentability]], condition 3: "a green suite means what it
  says."

## 2. What the tree holds

Measured 2026-11-18 at `ef5708f8`. The working tree's only lib, prog or tools
edit from another session is `tools/test/run-tests.sh`, and its lines 43 to 45,
cited below, match HEAD.

- **Bank:** none. No bank under `docs/banks/` covers containment or the harness's
  process placement. `docs/banks/verification.md:829` names `contain.sh` only as
  where a run was taken. This row touches one script and two judges, and no
  feature is spread across shards, so the design does not open a bank. A bank
  stays owed if a later row finds the concept split across homes.

### The containment path

| what exists | where | rung | reached by |
|---|---|---|---|
| a nested call execs its command directly, with no admission, no cgroup and no line, **when `CHIRALITY_CONTAINED` is set** | `tools/contain/contain.sh:71`; the payload gets the variable at `:134` | IMPLEMENTED | every shell phase. They inherit the suite's environment, so `bin/chirality:43` and `contain.sh:71` both short-circuit |
| admission: this run's cap, plus every other live group's cap less its use, plus the reserve, must fit in MemAvailable. Otherwise it waits in 15 s sleeps up to `-w` (default 1800 s), then refuses with exit 125 | `tools/contain/contain.sh:91-114`; the waiting line at `:112`, the refusal at `:111` through `:73-80` | IMPLEMENTED | every un-nested call |
| the group's name is the caller's `$$` | `tools/contain/contain.sh:116` | IMPLEMENTED | every un-nested call |
| the exit line `contain.sh: rc=… peak=… cap=… oom_kill=…`, written last to stderr | `tools/contain/contain.sh:141` | IMPLEMENTED | every un-nested call |
| every compile goes through contain at 1024 MB unless `CHIRALITY_CONTAINED` is set | `bin/chirality:38-43` | IMPLEMENTED | every `bin/chirality` call |
| the suite contains itself at the 3072 default | `tools/test/run-tests.sh:43-45` | IMPLEMENTED | `bin/chirality test`, and a bare `run-tests.sh` |
| the header's account of two suites at once: "Memory would admit two; time does not", read off six Phase 12 fixtures each burning the full 300 s | `tools/contain/contain.sh:40-45` | a claim | nothing enforces it. PRB-223 measured two suites admitted at once |
| a bounded run's child gets envp `[NULL]` | `lib/lowering/tal/sys.chiral:2540-2544`, cited from [[arcs/parts/baseline-alignment-AL11]] §2 | IMPLEMENTED | every `gj-run-argv` (`lib/evidence/gate-judge.chiral:168`) |
| the bounded run's cgroup is made under the caller's own, read from `/proc/self/cgroup` | `lib/lowering/tal/sys.chiral:2754-2758` | IMPLEMENTED | every `proc-spawn` (`lib/runtime/proc.chiral:222-224`) |

### Who reaches contain from an empty envp, by grep

Of the `prog/gate-*.chiral` judges, two spawn `bin/chirality` (the front door).
The grep was for `compile \"`, `check \"` and `bin/chirality` across
`prog/gate-*.chiral`:

| phase | judge spawn | deadline | what reads the child's stderr |
|---|---|---|---|
| 12 | `gtf-compile` `prog/gate-test-floor.chiral:211-214`, `gtf-check` `:216-219` | 300 s (`:205`); M-ENV's mutant judge, whose own children take the same path, 1200 s (`:622`) | `gtf-diag` (`:222-233`) takes the first non-empty stderr line not starting `chirality `. It feeds `did not build: …` (`:314`), which the KNOWN_RED pin matches as a prefix (`:316`). It also feeds the reject row's shown diagnostic (`:354`) and KNOWN_ACCEPT's refusal text (`:379`) |
| 71 | `gi-compile` `prog/gate-i64-str.chiral:224-227` | 300 s (`:219`) | `gi-fixture` puts the whole stderr into `did not build: …` (`:253`) |

The other judges hand the compiler binary a blob on stdin and never pass
through `contain.sh`. Examples: `prog/gate-open-ro.chiral:93`,
`prog/gate-shamir-refresh.chiral:379`, `prog/gate-let-escape.chiral:109`. Their
compile deadlines, 60 to 300 s (grep `dl-ms` over `prog/gate-*.chiral`), are
not affected. No `tools/test/*.sh` uses `env -i`, and none calls `contain.sh`
except `run-tests.sh:45`.

PRB-223 cites `gtf-diag` at `:182-189`. That citation is stale: the function is
at `:222-233` since E313.

### Probes

Each probe ran under `tools/contain/contain.sh -m 1024 -t 900`. The scripts are
`probe.sh` and `probe2.sh` in the session scratchpad's `al13/` directory. A
sub-cgroup made under the contained group stands in for E241's bounded group.

- **P1: the nested call escapes the judge.** A child of the stand-in group ran
  `env -i /bin/sh -c 'exec contain.sh -m 64 -- /bin/sleep 300'`. The stand-in
  group then held only contain.sh's own shell (pid 4). The payload sat in
  `/chirality-contain-4`, a root-level sibling of the outer run, with its own
  64 MB cap and named after its pid inside the namespace. After `cgroup.kill` on
  the stand-in group, the payload was **still alive** in `/chirality-contain-4`.
  It died only when the outer run's pid namespace ended. This matches FD-125
  (`records/findings.md:4201`): `cgroup.kill` reaches only its own subtree. So a
  compile the judge's deadline killed keeps running outside the suite's cap, and
  other runs' admission keeps counting it as claimable. A second suite, in its
  own pid namespace, names its nested groups from the same small pids. A clash
  makes `mkdir` fail (`:117`), which is a refusal with exit 125.
- **P2: the admission wait runs inside the caller's deadline.** The probe ran
  `timeout 20 env -i … contain.sh -m 64 -r 999999 -w 60 -- /bin/true`. It
  exited 124 after 20 s. Its only stderr line was `contain.sh: waiting for 64 MB
  to fit beside other contained runs (1014 MB claimable, 6996 MB available), up
  to 60s`. That line is what `gtf-diag` takes first.
- **P3: an un-nested run with a payload diagnostic.** The payload's `diag-line`
  comes first and `contain.sh: rc=1 peak=2MB cap=64MB oom_kill=0` last. Without
  a wait, `gtf-diag`'s first line is the payload's. Phase 71's whole-stderr read
  carries the exit line on every failed build.
- **P4: a sub-cgroup's charge lands on the contained group.** 300 MB allocated in
  a child cgroup with no controller enabled below the outer group (its
  `cgroup.subtree_control` read empty) raised the outer group's `memory.peak`
  from 5 MB to 314 MB. A compile kept in the bounded group therefore counts
  against the suite's cap.
- **P5: one Phase 12 fixture alone.** Run nested by the variable,
  `bin/chirality compile tools/test/samples/e168_cap_thread.prog` took 2,796 ms
  wall at a 691 MB peak, with 0 stderr lines. `nproc` is 12. A 300 s deadline
  is about 100 times that compile. CPU sharing between two suites, each running
  one compile at a time on 12 cores, cannot use up that margin. The 300 s
  timeouts PRB-223 and the header at `:43-45` describe are admission waits.

### Prior art

- **cgroup v2 nesting.** A descendant's memory is charged to the nearest ancestor
  with the controller enabled, so a nested run lives under its parent's limit
  with no limit of its own (measured, P4). A capped group of its own under the
  bounded group cannot be made as the tree places processes. The kernel's
  guide, pinned for FD-125 (`records/findings.md:4201`), says "only domain
  cgroups which don't contain any processes can have domain controllers
  enabled in their \"cgroup.subtree_control\" files" (LXCGROUPV2:512-513).
  FD-125 pins the same rule from the other side, a `cgroup.procs` write into a
  group with controllers enabled below it failing EBUSY. The contained group
  holds the suite's processes and the judge stays in it beside its bounded
  group, so writing `+memory` into its `cgroup.subtree_control` fails EBUSY,
  and the bounded group's `cgroup.controllers` reads empty with no
  `memory.max` (measured by the audit, N1 and N2 in §7). A per-run cap would
  need every process moved out of each level from the contained group down:
  `contain.sh`'s payload into a leaf, and E241's caller into a leaf before it
  makes its bounded group, which is a `lib/` change and a promotion. The
  nested form the tree's placement allows is the one `contain.sh:71` already
  takes: run in place, under the parent.
- **An environment variable as the nesting signal.** GNU make's jobserver passes
  its handle to sub-makes through `MAKEFLAGS` in the environment. A recipe that
  clears the environment loses it, which is the failure `CHIRALITY_CONTAINED`
  has across an empty envp. This is unpinned: `records/findings.md` has no
  jobserver row (grep `jobserver`, 0 hits), and the call does not lean on it.
- **A machine-wide lock or scheduler.** flock(1), and Bazel's local resource
  accounting (the server reserves each action's resources). Both are sources of
  shape F. They are unpinned (grep `flock`, `bazel`, 0 FD hits) and owed only if
  F is taken.

## 3. The delta

The nesting signal is an environment variable, and the bounded run's empty envp
drops it (AL11's settled form keeps the envp empty). Every front-door child of
a judge therefore takes the outside path. It waits for admission inside the
judge's deadline (P2) and writes a line the judge reads as the fixture's
diagnostic (P2, P3). It moves out of the judge's cgroup and the suite's cap
into a root-level group (P1). The deadline's kill misses it (P1). It is named
from a namespace-local pid that can clash with another suite's (P1). A clash or
any other contain refusal is a nonzero exit, and S1 and S2 accept that without
the stub ever running (`:582`, `:596`).

Two lesser gaps:

- The header's account at `tools/contain/contain.sh:40-45` blames compute time.
  P5 says the cause is admission.
- A phase run bare, outside any contained group, still sends its judge's
  children through admission at the top level.

A named limit outside this delta: seven shell phases capture the front door's
stderr (`check-cli.sh`, `extern-honesty.sh`, `membrane.sh`, `linear-mint.sh`,
`profile-target.sh`, `row.sh`, `syscall-manifest.sh` under `tools/test/`,
grep for `$CHIR` or `bin/chirality` beside a stderr redirect). In the suite
they inherit `CHIRALITY_CONTAINED` and no contain line is written. Run bare,
each compile is contained on its own and its exit line lands in the captured
stderr. No judge deadline is involved, and this row does not change it.

AL11 §5 Q2 reasons that a child `bin/chirality` "re-enters `contain.sh` under
the judge's cgroup, the safe direction"
(`docs/arcs/parts/baseline-alignment-AL11.md:147`). P1 measures the opposite:
the compile leaves the judge's cgroup. That is a `revisit` trigger for AL11's
rationale. AL11's decision is unaffected, because CHIRALITY_COMPILE still
arrives through the command.

**Verdict:** a real delta. It is small: one test in `contain.sh`, one native row
with its mutant, and two harness lines.

## 4. The shapes

### Shape A: nesting read from the cgroup
- **Form:** `contain.sh:71` also execs directly when the caller's own cgroup
  (`0::` line of `/proc/self/cgroup`) lies under a `/chirality-contain-*` group,
  the match anchored at the path's start. On that path it exports
  `CHIRALITY_CONTAINED=1`, so descendants short-circuit on the cheap test.
- **What the reading rests on:** `contain.sh:136` makes a pid and a mount
  namespace (`--mount-proc`) and no cgroup namespace. The path
  `/proc/self/cgroup` shows is relative to the reader's cgroup namespace, not
  to the procfs instance, so the inner run reads its true path (audit, Q0 and
  F2 in §7). Only a deliberate `unshare --cgroup` changes the reading, to `/`,
  and that takes the un-nested path, today's behaviour. No code in the tree
  makes a cgroup namespace (grep `unshare` over `tools/`, `bin/`, `lib/`,
  `prog/`: `contain.sh` alone, plus a syscall-name regex in
  `tools/syscall-map/syscall-map.py:65`). Only `contain.sh:116` makes a
  `chirality-contain-*` group, so no process outside a contained run reads
  as nested. `bin/chirality` is unchanged. Its line 43 still hands an
  env-less call to `contain.sh`, which now finds the cgroup and execs it in
  place.
- **Costs:** about three lines. The compile now counts against the suite's 3072
  MB cap and loses its own 1024 MB cap (P4). This is already true of every shell
  phase's compile, which inherits the variable. A runaway fixture compile now
  meets the suite's cap rather than its own, and an OOM kill anywhere in the
  suite's group ends the suite at exit 137 (`contain.sh:140-144`), as a shell
  phase's runaway compile already does. Phase 12's and 71's peaks rise
  by at most one compile, 691 MB measured (P5), and the build measures them.
- **Forbids:** a nested run with its own cap or its own admission. That is
  wanted: the parent's cap is the budget admission already granted, and FD-125
  forbids a capped child group under a group that holds a process anyway. A
  process in a contained group cannot get out by clearing its environment.
- **Closes:** every item in §3's first paragraph, at once and for every judge,
  present or future. No wait, so no line and no deadline consumed. No new group,
  so no name clash and no escape. The deadline kill reaches the compile because
  it stays in the bounded group.

### Shape B: carry `CHIRALITY_CONTAINED` across the spawn
- **Form:** B1, E241's spawn passes the variable in its envp. B2, each judge
  writes `CHIRALITY_CONTAINED=1` into its `/bin/sh -c` command, the way it
  writes `CHIRALITY_COMPILE`.
- **Costs:** B1 is a TAL change in `lib/lowering/tal/sys.chiral` and a blob
  promotion, against AL11 Q2's settled "none through the spawn". B2 edits two
  judges today, and every future judge that spawns the front door must remember
  it.
- **Forbids:** nothing structural. A child that drops its environment escapes
  again.

### Shape C: start the deadline clock after admission
- **Form:** `contain.sh` signals readiness, and the bounded run's deadline
  starts at the signal.
- **Costs:** a readiness protocol in E241's core loop (`nb-rb-loop`,
  `lib/lowering/tal/sys.chiral`) and a promotion.
- **Forbids:** nothing it should. The escape, the clash and the line all stay,
  and the wait is still unbounded within `-w`.

### Shape D: move contain's lines off stderr
- **Form:** the waiting and exit lines go to fd 3 when it is open, or appear
  only behind a flag.
- **Costs:** small. It hides the operator's evidence by default, and a refusal
  must still say why somewhere.
- **Forbids:** only the diagnostic misread. The deadline, the escape and the
  vacuous S1 and S2 remain.

### Shape E: judges filter `contain.sh:` lines
- **Form:** `gtf-diag-go` and `gi-fixture` skip lines that start `contain.sh: `.
- **Costs:** two readers today. Every future reader has to know the wrapper's
  wording, which is bolted on across a seam.
- **Forbids:** only the misread, in the judges that remember.

### Shape F: a machine-wide suite lock
- **Form:** `run-tests.sh` takes an `flock` on a fixed path before it starts, so
  a second suite waits outside every deadline.
- **Costs:** two lanes can no longer run suites at once, though memory admits
  them. It does not touch the child path: a suite beside any other contained run,
  such as an agent's 3072 MB probe, still sends its children through admission.
- **Forbids:** concurrent suites, a limit P5 does not justify.

## 5. The call

- **Chosen:** Shape A, plus two harness lines: `tools/test/test-floor.sh` and
  `tools/test/i64-str.sh` contain themselves at the idiom of
  `tools/test/run-tests.sh:45`, so a bare phase run is nested too. The header at
  `tools/contain/contain.sh:29-30` and `:40-45` is rewritten to the measured
  cause. A puts the invariant in the cgroup itself: what the kernel already
  records about the process decides, and no message passed across the spawn
  boundary is needed. B closes the escape and the deadline kill too, for the
  callers that carry the variable. A is the only shape that closes them for
  every caller, whatever its environment. E would patch one symptom in two
  places. C and D
  touch one symptom each. F answers a cause P5 rules out.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Carry the variable through the spawn instead? | RESOLVED: no | AL11 §5 Q2 settled "none through the spawn" (`docs/arcs/parts/baseline-alignment-AL11.md:147`). A holds with any environment |
| 2 | Does a nested compile keep a cap of its own? | RESOLVED: no, it lives under the parent's | LXCGROUPV2:512-513, the guide pinned for FD-125 (`records/findings.md:4201`): no domain controllers below a group holding a process, and the contained group holds the suite (audit N1, N2). A cap of its own would need a `lib/` change and a promotion (§2, prior art). Already the case for every shell phase's compile (`bin/chirality:43`) |
| 3 | ⚑ Which judge hosts the nesting row and its mutant? | default: Phase 12, `prog/gate-test-floor.chiral` | Phase 12 is the reader that broke and already builds a mutant judge. The alternative is the bounded-run cgroup judge, `prog/gate-run-cgroup.chiral` |
| 4 | ⚑ Do `test-floor.sh` and `i64-str.sh` contain themselves? | default: yes, two lines | Without it, a bare phase run keeps today's path at the top level. Inside the suite the line does nothing |
| 5 | ⚑ A suite lock as well? | default: no | P5: about 2.8 s per compile against 300 s on 12 cores. Re-open if a load-only red recurs after A lands |
| 6 | ⚑ Should a nested call still honour `-t`? | default: no, as `:71` does today | The deadline belongs to the caller, here the judge's. No caller of `contain.sh` passes `-t` nested (grep: `run-tests.sh:45`, `bin/chirality:43`) |
| 7 | Where is AL11's Q2 rationale corrected? | RESOLVED 2026-11-18 by the `revisit` of `baseline-alignment/AL11` (`records/baseline-alignment.md` BA-49): amended in both designs, E313 owes no change | P1 contradicts "under the judge's cgroup" (`docs/arcs/parts/baseline-alignment-AL11.md:147`), and the joint design carries the same words (`docs/arcs/parts/baseline-alignment-AL1.md:260`). Its Shape A3 counts "`CHIRALITY_CONTAINED` would tell a child `bin/chirality` to skip its own containment" as a harm (`:209-210`). Under A the child skips only its own smaller cap and stays under the parent's (P4), and A3 stays rejected on its other grounds (`LD_PRELOAD`, `PATH`, `:211-212`). The revisit takes all three sites. The decisions stand, only the reasons move |

No NEEDS-AUTHOR question. The ⚑ rows carry defaults the build takes unless
ruled otherwise.

## 6. The mint packet

- **Elements: one.** The `contain.sh` test, the row that proves it and the two
  harness lines constrain each other: the row's mutant is the test removed.
- **Band:** `UNASSIGNED`. The arc holds none. It mints the next free number
  tree-wide (`docs/decisions/decision-lane-split.md:48`, `:60`).
- **Pipeline:** SPEC. §4 chose between shapes. The spawn form of row C1 and the
  mutant's needle want a code-forces read, but the build is small.
- **Gate (Phase 12, no new phase).**
  - C1: the judge spawns, through `gj-run-argv` and so with an empty envp,
    `/bin/sh -c 'exec "$0" -m 64 -r 99999999 -w 0 -- /bin/cat /proc/self/cgroup'
    <contain>`. The reserve fits on no machine, so only the nested path can exit
    0. It passes on exit 0, an empty stderr, and a `0::` path that begins with
    the judge's own followed by `/`. Deadline 60 s.
  - C2, the negative: the same command run through `/usr/bin/unshare --cgroup`,
    so the child reads its cgroup as `/`. It passes on exit 125 and a refusal
    line. C1 alone holds against a test that matches every cgroup, which would
    run every top-level compile uncontained, the hazard `contain.sh` exists for
    (measured by the audit, C2 in §7).
  - M-NEST: the front end hands `contain-mutant <path>`, a scratch copy of
    `contain.sh` with the cgroup test removed through `test-floor.sh`'s `edit`
    helper (needle matched once). C1 against it reads red (exit 125 and a
    refusal line, at once because of `-w 0`). Measured by the audit at 72 ms.
  - M-ALL: a second scratch copy whose test matches every path (`*` for
    `/chirality-contain-*`). C2 against it reads red, exit 0 with `0::/`.
  - `edit`'s refusal lines name M-ENV (`tools/test/test-floor.sh:57`, `:60`).
    The SPEC parameterises the label so a refused M-NEST or M-ALL edit says
    which mutant it was.
  - After the build: Phase 12 and Phase 71 run alone at 3072 MB, and their peaks
    are recorded beside the 2.3 GB suite peak. One pass runs beside a second
    contained 3072 MB run and reads the same verdicts as alone.
- **Catalog row:**
  `| E<NN> | **A contained run knows it is nested from its cgroup**: tools/contain/contain.sh execs in place when /proc/self/cgroup lies under a chirality-contain group, so a judge's front-door child (empty envp) never waits for admission inside its deadline, writes no contain line, and stays in the bounded group the deadline kills; test-floor.sh and i64-str.sh contain themselves; Phase 12 rows C1 and C2 and mutants M-NEST and M-ALL hold it | tool | cgroup v2 nesting (FD-125, records/findings.md:4201); GNU make jobserver's MAKEFLAGS (unpinned) | internal | PRB-223: two suites admitted at once, Phase 71 R1-R6 and Phase 12 S1-S3 timed out waiting for child admission, a contain line read as gtf-diag's first diagnostic; measured 2026-11-18, P1-P5 of docs/arcs/parts/baseline-alignment-AL13.md | SH |`
- **Ledger row:**
  `| E<NN> | contain | design | a contained run knows it is nested from its cgroup: contain.sh's in-place exec on a chirality-contain cgroup, two phases self-contained, Phase 12 rows C1 and C2 and mutants M-NEST and M-ALL | baseline-alignment/AL13, PRB-223 | SH |`
- **Size:** 4 files, about 75 lines, no `lib/` edit and no promotion.
  - `tools/contain/contain.sh`: +3 for the test and the export. About 10
    changed in the header (`:29-30`, `:40-45`).
  - `tools/test/test-floor.sh`: +2 for self-containment. About 10 for the
    `contain` line, the two mutant copies and their lines, at the pattern of
    M-ENV's `edit` (`:53-62`) and its wiring (`:64-78`).
  - `tools/test/i64-str.sh`: +2 for self-containment.
  - `prog/gate-test-floor.chiral`: about 45 for rows C1 and C2, their spawns,
    the two mutant rows and the header.
  - Basis: a row in this judge is about 10 lines, as in AL11 §6, and M-ENV's
    front-end wiring is 8.
  - PRB-223 closes FIXED on Phase 12 green with M-NEST at its pin, and its
    `:182-189` citation repointed to `:222-233`. M-ALL at its pin as well.
- **Related:** [[arcs/baseline-alignment-arc]] rows `AL10` and `AL11`;
  [[records/lenses/problems]] PRB-223 and PRB-175;
  `records/author-calls.md:546` (no new gate in shell), `:548` (mutant
  witnesses native).

Every `E#` named here is already minted. The follow-on is a `revisit` of
`AL11`'s Q2 rationale (§5 Q7), and it needs no new row.

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, on `d1548020`. Every probe ran under
`tools/contain/contain.sh` (`-m 1024 -t 300`, then `-m 256 -t 60`), one at a
time. The scripts are `probe.sh` and `probe2.sh` in the session scratchpad's
`al13-audit/` directory, beside §2's `al13/`, with `contain-A.sh` (HEAD's
`contain.sh` plus Shape A's one line after `:71`) and `contain-ALL.sh` (the
same with the pattern widened to `*`). After each run `/proc` held no probe
process and `/sys/fs/cgroup` no `chirality-contain-*` group.

**Verdict: PASS.** Ten FIXes, no FLAG. Minted as **E329**.

### Re-runs

- **Q0.** The contained run sat in `/chirality-contain-6726`. Its cgroup
  namespace was the host's (`cgroup:[4026531835]` inside and out) and its pid
  namespace its own. The group's `cgroup.subtree_control` read empty.
- **P1 reproduced.** From a stand-in bounded group under the contained one,
  `env -i /bin/sh -c 'exec contain.sh -m 64 -- /bin/sleep 331'`. The stand-in
  then held only the nested `contain.sh` shell (pid 7). The payload sat in
  `/chirality-contain-7`, a root-level group named by the in-namespace pid.
  After `cgroup.kill` on the stand-in the shell was killed and the payload was
  alive in `/chirality-contain-7`. The shell died by SIGKILL, so its cleanup
  trap (`:118-128`) never ran. The probe killed the payload and removed the
  group.
- **P1 under Shape A.** The same with `contain-A.sh`: the payload stayed in
  `/chirality-contain-6726/aud-bounded-P1-shapeA`, alone, and `cgroup.kill`
  ended it.
- **C1.** From a stand-in group with an empty envp: `contain-A.sh` exit 0,
  empty stderr, `0::/chirality-contain-6726/aud-c1`, 79 ms. HEAD's
  `contain.sh`, which is M-NEST's subject: exit 125 and one refusal line,
  72 ms.
- **C2.** Through `unshare --cgroup`: `contain-A.sh` exit 125 with a refusal
  line. `contain-ALL.sh` exit 0 printing `0::/`, while it also passed C1. So C1
  alone does not catch an over-wide test, and C2 does.
- **F1, F2.** `/proc/self/cgroup` read `/` under `unshare --cgroup`, and the
  true path under `unshare --pid --fork --mount-proc`, the namespaces
  `contain.sh:136` makes.
- **N1, N2.** Writing `+memory` into the contained group's
  `cgroup.subtree_control` failed `Device or resource busy`. A new group under
  it read `cgroup.controllers` empty and had no `memory.max`.

### Other callers with an empty envp

None beyond §2's. No `env -i`, `clearenv` or empty `env=` anywhere in
`tools/`, `bin/`, `lib/` or `prog/`. The front ends hand `bin/chirality` to a
judge at `tools/test/test-floor.sh:72`, `:81` and `tools/test/i64-str.sh:94`
alone. Every other `gj-run-argv` in `prog/gate-*.chiral` runs the compiler
binary on a blob, a built ELF, `cmp`, `sha256sum` or a probe script. The
escape is Phase 12's (`gtf-compile`, `gtf-check`, and M-ENV's judge) and
Phase 71's (`gi-compile`).

### On a nested run keeping its own cap

The audit was asked whether a nested run should keep its smaller `-m` cap as
a child group under the parent's. Not as the tree places processes: N1 and the
guide's rule (LXCGROUPV2:512-513) refuse controllers below a group holding
processes, and the contained group holds the suite. It would take a leaf for
`contain.sh`'s payload and a leaf for E241's caller before it makes its
bounded group, a `lib/` change and a promotion. The parent's cap still bounds
the compile (P4), so the VM is still protected. What is lost is the 1024 MB
bound on one fixture compile inside a judge, which shell phases already lack.
Q2 holds with the rationale corrected.

### FIXes applied

1. §1: S1 accepts a nonzero exit that leaves no ELF bytes (`:582`), not any
   nonzero exit. The claim still holds, since a refusal writes none.
2. §2 prior art and §5 Q2: FD-125 pins the `cgroup.procs` side of the
   no-internal-process rule. The side the design leaned on, enabling
   controllers, is LXCGROUPV2:512-513, now quoted, with N1 and N2. "Cannot be
   made" narrowed to the tree's placement, with what lifting it costs.
3. §3: the seven shell phases that read the front door's stderr are named as
   a limit outside the delta.
4. §4 A: the match is anchored at the path's start.
5. §4 A: what the reading rests on, and that only a deliberate cgroup
   namespace changes it, to the un-nested path.
6. §4 A costs: an OOM kill inside the suite's group now ends the suite at 137
   (`:140-144`).
7. §5: "the only shape that closes the escape" was false of B, which closes it
   for callers that carry the variable. Now reads "for every caller, whatever
   its environment".
8. §5 Q7: the same rationale sits at `docs/arcs/parts/baseline-alignment-AL1.md:260`,
   and A3's "skip its own containment" harm at `:209-210`. Both join the
   revisit.
9. §6: row C2 and mutant M-ALL added, sized (about 75 lines), and named in the
   catalog and ledger rows. `edit`'s M-ENV-worded refusals (`:57`, `:60`) noted
   for the SPEC.
10. §6: `edit` is `test-floor.sh:53-62`, not `:54-63`.

### Prior art

The design's statement stands: cgroup v2 nesting is pinned (FD-125 and its
guide), and the jobserver, flock and Bazel sources are unpinned and not leaned
on. One more source is unpinned and owed only if a later row leans on it:
systemd's `sd_pid_get_unit`, which reads a process's unit from its cgroup
path, the same reading Shape A makes. A `research` run would pin it.

**Next:** `python3 tools/pack/pack.py E329 --spec --start`, then
`design-to-spec`. The `revisit` of AL11 and AL1 named in Q7 is separate.
