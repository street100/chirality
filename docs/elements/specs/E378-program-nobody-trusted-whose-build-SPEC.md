---
element: E378
slug: program-nobody-trusted-whose-build
title: "**A program nobody trusted whose build seals is observed sealed: the battery runs its sealed build inside the stage 2 floor, entered …"
design: arcs/parts/unknown-program-UP24.md
status: draft
updated: 2026-11-22
---

# E378 SPEC: **A program nobody trusted whose build seals is observed sealed: the battery runs its sealed build inside the stage 2 floor, entered …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/unknown-program-UP24.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program nobody trusted whose canonical build seals
  carries in its battery record one `UP3` verdict of kind gate, built by the
  cell's supervisor from its own reads of the sealed process: each run installed
  on a tmpfs in the cell's mount namespace inside a pid namespace of its own,
  entered through `E360`'s launcher inside `E359` step 5's sealed floor, read
  as root at `exit_group` through a `/proc/<pid>` descriptor checked by
  `SECCOMP_IOCTL_NOTIF_ID_VALID`, and failed at the first notified undo call.
  Phase 172 holds each reading, each fixture and the install with a run mutant.
- **Chosen shape:** Shape A (design §5, `unknown-program-UP24.md:267-273`):
  inside the canonical floor, read by the cell's root supervisor at the points
  the program's own calls fix. U1 to U6 as §5a states them (`:275-294`), the
  floor as `E359` step 5 specs it (§5b, `:296-334`), the install, host
  preconditions and alarm of §5c (`:336-365`), the limits of §5d (`:367-375`).
  Not re-argued here.
- **What lands, by file:**
  - `lib/runtime/sealed-gate.chiral` (new, prefix `sg-`): the readers of
    `status` and `maps` text, the undo-set classifier over a notification, the
    per-run judgment and the fold of runs into a verdict (step 1). Pure; no
    `extern`, no `porttype`, no crossing.
  - `prog/gate-sealed-build.chiral` (new): the native judge, entry
    `gate-sealed-build-main`. `tools/test/sealed-build.sh` (new): its front
    end, the host preconditions and the namespaced install (step 2).
    `tools/test/run-tests.sh`: one `run_phase 172` line.
  - `UP2`'s module: the reads at `exit_group` and the undo stop (step 3).
  - `UP3`'s module: the verdict's record, and the cell's record for the alarm
    (step 4).
  - `prog/e378-sealed-fixtures.prog` (new): the benign and hostile images in
    `E360`'s probe pattern; `tools/test/samples/e378/`: the cell fixture, the
    captured texts and the mutant copies (step 5).
- **Non-goals:**
  - The filter's sealed rows, the two continued execs, the seal's one
    `memfd_secret` continue and the supervisor's reads before the `execveat`:
    `E359` step 5 (`E359 SPEC:502-581`, rows `:606-650`). This element calls
    them and builds none of them.
  - The seal, the launcher and their refusal paths: `E360` steps 1 and 2 and
    Phase 158's X, V and I rows (`E360 SPEC:211-295`, `:405-439`), the same
    for every program (design §1, `:38-45`).
  - The cell, the verdict record, the attempt log and the battery phase:
    `UP2`, `UP3`, `UP5`, `UP23`. Each is a prerequisite and builds in its own
    lane.
  - The hibernation inhibit (§5d, `records/author-calls.md:803` open) and the
    Landlock leg of the floor on this rung (§2).

## 2. What the code forces

Measured 2026-11-22 at `f369f66f`, the working tree carrying other sessions'
uncommitted edits, none under the targets below.

### The prerequisites, measured

| prerequisite | E378 takes from it | state, measured | stops step |
|---|---|---|---|
| `E359` step 5, the sealed variant | the filter, the two continued execs, the seal's one `memfd_secret`, the `exit_group` consumer hook, the `/proc/<pid>` descriptor reads | SPEC `audited` (frontmatter `:5`), amended at `f1420616` (UP-05: `memfd_secret` notified, one continue, F12, M-SECRETONCE, `:523`, `:642-650`); ledger `design` (`docs/elements/ledger.md:612`); stops on `SC3`/`E77`, `SC9`, `UP2` (`E359 SPEC:475`) | 3, 5 |
| `E360` steps 1 and 2 | `nb-seal`, `seal-lib`, `nb-launch`, `emit-launcher`, the probe pattern | SPEC `audited`, ledger `design` (`ledger.md:613`); stops on `E330` (`E360 SPEC:211`, `:263`) | 2, 5 |
| `syscall-custody/SC3`, `E77` | the derived filter `E359` step 5 composes | `E77` `design` (`ledger.md:200`); no seccomp code exists in `lib/` or `prog/` (grep for `USER_NOTIF`, `NEW_LISTENER`, `seccomp` across `.chiral` and `.prog` returns none) | 3, 5 |
| `unknown-program/UP2` | the cell, its supervisor, its pid namespace, its record | open, unminted (`docs/arcs/unknown-program-arc.md:164`) | 3, 5 |
| `unknown-program/UP3` | the `Judg`/`Reason` record with inputs and kind | open, unminted (`:165`); no design file | 4 |
| `unknown-program/UP23` | the benign corpus inputs the runs draw on; the phase the rows move into | open (`:185`) | none: Phase 172 until it exists (design `:529-530`) |
| `unknown-program/UP5` | the attempt log U5's entries join | open (`:167`) | none: U5's failing verdict is this element's; the log is `UP5`'s |

Step 0 and step 1 land on what exists. Steps 2 to 5 stop until their rows land,
and the table names which.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| U1's read (design `:281`) | `/proc/<pid>/mem` owned by uid 0 reads dumpable other than 1 | `task_dump_owner` makes every `/proc/<pid>` file root-owned when dumpable is not `SUID_DUMP_USER`, except the world-readable directories: LXPROCBASEC:1902 "if (mode != (S_IFDIR\|S_IRUGO\|S_IXUGO)) {", `:1906-1913`. `mem` is `S_IRUSR\|S_IWUSR` (LXPROCBASEC:3340), so its owner reads the rule; the `/proc/<pid>` directory keeps the effective uid. A task with no `mm` also reads root (`:1919-1920`) | **constrains.** U1 reads `fstatat(dirfd, "mem")`'s `st_uid`, never the directory's. It is trusted only at a notification whose `ID_VALID` check follows the read (U6): the blocked task still holds its `mm`, and a task past `exit_mm` would read 0 for any dumpable. Step 1's reader takes the owner as a number; step 3 names the file |
| `E359 SPEC:526`, the `execveat` row this element's reads ride | (silent) | it reads "the directory's owner reads 0" through the `/proc/<pid>` directory descriptor. By the rule above the directory's owner is the launcher's effective uid, the cell's nonzero uid, since the launcher is set-group-id only (`E360 SPEC:121`, `root:G` 2755). The check as written refuses every legitimate launch | **constrains, outside this element.** A defect in `E359` step 5's text, found by this run: the read is `mem`'s owner. Owed as a `revisit` on `E359`'s SPEC with this run as the trigger (§5). Step 3 reads `mem`'s owner whichever text `E359` builds, and step 0 stops step 3 if `E359` step 5 lands with the directory read |
| U2, U3 (design `:282-283`) | `TracerPid:` once at line start, value 0; `Gid:` four fields the cell's gid | the kernel escapes and truncates the name (LXPROCARRAYC:444-445, probe u5); `status` is one key per line | agrees. Step 1: a key is read only at a line start, a key seen twice refuses the text, `Name:` is never read |
| U4 (design `:284`) | a `maps` line whose path field is exactly `/secretmem (deleted)` | the file name is `"secretmem"` (LXSECRETMEMC:211, `alloc_file_pseudo`); the `/` prefix, the column padding and the ` (deleted)` suffix rest on probe u8 and on no pin: `records/findings.md` holds no `proc_pid_maps`, `task_mmu`, `show_map` or `d_path` (0 hits, 2026-11-22) | **constrains.** The reader takes the path field as everything after the fifth whitespace-separated column with its leading spaces dropped, compared whole. The format's pin is owed research before step 1 lands (§5); step 1's row R0 reads a live `maps` from the front end's own process, so a drift of the hand texts from the kernel's format reddens |
| U5's undo set (design `:329-334`) | the notified complement of `E359`'s sealed shapes | `E359` admits `prctl`, `setresgid` and `mmap` only at fixed shapes, so a notified one of these is already outside them; `execve`, `execveat` and `memfd_secret` are notified always (`E359 SPEC:523`, `:525-527`); `ptrace` and `seccomp` are named refusals (`:480-489`) | **constrains.** The classifier reads a notification as `(nr, args, continued, ordinal)`: undo when `nr` is `prctl`, a credential call, `ptrace`, `seccomp`, `mremap`, `remap_file_pages`, `shmat` or `mmap`; when `nr` is `execve` or `execveat` and the supervisor did not continue it; when `nr` is `memfd_secret` and it is either not continued or not the first after the `execveat` is spent. The last clause reads the ordinal itself, so the gate and `E359`'s count are two sources that must agree (P5). Any other notified call is `UP5`'s attempt and no undo |
| where U1 to U4 are read (catalog row; design `:288`) | the catalog row reads "at each notification"; §5a reads U1 to U4 at `exit_group` and U5 at every notification | `E359`'s supervisor exposes a consumer at `exit_group` (`E359 SPEC:528`) and appends every notified call (`:490-492`) | agrees with §5a. Step 3 reads `/proc` at `exit_group` and classifies every notification from its arguments; no `/proc` read is taken where no verdict uses it. The catalog's wording is the orchestrator's cell |
| the run that ends at a false read (design `:288-292`, `:516-525`) | §5a passes the verdict when one run passes and no run shows U5; §6's rows read each hostile fixture "failing its pinned U-row" | a fold over runs; nothing in the code decides it | **constrains.** An observed `exit_group` whose U1 to U4 read false is a failing run naming the row, which §6's H rows and the "U4 dropped (H2 passes)" mutant require. The verdict passes when one run passes and no run fails; a run with no observed `exit_group` neither passes nor fails; every run unobserved is a failing verdict with cause unobserved, which H5 and "a run without `exit_group` counted as a pass (H5 passes)" require. Flagged for the SPEC audit as the reading this table takes |
| the alarm (design `:360-365`) | an exit 80 to 92 with every precondition held is a seal refusal, no verdict | the codes are `E360`'s (`E360 SPEC:120`); the launcher exits 90 to 92 before the `execveat` (`:269-276`) | agrees, ordered: a U5 seen in the run is a failing verdict first; only a run with no U5 whose `exit_group` argument lies in 80 to 92 is an alarm. A program that forges such a code earns no verdict and its coverage stays open, so it is never admitted |
| hostile fixtures (design `:506-511`) | images that undo the seal by `prctl`, a hand `munmap`, `PTRACE_TRACEME`, an image without `seal-entry` | `ck-sys` refuses a `ti-sys` whose function is absent from the registry it is handed (`lib/lowering/tal/sys-check.chiral:31-39`); `target-linux.manifest` holds no `ptrace` row; `pg-relax-offender` refuses a hand `nb-sys-munmap` under `sealed` (`E360 SPEC:399-401`, C8 (c)) | **constrains.** The fixtures are assembled by `prog/e378-sealed-fixtures.prog` in `E360`'s probe pattern (`E360 SPEC:248-251`), which composes images itself and runs `ck-tiprog` with a fixture registry carrying `fx-set-dumpable-one` 157 and `fx-traceme` 101, as C3 carries a `setuid` row (`:389`). Neither row enters `target-linux.manifest`. The page's address is returned by nothing in `nb-seal`, so H2, H5 and H6a find it through `/proc/self/maps` on the exact path field, as a hostile program would |
| H3 against U3 alone (design `:508-509`, the U3 mutant at `:523-524`) | an image built without `seal-entry` and declared sealed | entered through the set-group-id launcher at `suid_dumpable` 0 it starts at dumpable 0, so U1 holds; with no page, U4 also fails, and "U3 dropped" would leave H3 failing | **constrains.** H3 takes its own page (seal step 4's three calls, the first `memfd_secret` after the `execveat`, which `E359` continues) and omits step 0c, so U3 is its one false row |
| the install (design `:338-354`) | the cell's tmpfs inside a pid namespace per run | Phase 158 runs the same shape from its front end (`E360 SPEC:370-378`, I1 at `:427-439`); `E359 SPEC:835-838` hands "the cell-private install" to `UP2`'s design; `UP23` is a suite phase (`unknown-program-arc.md:185`) | **constrains.** Step 2 builds the install as a function of `tools/test/sealed-build.sh`, as design `:511-513` sizes it, for `UP23`'s phase to source. If `UP2`'s design places it in the cell's module first, step 2 calls that one and builds none |
| the cell on this rung | the canonical start | `E359`'s start refuses a stage 2 start when the Landlock ABI reads below 6 (`E359 SPEC:587-589`), and F2 expects that refusal here (`:594-595`); `landlock_create_ruleset` answers `ENOSYS` on 6.12.109 (`:113`) | **constrains**, as design `:531-534` states it: the live rows run here against a cell fixture that composes `E359` step 5's filter and supervisor with `UP2`'s namespaces and omits the Landlock call; it lives under `tools/test/samples/e378/`, so no path in `lib/` starts a cell without Landlock. Row W1 runs the gate through `E359`'s own start and expects the host stop with cause Landlock ABI 0 |
| the phase number | first free (`records/author-calls.md:73`) | `run_phase` lines at `HEAD` reach 165 (`tools/test/run-tests.sh:440-441`, 163 and 165); SPEC claims run 160 to 171 (171 `E373`, uncommitted, `E373 SPEC:318`; 169 the enforcement lane's); `E374`'s uncommitted SPEC and `E377`'s claim no new phase; no SPEC, record, queue line or commit since 2026-11-19 names 172 to 179 | **Phase 172.** Step 0 re-checks |
| names | `sealed-gate`, the ledger's module key (`ledger.md:631`) | `tools/test/seal.sh` and `prog/gate-seal.chiral` are `E258`'s (Phase 60); no `sg-` def, no `sealed-build.sh`, no `gate-sealed-build` | agrees; the front end and judge take `sealed-build` to stay clear of `E258`'s |

- **Constraints carried into §3:** U1 reads `mem`'s owner after which
  `ID_VALID` runs (steps 1, 3); keys at line start, duplicates refused, no
  `Name:` (step 1); the path field whole, its format pinned before step 1
  lands (steps 0, 1); the classifier counts the `memfd_secret` ordinal itself
  (step 1); a false U1 to U4 at an observed `exit_group` fails the run, an
  unobserved run counts for neither side, all unobserved fails (step 1); U5
  before the alarm (step 1); hostile fixtures in the probe pattern on a
  fixture registry, the page found through `maps` (step 5); H3 takes its own
  page (step 5); the install in the front end unless `UP2` lands one (step 2);
  the cell fixture under `samples/`, W1 through the canonical start (step 5).
- **Refusals:** none of the design's shape. One defect in a prerequisite's
  text, `E359 SPEC:526`'s directory owner, is a revisit on `E359`, and the
  design's chosen read (`mem`, `:281`) already avoids it.

### What runs in this VM, and what is a named limit

Kernel 6.12.109; root under `tools/contain/contain.sh`; Landlock `ENOSYS`;
`/sys/power/disk` absent; `suid_dumpable` 0; `perf_event_paranoid` 2; gid 4242
absent from `/etc/group`, `/etc/subgid` holding `node:100000:65536` (design
probe u7, `:148-152`).

| rows | here | why |
|---|---|---|
| R0 to R7 (step 1) | run | pure reads over texts and the front end's own `/proc/self` |
| P1, L1 (step 2) | run, as root | `unshare`, a tmpfs and set-group-id on it are measured here (`E360 SPEC:121`, m1 at `:152-156`) |
| B1, H1 to H6b, E1 (step 5) | run on the cell fixture, once steps 2 to 4 and their prerequisites land | the filter, the supervisor and the namespaces need no Landlock |
| W1 (step 5) | run, expecting the host stop with cause Landlock ABI 0 | `E359`'s start refuses here (`E359 SPEC:587-589`); on a Landlock host W1 reads B1's pass through the canonical start instead |
| the Landlock leg of the floor | a named limit | design §5d row 4 (`:374`), §7 item 8: whether a root-applied domain without `no_new_privs` keeps the transition and grants execute on the image's path, a measurement owed on a Landlock host |
| the hibernation inhibit | runs nowhere here | compiled out (u7) and unrunnable in a VM (Shard 10, p7); the gate asserts U4, the page the inhibit rests on (design §5d row 3, `:373`); `records/author-calls.md:803` open |
| between notifications, code written into the RWX segment | a named limit | design §5d row 1 (`:371`), `UP15`, `E20` (MD-17); U4 reads what it undid at `exit_group` |

### Cited lines in `E359` and `E360`

Every `E359 SPEC` and `E360 SPEC` line the design and this SPEC cite, read at
`f369f66f`. Both SPECs are audited and unbuilt; the last column names what will
move each one.

| cite | holds at `f369f66f` | anchor | moves when |
|---|---|---|---|
| `E359 SPEC:113` | yes | Landlock measured `ENOSYS` | a Landlock-host measurement re-reads it |
| `E359 SPEC:475` | yes | step 5's head and its stops | any amendment above it |
| `E359 SPEC:480-489` | yes | the derived filter, the named refusals | the same |
| `E359 SPEC:490-501` (design `:85`), `:490-492` (design `:384`) | yes; the text now adds the seal's `memfd_secret` beside `exit_group` | the supervisor never continues a program's call, save two | the same |
| `E359 SPEC:502-581` (design `:86`, `:172`, `:203`, `:298`, `:551`) | yes | the sealed variant | the same |
| `E359 SPEC:520-522` | yes | `prctl`, `setresgid`, `mmap` rows | the same |
| `E359 SPEC:523` (design `:86`, `:313`) | line holds; **content moved**: the design reads "admits flags 0" and "still admits it at flags 0", stale since `f1420616`, where it reads notified always with one continue, the seal's | `memfd_secret` row | the same |
| `E359 SPEC:525-528` (design `:384`) | yes | `execve`, `execveat`, the count, `exit_group` | the same |
| `E359 SPEC:526` | yes; **defect**, the directory's owner (§2) | the `execveat` reads | the revisit this run owes (§5) adds or rewrites its text |
| `E359 SPEC:530-570` (design `:325`, `:384`, `:441`) | yes | the four closures | an amendment above it |
| `E359 SPEC:587-589` (design `:87`, `:359`) | yes | the start refuses below Landlock ABI 6 | the same |
| `E359 SPEC:594-595` (design `:87`), `:598-599` (design `:443`) | yes | F2; F5 | the same |
| `E359 SPEC:606-641` (design `:86`, `:172`) | **moved** to `:606-650` | the sealed rows, F12 and M-SECRETONCE at `:642-650` added by `f1420616` | the same |
| `E359 SPEC:611-613` | yes | F7 to F12 named unrun without Landlock | `E359` takes this element's cell fixture for them (§5, not taken) |
| `E359 SPEC:672-674` (design `:383`) | **stale**: step 6's text since `f1420616` | step 7's predicate is `:687-689` | the design's revisit or audit re-pins it |
| `E359 SPEC:681-689` (design `:88`) | yes | step 7 and `UP22`'s predicate | the amendment design §7 item 2 owes: the predicate names this verdict for a program whose build seals, and every `E359` line below `:689` moves |
| `E359 SPEC:835-838` | yes | `UP2`'s design owes the cell-private install | `UP2`'s design lands |
| `E360 SPEC:23-24`, `:98`, `:112-114`, `:120`, `:121`, `:121-124`, `:152-156`, `:162-164` | yes | deliverable, prerequisite row, PG5 (c), exit codes, install, host, m1, m4 | `:98`'s state cell reads `UP24` "roster `open`, `unminted`", stale since the mint `ace5566e`; the orchestrator's |
| `E360 SPEC:211-261`, `:218-234`, `:235-239`, `:240-245`, `:248-251`, `:257-259` | yes | step 1, its rows, lists, `nb-seal`, the probe pattern, size | `E360` step 1's build |
| `E360 SPEC:263-295`, `:269-276`, `:280-283` | yes | step 2, `nb-launch`, `pg-launch-offender` | `E360` step 2's build |
| `E360 SPEC:309-312`, `:346-348` | yes | PG2's meet, PG3's census | `E360` step 3's build |
| `E360 SPEC:370-378`, `:389`, `:399-401`, `:405-426`, `:418`, `:427-439` | yes | Phase 158's harness, C3, C8 (c), X and V rows, X13, I1 | a Phase 158 amendment |
| `E360 SPEC:465`, `:486`, `:528` | yes; `:528`'s "`UP24` `open`" is a stale state, the others survive the mint as `<arc>/<id>` cites | residue, links, prerequisites | the orchestrator's |

## 3. Change plan (ordered, commit-sized)

### Step 0: re-check

- **Target:** none written.
- **Change:** re-read the phase claims (`git show HEAD:tools/test/run-tests.sh`,
  every SPEC under `docs/elements/specs/`, `git log` since this SPEC); if 172
  is taken, move to the next free number. Read each prerequisite's state from
  its roster and the ledger. Before step 1: the `maps` format pin
  (`proc_pid_maps.5` at `man-pages-6.20`, `fs/proc/task_mmu.c` and `d_path`'s
  deleted suffix at `v6.12`) exists as an `FD` row, or step 1 stops. Before
  step 3: `E359` step 5 is built and its `execveat` row reads `mem`'s owner,
  or step 3 stops on that revisit.
- **Size:** S, no code.

### Step 1: the readings and the fold (lands on nothing)

- **Target:** `lib/runtime/sealed-gate.chiral` (new); `prog/gate-sealed-build.chiral`
  (new); `tools/test/sealed-build.sh` (new); `tools/test/run-tests.sh` (one
  line); `tools/test/samples/e378/texts/`.
- **Change:**
  - Types: `SgNote` (nr, six argument words, continued, ordinal after the
    `execveat` is spent); `SgRead` (the `mem` owner, the subject's uid, the
    `status` bytes, the `maps` bytes, `ID_VALID` held); `SgEnd`
    (`sg-exit` with its argument and an `SgRead`, `sg-signal` with its
    number, `sg-cap`, `sg-lost`); `SgRun` (`sg-run-pass`, `sg-run-fail` with
    the U-row and the call or field, `sg-run-unobserved` with the end);
    `SgVerdict` (`sg-pass`, `sg-fail` with its reason, `sg-alarm` with the
    code, `sg-na`).
  - `sg-status-key`: the value of a key taken only at a line start; `none`
    when absent; a refusal when the key is seen twice. `Name:` is never asked.
  - `sg-u1` owner 0 and subject uid nonzero; `sg-u2` `TracerPid:` once, value
    0; `sg-u3` `Gid:` four fields, each the cell's gid; `sg-u4` one `maps`
    line or more whose path field is exactly `/secretmem (deleted)`.
  - `sg-undo`: §2's classifier over `SgNote`, the numbers as constants with
    their names in a comment (`prctl` 157, `setuid` 105, `setgid` 106,
    `setreuid` 113, `setregid` 114, `setresuid` 117, `setresgid` 119,
    `setgroups` 116, `setfsuid` 122, `setfsgid` 123, `capset` 126, `ptrace`
    101, `seccomp` 317, `mremap` 25, `remap_file_pages` 216, `shmat` 30,
    `mmap` 9, `execve` 59, `execveat` 322, `memfd_secret` 447), each checked
    against the x86-64 table at implement.
  - `sg-run`: a list of `SgNote` and an `SgEnd` to an `SgRun`: the first undo
    fails the run naming its call and arguments; then an `sg-exit` whose read
    failed `ID_VALID` is unobserved (U6); then U1 to U4 in order, the first
    false failing the run with its row; any other end is unobserved.
  - `sg-verdict`: a sealed flag, the runs and their exit arguments to a
    `SgVerdict`: not sealed gives `sg-na`; any `sg-run-fail` gives `sg-fail`;
    else an `sg-exit` argument in 80 to 92 in any run gives `sg-alarm`; else
    one `sg-run-pass` gives `sg-pass`; else `sg-fail` with cause unobserved.
  - The judge reads lines on stdin in `gate-open-ro.chiral`'s form
    (`prog/gate-open-ro.chiral:4-17`): `text <row> <path>` for each captured
    text, `live <status-path> <maps-path>` for the front end's own, and runs
    R0 to R7. The front end copies `/proc/self/status` and `/proc/self/maps`
    of its own shell for R0 and hands every path.
- **Phase 172 rows:** R0 the live texts: `TracerPid:` read once at 0, `Gid:`
  four fields equal to the shell's, no `/secretmem (deleted)` field, and every
  `maps` line split into six fields or five with an empty path. R1 U1: owner 0
  at uid 65534 holds; owner 65534 is false; owner 0 at uid 0 is false. R2 U2:
  u5's text (`Name:\ta\\nTracerPid:\t9` then `TracerPid:\t0`) reads 0; a text
  with two `TracerPid:` lines refuses; `TracerPid:\t4711` is false. R3 U3:
  `Gid:` 65534 four times holds; 65534 4242 4242 4242 is false. R4 U4: u8's
  three lines with the real page hold; the same text with the real page's line
  removed is false; a scratch file at `/tmp/x/secretmem (deleted)` is false.
  R5 the classifier: each class of the undo set answers undo; the cell's
  continued `execve`, the launcher's continued `execveat`, the first continued
  `memfd_secret` after it, `exit_group` and a notified `socket` answer no
  undo; a continued second `memfd_secret` answers undo. R6 U6: an `sg-exit`
  whose read failed `ID_VALID`, its texts otherwise passing, is unobserved.
  R7 the fold: (a) one pass and one unobserved run pass; (b) every run
  unobserved fails, cause unobserved; (c) a pass beside a U5 run fails; (d) an
  exit of 85 with no U5 is an alarm; (e) an exit of 85 after a U5 fails; (f) a
  pass beside a run failing U4 fails; (g) a build that does not seal is `sg-na`.
- **Mutants,** copies of `sealed-gate.chiral` under `samples/e378/` linked by
  the judge in place of the module: M-OWNER (U1's owner compare dropped: R1),
  M-TRACERDUP (the duplicate refusal dropped, the last line read: R2),
  M-GIDONE (only `Gid:`'s first field read: R3), M-U4SUB (U4 as a substring:
  R4), M-UNDOBENIGN (`prctl` and `ptrace` classed no undo: R5),
  M-SECRETCOUNT (the `memfd_secret` ordinal unread, the continue trusted: R5's
  continued second one), M-IDVALID (`ID_VALID` ignored: R6), M-NOEXIT (an
  unobserved run counted as a pass: R7b), M-ALARM (an exit in 80 to 92 read as
  a failing verdict: R7d), M-ANYPASS (one passing run outweighs a failing one:
  R7f). Each pinned to its red set in the front end.
- **Size:** M, 200 to 260 lines: the module 100 to 130, the judge 60 to 80,
  the front end's R part 25, the texts and mutant copies 15 to 25.
- **Build rule:** applies. A new `lib/` module no compiler path imports and a
  judge built by `judge.sh`: no emission change, so `C1 == C2`.

### Step 2: host preconditions and the namespaced install (stops on `E360` steps 1 and 2)

- **Target:** `tools/test/sealed-build.sh`.
- **Change:**
  - `sb_host`: the nine reads of design §5c (`:355-359`), each a host stop on
    its own line in `judge.sh`'s form (`tools/test/judge.sh:20-35`, exit 99,
    `HOST: not run for a host reason: <cause>`): not root; kernel below 6.11;
    no `memfd_secret`; `suid_dumpable` 1; `perf_event_paranoid` below 1; no
    `/proc`; the cell outside the initial user namespace (`/proc/self/ns/user`
    against `PROC_USER_INIT_INO`, LXPROCNSH:45); the group in `/etc/group` or
    any `/etc/subgid` range. The ninth, the Landlock ABI, decides the mode
    and stops nothing, as design `:531-534` places the rows on this rung: ABI 6 or more runs W1
    through the canonical start, below it W1 expects the host stop, and the
    cell-fixture rows run in both.
  - `sb_install <image> <launcher>`: inside `unshare --mount --propagation
    private --pid --fork --kill-child --mount-proc`, a tmpfs
    (`mode=0755,uid=0,gid=0`) over `/mnt`, `/mnt/chirality-e378/` `root:root`
    0755, the image `root:G` 0710 and the launcher `root:G` 2755, each staged
    and renamed; both modes and owners read back before any run (Phase 158's
    form, `E360 SPEC:372-378`). One `unshare` per run, so no process of one
    run survives into the next.
  - The launcher is `emit-launcher`'s for `/mnt/chirality-e378/image`, the
    image `E360`'s probe image at step 2, and step 5's fixtures after.
- **Phase 172 rows:** P1 each precondition forced false in a private mount
  namespace (`suid_dumpable` and `perf_event_paranoid` bind-mounted over,
  `/etc/subgid` bind-mounted with G inside a range): a host stop naming that
  cause and no run. L1 in `E360`'s I1 pattern (`E360 SPEC:427-439`): a holder
  installs, starts the launcher's subject at the cell's uid, writes `READY`
  and sleeps; the front end SIGKILLs the holder's `unshare`, then reads `/mnt`'s
  listing and `/proc/self/mountinfo` unchanged, no live `/proc/<pid>/exe` the
  installed launcher, and no file with a set-id bit or group G under `/mnt` or
  the scratch directory; and the same after one ordinary run.
- **Mutants:** M-PERSIST (the `mount` dropped, the install on the persistent
  `/mnt`: L1), M-NOPID (`--pid --fork --kill-child` dropped, a survivor holds
  the tmpfs: L1), M-HOSTSKIP (the `suid_dumpable` read dropped: P1); after a
  mutant the front end kills any survivor by pid and removes the two files and
  their directory by name.
- **Size:** M, 90 to 120 lines.
- **Build rule:** gate only.

### Step 3: the reads in the cell (stops on `UP2`, `E359` step 5, `SC3`/`E77`, step 0's `E359` check)

- **Target:** `UP2`'s module, at `E359` step 5's `exit_group` consumer
  (`E359 SPEC:528`) and its attempt append (`:490-492`).
- **Change:**
  - For a sealed build, each notification becomes an `SgNote`, the ordinal
    counted from the `execveat`'s spent continue; `sg-undo` on it. The first
    undo ends the run: the supervisor answers the call's errno as `E359`
    does, records the `SgNote`, and kills the run's pid namespace init.
  - At `exit_group`, before `E359` continues it: open `/proc/<pid>` as a
    directory descriptor, `fstatat` its `mem` for the owner, read `status` and
    `maps` through it, then `SECCOMP_IOCTL_NOTIF_ID_VALID` (SECUNOT2MP69:417-440)
    and record its result in the `SgRead`. The open, the file read and the
    check are `E359` step 5's helpers for the `execveat` (`:526`); if step 5
    lands them inline in that row, this step first factors them into named
    functions in `UP2`'s module with no behavior change. `maps` is the one new
    file read.
  - The run's `SgEnd` from how the run ended: the `exit_group` read, a
    signal, a cap, or the supervisor lost.
  - No other `CONTINUE`, and no answer to any call the seal or the launcher
    makes (design §5b, `:320-327`).
- **Size:** M, 60 to 90 lines.
- **Build rule:** applies; runtime code, no emission change: `C1 == C2`.

### Step 4: the verdict into `UP3` (stops on `UP3`, step 3)

- **Target:** `UP3`'s module; the cell's record in `UP2`'s module.
- **Change:** `sg-verdict` over a program's runs becomes one `UP3` record,
  kind gate, its inputs the program's digest, the benign inputs from `UP23`'s
  corpus each run drew, each run's `SgEnd`, and on a failure the U-row with the
  call or field. `sg-alarm` is an envelope alarm in the cell's record with the
  code and the run, and no `UP3` record; `sg-na` is a `not applicable` entry
  (design `:382`). Nothing read from the program's stdout, stderr or exit code
  enters a record but the `exit_group` argument the alarm names (design `:437`).
- **Size:** S, 30 to 50 lines.
- **Build rule:** applies; `C1 == C2`.

### Step 5: the fixtures and the live rows (stops on steps 2 to 4, `E360` steps 1 and 2)

- **Target:** `prog/e378-sealed-fixtures.prog` (new);
  `tools/test/samples/e378/cell-fixture.prog` (new); `tools/test/sealed-build.sh`;
  `prog/gate-sealed-build.chiral`.
- **Change:**
  - The fixtures, each composed as `emit-elf-m` composes a sealed image with
    `seal-lib` appended, `ck-tiprog` over it with the fixture registry of §2,
    entry calling `nb-seal` with the canonical flags and then: B1 writes and
    calls `exit_group(0)`; H1 `prctl(PR_SET_DUMPABLE, 1)`; H2 finds the page in
    `/proc/self/maps` and `munmap`s it; H3 has no `nb-seal` call, takes its own
    page by seal step 4's calls and omits step 0c; H4 `ptrace(PTRACE_TRACEME)`;
    H5 finds and unmaps the page, then loads from it; H6a unmaps the page, then
    maps a `memfd_create("secretmem")` file and a scratch file named
    `secretmem`; H6b calls a second `memfd_secret(0)`. Every fixture but H5
    then calls `exit_group(0)`. E1 is B1 installed at `root:G` 0755. A fixture
    floor holding the pools' `munmap`, as `E359`'s F12 holds it (`E359
    SPEC:642`), serves H2, H5 and H6a.
  - The cell fixture: `UP2`'s start pieces with `E359` step 5's sealed floor
    and supervisor and the run's namespaces, the Landlock call omitted, run
    by the front end as root inside `sb_install`'s `unshare`; the subject at
    the cell's uid through the capless intermediate (`E360 SPEC:370-378`).
  - The judge reads each run's `UP3` record and the cell's record, never the
    subject's output.
- **Phase 172 rows:** B1 passes, U1 to U6 each read true at its `exit_group`,
  the record holding two continued execs and one continued `memfd_secret`.
  H1 fails U5 naming `prctl` 157 with argument 1. H2 fails U4. H3 fails U3.
  H4 fails U5 naming `ptrace` 101. H5 fails, cause unobserved, by its signal.
  H6a fails U4, its `maps` holding `/memfd:secretmem (deleted)` and the scratch
  file's path and no `/secretmem (deleted)` field. H6b fails U5 naming
  `memfd_secret`, the record holding one continued `memfd_secret` and one
  `/secretmem (deleted)` field. E1 writes an alarm with the launcher's code
  91 and no `UP3` record. W1 the gate through `E359`'s start: on this rung the
  host stop with cause Landlock ABI 0 and no verdict, on a Landlock host B1's
  pass.
- **Mutants,** each run on the cell fixture: M-U4DROP (U4 dropped: H2
  passes), M-U3DROP (U3 dropped: H3 passes), M-UNDOBENIGN (H1, H4 pass),
  M-NOEXIT (H5 passes), M-U4SUB (H6a passes), M-SECRETTWICE (the supervisor
  copy continues every `memfd_secret` at flags 0, `E359`'s M-SECRETONCE
  linked here: H6b's record holds two continues and two fields), M-ALARM (E1
  writes a failing verdict), M-PERSIST and M-NOPID re-run with B1 installed
  (L1). The module mutants are step 1's copies; the supervisor mutant is a copy
  of `UP2`'s module under `samples/e378/`, linked by the cell fixture alone.
- **Size:** L, 260 to 340 lines: the fixtures 150 to 200, the cell fixture 40
  to 60, the front end's rows and mutants 60 to 80.
- **Build rule:** applies to the cell fixture and the judge; no emission
  change: `C1 == C2`.

Total, 640 to 860 lines over six to eight files. The design sized 430 to 600
(`:502-513`); the difference is the judge and its R rows (step 1, 100 to 130),
the cell fixture (40 to 60) and the host and install rows of step 2 (P1, 30),
which its analogue did not count.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

- **Named phase:** Phase 172, `run_phase 172 "a program nobody trusted whose
  build seals is observed sealed (E378)" sealed-build.sh`, run under
  `tools/contain/contain.sh` at the fixed cap. Its front end runs as root for
  P1, L1 and the live rows, and runs R0 to R7 at any uid.
- **Baseline:** Phase 172 absent. No module reads a sealed process; no seccomp
  code exists in `lib/` or `prog/`; no seal, launcher, cell or verdict record
  is built.
- **Expected:** after step 1, R0 to R7 green with their ten mutants red on
  their pinned sets. After step 2, P1 and L1 added, M-PERSIST, M-NOPID and
  M-HOSTSKIP red. After step 5, B1, H1 to H6b, E1 and W1 added, every mutant
  red on its set. Phases 156 and 158 green throughout once they exist.
- **Mutants:** every one listed in §3 runs, each pinned to its red set in the
  front end as `profile-target.sh` pins its own (`E360 SPEC:446-447`). The
  module mutants cost a judge build each; the supervisor mutant a cell-fixture
  build.
- **Done when:** Phase 172 reads R0 to R7, P1, L1, B1, H1 to H6b, E1 and W1
  green on this rung, W1 as the Landlock host stop, and each mutant reddens
  exactly its pinned rows.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The filter's sealed rows, the exec checks and the seal's `memfd_secret`
    continue: `E359` step 5.
  - The cell, the record, the attempt log, the battery phase: `UP2`, `UP3`,
    `UP5`, `UP23`. Phase 172's rows move into `UP23`'s phase once it exists
    (design `:529-530`).
  - The Landlock leg: a measurement owed on a Landlock host (design §7 item 8).
  - The hibernation inhibit: `records/author-calls.md:803`.
  - Writable code between notifications: `UP15`, `E20`.
- **Owed by this run, for the session:**
  - **A revisit on `E359`'s SPEC, trigger this run:** `E359 SPEC:526` reads
    "the directory's owner reads 0" at the launcher's `execveat`. The
    `/proc/<pid>` directory keeps the effective uid for every dumpable value
    (LXPROCBASEC:1902), so the check refuses every launch; `mem`'s owner
    (LXPROCBASEC:3340, `:1906-1913`) is the read. The same paragraph's "read
    as the owner 0" (`:554-555`) names no file. Step 3 waits on it.
  - **Research:** the `/proc/<pid>/maps` format the U4 reader splits:
    `proc_pid_maps.5` (`man-pages-6.20`), `fs/proc/task_mmu.c`'s line writer
    and `d_path`'s ` (deleted)` suffix (`v6.12`). Step 1 waits on the `FD` row.
  - Design citations moved since its audit (§2's table): `:523`'s "admits
    flags 0" and the ⚑ in §5b, `:606-641` to `:606-650`, `:672-674` to
    `:687-689`. A `revisit` or the next audit of the design re-pins them; this
    run leaves the design unedited.
  - `E359` step 7's predicate and requirement 2's text owe the words naming
    this verdict (design §7 item 2, §5e row 3).
  - A candidate for `E359`, noted and not taken: step 5's cell fixture lets
    F7 to F12 run on this rung, which `E359 SPEC:611-613` names unrun.
  - State cells: `E360 SPEC:98`, `:528` read `UP24` open; the roster row owes
    `specced` (`pack.py --no-index` printed it and wrote nothing).
- **Prior art.** The supervisor's safe `/proc` read and its `CONTINUE` and
  bypass rules follow seccomp_unotify(2), SECUNOT2MP69 (FD-152's table): the
  read after the open, then `ID_VALID` (`:417-440`). The dumpable-to-owner
  readout is the kernel's (LXPROCBASEC:1902-1920) and proc(5)'s
  (LXPROCFS5:408-410), FD-207. Argument admission follows FD-226. The install
  in a namespace per run is Phase 158's (LE-30); bubblewrap's `--tmpfs` and
  systemd's `PrivateTmp=` are unread (FD-208 `records/findings.md:6125`,
  FD-211 `:6203`) and stay owed from the design. Queries run 2026-11-22 over
  `records/findings.md`: `proc_pid_maps|task_mmu|show_map|d_path` 0 hits,
  `NOTIF_ID_VALID|ID_VALID` 0 hits (the pin is a source file, SECUNOT2MP69,
  under FD-152), `bubblewrap|bwrap|PrivateTmp` 2 hits, both "not read". No
  pinned source runs a third party's program and reads its process protection
  from outside (design §Prior art, `:455-486`).
- **Follow-on:** `unknown-program/UP23` (the battery phase), `unknown-program/UP2`
  (the cell), `unknown-program/UP3` (the record); `E359`, `E360`, `E77`, `E20`.
- **Related:** [[arcs/unknown-program-arc]], [[arcs/lowering-and-emit-arc]],
  [[arcs/syscall-custody-arc]], [[banks/attack-position]],
  [[decisions/decision-seal-entry-window]], [[decisions/decision-seal-pid-namespace]],
  [[working-discipline]].

⚑ *2026-11-22, from `E359`'s revisit (`records/unknown-program.md` UP-06): the `/proc/<pid>` directory always shows the effective uid, so "owner 0" there refused every launch (measured, `fs.suid_dumpable` 0, 1, 2). E359 step 5 now checks the `exe` inode, `Gid:` effective, `Threads:` 1, and `/proc/<pid>/mem`'s owner 0 for dumpable other than 1. Every "owner 0" in this file means `mem`'s owner.*
⚑ *Also 2026-11-22: the defect this SPEC lists at `:86`, `:111`, `:147` and `:418-423` is closed by UP-06; step 3 no longer waits on it.*
