---
row: baseline-alignment/AL13
arc: baseline-alignment
title: a phase's verdict does not depend on what else the machine runs. A contained run knows it is nested from its cgroup, so a judge's child compile never re-enters admission, never writes a contain line, and stays where the judge's deadline kill reaches it. Owns PRB-223
kind: tool
origin: new
req: 1
status: draft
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
  tree can pass by looking at nothing." Phase 12's S1 and S2 accept any nonzero
  exit from the child (`prog/gate-test-floor.chiral:582`, `:596`), and a contain
  refusal is a nonzero exit (125, `tools/contain/contain.sh:79`) that runs no
  compiler. So a contain refusal passes S1 and S2 while the stub they exist to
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
  bounded group cannot be made: the bounded group holds a process
  (`contain.sh`'s shell, or the judge's child), and FD-125 pins that a cgroup
  holding processes refuses controllers below it (the EBUSY "no internal
  processes" case). The only nested form available is the one `contain.sh:71`
  already takes: run in place, under the parent.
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
  (`0::` line of `/proc/self/cgroup`) lies under a `/chirality-contain-*` group.
  On that path it exports `CHIRALITY_CONTAINED=1`, so descendants short-circuit
  on the cheap test. `bin/chirality` is unchanged. Its line 43 still hands an
  env-less call to `contain.sh`, which now finds the cgroup and execs it in
  place.
- **Costs:** about three lines. The compile now counts against the suite's 3072
  MB cap and loses its own 1024 MB cap (P4). This is already true of every shell
  phase's compile, which inherits the variable. Phase 12's and 71's peaks rise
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
  boundary is needed. It is the only shape that closes the escape and the
  deadline kill. B2 and E would each patch one symptom in two places. C and D
  touch one symptom each. F answers a cause P5 rules out.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Carry the variable through the spawn instead? | RESOLVED: no | AL11 §5 Q2 settled "none through the spawn" (`docs/arcs/parts/baseline-alignment-AL11.md:147`). A holds with any environment |
| 2 | Does a nested compile keep a cap of its own? | RESOLVED: no, it lives under the parent's | FD-125 (`records/findings.md:4201`): no controllers below a group holding a process. Already the case for every shell phase's compile (`bin/chirality:43`) |
| 3 | ⚑ Which judge hosts the nesting row and its mutant? | default: Phase 12, `prog/gate-test-floor.chiral` | Phase 12 is the reader that broke and already builds a mutant judge. The alternative is the bounded-run cgroup judge, `prog/gate-run-cgroup.chiral` |
| 4 | ⚑ Do `test-floor.sh` and `i64-str.sh` contain themselves? | default: yes, two lines | Without it, a bare phase run keeps today's path at the top level. Inside the suite the line does nothing |
| 5 | ⚑ A suite lock as well? | default: no | P5: about 2.8 s per compile against 300 s on 12 cores. Re-open if a load-only red recurs after A lands |
| 6 | ⚑ Should a nested call still honour `-t`? | default: no, as `:71` does today | The deadline belongs to the caller, here the judge's. No caller of `contain.sh` passes `-t` nested (grep: `run-tests.sh:45`, `bin/chirality:43`) |
| 7 | Where is AL11's Q2 rationale corrected? | DEFERRED to a `revisit` of `baseline-alignment/AL11` | P1 contradicts "under the judge's cgroup". The decision stands, only the reason moves |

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
    the judge's own. Deadline 60 s.
  - M-NEST: the front end hands `contain-mutant <path>`, a scratch copy of
    `contain.sh` with the cgroup test removed through `test-floor.sh`'s `edit`
    helper (needle matched once). C1 against it reads red (exit 125 and a
    refusal line, at once because of `-w 0`). Predicted by P2.
  - After the build: Phase 12 and Phase 71 run alone at 3072 MB, and their peaks
    are recorded beside the 2.3 GB suite peak. One pass runs beside a second
    contained 3072 MB run and reads the same verdicts as alone.
- **Catalog row:**
  `| E<NN> | **A contained run knows it is nested from its cgroup**: tools/contain/contain.sh execs in place when /proc/self/cgroup lies under a chirality-contain group, so a judge's front-door child (empty envp) never waits for admission inside its deadline, writes no contain line, and stays in the bounded group the deadline kills; test-floor.sh and i64-str.sh contain themselves; Phase 12 row C1 and mutant M-NEST hold it | tool | cgroup v2 nesting (FD-125, records/findings.md:4201); GNU make jobserver's MAKEFLAGS (unpinned) | internal | PRB-223: two suites admitted at once, Phase 71 R1-R6 and Phase 12 S1-S3 timed out waiting for child admission, a contain line read as gtf-diag's first diagnostic; measured 2026-11-18, P1-P5 of docs/arcs/parts/baseline-alignment-AL13.md | SH |`
- **Ledger row:**
  `| E<NN> | contain | design | a contained run knows it is nested from its cgroup: contain.sh's in-place exec on a chirality-contain cgroup, two phases self-contained, Phase 12 row C1 and mutant M-NEST | baseline-alignment/AL13, PRB-223 | SH |`
- **Size:** 4 files, about 60 lines, no `lib/` edit and no promotion.
  - `tools/contain/contain.sh`: +3 for the test and the export. About 10
    changed in the header (`:29-30`, `:40-45`).
  - `tools/test/test-floor.sh`: +2 for self-containment. +6 for the `contain`
    and `contain-mutant` lines and the mutant copy, at the pattern of M-ENV's
    `edit` (`:54-63`) and its wiring (`:64-78`).
  - `tools/test/i64-str.sh`: +2 for self-containment.
  - `prog/gate-test-floor.chiral`: about 35 for the C1 row, its spawn, the
    mutant row and the header.
  - Basis: a row in this judge is about 10 lines, as in AL11 §6, and M-ENV's
    front-end wiring is 8.
  - PRB-223 closes FIXED on Phase 12 green with M-NEST at its pin, and its
    `:182-189` citation repointed to `:222-233`.
- **Related:** [[arcs/baseline-alignment-arc]] rows `AL10` and `AL11`;
  [[records/lenses/problems]] PRB-223 and PRB-175;
  `records/author-calls.md:546` (no new gate in shell), `:548` (mutant
  witnesses native).

Every `E#` named here is already minted. The follow-on is a `revisit` of
`AL11`'s Q2 rationale (§5 Q7), and it needs no new row.
