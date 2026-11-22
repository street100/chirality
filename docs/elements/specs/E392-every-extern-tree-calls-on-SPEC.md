---
element: E392
slug: every-extern-tree-calls-on
title: **Every extern the tree calls on the clock, socket and environment sheets reaches a routine**
design: arcs/parts/lowering-and-emit-LE84.md
status: audited
updated: 2026-11-22
---

# E392 SPEC: **Every extern the tree calls on the clock, socket and environment sheets reaches a routine**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE84.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `time-mono`, `sleep-ms`, `poll2`, `env-open`, `env-view` and
  `env-close` each reach a native routine through a `crossing-wraps` row, so no def that
  calls one meets *"prim not in native subset"*; `Poll2R` carries `poll2-err` and both
  callers take it; a program reads its own environment from the vector the kernel put on
  the initial stack; `puffer.chiral`'s `port` and `port-close` stubs are gone and
  `puffer-close` returns `unit`; e277-p1's `k` is a def. A native judge in Phase 191 runs
  the six routines, every arm of each included, through a hand-TAL subject under
  nineteen run mutants, and two fixtures through the promoted compiler against the
  pre-change one. Phase 70 gains a row for each label `x-fin` gains.
- **Chosen shape:** design element 1 (`:531-539`) under its calls: E1 for the environment
  (`:299`, `:367`), T1 for the clock (`:369`), P1 for `poll2`'s error (`:370`), the stubs
  deleted (`:372`), `sleep-ms` in scope (`:375`), `k` fixed in place (`:376`); the routines
  as §5a specifies them (`:396-401`, `:408`). Where §4.1 left the link route to this SPEC
  (`:303-315`), the routines join `sys-lib`, linked whole, as every crossing wrapper does
  (`E338`, `E199`, `E339`).
- **Non-goals:** no `notify` deletion and no `supervisor.chiral` edit (`alarm-response/AR4`
  over `E406`, design `:368`); no `clock-open`, `clock-close` or any way to acquire a
  `Clock` or `Timer` (`records/author-calls.md:754`); no `Pty` or `Secret` routine (`E393`,
  after `E383`); no `sock-try-send` and no e278 fixture (`E406`); no `bld-put` (`E84`); no
  `ti-rput`, no SSA form `i-rget`, no `tt-raw` typing (`LE56`); no `E359`, `E360`,
  `E262`, `E366` or `E300` row unless that element has landed (§2, last rows).

## 2. What the code forces

Read 2026-11-22 at `9f7add21`. `lib/` holds no uncommitted edit; `bin/chirality-bin` is
`91c41919` (`E339`'s promotion, `3e3f3f2c`). `E339` landed after the design's read at
`68888a50`, so every `sys.chiral` and `sock.port` line the design cites has moved; the
readings below are HEAD's. One probe ran on shredtower through `tools/contain/remote.sh
-m 256 -t 60` (kernel 7.3.5, peak 7 MB); source and log in
`records/probes/session-5ac3cc62-e392-spec.tar.xz` (`hostprobe.py`, `hostprobe.log`). The
table cites it as "the probe". Nothing was built.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the floors, `lib/lowering/tal/sys.chiral` | `nb-sys-clock-gettime` (`:219-226`), `nb-sys-nanosleep` (`:229-238`), `nb-sys-poll` and `nb-pollfd-fill` (`:305-364`), `nb-now-ms` (`:1626-1645`) | the same bodies at `:223-227`, `:232-237`, `:308-312`, `:316-363`, `:1852-1867`; `nb-cell-i64` and `nb-cell-put-i64` in `native-lib` (`lib/lowering/tal/bytes.chiral:391`, `:436`, `:805`) | agrees; lines moved. No new routine issues `ti-sys`, so no `sys-row` (H7, `lib/lowering/compile-emit.chiral:458`) |
| a comparison's branch | not stated | `op-lti` answers `Bool`, true at tag 0, and a `ti-tcase` arm has no join (`nb-sock-recv-t`, `sys.chiral:1009-1036`) | **constrains:** every split runs each arm to its own `ti-ret`; the env walk is four self-tail-calling helpers (§3 step 3) |
| the table, `lib/lowering/tal/crossing-wraps.chiral:22-71` | six rows | `"heap-allocated"` last at `:70`, the run on `:71` | agrees: six rows after `:70`, six `)` on the run |
| `TInstr`, `lib/lowering/tal/ir.chiral:22-40` | `ti-rget` at `LE56`'s spelling (`docs/arcs/parts/lowering-and-emit-LE56.md:390-397`): a load at a raw address plus an offset at `E259`'s widths, the encoder arms `ti-sget`'s less the eight-byte skip | `ti-sget (dst w ptr idx)` scales `idx` by the width (`lib/lowering/x64/mach.chiral:746-750`, `mov rax, [rax+rcx*8+8]`) | **constrains:** `ti-rget (dst w base off)` takes `off` as a width-scaled index, as `ti-sget` does. Design §5a writes byte offsets (`ti-rget(e, 8 * i)`, `:400`); the routines pass `i` at `sw64` and the byte index at the byte width |
| the width, `lib/lowering/mach/slot-width.chiral:7` | env-view compares and copies *"by `ti-rget` at byte width"* (`:400`) | `(data SlotW () (sw16) (sw64))`: no byte width. The file's rule: *"A width costs one constructor and its arms"* (`:5`) | **constrains:** a third constructor `sw8`. Every `case` over `SlotW` gains an arm: `lib/lowering/tal/check.chiral:232`, `:234`, `:235` (no buffer type admits `sw8`, so a typed `i-sget` at it refuses), `lib/lowering/tal/eval.chiral:109` (one byte), `x64/mach.chiral:749`, `:755` (a movzx byte load and a byte store past the length word), `lib/lowering/listing/mach.chiral:23`, and the gate program `prog/e259-region-buffer.prog:71-72` (the checker refuses a case missing a constructor, `lib/typing/kernel.chiral:1756`). Phase 61's mutant MB4 names the store case as a needle (`tools/test/region-buffer.sh:121`), which the new arm breaks; its needle and replacement are re-pinned to the new text |
| a raw read today | *"no hand form reads a raw address"* (`:280`) | true of forms, but the tree reads raw memory through a cell idiom: `ti-bget` or `nb-copy` at `address - 8`, so the payload skip lands on the address (`nb-arena-grow-t`, `sys.chiral:177-183`; the pool routines, `:1636-1640`, `:1724`, `:1768`) | agrees with the call: the design chose a form over the idiom (`:367`), and the form needs only the width above. The idiom stays where it is |
| the Mach record, `lib/lowering/mach/mach.chiral:39-70` | `ti-rget` across the Mach record, about 45 lines with the encoder (`:539`) | 39 projectors each match the whole positional constructor (`:71-148`, `lowering-and-emit` LE-35); two conformers, `x64` (`x64/mach.chiral:1861-1951`) and `listing` (`listing/mach.chiral:65`) | **constrains:** one field `rgt` appended after `spt`, one more pattern variable in each of the 39 projectors, a projector `mach-rgt`, and a field value in both conformers. The clobber table needs no edit: an unnamed key answers `clb-rcx` (`x64/mach.chiral:1481-1502`), `sgt`'s set |
| the codegen, `lib/lowering/mach/emit-core.chiral` | not stated | three exhaustive walks over `TInstr`: `:61-63`, `:134-136`, `:188-190`; `ti-callee` is a fourth (`ir.chiral:60-77`); every other walk ends in `_` | agrees: four arms |
| the reference evaluator | *"`eval.chiral` refuses it"* (`:299`) | `eval.chiral` evaluates the typed SSA, which gets no `i-rget` here | **constrains:** no refusal to write; `eval.chiral` changes only for `sw8` |
| the entry stub, `compile-emit.chiral:70-136` | `48 89 e0` and `48 a3` with an absolute address ahead of `sub rsp`, 13 B; `entry-stub-len` 231 to 244, the `call` displacement `entry-off - 165` to `- 178` (`:299`) | `sub rsp` first (`:72`), `call` with `rel32 = entry-off - 165` (`:117-118`), `entry-stub-len` 231 (`:150`); both failure jumps and the `lea` are relative | agrees |
| `assemble-elf`, `compile-emit.chiral:156-164` | not stated | takes the four cell offsets; called from `emit-elf-m` (`:478-493`) and from two subject generators, `prog/zero-subject.chiral:103-105` (Phase 56, `tools/test/zero-contract.sh`) and `prog/e273-i64str-subject.chiral:56-58` (Phase 71) | **constrains:** one more argument, the start cell's offset, and one more `offs-lookup` arm refusing *"no startsp cell in emitted offsets"*; both generators pass it, as `E266` made them pass the area (`df30ae8b`). The argument is forced: the stub's `48 a3` store takes an absolute address (`compile-emit.chiral:90`), and only `assemble-elf` knows the cell's. Phases 56 and 71 read it, and Phase 191's MR2 |
| E266's stub gate, Phase 66 | not stated | `prog/e266-tail-stack.prog:256-262` reads the stub at fixed offsets from its start (0, 7, 52, 104, 158, 161, and 165 for `rel`) against `prog/gate-tail-stack.chiral:206-207` | **constrains:** the 13 B are `48 89 e0` (3), `48 a3` (2) and the cell's absolute address (8), all ahead of `sub rsp`. Every byte after them keeps its distance to every other, the two short jumps and the `lea` included, so G5's fields read the same bytes 13 later: `s` becomes `code-off + 13`, and `rel`'s base becomes 178, the call's next instruction (165 + 13), against the imported `entry-stub-len` 244; the failure tail moves from 174 to 187. G5's golden is unchanged, and it reads none of the 13 B: Phase 191's ME1 and MR2 read them |
| the cell and its reader, `x64/mach.chiral:550-608` | a cell beside the arena's; a conformer label `nb-start-sp` on `nb-heap-allocated`'s pattern (`:572-588`), listed with `x64-self-calls`' neighbours (`:408`) | the cells follow `a-align 4096` (`:590-606`); `nb-heap-allocated` is two loads and `ret`; `x64-self-calls` (`:618`) lists the TIFns the conformer calls, which `nb-start-sp` is not; no list of conformer labels exists, and a def taking a conformer label is refused at emit (*"the emitter defines this label for itself"*, `compile-emit.chiral:477`) | **constrains:** `nb-start-sp` is `mov rax, [rip+startsp]; ret` after `nb-heap-allocated`, and a cell `startsp` after `heapreserve`; nothing is listed. A `ti-call` to a label outside the image passes E263 (`lib/lowering/tal/ret-arity.chiral:59-66`; only `ti-calln` is checked). Phase 70 refuses a def named after each label `x-fin` defines and pins them by name, *"the other five labels x-fin defines"* (`prog/gate-duplicate-label.chiral:31-33`, fixtures `tools/test/samples/e272/r2..r6`): two new labels make that list short by two, so R9 `startsp` and R10 `nb-start-sp` join it, and M1's and M3's pinned red sets (`:46`, `:48-49`) gain both |
| the `sw8` arms a gate reaches | not stated | `ti-sget` and `ti-sput` are hand forms (`ir.chiral:33-34`), so their new `sw8` encoder arms run in any hand subject; no producer emits a typed `sw8` access (the typed accesses are `lib/lowering/upper/lower.chiral`'s, `:238` and `:252`, at the widths `E259` named), so `check.chiral`'s carriers, `eval.chiral`'s width and the listing's name are reached by no program | **constrains:** the subject runs `ti-sput` and `ti-sget` at `sw8` (row S13, mutants MR3 and MR4); the three typed-side arms are a named limit (§5), `LE56`'s when it types the width |
| the carriers | `Clock`, `Timer`, `Env` reach erase | all three carried (`lib/lowering/compile-front.chiral:47-49`) | agrees |
| a Unit crossing | erase writes the Unit tag (`:401`) | `erase-instr-onto` overwrites `dst` with tag 0 when the declared result is `Unit` (`lib/lowering/tal/erase.chiral:343-347`); `nb-sys-socketpair-t` takes 0 parameters for its `Unit` argument (`sys.chiral:924-925`) | agrees: `nb-env-open` takes 0 parameters, as `nb-sys-socketpair` and `nb-heap-allocated` do |
| `Poll2R`, `lib/ports/sock.port:31`; `poll2` `:100` | one constructor and two callers (`:370`) | the callers at `prog/demo/node-render.chiral:43-44` and `prog/demo/tomodachi.chiral:59-60`, each with a die helper that closes both `Sock`s (`node-render.chiral:13-17`, `tomodachi.chiral:19-23`); no other matcher of `Poll2R` | agrees: the new arm calls the die helper with exit 1 |
| who can hold a `Clock` or `Timer` | `time-mono` and `sleep-ms` gated by a phase row (ledger check, `:538`) | no extern or constructor yields either; `clock-open` is sample-local and unrouted (`prog/samples/e42_supervisor_accept.prog:27`), and `:754` is open | **constrains:** no source fixture can call `time-mono` or `sleep-ms`. The gate runs them, and the other four, through a hand-TAL subject on `E273`'s shape (`prog/e273-i64str-subject.chiral:1-14`), which links whatever `sys-lib`, `x-fin` and stub the `lib/` it was built over holds, so each mutant runs with no compiler build. Fixtures carry `poll2` and the environment through the compiler |
| the arms a gate can reach | each gate row reads every arm (design `:485`) | `time-err`: `clock_gettime` on clock 1 into a fresh 16-byte cell has no failing input of its own (the probe: clock 99 answers `EINVAL`; clock 1 answers 0), but a seccomp filter answering `SECCOMP_RET_ERRNO` returns the errno *"without executing the system call"* (`.planning/sources/SECCOMP2MP69.txt:599-604`); `interrupted`: `nanosleep` interrupted by a handler is never restarted and fails with `EINTR` whatever `SA_RESTART` says (`.planning/sources/LXSIGNAL7.txt:771-777`, `:832`), and no crossing installs a handler (`nb-signal` sets a disposition only), but the subject can, with raw syscalls; `poll2-err`: `poll` answers `EINVAL` when `nfds` exceeds `RLIMIT_NOFILE` (`.planning/sources/LXPOLL.txt:271`), the probe: `poll-rlimit1 -1 22`. The subject calls `emit` directly (`prog/e273-i64str-subject.chiral:53`), so `ck-tiprog` (H7, `compile-emit.chiral:458`) never reads a syscall it issues. `E273`'s subject issues none; the harness syscalls here are this subject's own | **constrains:** each error arm is driven by the subject's own harness syscalls ahead of the call, all three run on shredtower by the audit probe (`records/probes/session-5ac3cc62-e392-audit.tar.xz`, `probe/e392-fault-subject.chiral` over HEAD's `nb-sys-nanosleep` and `nb-sys-clock-gettime`, three runs, `probe/probe.log`): `poll2-err` by a raw `setrlimit` (nr 160) lowering `RLIMIT_NOFILE` to 1; `interrupted` by a `SIGALRM` handler written into an mmap'd RWX page through the `address - 8` idiom (a `ret`, and a restorer `mov eax, 15; syscall` under `SA_RESTORER`), `rt_sigaction` (13), `rt_sigprocmask` unblocking it (14) and a 200 ms one-shot `setitimer` (38) ahead of a 1 s sleep: `-4`, remainder 800 ms, in every run, an inherited `SIG_IGN` included; `time-err` by `prctl(PR_SET_NO_NEW_PRIVS)` (157) and a four-instruction filter (`seccomp`, 317) answering errno 22 for nr 228 and allowing every other: `0` before, `-22` after, a 10 ms `nanosleep` after it still `0` |
| the sleep's negative request | answers `sleep-err 22` (`:397`) | `op-div` and `op-mod` are Euclidean (`x64/mach.chiral:166-172`), so `-1` requests `(-1, 999000000)`; the probe: that and `(0, -1000000)` both answer `EINVAL` | agrees |
| the environment of a judged child | not stated | `gj-run` spawns with no environment (`tools/test/i64-str.sh:11-13`); `gj-run-argv` takes a whole argv (`lib/evidence/gate-judge.chiral:164-178`); `/usr/bin/env` exists on shredtower (the probe) | agrees: the set-key run is `/usr/bin/env E392K=val E392A=B=C <elf>`, the empty run is `gj-run` itself |
| the first agreement | *"the compiler reaches C1 == C2 as it did after E266"* (`:313`) | `C1` is built by the old binary and carries the old stub and `sys-lib`, so `C1 != C2` for any change to what every image carries; `E266`'s own promotion was `C2 == C3` (`df30ae8b`) | **constrains:** expected `C1 != C2`, `C2 == C3` (`docs/definitions/working-discipline.md:35-41`) |
| the image re-pins | Phase 25's `E185_BASE_REV`, the baseline-binary phases, Phase 34 (`:303-315`) | Phase 25 at `tools/test/apply-word.sh:147` (`3e3f3f2c`); `E266` and `E339` also re-pinned Phase 58's corpus (`tools/test/effect-row.sh --record`) and Phase 61's `@Q@` (`prog/gate-region-buffer.chiral:331`) for the same cause; Phases 57, 27, 28 compare against fixed base revisions (`closure-dispatch.sh:86`, `defunc-blame.sh:152`, `apply-spine.sh:122`); `shape-census.sh` has no `run_phase` line (`run-tests.sh:401`) | **constrains:** Phases 25, 58 and 61 re-pinned in the promotion's commit; 27, 28 and 57 read at step 0 and after, re-pinned only if they move |
| `k`, `tools/test/samples/e277/mods/e277-p1.chiral:7` | a def at its declared type, body `n` (`:376`) | `(extern k (-> (w n I64) (Tok n) I64))`; the header (`:1-4`) says `k` has no lowering; Phase 74 builds P1 from it (`tools/test/dep-seat.sh:61-63`) | agrees: `(def k (-> (w n I64) (Tok n) I64) (lam (n t) n))`, the header restated; P1's verdict and wall time read before and after |
| `puffer.chiral` | `port`, `port-close` deleted, `puffer-close` returns `unit` | the stubs at `prog/scriba/puffer.chiral:18-20`, the call at `:154`; no other file names `port-close` or declares `port` | agrees |
| `E384` (`LE79`), building now | independent (`:461`) | `E384` edits `lib/lowering/upper/closconv.chiral`, `closconv-driver.chiral`, `lower.chiral` and Phase 57 (its SPEC §3); this element edits none of them | agrees: nothing is taken from `E384`. Builds may run in parallel on shredtower and land one at a time, a build on an older base rebuilt and its suite re-run on HEAD before it lands (`records/author-calls.md:828`, ruled (a)), so this element lands after `E384`'s promotion and on it: step 0 re-reads Phase 57's base pin, and the census (step 6) runs on that base: a def `poll2` or the environment unmasks that meets C6a is lowered by `E384` there, not counted against this element |
| `E406` (Phase 190) | element 3 builds after this one (`:470`) | `E406`'s SPEC appends to the same `sys-lib` run, `crossing-wraps` run and `sock.port` | agrees: this element lands first; `E406`'s step 0 re-reads its anchors |
| `E359`, `E360`, `E262`, `E366`, `E300`, `E388` | whichever lands second carries the rows (`:438-454`) | none is built at HEAD: no `seal-safe-crossings`, `adm-excluded`, `known-externs` or skip ledger under `lib/` or `tools/` | agrees: nothing to carry now; step 0 records which has landed |
| the gate's phase | a phase of its own | `run_phase` lines reach 165 (`tools/test/run-tests.sh:442`); `E406` claims 190; `phase 191` occurs nowhere under `docs/`, `records/`, `.planning/`, `tools/`, `lib/` or `prog/`, working tree included | **constrains:** Phase 191, re-grepped at step 0 |

- **Constraints carried into §3:** `ti-rget` scales its index; `sw8` and its arms across
  six files, Phase 61's MB4 needle re-pinned; the Mach field with 39 projectors; four
  `TInstr` arms; no eval refusal; `assemble-elf` and its two generator callers; Phase 66's
  offsets; `nb-start-sp` unlisted; the subject for the clock routines and every routine's
  mutants, fixtures for `poll2` and the environment; every error arm through the subject's
  own harness syscalls (`poll2-err` its rlimit, `interrupted` a real `SIGALRM`, `time-err`
  a seccomp errno); the `sw8` slot arms run by the subject; Phase 70's R9 and R10;
  `C2 == C3`; re-pins of Phases 25, 58, 61; Phases 56 and 70 read before and after;
  landed after `E384`, before `E406`; Phase 191.
- **Refusals:** none. The byte width is a constructor the design's own wording ("at byte
  width") needs and `LE56`'s spelling lacks; the shape is unchanged.

### Prior art

The environment's place is the kernel's: `argc`, the `argv` pointers, a zero word, the
`envp` pointers and a zero word from the initial stack pointer
(`.planning/sources/LXBINFMTELFC.txt:311-343`, FD-210). `poll`'s `EINVAL` past
`RLIMIT_NOFILE` and its `revents` are pinned under FD-100 (`LXPOLL.txt:271`, `:114-121`).
The design queried `records/findings.md` for `environ`, `auxv`, `vDSO`, `envp` (`:256-257`);
this run queried `nanosleep`, `envp`, `auxv` (no row) and `movzx` (one row, unrelated). How
musl's `getenv` and Go's runtime walk `envp`, and the `nanosleep(2)` and `clock_gettime(2)`
error clauses the rows lean on (measured by the probe, unpinned), are owed research (§5).
The byte load at an address plus a scaled index is the x86-64 `movzx r64, r/m8` with a SIB
operand, the form `ti-sget`'s `sw16` arm already encodes at word width
(`x64/mach.chiral:743`). Failing one syscall from outside the code under test is
seccomp's `SECCOMP_RET_ERRNO` (`.planning/sources/SECCOMP2MP69.txt:599-604`, pinned under
FD-152), the mechanism strace's `--inject` rests on (unpinned); a sleep cut short by a
handler always answers `EINTR` (`.planning/sources/LXSIGNAL7.txt:771-777`, `:832`,
pinned under FD-223). The audit queried `records/findings.md` for `seccomp` (FD-152 and
FD-154, both on filtering, neither on injection), `inject` and `EINTR` (no row).

## 3. Change plan (ordered, commit-sized)

Every build, every generation, every probe and every suite run goes to shredtower through
`tools/contain/remote.sh` (cap 3072 MB): this VM builds nothing. A run that lands is
made from a git worktree of HEAD carrying only this element's edits, shipped with
`remote.sh -w`, so no other lane's uncommitted hunk travels; a binary comes back with
`-o` and its sha256 is checked against the one the remote run printed before promotion.
Every run names its own checkout with `-n`: the default name is the commit's short hash
(`tools/contain/remote.sh:71`) and a run removes the checkout of that name first (`:89`),
so two runs on one commit would collide. Builds may run in parallel on shredtower; the
landing is one at a time under the lock, and a build on an older base is rebuilt and its
suite re-run on HEAD before it lands (`records/author-calls.md:828`, ruled (a)). Steps 1 to 4 are source edits with no build; step 5's subject rows run before the
build, since the subject links the edited `lib/` through the shipped binary.

### Step 0: re-measure (writes nothing)
- **Order:** `E384` has landed: its promotion commit is in `git log` and
  `bin/chirality-bin` at HEAD is its binary. Take the lock before landing, not before
  building (`records/author-calls.md:828`).
- **Phase number:** grep `run-tests.sh` (HEAD and working copy), `docs/`, `records/`,
  `.planning/`, `lib/`, `prog/`, `tools/` for `phase 191`, any case. A claim moves the gate
  to the next free number and §4 follows it.
- **Anchors:** `nb-time-mono`, `nb-sleep-ms`, `nb-poll2`, `nb-env-`, `nb-start-sp`,
  `startsp`, `ti-rget`, `sw8`, `rgt`, `poll2-err` occur nowhere under `lib/`, `prog/`,
  `tools/`. `git log 9f7add21..HEAD` over each §2 target; any line that moved is re-read.
- **Landed since:** record which of `E359`, `E360`, `E262`, `E366`, `E300`, `E388`, `E406`
  is built. Each of the first five gets this element's rows in step 6's commit, as design
  §5b states (`:446-452`): the six crossings nameable (syscalls 228, 35, 7; the `env-*`
  three none) and seal-safe; `E262` texts verbatim, family `kf-cross`; named constructors
  in place of `ti-cona`'s literal tags.
- **Baselines** (remote, at HEAD, saved): Phases 4, 5, 25, 27, 28, 56, 57, 58, 61, 66, 70,
  71, 74 (P1's wall time from its line), and the whole suite's tally. LE-33's census
  (`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`, `probe/skip-census.prog`
  and `scripts/run.sh`, or `E388`'s report if built) over the roots of design §2.7
  (`:215-232`), saved as the census baseline.
- **Size:** S, nothing written.

### Step 1: the raw load (compiler source, unbuilt)
- **Target:** `lib/lowering/mach/slot-width.chiral`, `lib/lowering/tal/ir.chiral`,
  `lib/lowering/mach/mach.chiral`, `lib/lowering/mach/emit-core.chiral`,
  `lib/lowering/x64/mach.chiral`, `lib/lowering/listing/mach.chiral`,
  `lib/lowering/tal/check.chiral`, `lib/lowering/tal/eval.chiral`,
  `prog/e259-region-buffer.prog`, `tools/test/region-buffer.sh`.
- **Change:**
  - `SlotW` gains `(sw8)`, the header naming it the byte width, at `i` with no scale;
    `check.chiral:232`, `:234` answer `nil` for it, `:235` `tt-i64`; `eval.chiral:109`
    answers 1; `listing/mach.chiral:23` `"slot8"`; `e259-region-buffer.prog:71-72` add
    `((sw8) c)` to each case.
  - `TInstr` gains `(ti-rget (dst I64) (w SlotW) (base I64) (off I64))`, commented *"dst :=
    the w-wide word at base + off * width; hand TAL only (LE56)"*; `ti-callee` answers
    `none`.
  - `Mach` gains `(rgt (-> SlotW I64 I64 I64 (List Asm)))` after `spt`, one pattern variable
    in each projector, and `mach-rgt`; the header gains the raw-load face in one paragraph.
  - `emit-core.chiral`: `((ti-rget dst w b o) (cenv-del c dst))`,
    `((ti-rget dst w b o) (res-kill-vreg res dst))`,
    `((ti-rget dst w b o) (emit-i ((mach-rgt m) w dst b o) "rgt"))`.
  - `x64/mach.chiral`: `x-sload-byte` `48 0f b6 44 08 08` and `x-sstore-byte`
    `88 54 08 08` as `x-sgt` and `x-spt`'s `sw8` arms; `x-rload-word` `48 8b 04 c8`,
    `x-rload-half` `48 0f b7 04 48`, `x-rload-byte` `48 0f b6 04 08`; `x-rgt`, `x-sgt`'s
    shape with the `x-rload-*` loads; `x-rgt` appended to `x64`.
  - `listing/mach.chiral`: an `rgt` field rendering `r<dst> = rget<w> r<base> r<off>` on
    `sgt`'s line.
  - `region-buffer.sh:121`: MB4's needle and replacement re-pinned to the three-arm text,
    so MB4 still swaps the `sw16` store.
- **Size:** M, about 70 lines, 39 of them projector edits.

### Step 2: the start cell (compiler source, unbuilt)
- **Target:** `lib/lowering/compile-emit.chiral`, `lib/lowering/x64/mach.chiral`,
  `prog/zero-subject.chiral`, `prog/e273-i64str-subject.chiral`,
  `prog/e266-tail-stack.prog`, `lib/lowering/compile-front.chiral` (a comment).
- **Change:**
  - `entry-stub-v2` takes `startsp-abs` and opens with `48 89 e0` (`mov rax, rsp`), `48 a3`
    and `(pack-u64 startsp-abs)`, ahead of `x-sub-rsp`; the `call` takes
    `(- entry-off 178)`; `entry-stub-len` is 244; the comments at `:22-29`, `:38-61`,
    `:146-149` restate the length, the offsets (failure tail at 187) and the new first
    instruction, and why it precedes the reservation (the kernel's `rsp` points at `argc`).
  - `assemble-elf` takes `startsp-off` after `heapreserve-off` and passes its absolute
    address; `emit-elf-m` looks up `"startsp"` after `"heapreserve"`.
  - `x-fin`: after `nb-heap-allocated`'s `ret`, a comment and
    `(a-label "nb-start-sp") (a-rel 7 e-ldheap "startsp") (a-bytes (b1 195))`; after the
    `heapreserve` cell, `(a-label "startsp") (a-bytes (b8 0))`.
  - Both generators pass `(offs-lookup offs "startsp")` in the new position.
  - `e266-tail-stack.prog:256-262`: `s` is `code-off + 13`, `rel`'s base 178; the G5 note
    in its header (`:19-21`) says the fields are read past the 13-byte start-cell store.
  - `compile-front.chiral:532` cites the stub's `xor edi`, `call` and `rel32` at
    `compile-emit.chiral:116-119`; it is re-pointed to their new lines.
- **Size:** S, about 30 lines.

### Step 3: the routines, the rows, the sheet (compiler source, unbuilt)
- **Target:** `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/crossing-wraps.chiral`,
  `lib/ports/sock.port`, `prog/demo/node-render.chiral`, `prog/demo/tomodachi.chiral`.
- **Change:** ten TIFns after `nb-now-ms-t` (`:1852`), each with a comment naming its tags,
  appended to `sys-lib` (`:3380-3428`):
  - `nb-time-mono (c)`: a 16-byte cell, `nb-sys-clock-gettime(1, cell)`; `r < 0`:
    `(ti-cona 1 [0 - r, c])`; else `ms` by `nb-now-ms`'s arithmetic over `nb-cell-i64` at 0
    and 8, `(ti-cona 0 [ms, c])`.
  - `nb-sleep-ms (t n)`: request and remainder cells, the request filled with
    `nb-cell-put-i64` at 0 (`n / 1000`) and 8 (`(n % 1000) * 1000000`);
    `r = nb-sys-nanosleep(req, rem)`; `r = 0`: `(ti-cona 0 [t])`; `r = -4`: `ms` from the
    remainder as `nb-now-ms` computes it, `(ti-cona 1 [ms, t])`; else
    `(ti-cona 2 [0 - r, t])`.
  - `nb-poll2 (a b t)`: `cell = nb-pollfd-fill(a, b)`, `r = nb-sys-poll(cell, 2, t)`;
    `r < 0`: `(ti-cona 1 [0 - r, a, b])`; `r = 0`: `(ti-cona 0 [-1, a, b])`; else idx 0
    when `ti-bget` of bytes 6 or 7 is nonzero, else 1, `(ti-cona 0 [idx, a, b])`.
  - `nb-env-open ()`: `s = ti-call nb-start-sp`; `argc = ti-rget sw64 s 0`;
    `ti-ret s + 8 * (argc + 2)`.
  - `nb-env-view (e key)`: tail-calls `nb-env-scan(e, key, 0)`.
  - `nb-env-scan (e key i)`: `p = ti-rget sw64 e i`; `p = 0`: `(ti-cona 1 [e])`; else
    `o = nb-env-key(p, key, 0, blen key)`; `o < 0`: tail-call with `i + 1`; else
    `n = nb-env-len(p + o, 0)`, `v = ti-bnew n`, `nb-env-copy(v, p + o, 0, n)`,
    `(ti-cona 0 [v, e])`.
  - `nb-env-key (p key j k)`: `j = k`: answers `j + 1` when `ti-rget sw8 p j` is 61, else
    -1; otherwise `b = ti-bget key j`; `b = 0` or `b = 61` answers -1; a byte of `p` at `j`
    unequal to `b` answers -1; else tail-call with `j + 1`. So a key holding a zero byte or
    `=` matches nothing, and an entry's terminator never matches a key byte.
  - `nb-env-len (q n)`: `n` when `ti-rget sw8 q n` is 0, else tail-call with `n + 1`.
  - `nb-env-copy (v q j n)`: while `j < n`, `ti-bput v j (ti-rget sw8 q j)` and tail-call;
    answers `v`.
  - `nb-env-close (e)`: `ti-ret` of 0.

  `crossing-wraps`: `time-mono`, `sleep-ms`, `poll2`, `env-open`, `env-view`, `env-close`
  to their `nb-` names, after `heap-allocated`, each with a comment. `sock.port:31`:
  `Poll2R` gains `(poll2-err (errno I64) (1 a Sock) (1 b Sock))` and a comment: *"poll
  failed; both caps come back"*. The two demos gain the arm, calling `rdie` and `die`
  with *"render: poll failed"* and *"tomodachi: poll failed"*, exit 1.
- **Size:** L, about 250 lines (`sys.chiral` about 230).

### Step 4: the stubs and the fixture (source, unbuilt)
- **Target:** `prog/scriba/puffer.chiral`, `tools/test/samples/e277/mods/e277-p1.chiral`.
- **Change:** `puffer.chiral:18-20` deleted; `puffer-close`'s body `unit`. `e277-p1`: `k` as
  §2 states and its header: `f` and `g` call the def `k`, so the root lowers whole and the
  dependent-seat judgment still runs on the chain at load.
- **Size:** S, about 8 lines.

### Step 5: the gate, Phase 191 (subject rows before the build)
- **Target:** `prog/e392-host-subject.chiral`, `prog/gate-host-routines.chiral`,
  `tools/test/host-routines.sh`, `tools/test/samples/e392_poll2.prog`,
  `tools/test/samples/e392_env.prog` (all new), `tools/test/run-tests.sh` (one
  `run_phase 191 "the clock, socket and environment routines (E392)" host-routines.sh`
  line); Phase 70's `prog/gate-duplicate-label.chiral` and `tools/test/duplicate-label.sh`,
  with `tools/test/samples/e272/r9_startsp.prog` and `r10_nb_start_sp.prog` (new, on
  `r6_nb_heap_allocated.prog`'s shape).
- **Change:** the subject, the fixtures, the judge and the front end of §4. The judge is
  built through `judge.sh`'s `judge_build` on `lib/evidence/gate-judge.chiral`, rows and
  mutants listed in its header, `prog/gate-i64-str.chiral`'s form; the front end is
  `tools/test/i64-str.sh`'s (`edit` refusing a needle that is not unique, a refused edit
  emptying that mutant's source). Run the subject rows and every subject mutant on
  shredtower over the step 1 to 4 `lib/` with the shipped binary: S1 to S13 green, each
  mutant on its red set. F1 to F3 wait for step 6.
- **Phase 70:** R9 refuses a def `startsp` and R10 a def `nb-start-sp`, each matching D
  and its label, two `gdl-refuse` rows after R6 and two `row` lines after
  `duplicate-label.sh:71`; the header's *"the other five labels"* becomes seven, M1's red
  set `R1-R6` becomes `R1-R6, R9, R10`, M3's `R1-R8 and C1` becomes `R1-R10 and C1`. They
  run at step 6, on the promoted binary that defines both labels.
- **Size:** L, about 520 lines (subject 230, judge 190, front end 130, fixtures 50, Phase
  70 20).

### Step 6: build, promote, re-pin (one commit with steps 1 to 5)
- **Build rule:** compiler source. `build-new`, test, promote, nothing replacing itself in
  place; generations from the same blob until two consecutive are byte-identical, a
  non-empty check before every `cmp`, a stop at `C4`
  ([[working-discipline]]). Expected `C1 != C2`, `C2 == C3`.
- **Then:** Phase 191 whole on the promoted binary (F1 to F3 and X1 included); Phase 25's
  `E185_BASE_REV` to this promotion's commit with a note below the last command, as
  `E339`'s; Phase 58's corpus re-recorded; Phase 61's `@Q@`; Phase 66 green with G5
  unchanged; Phase 70 with R9 and R10 green and M1, M3 on their new sets; Phases 4, 5, 27,
  28, 56, 57, 71, 74 against step 0's readings (74: P1's verdict
  unchanged, its time beside the baseline). Any `E359`, `E360`, `E262`, `E366`, `E300` row
  step 0 found owed lands here. The whole suite against step 0's tally.
- **Size:** M of re-pins.

### Step 7: the census and the record (a later commit)
- **Target:** `records/lowering-and-emit.md` (a row appended at the end), and `E388`'s
  ledger if built.
- **Change:** step 0's census re-run on the promoted binary. Expected gone: the 13
  `env-close` and 4 `poll2` M records, the 12 `port-close` records (P 2, M 10), the 4 `k`
  C8x records, and the 9 demo cascades whose leaf they were (design `:564-566`); the
  `supervise-step` record moves from *"prim not in native subset: time-mono"* to a cascade
  on `fire-earliest` (`notify`, `AR4`'s). A def that now meets another cause is recorded
  under it with the def named (design `:559-560`).
- **Size:** S.

## 4. Conformance gate

**Named phase:** Phase 191, *"the clock, socket and environment routines (E392)"*,
`tools/test/host-routines.sh`, judge `prog/gate-host-routines.chiral`.

**The subject.** `prog/e392-host-subject.chiral`, entry `e392-host-subject`, writes one
ELF of hand TAL linking `native-lib`, `link-lib` and `x-fin` of the `lib/` it was built
over. Its entry prints one line per call through `nb-i64s` and `wrap-print`, the result
cells read by boxed `ti-tcase` arms, in this order (the seccomp filter is irreversible, so
`TE` follows every line that reads the clock and precedes the environment and `poll2`
lines, which keeps ME1's and MR2's crash after it):

| line | call |
|---|---|
| `T1 <tag> <ms> <c>`, `T2 …` | `nb-time-mono 7`, twice |
| `SL <tag> <c> <elapsed>` | `nb-sleep-ms 9 10`, `elapsed` the difference of two `nb-time-mono` reads around it |
| `SN <tag> <errno> <c>` | `nb-sleep-ms 9 -1` |
| `SI <sa> <um> <it> <tag> <ms> <t>` | a 4096-byte `mmap` (9) at `PROT_READ\|WRITE\|EXEC`, `MAP_PRIVATE\|ANONYMOUS`; through `ti-bput` at its address less 8, byte 0 `c3` (the handler, `ret`) and bytes 1 to 7 `b8 0f 00 00 00 0f 05` (the restorer, `rt_sigreturn`); a 32-byte cell `(handler, SA_RESTORER 0x04000000, restorer, 0)` to `rt_sigaction(14, cell, 0, 8)` (13), `sa` its result; `rt_sigprocmask(SIG_UNBLOCK, {1 << 13}, 0, 8)` (14), `um`; a one-shot `setitimer(ITIMER_REAL, {0, 0, 0, 200000})` (38), `it`; then `nb-sleep-ms 9 1000` |
| `SB <get> <b0> <b1> <b2>` | a 3-byte cell, each byte `ti-bput` 0; `ti-sput sw8` at index 1 of 300; `get` its `ti-sget sw8` at index 1; `b0` to `b2` its bytes by `ti-bget` |
| `TE <nnp> <sc> <tag> <errno> <c>` | `prctl(PR_SET_NO_NEW_PRIVS 38, 1, 0, 0, 0)` (157), `nnp`; a 32-byte filter of four `sock_filter` words, `ld [0]`, `jeq 228, 0, 1`, `ret 0x00050016` (`SECCOMP_RET_ERRNO` with 22), `ret 0x7fff0000` (`ALLOW`), written by `nb-cell-put-i64` as 32, 979269320725, 1407469372833798, 9223090561878065158, and a 16-byte `sock_fprog` `(4, its address)` to `seccomp(SECCOMP_SET_MODE_FILTER 1, 0, prog)` (317), `sc`; then `nb-time-mono 7` |
| `EV1 <tag> <value> <same>` | `nb-env-view` of `nb-env-open`'s word and `E392K`; `same` 1 when the returned `e` is the word passed |
| `EV2 <tag>`, `EV3`, `EV4` | keys `E392`, `E392A=B`, `NOPE` |
| `P0 <tag> <idx> <same>` | `nb-sys-socketpair`, then `nb-poll2 a b 0` |
| `PA <tag> <idx>` | one byte sent on `b` by `nb-sock-send`, `nb-poll2 a b 1000` |
| `PB <tag> <idx>` | the byte read on `a` by `nb-sock-recv`, one sent on `a`, `nb-poll2 a b 1000` |
| `PE <tag> <errno> <same>` | raw `setrlimit(7, {1, 1})`, then `nb-poll2 a b 0` |

Run A: `/usr/bin/env E392K=val E392A=B=C <elf>`. Run B: `gj-run <elf>`, no environment.

**The fixtures,** built through `bin/chirality` with `CHIRALITY_COMPILE` set:
`e392_poll2.prog` takes a `socketpair`, polls with nothing written, writes on `b`, polls,
reads on `a`, writes on `a`, polls, printing `t <idx>`, `a <idx>`, `b <idx>` and closing
both, exit 42; `poll2-err` exits 11, `sp-err` 10. `e392_env.prog` opens the environment,
views `E392K`, prints the value or `none`, closes the cap, exit 42.

**Rows:**

| row | reads | expected |
|---|---|---|
| S1 | T1, T2 | tag 0, `c` 7, `0 <= ms1 <= ms2 < 10^12` |
| S2 | SL | tag 0, `c` 9, `10 <= elapsed < 1000` |
| S3 | SN | tag 2, errno 22, `c` 9 |
| S4 | run A, EV1 | tag 0, value `val`, `same` 1 |
| S5 | run A, EV2 | tag 1 |
| S6 | run A, EV3 | tag 1 |
| S7 | run A, EV4; run B, EV1 | tag 1, tag 1 |
| S8 | P0 | tag 0, idx -1, `same` 1 |
| S9 | PA, PB | idx 0, idx 1 |
| S10 | PE | tag 1, errno 22, `same` 1; exit 0 |
| S11 | SI | `sa`, `um`, `it` 0; tag 1, `t` 9, `100 <= ms < 1000` (the probe: 800 in three runs) |
| S12 | TE | `nnp`, `sc` 0; tag 1, errno 22, `c` 7 |
| S13 | SB | `get` 44, bytes `0 44 0` |
| F1 | `e392_poll2` | stdout `t -1`, `a 0`, `b 1`; exit 42 |
| F2 | `e392_env` under run A | stdout `val`; exit 42 |
| F3 | `e392_env` under run B | stdout `none`; exit 42 |

**Mutants, each run.** Every subject mutant is a scratch `lib/` with one edit and the
subject rebuilt over it by the shipped binary; no compiler is built. X1 is a compiler.

| mutant | edit | breaks |
|---|---|---|
| MT1 | `nb-time-mono`'s clock id 1 to 0 (`CLOCK_REALTIME`) | S1 |
| MT2 | `nb-time-mono` divides nanoseconds by 1000 | S2 |
| MS1 | `nb-sleep-ms` requests 0 nanoseconds | S2 |
| MS2 | `nb-sleep-ms` builds its error at tag 0 | S3 |
| MS3 | `nb-sleep-ms` tests `r = -5` for the interruption | S11 (`sleep-err 4`) |
| MS4 | `nb-sleep-ms`'s interrupted arm reads the request cell for the remainder | S11 (`ms` 1000) |
| MT3 | `nb-time-mono` tests `r < -100` for the error | S12 |
| MP1 | `nb-poll2` reads bytes 14 and 15 (entry 1) | S9 |
| MP2 | `nb-poll2` tests `r < -100` for the error | S10 |
| MP3 | `nb-poll2`'s timeout arm builds idx 0 | S8 |
| ME1 | the stub's `48 89 e0` becomes `48 31 c0`: the cell holds 0 | S4 to S10 (the run dies at `nb-env-open`) |
| ME2 | `nb-env-open` adds `argc + 1` | S4 |
| ME3 | `nb-env-key` answers `j + 1` at the key's end without testing for 61 | S5 |
| ME4 | `nb-env-key` drops the key-byte test for 61 | S6 |
| ME5 | `nb-env-scan`'s end arm builds `env-r` of an empty cell | S5, S6, S7 |
| MR1 | `x-rload-byte` becomes `x-rload-word`'s bytes | S4 |
| MR2 | `assemble-elf` passes heapptr's address as the start cell's | S4 to S10 |
| MR3 | `x-sstore-byte` becomes `x-sstore-half`'s bytes | S13 (the half lands at byte 2: `get` 0, bytes `0 0 44`) |
| MR4 | `x-sload-byte` becomes `x-sload-half`'s bytes | S13 (`get` 0) |
| X1 | the pre-change compiler, `git show <step 0's HEAD>:bin/chirality-bin` | F1, F2, F3 (each refused or skipped: no ELF exits 42) |

A mutant whose edit is refused, or whose subject does not build, reads red on every row,
so a stale needle is a failing gate, not a quiet one.

- **Baseline:** Phase 191 does not exist; at step 0 every fixture is refused by the shipped
  binary with *"prim not in native subset"* or *"no emitted label for entry
  compile-main"*, the reading X1 repeats.
- **Expected:** 16 rows green on the promoted binary; each mutant red on exactly its set.
  MS1 leaves S3 and S11 green: `-1` requests `(-1, 999000000)`, so a zero nanosecond
  field still answers `EINVAL`, and S11's 1000 ms has none. MT1 leaves S12 green, since
  the filter keys on the syscall number.
- **Done when:** Phase 191 reads 16 passed, 0 failed with every mutant on its pinned set,
  Phases 25, 58, 61 green at their new pins, Phase 70 with R9 and R10 and its mutants on
  their new sets, every other phase at step 0's reading, and
  step 7's census shows the env-close, poll2, port-close and `k` records gone.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A handler-install crossing, so a program could hold a handler and meet `interrupted`
    from source: `sys-face`'s. The subject reaches the arm with raw syscalls (S11), and
    `time-err` through a seccomp errno (S12); a source program meets neither until `:754`
    gives it a `Clock` or `Timer`.
  - The typed-side `sw8` arms: `check.chiral`'s empty carriers (a typed `sw8` access
    refuses), `eval.chiral`'s width 1 and the listing's `"slot8"`. No producer emits a
    typed `sw8` access, so no program reaches them; `LE56` sets them when it types the
    width. The listing's `rgt` rendering is likewise read by no row.
  - Holding a `Clock` or `Timer`, `clock-open`, `clock-close`: `records/author-calls.md:754`.
    `time-mono` and `sleep-ms` are reached from source only after it.
  - `notify`, the `supervise-step` cascade: `alarm-response/AR4` over `E406`.
  - `Pty` and `Secret` routines: `E393`. `sock-try-send` and e278's fixtures: `E406`.
    `bld-put`: `E84`.
  - Typing `ti-rget` and `sw8`, a `tt-raw` source for a word read from the initial stack,
    `ti-rput`: `LE56`, whose spelling gains the byte width (owed to its next revisit,
    `docs/arcs/parts/lowering-and-emit-LE56.md:390-397` names only `E259`'s widths).
  - The crossings' classification under `E359`, `E360`, `E262`, `E366`, `E300`: whichever
    lands second.
  - Owed research: `nanosleep(2)` and `clock_gettime(2)` error clauses; how musl and Go
    find `envp`; vdso(7) stays owed to the design (`:238-240`); how published tools fail
    one syscall without editing the program (strace's `--inject`, libfiu, the kernel's
    fault-injection framework), and the x86-64 `SA_RESTORER` contract, measured by the
    audit probe and unpinned.
- **Owed to the design's next revisit** (none written here): §5a's byte offsets read as
  width-scaled indices; the byte width; `C2 == C3` in place of `:313`'s `C1 == C2`;
  *"no hand form reads a raw address"* (`:280`) beside the `address - 8` idiom.
- **Owed to the session holding the arc and the bank:** the roster cell; Shard 10's first
  clause restated (design `:489`); `sys-face/SF3`, `SF4`, `clock/TI2` read this routine.
- **Follow-on:** `E393`, `E406`, `E84`, `E388`; `alarm-response/AR4`.
- **Related:** [[arcs/parts/lowering-and-emit-LE84]], [[arcs/parts/lowering-and-emit-LE56]],
  [[working-discipline]], [[banks/port]], [[banks/attack-position]].

## 6. SPEC audit, 2026-11-22

Verdict **PASS**, eleven fixes, no FLAG. Bundle `python3 tools/pack/pack.py E392 --audit
spec`; HEAD read at `9fe77c9b`, binary `91c41919`. One probe on shredtower through
`tools/contain/remote.sh -m 3072 -n e392-audit` (peak 366 MB), sources and logs in
`records/probes/session-5ac3cc62-e392-audit.tar.xz`.

1. **The two unrun arms are run.** The draft built `time-err` and `interrupted` and ran
   neither, which leaves each unproven. The probe drove both through HEAD's own floors in a
   hand-TAL subject: a real `SIGALRM` through a handler the subject writes into an RWX
   page answers `-4` with 800 ms left, three runs of three, an inherited `SIG_IGN`
   included; a seccomp filter answering errno 22 for nr 228 turns `clock_gettime` on
   clock 1 from 0 to `-22` and leaves `nanosleep` alone. §4 gains lines SI and TE, rows
   S11 and S12, mutants MS3, MS4 and MT3; §2 and §5 say so.
2. §2 claimed the subject's harness syscall was emitted *"as `E273`'s does"*; `E273`'s
   subject issues none. Restated: the subject calls `emit` directly, so H7 never reads it.
3. The `sw8` arms of `x-sgt` and `x-spt` were reached by no gate. Line SB, row S13,
   mutants MR3 and MR4 run both; the typed-side arms (`check`, `eval`, the listing) are a
   named limit, `LE56`'s.
4. Phase 70 pins every label `x-fin` defines by name; two new labels made it short. R9 and
   R10 join it, and M1's and M3's red sets with them.
5. Phase 56 runs `zero-subject`, one of the two `assemble-elf` callers, and was in neither
   step 0's baselines nor step 6's comparisons. Added, with Phase 70.
6. The build rule was the 2026-11-08 serial one, superseded by `records/author-calls.md:828`
   (a): parallel builds, serial landing, the re-run on HEAD. Restated, with `-n` per run,
   since the default checkout name collides on one commit.
7. Step 0 cited `.planning/DISPATCH-QUEUE.md`, the agent tier. Restated against git.
8. Step 2 left the G5 note in `e266-tail-stack.prog`'s header and the stub-line citation
   at `compile-front.chiral:532` stale. Both added; §2's Phase 66 row states what the 13 B
   are and why every later field reads 13 on.
9. Citations: `working-discipline.md:40` to `:35-41`; `LXBINFMTELFC.txt:313` to `:311`, the
   catalog's span.
10. The sleep row hedged on rounding. `op-div` and `op-mod` are Euclidean
    (`x64/mach.chiral:166-172`); MS1's red set is S2 alone for that reason, stated.
11. Prior art for the injection: seccomp's errno return and the never-restarted sleep,
    both pinned; strace's `--inject` and the `SA_RESTORER` contract owed.

**What was asked and what held.** `sw8` is needed: the design reads bytes *"by `ti-rget`
at byte width"* (`:400`), `LE56` spells `ti-rget` at `SlotW`, and the width file's rule is
one constructor and its arms. The 39 projector edits are forced by the positional Mach
record, and the build type-checks every one. `assemble-elf`'s argument is forced by the
stub's absolute `48 a3` store; MR2 and Phases 56 and 71 read it. `C1 != C2`, `C2 == C3`
holds by `working-discipline.md:35-41` and by `E266`'s own promotion (`df30ae8b`). No
change in the plan is scope beyond the element.

Next: implement, after `E384` lands.
