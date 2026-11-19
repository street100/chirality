---
element: E359
slug: unchecked-code-runs-only-under
title: "**Unchecked code runs only under an admission: an admit ceremony mints it, four stages narrow what it may do, and unchecked time ends …"
design: arcs/parts/unknown-program-UP25.md
status: draft
updated: 2026-11-19
---

# E359 SPEC: **Unchecked code runs only under an admission: an admit ceremony mints it, four stages narrow what it may do, and unchecked time ends …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/unknown-program-UP25.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program nobody trusted runs only while the run cell
  holds an admission minted by the close of an `admit` ceremony, the cell
  realizes the admission's floor at every start (a filter that refuses and
  records, Landlock, no privilege gained, process rights at grade 0, no
  secret), the admission moves through the four stages of design §5a only on
  their guards, and every route out of unchecked time (checked, refused,
  expired, revoked) is a `KC74` entry. Phase 156 holds each transition with a
  run mutant.
- **Chosen shape:** Shape A with A1 (design §5, `unknown-program-UP25.md:200-209`):
  one linear, revocable admission value per program, held by the run cell,
  its stage carried by its type, with `UP22`'s predicate folded in as the
  guard of the moves to accepted and to checked (§5g, `:425-433`). The early
  use of stage 2 is the author's ruling at `records/author-calls.md:797`, given
  its shape at `:242-283`. Not re-argued here.
- **What lands, by file:**
  - `lib/runtime/admission.chiral` (new, prefix `adm-`): the stage law, the
    term, the canonical floor law (step 1); the stage-indexed admission
    porttypes and their accessors (step 4); the stage guards (steps 6 to 9);
    the early-use grant (step 10).
  - `lib/lowering/tal/crossing-wraps.chiral` and the native wrappers: one
    crossing per mint and per transition (step 4).
  - `KC82`'s module, wherever its build puts it: the `admit`, `early-use` and
    `release` members and the admission's entry kinds (step 3).
  - The cell's start, in `UP2`'s module: the floor derived into `SC3`'s filter
    and `SC9`'s rules (step 5).
  - `prog/gate-admission.chiral` (new): the native judge, entry
    `gate-admission-main`. `tools/test/admission.sh` (new): its front end.
    `tools/test/run-tests.sh`: one `run_phase 156` line.
  - `tools/test/samples/e359/`: fixtures and mutants.
- **Non-goals:**
  - The run cell, the metered evaluator, the verdict record, the battery's
    detectors and corpora, the filter, Landlock, the ceremony's pieces, the
    revocable capability and the second judgment. Each is a prerequisite row
    (§2, the prerequisite table), built in its own lane. This element composes
    them and builds none of them.
  - Lighter profiles' settings beyond the two the design names (the early-use
    holders and guard, all-capability `admit` factors). The canonical profile
    is the one this SPEC pins.
  - The goal condition (queue MO192), the bank shard edits and the
    requirement 5 revisit (design §7). Session residue, §5 below.

## 2. What the code forces

Measured 2026-11-19 at `2391cb34`, the working tree carrying other lanes'
uncommitted edits (none under the targets below).

### The prerequisites, measured

Most of this element composes rows that hold no code yet. Each row's state is
read from its arc's roster or the ledger, not from the design's table.

| prerequisite | E359 takes from it | state, measured | stops step |
|---|---|---|---|
| `syscall-custody/SC1`, `E76` | the crossing registry the floor's names resolve through | built (ENFORCED), `docs/elements/ledger.md:199`; `docs/arcs/syscall-custody-arc.md:176` | none |
| `E32` clock port | `time-mono` for the term's deadline | built: `lib/ports/clock.port:17`, `:21`, `:32` | none |
| `lib/lowering/tal/crossing-wraps.chiral` | the 46 crossings the floor classifies | built, `:22` | none |
| `E248`, SHA-256 | the admitted bytes' digest | `design`, `docs/elements/ledger.md:501`. No native hash exists in `lib/` or `prog/`: a grep for a SHA-256 or Keccak sponge `def` returned none; `lib/evidence/pin-text.chiral` parses pins and hashes nothing | 4 |
| `key-custody/KC82` | the run, the closed `Use` set, the close value | roster `designed`, `docs/arcs/key-custody-arc.md:551`; its design reads `status: blocked`, `needs-author: [N1]` (`docs/arcs/parts/key-custody-KC82.md:8-9`). `docs/decisions/decision-ceremony.md:243-258` gives the session's reading of N1 for the author's veto and leaves the response profile-set | 3 |
| `key-custody/KC74` | the record every event appends to | open, unminted, `docs/arcs/key-custody-arc.md:498` | 3, and every step after it that records |
| `key-custody/KC75`, `KC76`, `KC83`, `KC92` | prompt, invoke capability, factors, allowance | open, unminted, `:499`, `:500`, `:552`, `:618` | 3 |
| `key-custody/KC84` | the release dedication | open, unminted, `:553` | 9 |
| `key-custody/KC97`, `KC98` | the unvetted mark at a seam; the ask ordering | open, unminted, registered from this element (`:695`, `:696`) | 10 |
| `enforcement/N89` | the revoker and forwarder | open, unminted, `docs/arcs/enforcement-arc.md:1696` | 4 |
| `enforcement/N88` | the agreement at the move to checked | open, unminted, `:1695` | 9 |
| `enforcement/N87` | process rights as grades, read by `N88`'s third class | open, unminted, `:1694` | 9 |
| `enforcement/N74`, `N75` | fuel as the bound form; the battery | open, `:1665`, `:1666` | 8 (`N74`), 7 (`N75`) |
| `checker-core/CK22` | the enforce-by-default flip under the checker route | open, unminted, `docs/arcs/checker-core-arc.md:222` | 9 |
| `syscall-custody/SC3`, `E77` | the derived filter | `E77` at `design`, `docs/elements/ledger.md:200`; roster open, `docs/arcs/syscall-custody-arc.md:178` | 5 |
| `syscall-custody/SC9` | Landlock and `no_new_privs` | open, unminted, `:184` | 5 |
| `unknown-program/UP2` | the cell: caps, pid namespace, store, supervisor | open, unminted, `docs/arcs/unknown-program-arc.md:153`, still reading "log mode" under its 2026-11-19 flag | 4, 5, 6 |
| `unknown-program/UP1` | the metered evaluator | open, unminted, `:152`; `tal-eval` takes a fuel argument and bounds depth only (`lib/lowering/tal/eval.chiral:147`) | 8 |
| `unknown-program/UP3` | the verdict record the guards read | open, unminted, `:154` | 6, 7 |
| `unknown-program/UP5` | the attempt log | open, unminted, `:156` | 7 |
| `unknown-program/UP11`, `UP12`, `UP13`, `UP15`, `UP17`, `UP18` | stage 1's judges | open, unminted, `:162` to `:169` | 6 |
| `unknown-program/UP23` | the corpora and the measured battery time | open, unminted, `:174`; depends on every GA to GF row | 7, 11 |
| `unknown-program/UP22` | folded here (design §5g) | roster still `open`, `unminted`, `:173`. The mint packet's arc edit (`unknown-program-UP25.md:558-559`, state `folded` with `E359`) is not in the roster | none; a clerical edit owed, §5 |
| inbound verify at the port, `bridge/C5` | outputs verified at their declared types | CUT in code (`docs/definitions/status-ledger.md:236`); `C5` open, `docs/arcs/bridge-arc.md:71` | 8, 10 |
| profile ceremony settings | the holders, the guard, the term figures | absent: `Profile` carries name, ports, target, memory and total and nothing else (`lib/typing/kernel.chiral:69-70`) | 10, 11 |

Three steps land on what exists: 0, 1 and 2. Steps 3 to 11 stop until their
rows land, and the table names which.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the admission as a linear value (§4 Shape A, `:146-154`) | a value the cell has no constructor for outside the ceremony's close, its stage in its type | No module-private constructor exists: a grep of `lib/` and `prog/` for an export, opaque or private form returned none, so any module builds any `data` value. The one unforgeable form is a `porttype`, an opaque q1 atom with no constructor (`lib/capability/secret.chiral:18-21`), minted only by an extern whose arrow is `=>` (`tools/test/linear-mint.sh:19-23`). A `data` record holding a real token beside a stage field could be rebuilt with a wider stage | **constrains.** The admission is three porttypes, one per stage before checked, each minted by one crossing whose argument is the previous stage's value and the guard's evidence; digest, floor, term and run id live behind the porttype and are read by accessors. Step 4 |
| the mint's gate | "no constructor outside the ceremony's close" | `secret-seal` is callable from any module (`lib/capability/secret.chiral:36`); reach by type is `KC76`'s, unbuilt | **constrains.** The mint crossing takes the `admit` run's close value, linear, as its argument, so no call typechecks without a closed run. The same holds for the early-use grant's ceremony constructor (`:249-252`). Steps 4 and 10 |
| the mints as crossings | (silent) | a crossing is a row of `crossing-wraps` routed to a native wrapper (`lib/lowering/tal/crossing-wraps.chiral:1-22`, `:65` the spawn's row) and must agree with `sys-linkage`'s `sys-bindings` (`:8-10`) | **constrains.** Step 4 adds rows there, an emission change, so its build's first agreement is `C2 == C3` |
| the stage law (§5a, §5d) | a total table of stages, events and ends | pure data and a total function, which the language holds without help (`lib/typing/effects.chiral:9-30` is the shape: a names list and total functions over it) | agrees. Step 1. Its events are the law's alphabet and carry no authority; the authority is step 4's crossings, whose arguments are evidence |
| the term's deadline (§5d, `:344-349`) | read from the instance clock with its trust state | `time-mono` reads the trusted monotonic anchor and answers `time-err` on failure (`lib/ports/clock.port:4`, `:21-23`, `:32`); there is no wall clock (`:7-8`). The admission is a linear value in the cell's memory and the record is never read back as its authority (§5e, `:368-370`), so an admission never outlives the cell process and never meets a second boot | **constrains.** The deadline is a monotonic instant read by the cell's supervisor on its own `Clock`, never the program's fixed clock (`UP2`); `time-err` counts as past the deadline. A cell that ends holding an admission ends it: the next start finds an `admit` entry with no end and appends an expiry, cause `cell ended`. This stays inside §5d's four ends |
| the floor's effects (§5c, `:314`) | names resolved into `UP1`'s row and `SC3`'s filter | crossings are names in `crossing-wraps` (46 rows); the effect row is a names list (`lib/typing/effects.chiral:9-30`) | agrees; step 1 classifies every crossing as nameable or excluded on the canonical profile, and the judge's census refuses an unclassified one |
| refuse and record (§5c, `:314`; question 11) | a refusing action, recorded by the cell before the call returns | measured through `tools/contain/contain.sh` on this rung (6.12.109): `/proc/sys/kernel/seccomp/actions_avail` reads `kill_process kill_thread trap errno user_notif trace log allow`. `SECCOMP_RET_LOG` runs the call (`.planning/sources/SECCOMP2MP69.txt:672-675`). `SECCOMP_RET_USER_NOTIF` forwards the call to a supervisor, and with no supervisor attached, the listener never installed or its descriptor closed, the filter returns `ENOSYS` (`:606-614`), which fails closed. A filter of higher precedence silences the notifier (`:622-624`), and a filter that allows `seccomp(2)` or `prctl(2)` lets the program install one (`.planning/sources/SECUNOT2MP69.txt:960-966`, FD-152 row 54). `SECCOMP_USER_NOTIF_FLAG_CONTINUE` races on pointer arguments (`:952-958`, FD-152 row 53) | **constrains.** Every attempt outside the floor returns `SECCOMP_RET_USER_NOTIF`; the cell's supervisor appends the attempt and answers with an errno, never `CONTINUE`; the filter refuses `seccomp` and `prctl` outright; the cell refuses to start when the listener cannot be installed or the record cannot be appended. `SECCOMP_RET_LOG` appears nowhere in the derived filter, and step 5's judge greps the filter for it. Step 5 |
| paths and ports by Landlock (§5c, `:315`) | Landlock at ABI 6 on the 6.12 rung | measured on this rung through `tools/contain/contain.sh`: `landlock_create_ruleset(NULL, 0, LANDLOCK_CREATE_RULESET_VERSION)` (syscall 444, x86_64) answers `-1`, `errno 38`, `ENOSYS`. This kernel has no Landlock built in; the design's ABI reading is upstream 6.12's | **constrains.** A start that cannot realize the floor cannot hold it, so the cell refuses to start stages 2 and 3 when the Landlock ABI reads below the one the floor needs, and records the refusal. On this rung that refusal is the live row; the positive rows of step 5 run only on a host whose kernel has Landlock. Whether `SC9` owes a second realization of the path floor for kernels without it is `SC9`'s design (§5 residue) |
| the cell's supervisor | (silent) | `lib/runtime/supervisor.chiral:100-136` polls fds and fires alarms over a linear `Clock`; `lib/runtime/proc.chiral:193-228` spawns under a cgroup, a deadline and a grace | agrees. The notifier's listener is one more polled descriptor, and the term's deadline one more alarm. Which module carries them is `UP2`'s |
| the phase number | first free, `records/author-calls.md:73`, the rule at `tools/test/run-tests.sh:358` | `run_phase` lines run to 147 (`:436`); SPEC claims: 150 E209, 151 E351, 152 E354, 153 E355, 155 E213. 154 is left to E358 by E213's SPEC (`docs/elements/specs/E213-gate-witness-SPEC.md:193-196`), and E358's SPEC, committed at `b0ea7552`, reuses 153 against E355's earlier claim and moves at its audit, so 154 stays its. E356's SPEC is an unfilled scaffold with no phase | **Phase 156.** Step 0 re-checks; if E356 takes 156 first, this element moves to the next free number |

- **Constraints carried into §3:** stage-indexed porttypes minted by
  crossings (step 4); the mint's argument is the close value (steps 4 and
  10); step 4 is an emission change; the deadline is the supervisor's
  monotonic instant and a cell's end is an expiry (steps 1 and 4); the
  filter is notifier-only for refusals, refuses `seccomp` and `prctl`, never
  continues (step 5); a start without Landlock is refused and recorded
  (step 5).
- **Refusals:** none. The code constrains the shape at seven points and
  admits it at each.

### Prior art

- **The design's rows.** FD-175 §1, the consumer validates; FD-65, the
  caretaker; FD-71, ambient authority remaining (design, Prior art).
  FD-221 (`records/findings.md:6422`) pins the capability model's precedents,
  Redell's caretaker among them, which `N89` builds on.
- **seccomp's actions are pinned.** The design read seccomp(2) live and
  called it unpinned (`unknown-program-UP25.md:542-545`). It is pinned:
  `.planning/sources/SECCOMP2MP69.txt` (man-pages 6.9, `raw`, pinned
  2026-11-07, sha256 `5fb9486b…`), with seccomp_unotify(2) beside it as
  `SECUNOT2MP69`, both cited by FD-152 rows 53 and 54. The `RET_LOG`,
  `USER_NOTIF` and precedence facts above resolve into those pins.
- **Supervisors on `USER_NOTIF`.** Container runtimes intercept syscalls
  through a notifier supervisor (LXD and Incus syscall interception, the OCI
  runtime spec's `listenerPath`). Unpinned; owed to the design's `research`
  run.
- **A Landlock absent from the kernel.** The Rust `landlock` crate's
  best-effort compatibility, which applies what the running kernel supports
  and degrades in silence, is the precedent this SPEC refuses: the start fails
  closed. Unpinned; owed to the same run, beside the Landlock userspace API
  the design read live.
- **Queries that matched nothing.** A grep of `records/findings.md` on
  2026-11-19 for `Landlock`, `landlock` and `best-effort` returned none;
  `USER_NOTIF` and `unotify` matched FD-152 alone.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. One lib-touching build is in flight at a
> time; each takes the `bin/chirality-bin` line in `.planning/DISPATCH-QUEUE.md`
> and re-runs on HEAD before landing.

Every step from 3 on opens with the same check: each row its §2 line names
reads `built` in its roster or ledger, and the step quotes those states in its
commit message. A row still open stops the step there, with nothing written.

### Step 0: re-checks, no commit

- **Target:** the tree at the step's HEAD.
- **Change:** none. Measure and record in the step-1 commit message:
  - Phase 156 is still free in `run-tests.sh`, `docs/`, `records/` and
    `.planning/`, and what E356 and E358 took.
  - The 46 rows of `crossing-wraps` (`:22`), by name; any added since moves
    step 1's classification table.
  - The kernel's `actions_avail` and the Landlock ABI, each through
    `tools/contain/contain.sh -m 128 -t 10`, as §2 measured them.
  - `UP22`'s roster row reads `folded` with `E359`; if not, say so in the
    message and go on, since the edit is the session's.
- **Size:** S.

### Step 1: the admission law (lands now)

- **Target:** `lib/runtime/admission.chiral`, new, imports the preludes,
  `ports/ports` for `TimeR`, and nothing from the compiler.
- **Change:**
  - `AdmStage`: `adm-unchecked`, `adm-battery`, `adm-accepted`. Checked is no
    stage of the value: entering it ends unchecked time (§5a, row 4; §5d).
  - `AdmEnd`: `end-checked`, `end-refused (cause Str)`, `end-expired (limit
    AdmLimit)`, `end-revoked (by Str)`. `AdmLimit`: `lim-fuel`, `lim-runs`,
    `lim-deadline`, `lim-clock` (the clock answered `time-err`), `lim-cell`
    (the cell ended holding it).
  - `AdmEv`, the law's alphabet: `ev-static-clean`, `ev-static-hit`,
    `ev-battery-route`, `ev-checker-route`, `ev-release-closed`,
    `ev-fail (cause Str)`, `ev-withdrawn (by Str)`.
  - `adm-next : AdmStage AdmEv -> AdmNext`, total, `AdmNext` either a stage,
    an end, or `adm-illegal`. The legal edges, from §5a's "leaves by" column:
    unchecked to battery on `ev-static-clean`; unchecked, battery or accepted
    to `end-checked` on `ev-checker-route` followed by `ev-release-closed` on
    the canonical profile, held as `adm-await-release` between them; battery
    to accepted on `ev-battery-route`; any stage to `end-refused` on
    `ev-static-hit` (unchecked only) or `ev-fail`; any stage to
    `end-revoked` on `ev-withdrawn`. Every other pair is `adm-illegal`,
    `ev-battery-route` in unchecked among them (no battery has run).
  - `adm-reentry : AdmEnd -> Reentry`: `end-refused` bars the digest
    (`re-barred`, design §5d and question 8); `end-expired` and `end-revoked`
    allow a fresh `admit` (`re-fresh`); `end-checked` needs none.
  - `AdmTerm`: fuel left, runs left, deadline as a monotonic ms.
    `adm-draw : AdmTerm I64 TimeR -> TermR` spends one run and its fuel and
    answers `term-ok` with the rest or `term-out` with the first limit
    reached, in the order fuel, runs, deadline. An instant at or past the
    deadline is out, and `time-err` is out with `lim-clock`. The `Clock`
    threads back in both arms (`clock.port:21-23`).
  - `AdmFloor`: effect names (`List Str`), read-only input paths, the scratch
    directory, named TCP ports, named socket families and types. No field has
    a capability type, so no capability, a `Secret` among them, can be named
    into it. Process rights have no field: grade 0 is fixed by construction.
  - `adm-excluded : List Str`, the canonical profile's excluded crossings,
    with a reason each: process rights (spawn, ptrace-class reads, signals
    past the cell), secret custody (`secret-seal`, `secret-reveal`,
    `secret-wipe`, `lib/capability/secret.chiral:36-45`), and any crossing
    `SC3` cannot refuse. `adm-floor-check : AdmFloor -> FloorR` refuses a
    name absent from `crossing-wraps`, a name in `adm-excluded`, and a
    duplicate.
- **Size:** M, 150 to 220 lines.
- **Build rule:** new `lib/` module. Build-new, test, promote; no emission
  change, so `C1 == C2` is the expected agreement.

### Step 2: Phase 156 on the law (lands now)

- **Target:** `prog/gate-admission.chiral` (new, raw entry module, entry
  `gate-admission-main`, crossings from `.port` files only,
  `records/author-calls.md:698`), `tools/test/admission.sh` (new, on the
  `run-bounded.sh` and `prog/gate-run-bounded.chiral` shape),
  `tools/test/samples/e359/` (mutants), `tools/test/run-tests.sh`
  (`run_phase 156 "admission of unchecked code (E359)" admission.sh`).
- **Change:** the judge imports `runtime/admission` and holds its own
  expected values; it prints one line per row and a count. Rows:
  - **L1** every `(AdmStage, AdmEv)` pair against the judge's own table of
    the legal edges; 3 stages by 7 events plus `adm-await-release`.
  - **L2** `ev-battery-route` in unchecked is `adm-illegal`; accepted never
    returns to battery.
  - **L3** `adm-reentry`: refused bars, expired and revoked allow `re-fresh`.
  - **L4** `adm-draw` at each limit's edge: fuel exactly spent, the last run,
    the deadline instant itself, one before it; the order fuel, runs,
    deadline when two run out at once.
  - **L5** `time-err` is `term-out lim-clock`.
  - **L6** `adm-floor-check` refuses an unknown name, each excluded name, a
    duplicate, and accepts the empty floor.
  - **L7** census: every crossing in `crossing-wraps` is either nameable or
    in `adm-excluded`; an unclassified crossing is red with its name.
- **Mutants**, each a copy of `admission.chiral` under `samples/e359/`,
  compiled and run by the script, each expected to turn its row red:
  M-SKIP (unchecked takes `ev-battery-route` to accepted: L1, L2);
  M-UNBAR (refused gives `re-fresh`: L3); M-EDGE (`>` for `>=` at the
  deadline: L4); M-CLOCK (`time-err` answers `term-ok`: L5); M-PTRACE (a
  process-right crossing dropped from `adm-excluded`: L6, L7).
- **Size:** M, 180 to 250 lines across the three files.
- **Build rule:** `prog/` judge. Build-new, test, promote.

### Step 3: the three `Use` members and the record (stops on `KC82`, `KC74`, `KC75`, `KC76`, `KC83`, `KC92`)

- **Target:** `KC82`'s module, wherever its build puts the closed `Use` type;
  `KC74`'s entry type.
- **Change:**
  - `admit`, `early-use`, `release` as members, each with its ask in the
    total ask function (`KC82.md:249`), its labels, and its prompt fields
    (design §5b, `:285-305`; the early-use prompt at `:259`). The canonical
    profile names the run cell's front end as the one holder of `admit`'s
    invoke capability and names no holder for `early-use`.
  - The `admit` close value, linear, carrying run id, digest, admitting user,
    invoking work, factor kinds, floor, target grants, term and profile, the
    argument step 4's mint takes.
  - The admission's entry kinds in `KC74` (design §5e, `:353-363`): admit,
    stage change with the verdict-record digests, renewal, refusal, expiry,
    revoke with its revoker, per-run output digest, guard evaluation.
  - The census of live admissions (design §5f, `:410`), under
    `docs/decisions/decision-census-gates.md`: an `admit` entry with no end
    entry is one live row.
- **Phase 156 rows:** R1 each event writes its entry kind and a start with
  the record broken is refused; R2 the census counts a fixture record's live
  admissions. Mutants: M-NOREC (a stage change appends nothing: R1),
  M-LIVE (an expiry not counted as an end: R2).
- **Size:** M, 80 to 140 lines.
- **Build rule:** applies.

### Step 4: the admission value (stops on step 3, `N89`, `E248`, `UP2`)

- **Target:** `lib/runtime/admission.chiral`; `crossing-wraps.chiral`,
  `sys-linkage`'s `sys-bindings`, and the native wrappers.
- **Change:**
  - Three porttypes, `AdmU`, `AdmB`, `AdmA`, for the three stages of
    step 1's `AdmStage`.
  - The mint crossing `adm-mint : (=> (1 c AdmitClose) AdmU)`: copies the
    bytes into the cell's store, digests them with `E248`'s SHA-256, refuses
    a digest on the cell's bar list, mints revocable under one `N89` revoker
    the cell holds.
  - Transition crossings, one per legal edge of step 1, each consuming the
    previous porttype and the edge's evidence: `adm-to-battery` (stage 1's
    record, step 6), `adm-to-accepted` (the battery route, step 7),
    `adm-checked` (the checker route and the release close, step 9),
    `adm-refuse`, `adm-expire`, `adm-revoke`. Each calls `adm-next` and refuses
    `adm-illegal`, mints its successor under the same revoker (§5d,
    `:336-342`), appends its `KC74` entry before it returns, and refuses if
    the append fails. Refuse adds the digest to the bar list.
  - Accessors for digest, floor, term and run id, each threading the
    porttype back.
  - The cell runs only bytes it holds under the admitted digest.
  - At start, an `admit` entry with no end becomes an expiry, `lim-cell`.
- **Phase 156 rows:** V1 a run with no admission is refused; V2 each
  transition consumes its predecessor (a second use fails to check, a
  checker-refusal fixture); V3 a revoke reaches the live successor; V4 a
  refused digest is refused at a fresh mint; V5 bytes changed after the close
  are not run. Mutants: M-FORGE (the mint takes `Unit`: V1's fixture
  checks), M-REVOKER (a successor minted under a fresh revoker: V3),
  M-BAR (refuse forgets the digest: V4).
- **Size:** L, 200 to 300 lines.
- **Build rule:** applies; an emission change, so `C2 == C3` is the first
  agreement and `C1 != C2` alone reports a correct build.

### Step 5: the floor at each start (stops on `SC3`/`E77`, `SC9`, `UP2`)

- **Target:** the cell's start in `UP2`'s module; `SC3`'s filter derivation;
  `SC9`'s rule derivation.
- **Change:**
  - From the admission's floor, derive `SC3`'s filter: every syscall outside
    the floor returns `SECCOMP_RET_USER_NOTIF`; `seccomp` and `prctl` return
    `SECCOMP_RET_ERRNO`; `socket` refuses every family and type not named;
    `execve` and `execveat` refuse after the cell's own; `ptrace`,
    `process_vm_readv`, `process_vm_writev`, `perf_event_open` and
    `pidfd_getfd` refuse; no rule returns `SECCOMP_RET_LOG`.
  - The supervisor reads each notification, appends the attempt, answers an
    errno, and never sets `SECCOMP_USER_NOTIF_FLAG_CONTINUE`.
  - Derive `SC9`'s rules: the declared inputs read-only, the scratch
    directory read-write, the named TCP ports, abstract unix sockets and
    signals scoped at ABI 6. On an unprivileged cell, `no_new_privs`; on the
    canonical, privileged cell, the `execve` refusal holds the privilege row
    (design §5c, `:316`).
  - The start refuses, and records why, when the listener cannot be
    installed, the record cannot be appended, or the Landlock ABI reads below
    6.
- **Phase 156 rows:** F1 the derived filter for a fixture floor, read back,
  holds no `SECCOMP_RET_LOG` and refuses `seccomp` and `prctl`; F2 on this
  rung, a stage 2 start is refused with cause Landlock ABI 0, recorded; F3
  (Landlock host) a fixture program's `openat` outside its inputs is refused
  and its attempt recorded before the call returns; F4 a fixture's `socket(AF_INET6, SOCK_DGRAM)`
  with no family named is refused; F5 the supervisor killed, the next
  refused call answers `ENOSYS` and the program does not proceed. Mutants:
  M-LOG (the default action `SECCOMP_RET_LOG`: F1, and F3 sees the call
  run), M-PRCTL (`prctl` allowed: F1), M-BESTEFFORT (the start goes on
  without Landlock: F2).
- **Size:** M, 100 to 150 lines (design §6).
- **Build rule:** applies.

### Step 6: stage 1 (stops on `UP2`, `UP3`, `UP11`, `UP12`, `UP13`, `UP15`, `UP17`, `UP18`)

- **Target:** `lib/runtime/admission.chiral`, the stage 1 driver.
- **Change:** over `AdmU`, run each static judge inside `UP2`'s caps, the
  program executing nothing; collect `UP3` records; a hit, a checker bomb
  answering `v-fuel` (`lib/typing/kernel-core.chiral:39-43`) or an escape
  shape gives `ev-static-hit`; the checker accepting every def at a bound
  form other than fuel with no detector firing gives the checker route;
  otherwise `ev-static-clean` and `adm-to-battery`.
- **Phase 156 rows:** S1 a hostile fixture per judge refuses; S1b a clean
  fixture reaches battery. Mutant: M-S1 (one judge's hit ignored).
- **Size:** M.
- **Build rule:** applies.

### Step 7: stage 2 and the battery route, `UP22` folded (stops on `UP3`, `UP5`, `UP23`, `N75`, step 5)

- **Target:** `lib/runtime/admission.chiral`, the stage 2 driver and
  `adm-battery-route`.
- **Change:** on the canonical profile, `AdmB` admits the battery's own runs
  over `UP23`'s corpora alone, each inside step 5's floor, outputs leaving
  only as verdicts. `adm-battery-route` is `UP22`'s predicate: the record
  covers every Shard 8 class, no failing verdict, no evidence verdict
  standing alone (requirement 4). Any failing verdict refuses. Each run
  draws on the term (`adm-draw`).
- **Phase 156 rows:** B1 a record missing one class does not move; B2 an
  evidence verdict alone does not move; B3 a failing verdict refuses; B4 the
  term runs out mid-battery and the admission expires. Mutants: M-EVID
  (evidence counted as a pass: B2), M-COVER (one class skipped in the
  coverage count: B1).
- **Size:** M.
- **Build rule:** applies.

### Step 8: stage 3 (stops on `UP1`, `N74`, inbound verify at the port, step 7)

- **Target:** the stage 3 driver.
- **Change:** `AdmA` runs at the fuel bound inside the floor, use runs
  included, the battery's per-run instruments off, the attempt log and the
  witness recorder on; each output leaves verified at its declared type at
  the cell's port and its digest goes to `KC74`.
- **Phase 156 rows:** A1 an output that fails its type at the port does not
  leave; A2 an attempt outside the floor in a use run is refused and refuses
  the program. Mutant: M-PORT (an output passed unverified: A1).
- **Size:** M.
- **Build rule:** applies.

### Step 9: stage 4 and release (stops on `N88`, `N87`, `KC84`, `CK22`, `UP11`, step 3)

- **Target:** the move to checked.
- **Change:** the checker route: every def at one of the four bound forms, a
  fuel-form def also holding a clean battery record, no open-hole detector
  firing, and `N88` agreeing over every witness since admission (design §5e,
  `:386-393`); then the `release` ceremony and `KC84`'s dedication of the
  target grants, a grant neither the types require nor any witness exercised
  dropped unless the person names it again.
- **Phase 156 rows:** C1 grades requiring a reach outside the target refuse
  the move; C2 an unexercised target grant is dropped; C3 a grade-0 right a
  run exercised refuses the move and registers a checker defect. Mutant:
  M-OVER (the unexercised grant kept: C2).
- **Size:** M.
- **Build rule:** applies.

### Step 10: early use on a profile that admits it (stops on step 3, step 7, `KC97`, `KC98`, profile ceremony settings, inbound verify at the port)

- **Target:** `lib/runtime/admission.chiral`, the early-use grant.
- **Change:** the grant's two constructors, one taking the closed
  `early-use` run, one taking a recorded guard evaluation (design §5a,
  `:246-265`); the guard's conformance at load (a non-empty required class
  set that includes the output bomb); each output marked with the digest and
  stage 2 (`KC97`); use runs never counted toward the battery's coverage;
  the grant consumed at the move to stage 3.
- **Phase 156 rows:** E1 the canonical profile admits no use run in stage 2;
  E2 a guard that reads no record fails conformance; E3 a use run's output
  carries the mark; E4 a use run does not move the coverage count. Mutants:
  M-FLAG (a profile setting constructs the grant: E1), M-COUNT (use runs
  counted: E4).
- **Size:** M, 50 to 100 lines (design §6).
- **Build rule:** applies.

### Step 11: the canonical term (stops on `UP23`)

- **Target:** the canonical profile's three limits.
- **Change:** fuel total, run count and deadline from `UP23`'s measured
  battery time on the canonical corpora, the measurement and its host
  recorded beside the figures (design question 9). Finite for stages 2 and 3
  alike (`:347-349`).
- **Phase 156 rows:** T1 the canonical figures are finite and the battery
  fits inside them on the measured host.
- **Size:** S.
- **Build rule:** applies if the figures live in `lib/`.

## 4. Conformance gate

- **Baseline:** no Phase 156 in `tools/test/run-tests.sh` (`run_phase`
  lines end at 147, `:436`). No admission, stage or term exists in the tree
  (design §2).
- **Expected:** after step 2, Phase 156 prints L1 to L7 green with each of
  M-SKIP, M-UNBAR, M-EDGE, M-CLOCK and M-PTRACE turning its rows red. Each
  later step adds its rows and mutants under the same phase. F3 and F4
  print as rows only on a Landlock host; on a host without it the phase
  prints F2 and names F3 and F4 unrun with the measured ABI, which counts
  as neither green nor a pass of the floor.
- **Named phase:** Phase 156, `admission.sh`.
- **Mutant:** every row above names its mutant, each a file under
  `tools/test/samples/e359/` the script compiles and runs. M-SKIP is the
  one that matters most: it lets unchecked code reach accepted with no
  battery run, the collision design §3 item 2 names, and L1 and L2 catch it.
  M-LOG is the floor's: a filter that logs and allows passes every check
  that reads the record alone, and F1 and F3 catch it.
- **Done when:** Phase 156 runs every row of steps 1 to 11 green on HEAD
  with every named mutant red, on a host with Landlock, and until steps 3 to
  11 land the element's ledger row reads built for steps 1 and 2 only.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The prerequisites of §2, each in its own lane: `KC74`, `KC75`, `KC76`,
    `KC82` (and its N1), `KC83`, `KC84`, `KC92`, `KC97`, `KC98`; `N74`,
    `N75`, `N87`, `N88`, `N89`; `SC3` (`E77`), `SC9`; `UP1`, `UP2`, `UP3`,
    `UP5`, `UP11`, `UP12`, `UP13`, `UP15`, `UP17`, `UP18`, `UP23`; `CK22`;
    `bridge/C5`; `E248`.
  - Lighter profiles' ceremony settings: `Profile` holds none
    (`lib/typing/kernel.chiral:69-70`); the owner is `KC82`'s profile
    conformance, with `KC98` for the ask ordering.
- **Owed to rows, from this run:**
  - `syscall-custody/SC9`: this rung's 6.12.109 kernel answers `ENOSYS` to
    `landlock_create_ruleset` (measured 2026-11-19). `SC9`'s design owes the
    answer for a kernel without Landlock: a second realization of the path
    floor, or the refusal this SPEC takes. Until then stages 2 and 3 never
    start on this rung.
  - `unknown-program/UP2`: the cell's filter takes step 5's notifier form;
    its row's "log mode" revisit (design §7) now has pinned grounds,
    `SECCOMP2MP69:672-675` and `:606-614`.
  - `unknown-program/UP22`: the roster row still reads `open`, `unminted`
    (`docs/arcs/unknown-program-arc.md:173`); the mint packet's fold edit,
    state `folded` with `E359`, is owed, and `UP3`'s row (`:154`) and the GX
    to G0 edge (`:111`) repoint with it.
  - The design's prior art calls seccomp(2) unpinned; it is pinned as
    `SECCOMP2MP69`. A `revisit` of the design's Prior art and §7 research
    line can strike that item.
- **Research owed**, the design's one `research` run, plus: notifier
  supervisors in container runtimes; the `landlock` crate's best-effort
  mode; the Landlock userspace API.
- **Session residue from the design**, unchanged: requirement 5's text, the
  ceremony bank's Shard 2, attack-position Shard 8's admitting
  sub-position, the ten bug-class rows, the goal condition (MO192).
- **Follow-on:** none past the rows above. Every `E#` named here is minted:
  `E32`, `E76`, `E77`, `E213`, `E248`, `E359`.
- **Related:** [[arcs/parts/unknown-program-UP25]],
  [[arcs/unknown-program-arc]], [[arcs/key-custody-arc]],
  [[arcs/enforcement-arc]], [[arcs/syscall-custody-arc]],
  [[decisions/decision-capability-model]], [[decisions/decision-ceremony]],
  [[decisions/decision-census-gates]], [[working-discipline]].
