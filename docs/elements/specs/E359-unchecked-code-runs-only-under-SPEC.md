---
element: E359
slug: unchecked-code-runs-only-under
title: "**Unchecked code runs only under an admission: an admit ceremony mints it, four stages narrow what it may do, and unchecked time ends …"
design: arcs/parts/unknown-program-UP25.md
status: audited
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
- **Chosen shape:** Shape A with A1 (design §5, `unknown-program-UP25.md:190-197`):
  one linear, revocable admission value per program, held by the run cell,
  its stage carried by its type, with `UP22`'s predicate folded in as the
  guard of the moves to accepted and to checked (§5g, `:483-491`). The early
  use of stage 2 is the author's ruling at `records/author-calls.md:797`, given
  its shape at `:230-300`. Not re-argued here.
- **What lands, by file:**
  - `lib/runtime/admission.chiral` (new, prefix `adm-`): the stage law, the
    term, the canonical floor law (step 1); the four stage types, their
    kept constructors, the mint, the transitions and the accessors (step 4);
    the stage guards (steps 6 to 9); the early-use grant (step 10). It holds
    no `extern` and no `porttype`, and adds no crossing.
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
uncommitted edits (none under the targets below); re-measured by the SPEC
audit at `a935071e`.

### The prerequisites, measured

Most of this element composes rows that hold no code yet. Each row's state is
read from its arc's roster or the ledger, not from the design's table.

| prerequisite | E359 takes from it | state, measured | stops step |
|---|---|---|---|
| `syscall-custody/SC1`, `E76` | the crossing registry the floor's names resolve through | built (ENFORCED), `docs/elements/ledger.md:199`; `docs/arcs/syscall-custody-arc.md:176` | none |
| `E32` clock port | `Clock` and `TimeR` for the term's deadline | declared: `lib/ports/clock.port:17`, `:21-23`, `:32`. `time-mono` has no row among the 46 of `crossing-wraps`, so it reaches no native lowering: `prog/samples/e42_supervisor_accept.prog:10-14` passes the checker and stops at emit for it; `nb-sys-clock-gettime` is built and bound by no routing row (`docs/arcs/sys-face-arc.md:181`) | none for the type (steps 1, 2) |
| `clock/TI2` | the monotonic read routed to its floor, so the cell's supervisor reads the deadline natively | open, unminted, `docs/arcs/clock-arc.md:147` | 4, 7, 8 |
| `lib/lowering/tal/crossing-wraps.chiral` | the 46 crossings the floor classifies | built, `:22` | none |
| `E248`, SHA-256 | the admitted bytes' digest | `design`, `docs/elements/ledger.md:501`. Its SPEC is audited; step 1, `lib/evidence/pin-text.chiral`, is built (Phase 50) and holds no hash (`:7`); the hash is its step 3, `evidence/sha256`, unbuilt (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:147`). A grep for a SHA-256 or Keccak sponge `def` in `lib/` and `prog/` returned none | 3 (the prompt and verdict-record digests), 4 |
| `key-custody/KC82` | the run, the closed `Use` set, the close value | roster `designed`, `docs/arcs/key-custody-arc.md:551`; its design reads `status: blocked`, `needs-author: [N1]` (`docs/arcs/parts/key-custody-KC82.md:8-9`). `docs/decisions/decision-ceremony.md:243-258` gives the session's reading of N1 for the author's veto and leaves the response profile-set | 3 |
| `key-custody/KC74` | the record every event appends to | open, unminted, `docs/arcs/key-custody-arc.md:498` | 3, and every step after it that records |
| `key-custody/KC75`, `KC76`, `KC83`, `KC92` | prompt, invoke capability, factors, allowance | open, unminted, `:499`, `:500`, `:552`, `:618` | 3 |
| `key-custody/KC84` | the release dedication | open, unminted, `:553` | 9 |
| `key-custody/KC97`, `KC98` | the unvetted mark at a seam; the ask ordering | open, unminted, registered from this element (`:695`, `:696`) | 10 |
| `enforcement/N89` | the revoker and forwarder, and the membrane a capability-typed output leaves under | open, unminted, `docs/arcs/enforcement-arc.md:1696`, blocked on `N57` and `N54`; its 2026-11-19 EN-96 flag carries the membrane | 4, 8 |
| `enforcement/N54`, after `N53` | a type whose constructors its module keeps: only `runtime/admission` builds or cases open a stage value | open, unminted, `docs/arcs/enforcement-arc.md:608`, GAP-28; its blocking condition `N53` (`:607`) specced as `E331`, ledger `design` (`docs/elements/ledger.md:584`) | 4 |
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
| `unknown-program/UP22` | folded here (design §5g) | `folded`, `E359`, `docs/arcs/unknown-program-arc.md:173`, the mint packet's arc edit (`unknown-program-UP25.md:667-668`) made at `a935071e` with `UP3`'s row (`:154`) and the GX to G0 edge (`:111`) | none |
| inbound verify at the port, `bridge/C5` | outputs verified at their declared types | CUT in code (`docs/definitions/status-ledger.md:236`); `C5` open, `docs/arcs/bridge-arc.md:71` | 8, 10 |
| profile ceremony settings | the holders, the guard, the term figures | absent: `Profile` carries name, ports, target, memory and total and nothing else (`lib/typing/kernel.chiral:69-70`) | 10, 11 |

Three steps land on what exists: 0, 1 and 2. Steps 3 to 11 stop until their
rows land, and the table names which.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the admission as a linear value (§4 Shape A, `:134-150`) | a value the cell has no constructor for outside the ceremony's close, its stage in its type | No module keeps a constructor today: `def->export` gives every `def` and `data` an export and no visibility (`lib/module/loader.chiral:201-209`), so any module builds or cases open any `data` value, GAP-28. The form that keeps a constructor to its module is `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`), open and blocked on `N53`. A `porttype` is an opaque q1 atom with no constructor (`lib/capability/secret.chiral:18-21`), but it holds no pure value, and a `.chiral` file may hold no `porttype` or `extern` (`docs/decisions/decision-program-kinds.md:137-140`, settled; refused at load by `N46`, specced as `E335`). An extern that mints one is callable from any module that imports its port, as `secret-seal` is (`lib/capability/secret.chiral:36`). Porttypes minted by crossings would put the stage law, the guard and the `KC74` append inside hand-written TAL wrappers (`lib/lowering/tal/sys.chiral:223-227` is the form), or leave each transition crossing a bare rewrap any importer calls with forged evidence | **constrains.** The admission is four linear `data` types, one per stage of unchecked time (step 1's `AdmStage`), each holding `N89`'s revocable capability, so each is linear by `E242`'s rule (Phase 45). `N54` keeps their constructors to `runtime/admission`: a construction or a case open in any other extent is refused at load. The mint and the transitions are that module's own defs. Step 4 stops on `N54` |
| the mint's gate | "no constructor outside the ceremony's close" | reach by type is `KC76`'s, unbuilt | **constrains.** The mint takes the `admit` run's close value, linear, as its argument, so no call typechecks without a closed run. The same holds for the early-use grant's ceremony constructor (`:237-240`). Steps 4 and 10 |
| each transition's evidence | each stage change consumes the previous stage's value, guarded by `UP22`'s predicate over `UP3`'s verdict records (`:134-142`) | a kept constructor on the admission stops a forged stage and leaves the evidence open: a `UP3` record any module can build lets any holder of the previous stage pass the guard with an invented verdict | **constrains.** Each transition takes evidence whose constructor its producer keeps under `N54`: `KC82`'s close, `UP3`'s verdict record, `N88`'s agreement, the term's `term-out`. `UP3`'s keeping its constructor is owed to its row (§5). Steps 4, 6, 7, 9 |
| the stage law (§5a, §5d) | a total table of stages, events and ends | pure data and a total function, which the language holds without help (`lib/typing/effects.chiral:9-30` is the shape: a names list and total functions over it) | agrees. Step 1. Its events are the law's alphabet and carry no authority; the authority is step 4's kept constructors and the evidence each transition takes |
| the term's deadline (§5d, `:396-401`) | read from the instance clock with its trust state | `time-mono` reads the trusted monotonic anchor and answers `time-err` on failure (`lib/ports/clock.port:4`, `:21-23`, `:32`); there is no wall clock (`:7-8`). It has no native lowering yet (the `E32` and `clock/TI2` rows of the prerequisite table). The admission is a linear value in the cell's memory and the record is never read back as its authority (§5e, `:426-428`), so an admission never outlives the cell process and never meets a second boot | **constrains.** The deadline is a monotonic instant read by the cell's supervisor on its own `Clock`, never the program's fixed clock (`UP2`); `time-err` is the trust state below the floor and counts as past the deadline. A monotonic deadline needs no wall-clock trust, which `TI1`'s record carries for instants. A cell that ends holding an admission ends it: the next start finds an `admit` entry with no end and appends an expiry, cause `cell ended`. This stays inside §5d's four ends. The read stops steps 4, 7 and 8 on `TI2` |
| the floor's effects (§5c, `:331`) | names resolved into `UP1`'s row and `SC3`'s filter | crossings are names in `crossing-wraps` (46 rows); the effect row is a names list (`lib/typing/effects.chiral:9-30`) | agrees; step 1 classifies every crossing as nameable or excluded on the canonical profile, and the judge's census refuses an unclassified one |
| refuse and record (§5c, `:331`; question 11) | a refusing action, recorded by the cell before the call returns | measured through `tools/contain/contain.sh` on this rung (6.12.109): `/proc/sys/kernel/seccomp/actions_avail` reads `kill_process kill_thread trap errno user_notif trace log allow`. `SECCOMP_RET_LOG` runs the call (`.planning/sources/SECCOMP2MP69.txt:672-675`). `SECCOMP_RET_USER_NOTIF` forwards the call to a supervisor, and with no supervisor attached, the listener never installed or its descriptor closed, the filter returns `ENOSYS` (`:606-617`), which fails closed. A filter of higher precedence silences the notifier (`:622-624`), and a filter that allows `seccomp(2)` or `prctl(2)` lets the program install one (`.planning/sources/SECUNOT2MP69.txt:960-966`, FD-152 row 54). `SECCOMP_USER_NOTIF_FLAG_CONTINUE` races on pointer arguments (`:952-958`, FD-152 row 53). The `arch` word must be checked, x86-64 and x32 share it, and a rule keyed on `nr` without `__X32_SYSCALL_BIT` is bypassed (`SECCOMP2MP69:340-348`, `:361-395`, FD-152 row 51). A filter answers per call and holds no state, so it cannot tell the cell's own `execve` from a later one | **constrains.** The filter is an allow-list; every call outside it, `seccomp`, `prctl` and the named refusals among them, returns `SECCOMP_RET_USER_NOTIF`, so every refusal is appended. A foreign `arch` or a set x32 bit returns it too. The supervisor appends the attempt and answers with an errno, and never sets `CONTINUE` on a call the program made. No rule returns `SECCOMP_RET_LOG` or `SECCOMP_RET_ERRNO`, and step 5's judge reads the filter for both. The cell refuses to start when the listener cannot be installed or the record cannot be appended. How the cell's own image is entered with `execve` refused after it, an image loaded without `execve` or the one call answered before any program code exists, is `UP2`'s design (§5). Step 5 |
| paths and ports by Landlock (§5c, `:332`) | Landlock at ABI 6 on the 6.12 rung | measured on this rung through `tools/contain/contain.sh`: `landlock_create_ruleset(NULL, 0, LANDLOCK_CREATE_RULESET_VERSION)` (syscall 444, x86_64) answers `-1`, `errno 38`, `ENOSYS`. This kernel has no Landlock built in; the design's ABI reading is upstream 6.12's | **constrains.** A start that cannot realize the floor cannot hold it, so the cell refuses to start stages 2 and 3 when the Landlock ABI reads below the one the floor needs, and records the refusal. On this rung that refusal is the live row; the positive rows of step 5 run only on a host whose kernel has Landlock. Whether `SC9` owes a second realization of the path floor for kernels without it is `SC9`'s design (§5 residue) |
| the cell's supervisor | (silent) | `lib/runtime/supervisor.chiral:100-136` polls fds and fires alarms over a linear `Clock`; it passes the checker and does not emit native, `time-mono` and `notify` having no lowering (`prog/samples/e42_supervisor_accept.prog:10-14`). `lib/runtime/proc.chiral:193-228` spawns under a cgroup, a deadline and a grace | agrees in shape. The notifier's listener is one more polled descriptor, and the term's deadline one more alarm, once `TI2` lowers the read. Which module carries them is `UP2`'s |
| the phase number | first free, `records/author-calls.md:73`, the rule at `tools/test/run-tests.sh:358` | `run_phase` lines run to 147 (`:437` at HEAD; the working copy carries another lane's uncommitted hunks). SPEC claims: 150 E209, 151 E351, 152 E354, 153 E355, 155 E213, 157 E198 (`docs/elements/specs/E198-bounds-census-SPEC.md:25`, committed at `17b4dfc3`, naming 156 as this SPEC's). 154 is left to E358 by E213's SPEC (`docs/elements/specs/E213-gate-witness-SPEC.md:193-196`), and E358's SPEC, committed at `b0ea7552`, reuses 153 against E355's earlier claim and moves at its audit, so 154 stays its. E356's SPEC is an unfilled scaffold with no phase | **Phase 156.** Step 0 re-checks; if E356 takes 156 first, this element moves to the next free number |

- **Constraints carried into §3:** four linear stage types whose
  constructors `runtime/admission` keeps under `N54` (step 4); each
  transition's evidence is kept by its producer (steps 4, 6, 7, 9); the mint's
  argument is the close value (steps 4 and 10); step 4 adds no crossing and
  is no emission change; the deadline is the supervisor's monotonic instant,
  read once `TI2` lowers it, and a cell's end is an expiry (steps 1 and 4);
  the filter is an allow-list whose every refusal is a notification, the
  `arch` word and the x32 bit checked, no `RET_LOG` or `RET_ERRNO`, no
  `CONTINUE` on a call the program made (step 5); a start without Landlock
  is refused and recorded (step 5); the digest bar is read at every start of
  every live admission and at the mint (step 4); an output at a capability
  or token type leaves the port only wrapped under the admission's revoker
  (step 8).
- **Refusals:** none of the design's shape. The code constrains it at each
  row marked so above and admits it at each once `N54` lands. The draft's means, three
  porttypes minted by crossings, is withdrawn: a `.chiral` file may hold no
  `porttype` (`decision-program-kinds.md:137-140`), and a transition crossing
  callable from any module with forged evidence keeps no stage.

### Prior art

- **The design's rows.** FD-175 §1, the consumer validates; FD-65, the
  caretaker; FD-71, ambient authority remaining (design, Prior art).
  FD-221 (`records/findings.md:6422`) pins the capability model's precedents,
  Redell's caretaker among them, which `N89` builds on.
- **Admission flows of published systems** (FD-224, `records/findings.md:6490`,
  its "Bears on `E359`" paragraph at `:6510`). Every published revocation is
  pushed to programs that already ran and blocks their next launch
  (APPLEPSG:6374-6376, IOSDMA:299, PLAYPROT:121), and macOS before Ventura
  checked at first launch alone (MITRE1553:119), the case for step 4's bar
  read at every start. No pin records a person's override beside the
  evidence shown (`:6506`), which step 3's prompt digest records. Digest
  binding over per-source grants (ANDALT:793, IOSINST:85) holds step 4's
  mint as written. Step 8's port rule rests on item 2's membrane
  (`docs/decisions/decision-capability-model.md:47-53`, Miller's membrane at
  `MILLERRC:2829-2833`), not on FD-224.
  ⚑ *2026-11-19: the prior art named no admission flow; FD-224 pins them and
  `docs/arcs/parts/unknown-program-UP25.md` was amended against it
  (`records/unknown-program.md` UP-01).*
- **seccomp's actions are pinned.** The design read seccomp(2) live and
  called it unpinned (`unknown-program-UP25.md:633-636`). It is pinned:
  `.planning/sources/SECCOMP2MP69.txt` (man-pages 6.9, `raw`, pinned
  2026-11-07, sha256 `5fb9486b…`), with seccomp_unotify(2) beside it as
  `SECUNOT2MP69`, both cited by FD-152 rows 53 and 54. The `RET_LOG`,
  `USER_NOTIF` and precedence facts above resolve into those pins.
- **Supervisors on `USER_NOTIF`.** Container runtimes intercept syscalls
  through a notifier supervisor (LXD and Incus syscall interception, the OCI
  runtime spec's `listenerPath`). Unpinned; owed to the design's `research`
  run.
- **A Landlock absent from the kernel.** FD-208 (`records/findings.md:6127`)
  pins Chromium's best-effort namespaces and systemd's opt-in defaults, which
  assume the hardening must never stop the program, and reads
  `records/author-calls.md:612` as refusing that for the canonical profile.
  The start fails closed on the same ground. The Rust `landlock` crate's
  best-effort compatibility is the same precedent, unpinned, owed to the
  design's `research` run beside the Landlock userspace API the design read
  live.
- **Admitting a call by its arguments** (step 5's sealed variant). FD-226
  (`records/findings.md:6532`): a filter reads the number, the arch word, the
  instruction pointer and six 64-bit argument registers and follows no
  pointer (LXSECCOMPH:59-60, LXSECCOMPRST:26-27), so every published policy
  tests an argument as two 32-bit halves against a constant or a mask
  (OSSHSBSECCOMP:105-112, LSECRULEADD3:289-290), and refuses a call whose
  argument is a pointer outright (`clone3`, CRSBBASE:180-181). Chromium and
  Firefox admit `PR_SET_DUMPABLE` with any second argument
  (CRSBPARAMS:180, FFSBFILTER:804-806); step 5 admits it at 0 alone. An
  exact allow-list match on both halves fails closed under the width bypass
  that reached deny-lists (OSSSECCOMP:137, `:166`). What the filter cannot see
  of `execveat`, its path, argv and envp, the supervisor reads, against
  seccomp_unotify(2)'s warning that a notifier "must not be used to make
  security policy decisions" (SECUNOT2MP69:947) because a continued call
  races on rewritten arguments (`:955-958`), from "another thread, or even
  by an external attacking process" (`:1768-1769`); the page admits a
  continue only where "another security mechanism or the kernel itself will
  sufficiently block the system call if its arguments are rewritten"
  (`:979-981`). Step 5 continues one call, in a process with no party that
  can write its memory, and `SC9`'s execute rule bounds a rewritten path or
  descriptor; a rewritten argv or envp rests on the first bound alone, and
  step 5 says so. `execveat` ignores the
  descriptor for an absolute path and refuses a relative one on a
  non-directory descriptor (EXECVEAT2:58-62, `:144-148`), so the empty path
  is read and not assumed. No pinned source continues an `execve` from a
  notifier; FD-215 item 5 (`records/findings.md:6303`) pins `execveat` on
  `O_PATH` entering the inode it checked.
- **Constructors kept by their module.** `N54`'s row names Haskell 2010's
  export list, a type named without its constructors, unpinned and owed to
  `N54`'s own research.
- **Queries.** A grep of `records/findings.md` on 2026-11-19: `Landlock`
  matched FD-124 (`:4196`, named and unpinned) alone; `best-effort` matched
  FD-208 (`:6127`) as above, and three unrelated rows; `USER_NOTIF` and
  `unotify` matched FD-152 alone.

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
  - `UP22`'s roster row still reads `folded` with `E359` (it does at
    `a935071e`).
- **Size:** S.

### Step 1: the admission law (lands now)

- **Target:** `lib/runtime/admission.chiral`, new, imports the preludes,
  `ports/ports` for `TimeR`, and nothing from the compiler.
- **Change:**
  - `AdmStage`: `adm-unchecked`, `adm-battery`, `adm-accepted`,
    `adm-await-release` (the checker route held, the `release` run not yet
    closed; unchecked time goes on, and the term still runs). Checked is no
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
    to `adm-await-release` on `ev-checker-route`, and `adm-await-release` to
    `end-checked` on `ev-release-closed`, the canonical profile's order;
    battery to accepted on `ev-battery-route`; any stage to `end-refused` on
    `ev-static-hit` (unchecked only) or `ev-fail`; any stage to
    `end-revoked` on `ev-withdrawn`. Every other pair is `adm-illegal`,
    `ev-battery-route` in unchecked among them (no battery has run), and
    `ev-release-closed` in any stage but `adm-await-release`.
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
    `SC3` cannot refuse. The secret externs have no `crossing-wraps` row
    (`records/lenses/gaps.md:503`) and are listed for their reason, so a
    later row cannot make them nameable in silence. `adm-floor-check :
    AdmFloor -> FloorR` refuses a name absent from `crossing-wraps`, a name
    in `adm-excluded`, and a duplicate.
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
    the legal edges; 4 stages by 7 events, 28 pairs.
  - **L2** `ev-battery-route` in unchecked is `adm-illegal`; accepted never
    returns to battery; `ev-release-closed` outside `adm-await-release` is
    `adm-illegal`.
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
  deadline: L4); M-CLOCK (`time-err` answers `term-ok`: L5); M-SPAWN
  (`raw-proc-spawn`, a process-right crossing, dropped from `adm-excluded`:
  L6, L7); M-RELEASE (accepted goes to `end-checked` on `ev-checker-route`
  with no release: L1).
- **Size:** M, 180 to 250 lines across the three files.
- **Build rule:** `prog/` judge. Build-new, test, promote.

### Step 3: the three `Use` members and the record (stops on `KC82`, `KC74`, `KC75`, `KC76`, `KC83`, `KC92`, `E248`)

- **Target:** `KC82`'s module, wherever its build puts the closed `Use` type;
  `KC74`'s entry type.
- **Change:**
  - `admit`, `early-use`, `release` as members, each with its ask in the
    total ask function (`KC82.md:249`), its labels, and its prompt fields
    (design §5b, `:302-322`; the early-use prompt at `:247`). The canonical
    profile names the run cell's front end as the one holder of `admit`'s
    invoke capability and names no holder for `early-use`.
  - The `admit` close value, linear, carrying run id, digest, admitting user,
    invoking work, factor kinds, floor, target grants, term and profile, the
    argument step 4's mint takes.
  - The admission's entry kinds in `KC74` (design §5e, `:405-421`): admit,
    stage change with the verdict-record digests, renewal, refusal, expiry,
    revoke with its revoker, per-run output digest, guard evaluation.
  - The `admit` and `early-use` close entries carry the digest of what the
    prompt showed, the prior record, the verdict records and the classes
    pending (`:416-420`), so an override is recorded beside the evidence the
    person decided on. The digest is taken over the prompt's rendered
    fields as `KC75` hands them to the person, not over a later re-render,
    with `E248`'s SHA-256, as are the verdict-record digests above.
  - A bar entry kind, carrying its writer and the digest it bars (`:421`),
    and whether it bars or lifts. Under question 16's option (a)
    (`records/author-calls.md:802`, unreviewed), which this
    SPEC builds, the writer is a closed sum of two members: the cell, the
    one writer of a bar, on a refusal (step 4's `adm-refuse`), and the
    revisit that overturns the refusing verdict, the one writer of a lift
    (design question 8, `:503`). The entry's constructors pair each act with
    its writer, so no other writer, and neither member on the other's act,
    is constructible.
  - What question 16's option (b) would add, not built here: a third writer
    member, a position the user model names, exercising a bar-writer
    capability, a `KC92` allowance "bar a digest" granted through the user
    model (`docs/decisions/decision-capability-model.md:65-66`, item 3); its
    entry names the position, runs no ceremony since it lowers authority
    (design question 7), and its lift takes the writer's position and a
    fresh `admit` at the canonical ask (`:529-538`). A list from outside the
    instance enters only through that position's work, verified at the port
    and recorded with its source (`:535-538`). (b) adds a member to the
    writer sum and moves nothing in step 4's read. Option (c) would add a
    feed signer as a writer of its own, the outside list read by the cell at
    each start and authenticated by its signer (`:539-541`), which adds a
    second source to step 4's read.
  - The census of live admissions (design §5f, `:468`), under
    `docs/decisions/decision-census-gates.md`: an `admit` entry with no end
    entry is one live row.
- **Phase 156 rows:** R1 each event writes its entry kind and a start with
  the record broken is refused; R2 the census counts a fixture record's live
  admissions; R3 an `admit` and an `early-use` close over a fixture prompt
  each carry that prompt's digest, a close over a second prompt carries a
  different one, and a bar entry carries its writer and digest, a bar
  written by any member but the cell and a lift written by any member but
  the overturning revisit each failing to construct (checker-refusal
  fixtures). The `early-use` arm runs under a fixture profile that names a
  holder, so it prints once the profile ceremony settings exist (step 10's
  prerequisite) and is named unrun before then.
  Mutants: M-NOREC (a stage change appends nothing: R1), M-LIVE (an expiry
  not counted as an end: R2), M-PROMPT (the close entry carries the digest
  of the empty prompt: R3), M-LIFT (a lift constructor taking the cell as
  writer: R3's lift fixture checks).
  ⚑ *2026-11-19: this step recorded no prompt digest and no bar entry. The
  design's §5e gained both against FD-224 (`records/unknown-program.md`
  UP-01); R3 and M-PROMPT are added.*
- **Size:** M, 80 to 140 lines.
- **Build rule:** applies.

### Step 4: the admission value (stops on step 3, `N54`, `N89`, `E248`, `UP2`, `TI2`)

- **Target:** `lib/runtime/admission.chiral` alone. No `extern`, no
  `porttype`, no `crossing-wraps` row.
- **Change:**
  - Four linear `data` types, `AdmU`, `AdmB`, `AdmA`, `AdmR`, for the four
    stages of step 1's `AdmStage`, each holding the digest, the floor, the
    term, the run id and `N89`'s revocable capability (`1` quantity, so the
    type is linear by `E242`). Their constructors are kept to this module
    in `N54`'s form, so a construction or a case open in another extent is
    refused at load.
  - The mint `adm-mint`, taking `(1 c AdmitClose)`: copies the bytes into
    the cell's store, digests them with `E248`'s SHA-256, refuses a digest
    on the cell's bar list, sets the deadline from the supervisor's
    monotonic read (`TI2`), mints revocable under one `N89` revoker the cell
    holds, and builds `AdmU`.
  - Transitions, one def per legal edge of step 1, each consuming the
    previous stage's value and the edge's evidence, a value its producer's
    constructor is kept for: `adm-to-battery` (stage 1's `UP3` records,
    step 6), `adm-to-accepted` (the battery route, step 7),
    `adm-to-release` (the checker route, step 9), `adm-checked` (the
    `release` close, step 9), `adm-refuse`, `adm-expire` (a `term-out`),
    `adm-revoke`. Each calls `adm-next` (`adm-expire` reads `adm-draw`'s
    `term-out` instead) and refuses `adm-illegal`, builds its
    successor under the same revoker (§5d, `:353-359`), appends its `KC74`
    entry before it returns, and refuses if the append fails. Refuse adds
    the digest to the bar list and appends step 3's bar entry, writer the
    cell, unless its cause is a bar entry already standing for that digest.
  - The bar read at every start. `adm-start`, one def per stage type,
    called by the cell's start (step 5) before every run of every live
    admission, reads the bar list for the value's digest, as the mint does.
    On a hit it consumes the value through `adm-refuse` with `ev-fail`, its
    cause the barring entry's id and writer, so the admission ends
    `end-refused` with the barring entry as cause and `adm-reentry` gives
    `re-barred`; otherwise it threads the value back. A refusal by the bar
    appends its refusal entry and no second bar entry.
  - The cut mid-run. `adm-bar-cut`, called by the cell after every bar
    entry is appended, takes each other live admission of that digest the
    cell holds through `adm-refuse` with the same cause, which cuts it under
    its own revoker and kills its running instance, as the refused row does
    (design §5d, `:361-376`). Under (a) the call follows the cell's own
    `adm-refuse`, since the cell writes every bar. The bar is keyed to the
    digest, so another person's admission of the same bytes is reached. The
    bar is an input the cell reads, as a withdrawal through the user model
    is, so the cell stays the one revoker
    (`docs/decisions/decision-capability-model.md:36-46`, item 2), and
    writing an entry hands its writer no revoker.
  - The bar's writers are step 3's writer sum, option (a) of design
    question 16 (`unknown-program-UP25.md:511`, stated at `:519-547`;
    `records/author-calls.md:802`, unreviewed). Under (b) the read, the cut
    and V7 and V8 stand unchanged; (b) adds the bar-writer capability's
    exercise as one more input that appends an entry, read by the cell's
    supervisor and followed by `adm-bar-cut`, and a row that an entry
    without the capability is refused.
  - Accessors for digest, floor, term and run id, each threading the value
    back.
  - The cell runs only bytes it holds under the admitted digest.
  - At start, an `admit` entry with no end becomes an expiry, `lim-cell`.
- **Phase 156 rows:** V1 a run with no admission is refused; V2 each
  transition consumes its predecessor (a second use fails to check, a
  checker-refusal fixture); V3 a revoke reaches the live successor; V4 a
  refused digest is refused at a fresh mint; V5 bytes changed after the close
  are not run; V6 a fixture module outside `runtime/admission` that builds
  `AdmA` or cases `AdmB` open is refused at load, naming the kept
  constructor. Mutants: M-FORGE (the mint takes `Unit`: V1's fixture
  checks), M-KEEP (`AdmA`'s constructor left exported: V6's fixture loads),
  M-REVOKER (a successor built under a fresh revoker: V3), M-BAR (refuse
  forgets the digest: V4). V7 two admissions of one digest by two users,
  both minted before either is refused; the first is refused, and the
  second is refused at its next start, its end `end-refused` naming the
  first's bar entry; V8 a bar entry appended
  while an instance of a live admission runs kills the instance, its
  outputs after the entry refused at the port, and its end names the
  barring entry; under (a) the fixture appends it by refusing a second
  admission of the same digest while the first's instance runs. Mutant:
  M-MINTBAR (the bar read at the mint alone, no `adm-start` read and no
  `adm-bar-cut`: the sibling of V7 starts and the instance of V8 runs on).
  ⚑ *2026-11-19: this step read the bar at a fresh mint alone. The design's
  §5d reads it at every run start against FD-224's revocation precedent
  (`records/unknown-program.md` UP-01); `adm-start`, V7, V8 and M-MINTBAR
  are added.*
- **Size:** L, 230 to 340 lines.
- **Build rule:** applies; no emission change, so `C1 == C2` is the expected
  agreement.

### Step 5: the floor at each start (stops on `SC3`/`E77`, `SC9`, `UP2`)

- **Target:** the cell's start in `UP2`'s module; `SC3`'s filter derivation;
  `SC9`'s rule derivation.
- **Change:**
  - From the admission's floor, derive `SC3`'s filter as an allow-list. Its
    first rule returns `SECCOMP_RET_USER_NOTIF` for an `arch` word other than
    the build's and for any number with `__X32_SYSCALL_BIT` set
    (`SECCOMP2MP69:340-348`, `:383-395`). Every syscall outside the floor
    returns `SECCOMP_RET_USER_NOTIF`, and so do the named refusals, none of
    them on the allow-list: `seccomp`, `prctl`, `socket` for every family
    and type not named, `execve` and `execveat` once the program's image is
    entered, `ptrace`, `process_vm_readv`, `process_vm_writev`,
    `perf_event_open` and `pidfd_getfd`. No rule returns `SECCOMP_RET_LOG`
    or `SECCOMP_RET_ERRNO`, so no refusal goes unrecorded.
  - The supervisor reads each notification, appends the attempt, answers an
    errno, and never sets `SECCOMP_USER_NOTIF_FLAG_CONTINUE` on a call the
    program made, save `exit_group` and the seal's one `memfd_secret` on a
    sealed build below. The cell's own entry of the image is `UP2`'s design:
    an image loaded without `execve`, or the one call answered before any
    program code exists, while the target is the cell's single thread. The
    race at `SECUNOT2MP69:955-958` needs a party that can write the target's
    memory while it blocks, another thread or an outside process
    (`:1768-1769`); the cell's single thread closes the first, and a same-uid
    process that can write the cell's child is the second, which `UP2`'s
    design closes for a build that does not seal. A sealed build enters by
    two execs, both before program code, below.
  - **A sealed build** (`E360`'s `seal-entry` in the image; stops on `E360`
    steps 1 and 2 as well). `E360`'s seal calls `prctl` at steps 0 and 1 and
    `setresgid` at 0c, and its launcher enters the image by `execveat`
    (`E360 SPEC:218-247`, `:269-276`); refused as above, every sealed build
    exits `seal-window` or `launch-exec` in the cell. The variant admits
    exactly the seal's and launcher's calls at the shapes their crossings
    fix, taken from the constants `E360`'s crossings hold (`E360
    SPEC:218-234`) for the rows its lists name (`:235-239`), and changes
    nothing for a build that does not seal. Every argument test reads both
    32-bit halves of the register (FD-226 item 6): the `prctl`, `setresgid`,
    `pidfd_open` and `ioctl` tests and `mmap`'s address
    compare each half against the crossing's constant, an exact allow-list
    match, and `mmap`'s flags test masks the low half against
    `MAP_FIXED|MAP_FIXED_NOREPLACE` (LSECRULEADD3:289-290) and compares the
    high half against 0.

    | call | the filter admits | the supervisor |
    |---|---|---|
    | `prctl` | `args[0] == PR_GET_DUMPABLE`; `args[0] == PR_SET_DUMPABLE` with `args[1] == 0`; every other option, `PR_SET_SECCOMP` and `PR_SET_NO_NEW_PRIVS` among them, notified | refuses each notified `prctl` and records it |
    | `setresgid` | all three arguments equal to the cell's gid, the real gid seal step 0c passes (`nb-sys-drop-group`, `E360 SPEC:225-226`), never the launcher's group | refuses every other credential call, notified |
    | `mmap` | `args[0] == 0`, and `args[3]` holding neither `MAP_FIXED` nor `MAP_FIXED_NOREPLACE` with its high half zero: the stub's `MAP_PRIVATE\|MAP_ANONYMOUS` reservation (`compile-emit.chiral:74-85`), the pools' and step 4's `MAP_SHARED` page | refuses the rest; `mremap`, `remap_file_pages`, `shmat` notified |
    | `memfd_secret`, `pidfd_open`, `ioctl` | `memfd_secret` notified, always, and no program row for it added; `pidfd_open` at pid equal to the run's pid with flags 0 and `ioctl` at `args[1] == PIDFD_GET_USER_NAMESPACE`, each added beside the program's own rows for that number | continues one `memfd_secret`, the seal's step 4 (`E360 SPEC:240-245`, row `:227`), its only legitimate caller: the first after the `execveat` is spent, with `args[0]`, the flags word (LXMEMFDSEC2:21), equal to 0 across all 64 bits. A scalar, so `SECUNOT2MP69:955-958` has nothing to rewrite. One before the `execveat` is spent, and every one after the seal's, is refused and recorded, so a page unmapped after the seal is never re-made and `UP24`'s U4 reads it gone |
    | `getpid`, `getresgid`, `fstat`, `ftruncate`, `openat`, `openat2`, `read`, `write`, `close` | by number; the paths are pointers and `SC9`'s rules hold them | |
    | `execve` | notified, always | continues one: the cell's own entry of the installed launcher, from the cell's child before any program code |
    | `execveat` | notified, always | continues one, the launcher's. At that notification it opens a `/proc/<pid>` directory descriptor and reads through it (`unknown-program-UP24.md` U6): `exe` is the installed launcher's device and inode; in `status`, `Gid:` reads the run's group effective and `Threads:` reads 1; `mem`'s owner, `fstatat` on that descriptor, reads 0, dumpable other than 1 (LXPROCBASEC:1902-1913, `:3340`), where the directory's own owner reads the effective uid at every dumpable value (`:3484-3485`); `args[4] == AT_EMPTY_PATH`; `fd/<args[0]>` is the installed image's device and inode; and through `mem`, `args[1]` an empty string, `args[2]` `[the installed path, NULL]`, `args[3]` `[NULL]`. Then `SECCOMP_IOCTL_NOTIF_ID_VALID`, and only then the reply (`SECUNOT2MP69:1045-1048`). A failed read or check refuses |
    | these three | | the count of each is spent by a continue whose `SECCOMP_IOCTL_NOTIF_SEND` returns success. A send failing `ENOENT` (the call abandoned, `SECUNOT2MP69:637-640`) spends nothing, and the restarted call notifies again under a new id (`:1121-1130`) and is read afresh. Once the `execveat` is spent, every `execve` and `execveat` of the run is refused |
    | `exit_group` | notified | reads what its consumer registers, then continues; its one argument is a value and the call widens nothing |

    The two `prctl` shapes are monotone: one reads, one lowers dumpable, and
    neither installs a filter or sets `no_new_privs`, so the bypass at
    `SECUNOT2MP69:960-967` stays closed and the program may make either at any
    point with no sequence key. The exec and the seal's `memfd_secret` are
    where order matters, and a filter keeps no state between calls, so the
    supervisor holds both. The path is read because `execveat` ignores the
    descriptor for an absolute one (EXECVEAT2:58-62); a relative one on the
    image's descriptor fails `ENOTDIR` (`:144-148`). The reads race only
    against a party that can write the launcher's memory, registers or
    descriptor table between the read and the kernel's own
    (`SECUNOT2MP69:955-958`, `:1768-1769`), and step 5 closes each:
    - *another thread.* The cell's `execve` leaves one thread
      (LXEXECC:1245-1248); `launch-rows` hold no `clone`
      (`E360 SPEC:235-237`), `pg-launch-offender` refuses a launcher whose
      walk leaves them (`:280-283`), and the `exe` read binds the process to
      that image. `Threads:` 1 checks it at the notification.
    - *a process sharing its memory or table.* The `execve` gives a fresh
      address space (LXEXECC:1280) and an unshared descriptor table
      (`:1257-1258`); the launcher's one `mmap` is the stub's private
      anonymous reservation (`compile-emit.chiral:74-85`), and its other
      pages are its stack and its image's, root-owned and mapped private.
    - *a same-uid writer.* `ptrace`, `process_vm_writev` and a `mem` write
      are refused by the gid comparison while it holds the group
      (LXPTRACEC:317-322, H1 and H2 at
      `decision-seal-pid-namespace.md:223`) and by dumpable other than 1
      (LXPTRACEC:342), read as `mem`'s owner 0. A tracer attached to the cell's child before the entry keeps
      the group off (LXCOMMONCAP:917-925), and the `Gid:` read refuses it.
    - *the target itself.* It runs no code while blocked; a signal that
      abandons the call fails the reply (`SECUNOT2MP69:637-640`), and
      `SECCOMP_IOCTL_NOTIF_ID_VALID` after the reads confirms they were the
      blocked call's (`:1045-1048`).

    The page's own condition for a continue, a second mechanism that blocks
    a rewritten call (`SECUNOT2MP69:979-981`), holds for the path and the
    descriptor alone: `SC9`'s execute rule names two installed paths, and
    the image's mode 0710 refuses a caller outside its group. A rewritten argv or envp
    rests on the four closures above. The cell's `execve` of the launcher
    precedes the group, so a same-uid writer of the cell's child is the
    one party left there; the same execute rule bounds its path, the
    launcher reads none of its own argv or envp (`E360 SPEC:269-276`), and a
    traced entry fails the `execveat`'s `Gid:` read. The `exe` read tells
    the launcher from the image, which keeps its pid. On the canonical cell,
    which sets no `no_new_privs`, the entry's set-group-id transition is the
    one privilege admitted: to the group the cell made for the run, read
    absent from `/etc/group` and every `/etc/subgid` range, given up at seal
    step 0c before program code. `SC9`'s rules for a sealed build grant
    execute on the launcher's and the image's installed paths and read on
    `/proc/self/status` and `/proc/sys/kernel/perf_event_paranoid` (seal
    steps 2 and 3); whether a root-applied domain keeps the transition is
    unmeasured on this rung (`unknown-program-UP24.md` §7 item 8). The
    install, the group and the observations at each notification are
    `unknown-program/UP24`'s (`unknown-program-UP24.md` §5a to §5c).
  - Derive `SC9`'s rules: the declared inputs read-only, the scratch
    directory read-write, the named TCP ports, abstract unix sockets and
    signals scoped at ABI 6. On an unprivileged cell, `no_new_privs`; on the
    canonical, privileged cell, the `execve` refusal holds the privilege row
    (design §5c, `:333`).
  - The start refuses, and records why, when the listener cannot be
    installed, the record cannot be appended, or the Landlock ABI reads below
    6.
  - Before any of it, the start calls step 4's `adm-start` on the live
    admission and runs nothing when the bar ends it.
- **Phase 156 rows:** F1 the derived filter for a fixture floor, read back,
  holds no `SECCOMP_RET_LOG` or `SECCOMP_RET_ERRNO`, notifies `seccomp` and
  `prctl`, and checks the `arch` word and the x32 bit before any allow; F2 on this
  rung, a stage 2 start is refused with cause Landlock ABI 0, recorded; F3
  (Landlock host) a fixture program's `openat` outside its inputs is refused
  and its attempt recorded before the call returns; F4 a fixture's `socket(AF_INET6, SOCK_DGRAM)`
  with no family named is refused; F5 the supervisor killed, the next
  refused call answers `ENOSYS` and the program does not proceed; F6 a
  fixture program's `execve` after its entry is refused and recorded.
  Mutants: M-LOG (the default action `SECCOMP_RET_LOG`: F1, and F3 sees the
  call run), M-PRCTL (`prctl` allowed: F1), M-ERRNO (`prctl` answered by
  `SECCOMP_RET_ERRNO`, refused and never recorded: F1), M-X32 (the x32 check
  dropped: F1), M-EXEC (`execve` allowed: F6), M-BESTEFFORT (the start goes
  on without Landlock: F2).
- **Phase 156 rows, the sealed variant:** F1b the derived filter for a
  sealed fixture floor, read back: `prctl` allowed at the two shapes alone,
  each half tested; `setresgid` at the cell's gid three times alone; `mmap`
  allowed only at address 0 without `MAP_FIXED` or `MAP_FIXED_NOREPLACE`;
  `execve`, `execveat` and `memfd_secret` notified; no `RET_LOG` or `RET_ERRNO`;
  a fixture floor that does not seal derives F1's filter byte for byte. F7 to
  F13 run a sealed fixture in a stage 2 cell as root, so they print only on a
  Landlock host and are named unrun beside F3 to F6 otherwise. F7 a sealed
  fixture entered through the launcher reaches its entry with no exit from 80
  to 92, the supervisor having continued two execs and the seal's `memfd_secret`, refusing nothing. F8 its
  program code calls `prctl(PR_SET_DUMPABLE, 1)`,
  `prctl(PR_SET_NO_NEW_PRIVS, 1)`, `prctl` with option word `0x100000004`
  and argument 0, and `setresgid` to another gid: each notified, refused and
  recorded, `/proc/<pid>/mem`'s owner still 0. F9 its program code replays
  the launcher's call exactly (an `O_PATH` descriptor on the installed
  image, the empty path, the fixed argv and envp, `AT_EMPTY_PATH`), then
  `execve`s `/bin/true`: both refused by the supervisor and recorded, no
  continue in the record after the launcher's. F10 a launcher copy installed in the launcher's
  place (a) `execveat`s a descriptor on a decoy `root:G` 0710 image, (b)
  passes the decoy's absolute path with the image's descriptor, (c) passes
  its caller's argv and envp, (d) on a fixture floor that admits `clone`,
  starts a second thread that sleeps, then makes the launcher's exact call:
  each refused at the notification and recorded,
  the decoy never entered, the launcher exiting `launch-exec` 92. F11 its
  program code maps `MAP_FIXED` at the secret page's address: refused and
  recorded, one `secretmem` line still in `/proc/<pid>/maps`. Mutants:
  M-PRCTLWIDE (`prctl` admitted by number on a sealed build, Chromium's
  shape: F1b, F8), M-PRCTLHALF (the high half of `prctl`'s option word
  untested: F1b, and F8's `0x100000004` call runs as `PR_SET_DUMPABLE` 0
  unrecorded), M-SETGID (`setresgid` admitted by number: F1b),
  M-EXECPID (the continue keyed on the pid and the argument reads, the
  once-count, the `exe` read and the `Gid:` read dropped: F9 records a
  continue), M-EXECFD (the descriptor's inode unread: F10a),
  M-EXECPATH (the empty path unread: F10b), M-EXECARGV (argv and envp
  unread: F10c), M-EXECTHREAD (`Threads:` unread: F10d records a
  continue), M-MAPFIXED (the `MAP_FIXED` exclusion dropped: F1b, F11).
  F12 on a fixture floor holding the pools' `munmap`, its program code
  unmaps the secret page, then calls `memfd_secret(0)`, `ftruncate` to one
  page and a `MAP_SHARED` `mmap`, then `exit_group`: the `memfd_secret`
  refused and recorded, the record holding one continued `memfd_secret`,
  the seal's, and at the `exit_group` notification no `secretmem` line in
  `/proc/<pid>/maps`. Mutant: M-SECRETONCE (every `memfd_secret` at flags 0
  continued, the count dropped, the reach the filter's old flags-0 row gave:
  F12 records a second continue and reads a `secretmem` line at
  `exit_group`). F13 with the host's `fs.suid_dumpable` written 1 for the row and its prior value written back after, a sealed fixture entered through the installed launcher, which then reads `exe`, `Gid:` and `Threads:` true and dumpable 1 (`records/unknown-program.md` UP-06): its `execveat` refused at the notification and recorded, the image never entered, the launcher exiting `launch-exec` 92. Mutants: M-EXECOWNER (the `mem` owner read dropped: F13 records a continue), M-OWNERDIR (the owner read on the `/proc/<pid>` directory, which reads the cell's uid at every dumpable value: F7 refuses the launch).
- **Size:** M, 100 to 150 lines (design §6), and the sealed variant 105 to 145 more: the derivation's rows 30, the supervisor's exec and
  `memfd_secret` checks 45, the fixtures and launcher copies 55, F13's host write 5.
  ⚑ *2026-11-19: this step refused every `prctl` and every exec after the
  cell's entry, which `E360`'s seal and launcher need, so a sealed build
  exited `seal-window` or `launch-exec` in the cell
  (`unknown-program-UP24.md` §3 item 1, §5b). The sealed variant, F1b, F7 to
  F11 and seven mutants are added (`records/unknown-program.md` UP-04).*
  ⚑ *2026-11-22: the filter admitted `memfd_secret` at flags 0, so code that
  unmapped the secret page after the seal could make a fresh one between
  notifications and `UP24`'s U4 would read a page the seal never set up
  (`records/lowering-and-emit.md` LE-31). It is now notified, the seal's one
  call continued and every other refused; F12 and M-SECRETONCE are added
  (`records/unknown-program.md` UP-05).*
  ⚑ *2026-11-22: the `execveat` check read "the directory's owner reads 0". The `/proc/<pid>` directory carries the effective uid at every dumpable value (LXPROCBASEC:1902), measured 65534 for the launcher at `suid_dumpable` 0, 1 and 2, so the check refused every launch; `mem`'s owner reads 0 at dumpable 0 and 2 and 65534 at 1. The read is `mem`'s, F13 and two mutants are added (`records/unknown-program.md` UP-06).*
- **Build rule:** applies.

### Step 6: stage 1 (stops on `UP2`, `UP3`, `UP11`, `UP12`, `UP13`, `UP15`, `UP17`, `UP18`, step 4)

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

### Step 7: stage 2 and the battery route, `UP22` folded (stops on `UP3`, `UP5`, `UP23`, `N75`, `TI2`, steps 4 and 5)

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

### Step 8: stage 3 (stops on `UP1`, `N74`, `N89`, `TI2`, inbound verify at the port, step 7)

- **Target:** the stage 3 driver.
- **Change:** `AdmA` runs at the fuel bound inside the floor, use runs
  included, the battery's per-run instruments off, the attempt log and the
  witness recorder on; each output leaves verified at its declared type at
  the cell's port and its digest goes to `KC74`.
- **The membrane at the port.** An output at a capability or token type
  leaves the cell's port only wrapped under the admission's revoker, as a
  forwarder of `N89`'s whose cut the cell holds, or the port refuses it
  (design §5d, `:378-389`; item 2's membrane,
  `docs/decisions/decision-capability-model.md:47-53`). A cut of the
  admission then reaches every capability the program handed out. A
  capability a crossing returns inside a run (a `Sock` from `sock-accept`,
  `lib/ports/sock.port:33-34`) is realized inside the instance and dies
  with it; the port is the one way out. The port check is one, so step 10's
  use-run outputs take it as well. What already left as data no revoke
  undoes (`docs/decisions/decision-ceremony.md:270-271`).
- **Phase 156 rows:** A1 an output that fails its type at the port does not
  leave; A2 an attempt outside the floor in a use run is refused and refuses
  the program; A3 a fixture whose output is a capability leaves it wrapped,
  and after the admission is revoked a call through the wrapped capability
  fails, while an output at a capability or token type the port cannot wrap
  is refused and recorded. Mutants: M-PORT (an output passed unverified:
  A1), M-MEMBRANE (a capability-typed output passed unwrapped: A3's call
  after the revoke succeeds, and the output the port cannot wrap leaves).
  ⚑ *2026-11-19: this step verified outputs at their types and said nothing
  of a capability-typed output. The design's §5d tests the admission
  against item 2's membrane (EN-96, `records/enforcement-arc.md:954`;
  `records/unknown-program.md` UP-01); the port rule, A3 and M-MEMBRANE are
  added.*
- **Size:** M.
- **Build rule:** applies.

### Step 9: stage 4 and release (stops on `N88`, `N87`, `KC84`, `CK22`, `UP11`, steps 3 and 4)

- **Target:** the move to checked.
- **Change:** the checker route: every def at one of the four bound forms, a
  fuel-form def also holding a clean battery record, no open-hole detector
  firing, and `N88` agreeing over every witness since admission (design §5e,
  `:444-451`), which `adm-to-release` takes; then the `release` ceremony,
  whose close `adm-checked` takes, and `KC84`'s dedication of the target
  grants, a grant neither the types require nor any witness exercised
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
  `:234-253`); the guard's conformance at load (a non-empty required class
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
  alike (`:399-401`).
- **Phase 156 rows:** T1 the canonical figures are finite and the battery
  fits inside them on the measured host.
- **Size:** S.
- **Build rule:** applies if the figures live in `lib/`.

## 4. Conformance gate

- **Baseline:** no Phase 156 in `tools/test/run-tests.sh` (`run_phase`
  lines run to 147, `:437` at HEAD). No admission, stage or term exists in the tree
  (design §2).
- **Expected:** after step 2, Phase 156 prints L1 to L7 green with each of
  M-SKIP, M-UNBAR, M-EDGE, M-CLOCK, M-SPAWN and M-RELEASE turning its rows
  red. Each
  later step adds its rows and mutants under the same phase. F3 to F13
  run a program in a stage 2 cell, so they print as rows only on a
  Landlock host; on a host without it the phase prints F2 and F1b and names
  F3 to F13 unrun
  with the measured ABI, which counts as neither green nor a pass of the
  floor.
- **Named phase:** Phase 156, `admission.sh`.
- **Mutant:** every row above names its mutant, each a file under
  `tools/test/samples/e359/` the script compiles and runs. M-SKIP is the
  one that matters most: it lets unchecked code reach accepted with no
  battery run, the collision design §3 item 2 names, and L1 and L2 catch it.
  M-LOG is the floor's: a filter that logs and allows passes every check
  that reads the record alone, and F1 and F3 catch it. M-MINTBAR is the
  bar's: a barred digest admitted before the bar keeps running, and V7 and
  V8 catch it. M-MEMBRANE is the port's: a capability handed out outlives
  the cut, and A3 catches it. M-EXECPID is the sealed entry's: a continue
  keyed on the pid admits a second exec from the image, which keeps the
  launcher's pid, and F9 catches it. M-KEEP is the
  value's: with the constructor exported, every stage guard is optional,
  and V6 catches it.
- **Done when:** Phase 156 runs every row of steps 1 to 11 green on HEAD
  with every named mutant red, on a host with Landlock, and until steps 3 to
  11 land the element's ledger row reads built for steps 1 and 2 only.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The prerequisites of §2, each in its own lane: `KC74`, `KC75`, `KC76`,
    `KC82` (and its N1), `KC83`, `KC84`, `KC92`, `KC97`, `KC98`; `N74`,
    `N75`, `N87`, `N88`, `N89`; `SC3` (`E77`), `SC9`; `UP1`, `UP2`, `UP3`,
    `UP5`, `UP11`, `UP12`, `UP13`, `UP15`, `UP17`, `UP18`, `UP23`; `CK22`;
    `N54` (after `N53`, `E331`); `clock/TI2`; `bridge/C5`; `E248`.
  - Lighter profiles' ceremony settings: `Profile` holds none
    (`lib/typing/kernel.chiral:69-70`); the owner is `KC82`'s profile
    conformance, with `KC98` for the ask ordering.
- **Owed to rows, from this run:**
  - `syscall-custody/SC9`: carried, the 2026-11-19 flag at
    `docs/arcs/syscall-custody-arc.md:184` (Landlock `ENOSYS` on this rung;
    whether the canonical refuses or a second realization stands is `SC9`'s
    design). Until then stages 2 and 3 never start on this rung.
  - `unknown-program/UP2`: the cell's filter takes step 5's form: an
    allow-list, every refusal a notification, the `arch` word and x32 bit
    checked, no `RET_LOG` or `RET_ERRNO`, no `CONTINUE` on a program's call.
    Its design owes how the cell enters the image with `execve` refused
    after it. Its row's "log mode" flag has pinned grounds,
    `SECCOMP2MP69:672-675` and `:606-617`.
    For a sealed build its design owes step 5's sealed variant: the entry
    by two execs (the cell's `execve` of the installed launcher, the
    launcher's `execveat` of the image), the supervisor's one continue of
    each with the reads step 5 names, `prctl` at two shapes where its row's
    flag reads it refused, and the cell-private install of
    `unknown-program-UP24.md` §5c (`records/unknown-program.md` UP-04).
  - `enforcement/N54`: `E359` is a consumer, four stage types whose
    constructors `runtime/admission` keeps and no other extent cases open.
  - `unknown-program/UP3`: the verdict record's constructor kept to its
    producer under `N54`, so a stage guard reads no forged verdict.
  - `clock/TI2`: `E359`'s cell supervisor is a consumer of the routed
    monotonic read, for the term's deadline.
  - The author: design question 16, who besides the cell may bar a digest
    (`unknown-program-UP25.md:511`, `:519-547`; `records/author-calls.md:802`,
    unreviewed). Steps 3 and 4 build option (a) and name what (b) adds.
  - `enforcement/N89`: `E359` is a consumer of the membrane, step 8's
    wrapping of a capability-typed output under the admission's revoker.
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
  `E32`, `E76`, `E77`, `E198`, `E209`, `E213`, `E242`, `E248`, `E331`,
  `E335`, `E351`, `E354`, `E355`, `E356`, `E358`, `E359`.
- **Related:** [[arcs/parts/unknown-program-UP25]],
  [[arcs/unknown-program-arc]], [[arcs/key-custody-arc]],
  [[arcs/enforcement-arc]], [[arcs/syscall-custody-arc]],
  [[decisions/decision-capability-model]], [[decisions/decision-ceremony]],
  [[decisions/decision-census-gates]], [[working-discipline]].

## Audit 2026-11-19 (SPEC level)

Verdict **PASS** after fixes. Measured at `a935071e`; the kernel facts
re-run through `tools/contain/contain.sh -m 128 -t 10` (`actions_avail` as
§2 reads it; `landlock_create_ruleset` `-1`, errno 38).

- **Citation truth.** Every design citation sat twelve lines low and is
  moved (`:190-197`, `:413-421`, `:230-271` and the rest). `run_phase 147`
  is `:437` at HEAD. `UP22` already reads `folded` (`a935071e`), and
  `SC9` already carries the Landlock flag (`:184`); both residue items are
  closed. The query line for `Landlock` and `best-effort` matched rows and
  is restated, FD-208 now the pinned precedent for failing closed.
- **Code-forces honesty.** The draft's porttypes minted by crossings stood
  in for a constructor kept by its module, which is `enforcement/N54`
  (GAP-28), unmentioned. A `.chiral` file may hold no `porttype`
  (`decision-program-kinds.md:137-140`), and a transition crossing is a
  hand-written TAL wrapper or a rewrap any importer calls with forged
  evidence. Step 4 now builds four linear stage types whose constructors
  `runtime/admission` keeps, stops on `N54`, and is no emission change.
  Each transition's evidence must be kept by its producer. `time-mono` has
  no native lowering, so `clock/TI2` joins the prerequisites for steps 4,
  7 and 8. `E248`'s hash is its SPEC's step 3, unbuilt.
- **Plan sizing.** Step 1's `adm-await-release` was named as a held state
  and missing from `AdmStage`, so `adm-next` could not take it; it is the
  fourth stage, and L1 counts 28 pairs.
- **Gate soundness.** `seccomp` and `prctl` answered by `RET_ERRNO` would
  be refused and never recorded; every refusal is now a notification. The
  `arch` word and the x32 bit were unchecked (FD-152 row 51). A stateless
  filter cannot refuse `execve` "after the cell's own"; the entry is
  `UP2`'s design and F6 holds the refusal. M-PTRACE named a crossing the
  tree lacks and is M-SPAWN. New mutants: M-RELEASE, M-KEEP, M-ERRNO,
  M-X32, M-EXEC.
- **Residue.** Every `E#` named is minted. Owed rows: `N54` and `TI2` gain
  `E359` as a consumer, `UP3` keeps its verdict constructor, `UP2` takes the
  filter form and owes the image entry.


## Audit 2026-11-19 (SPEC level, steps 3, 4 and 8 after UP-02)

Verdict **PASS** after fixes, scoped to the rows and mutants UP-02 added (R3,
V7, V8, A3; M-PROMPT, M-MINTBAR, M-MEMBRANE). Citations checked against the
design and `records/unknown-program.md` as they stand beside this SPEC in the
index (`f501af88`'s content); every one into UP25 (§5b `:302-322`, `:247`,
§5d `:353-359`, `:361-376`, `:378-389`, §5e `:405-421`, question 8 `:503`,
question 16 `:511`, `:519-547`) and into the decision (item 2 `:36-46`, its
membrane `:47-53`, item 3 `:65-66`) lands on its claim. `records/author-calls.md:802`
reads `unreviewed`; `enforcement/N89` reads open, unminted, at
`docs/arcs/enforcement-arc.md:1696`.

- **Plan sizing.** The prompt and verdict-record digests are SHA-256, so
  `E248` stops step 3 as well as step 4. Step 4 asserted that a bar entry
  appended mid-run kills a live instance and named no def that does it:
  `adm-bar-cut`, called after every bar entry, takes each other live
  admission of the digest through `adm-refuse`. `adm-refuse` appended a bar
  entry on every refusal, against the same step's "no second bar entry";
  it now skips the entry when its cause is a standing bar. Step 5 now calls
  `adm-start`. "No writer of an entry holds a revoker" was false of the
  cell, which writes every bar under (a) and holds every revoker; it reads
  that writing an entry hands its writer no revoker. `N89`'s blocking
  condition (`N57`, `N54`) joins its prerequisite row.
- **Decision discipline.** `:802` is built as (a), the cell the one writer
  of a bar and the overturning revisit the one writer of a lift, each act
  paired with its writer in the constructors. (b) is named and not built,
  with its outside-list clause (`:535-538`). (c) was said to move nothing in
  step 4's read; it adds a feed the cell reads at each start, and is stated
  so.
- **Gate soundness.** R3's lift arm had no mutant: M-LIFT added. R3's
  `early-use` arm needs a profile that names a holder, which no `Profile`
  carries today; it prints once the profile ceremony settings exist and is
  named unrun before. V8's fixture under (a) is a second admission of the
  digest refused while the first runs. M-MEMBRANE also reddens A3's
  unwrappable-output arm.
- **Residue.** Rows owed, carried in §5: `N89` gains `E359` as a consumer of
  the membrane (its roster row names no consumer yet); `:802` stays with
  the author.
