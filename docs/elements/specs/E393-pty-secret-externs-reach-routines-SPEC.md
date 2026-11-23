---
element: E393
slug: pty-secret-externs-reach-routines
title: **Pty and Secret externs reach routines**
design: arcs/parts/lowering-and-emit-LE84.md
status: draft
updated: 2026-11-22
---

# E393 SPEC: **Pty and Secret externs reach routines**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE84.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `adopt-pty`, `pty-read`, `pty-close`, `secret-seal`, `secret-reveal`
  and `secret-wipe` each reach a native routine, so no def that calls one meets *"prim not
  in native subset"* once `E383` carries `Pty` and `Secret`. `pty-read` answers a pty
  master's `EIO` as `pty-hup` and closes the descriptor before it builds `pty-rerr`, whose
  message is the errno. `secret-seal` copies into a fresh cell, `secret-reveal` hands that
  cell out with no copy, `secret-wipe` zeroes it in place. e242's `burn` fixtures sit on
  `Fd` and `fd-close`. `secret.chiral` states the custody limit where it claimed a host
  binding. A native judge in Phase 194 runs every arm of the six through a hand-TAL subject
  under sixteen run mutants, and two fixtures through the promoted compiler against the
  pre-change one.
- **Chosen shape:** design element 2 (`:541-547`) under decision 5 (`:371`) and decision
  10 (`:376`), the routines as §5a specifies them (`:402-407`), the spill ceiling and the
  limit as `:422-436` states them. Where the live code changes how a row is spelled (§2:
  `secret-reveal`'s row, `pty-read`'s count, its message), the shape the design chose is
  kept and the spelling follows the code.
- **Non-goals:** no routine for an extern outside the six (`E392`'s six, `E406`'s
  `sock-try-send`, `notify`, `clock-open`); no `Pty` acquisition change (`open-pty-cap`
  stays as `lib/capability/session.chiral:31-46` writes it); no placement guarantee for a
  `Secret`'s plaintext (no label, no register-only rule, no zeroing of a revealed cell or
  of the caller's source: design `:422-436`, `E336`, `LE56`, `key-custody/KC89`); no fix
  to `nb-sock-recv`'s shared defects (§5); no `E359`, `E360`, `E262`, `E366` or `E300` row
  unless that element has landed; the catalog, ledger, arc and status-ledger cells are the
  orchestrating session's.

## 2. What the code forces

Read 2026-11-22 at `c6275b90`. `lib/` holds no uncommitted edit and `E392`, `E383` are
unbuilt at HEAD (both `design` in `docs/elements/ledger.md:645`, `:636`). This SPEC is
written against HEAD plus `E392`'s SPEC (`docs/elements/specs/E392-every-extern-tree-calls-on-SPEC.md`),
which lands first and changes three things this element reads: `sys-lib`'s tail
(`E392` §3 step 3), `crossing-wraps`' run (six rows after `heap-allocated`), and
`assemble-elf`'s signature (the start cell, `E392` §2). Two probes ran on shredtower
through `tools/contain/remote.sh -m 256 -t 30 -n e393-spec-probe` (kernel 7.3.5, peak 8
MB); sources and logs in `records/probes/session-5ac3cc62-e393-spec.tar.xz`
(`probe/ptyprobe.py`, `probe/ptyprobe.log`, `probe/seczero.py`, `probe/seczero.log`),
cited below as "the probe" and "the zero probe". Nothing was built.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `secret-reveal`'s row, `lib/lowering/tal/erase.chiral:205-253` | `(reveal-r s)`, *"one one-field cell holding the carrier's cell"*, built by `nb-secret-reveal` in `native-lib` (`:406`, `:130`) | `RevealR` is `(data RevealR () (reveal-r (bs Bytes)))` (`lib/capability/secret.chiral:31`): one constructor of one field, so `data-class` files it transparent (`erase.chiral:77-98`) and a case on it binds `bs` to the scrutinee's own word (`:378-380`). `seam-offender` refuses any extern a hand routine lowers whose signature reaches a transparent type unless `field-word-rows` lists it (`:236-253`); today the list is `bover` alone (`:211`) | **constrains:** the routine is written for the field word, so the row is `secret-reveal` to `nb-id` (the `str->bytes` and `be-base` precedent, `:165`, `:170`) and `field-word-rows` gains `"secret-reveal"`. A one-field cell would be read by the caller as `Bytes` of length 0 (its tag word), and the seam check refuses the compile before that. The design's semantics hold: the carrier's own cell moves out, no copy is made. `native-lib` gains two routines, not three |
| Phase 90's rows over the seam, `prog/gate-transparent.chiral:208`, `prog/e265-transparent.prog:133`, `tools/test/transparent.sh:104`, `:106` | not named | S7 reads *"secret-reveal, which no row lowers, passes over RevealR"* and is the only row in mutant MX's red set (`gate-transparent.chiral:355`); MF's needle is the whole `field-word-rows` line (`transparent.sh:104`) | **constrains:** once `secret-reveal` has a row and a listing, S7 passes for the listing's reason and MX leaves it green, and MF's needle no longer matches. S7 moves to an op no row can hold (a name with a space, the device `erase.chiral:193` names); a new S8 reads `secret-reveal` passing as a listed field-word row; MF's needle is re-pinned and its red set becomes S1 S8 |
| Phase 90's dispatch, `tools/test/run-tests.sh` | not named | no `run_phase 90` line at HEAD: `9e5f9aec` (*"update 10 files"*, 2026-11-19) deleted it with `run_phase 65`'s while moving Phase 81's line; `transparent.sh` and its judge are intact | **constrains:** Phase 90 is run by its front end directly at step 0 and step 5. Restoring the two lines is not this element's (§5) |
| `pty-read`'s count, `lib/ports/pty.port:37` | `nb-sock-recv`'s cell and `read`; `r = 0` or `r = -5` answers `pty-hup` (`:404`) | a count of 0 makes `read` on a master return 0 with the slave open, with data pending and after the slave's close alike (the probe, P2, P5, P4b). `ti-bnew` of a negative length moves the bump pointer back: `x-bnw` adds `(len + 15) & ~7` to `heapptr` with no sign test (`lib/lowering/x64/mach.chiral:671-695`), so later cells overwrite live ones, and `nb-heap-allocated`'s *"the bump pointer only advances"* (`:572-575`) stops holding; the kernel then answers such a count `EFAULT` and writes nothing (the probe, P9, P9b, P9c, the pending bytes still read after) | **constrains:** a count below 1 answers `(pty-bytes <empty> p)` with no allocation of that length and no syscall, the cap threaded back: `read(2)`'s own answer to a zero count, applied to every count that requests nothing. Without it a zero count reports a live pty hung up, and a negative one corrupts the arena. The `r = 0` arm stays for totality |
| the `r = 0` arm a gate can reach | each gate row reads every arm (`:485`) | with a count of 1 or more a master never returned 0 in the probe: the slave's close answers `EIO` (P4, P10), and a slave never opened blocks (P7, cut by the alarm at 300 ms). A seccomp filter answering `SECCOMP_RET_ERRNO` with data 0 for `read` on the master's descriptor makes the call return 0 without executing it, and a read on another descriptor passes (the zero probe; `.planning/sources/SECCOMP2MP69.txt:599-604`, the record's `args[0]` at `:330-335`) | **constrains:** row PR0 reaches the arm through that filter, keyed on `nr == 0` and `args[0]`'s low word equal to the master (a descriptor is below 2^31, design `:482`), after every other read in the run |
| `pty-rerr`'s message, `pty.port:28` | §5d: *"`time-err`, `sleep-err`, `poll2-err`, `pty-rerr` carry it"* (`:484`) | `pty-rerr` holds `(msg Str)` and no errno field; `nb-sock-recv`'s `recv-err` builds an empty `Str` (`lib/lowering/tal/sys.chiral:1017-1020`) | **constrains:** the message is the errno's decimal text, `nb-i64s(0 - r)` (`native-lib`, `lib/lowering/tal/bytes.chiral:809`), so the code `:484` names reaches the caller |
| the arms a gate can reach for `pty-rerr` | not stated | a blocking `read` on a terminal interrupted by a handler without `SA_RESTART` fails `EINTR` (`.planning/sources/LXSIGNAL7.txt:672-685`); the probe: `-1 EINTR` at 200 ms (P6). `E392`'s subject already installs a `SIGALRM` handler through an RWX page with no crossing (`E392` §4, line SI) | **constrains:** row PE drives `pty-rerr` by that handler and a 200 ms one-shot timer on a second pair with nothing pending, then reads `fcntl(F_GETFD)` on the descriptor: `-9` (`EBADF`) once the routine closed it, `1` (`FD_CLOEXEC`, set by `nb-sys-open-rw`'s flags, `sys.chiral:804-811`) if not |
| the close, `sys.chiral:204-209` | `nb-sys-close`, shared (`:403`) | `close(2)` then `fcntl` answers `EBADF` (the probe, P8: `0`, then `-1 9`) | agrees: rows PC and PE read the descriptor gone |
| the routines' floors | `nb-sock-recv-t` (`:404`), `nb-copy` (`:405`), `nb-pool-zero-t` (`:407`) | `nb-sock-recv-t` at `sys.chiral:1003-1036`; `nb-copy-t` at `bytes.chiral:59-75`, a tail recursion; `nb-pool-zero-t` at `sys.chiral:1738-1755`, a tail pair (`ti-call` then `ti-ret` of its `dst`, a jump by `lib/lowering/mach/emit-core.chiral:444-445`, `x64/mach.chiral` `x-tca`), whose `ti-bput(cell, off, 0)` lands on payload byte `off` | agrees: `nb-pool-zero(s, 0, blen s)` zeroes a `Bytes` payload; both recursions run at constant stack, which row SW reads at 1,000,000 bytes under an 8 MB stack |
| the move, `sys.chiral:3380-3428`, `bytes.chiral:804-816` | `nb-pool-zero` from `sys-lib` into `native-lib` (`:371`) | `nb-pool-zero-t` holds no `ti-sys` and calls only itself; `nb-pool-close-t` (`sys.chiral:1761-1772`, in `sys-lib`) calls it, which `E204` allows (it walks `native-lib` and `buf-lib` only, `lib/lowering/compile-emit.chiral:362-416`) | agrees. `buf-lib` would not admit it: it links only when the object calls it (`:417-446`), and `nb-pool-close` is in `link-lib` |
| `native-lib`'s tail, `bytes.chiral:811-816` | appended last (`:371`) | the tail line is `(cons nb-bover-go-t (cons nb-bover-t nil)…`; Phase 33's ungraded PLACE splice seds that exact line (`tools/test/span-over.sh:659-667`) | **constrains:** the three entries join on a new line after it, and PLACE's two patterns are re-aimed to the new tail so its note still describes a real splice |
| a Unit result through `prim2lib` | not stated | erase overwrites a crossing's `dst` with the Unit tag (`erase.chiral:343-347`); a `prim2lib` row has no such arm, and `backend-close` returns 0 itself (`bytes.chiral:47-51`); `Unit` is the enum `(unit)` (`lib/prelude/prelude.chiral:17`) | **constrains:** `nb-secret-wipe` returns the 0 `nb-pool-zero`'s done arm returns (`sys.chiral:1752-1753`), by a tail call |
| the seal's failure | not stated | the seal's one failure is its `ti-bnew`: arena growth refused by `mprotect` exits through `nb-arena-fail` with code 2 (`sys.chiral:118-128`), before the copy | **constrains:** row SX reaches it with a seccomp filter answering `ENOMEM` for `mprotect` (nr 10) ahead of a 32 MiB seal, and reads exit 2 with no line after. `secret-reveal` and `secret-wipe` allocate nothing and issue no syscall, so they have no failure arm; a wipe cut short by the stack would leave plaintext, which SW reads at 1 MB |
| the crossings, `lib/lowering/tal/crossing-wraps.chiral:22-71` | `pty-read` to `nb-pty-read`, `pty-close` to `nb-sys-close` | after `E392`, the run ends with its six rows after `heap-allocated` (`:70`); the close group's comment names its sharers (`:54-57`) | agrees: two rows after `E392`'s, the comment naming `pty-close` with the sharers |
| the syscall row, `lib/lowering/tal/target-linux.manifest:20-77` | `nb-pty-read 0` (`:404`) | `nb-sock-recv 0` at `:48`; `nb-pty-read` issues `read`, and calls `nb-sys-close`, `nb-copy`, `nb-i64s`, which need no row | agrees: one row |
| `adopt-pty` | the `nb-id` peel (`:402`) | `adopt-fd`'s row at `erase.chiral:166`; `seam-offender` passes it (`Pty` has no data declaration) | agrees |
| the fixtures, `tools/test/samples/e242/mods/e242-a1.chiral:6-9`, `e242-a3.chiral:6-9` | re-pointed to `ports/fd`'s `Fd` and `fd-close` (`:376`) | `fd-close : (=> (1 f Fd) Unit)` (`lib/ports/fd.port:23`); Phase 45 resolves the fixtures over `mods:lib` (`tools/test/linear-record.sh:73`), so `ports/fd` resolves; its header says each imports `prelude/prelude` only (`:11-12`); the judge's A3 text names `Cap` (`prog/gate-linear-record.chiral:142`) | agrees; the header and the A3 text follow the fixtures |
| a source program that holds a `Pty` | the gate opens a pty and reads its echo (ledger check) | `open-pty-cap` (`lib/capability/session.chiral:31-46`) mints the master through `adopt-pty`; the slave is a raw `I64` that `write-fd` and `close` take (`fd.port:36`, `lib/protocol/term.chiral:137`). Bytes the slave writes reach the master's read; a blocking master read waits for them | agrees: fixture F1 composes `open-pty-cap`, `write-fd`, `close`, `pty-read`, `pty-close` |
| `E383` (`LE80`) | element 2 after (`:460`) | `E383` is unbuilt; its gate (Phase 177) reads `adopt-pty`, `pty-read`, `secret-*` as prim lines and floor slot types (its SPEC §4, L2, F2, F3, F5) and no erase verdict on them | agrees: this element lands after `E383`'s promotion; step 0 stops otherwise. Phase 177 is read before and after |
| `E392` (Phase 191) | element 1 first (`:470`) | `E392` is being rebuilt to land now; it appends to `sys-lib` and `crossing-wraps`, changes `assemble-elf` and builds the `SIGALRM` machinery this subject copies | **constrains:** this element lands after `E392`'s promotion and on it. The subject calls `assemble-elf` with `E392`'s start-cell argument |
| `E406` (Phase 190) | independent | `E406` appends to the same `sys-lib` tail and `crossing-wraps` run | agrees: either order after `E392`; whichever of `E393` and `E406` lands second re-reads both anchors |
| `E359`, `E360`, `E262`, `E366`, `E300`, `E388`, `E332` | whichever lands second carries the rows (`:443-454`) | none is built at HEAD (no `seal-safe-crossings`, `adm-excluded`, `known-externs`, skip ledger or `prog/peel-census.prog`) | agrees: nothing to carry now; step 0 records which has landed |
| the gate's phase | a phase of its own | `run_phase` lines reach 165 (`tools/test/run-tests.sh:442`); SPECs claim through 193 (`E214` 192, `E398` 193); `phase 194` and above occur nowhere under `docs/`, `records/`, `.planning/`, `tools/`, `lib/`, `prog/` | **constrains:** Phase 194, re-grepped at step 0 |

- **Constraints carried into §3:** `secret-reveal` on `nb-id` with a `field-word-rows`
  listing, two new `native-lib` routines; Phase 90's S7 re-aimed, S8 added, MF re-pinned,
  run directly; `pty-read`'s count guard; the errno as `pty-rerr`'s message; PR0 by a
  seccomp errno-0 filter, PE by a real `SIGALRM`, SX by a seccomp `mprotect` refusal; the
  routines' rows looked up by the subject through `prim2lib` and `cw-lookup`, so a row
  mutant needs no compiler build; Phase 33's PLACE patterns re-aimed; landed after `E383`
  and `E392`; Phase 194.
- **Refusals:** none. Each constraint changes a spelling or adds an input arm the design
  did not consider; every call in the design's §5 stands.

### Prior art

The pty end is measured on two kernels (design `:185-189` on 6.12.115; the probe on
7.3.5); pty(7) and `drivers/tty/n_tty.c` stay unpinned, owed as the design says
(`:254-255`). Failing one syscall from outside the code is seccomp's
`SECCOMP_RET_ERRNO` (`SECCOMP2MP69.txt:599-604`), the mechanism `E392`'s audit used;
filtering on an argument's low word is OpenSSH's form (`OSSHSBSECCOMP:107`, pinned under
FD-226, `records/findings.md:6532`). That data 0 returns 0 is measured here (the zero
probe) and unpinned beyond the man page's sentence. A read on a terminal interrupted by
a handler fails `EINTR` (`LXSIGNAL7.txt:672-685`, pinned under FD-223). Zeroing that no
optimizer removes is the class libsodium's `sodium_memzero`, glibc's `explicit_bzero` and
C11's `memset_s` exist for; this run queried `records/findings.md` for `explicit_bzero`,
`memset_s`, `sodium_memzero`, `zeroiz`, `OPENSSL_cleanse`: one row, FD-202's Jasmin
stack zeroization at export (`records/findings.md:5973`), on compiled code. The three
library sources are owed research (§5). Here the zeroing is a hand routine no optimizer
reads (design `:521`), and row SW reads its bytes.

## 3. Change plan (ordered, commit-sized)

Every build, generation, probe and suite run goes to shredtower through
`tools/contain/remote.sh` (cap 3072 MB); this VM builds nothing. A run that lands is made
from a git worktree of HEAD carrying only this element's edits, shipped with
`remote.sh -w`, each run named with its own `-n`; a binary comes back with `-o` and its
sha256 is checked against the one the remote run printed. Builds may run in parallel;
landing is one at a time under the lock, and a build on an older base is rebuilt and its
suite re-run on HEAD before it lands (`records/author-calls.md:828`, ruled (a)). Steps 1
to 3 are source edits with no build; step 4's subject rows run before the build, since
the subject links the edited `lib/` through the shipped binary.

### Step 0: re-measure (writes nothing)
- **Order:** `E392`'s and `E383`'s promotion commits are in `git log`, and
  `bin/chirality-bin` at HEAD is the later one's binary. Either missing: stop and report.
- **Phase number:** grep `run-tests.sh` (HEAD and working copy), `docs/`, `records/`,
  `.planning/`, `lib/`, `prog/`, `tools/` for `phase 194`, any case. A claim moves the gate
  to the next free number and §4 follows it.
- **Anchors:** `nb-pty-read`, `nb-secret-seal`, `nb-secret-wipe` occur nowhere under
  `lib/`, `prog/`, `tools/`; `field-word-rows` is `bover` alone; `nb-pool-zero-t` is in
  `sys.chiral` and `sys-lib`. `git log c6275b90..HEAD` over each §2 target; any line that
  moved is re-read by symbol (`E392` moved `sys-lib`'s tail and `crossing-wraps`' run).
- **Landed since:** record which of `E359`, `E360`, `E262`, `E366`, `E300`, `E388`,
  `E332`, `E406` is built. Each of the first five gets this element's rows in step 5's
  commit (design `:443-454`): `pty-read` nameable with syscalls 0 and 3, `pty-close` with
  3, both in `seal-safe-crossings` and `nb-pty-read` in `seal-safe-rows`; `E262` texts
  verbatim, `pty-read` and `pty-close` family `kf-cross`, the four others `kf-lib`; named
  constructors in place of `ti-cona`'s literal tags.
- **Phase 90's dispatch:** read whether `run_phase 90` is back in `run-tests.sh`; either
  way it is run by `bash tools/test/transparent.sh` here and at step 5.
- **Baselines** (remote, at HEAD, saved): Phases 5, 12, 25, 27, 28, 33, 37, 45, 56, 57, 58,
  61, 71, 90 (direct), 177, 191, 190 if `E406` landed, and the whole suite's tally. F1 and
  F2 of §4 built by the shipped binary (X1's reading). LE-33's census
  (`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`, `probe/skip-census.prog`
  and `scripts/run.sh`, or `E388`'s report if built) over the roots that name `adopt-pty`,
  `pty-read`, `pty-close`, `secret-seal`, `secret-reveal`, `secret-wipe` or `burn`, and
  over `prog/compiler.prog` (and `E332`'s count on it if built), saved as the census
  baseline.
- **Size:** S, nothing written.

### Step 1: the routines and the rows (compiler source, unbuilt)
- **Target:** `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/bytes.chiral`,
  `lib/lowering/tal/erase.chiral`, `lib/lowering/tal/crossing-wraps.chiral`,
  `lib/lowering/tal/target-linux.manifest`.
- **Change:**
  - `sys.chiral`: `nb-pty-read-t` after `nb-sock-recv-t`, commented with its tags
    (`pty-bytes` 0, `pty-hup` 1, `pty-rerr` 2) and the design's EIO reason:
    `nb-pty-read (p n)`: `n < 1`: `ti-bnew` of a constant 0, `(ti-cona 0 [empty, p])`;
    else `cell = ti-bnew n`, `r = read(p, ti-bptr cell, n)` by `ti-sys 0`; `r < 0`: `r = -5`
    answers `(ti-cona 1 [p])`, any other calls `nb-sys-close(p)`, then
    `msg = nb-i64s(0 - r)`, `(ti-cona 2 [msg])`; `r > 0`: a fresh `r`-byte cell by
    `nb-copy`, `(ti-cona 0 [bs, p])`; `r = 0`: `(ti-cona 1 [p])`. Every split runs each arm
    to its own `ti-ret` (`E392` §2). `nb-pool-zero-t` and its comment leave this file;
    `nb-pool-close-t`'s comment names where it went. `sys-lib`: `nb-pool-zero-t` out,
    `nb-pty-read-t` appended at the tail after `E392`'s ten.
  - `bytes.chiral`: `nb-pool-zero-t` verbatim, its comment naming both callers
    (`nb-pool-close` in `sys-lib`, `nb-secret-wipe`); `nb-secret-seal-t (b)`: `n = ti-blen
    b`, `c = ti-bnew n`, tail call `nb-copy(c, b, 0, 0, n)`; `nb-secret-wipe-t (s)`: tail
    call `nb-pool-zero(s, 0, ti-blen s)`, returning its 0, the Unit tag. Each comment states
    what the routine does not do (no zeroing of the source, of a revealed cell, of a
    register or frame slot; design `:422-436`). `native-lib`: a comment line naming `E393`
    and `E145`'s rule after the `nb-bover-t` line, then `(cons nb-pool-zero-t (cons
    nb-secret-seal-t (cons nb-secret-wipe-t nil)))`, the closing run one longer.
  - `erase.chiral`: after `bover`'s row, `adopt-pty` to `nb-id`, `secret-seal` to
    `nb-secret-seal`, `secret-reveal` to `nb-id`, `secret-wipe` to `nb-secret-wipe`, under a
    comment citing decision 5's reason (a copy, so the caller's `Bytes` is never the
    `Secret`) and `RevealR`'s transparency; `field-word-rows` becomes `(cons "bover" (cons
    "secret-reveal" nil))`, and the seam comment (`:205-210`) adds that `nb-id` hands the
    `Secret`'s cell out as `RevealR`'s `Bytes` word.
  - `crossing-wraps.chiral`: `pty-read` to `nb-pty-read`, `pty-close` to `nb-sys-close`
    after `E392`'s rows; the close group's comment names `pty-close`.
  - `target-linux.manifest`: `(sys-row "nb-pty-read" 0)` after `nb-sock-recv`'s, commented.
- **Size:** M, about 100 lines.

### Step 2: the sheets, the comments, the fixtures (source, unbuilt)
- **Target:** `lib/ports/pty.port`, `lib/capability/secret.chiral`,
  `lib/capability/session.chiral`, `prog/scriba/samples/t7_pty_cap.prog`,
  `tools/test/samples/e242/mods/e242-a1.chiral`, `e242-a3.chiral`,
  `tools/test/samples/e242/A3.chiral`, `prog/gate-linear-record.chiral`,
  `tools/test/linear-record.sh`.
- **Change:**
  - `pty.port:30-35`: the *"native TAL bindings are deferred"* sentence restated: the three
    reach routines (`E393`); a count below 1 answers `pty-bytes` empty with the cap; `EIO`
    at the slave's close is `pty-hup`; `pty-rerr` closes the descriptor and carries the
    errno's text. `:22-24`'s *"One-for-one with RecvR"* gains where they part.
  - `secret.chiral:9-13` and `:38-40`: *"The host binding zeroes its own copy on the way
    out"* replaced by the limit: reveal hands out the sealed cell itself, never zeroed
    after; the seal's source stays in the caller's `Bytes`; the copy leaves its last byte
    in a dead frame slot and a scratch register (design `:422-436`); custody holds,
    placement is `LE56`'s, `E336`'s and `key-custody/KC89`'s.
  - `session.chiral:21-23`, `:50`, and `t7_pty_cap.prog:19`: the deferred-binding notes
    restated; `read-once`'s rerr comment says the crossing closed the descriptor.
  - `e242-a1.chiral`, `e242-a3.chiral`: `(import "ports/fd")` in place of the local
    `(porttype Cap)` and `burn`; `Box` and `V` over `Fd`; `once` and `drain` call
    `fd-close`; headers say why (`Fd` has a real close, design `:376`). `A3.chiral`'s
    header and the judge's A3 text read `Fd`. `linear-record.sh:11-12`: the two `mods`
    bodies import `ports/fd` as well.
- **Size:** S, about 40 lines.

### Step 3: Phase 90 and Phase 33 re-aimed (source, unbuilt)
- **Target:** `prog/gate-transparent.chiral`, `prog/e265-transparent.prog`,
  `tools/test/transparent.sh`, `tools/test/span-over.sh`.
- **Change:**
  - S7's op becomes `"e265 no row"`, its text *"an extern no row lowers passes over
    RevealR"*; S8 `(g-s "S8" "secret-reveal" (talsig (g-one (g-t "Secret")) (cons (g-t
    "RevealR") nil)))`, expected `none`, text *"secret-reveal, a field-word row, passes over
    RevealR"*. The judge's spec list gains S8, MF's pinned set becomes `"S1 S8 "`
    (`gate-transparent.chiral:353`); both headers say S1-S8 and 43 rows.
  - `transparent.sh:104`: MF's needle is the new `field-word-rows` line, its replacement
    `(def field-word-rows (List Str) nil)`.
  - `span-over.sh:666-667`: PLACE's two patterns re-aimed so the splice moves the two
    bover entries ahead of `nb-bfind-from-t` and closes the list after `E393`'s three; the
    comment above says so.
- **Size:** S, about 25 lines.

### Step 4: the gate, Phase 194 (subject rows before the build)
- **Target:** `prog/e393-pty-secret-subject.chiral`, `prog/gate-pty-secret.chiral`,
  `tools/test/pty-secret.sh`, `tools/test/samples/e393_pty.prog`,
  `tools/test/samples/e393_secret.prog` (all new); `tools/test/run-tests.sh` (one
  `run_phase 194 "the pty and secret routines (E393)" pty-secret.sh` line).
- **Change:** the subject, the fixtures, the judge and the front end of §4, on `E392`'s
  forms: the judge built through `judge.sh`'s `judge_build` on
  `lib/evidence/gate-judge.chiral`, rows and mutants listed in its header; the front end on
  `tools/test/i64-str.sh`'s (`edit` refusing a needle that is not unique, a refused edit
  emptying that mutant's source). Run the subject rows and every subject mutant on
  shredtower over the step 1 to 3 `lib/` with the shipped binary: the fourteen subject
  rows green, each mutant red on its predicted set or, where §4 says measured, on a set
  recorded and pinned here before the build. Phase 90 run directly over the step 3 files:
  43 rows, MF on S1 S8, MX on S7. F1, F2 and X1 wait for step 5.
- **Size:** L, about 520 lines (subject 240, judge 170, front end 70, fixtures 40).

### Step 5: build, promote, re-pin (one commit with steps 1 to 4)
- **Build rule:** compiler source. `build-new`, test, promote, nothing replacing itself in
  place; generations from the same blob until two consecutive are byte-identical, a
  non-empty check before every `cmp`, a stop at `C4` ([[working-discipline]]). `native-lib`
  is linked whole into every image (`compile-emit.chiral:453`), so `C1` carries the old
  library: expected `C1 != C2`, `C2 == C3`.
- **Then:** Phase 194 whole on the promoted binary (F1, F2 and X1 included); Phase 25's
  `E185_BASE_REV` to this promotion's commit with a note below the last command, as
  `E392`'s; Phase 58's corpus re-recorded; Phase 61's `@Q@`; Phase 90 directly, 43 rows,
  its mutants on their new sets; Phase 45 with A1 and A3 at their verdicts; Phases 5, 12,
  27, 28, 33, 37, 56, 57, 71, 177, 191 (and 190) against step 0's readings;
  `prog/compiler.prog` at `C2 == C3` and its census line set (`E332`'s count if built)
  unchanged. Any `E359`, `E360`, `E262`, `E366`, `E300` row step 0 found owed lands here.
  The whole suite against step 0's tally.
- **Size:** M of re-pins.

### Step 6: the census and the record (a later commit)
- **Target:** `records/lowering-and-emit.md` (a row appended at the end), and `E388`'s
  ledger if built.
- **Change:** step 0's census re-run on the promoted binary. Expected gone: every record
  naming `adopt-pty`, `pty-read`, `pty-close`, `secret-seal`, `secret-reveal`,
  `secret-wipe` (design `:570`, after `E383`) and `burn` (the four e242 roots). A def that
  now meets another cause is recorded under it with the def named (design `:559-560`).
- **Size:** S.

## 4. Conformance gate

**Named phase:** Phase 194, *"the pty and secret routines (E393)"*,
`tools/test/pty-secret.sh`, judge `prog/gate-pty-secret.chiral`.

**The subject.** `prog/e393-pty-secret-subject.chiral`, entry `e393-pty-secret-subject`,
writes one ELF of hand TAL linking `native-lib`, `link-lib` and `x-fin` of the `lib/` it
was built over (`prog/e273-i64str-subject.chiral`'s form, with `E392`'s `assemble-elf`
argument). It names each routine by looking its row up at build time, `prim2lib` for
`adopt-pty` and the three `secret-*`, `cw-lookup crossing-wraps` for `pty-read` and
`pty-close`, so a row mutant reaches the run with no compiler build; a row that answers
`none` makes the generator print the name and exit 1. It prints one line per call
through `nb-i64s` and `wrap-print`, results read by boxed `ti-tcase` arms. A pair is
`/dev/ptmx` opened by `nb-sys-open-rw`, unlocked by `nb-sys-ptunlock`, its slave opened at
the path `nb-sys-ptsno` names. The run is under `ulimit -s 8192`. In order (the two
seccomp filters are irreversible and SX ends the process, so they come last):

| line | call |
|---|---|
| `PO <m> <s> <same>` | pair A; `p = adopt-pty(m)`, `same` 1 when `p = m` |
| `PA <tag> <len> <b0> <b1> <same>` | `nb-sys-write(s, "hi")`, a 50 ms `nb-sys-nanosleep`, `pty-read(p, 16)` |
| `PD <tag> <len> <b0> <b1>` | `nb-sys-write(s, "yo")`, 50 ms, `nb-sys-close(s)`, 50 ms, `pty-read(p, 16)` |
| `PH <tag> <same>` | `pty-read(p, 16)` |
| `PZ <tag> <len> <same>` | `pty-read(p, 0)` |
| `PN <tag> <len> <same> <dh> <canary>` | a 16-byte canary cell of `0x41`; `h0 = nb-heap-allocated`; `pty-read(p, -100)`; `dh = nb-heap-allocated - h0`; `canary` 1 when all 16 bytes still read `0x41` |
| `PC <rc> <fd>` | `pty-close(p)`; `fd` is `nb-sys-fcntl(m, 1, 0)` |
| `PE <sa> <um> <it> <tag> <msg> <fd>` | pair B, nothing written; the handler page, `rt_sigaction`, `rt_sigprocmask` and a 200 ms one-shot `setitimer` exactly as `E392`'s line SI; `pty-read(adopt-pty(m2), 16)`; `fd` is `nb-sys-fcntl(m2, 1, 0)` |
| `SS <distinct> <len> <eq> <kept>` | source `"s3cret-bytes"` (12 bytes) in a fresh cell; `w = secret-seal(src)`; `distinct` 1 when `w != src`; `eq` 1 when `nb-beq(w, src)`; then `ti-bput(src, 0, 88)`; `kept` 1 when `w`'s byte 0 still reads 115 |
| `SR <same> <eq>` | a fresh source `"pass-phrase"`, `w2 = secret-seal`, `r = secret-reveal(w2)`; `same` 1 when `r = w2`; `eq` 1 when `r` equals the literal |
| `SE <len> <same> <ret>` | `e = secret-seal` of an empty cell; `len` its `blen`; `same` of `secret-reveal(e) = e`; `ret` of `secret-wipe` of a second empty seal |
| `SW <ret> <len> <zero> <intact>` | `src`, a one-byte cell of `0x5a` repeated 1,000,000 times by `nb-brepeat`; `w3 = secret-seal(src)`; `ret = secret-wipe(w3)`; `zero` 1 when `w3` equals a one-byte 0 cell so repeated, by `nb-beq`; `intact` 1 when `src` equals a second `0x5a` repetition |
| `PR0 <nnp> <sc> <tag> <same>` | pair C; `prctl(PR_SET_NO_NEW_PRIVS)` (157); a six-instruction filter `ld [0]`, `jeq 0, 0, 3`, `ld [16]`, `jeq m3, 0, 1`, `ret 0x00050000` (`SECCOMP_RET_ERRNO` with 0), `ret 0x7fff0000`, and `seccomp(SECCOMP_SET_MODE_FILTER, 0, prog)` (317); `pty-read(adopt-pty(m3), 16)` |
| `SXA`, then `SXB` | a 32 MiB cell by `ti-bnew`, which leaves less than a page of committed headroom (growth whose need exceeds the committed size commits that need rounded to a page, `sys.chiral:186-196`; the arena holds about 4 MB here); print `SXA`; a four-instruction filter `ld [0]`, `jeq 10, 0, 1`, `ret 0x0005000c` (`ENOMEM`), `ret 0x7fff0000`, installed after its cells are allocated; `secret-seal` of the cell; print `SXB`; return 0 |

**The fixtures,** built through `bin/chirality` with `CHIRALITY_COMPILE` set:
`e393_pty.prog` imports `capability/session`, takes `open-pty-cap`, writes `"hi"` on the
slave with `write-fd`, reads the master with `pty-read p 16` until two bytes are held and
prints them, closes the slave with `close`, reads until `pty-hup` and prints `h`, then
`pty-close`, exit 42; `pty-err-c` exits 10, `pty-rerr` prints its message and exits 11.
`e393_secret.prog` imports `capability/secret`, seals `"s3cret"`, reveals it, prints
`same` when the revealed bytes equal the literal by `str-eq`, seals again and wipes, prints
`w`, exit 42.

**Rows:**

| row | reads | expected |
|---|---|---|
| PO | PO | `m`, `s` at least 0, `same` 1 |
| PA | PA | tag 0, `len` 2, bytes 104 105, `same` 1 |
| PD | PD | tag 0, `len` 2, bytes 121 111 (bytes pending at the close come first, the probe P3) |
| PH | PH | tag 1, `same` 1 (`EIO`, the probe P4) |
| PZ | PZ | tag 0, `len` 0, `same` 1 |
| PN | PN | tag 0, `len` 0, `same` 1, `dh` at least 0, `canary` 1 |
| PC | PC | `rc` 0 (`close`'s return: the subject calls the wrapper, erase's Unit overwrite is the crossing's), `fd` -9 |
| PE | PE | `sa`, `um`, `it` 0; tag 2, `msg` `4`, `fd` -9 |
| SS | SS | `distinct` 1, `len` 12, `eq` 1, `kept` 1 |
| SR | SR | `same` 1, `eq` 1 |
| SE | SE | `len` 0, `same` 1, `ret` 0 |
| SW | SW | `ret` 0, `len` 1000000, `zero` 1, `intact` 1 |
| PR0 | PR0 | `nnp`, `sc` 0; tag 1, `same` 1 |
| SX | SXA, SXB, the exit | `SXA` printed, no `SXB`, exit 2 (`nb-arena-fail`'s `mprotect` code) |
| F1 | `e393_pty` | stdout `hi`, `h`; exit 42 |
| F2 | `e393_secret` | stdout `same`, `w`; exit 42 |

**Mutants, each run.** Every subject mutant is a scratch `lib/` with one edit and the
subject rebuilt over it by the shipped binary; no compiler is built. X1 is a compiler.

| mutant | edit | breaks |
|---|---|---|
| MP1 | `nb-pty-read`'s guard tests `n < -1000000` | PZ (tag 1), PN (`EFAULT`: tag 2, the master closed, `dh` below 0), PC (`fd` -9 already, `rc` -9); measured, since the moved bump pointer lets later cells overwrite live ones and lines after PN may move with it |
| MP2 | the hang-up test `r = -5` becomes `r = -4` | PH (tag 2), PC (`rc` -9), PE (tag 1, `fd` 1) |
| MP3 | the rerr arm drops `nb-sys-close` | PE (`fd` 1) |
| MP4 | the rerr arm builds tag 1 | PE |
| MP5 | the `r = 0` arm builds `pty-bytes` | PR0 |
| MP6 | the data arm returns the `n`-byte cell untruncated | PA, PD (`len` 16) |
| MP7 | the rerr message is an empty cell, `nb-sock-recv`'s | PE (`msg` empty) |
| MRP | `pty-read`'s row names `nb-sock-recv` | PH, PZ, PN, PE; measured, as MP1 |
| MA | `adopt-pty`'s row names `nb-be-close` (answers 0) | PO, PA, PD, PH, PZ, PN, PC; measured |
| MC | `pty-close`'s row names `nb-be-close` (no close) | PC (`fd` 1) |
| MS1 | `secret-seal`'s row names `nb-id`, the peel decision 5 refuses | SS, SW (`intact` 0), SX (`SXB` printed, exit 0) |
| MS2 | `nb-secret-seal` copies from source offset 1 | SS, SR |
| MV1 | `secret-reveal`'s row names `nb-secret-seal` (a copy on reveal) | SR, SE (`same` 0) |
| MW1 | `secret-wipe`'s row names `nb-id` | SE, SW (`ret`, `zero`) |
| MW2 | `nb-secret-wipe` passes `blen - 1` | SW (`zero` 0) |
| MW3 | `nb-pool-zero`'s tail pair broken by a `ti-const` between the call and its `ret` | SW (the run dies by SIGSEGV at 1 MB under 8 MB of stack), PR0, SX |
| X1 | the pre-change compiler, `git show <step 0's HEAD>:bin/chirality-bin` | F1, F2 (each refused with *"prim not in native subset"*: no ELF exits 42) |

A mutant whose edit is refused, or whose subject does not build, reads red on every row,
so a stale needle is a failing gate, not a quiet one. Phase 90 carries the seam: S8 under
MF is the run mutant for `field-word-rows`' new entry.

- **Baseline:** Phase 194 does not exist; at step 0 both fixtures are refused by the
  shipped binary, the reading X1 repeats, and the subject does not build (no
  `nb-pty-read` label, no `prim2lib` row for `secret-seal`).
- **Expected:** 16 rows green on the promoted binary; each mutant red on exactly its set,
  the three marked measured pinned at step 4 from their recorded run.
- **Done when:** Phase 194 reads 16 passed, 0 failed with every mutant on its pinned set,
  Phase 90 reads 43 passed with MF on S1 S8 and MX on S7, Phases 25, 58, 61 green at their
  new pins, Phase 45 and every other phase at step 0's reading, and step 6's census shows
  no record naming the six externs or `burn`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - Placement of a `Secret`'s plaintext: the copy's last byte in a dead slot and a scratch
    register, the caller's source, a revealed cell never zeroed, the arena copied by
    `fork` (design `:422-436`, `:506-524`): `LE56`, `E336`, `key-custody/KC89`,
    `ownership-and-trust/O14`. The `tt-word` wildcard into a `Secret` slot: `E345`.
  - `nb-sock-recv` shares both count defects: a zero count reads as `recv-closed`, a
    negative one moves the bump pointer back and its `EFAULT` drops the `Sock` open. Owed
    to the session holding `sys-face`, beside `SF15`'s `recv-err` leak; the class (a
    length the caller passes reaching an allocation unchecked) is reported for Shard 7 of
    [[banks/attack-position]].
  - Phase 90's and Phase 65's `run_phase` lines, deleted by `9e5f9aec`: owed to the session
    holding the suite. This element runs Phase 90 directly.
  - The crossings' classification under `E359`, `E360`, `E262`, `E366`, `E300`: whichever
    lands second.
  - Owed research: pty(7) and `n_tty.c` (the master's `EIO` and its zero-count read);
    `SECCOMP_RET_ERRNO` with data 0 in the kernel source; `sodium_memzero`,
    `explicit_bzero`, `memset_s`.
- **Owed to the design's next revisit** (none written here): §5a's `secret-reveal` is the
  field word on `nb-id` with a `field-word-rows` entry, so `native-lib` gains two routines
  (`:406`, `:130`, §6's ledger cell); `pty-read`'s count guard and its errno message
  (`:404`, `:484`); the `r = 0` arm reachable only through a filter.
  `custody-executes/CU5` cites `be-peek`'s two-field build for reveal, which `RevealR`'s
  one field does not follow.
- **Owed to the session holding the arc and the banks:** the roster cell;
  `docs/definitions/status-ledger.md`'s E265 row (`field-word-rows` lists `bover` alone);
  `terminal/TM1`, `sys-face/SF11`, `custody-executes/CU3` to `CU5` read these routines.
- **Follow-on:** `E406`, `E388`, `E345`; `alarm-response/AR4`.
- **Related:** [[arcs/parts/lowering-and-emit-LE84]], [[arcs/parts/lowering-and-emit-LE80]],
  [[working-discipline]], [[banks/port]], [[banks/attack-position]].

Next: `pipeline-audit` at SPEC level, then implement after `E392` and `E383` land.
